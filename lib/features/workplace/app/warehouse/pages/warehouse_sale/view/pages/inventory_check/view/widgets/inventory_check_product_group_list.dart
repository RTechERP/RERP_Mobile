import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_progress_chip.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_summary_row.dart';

/// Danh sách nhóm sản phẩm của phiếu kiểm kê kho Sale (tab đầu tiên).
///
/// Nhóm lấy trực tiếp từ `ProductGroupID` / `ProductGroupName` của từng dòng
/// sản phẩm trong phiếu. Chọn 1 nhóm là bước bắt buộc trước khi xem vị trí:
/// cây vị trí và danh sách sản phẩm phía sau đều giới hạn trong nhóm đã chọn.
class InventoryCheckSaleProductGroupList extends StatelessWidget {
  const InventoryCheckSaleProductGroupList({
    super.key,
    required this.groups,
    required this.selectedGroupId,
    required this.onSelectGroup,
    this.keyword = '',
    this.totalItems = 0,
    this.stockTotal = 0,
  });

  /// Các nhóm sản phẩm kèm số sản phẩm / số đã kiểm.
  final List<InventorySheetProductGroupSale> groups;

  /// Id nhóm đang chọn (null = chưa chọn nhóm nào).
  final int? selectedGroupId;

  /// Từ khoá tìm kiếm (lọc cục bộ theo tên nhóm).
  final String keyword;

  /// Tổng số sản phẩm của phiếu (hiển thị ở dòng tổng quan).
  final int totalItems;

  /// Tổng tồn kho của các sản phẩm trong phiếu (hiển thị ở dòng tổng quan).
  final double stockTotal;

  /// Callback chọn nhóm sản phẩm.
  final ValueChanged<InventorySheetProductGroupSale> onSelectGroup;

  @override
  Widget build(BuildContext context) {
    final target = keyword.trim().toLowerCase();
    final visible = target.isEmpty
        ? groups
        : groups
              .where((group) => group.name.toLowerCase().contains(target))
              .toList();

    if (groups.isEmpty) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: const [
          _EmptyHint('Phiếu kiểm kê chưa có sản phẩm nào để phân nhóm'),
        ],
      );
    }

    if (visible.isEmpty) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: const [_EmptyHint('Không tìm thấy nhóm sản phẩm phù hợp')],
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        const _SectionLabel('DANH SÁCH NHÓM SẢN PHẨM'),
        const SizedBox(height: 6),

        /// ===== TỔNG QUAN: TỔNG SP - TỔNG TỒN =====
        InventoryCheckSaleSummaryRow(
          margin: const EdgeInsets.only(top: 2),
          totalItems: totalItems,
          stockTotal: stockTotal,
        ),
        const SizedBox(height: 4),
        for (final group in visible)
          _ProductGroupCard(
            group: group,
            isSelected: selectedGroupId == group.id,
            onTap: () => onSelectGroup(group),
          ),
      ],
    );
  }
}

/// Nhãn phân đoạn trong danh sách nhóm sản phẩm.
class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  /// Nội dung nhãn.
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        color: AppColors.gray,
        letterSpacing: 0.4,
      ),
    );
  }
}

/// Gợi ý khi danh sách nhóm sản phẩm rỗng.
class _EmptyHint extends StatelessWidget {
  const _EmptyHint(this.text);

  /// Nội dung gợi ý.
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, color: AppColors.gray),
        ),
      ),
    );
  }
}

/// Một card nhóm sản phẩm: icon → tên nhóm + tiến độ → số đã kiểm / tổng.
class _ProductGroupCard extends StatelessWidget {
  const _ProductGroupCard({
    required this.group,
    required this.isSelected,
    required this.onTap,
  });

  /// Nhóm sản phẩm của dòng.
  final InventorySheetProductGroupSale group;

  /// Dòng đang được chọn hay chưa.
  final bool isSelected;

  /// Callback bấm vào dòng.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = isSelected ? AppColors.secondaryERP : AppColors.gray;

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.secondaryERP.withValues(alpha: 0.07)
                  : AppColors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isSelected
                    ? AppColors.secondaryERP.withValues(alpha: 0.45)
                    : AppColors.borderColor,
              ),
            ),
            child: Row(
              children: [
                /// ===== ICON =====
                Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: isSelected ? 0.14 : 0.08),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Icon(Icons.category_outlined, size: 17, color: accent),
                ),
                const SizedBox(width: 10),

                /// ===== TÊN NHÓM =====
                Expanded(
                  child: Text(
                    group.name,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? AppColors.secondaryERP
                          : AppColors.enableText,
                      height: 1.25,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),

                /// ===== CHIP TRẠNG THÁI =====
                InventoryCheckSaleProgressChip(
                  counted: group.counted,
                  total: group.total,
                ),
                const SizedBox(width: 2),
                Icon(Icons.chevron_right, size: 18, color: accent),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
