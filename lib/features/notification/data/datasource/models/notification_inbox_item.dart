import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../notification_source.dart';

/// Một dòng "việc cần xử lý" trong chuông thông báo.
///
/// Đây là **form chung** cho mọi nguồn: UI chỉ đọc các field hiển thị ở đây,
/// không quan tâm dữ liệu đến từ API nào. Khi có API thông báo mới, chỉ cần
/// map response về [NotificationInboxItem] rồi trả về như các nguồn khác.
///
/// Với nguồn đã khai báo sẵn trong [NotificationSource] thì dùng
/// [NotificationInboxItem.fromSource] để lấy label/icon/màu/route mặc định.
class NotificationInboxItem extends Equatable {
  const NotificationInboxItem({
    required this.id,
    required this.title,
    required this.count,
    required this.icon,
    required this.color,
    required this.route,
  });

  /// Tạo item từ một nguồn đã khai báo trong [NotificationSource].
  factory NotificationInboxItem.fromSource(
    NotificationSource source,
    int count,
  ) {
    return NotificationInboxItem(
      id: source.name,
      title: source.label,
      count: count,
      icon: source.icon,
      color: source.color,
      route: source.route,
    );
  }

  /// Khoá định danh nguồn, dùng để gộp số liệu giữa nhiều API.
  final String id;

  /// Tên hiển thị cho người dùng.
  final String title;

  /// Số việc chưa xử lý của nguồn này.
  final int count;

  /// Biểu tượng nhận diện nguồn.
  final IconData icon;

  /// Màu nhận diện nguồn, dùng chung cho badge, icon và chip.
  final Color color;

  /// Route mở ra khi người dùng bấm vào.
  final String route;

  /// Bản sao với số việc mới, giữ nguyên phần hiển thị.
  NotificationInboxItem copyWithCount(int value) {
    return NotificationInboxItem(
      id: id,
      title: title,
      count: value,
      icon: icon,
      color: color,
      route: route,
    );
  }

  @override
  List<Object?> get props => [id, title, count, icon, color, route];
}
