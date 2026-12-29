import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_progress_chip.dart';

/// Danh sách vị trí kiểm kê trong phiếu kho Sale.
///
/// Kho Sale không có cây vị trí kho / Modula như kho Demo: mỗi dòng sản phẩm
/// chỉ mang ô lưu trữ trong `AddressBox`, nên danh sách được gom theo tiền tố
/// mã vị trí (`G1.2`, `G1.5` → nhóm `G1`). Chạm vào nhóm để expand / thu gọn
/// các vị trí con; chạm vào vị trí con để lọc sản phẩm theo đúng vị trí đó.
///
/// Không tách riêng "Có vị trí" / "Chưa có vị trí": danh sách là một, gồm
/// dòng "Tất cả vị trí", dòng "Chưa có vị trí" (nếu có sản phẩm chưa gán ô) và
/// các nhóm vị trí.
class InventoryCheckSaleLocationList extends StatefulWidget {
  const InventoryCheckSaleLocationList({
    super.key,
    required this.groups,
    required this.selectedLocation,
    required this.keyword,
    required this.onSelectLocation,
    this.noLocationTotal = 0,
    this.noLocationCounted = 0,
    this.noLocationCompleted = 0,
  });

  /// Các nhóm vị trí kèm vị trí con đã gom sẵn.
  final List<InventorySheetLocationGroup> groups;

  /// Tên vị trí đang chọn (null = không lọc).
  final String? selectedLocation;

  /// Từ khoá tìm kiếm (lọc cục bộ trên danh sách vị trí).
  final String keyword;

  /// Callback chọn vị trí. `null` = xem toàn bộ sản phẩm.
  final ValueChanged<String?> onSelectLocation;

  /// Số sản phẩm chưa có vị trí.
  final int noLocationTotal;

  /// Số sản phẩm chưa có vị trí đã kiểm.
  final int noLocationCounted;

  /// Số dòng chưa có vị trí đã hoàn thành (`IsComplete`).
  final int noLocationCompleted;

  @override
  State<InventoryCheckSaleLocationList> createState() =>
      _InventoryCheckSaleLocationListState();
}

class _InventoryCheckSaleLocationListState
    extends State<InventoryCheckSaleLocationList> {
  /// Các nhóm đang expand (mặc định thu gọn để danh sách không quá dài).
  final Set<String> _expandedGroups = {};

  @override
  void didUpdateWidget(covariant InventoryCheckSaleLocationList oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Vị trí đang chọn thay đổi → mở đúng nhóm chứa vị trí đó để người dùng
    // thấy vị trí đang lọc khi quay lại tab vị trí.
    final selected = widget.selectedLocation;
    if (selected == null || selected == oldWidget.selectedLocation) return;
    for (final group in widget.groups) {
      if (group.locations.any((e) => e.name == selected)) {
        _expandedGroups.add(group.key);
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final keyword = widget.keyword.trim().toLowerCase();
    final groups = widget.groups.where(_matchGroup).toList();

    /// Dòng "Chưa có vị trí" chỉ hiện khi có sản phẩm chưa gán ô và (không tìm
    /// kiếm hoặc từ khoá khớp nhãn của dòng này).
    final showNoLocation =
        widget.noLocationTotal > 0 &&
        (keyword.isEmpty || 'chưa có vị trí'.contains(keyword));

    if (groups.isEmpty && !showNoLocation) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          _EmptyHint(
            keyword.isNotEmpty
                ? 'Không tìm thấy vị trí phù hợp'
                : 'Các sản phẩm trong phiếu chưa được gán vị trí',
          ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        const _SectionLabel('DANH SÁCH VỊ TRÍ SẢN PHẨM'),
        const SizedBox(height: 6),

        /// ===== CHƯA CÓ VỊ TRÍ =====
        if (showNoLocation)
          _LocationCard(
            title: 'Chưa có vị trí',
            subtitle: 'Sản phẩm chưa được gán ô lưu trữ',
            icon: Icons.help_outline,
            totalCount: widget.noLocationTotal,
            countedCount: widget.noLocationCounted,
            completedCount: widget.noLocationCompleted,
            isSelected: widget.selectedLocation == kNoLocationFilter,
            onTap: () => widget.onSelectLocation(kNoLocationFilter),
          ),

        for (final group in groups) _buildGroup(group),
      ],
    );
  }

  /// Nhóm vị trí — chạm vào header để expand, chạm vào vị trí con để lọc.
  ///
  /// Nhóm chỉ có 1 vị trí con thì không cần expand: hiển thị thẳng vị trí đó
  /// thành 1 dòng chọn được, tránh bắt người dùng mở ra chỉ để thấy 1 dòng.
  Widget _buildGroup(InventorySheetLocationGroup group) {
    if (group.locations.length == 1) {
      final location = group.locations.first;
      if (!_matchLocation(location)) return const SizedBox.shrink();
      return _LocationCard(
        title: location.name,
        icon: Icons.place_outlined,
        totalCount: location.total,
        countedCount: location.counted,
        completedCount: location.completed,
        isSelected: widget.selectedLocation == location.name,
        onTap: () => widget.onSelectLocation(location.name),
      );
    }

    // Đang tìm kiếm → luôn expand để thấy ngay vị trí khớp.
    final isSearching = widget.keyword.trim().isNotEmpty;
    final isExpanded = isSearching || _expandedGroups.contains(group.key);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LocationCard(
          title: group.title,
          subtitle: '${group.locations.length} vị trí',
          icon: Icons.warehouse_outlined,
          totalCount: group.total,
          countedCount: group.counted,
          completedCount: group.completed,
          hasChildren: true,
          isExpanded: isExpanded,
          onTap: () => setState(() {
            if (!_expandedGroups.remove(group.key)) {
              _expandedGroups.add(group.key);
            }
          }),
        ),
        if (isExpanded)
          for (final location in group.locations.where(_matchLocation))
            _LocationCard(
              title: location.name,
              icon: Icons.place_outlined,
              indent: 16,
              totalCount: location.total,
              countedCount: location.counted,
              completedCount: location.completed,
              isSelected: widget.selectedLocation == location.name,
              onTap: () => widget.onSelectLocation(location.name),
            ),
      ],
    );
  }

  /// Nhóm có vị trí con khớp từ khoá hay không.
  bool _matchGroup(InventorySheetLocationGroup group) {
    final target = widget.keyword.trim().toLowerCase();
    if (target.isEmpty) return true;
    return group.title.toLowerCase().contains(target) ||
        group.locations.any(_matchLocation);
  }

  /// Vị trí con khớp từ khoá hay không.
  bool _matchLocation(InventorySheetLocationSale location) {
    final target = widget.keyword.trim().toLowerCase();
    if (target.isEmpty) return true;
    return location.name.toLowerCase().contains(target);
  }
}

/// Nhãn phân đoạn trong danh sách vị trí.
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

/// Gợi ý khi danh sách vị trí rỗng.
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

/// Một dòng trong danh sách vị trí (nhóm, vị trí con hoặc dòng tổng).
///
/// Bố cục: icon trong ô nền màu → tên + mô tả → badge tiến độ → mũi tên
/// (nhóm) / chevron (điều hướng).
class _LocationCard extends StatelessWidget {
  const _LocationCard({
    required this.title,
    required this.icon,
    required this.totalCount,
    required this.countedCount,
    required this.onTap,
    this.completedCount = 0,
    this.subtitle,
    this.indent = 0,
    this.isSelected = false,
    this.hasChildren = false,
    this.isExpanded = false,
  });

  /// Tên hiển thị.
  final String title;

  /// Mô tả phụ dưới tên (không bắt buộc).
  final String? subtitle;

  /// Icon đại diện.
  final IconData icon;

  /// Cấp thụt lề (0 = nhóm, 16 = vị trí con).
  final double indent;

  /// Dòng đang được chọn hay chưa.
  final bool isSelected;

  /// Dòng có nhánh con hay không (hiển thị mũi tên expand).
  final bool hasChildren;

  /// Nhánh con đang mở hay chưa.
  final bool isExpanded;

  /// Tổng số sản phẩm thuộc dòng.
  final int totalCount;

  /// Số sản phẩm đã kiểm.
  final int countedCount;

  /// Số dòng đã hoàn thành tại vị trí (`IsComplete`).
  final int completedCount;

  /// Callback bấm vào dòng.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = isSelected ? AppColors.secondaryERP : AppColors.gray;
    final sub = (subtitle ?? '').trim();

    return Padding(
      padding: EdgeInsets.only(top: 8, left: indent),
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
                  child: Icon(icon, size: 17, color: accent),
                ),
                const SizedBox(width: 10),

                /// ===== TÊN + MÔ TẢ =====
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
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
                      if (sub.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          sub,
                          style: const TextStyle(
                            fontSize: 10.5,
                            color: AppColors.gray,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),

                /// ===== CHIP TRẠNG THÁI =====
                InventoryCheckSaleProgressChip(
                  counted: countedCount,
                  total: totalCount,
                  completed: completedCount,
                ),

                /// ===== MŨI TÊN =====
                if (hasChildren) ...[
                  const SizedBox(width: 2),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    size: 19,
                    color: AppColors.secondaryERP,
                  ),
                ] else ...[
                  const SizedBox(width: 2),
                  Icon(Icons.chevron_right, size: 18, color: accent),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
