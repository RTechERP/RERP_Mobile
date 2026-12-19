import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/inventory_check/view/widgets/inventory_check_location_tree.dart';

/// Danh sách vị trí kiểm kê theo nhóm đang chọn.
///
/// - Nhóm "Chưa có" → chỉ có gợi ý, không có vị trí con.
/// - Nhóm "Kho Demo" → [productLocations] (cây kệ → tầng → vị trí) kèm cây
///   vị trí Modula dựng từ [modulaItems]: gốc `Modula` → tray → vị trí.
class InventoryCheckLocationList extends StatefulWidget {
  const InventoryCheckLocationList({
    super.key,
    required this.group,
    required this.keyword,
    required this.productLocations,
    required this.modulaItems,
    required this.selectedProductLocationId,
    required this.selectedModulaLocationId,
    required this.selectedModulaDetailId,
    required this.onSelectProductLocation,
    required this.onSelectModulaLocation,
  });

  /// Nhóm vị trí đang xem.
  final InventoryLocationGroup group;

  /// Từ khoá tìm kiếm (lọc cục bộ trên danh sách vị trí).
  final String keyword;

  /// Danh sách vị trí kho / kệ.
  final List<InventoryProductLocation> productLocations;

  /// Các dòng sản phẩm thuộc vị trí Modula (dựng cây tủ → ô).
  final List<InventoryCountSheetItem> modulaItems;

  /// Id vị trí kho đang chọn (null = không lọc theo vị trí kho).
  final int? selectedProductLocationId;

  /// Id tray Modula đang chọn (null = không lọc theo tray).
  final int? selectedModulaLocationId;

  /// Id vị trí (ô) Modula chi tiết đang chọn (null = không lọc theo ô).
  final int? selectedModulaDetailId;

  /// Callback chọn vị trí kho. `null` = lấy toàn bộ vị trí kho.
  final ValueChanged<int?> onSelectProductLocation;

  /// Callback chọn vị trí Modula.
  ///
  /// Tham số là (id tray, id ô chi tiết, tên hiển thị); truyền ô thì tray
  /// `null` và ngược lại.
  final void Function(int? trayId, int? detailId, String? name)
  onSelectModulaLocation;

  @override
  State<InventoryCheckLocationList> createState() =>
      _InventoryCheckLocationListState();
}

class _InventoryCheckLocationListState
    extends State<InventoryCheckLocationList> {
  /// Các khoá node trong cây vị trí đang mở.
  ///
  /// Cây kho dùng khoá của [InventoryLocationNode], cây Modula dùng tiền tố
  /// `modula:` + id nút (`modula:root`, `modula:tray:10`, `modula:detail:72`)
  /// để 2 cây không đụng nhau.
  final Set<String> _expandedNodes = {};

  @override
  void initState() {
    super.initState();
    _expandedNodes.addAll(_modulaParentKeys());
  }

  @override
  void didUpdateWidget(covariant InventoryCheckLocationList oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Vị trí Modula đã chọn thay đổi → mở đúng nhánh cha chứa vị trí đó để
    // người dùng thấy vị trí đang lọc khi quay lại tab vị trí.
    if (oldWidget.selectedModulaLocationId != widget.selectedModulaLocationId ||
        oldWidget.selectedModulaDetailId != widget.selectedModulaDetailId) {
      _syncExpandedModula();
    }

    // Vị trí kho đang chọn thay đổi → mở đúng nhánh cha chứa vị trí đó để
    // người dùng thấy vị trí đang lọc khi quay lại tab vị trí.
    if (oldWidget.selectedProductLocationId !=
        widget.selectedProductLocationId) {
      _syncExpandedLocation();
    }
  }

  /// Khoá node Modula của 1 tray.
  static String _modulaTrayKey(int id) => 'modula:tray:$id';

  /// Khoá node Modula của 1 vị trí chi tiết.
  static String _modulaDetailKey(int id) => 'modula:detail:$id';

  /// Khoá các node cha của vị trí Modula đang được chọn.
  ///
  /// Chọn tray → mở nút gốc `Modula`; chọn ô → mở thêm cả tray chứa ô đó.
  List<String> _modulaParentKeys() {
    final trayId = widget.selectedModulaLocationId;
    final detailId = widget.selectedModulaDetailId;
    if (trayId == null && detailId == null) return const [];

    final keys = <String>['modula:root'];
    if (trayId != null) keys.add(_modulaTrayKey(trayId));
    if (detailId != null) {
      // Ô đang chọn có thể thuộc tray khác tray đang chọn → tìm tray của nó.
      for (final tray in buildModulaLocationTree(widget.modulaItems)) {
        if (tray.children.any((child) => child.id == detailId)) {
          keys.add(_modulaTrayKey(tray.id));
          break;
        }
      }
    }
    return keys;
  }

  /// Mở các node cha chứa vị trí Modula đang được chọn (nếu có).
  void _syncExpandedModula() {
    final keys = _modulaParentKeys();
    if (keys.isEmpty) return;
    setState(() => _expandedNodes.addAll(keys));
  }

  /// Mở các node cha chứa vị trí kho đang được chọn (nếu có).
  void _syncExpandedLocation() {
    final locationId = widget.selectedProductLocationId;
    if (locationId == null) return;

    for (final node in InventoryLocationTree.build(
      widget.productLocations,
    ).children) {
      final keys = _pathToLocation(node, locationId);
      if (keys == null) continue;

      setState(() => _expandedNodes.addAll(keys));
      return;
    }
  }

  /// Đường dẫn các node cha → con chứa vị trí [locationId].
  ///
  /// Trả về `null` nếu vị trí không thuộc node nào.
  List<String>? _pathToLocation(InventoryLocationNode node, int locationId) {
    for (final location in node.locations) {
      if (location.id == locationId) return [node.key];
    }

    for (final child in node.children) {
      final path = _pathToLocation(child, locationId);
      if (path != null) return [node.key, ...path];
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    switch (widget.group) {
      case InventoryLocationGroup.noLocation:
        return _buildNoLocationList();
      case InventoryLocationGroup.productLocation:
        return _buildProductLocationList();
    }
  }

  /// Danh sách khi chọn nhóm "Chưa có vị trí".
  ///
  /// Nhóm này không có cây vị trí — API gộp chung vị trí kho
  /// (`productLocationId = 0`) và vị trí Modula (`modulaLocationId = 0`) vào
  /// cùng 1 lựa chọn, nên không có vị trí con để liệt kê.
  Widget _buildNoLocationList() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: const [
        _EmptyHint(
          'Nhóm "Chưa có" gồm sản phẩm chưa có vị trí kho và vị trí Modula',
        ),
      ],
    );
  }

  /// Danh sách vị trí của "Kho Demo" — cây vị trí kho + cây vị trí Modula.
  ///
  /// Cây vị trí kho: các vị trí có cùng tiền tố (cùng kệ, cùng tủ) được gom
  /// vào 1 node cha, bên trong là các node con tầng, cuối cùng là từng vị trí
  /// cụ thể.
  ///
  /// Cây vị trí Modula: gốc `Modula` → các tray → các vị trí trong tray, dựng
  /// từ các dòng sản phẩm có `isModulaLocation` và nhóm theo id do API trả
  /// (`ModulaLocationID` → `ModulaLocationDetailID`), tên lấy từ
  /// `ModulaLocationName`.
  ///
  /// Vị trí còn mã chưa kiểm được đưa lên đầu để người kiểm kê biết cần
  /// đi kệ / tủ nào trước.
  Widget _buildProductLocationList() {
    final tree = InventoryLocationTree.build(widget.productLocations);

    final groups = tree.children.where((node) {
      if (node.hasChildren) {
        return node.children.any((child) => _matchNode(child));
      }
      return _matchNode(node);
    }).toList();

    final modulaTrays = buildModulaLocationTree(
      widget.modulaItems,
    ).where(_matchModulaNode).toList();

    if (groups.isEmpty && modulaTrays.isEmpty) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          if (widget.keyword.trim().isNotEmpty)
            const _EmptyHint('Không tìm thấy vị trí sản phẩm phù hợp')
          else
            const _EmptyHint('Kho này không có vị trí kho nào'),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        const _SectionLabel('Danh sách vị trí sản phẩm'),
        const SizedBox(height: 6),
        // Vị trí Modula đứng trước để người kiểm kê thấy ngay tủ cần đi.
        if (modulaTrays.isNotEmpty) _buildModulaRoot(modulaTrays),
        for (final group in groups) _buildLocationNode(group),
      ],
    );
  }

  /// Nút gốc `Modula` — bấm mở ra danh sách tray, bấm tray mở ra các vị trí.
  ///
  /// Số liệu của nút gốc là tổng của toàn bộ tray bên dưới.
  Widget _buildModulaRoot(List<InventoryModulaNode> trays) {
    const key = 'modula:root';
    final isSearching = widget.keyword.trim().isNotEmpty;
    final isExpanded = isSearching || _expandedNodes.contains(key);

    final total = trays.fold(0, (sum, tray) => sum + tray.totalCount);
    final counted = trays.fold(0, (sum, tray) => sum + tray.countedCount);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LocationRow(
          title: 'Modula',
          subtitle: '${trays.length} tray',
          icon: Icons.inventory_2_outlined,
          isSelected: false,
          isExpanded: isExpanded,
          hasChildren: true,
          totalCount: total,
          countedCount: counted,
          uncountedCount: total - counted,
          // Nút gốc chỉ mở / đóng danh sách tray, không lọc sản phẩm.
          onTap: () => setState(() {
            if (isExpanded) {
              _expandedNodes.remove(key);
            } else {
              _expandedNodes.add(key);
            }
          }),
        ),
        if (isExpanded)
          for (final tray in trays) _buildModulaNode(tray, indent: 16),
      ],
    );
  }

  /// Node vị trí kho — kèm nhánh con là các tầng / vị trí thuộc node đó.
  Widget _buildLocationNode(InventoryLocationNode node, {int indent = 0}) {
    // Đang tìm kiếm → mở sẵn các node có kết quả khớp để thấy ngay vị trí.
    final isSearching = widget.keyword.trim().isNotEmpty;
    final isExpanded = isSearching || _expandedNodes.contains(node.key);
    final children = node.children.where(_matchNode).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LocationRow(
          title: node.title,
          subtitle: node.subtitle,
          icon: indent == 0 ? Icons.warehouse_outlined : Icons.layers_outlined,
          indent: indent.toDouble(),
          isSelected: false,
          isExpanded: isExpanded,
          hasChildren: children.isNotEmpty || node.hasLocations,
          totalCount: node.totalCount,
          countedCount: node.countedCount,
          uncountedCount: node.uncountedCount,
          // Node cha chỉ mở / đóng nhánh con, không lọc sản phẩm.
          onTap: () => setState(() {
            if (isExpanded) {
              _expandedNodes.remove(node.key);
            } else {
              _expandedNodes.add(node.key);
            }
          }),
        ),
        if (isExpanded) ...[
          for (final child in children)
            _buildLocationNode(child, indent: indent + 16),
          for (final location in node.locations.where(
            (e) => _match(e.locationName, e.locationCode),
          ))
            _LocationRow(
              title: location.locationName ?? '--',
              subtitle: location.locationCode,
              icon: Icons.square_foot_outlined,
              // Vị trí lá nằm dưới node có nhánh con thì thụt sâu 1 cấp so với
              // node con; node không có nhánh con thì lá là con trực tiếp.
              indent: (indent + (node.hasChildren ? 32 : 16)).toDouble(),
              isSelected: widget.selectedProductLocationId == location.id,
              totalCount: location.totalCount,
              countedCount: location.countedCount,
              uncountedCount: location.uncountedCount,
              onTap: () => widget.onSelectProductLocation(location.id),
            ),
        ],
      ],
    );
  }

  /// So khớp node vị trí (tên node, tên vị trí con) với từ khoá đang tìm.
  bool _matchNode(InventoryLocationNode node) {
    if (_match(node.title, null)) return true;
    if (node.locations.any((e) => _match(e.locationName, e.locationCode))) {
      return true;
    }
    return node.children.any(_matchNode);
  }

  /// Node vị trí Modula (tray / vị trí chi tiết) — kèm nhánh con là các vị
  /// trí thuộc tray.
  ///
  /// Node nào cũng chọn được: bấm tray lọc cả tray, bấm vị trí lọc đúng vị trí.
  Widget _buildModulaNode(InventoryModulaNode node, {int indent = 0}) {
    // Đang tìm kiếm → mở sẵn các node có kết quả khớp để thấy ngay vị trí.
    final isSearching = widget.keyword.trim().isNotEmpty;
    final key = node.isDetail
        ? _modulaDetailKey(node.id)
        : _modulaTrayKey(node.id);
    final isExpanded = isSearching || _expandedNodes.contains(key);
    final children = node.children.where(_matchModulaNode).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LocationRow(
          title: node.title,
          subtitle: node.hasChildren ? '${node.children.length} vị trí' : null,
          icon: node.hasChildren
              ? Icons.inventory_2_outlined
              : Icons.square_foot_outlined,
          indent: indent.toDouble(),
          isSelected: node.isDetail
              ? widget.selectedModulaDetailId == node.id
              : widget.selectedModulaLocationId == node.id &&
                    widget.selectedModulaDetailId == null,
          isExpanded: isExpanded,
          hasChildren: node.hasChildren,
          totalCount: node.totalCount,
          countedCount: node.countedCount,
          uncountedCount: node.uncountedCount,
          onTap: () {
            // Node còn nhánh con → chỉ mở / đóng nhánh (giống cây vị trí kho).
            if (node.hasChildren) {
              setState(() {
                if (isExpanded) {
                  _expandedNodes.remove(key);
                } else {
                  _expandedNodes.add(key);
                }
              });
              return;
            }
            widget.onSelectModulaLocation(
              node.isDetail ? null : node.id,
              node.isDetail ? node.id : null,
              node.title,
            );
          },
        ),
        if (isExpanded)
          for (final child in children)
            _buildModulaNode(child, indent: indent + 16),
      ],
    );
  }

  /// So khớp node Modula (tên node, tên các node con) với từ khoá đang tìm.
  bool _matchModulaNode(InventoryModulaNode node) {
    if (_match(node.title, null)) return true;
    return node.children.any(_matchModulaNode);
  }

  /// So khớp tên / mã vị trí với từ khoá đang tìm.
  bool _match(String? name, String? code) {
    final keyword = widget.keyword.trim().toLowerCase();
    if (keyword.isEmpty) return true;
    return (name ?? '').toLowerCase().contains(keyword) ||
        (code ?? '').toLowerCase().contains(keyword);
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
      text.toUpperCase(),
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

/// Một dòng vị trí trong danh sách.
///
/// Dùng chung cho cả vị trí kho (phẳng) và vị trí Modula (cây) — khác nhau
/// ở [indent] và biểu tượng mũi tên mở/đóng nhánh con.
class _LocationRow extends StatelessWidget {
  const _LocationRow({
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    this.subtitle,
    this.indent = 0,
    this.hasChildren = false,
    this.isExpanded = false,
    this.totalCount,
    this.countedCount,
    this.uncountedCount,
  });

  /// Tên vị trí.
  final String title;

  /// Mã vị trí (hiển thị nhỏ bên dưới tên).
  final String? subtitle;

  /// Icon đại diện.
  final IconData icon;

  /// Cấp thụt lề (0 = gốc, 16 = con).
  final double indent;

  /// Node đang được chọn hay chưa.
  final bool isSelected;

  /// Node có nhánh con hay không (hiển thị mũi tên).
  final bool hasChildren;

  /// Nhánh con đang mở hay chưa.
  final bool isExpanded;

  /// Tổng số mã sản phẩm thuộc node.
  final int? totalCount;

  /// Số mã đã kiểm.
  final int? countedCount;

  /// Số mã chưa kiểm — quyết định badge trạng thái của vị trí.
  final int? uncountedCount;

  /// Callback bấm vào node.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final total = totalCount;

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
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if ((subtitle ?? '').isNotEmpty)
                        Text(
                          subtitle!,
                          style: const TextStyle(
                            fontSize: 10.5,
                            color: AppColors.gray,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
                if (total != null) ...[
                  const SizedBox(width: 8),
                  _StatusBadge(
                    uncounted: uncountedCount ?? 0,
                    counted: countedCount ?? 0,
                    total: total,
                  ),
                ],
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
/// Cho biết vị trí đó còn bao nhiêu mã chưa kiểm để người kiểm kê biết
/// cần đi vị trí nào trước:
///
/// - `N` (cam) → còn N mã chưa kiểm, cần kiểm tiếp.
/// - `Xong` (xanh) → đã kiểm đủ, không cần đi nữa.
///
/// Badge hiển thị cả tiến độ `đã kiểm/tổng` bên dưới để thấy rõ vị trí
/// đó đã kiểm được bao nhiêu.
class _StatusBadge extends StatelessWidget {
  const _StatusBadge({
    required this.uncounted,
    required this.counted,
    required this.total,
  });

  /// Số mã chưa kiểm.
  final int uncounted;

  /// Số mã đã kiểm.
  final int counted;

  /// Tổng số mã của vị trí.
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
        crossAxisAlignment: CrossAxisAlignment.center,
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
