import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/network/errors/error.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/service/inventory_check_service.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/repository/inventory_check_repo.dart';

/// Triển khai [InventoryCheckSaleRepo]: gọi service và map lỗi về [BaseError].
@LazySingleton(as: InventoryCheckSaleRepo)
class InventoryCheckSaleRepoImpl implements InventoryCheckSaleRepo {
  final InventoryCheckSaleService _service;

  InventoryCheckSaleRepoImpl(this._service);

  @override
  Future<Either<BaseError, List<InventoryCheckSaleEmployee>>>
  getEmployees() async {
    try {
      final res = await _service.getEmployees();
      return right(res.data ?? const <InventoryCheckSaleEmployee>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, List<InventoryCheckSaleWarehouse>>>
  getWarehouses() async {
    try {
      final res = await _service.getWarehouses();
      return right(res.data ?? const <InventoryCheckSaleWarehouse>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, List<InventoryCountSaleItem>>>
  getInventoryCountSales({
    required String dateStart,
    required String dateEnd,
  }) async {
    try {
      final res = await _service.getInventoryCountSales(
        dateStart: dateStart,
        dateEnd: dateEnd,
      );
      return right(res.data ?? const <InventoryCountSaleItem>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, String>> generateCode({required String date}) async {
    try {
      final res = await _service.generateCode(date: date);
      return right(res.data ?? '');
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, InventoryCountSaleSaveResult>>
  saveInventoryCountSale({
    required InventoryCountSaleSavePayload payload,
  }) async {
    try {
      final res = await _service.saveInventoryCountSale(payload: payload);
      return right(res.data ?? const InventoryCountSaleSaveResult());
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, InventoryCountSaleDetail>>
  getInventoryCountSaleById({required int id}) async {
    try {
      final res = await _service.getInventoryCountSaleById(id: id);
      return right(res.data ?? const InventoryCountSaleDetail());
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, bool>> deleteInventoryCountSale({
    required int id,
  }) async {
    try {
      final res = await _service.deleteInventoryCountSale(id: id);
      return right(res.data ?? false);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, InventoryCountSaleSheet>>
  getInventoryCountSaleSheet({required int countId}) async {
    try {
      final res = await _service.getInventoryCountSaleSheet(countId: countId);
      return right(res.data ?? const InventoryCountSaleSheet());
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, InventoryLocationSaleProgress>>
  getLocationProgressMobile({
    required int countId,
    int warehouseId = 0,
    int modulaLocationId = -1,
    String? keyword,
  }) async {
    try {
      final res = await _service.getLocationProgressMobile(
        countId: countId,
        warehouseId: warehouseId,
        modulaLocationId: modulaLocationId,
        keyword: keyword,
      );
      return right(res.data ?? const InventoryLocationSaleProgress());
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, InventoryCountSaleSheet>> getInventorySheetMobile({
    required int countId,
    String? keyword,
    int? productGroupId,
    int productLocationId = -1,
    int modulaLocationId = -1,
    int modulaLocationDetailId = -1,
  }) async {
    try {
      final res = await _service.getInventorySheetMobile(
        countId: countId,
        keyword: keyword,
        productGroupId: productGroupId,
        productLocationId: productLocationId,
        modulaLocationId: modulaLocationId,
        modulaLocationDetailId: modulaLocationDetailId,
      );
      return right(res.data ?? const InventoryCountSaleSheet());
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, List<InventoryProductGroupRtcSale>>>
  getProductGroupRtcNew({
    required int warehouseId,
    required int warehouseType,
  }) async {
    try {
      final res = await _service.getProductGroupRtcNew(
        warehouseId: warehouseId,
        warehouseType: warehouseType,
      );
      return right(res.data ?? const <InventoryProductGroupRtcSale>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, bool>> saveCountDetails({
    required int countId,
    required List<Map<String, dynamic>> changedItems,
  }) async {
    try {
      final res = await _service.saveCountDetails(
        countId: countId,
        changedItems: changedItems,
      );
      return right(res.data ?? false);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, InventoryCountSaleDetail>> confirmComplete({
    required int id,
    required bool isComplete,
  }) async {
    try {
      final res = await _service.confirmComplete(
        id: id,
        isComplete: isComplete,
      );
      return right(res.data ?? const InventoryCountSaleDetail());
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }
}
