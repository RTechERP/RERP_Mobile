import 'package:dartz/dartz.dart';
import 'package:rtc_erp/base/network/errors/error.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_history_model.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_return_qr_model.dart';

/// Contract truy xuất lịch sử mượn sản phẩm.
abstract class BorrowHistoryRepo {
  /// Lấy danh sách phiếu mượn / trả sản phẩm theo bộ lọc.
  ///
  /// - [userId] id người dùng đang đăng nhập.
  /// - [status] danh sách trạng thái phiếu, phân cách bằng dấu phẩy.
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
  });

  /// Lấy danh sách sản phẩm trả theo các id phiếu mượn đã chọn.
  ///
  /// - [historyIds] danh sách id phiếu mượn.
  /// - [warehouseId] id kho.
  Future<Either<BaseError, List<BorrowReturnItem>>> getReturnItemsByHistoryIds({
    required List<int> historyIds,
    required int warehouseId,
  });

  /// Lấy danh sách toàn bộ vị trí trong kho.
  ///
  /// - [warehouseId] id kho.
  Future<Either<BaseError, List<BorrowReturnLocation>>> getReturnLocations({
    required int warehouseId,
  });

  /// Đối chiếu mã vị trí quét với vị trí quy định của phiếu.
  ///
  /// - [historyId] id lịch sử mượn (phiếu).
  /// - [productRtcQrCodeId] id mã QR sản phẩm.
  /// - [productRtcId] id sản phẩm RTC.
  /// - [scannedLocationCode] mã vị trí đã quét (mã trong DB).
  /// - [warehouseId] id kho.
  Future<Either<BaseError, BorrowReturnLocationVerify>> verifyReturnLocation({
    required int historyId,
    required int productRtcQrCodeId,
    required int productRtcId,
    required String scannedLocationCode,
    required int warehouseId,
  });

  /// Đăng ký trả sản phẩm có QR — lưu kèm mã QR sản phẩm + vị trí đã quét.
  ///
  /// Trả về thông báo của server khi thành công.
  ///
  /// - [payload] danh sách bản ghi cần đăng ký trả (1 bản ghi / sản phẩm).
  Future<Either<BaseError, String>> saveDataProductQr({
    required List<BorrowReturnQrPayload> payload,
  });

  /// Đăng ký trả sản phẩm (không cần QR).
  ///
  /// - [historyId] id lịch sử mượn cần đăng ký trả.
  /// - [forceReturnWithoutLocation] trả không cần quét QR xác nhận vị trí.
  Future<Either<BaseError, int>> returnProduct({
    required int historyId,
    bool isAdmin = false,
    int modulaLocationDetailId = 0,
    bool forceReturnWithoutLocation = false,
  });
}
