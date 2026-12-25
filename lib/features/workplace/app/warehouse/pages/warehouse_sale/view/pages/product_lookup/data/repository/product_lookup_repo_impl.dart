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

  /// Cache tồn theo kho (MD mục 4.4): API này tải toàn bộ tồn của kho nên
  /// dùng lại bản đã tải trong cùng phiên; xoá cache sau mỗi lần gán/gỡ
  /// vị trí thành công để lần sau đọc `LocationIDs`/`LocationQty` mới nhất.
  final Map<int, List<SaleAssignInventory>> _inventoriesCache = {};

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
    final cached = _inventoriesCache[warehouseId];
    if (cached != null && cached.isNotEmpty) return right(cached);
    try {
      final res = await _service.getInventoriesForAssign(
        warehouseId: warehouseId,
      );
      final data = res.data ?? const <SaleAssignInventory>[];
      if (data.isNotEmpty) _inventoriesCache[warehouseId] = data;
      return right(data);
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
    List<SaleAssignLocationQuantity>? locationQuantities,
  }) async {
    try {
      final res = await _service.assignProductLocations(
        warehouseId: warehouseId,
        inventoryIds: inventoryIds,
        locationIds: locationIds,
        productSaleIds: productSaleIds,
        replaceExisting: replaceExisting,
        locationQuantities: locationQuantities,
      );
      // Gán xong thì LocationIDs trên server đã đổi → bỏ cache tồn.
      _inventoriesCache.remove(warehouseId);
      return right(res.data ?? const SaleAssignResult());
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }
  @override
  Future<Either<BaseError, List<SaleProductLocation>>> getProductLocations({
    required int warehouseId,
    int? productSaleId,
    int? inventoryId,
  }) async {
    try {
      final res = await _service.getProductLocations(
        warehouseId: warehouseId,
        productSaleId: productSaleId,
        inventoryId: inventoryId,
      );
      return right(res.data ?? const <SaleProductLocation>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, bool>> removeProductLocation(
    SaleRemoveProductLocationRequest request,
  ) async {
    try {
      final res = await _service.removeProductLocation(request);
      _inventoriesCache.clear();
      return right(res.data ?? false);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

}
