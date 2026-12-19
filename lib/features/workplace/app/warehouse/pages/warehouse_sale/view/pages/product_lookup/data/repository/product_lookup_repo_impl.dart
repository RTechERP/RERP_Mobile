import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/network/errors/error.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/service/product_lookup_service.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/repository/product_lookup_repo.dart';

/// Triển khai [ProductLookupSaleRepo]: gọi service và map lỗi về [BaseError].
@LazySingleton(as: ProductLookupSaleRepo)
class ProductLookupSaleRepoImpl implements ProductLookupSaleRepo {
  final ProductLookupSaleService _service;

  ProductLookupSaleRepoImpl(this._service);

  @override
  Future<Either<BaseError, List<SaleLocationNode>>> getLocations({
    required int warehouseId,
    int productGroupId = 0,
    String zoneName = '',
    String keyword = '',
  }) async {
    try {
      final res = await _service.getLocations(
        warehouseId: warehouseId,
        productGroupId: productGroupId,
        zoneName: zoneName,
        keyword: keyword,
      );
      return right(res.data ?? const <SaleLocationNode>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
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
  }) async {
    try {
      final res = await _service.searchProducts(
        warehouseId: warehouseId,
        productGroupId: productGroupId,
        zoneName: zoneName,
        rackName: rackName,
        aisleName: aisleName,
        floorName: floorName,
        rowName: rowName,
        locationId: locationId,
        keyword: keyword,
        includeUnassigned: includeUnassigned,
      );
      return right(res.data ?? const <SaleProduct>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, List<SaleAssignInventory>>> getInventoriesForAssign({
    required int warehouseId,
  }) async {
    try {
      final res = await _service.getInventoriesForAssign(
        warehouseId: warehouseId,
      );
      return right(res.data ?? const <SaleAssignInventory>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, SaleAssignResult>> assignProductLocations({
    required int warehouseId,
    required List<int> inventoryIds,
    required List<int> locationIds,
    required List<int> productSaleIds,
    bool replaceExisting = true,
  }) async {
    try {
      final res = await _service.assignProductLocations(
        warehouseId: warehouseId,
        inventoryIds: inventoryIds,
        locationIds: locationIds,
        productSaleIds: productSaleIds,
        replaceExisting: replaceExisting,
      );
      return right(res.data ?? const SaleAssignResult());
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }
}
