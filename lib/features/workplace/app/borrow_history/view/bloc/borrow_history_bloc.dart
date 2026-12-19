import 'package:bloc/bloc.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:rtc_erp/base/bloc/index.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/common/logger/index.dart';
import 'package:rtc_erp/features/auth/data/repository/auth_repo.dart';

import '../../data/datasource/models/borrow_history_model.dart';
import '../../data/repository/borrow_history_repo.dart';

part 'borrow_history_event.dart';
part 'borrow_history_state.dart';
part 'borrow_history_bloc.freezed.dart';
part 'borrow_history_bloc.g.dart';

/// Bloc quản lý màn lịch sử mượn sản phẩm ở phần "Cá nhân".
///
/// Tải danh sách phiếu mượn / đăng ký trả của chính người dùng đang đăng nhập
/// (lọc `userID`), theo khoảng ngày; lọc cục bộ theo từ khoá.
@injectable
class BorrowHistoryBloc
    extends BaseBloc<BorrowHistoryEvent, BorrowHistoryState> {
  final BorrowHistoryRepo _repo;
  final AuthRepo _authRepo;
  final LogUtils _log;

  BorrowHistoryBloc(this._repo, this._authRepo, this._log)
    : super(BorrowHistoryState.init()) {
    on<BorrowHistoryEvent>((event, emit) async {
      await event.when(
        fetch: () => _onFetch(emit),
        changeDateRange: (dateStart, dateEnd) =>
            _onChangeDateRange(emit, dateStart: dateStart, dateEnd: dateEnd),
        applyFilter: (keyword, statuses) async => _onApplyFilter(
          emit,
          keyword: keyword,
          statuses: statuses,
        ),
        returnWithoutQr: (historyId) async =>
            _onReturnWithoutQr(emit, historyId: historyId),
        toggleSelection: (id) async => _onToggleSelection(emit, id: id),
        selectAll: () async => _onSelectAll(emit),
        clearSelection: () async => _onClearSelection(emit),
        returnSelected: () => _onReturnSelected(emit),
      );
    });
  }

  /// Tải danh sách phiếu mượn của người dùng đang đăng nhập.
  ///
  /// [silent] = true → không hiện màn loading toàn màn, giữ list cũ trong lúc
  /// tải (dùng khi pull-to-refresh).
  Future<void> _onFetch(
    Emitter<BorrowHistoryState> emit, {
    bool silent = false,
  }) async {
    if (silent) {
      emit(state.copyWith(isRefreshing: true));
    } else {
      emit(state.copyWith(status: BaseStateStatus.loading));
    }

    /// Id người dùng đang đăng nhập — API lọc theo `userID`.
    final userRes = await _authRepo.getCurrentUser();
    final userId = userRes.fold((_) => null, (user) => user?.id);
    if (userId == null) {
      _log.logE('❌ getCurrentUser failed — không lấy được userID');
      emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: 'Không xác định được người dùng đang đăng nhập',
          isRefreshing: false,
        ),
      );
      return;
    }

    final res = await _repo.getBorrowHistory(
      userId: userId,
      dateStart: _formatApiDateTime(state.dateStart ?? DateTime.now()),
      dateEnd: _formatApiDateTime(state.dateEnd ?? DateTime.now()),
      keyWords: state.searchKeyword.isEmpty ? '' : state.searchKeyword,
      status: _formatStatuses(state.statuses),
    );

    res.fold(
      (err) {
        _log.logE('❌ getBorrowHistory failed: $err');
        emit(
          state.copyWith(
            status: BaseStateStatus.failed,
            message: err.getErrorMessage,
            isRefreshing: false,
          ),
        );
      },
      (items) {
        _log.logI('✅ getBorrowHistory success - total: ${items.length}');
        emit(
          state.copyWith(
            status: BaseStateStatus.success,
            items: items,
            isRefreshing: false,
          ),
        );
      },
    );
  }

  /// Đổi khoảng ngày lọc rồi tải lại danh sách.
  Future<void> _onChangeDateRange(
    Emitter<BorrowHistoryState> emit, {
    required DateTime dateStart,
    required DateTime dateEnd,
  }) async {
    emit(
      state.copyWith(
        dateStart: DateTime(dateStart.year, dateStart.month, dateStart.day),
        dateEnd: DateTime(dateEnd.year, dateEnd.month, dateEnd.day),
      ),
    );
    await _onFetch(emit);
  }

  /// Áp dụng toàn bộ bộ lọc rồi tải lại danh sách.
  Future<void> _onApplyFilter(
    Emitter<BorrowHistoryState> emit, {
    required String keyword,
    required List<int> statuses,
  }) async {
    emit(
      state.copyWith(
        searchKeyword: keyword.trim(),
        statuses: statuses.isEmpty ? const [1] : statuses,
      ),
    );
    await _onFetch(emit);
  }

  /// Format danh sách trạng thái thành chuỗi phân cách bằng dấu phẩy cho API.
  String _formatStatuses(List<int> statuses) {
    if (statuses.isEmpty) return '1';
    return statuses.join(',');
  }

  /// Format ngày theo `yyyy-MM-dd HH:mm:ss` đúng format API yêu cầu.
  String _formatApiDateTime(DateTime date) =>
      DateFormat('yyyy-MM-dd HH:mm:ss').format(date);

  //---(Selection)---//

  /// Bật / tắt chọn 1 phiếu.
  ///
  /// Phiếu đã ở trạng thái `Đăng ký trả` thì bỏ qua, không cho chọn lại.
  void _onToggleSelection(Emitter<BorrowHistoryState> emit, {required int id}) {
    if (id == 0) return;
    final isReturnRegistered = state.items.any(
      (e) => e.id == id && e.isReturnRegistered,
    );
    if (isReturnRegistered) return;
    final next = Set<int>.from(state.selectedIds);
    if (!next.remove(id)) next.add(id);
    emit(state.copyWith(selectedIds: next));
  }

  /// Chọn tất cả các phiếu có thể chọn đang hiển thị.
  ///
  /// Bỏ qua các phiếu đã ở trạng thái `Đăng ký trả`.
  void _onSelectAll(Emitter<BorrowHistoryState> emit) {
    final next = state.selectableVisibleItems
        .map((item) => item.id ?? 0)
        .where((id) => id != 0)
        .toSet();
    emit(state.copyWith(selectedIds: next));
  }

  /// Bỏ chọn tất cả.
  void _onClearSelection(Emitter<BorrowHistoryState> emit) {
    emit(state.copyWith(selectedIds: const {}));
  }

  //---(Return)---//

  /// Đăng ký trả sản phẩm không cần quét QR.
  ///
  /// Gọi `POST /borrow/return-productrtc` với `ForceReturnWithoutLocation` =
  /// true. Thành công → tải lại danh sách để cập nhật trạng thái phiếu.
  Future<void> _onReturnWithoutQr(
    Emitter<BorrowHistoryState> emit, {
    required int historyId,
  }) async {
    if (historyId == 0) return;
    await _returnIds(emit, [historyId]);
  }

  /// Đăng ký trả tất cả các phiếu đang chọn.
  Future<void> _onReturnSelected(Emitter<BorrowHistoryState> emit) async {
    await _returnIds(emit, state.selectedIds.toList(), clearSelection: true);
  }

  /// Đăng ký trả danh sách phiếu.
  ///
  /// Gọi API tuần tự từng phiếu, cập nhật tiến trình sau mỗi phiếu.
  ///
  /// - [clearSelection] = true → xóa lựa chọn sau khi đăng ký trả (dùng khi
  ///   đăng ký trả hàng loạt). Đăng ký trả 1 phiếu thì giữ nguyên lựa chọn.
  Future<void> _returnIds(
    Emitter<BorrowHistoryState> emit,
    List<int> ids, {
    bool clearSelection = false,
  }) async {
    if (ids.isEmpty) return;
    // Chặn double tap.
    if (state.isReturning) return;

    emit(
      state.copyWith(
        isReturning: true,
        returnTotal: ids.length,
        returnedCount: 0,
        returnFailedCount: 0,
        returnMessage: null,
      ),
    );

    var returned = 0;
    var failed = 0;
    String? errorMessage;

    for (final id in ids) {
      final res = await _repo.returnProduct(
        historyId: id,
        isAdmin: false,
        forceReturnWithoutLocation: true,
      );
      res.fold(
        (err) {
          _log.logE('❌ returnProduct failed id=$id: $err');
          errorMessage = err.getErrorMessage;
          failed++;
        },
        (_) {
          _log.logI('✅ returnProduct success id=$id');
          returned++;
        },
      );

      // Cập nhật tiến trình sau mỗi phiếu.
      emit(
        state.copyWith(
          returnedCount: returned,
          returnFailedCount: failed,
        ),
      );
    }

    final round = state.returnRound;
    emit(
      state.copyWith(
        selectedIds: clearSelection ? const {} : state.selectedIds,
        isReturning: false,
        returnMessage: failed > 0 ? errorMessage : null,
        returnRound: round + 1,
      ),
    );

    // Tải lại danh sách để cập nhật trạng thái phiếu (giữ list cũ trong lúc tải).
    await _onFetch(emit, silent: true);
  }
}
