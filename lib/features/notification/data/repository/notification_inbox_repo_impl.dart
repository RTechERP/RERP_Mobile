import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../base/network/errors/error.dart';
import '../../../../../../base/network/errors/extension.dart';
import '../../../../../../common/logger/index.dart';
import '../../notification_source.dart';
import '../datasource/models/notification_inbox_item.dart';
import '../datasource/service/notification_inbox_service.dart';
import 'notification_inbox_repo.dart';

/// Cài đặt [NotificationInboxRepo] trên các API đếm số việc cần xử lý.
///
/// Mỗi nguồn thông báo là một API riêng, nên chúng được gọi song song và
/// xử lý lỗi độc lập: một API chết chỉ làm mất số của nguồn đó, các nguồn
/// còn lại vẫn hiển thị bình thường.
///
/// Muốn thêm API thông báo mới: viết 1 hàm `_fetch...` trả về
/// [NotificationInboxItem] (hoặc null khi lỗi), rồi thêm vào `Future.wait`
/// trong [getUnreadItems]. Không cần sửa bloc hay UI.
@LazySingleton(as: NotificationInboxRepo)
class NotificationInboxRepoImpl implements NotificationInboxRepo {
  NotificationInboxRepoImpl(this._service, this._log);

  final NotificationInboxService _service;
  final LogUtils _log;

  /// Ngày bắt đầu lọc biên bản tài sản: lấy toàn bộ lịch sử.
  static const _assetDateStart = '1900-01-01';

  /// 0 = tất cả người nhận, -1 = tất cả loại biên bản.
  static const _allReceivers = 0;
  static const _allAssetCategories = -1;

  @override
  Future<Either<BaseError, List<NotificationInboxItem>>>
  getUnreadItems() async {
    final results = await Future.wait([
      _fetchAssetUnapprove(),
    ]);

    // Bỏ nguồn lỗi (null) hoặc không có việc nào (0).
    final items = results
        .whereType<NotificationInboxItem>()
        .where((item) => item.count > 0)
        .toList()
      ..sort((a, b) => b.count.compareTo(a.count));
    return right(items);
  }

  /// Tài sản chưa duyệt: số biên bản tài sản chưa xác nhận.
  ///
  /// Trả `null` khi gọi API thất bại.
  Future<NotificationInboxItem?> _fetchAssetUnapprove() async {
    final now = DateTime.now();
    final dateEnd =
        '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';

    try {
      final res = await _service.getAssetUnapproveQuantity(
        dateStart: _assetDateStart,
        dateEnd: dateEnd,
        receiverId: _allReceivers,
        assetCategory: _allAssetCategories,
      );
      if (res.status != 1 || res.data == null || res.data!.isEmpty) return null;
      final count = res.data!.first.totalUnapproved ?? 0;
      return NotificationInboxItem.fromSource(NotificationSource.asset, count);
    } on DioException catch (e) {
      _log.logE('❌ Get asset unapprove quantity failed: ${e.baseError}');
      return null;
    }
  }
}
