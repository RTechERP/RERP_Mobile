import 'package:dartz/dartz.dart';

import '../../../../../../base/network/errors/error.dart';
import '../datasource/models/notification_inbox_item.dart';

/// Hợp đồng lấy danh sách việc cần xử lý cho chuông thông báo.
///
/// Trả về danh sách [NotificationInboxItem] đã chuẩn hoá để UI không phải
/// biết dữ liệu đến từ API nào.
abstract class NotificationInboxRepo {
  /// Các việc chưa xử lý, mỗi nguồn một item.
  ///
  /// Nguồn nào gọi API lỗi sẽ không có mặt trong danh sách (coi như 0) thay
  /// vì làm hỏng toàn bộ chuông.
  Future<Either<BaseError, List<NotificationInboxItem>>> getUnreadItems();
}
