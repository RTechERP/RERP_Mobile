import 'package:dartz/dartz.dart';
import 'package:rtc_erp/base/network/errors/error.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';

/// Contract truy xuất dữ liệu tra cứu sản phẩm theo vị trí kho.
abstract class ProductLookupRepo {
  /// Lấy danh sách kệ & giá để đồ để dựng cây lọc.
  Future<Either<BaseError, List<ProductLookupRackShelf>>> getRackShelves({
    required int warehouseId,
    required int warehouseType,
  });

  /// Lấy danh sách toàn bộ vị trí / hộp trong kho.
  Future<Either<BaseError, List<ProductLookupLocation>>> getAllLocations({
    required int warehouseId,
    required int warehouseType,
  });

  /// Tra cứu sản phẩm theo kệ / giá / vị trí / từ khoá.
  Future<Either<BaseError, List<ProductLookupItem>>> searchProductsByLocation({
    required int warehouseId,
    required int warehouseType,
    int rackId = 0,
    int shelfId = 0,
    int productLocationId = 0,
    String keyword = '',
  });

  /// Lấy danh sách id vị trí hiện tại của 1 mã QR sản phẩm.
  Future<Either<BaseError, List<int>>> getQrcodeLocations({
    required int qrCodeId,
  });

  /// Gán mã QR sản phẩm sang vị trí mới (xác nhận chuyển vị trí).
  Future<Either<BaseError, bool>> assignQrcodeLocations({
    required int warehouseId,
    required List<int> productQrCodeIds,
    required List<int> locationIds,
    bool replaceExisting = true,
  });
}
