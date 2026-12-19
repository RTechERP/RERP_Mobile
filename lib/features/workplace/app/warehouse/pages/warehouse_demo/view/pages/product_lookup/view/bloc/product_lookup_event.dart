part of 'product_lookup_bloc.dart';

@freezed
class ProductLookupEvent with _$ProductLookupEvent {
  /// Tải (hoặc tải lại) cây kệ / giá / vị trí cùng toàn bộ sản phẩm kho.
  ///
  /// [resetFilter] = true → xoá bộ lọc vị trí cũ và quay về mặc định
  /// "vị trí chưa gán" (dùng khi vào lại màn từ menu chức năng).
  const factory ProductLookupEvent.fetch({@Default(false) bool resetFilter}) =
      _Fetch;

  /// Lọc theo từ khoá (mã / tên SP, serial, mã QR, mã vị trí).
  const factory ProductLookupEvent.search(String keyword) = _Search;

  /// Áp dụng bộ lọc vị trí đã chọn trong drawer (Kệ → Giá → Vị trí).
  ///
  /// Giá trị `null` ở mỗi cấp nghĩa là "không lọc ở cấp đó".
  /// [onlyUnassigned] = true → chỉ lấy sản phẩm chưa gán ô vị trí nào.
  const factory ProductLookupEvent.applyLocationFilter({
    required int? rackId,
    required int? shelfId,
    required int? locationId,
    @Default(false) bool onlyUnassigned,
  }) = _ApplyLocationFilter;

  /// Áp dụng bộ lọc từ bottom sheet (Kệ / Giá / Vị trí / từ khoá).
  ///
  /// Giá trị `null` ở mỗi cấp nghĩa là "không lọc ở cấp đó".
  const factory ProductLookupEvent.applyFilter({
    required int? rackId,
    required int? shelfId,
    required int? locationId,
    required String keyword,
  }) = _ApplyFilter;

  /// Quét mã QR / mã vị trí để tải danh sách sản phẩm của vị trí đó.
  ///
  /// [code] là nội dung quét được (mã vị trí hoặc mã QR sản phẩm).
  const factory ProductLookupEvent.scanQr(String code) = _ScanQr;

  /// Xoá thông báo kết quả quét (sau khi đã hiển thị).
  const factory ProductLookupEvent.clearScanMessage() = _ClearScanMessage;

  /// Xoá mã điền sẵn vào ô tìm kiếm của drawer sơ đồ vị trí.
  ///
  /// Được gọi sau khi drawer đã nhận & áp dụng mã → không điền lại lần sau.
  const factory ProductLookupEvent.clearDrawerSearch() = _ClearDrawerSearch;

  /// Tải danh sách mã QR của phạm vi vị trí đang chọn (màn chuyển vị trí).
  ///
  /// Gọi API `get-product-and-qrcode` rồi lọc lại theo [productsInSelectedScope]
  /// để chỉ giữ mã QR thuộc đúng vị trí đang chuyển.
  const factory ProductLookupEvent.loadTransferQr() = _LoadTransferQr;

  /// Chọn / bỏ chọn 1 mã QR sản phẩm cần chuyển vị trí.
  const factory ProductLookupEvent.toggleTransferQr(String qrLabel) =
      _ToggleTransferQr;

  /// Chọn tất cả mã QR sản phẩm của phạm vi vị trí đang chuyển.
  const factory ProductLookupEvent.selectAllTransferQr() = _SelectAllTransferQr;

  /// Bỏ chọn tất cả mã QR sản phẩm.
  const factory ProductLookupEvent.clearAllTransferQr() = _ClearAllTransferQr;

  /// Chọn / bỏ chọn 1 vị trí đích.
  const factory ProductLookupEvent.toggleTransferLocation(int locationId) =
      _ToggleTransferLocation;

  /// Xác nhận chuyển sản phẩm sang vị trí đã chọn.
  const factory ProductLookupEvent.confirmTransfer() = _ConfirmTransfer;
}
