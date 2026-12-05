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
    String status = '1,4',
    int isDeleted = 0,
    int warehouseType = 0,
    int page = 1,
    int size = 9999999,
  });
}
