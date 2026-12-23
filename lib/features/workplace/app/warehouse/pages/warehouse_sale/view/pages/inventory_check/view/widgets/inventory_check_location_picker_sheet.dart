import 'package:flutter/material.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/di/injection.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/repository/product_lookup_repo.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_location_tree.dart';

/// Vị trí người dùng chọn từ sơ đồ vị trí kho.
///
/// [id] là id node vị trí (dùng để gọi API gán vị trí), [label] là đường dẫn
/// đầy đủ để hiển thị (`DỰ ÁN › Dãy 1 › Tầng 1 › Kệ A1`).
class InventoryCheckSalePickedLocation {
  const InventoryCheckSalePickedLocation({
    required this.id,
    required this.label,
  });

  /// Id vị trí trên sơ đồ kho.
  final int id;

  /// Đường dẫn vị trí để hiển thị.
  final String label;
}

/// Bottom sheet chọn vị trí kho cho một dòng sản phẩm khi kiểm kê.
///
/// Dữ liệu lấy từ sơ đồ vị trí kho Sale của module tra cứu sản phẩm
/// (`GET /SaleWarehouseLocation/get-all` qua [ProductLookupSaleRepo.getLocations])
/// rồi dựng thành cây theo đường dẫn vị trí (`DỰ ÁN > Dãy 1 > Tầng 1 > Kệ A1`).
///
/// Chỉ các cấp lá (có id vị trí) mới chọn được; trả về đường dẫn đầy đủ của
/// vị trí đã chọn (`null` = người dùng đóng sheet).
class InventoryCheckSaleLocationPickerSheet extends StatefulWidget {
  const InventoryCheckSaleLocationPickerSheet({
    super.key,
    required this.warehouseId,
    this.initialLocationName,
  });

  /// Id kho đang kiểm kê (bắt buộc để lấy đúng sơ đồ vị trí của kho đó).
  final int warehouseId;

  /// Vị trí hiện tại của dòng sản phẩm (để highlight sẵn trên cây).
  final String? initialLocationName;

  /// Mở sheet. Trả về vị trí được chọn hoặc null nếu huỷ.
  static Future<InventoryCheckSalePickedLocation?> show(
    BuildContext context, {
    required int warehouseId,
    String? initialLocationName,
  }) {
    return showModalBottomSheet<InventoryCheckSalePickedLocation>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => InventoryCheckSaleLocationPickerSheet(
        warehouseId: warehouseId,
        initialLocationName: initialLocationName,
      ),
    );
  }

  @override
  State<InventoryCheckSaleLocationPickerSheet> createState() =>
      _InventoryCheckSaleLocationPickerSheetState();
}

class _InventoryCheckSaleLocationPickerSheetState
    extends State<InventoryCheckSaleLocationPickerSheet> {
  /// Đang tải sơ đồ vị trí.
  bool _isLoading = true;

  /// Câu thông báo khi không tải được sơ đồ vị trí.
  String? _errorMessage;

  /// Các cấp gốc của cây vị trí.
  List<_PickerNode> _roots = const [];

  /// Tập key các cấp đang mở nhánh.
  final Set<String> _expandedKeys = {};

  /// Từ khoá tìm kiếm vị trí (rỗng = hiển thị cả cây).
  String _keyword = '';

  /// Controller ô tìm kiếm.
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadLocations();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Gọi API sơ đồ vị trí của kho rồi dựng cây hiển thị.
  Future<void> _loadLocations() async {
    final res = await getIt<ProductLookupSaleRepo>().getLocations(
      warehouseId: widget.warehouseId,
    );

    if (!mounted) return;

    res.fold(
      (err) {
        setState(() {
          _isLoading = false;
          _errorMessage = err.getErrorMessage;
        });
      },
      (locations) {
        setState(() {
          _isLoading = false;
          _errorMessage = null;
          _roots = _buildTree(locations);
        });
      },
    );
  }

  /// Dựng cây vị trí từ danh sách node phẳng của API.
  ///
  /// Mỗi node đi qua các cấp trong đường dẫn của nó ([SaleLocationNode.pathParts]);
  /// cấp nào chưa có thì tạo mới. Cấp cuối cùng của đường dẫn mang id vị trí để
  /// chọn được, các cấp giữa chỉ dùng để mở / đóng nhánh.
  static List<_PickerNode> _buildTree(List<SaleLocationNode> locations) {
    final roots = <String, _PickerNode>{};

    for (final location in locations) {
      if (location.deleted) continue;

      final parts = location.pathParts;
      if (parts.isEmpty) continue;

      var siblings = roots;
      for (var depth = 0; depth < parts.length; depth++) {
        final segment = parts[depth];

        /// Gom không phân biệt hoa / thường để cùng một cấp không bị tách
        /// thành nhiều nhánh trùng tên.
        final groupKey = segment.toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
        final node = siblings.putIfAbsent(
          groupKey,
          () => _PickerNode(
            label: segment,
            key: parts.sublist(0, depth + 1).join(' > '),
            depth: depth,
            pathParts: parts.sublist(0, depth + 1),
          ),
        );

        /// Cấp lá: giữ id vị trí và cộng dồn số sản phẩm đang có ở đó.
        if (depth == parts.length - 1) {
          node.locationId ??= location.id;
          node.productCount += location.productCount ?? 0;
        }

        siblings = node.children;
      }
    }

    return roots.values.toList();
  }

  /// Các dòng đang nhìn thấy của cây (đã làm phẳng theo nhánh mở).
  List<_PickerRow> get _rows {
    final rows = <_PickerRow>[];

    void walk(_PickerNode node) {
      final isExpanded = _expandedKeys.contains(node.key);
      rows.add(
        _PickerRow(
          node: node,
          hasChildren: node.hasChildren,
          isExpanded: isExpanded,
        ),
      );
      if (!isExpanded) return;
      for (final child in node.children.values) {
        walk(child);
      }
    }

    for (final root in _roots) {
      walk(root);
    }
    return rows;
  }

  /// Các vị trí (cấp lá) khớp từ khoá tìm kiếm.
  List<_PickerRow> get _searchRows {
    final keyword = _keyword.trim().toLowerCase();
    if (keyword.isEmpty) return const [];

    final rows = <_PickerRow>[];
    void walk(_PickerNode node) {
      if (node.locationId != null &&
          node.pathParts.join(' ').toLowerCase().contains(keyword)) {
        rows.add(_PickerRow(node: node, hasChildren: false, isExpanded: false));
      }
      for (final child in node.children.values) {
        walk(child);
      }
    }

    for (final root in _roots) {
      walk(root);
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(),
          _buildSearchField(),
          Flexible(child: _buildBody()),
        ],
      ),
    );
  }

  /// Header: tiêu đề + nút đóng.
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 12, 12),
      decoration: const BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: AppColors.secondaryERP.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.place_outlined,
              color: AppColors.secondaryERP,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Chọn vị trí',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.enableText,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close, size: 20, color: AppColors.gray),
            tooltip: 'Đóng',
          ),
        ],
      ),
    );
  }

  /// Ô tìm kiếm vị trí theo đường dẫn.
  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _keyword = value),
        decoration: InputDecoration(
          isDense: true,
          hintText: 'Tìm vị trí...',
          prefixIcon: const Icon(Icons.search, size: 20),
          suffixIcon: _keyword.isEmpty
              ? null
              : IconButton(
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _keyword = '');
                  },
                  icon: const Icon(Icons.clear, size: 18),
                ),
          filled: true,
          fillColor: AppColors.backgroundLight,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.borderColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.borderColor),
          ),
        ),
      ),
    );
  }

  /// Thân sheet: loading / lỗi / cây vị trí.
  Widget _buildBody() {
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 48),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final error = _errorMessage;
    if (error != null) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              error,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12.5, color: AppColors.gray),
            ),
            const SizedBox(height: 12),
            TextButton(onPressed: _retry, child: const Text('Thử lại')),
          ],
        ),
      );
    }

    final rows = _keyword.trim().isEmpty ? _rows : _searchRows;
    if (rows.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Text(
            _roots.isEmpty
                ? 'Kho chưa có vị trí nào'
                : 'Không tìm thấy vị trí phù hợp',
            style: const TextStyle(fontSize: 12.5, color: AppColors.gray),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
      itemCount: rows.length,
      itemBuilder: (context, index) => _buildRow(rows[index]),
    );
  }

  /// Thử tải lại sơ đồ vị trí sau khi lỗi.
  void _retry() {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    _loadLocations();
  }

  /// Dựng 1 dòng của cây.
  Widget _buildRow(_PickerRow row) {
    final node = row.node;
    final isLeaf = node.locationId != null;
    final isSelected = isLeaf && node.pathLabel == widget.initialLocationName;

    return ProductLocationTreeRow(
      label: node.label,
      depth: node.depth,
      icon: _iconOf(node),
      hasChildren: row.hasChildren,
      isExpanded: row.isExpanded,
      isBold: node.depth == 0,
      count: node.productCount > 0 ? node.productCount : null,
      isSelected: isSelected,
      onTap: () {
        if (row.hasChildren) {
          setState(() {
            if (!_expandedKeys.remove(node.key)) _expandedKeys.add(node.key);
          });
          return;
        }
        if (isLeaf) {
          Navigator.pop(
            context,
            InventoryCheckSalePickedLocation(
              id: node.locationId!,
              label: node.pathLabel,
            ),
          );
        }
      },
    );
  }

  /// Icon theo cấp của node.
  static IconData _iconOf(_PickerNode node) {
    if (node.locationId != null) return Icons.square_foot_outlined;
    if (node.depth == 0) return Icons.warehouse_outlined;
    if (node.depth == 1) return Icons.shelves;
    if (node.depth == 2) return Icons.layers_outlined;
    return node.hasChildren ? Icons.folder_outlined : Icons.place_outlined;
  }
}

/// Một cấp trong cây vị trí đã dựng.
class _PickerNode {
  _PickerNode({
    required this.label,
    required this.key,
    required this.depth,
    required this.pathParts,
  });

  /// Tên hiển thị của cấp.
  final String label;

  /// Khoá định danh duy nhất = đường dẫn đầy đủ của cấp.
  final String key;

  /// Cấp thụt lề (0 = gốc).
  final int depth;

  /// Các cấp đường dẫn từ gốc tới node này.
  final List<String> pathParts;

  /// Id vị trí (chỉ có ở cấp lá).
  int? locationId;

  /// Số sản phẩm đang nằm ở vị trí này.
  int productCount = 0;

  /// Các cấp con.
  final Map<String, _PickerNode> children = {};

  /// Có nhánh con hay không.
  bool get hasChildren => children.isNotEmpty;

  /// Đường dẫn hiển thị: `DỰ ÁN › Dãy 1 › Tầng 1`.
  String get pathLabel => pathParts.join(' › ');
}

/// Một dòng đã làm phẳng của cây.
class _PickerRow {
  const _PickerRow({
    required this.node,
    required this.hasChildren,
    required this.isExpanded,
  });

  /// Cấp tương ứng.
  final _PickerNode node;

  /// Cấp này còn nhánh con hiển thị được hay không.
  final bool hasChildren;

  /// Nhánh con đang mở hay không.
  final bool isExpanded;
}
