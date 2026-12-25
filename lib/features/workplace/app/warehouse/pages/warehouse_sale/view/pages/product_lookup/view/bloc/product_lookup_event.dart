part of 'product_lookup_bloc.dart';

@freezed
class ProductLookupSaleEvent with _$ProductLookupSaleEvent {
  /// Đặt kho đang thao tác theo khu vực đã chọn từ menu (HN/HCM/BN...).
  ///
  /// Không gọi API: chỉ cập nhật [warehouseId] trong state, lần `fetch` kế
  /// tiếp sẽ dùng kho mới.
  const factory ProductLookupSaleEvent.setWarehouse(int warehouseId) =
      _SetWarehouse;

  /// Tải (hoặc tải lại) sơ đồ vị trí + danh sách sản phẩm trong kho.
  ///
  /// [resetFilter] = true → xoá bộ lọc cũ khi vào lại màn từ menu chức năng.
  const factory ProductLookupSaleEvent.fetch({
    @Default(false) bool resetFilter,
  }) = _Fetch;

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

  /// Tải danh sách sản phẩm tồn để chọn khi chuyển đổi vị trí.
  const factory ProductLookupSaleEvent.loadAssignInventories() =
      _LoadAssignInventories;

  /// Lọc danh sách sản phẩm tồn theo từ khoá (mã / tên SP, mã mới, ô lưu...).
  const factory ProductLookupSaleEvent.searchAssignInventories(String keyword) =
      _SearchAssignInventories;

  /// Lọc danh sách sản phẩm tồn theo nhóm sản phẩm (null = hiện tất cả).
  const factory ProductLookupSaleEvent.selectAssignProductGroup(
    int? productGroupId,
  ) = _SelectAssignProductGroup;

  /// Chọn / bỏ chọn 1 sản phẩm tồn theo `InventoryID`.
  const factory ProductLookupSaleEvent.toggleAssignInventory(int inventoryId) =
      _ToggleAssignInventory;

  /// Chọn tất cả sản phẩm tồn đang có trong danh sách.
  const factory ProductLookupSaleEvent.selectAllAssignInventories() =
      _SelectAllAssignInventories;

  /// Bỏ chọn tất cả sản phẩm tồn.
  const factory ProductLookupSaleEvent.clearAllAssignInventories() =
      _ClearAllAssignInventories;

  /// Chọn / bỏ chọn 1 vị trí đích.
  const factory ProductLookupSaleEvent.toggleAssignLocation(int locationId) =
      _ToggleAssignLocation;

  /// Lọc danh sách tồn theo có/không có tồn (chỉ lọc cục bộ, không gọi API).
  const factory ProductLookupSaleEvent.selectAssignStockFilter(
    SaleAssignStockFilter filter,
  ) = _SelectAssignStockFilter;

  /// Lưu phân bổ số lượng thủ kho vừa nhập (key `<InventoryID>|<LocationID>`).
  ///
  /// Sheet nhập chỉ trả về khi mọi sản phẩm còn tồn đã phân bổ đủ và tổng
  /// đúng bằng số tồn; bloc vẫn validate lại trước khi gửi API.
  const factory ProductLookupSaleEvent.setAssignQuantities(
    Map<String, double> quantities,
  ) = _SetAssignQuantities;

  /// Quét mã sản phẩm (`ProductNewCode`) để chọn nhanh sản phẩm cần chuyển.
  ///
  /// Mã từ camera (mobile) hay trigger PDA đều đi qua event này: bloc tìm
  /// các dòng khớp mã trong toàn bộ danh sách tồn đã tải và chọn các dòng
  /// khớp, giữ nguyên danh sách/bộ lọc đang hiển thị.
  const factory ProductLookupSaleEvent.scanAssignProductCode(String code) =
      _ScanAssignProductCode;

  /// Xác nhận chuyển các sản phẩm tồn đã chọn sang vị trí đích đã chọn.
  const factory ProductLookupSaleEvent.confirmAssign() = _ConfirmAssign;

  /// Xoá thông báo của bước chuyển đổi (sau khi đã hiển thị).
  const factory ProductLookupSaleEvent.clearAssignMessage() =
      _ClearAssignMessage;
}

