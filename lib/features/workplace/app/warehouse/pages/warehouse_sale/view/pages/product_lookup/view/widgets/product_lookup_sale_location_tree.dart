import 'package:flutter/material.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_location_tree.dart';

/// Cây vị trí kho sale dạng node lồng nhau.
///
/// Mỗi node là 1 cấp trong cây (Khu vực → Kệ / Dãy → Tầng → Hàng / Pallet →
/// Vị trí). Bấm vào node có con để mở / đóng nhánh, bấm vào node bất kỳ để lọc
/// sản phẩm theo phạm vi node đó.
///
/// Hiệu năng: node con chỉ được dựng khi nhánh đang mở, nên cây lớn nhiều
/// nghìn vị trí vẫn không dựng hết widget cùng lúc.
class SaleLocationTreeNode extends StatelessWidget {
  const SaleLocationTreeNode({
    super.key,
    required this.node,
    required this.childrenOf,
    required this.productCountOf,
    required this.selectedLocationId,
    required this.expandedIds,
    required this.onToggleExpand,
    required this.onSelect,
    this.depth = 0,
    this.selectedLocationKey,
  });

  /// Node cần vẽ (kèm toàn bộ nhánh con khi mở).
  final SaleLocationNode node;

  /// Lấy danh sách node con của 1 node.
  final List<SaleLocationNode> Function(int? parentId) childrenOf;

  /// Đếm số sản phẩm (gồm cả nhánh con) tại 1 node.
  final int Function(int? locationId) productCountOf;

  /// Id node đang được chọn.
  final int? selectedLocationId;

  /// Tập id các node đang mở nhánh.
  final Set<int> expandedIds;

  /// Mở / đóng nhánh 1 node.
  final void Function(int? locationId) onToggleExpand;

  /// Chọn node để lọc sản phẩm.
  final void Function(int? locationId) onSelect;

  /// Cấp thụt lề hiện tại (0 = gốc).
  final int depth;

  /// Key gắn cho dòng của node đang chọn — dùng để cuộn tới khi mở drawer.
  final GlobalKey? selectedLocationKey;

  @override
  Widget build(BuildContext context) {
    final nodeId = node.id;
    final children = childrenOf(nodeId);
    final hasChildren = children.isNotEmpty;
    final isExpanded = nodeId != null && expandedIds.contains(nodeId);
    final isSelected = nodeId != null && selectedLocationId == nodeId;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ProductLocationTreeRow(
          key: isSelected ? selectedLocationKey : null,
          label: node.nodeName,
          count: productCountOf(nodeId),
          depth: depth,
          icon: iconOf(node, hasChildren),
          hasChildren: hasChildren,
          isExpanded: isExpanded,
          isSelected: isSelected,
          isBold: depth == 0,
          onTap: () {
            /// Node có con → vừa chọn vừa mở nhánh để thấy cấp con.
            if (hasChildren) onToggleExpand(nodeId);
            onSelect(nodeId);
          },
        ),
        if (isExpanded && hasChildren)
          ProductLocationTreeGroup(
            isExpanded: true,
            childDepth: depth + 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final child in children)
                  SaleLocationTreeNode(
                    node: child,
                    childrenOf: childrenOf,
                    productCountOf: productCountOf,
                    selectedLocationId: selectedLocationId,
                    expandedIds: expandedIds,
                    onToggleExpand: onToggleExpand,
                    onSelect: onSelect,
                    depth: depth + 1,
                    selectedLocationKey: selectedLocationKey,
                  ),
              ],
            ),
          ),
      ],
    );
  }

  /// Icon theo cấp của node.
  static IconData iconOf(SaleLocationNode node, bool hasChildren) {
    if ((node.binName ?? '').trim().isNotEmpty) {
      return Icons.square_foot_outlined;
    }
    if ((node.rowName ?? '').trim().isNotEmpty) return Icons.view_agenda_outlined;
    if ((node.floorName ?? '').trim().isNotEmpty) return Icons.layers_outlined;
    if ((node.aisleName ?? '').trim().isNotEmpty) return Icons.shelves;
    if ((node.rackName ?? '').trim().isNotEmpty) return Icons.warehouse_outlined;
    if ((node.zoneName ?? '').trim().isNotEmpty) return Icons.grid_view_rounded;
    return hasChildren ? Icons.folder_outlined : Icons.place_outlined;
  }
}
