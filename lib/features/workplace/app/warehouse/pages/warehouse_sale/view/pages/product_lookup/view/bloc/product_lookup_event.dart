part of 'product_lookup_bloc.dart';

@freezed
class ProductLookupSaleEvent with _$ProductLookupSaleEvent {
  /// Tải (hoặc tải lại) sơ đồ vị trí + danh sách sản phẩm trong kho.
  ///
  /// [resetFilter] = true → xoá bộ lọc cũ khi vào lại màn từ menu chức năng.
  const factory ProductLookupSaleEvent.fetch({@Default(false) bool resetFilter}) =
      _Fetch;

  /// Chọn 1 node vị trí trên cây (null = tất cả) → tải sản phẩm thuộc node đó.
  const factory ProductLookupSaleEvent.selectLocation(int? locationId) =
      _SelectLocation;

  /// Áp dụng bộ lọc từ bottom sheet.
  ///
  /// [locationId] null = tất cả vị trí, [productGroupId] = 0 là tất cả nhóm.
  /// [includeUnassigned] = true → lấy cả sản phẩm chưa gán vị trí.
  const factory ProductLookupSaleEvent.applyFilter({
    required int? locationId,
    required int productGroupId,
    required String keyword,
    required bool includeUnassigned,
  }) = _ApplyFilter;

  /// Lọc theo từ khoá (mã / tên SP, mã mới, hãng...).
  const factory ProductLookupSaleEvent.search(String keyword) = _Search;

  /// Bật / tắt việc lấy cả sản phẩm chưa gán vị trí.
  const factory ProductLookupSaleEvent.toggleIncludeUnassigned() =
      _ToggleIncludeUnassigned;

  /// Quét mã QR / mã vị trí để chọn nhanh node vị trí tương ứng.
  const factory ProductLookupSaleEvent.scanQr(String code) = _ScanQr;

  /// Xoá thông báo kết quả quét (sau khi đã hiển thị).
  const factory ProductLookupSaleEvent.clearScanMessage() = _ClearScanMessage;

  /// Xoá mã điền sẵn vào ô tìm kiếm của drawer sơ đồ vị trí.
  const factory ProductLookupSaleEvent.clearDrawerSearch() = _ClearDrawerSearch;
}
