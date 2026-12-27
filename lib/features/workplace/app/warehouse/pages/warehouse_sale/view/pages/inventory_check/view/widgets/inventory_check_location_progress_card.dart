import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Card tổng quan vị trí của nhóm sản phẩm đang chọn trong phiếu kiểm kê.
///
/// Hiển thị tiến độ (đã kiểm / tổng), thanh tiến độ và số sản phẩm còn lại
/// chưa được kiểm kê. Không tách "Có vị trí" / "Chưa có vị trí" thành 2 ô chọn
/// riêng: danh sách vị trí phía dưới đã gồm tất cả, kể cả mục "Chưa có vị trí".
class InventoryCheckSaleLocationProgressCard extends StatelessWidget {
  const InventoryCheckSaleLocationProgressCard({
    super.key,
    required this.title,
    required this.total,
    required this.counted,
    this.completed = 0,
  });

  /// Tên nhóm sản phẩm đang xem (null = chưa có tên).
  final String? title;

  /// Tổng số sản phẩm của nhóm đang xem.
  final int total;

  /// Số sản phẩm đã kiểm của nhóm đang xem.
  final int counted;

  /// Số dòng đã chốt hoàn thành của nhóm đang xem (`IsComplete`).
  final int completed;

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : (counted / total).clamp(0.0, 1.0);
    final isDone = total > 0 && counted >= total;
    final uncounted = (total - counted).clamp(0, total);
    final isAllCompleted = total > 0 && completed >= total;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ===== TIÊU ĐỀ + TỈ LỆ ĐÃ KIỂM =====
          Row(
            children: [
              const Icon(
                Icons.map_outlined,
                size: 16,
                color: AppColors.secondaryERP,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  (title ?? '').trim().isEmpty ? 'Vị trí sản phẩm' : title!,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.enableText,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '$counted/$total',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: isDone ? AppColors.stateSuccessColor : AppColors.gray,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          /// ===== THANH TIẾN ĐỘ =====
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 7,
              backgroundColor: AppColors.borderColor,
              valueColor: AlwaysStoppedAnimation(
                isDone ? AppColors.stateSuccessColor : AppColors.secondaryERP,
              ),
            ),
          ),
          const SizedBox(height: 8),

          /// ===== GHI CHÚ SỐ SẢN PHẨM CHƯA KIỂM / CHƯA HOÀN THÀNH =====
          Text(
            isAllCompleted
                ? 'Đã hoàn thành toàn bộ vị trí'
                : uncounted == 0
                ? 'Đã kiểm toàn bộ — đã hoàn thành $completed/$total dòng'
                : '$uncounted sản phẩm chưa được kiểm kê • Đã hoàn thành $completed/$total dòng',
            style: const TextStyle(fontSize: 11, color: AppColors.gray),
          ),
        ],
      ),
    );
  }
}
