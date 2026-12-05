import 'package:dartz/dartz.dart';
import 'package:rtc_erp/base/network/errors/error.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_history_model.dart';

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
