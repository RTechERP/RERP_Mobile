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

  /// Trạng thái đăng ký trả gửi lên API `save-data-product-qr`.
  static const int returnStatusRegister = 4;

  BorrowReturnQrBloc(this._repo, this._log)
    : super(const BorrowReturnQrState(status: BaseStateStatus.init)) {
    on<BorrowReturnQrEvent>((event, emit) async {
      await event.when(
        load: (historyIds) => _onLoad(emit, historyIds: historyIds),
        selectItem: (itemId) async => _onSelectItem(emit, itemId: itemId),
        scanQr: (itemId, code) async =>
            _onScanQr(emit, itemId: itemId, code: code),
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

  /// Xử lý 1 mã QR / mã nhập tay của phiếu đang chọn.
  ///
  /// Tự nhận diện mã đó là mã sản phẩm hay mã vị trí:
  /// - Khớp 1 trong các mã của sản phẩm (`ProductQRCode`, `ProductCode`,
  ///   `ProductCodeRTC`) → ghi nhận mã sản phẩm, không cần gọi API.
  /// - Còn lại là mã vị trí → gọi API `verify-return-location` để server đối
  ///   chiếu với vị trí quy định (server là nguồn chuẩn, trả kèm thông báo
  ///   tiếng Việt sẵn để hiển thị).
  ///
  /// Người dùng không cần chọn trước loại mã — chỉ quét / nhập là xong.
  Future<void> _onScanQr(
    Emitter<BorrowReturnQrState> emit, {
    required int itemId,
    required String code,
  }) async {
    final value = code.trim();
    if (value.isEmpty) return;

    final item = _findItem(itemId);
    if (item == null) return;

    /// Ưu tiên mã sản phẩm — mã sản phẩm không trùng với mã vị trí.
    if (item.matchesAnyProductCode(value)) {
      emit(
        state.copyWith(
          scannedProductCodes: {...state.scannedProductCodes, itemId: value},
          scanMessage: 'Đã quét mã sản phẩm [$value]',
          isScanMessageError: false,
          scanMessageRound: state.scanMessageRound + 1,
        ),
      );
      return;
    }

    /// Cần chuyển về mã vị trí trong DB trước, vì API đối chiếu theo mã lưu
    /// trong DB (không nhận prefix `LOC:`).
    final locationCode = _resolveLocationCode(value);
    if (locationCode == null) {
      /// Tem QR chỉ có mã kho (vd. `LOC:HN`) — không xác định được ô cụ thể
      /// nên không thể xác nhận vị trí trả.
      if (LocationCodeHelper.isWarehouseOnly(value)) {
        emit(
          state.copyWith(
            scanMessage: LocationCodeHelper.matchesWarehouse(value, 'HN')
                ? 'Tem QR [$value] chỉ có mã kho, không có mã vị trí '
                      '(cần quét tem vị trí để xác nhận)'
                : 'Tem QR [$value] không thuộc kho đang thao tác',
            isScanMessageError: true,
            scanMessageRound: state.scanMessageRound + 1,
          ),
        );
        return;
      }

      /// Mã không theo cấu trúc vị trí nào → không phải mã vị trí, cũng
      /// không khớp sản phẩm của phiếu.
      if (!_looksLikeLocation(value)) {
        emit(
          state.copyWith(
            scanMessage: 'Mã [$value] không khớp sản phẩm',
            isScanMessageError: true,
            scanMessageRound: state.scanMessageRound + 1,
          ),
        );
        return;
      }
    }

    final res = await _repo.verifyReturnLocation(
      historyId: item.historyProductRtcId ?? 0,
      productRtcQrCodeId: item.productRtcQrCodeId ?? 0,
      productRtcId: item.productRtcId ?? 0,
      scannedLocationCode: locationCode ?? value,
      warehouseId: warehouseId,
    );

    final error = res.fold((err) => err.getErrorMessage, (_) => null);
    if (error != null) {
      _log.logE('❌ verifyReturnLocation failed: $error');
      emit(
        state.copyWith(
          scanMessage: error,
          isScanMessageError: true,
          scanMessageRound: state.scanMessageRound + 1,
        ),
      );
      return;
    }

    final verify = res.fold((_) => const BorrowReturnLocationVerify(), (v) => v);

    /// Server trả `IsValid = false` kèm lý do cụ thể (sai vị trí, không tìm
    /// thấy vị trí...) — hiển thị nguyên văn message của server.
    if (verify.isValid != true) {
      emit(
        state.copyWith(
          scanMessage:
              verify.message ??
              'Mã [$value] không khớp vị trí quy định '
                  '[${item.expectedLocationText}]',
          isScanMessageError: true,
          scanMessageRound: state.scanMessageRound + 1,
        ),
      );
      return;
    }

    final display = (verify.scannedLocationCode ?? locationCode ?? value).trim();
    final serverMessage = (verify.message ?? '').trim();

    emit(
      state.copyWith(
        scannedLocationIds: {
          ...state.scannedLocationIds,
          itemId: verify.scannedLocationId ?? 0,
        },
        scannedLocationTexts: {...state.scannedLocationTexts, itemId: display},
        scanMessage: serverMessage.isEmpty
            ? 'Đã quét vị trí [$display]'
            : serverMessage,
        isScanMessageError: false,
        scanMessageRound: state.scanMessageRound + 1,
      ),
    );
  }

  /// Mã quét có cấu trúc vị trí kho hay không.
  ///
  /// Vị trí luôn có nhiều cấp (kệ - tầng - ô, hoặc kho - nhóm - kệ - tầng -
  /// ô), còn mã sản phẩm là 1 chuỗi liền. Dùng để phân biệt "mã vị trí sai
  /// định dạng" với "mã sản phẩm không khớp" khi báo lỗi.
  bool _looksLikeLocation(String code) {
    return LocationCodeHelper.segments(code).length >= 2;
  }

  /// Chuyển mã quét được về mã vị trí lưu trong DB.
  ///
  /// Tem QR có thể chứa mã đầy đủ (`LOC:HN.DEMO.K2.T7.VT2`) trong khi DB lưu
  /// mã rút gọn (`K2-T7.2`) — cần đối chiếu theo danh sách vị trí đã tải về.
  ///
  /// Trả về `null` nếu không khớp vị trí nào trong kho.
  String? _resolveLocationCode(String code) {
    final location = _findLocation(code);
    if (location != null) {
      final resolved = (location.locationCode ?? '').trim();
      if (resolved.isNotEmpty) return resolved;
    }

    /// Vị trí không có trong danh sách tải về — dựng mã theo chuẩn kho demo /
    /// AGV (`K<ke>-T<tang>.<vt>`) để server vẫn đối chiếu được.
    return _buildLocationCode(code);
  }

  /// Dựng mã vị trí chuẩn kho demo / AGV từ mã quét được.
  ///
  /// `K2.T3.VT6` / `LOC:HN.DEMO.K2-T3.6` → `K2-T3.6`.
  ///
  /// Trả về `null` nếu mã không theo cấu trúc kệ - tầng - vị trí.
  String? _buildLocationCode(String code) {
    final parts = LocationCodeHelper.segments(code);
    if (parts.length != 3) return null;

    final rack = parts[0];
    final tier = parts[1];
    final slot = parts[2];
    if (!RegExp(r'^K\d+$').hasMatch(rack)) return null;
    if (!RegExp(r'^T\d+$').hasMatch(tier)) return null;
    if (!RegExp(r'^\d+$').hasMatch(slot)) return null;

    return '$rack-$tier.$slot';
  }

  /// Tìm vị trí trong kho theo mã quét được.
  ///
  /// Đối chiếu lần lượt: mã vị trí, mã hiển thị, mã gốc và mã E-Ink.
  BorrowReturnLocation? _findLocation(String code) {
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

    return LocationCodeHelper.findBest(code, candidates);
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

    /// Gửi 1 lần toàn bộ sản phẩm đã quét đủ — server tự đăng ký trả từng
    /// bản ghi trong mảng.
    final payload = <BorrowReturnQrPayload>[];
    for (final item in state.items) {
      final itemId = item.key;
      payload.add(
        BorrowReturnQrPayload(
          id: item.historyProductRtcId,
          productRtcQrCodeId: item.productRtcQrCodeId,
          productRtcId: item.productRtcId,
          productLocationId: state.scannedLocationIds[itemId] ?? 0,
          status: returnStatusRegister,
          warehouseId: item.warehouseId ?? warehouseId,
        ),
      );
    }

    final res = await _repo.saveDataProductQr(payload: payload);
    final error = res.fold((err) => err.getErrorMessage, (_) => null);
    final serverMessage = res.fold((_) => null, (message) => message);

    emit(
      state.copyWith(
        isReturning: false,
        returnedCount: error == null ? state.items.length : 0,
        returnFailedCount: error == null ? 0 : state.items.length,
        returnMessage: error ?? serverMessage,
        returnRound: state.returnRound + 1,
      ),
    );
  }
}
