import 'package:flutter/material.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_location_tree.dart';

/// Cây vị trí kho sale dạng node lồng nhau.
///
/// Mỗi node là 1 cấp trong cây dựng từ đường dẫn vị trí
/// (`DỰ ÁN > Dãy 1 > Tầng 1 > Kệ A1 > A1.1`). Bấm vào node có con để mở /
/// đóng nhánh, bấm vào node lá để lọc sản phẩm theo vị trí đó.
///
/// Hiệu năng: node con chỉ được dựng khi nhánh đang mở, nên cây lớn nhiều
/// nghìn vị trí vẫn không dựng hết widget cùng lúc.
class SaleLocationTreeNode extends StatelessWidget {
  const SaleLocationTreeNode({
    super.key,
    required this.item,
    required this.productCountOf,
    required this.selectedLocationId,
    required this.expandedKeys,
    required this.onToggleExpand,
    required this.onSelect,
    this.selectedLocationKey,
  });

  /// Cấp cần vẽ (kèm toàn bộ nhánh con khi mở).
  final SaleLocationTreeItem item;

  /// Đếm số sản phẩm (gồm cả nhánh con) tại 1 cấp.
  final int Function(SaleLocationTreeItem item) productCountOf;

  /// Id vị trí đang được chọn.
  final int? selectedLocationId;

  /// Tập key các cấp đang mở nhánh.
  final Set<String> expandedKeys;

  /// Mở / đóng nhánh 1 cấp.
  final void Function(String key) onToggleExpand;

  /// Chọn cấp để lọc sản phẩm.
  final void Function(SaleLocationTreeItem item) onSelect;

  /// Key gắn cho dòng của cấp đang chọn — dùng để cuộn tới khi mở drawer.
  final GlobalKey? selectedLocationKey;

  /// Cấp này có đang được chọn hay không.
  bool get _isSelected {
    final id = item.locationId;
    return id != null && selectedLocationId == id;
  }

  @override
  Widget build(BuildContext context) {
    final isExpanded = expandedKeys.contains(item.key);
    final isSelected = _isSelected;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ProductLocationTreeRow(
          key: isSelected ? selectedLocationKey : null,
          label: item.label,
          count: productCountOf(item),
          depth: item.depth,
          icon: iconOf(item),
          hasChildren: item.hasChildren,
          isExpanded: isExpanded,
          isSelected: isSelected,
          isBold: item.depth == 0,
          onTap: () {
            /// Node cha → chỉ mở / đóng nhánh. Node lá (có id vị trí) → chọn
            /// để lọc sản phẩm.
            if (item.hasChildren) {
              onToggleExpand(item.key);
              return;
            }
            onSelect(item);
          },
        ),
        if (isExpanded && item.hasChildren)
          ProductLocationTreeGroup(
            isExpanded: true,
            childDepth: item.depth + 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final child in item.children)
                  SaleLocationTreeNode(
                    item: child,
                    productCountOf: productCountOf,
                    selectedLocationId: selectedLocationId,
                    expandedKeys: expandedKeys,
                    onToggleExpand: onToggleExpand,
                    onSelect: onSelect,
                    selectedLocationKey: selectedLocationKey,
                  ),
              ],
            ),
          ),
      ],
    );
  }

  /// Icon theo cấp của node.
  static IconData iconOf(SaleLocationTreeItem item) {
    if (item.locationId != null) return Icons.square_foot_outlined;
    if (item.depth == 0) return Icons.warehouse_outlined;
    if (item.depth == 1) return Icons.shelves;
    if (item.depth == 2) return Icons.layers_outlined;
    if (item.depth == 3) return Icons.view_agenda_outlined;
    return item.hasChildren ? Icons.folder_outlined : Icons.place_outlined;
  }
}
