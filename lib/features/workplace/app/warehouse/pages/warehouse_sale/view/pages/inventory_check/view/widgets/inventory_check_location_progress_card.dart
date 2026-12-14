import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';

/// Card "Vị trí sản phẩm" — chia thành 2 ô: Chưa có vị trí / Có vị trí.
///
/// Mỗi ô tổng hợp số liệu của 1 nhóm vị trí và là nút chọn nhóm đang xem.
/// Kho Sale không có cây vị trí kho / Modula như kho Demo nên chỉ phân biệt
/// sản phẩm đã có vị trí và chưa có vị trí.
class InventoryCheckSaleLocationProgressCard extends StatelessWidget {
  const InventoryCheckSaleLocationProgressCard({
    super.key,
    required this.counts,
    required this.activeGroup,
    required this.onSelectGroup,
  });

  /// Số sản phẩm thuộc từng nhóm vị trí (tính từ danh sách sản phẩm).
  final InventoryLocationSaleCounts counts;

  /// Nhóm vị trí đang được chọn.
  final InventoryLocationSaleGroup? activeGroup;

  /// Callback khi bấm 1 trong 2 ô.
  final void Function(InventoryLocationSaleGroup group) onSelectGroup;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ===== TIÊU ĐỀ =====
          const Row(
            children: [
              Icon(Icons.map_outlined, size: 16, color: AppColors.secondaryERP),
              SizedBox(width: 6),
              Text(
                'Vị trí sản phẩm',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.enableText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          /// ===== 2 Ô CHỌN NHÓM VỊ TRÍ =====
          ///
          /// Bọc trong [IntrinsicHeight] để 2 ô cao bằng nhau: `stretch` yêu cầu
          /// chiều cao hữu hạn, mà `Column` cha lại không giới hạn chiều cao.
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _ScopeTile(
                    icon: Icons.help_outline,
                    label: 'Chưa có vị trí',
                    total: counts.noLocation,
                    counted: counts.noLocationCounted,
                    isActive:
                        activeGroup == InventoryLocationSaleGroup.noLocation,
                    onTap: () =>
                        onSelectGroup(InventoryLocationSaleGroup.noLocation),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ScopeTile(
                    icon: Icons.warehouse_outlined,
                    label: 'Có vị trí',
                    total: counts.warehouse,
                    counted: counts.warehouseCounted,
                    isActive:
                        activeGroup ==
                        InventoryLocationSaleGroup.productLocation,
                    onTap: () => onSelectGroup(
                      InventoryLocationSaleGroup.productLocation,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Một ô chọn nhóm vị trí trong card "Vị trí sản phẩm".
class _ScopeTile extends StatelessWidget {
  const _ScopeTile({
    required this.icon,
    required this.label,
    required this.total,
    required this.counted,
    required this.isActive,
    required this.onTap,
  });

  /// Icon nhóm vị trí.
  final IconData icon;

  /// Tên nhóm vị trí.
  final String label;

  /// Tổng số sản phẩm thuộc nhóm.
  final int total;

  /// Số sản phẩm đã kiểm.
  final int counted;

  /// Nhóm đang được chọn hay chưa.
  final bool isActive;

  /// Callback khi bấm vào ô.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDone = total > 0 && counted >= total;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.secondaryERP.withValues(alpha: 0.1)
                : AppColors.backgroundLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isActive
                  ? AppColors.secondaryERP.withValues(alpha: 0.45)
                  : Colors.transparent,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 18,
                color: isActive ? AppColors.secondaryERP : AppColors.gray,
              ),
              const SizedBox(height: 5),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: isActive
                      ? AppColors.secondaryERP
                      : AppColors.enableText,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                '$counted/$total',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: isDone ? AppColors.stateSuccessColor : AppColors.gray,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
