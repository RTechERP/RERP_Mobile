import 'package:dartz/dartz.dart';
import 'package:rtc_erp/base/network/errors/error.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';

/// Contract truy xuất dữ liệu kiểm kê kho.
abstract class InventoryCheckSaleRepo {
  /// Lấy danh sách nhân viên được giao kiểm kê.
  /// Trả về [BaseError] khi API lỗi.
  Future<Either<BaseError, List<InventoryCheckSaleEmployee>>> getEmployees();

  /// Lấy danh sách kho dùng cho đợt kiểm kê (từ `get-warehouses`).
  Future<Either<BaseError, List<InventoryCheckSaleWarehouse>>> getWarehouses();

  /// Lấy danh sách nhóm sản phẩm (từ `product-group-new`).
  ///
  /// [warehouseId] null → lấy toàn bộ nhóm sản phẩm của mọi kho.
  Future<Either<BaseError, List<InventoryCheckSaleProductGroup>>>
  getProductGroups({required int? warehouseId});

  /// Lấy danh sách đợt kiểm kê trong khoảng ngày [dateStart] → [dateEnd]
  /// (định dạng `yyyy-MM-dd`).
  Future<Either<BaseError, List<InventoryCountSaleItem>>>
  getInventoryCountSales({required String dateStart, required String dateEnd});

  /// Sinh mã đợt kiểm kê theo ngày [date] (định dạng `yyyy-MM-dd`).
  Future<Either<BaseError, String>> generateCode({required String date});

  /// Tạo mới đợt kiểm kê.
  Future<Either<BaseError, InventoryCountSaleSaveResult>>
  saveInventoryCountSale({required InventoryCountSaleSavePayload payload});

  /// Lấy chi tiết một đợt kiểm kê theo [id] (dùng để fill màn chỉnh sửa).
  Future<Either<BaseError, InventoryCountSaleDetail>>
  getInventoryCountSaleById({required int id});

  /// Xoá một đợt kiểm kê theo [id] (kèm toàn bộ chi tiết liên quan).
  Future<Either<BaseError, bool>> deleteInventoryCountSale({required int id});

  /// Lấy phiếu kiểm kê theo [countId] kèm danh sách sản phẩm đã kiểm kê.
  Future<Either<BaseError, InventoryCountSaleSheet>>
  getInventoryCountSaleSheet({required int countId});

  /// Lấy nhóm sản phẩm RTC trong kho để bổ sung sản phẩm vào phiếu kiểm kê.
  Future<Either<BaseError, List<InventoryProductGroupRtcSale>>>
  getProductGroupRtcNew({required int warehouseId, required int warehouseType});

  /// Lưu kết quả kiểm kê thực tế cho các dòng sản phẩm trong phiếu.
  ///
  /// [changedItems] là danh sách dòng chi tiết cần cập nhật, mỗi dòng gồm
  /// `ID`, `ProductRTCID`, `QuantityActual`, `Note`.
  Future<Either<BaseError, bool>> saveCountDetails({
    required int countId,
    required List<Map<String, dynamic>> changedItems,
  });

  /// Xác nhận hoàn thành / mở lại một đợt kiểm kê theo [id].
  ///
  /// [isComplete] = `true` → hoàn thành, `false` → mở lại.
  Future<Either<BaseError, InventoryCountSaleDetail>> confirmComplete({
    required int id,
    required bool isComplete,
  });
}
