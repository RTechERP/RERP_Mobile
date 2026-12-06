import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/network/errors/error.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_history_model.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_return_qr_model.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/service/borrow_history_service.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/repository/borrow_history_repo.dart';

/// Triển khai [BorrowHistoryRepo]: gọi service và map lỗi về [BaseError].
@LazySingleton(as: BorrowHistoryRepo)
class BorrowHistoryRepoImpl implements BorrowHistoryRepo {
  final BorrowHistoryService _service;

  BorrowHistoryRepoImpl(this._service);

  @override
  Future<Either<BaseError, List<BorrowHistoryItem>>> getBorrowHistory({
    required int userId,
    required String dateStart,
    required String dateEnd,
    String keyWords = '',
    int warehouseId = 0,
    String status = '1',
    int isDeleted = 0,
    int warehouseType = 0,
    int page = 1,
    int size = 9999999,
  }) async {
    try {
      final res = await _service.getBorrowHistory(
        userId: userId,
        dateStart: dateStart,
        dateEnd: dateEnd,
        keyWords: keyWords,
        warehouseId: warehouseId,
        status: status,
        isDeleted: isDeleted,
        warehouseType: warehouseType,
        page: page,
        size: size,
      );
      return right(res.data ?? const <BorrowHistoryItem>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, List<BorrowReturnItem>>> getReturnItemsByHistoryIds({
    required List<int> historyIds,
    required int warehouseId,
  }) async {
    try {
      final res = await _service.getReturnItemsByHistoryIds(
        historyIds: historyIds,
        warehouseId: warehouseId,
      );
      return right(res.data ?? const <BorrowReturnItem>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, List<BorrowReturnLocation>>> getReturnLocations({
    required int warehouseId,
  }) async {
    try {
      final res = await _service.getReturnLocations(warehouseId: warehouseId);
      return right(res.data ?? const <BorrowReturnLocation>[]);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, BorrowReturnLocationVerify>> verifyReturnLocation({
    required int historyId,
    required int productRtcQrCodeId,
    required int productRtcId,
    required String scannedLocationCode,
    required int warehouseId,
  }) async {
    try {
      final res = await _service.verifyReturnLocation(
        historyId: historyId,
        productRtcQrCodeId: productRtcQrCodeId,
        productRtcId: productRtcId,
        scannedLocationCode: scannedLocationCode,
        warehouseId: warehouseId,
      );
      return right(res.data ?? const BorrowReturnLocationVerify());
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, String>> saveDataProductQr({
    required List<BorrowReturnQrPayload> payload,
  }) async {
    try {
      final res = await _service.saveDataProductQr(payload: payload);
      if (res.status == 1) return right(res.message ?? 'Đăng ký trả thành công');

      return left(
        BaseError.httpInternalServerError(res.message ?? 'Đăng ký trả thất bại'),
      );
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }

  @override
  Future<Either<BaseError, int>> returnProduct({
    required int historyId,
    bool isAdmin = false,
    int modulaLocationDetailId = 0,
    bool forceReturnWithoutLocation = false,
  }) async {
    try {
      final res = await _service.returnProduct(
        historyId: historyId,
        isAdmin: isAdmin,
        modulaLocationDetailId: modulaLocationDetailId,
        forceReturnWithoutLocation: forceReturnWithoutLocation,
      );
      return right(res.data ?? historyId);
    } on DioException catch (e) {
      return left(e.baseError);
    } catch (e) {
      return left(BaseError.httpInternalServerError(e.toString()));
    }
  }
}
