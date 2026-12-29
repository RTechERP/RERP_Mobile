import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/app_theme/index.dart';
import '../../data/datasource/models/notification_inbox_item.dart';
import '../bloc/notification_inbox_bloc.dart';

/// Chuông thông báo trên thanh tiêu đề Bảng tin.
///
/// Badge đỏ chỉ hiện khi có ít nhất một việc cần xử lý. Bấm chuông mở sheet
/// nhóm theo nguồn để người dùng phân biệt được thông báo đến từ chức năng nào.
class NotificationBellButton extends StatelessWidget {
  const NotificationBellButton({super.key, this.iconColor});

  /// Màu icon, mặc định lấy theo theme của màn hình đang đặt chuông.
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationInboxBloc, NotificationInboxState>(
      // Chỉ vẽ lại khi số trên badge đổi.
      buildWhen: (previous, current) =>
          previous.totalCount != current.totalCount,
      builder: (context, state) {
        final totalCount = state.totalCount;

        return Container(
          // Chừa chỗ cho badge thò ra ngoài khung tròn ở góc trên phải
          // (badge rộng nhất khi hiển thị "99+").
          margin: const EdgeInsets.only(right: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          // Badge bọc ngoài IconButton để neo vào góc khung tròn 34px thay vì
          // góc icon 18px, tránh badge đè lên chính chuông.
          child: Badge.count(
            count: totalCount,
            maxCount: 99,
            // Không có thông báo thì ẩn hẳn badge.
            isLabelVisible: totalCount > 0,
            backgroundColor: AppColors.alert,
            textColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 3),
            textStyle: const TextStyle(
              fontSize: 8,
              height: 1.1,
              fontWeight: FontWeight.w700,
            ),
            // Đẩy badge lên trên khung tròn để không cắt vào chuông 18px
            // bên trong; Container không clip nên badge vẫn vẽ được.
            alignment: Alignment.topRight,
            offset: const Offset(6, -8),
            child: IconButton(
              onPressed: () => NotificationInboxSheet.show(context),
              tooltip: 'Thông báo',
              // Thu icon về cùng cỡ 34x34 với ô icon ở title thay vì 48 mặc
              // định (Material 3 tự nới hit area lên 48 qua tapTargetSize).
              style: IconButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(34, 34),
                maximumSize: const Size(34, 34),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon: Icon(
                totalCount > 0
                    ? Icons.notifications_active
                    : Icons.notifications_none,
                size: 18,
                color: totalCount > 0
                    ? AppColors.alert
                    : iconColor ?? AppColors.heading,
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Sheet nhóm thông báo theo nguồn.
///
/// Mỗi dòng = 1 nguồn (icon + màu + nhãn + số việc), bấm vào điều hướng tới
/// màn hình tương ứng. Phân biệt bằng 3 tín hiệu cùng lúc thay vì chỉ màu,
/// để vẫn rõ ràng với người mù màu và khi nhìn nhanh.
class NotificationInboxSheet extends StatelessWidget {
  const NotificationInboxSheet({super.key, required this.items});

  /// Các nguồn đang có việc, nhiều việc nhất lên đầu.
  final List<NotificationInboxItem> items;

  /// Mở sheet từ context bất kỳ, tự lấy dữ liệu từ [NotificationInboxBloc].
  static Future<void> show(BuildContext context) async {
    final bloc = context.read<NotificationInboxBloc>();
    // Mở sheet là refresh ngầm để số không bị cũ.
    bloc.add(const NotificationInboxEvent.refresh());

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: BlocBuilder<NotificationInboxBloc, NotificationInboxState>(
          builder: (context, state) =>
              NotificationInboxSheet(items: state.items),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.line,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(
                  Icons.notifications_active,
                  size: 20,
                  color: AppColors.primaryERP,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Thông báo',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.heading,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (items.isEmpty)
              const _InboxEmpty()
            else
              for (final item in items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _InboxTile(item: item),
                ),
          ],
        ),
      ),
    );
  }
}

/// Một dòng nguồn thông báo trong sheet.
class _InboxTile extends StatelessWidget {
  const _InboxTile({required this.item});

  final NotificationInboxItem item;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          // Lấy router trước khi đóng sheet: sau khi pop, context của tile
          // có thể đã bị unmount.
          final router = GoRouter.of(context);
          Navigator.of(context).pop();
          router.push(item.route);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: item.color.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: item.color.withValues(alpha: 0.18)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(item.icon, size: 20, color: item.color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  item.title,
                  // Tiêu đề dài thì xuống dòng thay vì cắt "...".
                  softWrap: true,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.heading,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: item.color,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '${item.count}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.chevron_right, size: 20, color: item.color),
            ],
          ),
        ),
      ),
    );
  }
}

/// Trạng thái không có việc nào cần xử lý.
class _InboxEmpty extends StatelessWidget {
  const _InboxEmpty();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.notifications_off_outlined,
              size: 34,
              color: AppColors.gray.withValues(alpha: 0.7),
            ),
            const SizedBox(height: 8),
            const Text(
              'Không có thông báo nào cần xử lý',
              style: TextStyle(fontSize: 14, color: AppColors.gray),
            ),
          ],
        ),
      ),
    );
  }
}
