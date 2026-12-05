import 'package:bloc/bloc.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/bloc/index.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/common/helpers/location_code_helper.dart';
import 'package:rtc_erp/common/logger/index.dart';

import '../../data/datasource/models/borrow_return_qr_model.dart';
import '../../data/repository/borrow_history_repo.dart';

part 'borrow_return_qr_event.dart';
part 'borrow_return_qr_state.dart';
part 'borrow_return_qr_bloc.freezed.dart';
part 'borrow_return_qr_bloc.g.dart';

/// Bloc quản lý màn đăng ký trả có quét QR.
///
/// Tải danh sách sản phẩm cần trả (theo các id phiếu đã chọn) + danh sách vị
/// trí trong kho, sau đó đối chiếu mã QR sản phẩm và mã QR vị trí người dùng quét
/// (hoặc nhập tay) với dữ liệu để đánh dấu đã xác nhận.
///
/// Mỗi phiếu (sản phẩm) giữ state quét riêng biệt: người dùng bấm vào phiếu nào
/// thì mọi thao tác quét / nhập tay chỉ tác động lên phiếu đó.
@injectable
class BorrowReturnQrBloc
    extends BaseBloc<BorrowReturnQrEvent, BorrowReturnQrState> {
  final BorrowHistoryRepo _repo;
  final LogUtils _log;

  /// Id kho dùng cho các API vị trí / sản phẩm trả.
  static const int warehouseId = 1;

  BorrowReturnQrBloc(this._repo, this._log)
    : super(const BorrowReturnQrState(status: BaseStateStatus.init)) {
    on<BorrowReturnQrEvent>((event, emit) async {
      await event.when(
        load: (historyIds) => _onLoad(emit, historyIds: historyIds),
        selectItem: (itemId) async => _onSelectItem(emit, itemId: itemId),
        scanProductQr: (itemId, code) async =>
            _onScanProductQr(emit, itemId: itemId, code: code),
        scanLocationQr: (itemId, code) async =>
            _onScanLocationQr(emit, itemId: itemId, code: code),
        submit: () => _onSubmit(emit),
      );
    });
  }

  /// Tải sản phẩm cần trả + danh sách vị trí kho.
  Future<void> _onLoad(
    Emitter<BorrowReturnQrState> emit, {
    required List<int> historyIds,
  }) async {
    emit(state.copyWith(status: BaseStateStatus.loading));

    final itemsRes = await _repo.getReturnItemsByHistoryIds(
      historyIds: historyIds,
      warehouseId: warehouseId,
    );
    final locationsRes = await _repo.getReturnLocations(warehouseId: warehouseId);

    final itemsError = itemsRes.fold((err) => err.getErrorMessage, (_) => null);
    if (itemsError != null) {
      _log.logE('❌ getReturnItemsByHistoryIds failed: $itemsError');
      emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: itemsError,
        ),
      );
      return;
    }

    final locationsError = locationsRes.fold(
      (err) => err.getErrorMessage,
      (_) => null,
    );
    if (locationsError != null) {
      _log.logE('❌ getReturnLocations failed: $locationsError');
      emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: locationsError,
        ),
      );
      return;
    }

    final items = itemsRes.fold((_) => const <BorrowReturnItem>[], (v) => v);
    final locations = locationsRes.fold(
      (_) => const <BorrowReturnLocation>[],
      (v) => v,
    );

    emit(
      state.copyWith(
        status: BaseStateStatus.success,
        items: items,
        locations: locations,
        selectedItemId: items.isEmpty ? null : items.first.key,
      ),
    );
  }

  /// Chọn phiếu (sản phẩm) đang thao tác.
  void _onSelectItem(
    Emitter<BorrowReturnQrState> emit, {
    required int itemId,
  }) {
    if (state.selectedItemId == itemId) return;

    emit(state.copyWith(selectedItemId: itemId));
  }

  /// Đối chiếu mã QR sản phẩm với phiếu đang chọn.
  ///
  /// QR vật lý dán trên sản phẩm có thể chứa `ProductQRCode` (mã QR nội bộ),
  /// `ProductCode` (mã sản phẩm) hoặc `ProductCodeRTC` (mã nội bộ) — chấp
  /// nhận cả 3 để không phụ thuộc loại tem đang dán.
  void _onScanProductQr(
    Emitter<BorrowReturnQrState> emit, {
    required int itemId,
    required String code,
  }) {
    final value = code.trim();
    if (value.isEmpty) return;

    final item = _findItem(itemId);
    if (item == null) return;

    if (!item.matchesAnyProductCode(value)) {
      emit(
        state.copyWith(
          productScanErrors: {
            ...state.productScanErrors,
            itemId: 'Mã QR không khớp với phiếu đang chọn',
          },
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        scannedProductCodes: {...state.scannedProductCodes, itemId: value},
        productScanErrors: {...state.productScanErrors}..remove(itemId),
      ),
    );
  }

  /// Đối chiếu mã QR vị trí với danh sách vị trí trong kho.
  void _onScanLocationQr(
    Emitter<BorrowReturnQrState> emit, {
    required int itemId,
    required String code,
  }) {
    final value = code.trim();
    if (value.isEmpty) return;

    if (_findItem(itemId) == null) return;

    final candidates = <MapEntry<String, BorrowReturnLocation>>[];
    for (final location in state.locations) {
      for (final raw in [
        location.locationCode,
        location.locationCodeDisplay,
        location.rawLocationCode,
        location.eInkCode,
      ]) {
        final text = (raw ?? '').trim();
        if (text.isNotEmpty) candidates.add(MapEntry(text, location));
      }
    }

    final location = LocationCodeHelper.findBest(value, candidates);
    if (location == null) {
      emit(
        state.copyWith(
          locationScanErrors: {
            ...state.locationScanErrors,
            itemId: 'Mã QR không khớp vị trí nào trong kho',
          },
        ),
      );
      return;
    }

    final display = (location.locationCode ?? location.locationName ?? '')
        .trim();

    emit(
      state.copyWith(
        scannedLocationIds: {
          ...state.scannedLocationIds,
          itemId: location.id ?? 0,
        },
        scannedLocationTexts: {...state.scannedLocationTexts, itemId: display},
        locationScanErrors: {...state.locationScanErrors}..remove(itemId),
      ),
    );
  }

  /// Tìm phiếu theo khoá.
  BorrowReturnItem? _findItem(int itemKey) {
    for (final item in state.items) {
      if (item.key == itemKey) return item;
    }
    return null;
  }

  /// Đăng ký trả toàn bộ sản phẩm đã quét đủ QR + vị trí.
  Future<void> _onSubmit(Emitter<BorrowReturnQrState> emit) async {
    if (state.isReturning) return;

    final pending = state.pendingItems;
    if (pending.isNotEmpty) {
      emit(
        state.copyWith(
          submitError:
              'Còn ${pending.length} sản phẩm chưa quét đủ mã QR sản phẩm và vị trí',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isReturning: true,
        submitError: null,
        returnTotal: state.items.length,
        returnedCount: 0,
        returnFailedCount: 0,
      ),
    );

    var returned = 0;
    var failed = 0;
    String? errorMessage;

    for (final item in state.items) {
      final itemId = item.key;
      final res = await _repo.returnProduct(
        historyId: item.historyProductRtcId ?? 0,
        isAdmin: false,
        modulaLocationDetailId: state.scannedLocationIds[itemId] ?? 0,
        forceReturnWithoutLocation: false,
      );
      res.fold(
        (err) {
          _log.logE('❌ returnProduct failed id=$itemId: $err');
          errorMessage = err.getErrorMessage;
          failed++;
        },
        (_) {
          _log.logI('✅ returnProduct success id=$itemId');
          returned++;
        },
      );

      emit(
        state.copyWith(
          returnedCount: returned,
          returnFailedCount: failed,
        ),
      );
    }

    emit(
      state.copyWith(
        isReturning: false,
        returnMessage: failed > 0 ? errorMessage : null,
        returnRound: state.returnRound + 1,
      ),
    );
  }
}
