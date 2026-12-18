import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';

/// Danh sách vị trí kiểm kê trong phiếu kho Sale.
///
/// Kho Sale không có cây vị trí kho / Modula như kho Demo: mỗi dòng sản phẩm
/// chỉ mang ô lưu trữ trong `AddressBox`, nên danh sách được gom theo tiền tố
/// mã vị trí (`G1.2`, `G1.5` → nhóm `G1`). Chạm vào nhóm để expand / thu gọn
/// các vị trí con; chạm vào vị trí con để lọc sản phẩm theo đúng vị trí đó.
///
/// Sản phẩm chưa có vị trí không nằm trong danh sách này — chúng được xử lý
/// riêng bằng ô "Chưa có vị trí" trên card nhóm vị trí.
class InventoryCheckSaleLocationList extends StatefulWidget {
  const InventoryCheckSaleLocationList({
    super.key,
    required this.groups,
    required this.selectedLocation,
    required this.keyword,
    required this.onSelectLocation,
    this.group,
    this.allTotal = 0,
    this.allCounted = 0,
  });

  /// Các nhóm vị trí kèm vị trí con đã gom sẵn.
  final List<InventorySheetLocationGroup> groups;

  /// Nhóm vị trí đang xem (ô đang chọn trên card "Vị trí sản phẩm").
  ///
  /// `noLocation` → không có vị trí con nào để liệt kê, chỉ hiện gợi ý.
  final InventoryLocationSaleGroup? group;

  /// Tên vị trí đang chọn (null = không lọc).
  final String? selectedLocation;

  /// Từ khoá tìm kiếm (lọc cục bộ trên danh sách vị trí).
  final String keyword;

  /// Callback chọn vị trí. `null` = xem toàn bộ sản phẩm.
  final ValueChanged<String?> onSelectLocation;

  /// Tổng số sản phẩm có vị trí (đếm theo dòng sản phẩm, không nhân theo số ô).
  ///
  /// Không cộng dồn từ các nhóm vì 1 dòng có thể nằm ở nhiều ô nên sẽ bị đếm
  /// trùng, ra số lớn hơn số sản phẩm thực tế trên card "Có vị trí".
  final int allTotal;

  /// Số sản phẩm có vị trí đã kiểm.
  final int allCounted;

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
    /// Nhóm "Chưa có vị trí" không có vị trí con để liệt kê: mọi sản phẩm của
    /// nhóm này đều không có ô lưu trữ nào trong `AddressBox`, nên danh sách vị
    /// trí không áp dụng. Chỉ hiện gợi ý giống kho Demo.
    if (widget.group == InventoryLocationSaleGroup.noLocation) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: const [
          _EmptyHint(
            'Nhóm "Chưa có vị trí" gồm sản phẩm chưa được gán vị trí kho',
          ),
        ],
      );
    }

    final groups = widget.groups.where(_matchGroup).toList();

    if (groups.isEmpty) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          _EmptyHint(
            widget.keyword.trim().isNotEmpty
                ? 'Không tìm thấy vị trí phù hợp'
                : 'Các sản phẩm trong phiếu chưa được gán vị trí',
          ),
        ],
      );
    }

    final total = widget.allTotal;
    final counted = widget.allCounted;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        const _SectionLabel('DANH SÁCH VỊ TRÍ SẢN PHẨM'),
        const SizedBox(height: 6),
        _LocationRow(
          title: 'Tất cả vị trí',
          icon: Icons.select_all,
          totalCount: total,
          countedCount: counted,
          isSelected:
              widget.selectedLocation == null ||
              widget.selectedLocation == kAnyLocationFilter,
          onTap: () => widget.onSelectLocation(kAnyLocationFilter),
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
      return _LocationRow(
        title: location.name,
        icon: Icons.place_outlined,
        totalCount: location.total,
        countedCount: location.counted,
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
        _LocationRow(
          title: group.title,
          icon: Icons.warehouse_outlined,
          totalCount: group.total,
          countedCount: group.counted,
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
            _LocationRow(
              title: location.name,
              icon: Icons.place_outlined,
              indent: 16,
              totalCount: location.total,
              countedCount: location.counted,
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

/// Một dòng trong danh sách vị trí (nhóm hoặc vị trí con).
class _LocationRow extends StatelessWidget {
  const _LocationRow({
    required this.title,
    required this.icon,
    required this.totalCount,
    required this.countedCount,
    required this.onTap,
    this.indent = 0,
    this.isSelected = false,
    this.hasChildren = false,
    this.isExpanded = false,
  });

  /// Tên hiển thị.
  final String title;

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

  /// Callback bấm vào dòng.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 6, left: indent),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.secondaryERP.withValues(alpha: 0.08)
                  : AppColors.backgroundLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? AppColors.secondaryERP.withValues(alpha: 0.45)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 17,
                  color: isSelected ? AppColors.secondaryERP : AppColors.gray,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? AppColors.secondaryERP
                          : AppColors.enableText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                _StatusBadge(
                  uncounted: (totalCount - countedCount).clamp(0, totalCount),
                  counted: countedCount,
                  total: totalCount,
                ),
                if (hasChildren) ...[
                  const SizedBox(width: 4),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                    color: AppColors.secondaryERP,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Badge trạng thái kiểm kê của 1 vị trí.
///
/// - `N` (cam) → còn N sản phẩm chưa kiểm.
/// - `Xong` (xanh) → đã kiểm đủ.
class _StatusBadge extends StatelessWidget {
  const _StatusBadge({
    required this.uncounted,
    required this.counted,
    required this.total,
  });

  /// Số sản phẩm chưa kiểm.
  final int uncounted;

  /// Số sản phẩm đã kiểm.
  final int counted;

  /// Tổng số sản phẩm của vị trí.
  final int total;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (uncounted) {
      > 0 => ('$uncounted', AppColors.stateWarningColor),
      _ => ('Xong', AppColors.stateSuccessColor),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            '$counted/$total',
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: AppColors.gray,
            ),
          ),
        ],
      ),
    );
  }
}
