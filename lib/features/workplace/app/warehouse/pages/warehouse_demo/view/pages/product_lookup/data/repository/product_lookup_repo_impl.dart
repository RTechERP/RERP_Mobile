import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/network/errors/error.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/service/product_lookup_service.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/repository/product_lookup_repo.dart';

/// Triển khai [ProductLookupRepo]: gọi service và map lỗi về [BaseError].
@LazySingleton(as: ProductLookupRepo)
class ProductLookupRepoImpl implements ProductLookupRepo {
  final ProductLookupService _service;

  ProductLookupRepoImpl(this._service);

  @override
  Future<Either<BaseError, List<ProductLookupRackShelf>>> getRackShelves({
    required int warehouseId,
    required int warehouseType,
  }) async {
    try {
      final res = await _service.getRackShelves(
        warehouseId: warehouseId,
        warehouseType: warehouseType,
      );
      return right(res.data ?? const <ProductLookupRackShelf>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, List<ProductLookupLocation>>> getAllLocations({
    required int warehouseId,
    required int warehouseType,
  }) async {
    try {
      final res = await _service.getAllLocations(
        warehouseId: warehouseId,
        warehouseType: warehouseType,
      );
      return right(res.data ?? const <ProductLookupLocation>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, List<ProductLookupItem>>> searchProductsByLocation({
    required int warehouseId,
    required int warehouseType,
    int rackId = 0,
    int shelfId = 0,
    int productLocationId = 0,
    String keyword = '',
  }) async {
    try {
      final res = await _service.searchProductsByLocation(
        warehouseId: warehouseId,
        warehouseType: warehouseType,
        rackId: rackId,
        shelfId: shelfId,
        productLocationId: productLocationId,
        keyword: keyword,
      );
      return right(res.data ?? const <ProductLookupItem>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, List<int>>> getQrcodeLocations({
    required int qrCodeId,
  }) async {
    try {
      final res = await _service.getQrcodeLocations(qrCodeId: qrCodeId);
      return right(res.data ?? const <int>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, bool>> assignQrcodeLocations({
    required int warehouseId,
    required List<int> productQrCodeIds,
    required List<int> locationIds,
    bool replaceExisting = true,
  }) async {
    try {
      final res = await _service.assignQrcodeLocations(
        warehouseId: warehouseId,
        productQrCodeIds: productQrCodeIds,
        locationIds: locationIds,
        replaceExisting: replaceExisting,
      );
      return right(res.data ?? false);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }
}
