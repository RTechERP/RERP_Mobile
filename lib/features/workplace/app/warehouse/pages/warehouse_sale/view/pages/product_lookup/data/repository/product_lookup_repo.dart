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
}
