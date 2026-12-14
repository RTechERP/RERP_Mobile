import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_location_tree.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_sale_location_tree.dart';

/// Cây vị trí kho nhúng trong tab "Vị trí" của trang chuyển đổi.
///
/// Người dùng mở Kho → Dãy → Tầng → Kệ → Vị trí và tích chọn vị trí đích ngay
/// tại chỗ. Cây hiển thị đầy đủ mọi vị trí (kể cả vị trí hiện tại của sản phẩm
/// đang chuyển) kèm số sản phẩm đang có ở mỗi vị trí.
///
/// Số sản phẩm lấy từ `ProductCount` đã có trong dữ liệu vị trí của state:
/// không gọi thêm API, chỉ cộng dồn 1 lần rồi cache lại.
///
/// Kho nhiều vị trí nên cây được làm phẳng thành 1 danh sách dòng theo các
/// nhánh đang mở rồi dựng bằng `ListView.builder`:
/// - chỉ các dòng đang nhìn thấy mới được dựng thành widget;
/// - không có `Column` lồng nhau không giới hạn chiều cao → không bị overflow.
class SyncAssignTargetTree extends StatefulWidget {
  const SyncAssignTargetTree({
    super.key,
    required this.rootItems,
    required this.selectedLocationIds,
    required this.onToggleLocation,
    this.keyword = '',
  });

  /// Các cấp gốc của cây vị trí.
  final List<SaleLocationTreeItem> rootItems;

  /// Tập id vị trí đang được chọn.
  final Set<int> selectedLocationIds;

  /// Bấm 1 vị trí để chọn / bỏ chọn.
  final void Function(int locationId) onToggleLocation;

  /// Từ khoá lọc (đã lowercase, rỗng = hiện đủ cây).
  final String keyword;

  @override
  State<SyncAssignTargetTree> createState() => _SyncAssignTargetTreeState();
}

class _SyncAssignTargetTreeState extends State<SyncAssignTargetTree> {
  /// Tập key các cấp đang mở nhánh.
  final Set<String> _expandedKeys = {};

  /// Chỉ mục tìm kiếm dựng sẵn: các cấp lá cùng chuỗi so khớp đã lowercase.
  ///
  /// Cây có thể rất nhiều vị trí nên không ghép lại đường dẫn ở mỗi lần gõ phím;
  /// chỉ mục được dựng lại khi dữ liệu gốc thay đổi.
  List<SaleLocationTreeItem> _searchLeaves = const [];
  List<String> _searchHaystack = const [];

  /// Dữ liệu gốc ứng với [_searchLeaves].
  List<SaleLocationTreeItem>? _searchSource;

  /// Kết quả tìm kiếm đã tính cho từ khoá hiện tại.
  List<_TreeRow>? _searchRowsCache;

  /// Từ khoá ứng với [_searchRowsCache].
  String? _searchRowsCacheKeyword;

  /// Cây đã làm phẳng theo các nhánh đang mở (null = cần dựng lại).
  List<_TreeRow>? _treeRowsCache;

  /// Dữ liệu gốc ứng với [_treeRowsCache].
  List<SaleLocationTreeItem>? _treeSource;

  /// Số sản phẩm theo key cấp, cộng dồn cả nhánh con.
  ///
  /// Dựng 1 lần từ `ProductCount` của dữ liệu vị trí đã có trong state (không
  /// gọi API), rồi dùng lại cho cả cây lẫn kết quả tìm kiếm.
  Map<String, int> _countByKey = const {};

  /// Dữ liệu gốc ứng với [_countByKey].
  List<SaleLocationTreeItem>? _countSource;

  /// Có đang lọc theo từ khoá hay không.
  bool get _isSearching => widget.keyword.isNotEmpty;

  /// Mở / đóng nhánh 1 cấp.
  void _toggleExpand(String key) {
    setState(() {
      if (!_expandedKeys.remove(key)) _expandedKeys.add(key);
      _treeRowsCache = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final rows = _isSearching ? _searchRows() : _treeRows();

    if (rows.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
        child: Text(
          widget.rootItems.isEmpty
              ? 'Kho chưa có vị trí nào'
              : 'Không tìm thấy vị trí phù hợp',
          style: const TextStyle(fontSize: 12.5, color: AppColors.gray),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.zero,
      cacheExtent: 400,
      itemCount: rows.length,
      itemBuilder: (context, index) => _buildRow(rows[index]),
    );
  }

  /// Dựng 1 dòng của danh sách phẳng.
  Widget _buildRow(_TreeRow row) {
    final item = row.item;
    final locationId = item.locationId;
    final isLeaf = locationId != null;
    final count = _countOfKey(item.key);

    return ProductLocationTreeRow(
      label: item.label,
      depth: item.depth,
      icon: SaleLocationTreeNode.iconOf(item),
      hasChildren: row.hasChildren,
      isExpanded: row.isExpanded,
      isBold: item.depth == 0,

      /// Chỉ hiện badge khi có sản phẩm, tránh rác số 0 ở mọi ô trống.
      count: count > 0 ? count : null,
      showCheckbox: isLeaf,
      isSelected: isLeaf && widget.selectedLocationIds.contains(locationId),
      onTap: () {
        /// Cấp cha → mở / đóng nhánh; cấp lá → chọn làm vị trí đích.
        if (row.hasChildren) {
          _toggleExpand(item.key);
          return;
        }
        if (isLeaf) widget.onToggleLocation(locationId);
      },
    );
  }

  /// Số sản phẩm của 1 cấp (đã gồm nhánh con).
  int _countOfKey(String key) {
    _ensureCounts();
    return _countByKey[key] ?? 0;
  }

  /// Cộng dồn `ProductCount` theo từng cấp và cache lại.
  ///
  /// Chỉ chạy lại khi dữ liệu vị trí gốc đổi instance, nên các lần rebuild do
  /// chọn vị trí hay mở nhánh không phải duyệt lại cây.
  void _ensureCounts() {
    if (identical(_countSource, widget.rootItems)) return;

    final counts = <String, int>{};

    int walk(SaleLocationTreeItem item) {
      var total = item.productCount ?? 0;
      for (final child in item.children) {
        total += walk(child);
      }
      counts[item.key] = total;
      return total;
    }

    for (final root in widget.rootItems) {
      walk(root);
    }

    _countByKey = counts;
    _countSource = widget.rootItems;
  }

  /// Làm phẳng cây theo các nhánh đang mở.
  ///
  /// Cache lại để các lần rebuild do chọn / bỏ chọn vị trí không phải duyệt lại
  /// toàn bộ cây; cache bị xoá khi mở / đóng nhánh hoặc dữ liệu gốc thay đổi.
  List<_TreeRow> _treeRows() {
    final cached = _treeRowsCache;
    if (cached != null && identical(_treeSource, widget.rootItems)) {
      return cached;
    }

    final rows = <_TreeRow>[];

    void walk(SaleLocationTreeItem item) {
      final isExpanded = _expandedKeys.contains(item.key);

      rows.add(
        _TreeRow(
          item: item,
          hasChildren: item.hasChildren,
          isExpanded: isExpanded,
        ),
      );

      if (!isExpanded) return;
      for (final child in item.children) {
        walk(child);
      }
    }

    for (final root in widget.rootItems) {
      walk(root);
    }

    _treeRowsCache = rows;
    _treeSource = widget.rootItems;
    return rows;
  }

  /// Làm phẳng kết quả tìm kiếm: các cấp lá khớp từ khoá.
  ///
  /// Kết quả được cache theo từ khoá để việc chọn / bỏ chọn vị trí (làm widget
  /// rebuild) không phải duyệt lại toàn bộ cây.
  List<_TreeRow> _searchRows() {
    final keyword = widget.keyword;
    if (_searchRowsCacheKeyword == keyword && _searchRowsCache != null) {
      return _searchRowsCache!;
    }

    _ensureSearchIndex();

    final rows = <_TreeRow>[];
    for (var i = 0; i < _searchLeaves.length; i++) {
      if (!_searchHaystack[i].contains(keyword)) continue;
      rows.add(
        _TreeRow(item: _searchLeaves[i], hasChildren: false, isExpanded: false),
      );
    }

    _searchRowsCache = rows;
    _searchRowsCacheKeyword = keyword;
    return rows;
  }

  /// Dựng lại chỉ mục tìm kiếm khi dữ liệu gốc thay đổi.
  void _ensureSearchIndex() {
    if (identical(_searchSource, widget.rootItems)) return;

    final leaves = <SaleLocationTreeItem>[];
    final haystack = <String>[];

    void walk(SaleLocationTreeItem item) {
      if (item.locationId != null) {
        leaves.add(item);
        haystack.add(item.pathParts.join(' ').toLowerCase());
      }

      for (final child in item.children) {
        walk(child);
      }
    }

    for (final root in widget.rootItems) {
      walk(root);
    }

    _searchLeaves = leaves;
    _searchHaystack = haystack;
    _searchSource = widget.rootItems;
    _searchRowsCache = null;
    _searchRowsCacheKeyword = null;
  }
}

/// 1 dòng đã làm phẳng của cây vị trí đích.
class _TreeRow {
  const _TreeRow({
    required this.item,
    required this.hasChildren,
    required this.isExpanded,
  });

  /// Cấp trên cây.
  final SaleLocationTreeItem item;

  /// Cấp này còn nhánh con hiển thị được hay không.
  final bool hasChildren;

  /// Nhánh con đang mở hay không.
  final bool isExpanded;
}
