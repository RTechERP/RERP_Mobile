part of 'inventory_check_bloc.dart';

@freezed
class InventoryCheckSaleEvent with _$InventoryCheckSaleEvent {
  /// Tải (hoặc tải lại) danh sách đợt kiểm kê theo khoảng ngày hiện tại.
  const factory InventoryCheckSaleEvent.fetch() = _Fetch;

  /// Tải danh sách nhân viên được giao kiểm kê.
  const factory InventoryCheckSaleEvent.fetchEmployees() = _FetchEmployees;

  /// Tải danh sách kho dùng cho đợt kiểm kê (`get-warehouses`).
  const factory InventoryCheckSaleEvent.fetchWarehouses() = _FetchWarehouses;

  /// Tìm theo từ khoá (mã đợt, tên đợt, tên NV, ghi chú). Lọc cục bộ.
  const factory InventoryCheckSaleEvent.search(String keyword) = _Search;

  /// Chọn nhân viên kiểm kê để lọc. `null` = không lọc theo nhân viên.
  const factory InventoryCheckSaleEvent.selectEmployee(int? employeeId) =
      _SelectEmployee;

  /// Lọc theo kho. `null` = tất cả kho.
  const factory InventoryCheckSaleEvent.changeWarehouseFilter(
    int? warehouseId,
  ) = _ChangeWarehouseFilter;

  /// Lọc danh sách đợt kiểm kê theo nhóm sản phẩm. `null` = tất cả nhóm.
  const factory InventoryCheckSaleEvent.changeProductGroupFilter(
    int? productGroupId,
  ) = _ChangeProductGroupFilter;

  /// Đổi khoảng ngày lọc và tải lại danh sách.
  const factory InventoryCheckSaleEvent.changeDateRange({
    required DateTime dateStart,
    required DateTime dateEnd,
  }) = _ChangeDateRange;

  /// Sinh mã đợt kiểm kê theo ngày đã chọn.
  const factory InventoryCheckSaleEvent.generateCode(DateTime date) =
      _GenerateCode;

  /// Lưu đợt kiểm kê mới.
  const factory InventoryCheckSaleEvent.save(
    InventoryCountSaleSavePayload payload,
  ) = _Save;

  /// Lấy chi tiết một đợt kiểm kê (dùng để fill màn chỉnh sửa).
  const factory InventoryCheckSaleEvent.getById(int id) = _GetById;

  /// Xoá một đợt kiểm kê (kèm toàn bộ chi tiết kiểm kê liên quan).
  const factory InventoryCheckSaleEvent.delete(int id) = _Delete;

  /// Lấy phiếu kiểm kê kèm danh sách sản phẩm đã kiểm kê.
  const factory InventoryCheckSaleEvent.fetchSheet(int countId) = _FetchSheet;

  /// Tải lại dữ liệu phiếu kiểm kê nhưng **giữ nguyên** trạng thái đang xem
  /// (nhóm sản phẩm, vị trí đang lọc, từ khoá, bộ lọc, nháp đã nhập).
  ///
  /// Dùng cho nút tải lại cây danh sách vị trí: chỉ đồng bộ lại số liệu từ
  /// server, không đưa người dùng về đầu flow.
  const factory InventoryCheckSaleEvent.reloadSheet() = _ReloadSheet;

  /// Chọn một vị trí cụ thể để lọc danh sách sản phẩm.
  ///
  /// [name] = `null` → bỏ lọc; [kNoLocationFilter] → sản phẩm chưa có vị trí;
  /// giá trị khác → đúng tên vị trí đó.
  const factory InventoryCheckSaleEvent.selectLocation(String? name) =
      _SelectLocation;

  /// Bỏ lọc theo vị trí (xem toàn bộ sản phẩm của đợt kiểm kê).
  const factory InventoryCheckSaleEvent.clearLocationFilter() =
      _ClearLocationFilter;

  /// Tìm kiếm trong danh sách sản phẩm của phiếu (lọc cục bộ).
  const factory InventoryCheckSaleEvent.searchSheet(String keyword) =
      _SearchSheet;

  /// Đổi bộ lọc sắp xếp danh sách sản phẩm của phiếu (lọc cục bộ).
  ///
  /// `null` = không lọc (hiển thị tất cả).
  const factory InventoryCheckSaleEvent.filterSheet(
    InventoryCheckSaleSheetFilter? filter,
  ) = _FilterSheet;

  /// Lọc danh sách sản phẩm của phiếu theo nhóm sản phẩm.
  ///
  /// Dùng khi chọn nhóm ở tab "Nhóm SP". `null` = không lọc theo nhóm.
  const factory InventoryCheckSaleEvent.filterSheetProductGroup(int? groupId) =
      _FilterSheetProductGroup;

  /// Lưu kết quả kiểm kê thực tế cho các dòng sản phẩm trong phiếu.
  ///
  /// [changedItems] là danh sách dòng chi tiết cần cập nhật, mỗi dòng gồm
  /// `ID`, `ProductSaleID`, `QuantityActual`, `Note`. [submittedRowKeys] là
  /// khoá các dòng nháp đã gửi (chỉ xoá đúng những dòng này khi lưu thành
  /// công, giữ lại nháp của vị trí khác).
  const factory InventoryCheckSaleEvent.saveCountDetails({
    required int countId,
    required List<Map<String, dynamic>> changedItems,
    @Default(<String>[]) List<String> submittedRowKeys,
  }) = _SaveCountDetails;

  /// Cập nhật nháp kết quả kiểm kê của 1 dòng sản phẩm (chưa gửi lên server).
  ///
  /// Nháp được giữ trong state đến khi người dùng bấm nút "Xác nhận đã kiểm
  /// vị trí" thì mới gửi toàn bộ lên API `save-count-details`.
  const factory InventoryCheckSaleEvent.stageCountDetail(
    InventoryCountSaleStagedEdit edit,
  ) = _StageCountDetail;

  /// Xoá nháp của 1 dòng sản phẩm (khi người dùng huỷ nhập).
  const factory InventoryCheckSaleEvent.unstageCountDetail(String rowKey) =
      _UnstageCountDetail;

  /// Xoá toàn bộ nháp kết quả kiểm kê (sau khi lưu thành công).
  const factory InventoryCheckSaleEvent.clearStagedCountDetails() =
      _ClearStagedCountDetails;

  /// Ghi nhận 1 lượt quét trúng sản phẩm: cộng 1 vào số lượng thực tế trong
  /// nháp và đưa sản phẩm lên đầu danh sách.
  ///
  /// Gộp chung một event để phép cộng dồn luôn dựa trên state mới nhất của
  /// BLoC — đọc state ở UI rồi gửi event riêng sẽ mất lượt khi quét liên tiếp.
  const factory InventoryCheckSaleEvent.countScannedItem(
    InventoryCountSaleSheetItem item,
  ) = _CountScannedItem;

  /// Tìm đợt kiểm kê theo mã đợt vừa quét (barcode/QR in trên phiếu).
  ///
  /// Kết quả trả về qua [InventoryCheckSaleState.openedCountFromScan] để UI mở
  /// thẳng màn chi tiết phiếu; không tìm thấy thì qua
  /// [InventoryCheckSaleState.scanCountMessage].
  const factory InventoryCheckSaleEvent.findCountByCode(String code) =
      _FindCountByCode;

  /// Xoá cờ đợt kiểm kê đã mở từ quét + thông báo quét (sau khi UI xử lý).
  const factory InventoryCheckSaleEvent.clearScanCountResult() =
      _ClearScanCountResult;

  /// Xác nhận hoàn thành / mở lại một đợt kiểm kê.
  ///
  /// [isComplete] = `true` → hoàn thành, `false` → mở lại.
  const factory InventoryCheckSaleEvent.confirmComplete({
    required int id,
    required bool isComplete,
  }) = _ConfirmComplete;
}
