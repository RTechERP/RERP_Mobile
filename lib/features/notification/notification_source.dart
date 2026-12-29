import 'package:flutter/material.dart';

import '../../common/app_theme/index.dart';
import '../../routes/route_names.dart';

/// Các nguồn sinh ra "việc cần xử lý" hiển thị trên chuông thông báo.
///
/// Mỗi nguồn gói đủ 3 thứ để UI dùng lại ở mọi nơi (badge chuông, sheet nhóm,
/// filter danh sách): nhãn hiển thị, biểu tượng + màu nhận diện và đích đến
/// khi người dùng bấm vào.
///
/// Enum này chỉ là **bộ giá trị mặc định**. UI làm việc với
/// `NotificationInboxItem` (form chung), nên API thông báo mới có thể tự tạo
/// item với label/icon/màu/route riêng mà không cần sửa enum.
///
/// Thêm chức năng thông báo mới theo cách chuẩn:
/// 1. Thêm 1 giá trị vào enum này.
/// 2. Thêm 1 hàm lấy số vào danh sách nguồn trong
///    `NotificationInboxRepoImpl.getUnreadItems`.
enum NotificationSource {
  asset(
    label: 'Tài sản chưa duyệt',
    icon: Icons.inventory_2_outlined,
    color: AppColors.warning,
    route: RouteNames.personalAsset,
  );

  const NotificationSource({
    required this.label,
    required this.icon,
    required this.color,
    required this.route,
  });

  /// Tên hiển thị cho người dùng (không hardcode trong UI).
  final String label;

  /// Biểu tượng nhận diện nguồn.
  final IconData icon;

  /// Màu nhận diện nguồn, dùng chung cho badge, icon và chip.
  final Color color;

  /// Route mở ra khi người dùng bấm vào nguồn này.
  final String route;
}
