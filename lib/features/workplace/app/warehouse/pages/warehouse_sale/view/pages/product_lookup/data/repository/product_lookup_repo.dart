import 'package:dartz/dartz.dart';
import 'package:rtc_erp/base/network/errors/error.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';

/// Contract truy xuất dữ liệu tra cứu sản phẩm theo sơ đồ vị trí kho sale.
abstract class ProductLookupSaleRepo {
  /// Lấy sơ đồ vị trí kho (danh sách node phẳng, dựng cây ở bloc).
  Future<Either<BaseError, List<SaleLocationNode>>> getLocations({
    required int warehouseId,
    int productGroupId = 0,
    String zoneName = '',
    String keyword = '',
  });

  /// Tra cứu sản phẩm theo vị trí / nhóm sản phẩm / từ khoá.
  Future<Either<BaseError, List<SaleProduct>>> searchProducts({
    required int warehouseId,
    int productGroupId = 0,
    String zoneName = '',
    String rackName = '',
    String aisleName = '',
    String floorName = '',
    String rowName = '',
    int locationId = 0,
    String keyword = '',
    bool includeUnassigned = false,
  });

  /// Lấy danh sách sản phẩm tồn của kho để chọn khi chuyển đổi vị trí.
  Future<Either<BaseError, List<SaleAssignInventory>>> getInventoriesForAssign({
    required int warehouseId,
  });

  /// Gán sản phẩm tồn sang vị trí mới.
  ///
  /// [productSaleIds] là id sản phẩm sale tương ứng các dòng tồn đang chọn,
  /// [replaceExisting] mặc định `true` (thay thế vị trí cũ).
  Future<Either<BaseError, SaleAssignResult>> assignProductLocations({
    required int warehouseId,
    required List<int> inventoryIds,
    required List<int> locationIds,
    required List<int> productSaleIds,
    bool replaceExisting = true,
    List<SaleAssignLocationQuantity>? locationQuantities,
  });

  /// Danh sách vị trí hiện tại của 1 sản phẩm kèm tồn tại từng vị trí
  /// (`GET /SaleWarehouseLocation/get-product-locations` — MD mục 4.5).
  ///
  /// Ưu tiên truyền [inventoryId] nếu đã có; chưa có thì dùng
  /// [productSaleId] + [warehouseId].
  Future<Either<BaseError, List<SaleProductLocation>>> getProductLocations({
    required int warehouseId,
    int? productSaleId,
    int? inventoryId,
  });

  /// Gỡ 1 vị trí khỏi sản phẩm
  /// (`POST /SaleWarehouseLocation/remove-product-location` — MD mục 4.7).
  Future<Either<BaseError, bool>> removeProductLocation(
    SaleRemoveProductLocationRequest request,
  );
}
