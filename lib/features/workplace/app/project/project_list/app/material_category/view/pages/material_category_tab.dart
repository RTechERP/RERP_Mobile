import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rtc_erp/base/bloc/index.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

import '../../../../../../../../../common/utils/snack_bar_helper.dart';
import '../bloc/material_category_bloc.dart';
import '../../data/datasource/model/part_list_model.dart';
import '../../../material_info/view/widgets/material_info_menu_sheet.dart';
import '../../../material_info/data/model/material_info_menu_item.dart';
import '../../../material_info/view/widgets/material_info_detail_sheet.dart';
import '../../../material_info/view/widgets/quote_request_detail_sheet.dart';
import '../../../material_info/view/widgets/purchase_request_detail_sheet.dart';
import '../../../material_info/view/widgets/import_warehouse_detail_sheet.dart';
import '../../../material_info/view/widgets/stock_balance_detail_sheet.dart';
import '../../../material_info/view/pages/quote_request_create_page.dart';
import '../widgets/material_category_design.dart';

/// Tab "Danh mục vật tư" - hiển thị danh sách vật tư dạng cây cha - con.
///
/// API `/ProjectPartList/get-all` trả về danh sách flat kèm `ParentID` và
/// `CountChild`, tab này nhóm theo `parentId` để dựng cây.
/// Bloc do MaterialCategoryScreen cung cấp; tab này không tạo bloc riêng
/// để đảm bảo dùng chung state với screen cha.
class MaterialCategoryTab extends StatefulWidget {
  const MaterialCategoryTab({super.key});

  @override
  State<MaterialCategoryTab> createState() => _MaterialCategoryTabState();
}

class _MaterialCategoryTabState extends State<MaterialCategoryTab>
    with BaseMethodMixin<MaterialCategoryState> {
  /// Tập id các node cha đang được mở rộng.
  final Set<int> _expandedIds = <int>{};

  /// Tập id các phiếu đang được chọn (qua checkbox).
  /// Tự động cascade: chọn cha → con cũng được chọn.
  final Set<int> _selectedIds = <int>{};

  /// Cây hiện tại — cache sau khi build để xử lý chọn không cần rebuild.
  List<_PartListNode> _currentTree = const [];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MaterialCategoryBloc, MaterialCategoryState>(
      builder: (context, state) {
        if (state.status == BaseStateStatus.loading &&
            state.categories.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == BaseStateStatus.failed &&
            state.categories.isEmpty) {
          return McEmptyState(
            icon: Icons.error_outline_rounded,
            title: 'Không tải được danh mục vật tư',
            subtitle: state.message ?? 'Có lỗi xảy ra, vui lòng thử lại',
            color: AppColors.red,
          );
        }

        final tree = _buildTree(state.filteredCategories);
        _currentTree = tree;

        if (tree.isEmpty) {
          return McEmptyState(
            icon: Icons.inventory_2_outlined,
            title: state.searchKeyword.isNotEmpty
                ? 'Không tìm thấy vật tư phù hợp'
                : 'Chưa có vật tư nào',
            subtitle: state.searchKeyword.isNotEmpty
                ? 'Thử từ khoá khác hoặc xoá bộ lọc'
                : 'Chọn một phiên bản ở tab Phiên bản để xem danh mục vật tư',
          );
        }

        return Stack(
          children: [
            ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
              itemCount: tree.length,
              itemBuilder: (context, index) =>
                  _buildNode(context, tree[index], 0),
            ),
            if (_selectedIds.isNotEmpty)
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: _SelectionActionBar(
                  count: _selectedIds.length,
                  onAction: _openBulkMenu,
                  onClear: () => setState(() => _selectedIds.clear()),
                ),
              ),
          ],
        );
      },
    );
  }

  /// Dựng cây từ danh sách flat dựa trên `parentId`.
  ///
  /// Node có `parentId == null` hoặc `0` được coi là root. Các node còn lại
  /// được gắn vào parent tương ứng nếu tìm thấy, ngược lại fallback về root
  /// để tránh mất dữ liệu khi API thiếu cha.
  List<_PartListNode> _buildTree(List<PartListModel> items) {
    final byId = <int, _PartListNode>{};
    for (final item in items) {
      if (item.id == null) continue;
      byId[item.id!] = _PartListNode(item: item);
    }

    final roots = <_PartListNode>[];
    for (final item in items) {
      if (item.id == null) continue;
      final node = byId[item.id!]!;
      final pid = item.parentId;
      if (pid != null && pid > 0 && byId.containsKey(pid)) {
        byId[pid]!.children.add(node);
      } else {
        roots.add(node);
      }
    }

    _sortRecursive(roots);
    return roots;
  }

  void _sortRecursive(List<_PartListNode> nodes) {
    nodes.sort((a, b) => (a.item.stt ?? 0).compareTo(b.item.stt ?? 0));
    for (final n in nodes) {
      _sortRecursive(n.children);
    }
  }

  Widget _buildNode(BuildContext context, _PartListNode node, int depth) {
    final hasChildren = node.children.isNotEmpty;
    final nodeId = node.item.id!;
    final expanded = _expandedIds.contains(nodeId);
    final selected = _selectedIds.contains(nodeId);

    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _PartListCard(
            item: node.item,
            depth: depth,
            isLastChild: node.isLastChild,
            hasChildren: hasChildren,
            childCount: node.children.length,
            expanded: expanded,
            selected: selected,
            onToggleExpand: hasChildren
                ? () => setState(() {
                    if (expanded) {
                      _expandedIds.remove(nodeId);
                    } else {
                      _expandedIds.add(nodeId);
                    }
                  })
                : null,
            onTap: () => _openMenu(context, node.item),
            onToggleSelect: () => _toggleSelection(nodeId),
          ),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 220),
            crossFadeState: (hasChildren && expanded)
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            alignment: Alignment.topCenter,
            firstCurve: Curves.easeIn,
            secondCurve: Curves.easeOut,
            sizeCurve: Curves.easeInOut,
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (int i = 0; i < node.children.length; i++)
                    _buildNode(
                      context,
                      node.children[i]
                        ..isLastChild = i == node.children.length - 1,
                      depth + 1,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openMenu(BuildContext context, PartListModel item) async {
    final id = await MaterialInfoMenuSheet.show(context, partListItem: item);
    if (!context.mounted || id == null) return;
    Future<void>? pending;
    switch (id) {
      case 'detail':
        pending = MaterialInfoDetailSheet.show(context, partListItem: item);
        break;
      case 'quote':
        pending = QuoteRequestDetailSheet.show(context, partListItem: item);
        break;
      case 'purchase':
        pending = PurchaseRequestDetailSheet.show(context, partListItem: item);
        break;
      case 'import':
        pending = ImportWarehouseDetailSheet.show(context, partListItem: item);
        break;
      case 'stock':
        pending = StockBalanceDetailSheet.show(context, partListItem: item);
        break;
      default:
        break;
    }
    if (pending != null) unawaited(pending);
  }

  /// Toggle chọn/bỏ chọn 1 phiếu qua checkbox (dấu tròn).
  ///
  /// Hành vi:
  /// - Check cha → tự động check tất cả con cháu.
  /// - Uncheck cha → tự động uncheck tất cả con cháu.
  /// - Không tự mở sheet: action bar nổi sẽ xuất hiện khi có phiếu chọn,
  ///   user bấm "Thao tác" trên bar để mở bottom sheet bulk.
  void _toggleSelection(int id) {
    final node = _findNode(id, _currentTree);
    if (node == null) return;

    final willSelect = !_selectedIds.contains(id);
    _collectDescendantIds(node).forEach((d) {
      if (willSelect) {
        _selectedIds.add(d);
      } else {
        _selectedIds.remove(d);
      }
    });

    setState(() {});
  }

  /// Mở bottom sheet [MaterialInfoMenuSheet] với 4 nhóm thao tác bulk.
  /// Gọi từ action bar khi user bấm "Thao tác". Không truyền vật tư nên sheet
  /// không hiện header, chỉ có lưới 4 nhóm. Mỗi nhóm mở tiếp sheet con.
  Future<void> _openBulkMenu() async {
    final pickedCount = _selectedIds.length;
    if (pickedCount == 0) return;

    final actionId = await MaterialInfoMenuSheet.show(
      context,
      menuItems: MaterialInfoMenuItem.bulkMenuItems,
    );
    if (!mounted || actionId == null) return;

    // Một số lệnh điều hướng sang trang riêng (form tạo phiếu) thay vì snackbar.
    if (actionId == 'bulk.quote.create') {
      await _openQuoteRequestCreate();
      return;
    }

    // Huỷ duyệt mới (TBP) gọi API tuần tự cho từng phiếu đã chọn.
    if (actionId == 'bulk.tbp.cancel_approve') {
      await _cancelApproveNewBulk();
      return;
    }

    // Duyệt mới (TBP): gọi check trước, nếu OK thì duyệt (repo xử lý).
    if (actionId == 'bulk.tbp.approve') {
      await _approveNewBulk();
      return;
    }

    // Duyệt tích xanh (TBP).
    if (actionId == 'bulk.tbp.approve_stock') {
      await _approveFixBulk(isFix: true);
      return;
    }

    // Huỷ duyệt tích xanh (TBP).
    if (actionId == 'bulk.tbp.cancel_approve_stock') {
      await _approveFixBulk(isFix: false);
      return;
    }

    // Chuyển kho — 5 kho tương ứng 5 child id (bulk.transfer.hn, ...).
    final transferCode = _mapTransferWarehouseCode(actionId);
    if (transferCode != null) {
      await _transferBulk(transferCode);
      return;
    }

    showMessage(
      context,
      'Không có vật tư hợp lệ để Duyệt mã mới',
      type: SnackBarType.error,
    );
    setState(() => _selectedIds.clear());
  }

  /// Map child id của menu chuyển kho sang mã kho gửi lên API.
  /// Trả về null nếu id không phải chuyển kho.
  /// Mapping: hn=HN, hcm=HCM, bacninh=BN, haiphong=HP, danphuong=DP.
  String? _mapTransferWarehouseCode(String actionId) {
    switch (actionId) {
      case 'bulk.transfer.hn':
        return 'HN';
      case 'bulk.transfer.hcm':
        return 'HCM';
      case 'bulk.transfer.bacninh':
        return 'BN';
      case 'bulk.transfer.haiphong':
        return 'HP';
      case 'bulk.transfer.danphuong':
        return 'DP';
      default:
        return null;
    }
  }

  /// Yêu cầu chuyển kho cho toàn bộ vật tư đang chọn sang kho [warehouseCode].
  /// Gọi 1 lần duy nhất với toàn bộ list (backend nhận batch qua ListItem).
  /// Bloc tự refresh list sau khi API trả 200.
  Future<void> _transferBulk(String warehouseCode) async {
    final selectedItems = _resolveSelectedItems();
    if (selectedItems.isEmpty) {
      showMessage(
        context,
        'Không có vật tư nào để chuyển kho',
        type: SnackBarType.error,
      );
      return;
    }

    final bloc = context.read<MaterialCategoryBloc>();
    bloc.add(
      MaterialCategoryEvent.requestExportTransfer(
        warehouseCode: warehouseCode,
        items: selectedItems,
      ),
    );

    // Đợi bloc emit success/failed để có message mới nhất.
    await bloc.stream.firstWhere(
      (s) =>
          s.status == BaseStateStatus.success ||
          s.status == BaseStateStatus.failed,
    );

    if (!mounted) return;
    final latest = bloc.state;
    if (latest.status == BaseStateStatus.failed) {
      showMessage(
        context,
        latest.message ?? 'Chuyển kho thất bại',
        type: SnackBarType.error,
      );
    } else {
      showMessage(
        context,
        'Đã chuyển ${selectedItems.length} phiếu sang kho $warehouseCode',
      );
    }
    setState(() => _selectedIds.clear());
  }

  /// Huỷ duyệt mới (TBP) cho toàn bộ vật tư đang được chọn.
  /// Gọi API tuần tự từng item; nếu 1 cái lỗi thì dừng lại và báo lỗi.
  /// Bloc sẽ tự refresh lại danh sách sau khi từng lệnh thành công.
  Future<void> _cancelApproveNewBulk() async {
    final selectedItems = _resolveSelectedItems();
    if (selectedItems.isEmpty) {
      showMessage(
        context,
        'Không có vật tư nào để huỷ duyệt',
        type: SnackBarType.error,
      );
      return;
    }

    final bloc = context.read<MaterialCategoryBloc>();
    final errors = <String>[];

    for (final item in selectedItems) {
      if (!mounted) return;
      bloc.add(MaterialCategoryEvent.cancelApproveNew(item: item));
      // Đợi bloc emit success/failed trước khi gọi tiếp để có message mới nhất.
      await bloc.stream.firstWhere(
        (s) =>
            s.status == BaseStateStatus.success ||
            s.status == BaseStateStatus.failed,
      );
      final latest = bloc.state;
      if (latest.status == BaseStateStatus.failed) {
        errors.add('${item.productCode ?? "--"}: ${latest.message ?? "lỗi"}');
      }
    }

    if (!mounted) return;
    if (errors.isEmpty) {
      showMessage(context, 'Đã huỷ duyệt ${selectedItems.length} phiếu');
    } else {
      showMessage(
        context,
        'Huỷ duyệt thất bại: ${errors.join("; ")}',
        type: SnackBarType.error,
      );
    }
    setState(() => _selectedIds.clear());
  }

  /// Duyệt mới (TBP) cho toàn bộ vật tư đang được chọn.
  /// Cùng pattern với [_cancelApproveNewBulk]: gọi tuần tự từng item, gom
  /// lỗi, snackbar tổng kết cuối hàm. Mỗi item repo sẽ gọi check trước —
  /// nếu check trả lỗi thì dừng luôn không gọi API duyệt.
  Future<void> _approveNewBulk() async {
    final selectedItems = _resolveSelectedItems();
    if (selectedItems.isEmpty) {
      showMessage(
        context,
        'Không có vật tư nào để duyệt mới',
        type: SnackBarType.error,
      );
      return;
    }

    final bloc = context.read<MaterialCategoryBloc>();
    final errors = <String>[];

    for (final item in selectedItems) {
      if (!mounted) return;
      bloc.add(MaterialCategoryEvent.approveNew(item: item));
      // Đợi bloc emit success/failed trước khi gọi tiếp để có message mới nhất.
      await bloc.stream.firstWhere(
        (s) =>
            s.status == BaseStateStatus.success ||
            s.status == BaseStateStatus.failed,
      );
      final latest = bloc.state;
      if (latest.status == BaseStateStatus.failed) {
        errors.add('${item.productCode ?? "--"}: ${latest.message ?? "lỗi"}');
      }
    }

    if (!mounted) return;
    if (errors.isEmpty) {
      showMessage(context, 'Đã duyệt mới ${selectedItems.length} phiếu');
    } else {
      showMessage(
        context,
        'Duyệt mới thất bại: ${errors.join("; ")}',
        type: SnackBarType.error,
      );
    }
    setState(() => _selectedIds.clear());
  }

  /// Duyệt / huỷ duyệt tích xanh (TBP) cho toàn bộ vật tư đang được chọn.
  /// isFix=true  → duyệt tích xanh.
  /// isFix=false → huỷ duyệt tích xanh.
  /// Cùng pattern với [_cancelApproveNewBulk]: gọi tuần tự từng item, gom
  /// lỗi, snackbar tổng kết cuối hàm.
  Future<void> _approveFixBulk({required bool isFix}) async {
    final selectedItems = _resolveSelectedItems();
    if (selectedItems.isEmpty) {
      showMessage(
        context,
        'Không có vật tư nào để ${isFix ? "duyệt" : "huỷ duyệt"} tích xanh',
        type: SnackBarType.error,
      );
      return;
    }

    final bloc = context.read<MaterialCategoryBloc>();
    final errors = <String>[];
    final actionLabel = isFix ? 'Duyệt tích xanh' : 'Huỷ duyệt tích xanh';

    for (final item in selectedItems) {
      if (!mounted) return;
      bloc.add(MaterialCategoryEvent.approveFix(item: item, isFix: isFix));
      await bloc.stream.firstWhere(
        (s) =>
            s.status == BaseStateStatus.success ||
            s.status == BaseStateStatus.failed,
      );
      final latest = bloc.state;
      if (latest.status == BaseStateStatus.failed) {
        errors.add('${item.productCode ?? "--"}: ${latest.message ?? "lỗi"}');
      }
    }

    if (!mounted) return;
    if (errors.isEmpty) {
      showMessage(context, '$actionLabel ${selectedItems.length} phiếu');
    } else {
      showMessage(
        context,
        '$actionLabel thất bại: ${errors.join("; ")}',
        type: SnackBarType.error,
      );
    }
    setState(() => _selectedIds.clear());
  }

  /// Mở trang tạo yêu cầu báo giá với danh sách vật tư đã chọn.
  /// Chuẩn hoá: với mỗi id được chọn, nếu là node cha có con → lấy toàn bộ
  /// con cháu; nếu là lá → lấy chính nó. Trùng id thì bỏ.
  Future<void> _openQuoteRequestCreate() async {
    final selectedItems = _resolveSelectedItems();
    if (selectedItems.isEmpty) {
      showMessage(
        context,
        'Không có vật tư nào để tạo phiếu',
        type: SnackBarType.error,
      );
      return;
    }

    final confirmed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => QuoteRequestCreatePage(selectedItems: selectedItems),
      ),
    );
    if (!mounted) return;

    if (confirmed == true) {
      showMessage(
        context,
        'Đã tạo yêu cầu báo giá cho ${selectedItems.length} vật tư',
      );
      setState(() => _selectedIds.clear());
    }
  }

  /// Chuẩn hoá [Set] id đã chọn thành danh sách [PartListModel] phẳng.
  ///
  /// Rule:
  /// - Nếu id thuộc node cha (có con) → chỉ lắy con cháu, bỏ node cha gốc.
  /// - Nếu id thuộc node lá → lấy chính node đó.
  /// - Bỏ trùng theo `item.id` để tránh liệt kê 1 vật tư 2 lần khi user
  ///   check cả node cha và node con.
  List<PartListModel> _resolveSelectedItems() {
    final result = <PartListModel>[];
    final seenIds = <int>{};
    for (final root in _currentTree) {
      _collectForIds(root, _selectedIds, result, seenIds);
    }
    return result;
  }

  void _collectForIds(
    _PartListNode node,
    Set<int> selectedIds,
    List<PartListModel> out,
    Set<int> seenIds,
  ) {
    final id = node.item.id;
    if (id != null && selectedIds.contains(id)) {
      // Node được chọn:
      // - Có con → chỉ lấy con cháu, bỏ chính node cha gốc
      //   (vd chọn "Cấu hình Camera Align" → chỉ lắy vật tư con, không lấy
      //   header nhóm).
      // - Là lá → lắy chính nó.
      if (node.children.isEmpty) {
        if (seenIds.add(id)) out.add(node.item);
      } else {
        for (final c in node.children) {
          for (final desc in _walkSubtree(c)) {
            final did = desc.item.id;
            if (did != null && seenIds.add(did)) {
              out.add(desc.item);
            }
          }
        }
      }
      return;
    }
    // Không được chọn → tiếp tục xuống con để bắt trường hợp lá chọn riêng.
    for (final c in node.children) {
      _collectForIds(c, selectedIds, out, seenIds);
    }
  }

  /// Trả về chính node và toàn bộ con cháu theo DFS.
  Iterable<_PartListNode> _walkSubtree(_PartListNode root) sync* {
    yield root;
    for (final c in root.children) {
      yield* _walkSubtree(c);
    }
  }

  /// Tìm node theo id trong cây (DFS).
  _PartListNode? _findNode(int id, List<_PartListNode> nodes) {
    for (final n in nodes) {
      if (n.item.id == id) return n;
      final found = _findNode(id, n.children);
      if (found != null) return found;
    }
    return null;
  }

  /// Gom id của node hiện tại và mọi con cháu (dùng khi cascade check).
  Set<int> _collectDescendantIds(_PartListNode node) {
    final result = <int>{};
    if (node.item.id != null) result.add(node.item.id!);
    for (final c in node.children) {
      result.addAll(_collectDescendantIds(c));
    }
    return result;
  }
}

/// Một nút trong cây vật tư: chứa [PartListModel] và danh sách con trực tiếp.
class _PartListNode {
  _PartListNode({required this.item});

  final PartListModel item;
  final List<_PartListNode> children = [];
  bool isLastChild = false;
}

/// Đường kẻ dọc + nhánh ngang nối parent → child theo phong cách tree-view.
class _TreeGuideLine extends StatelessWidget {
  const _TreeGuideLine({
    required this.depth,
    required this.hasChildren,
    required this.isLastChild,
  });

  final int depth;
  final bool hasChildren;
  final bool isLastChild;

  @override
  Widget build(BuildContext context) {
    // depth >= 1: node con. Tính vị trí đường dọc theo indent.
    const indent = 22.0;
    return SizedBox(
      width: indent,
      child: CustomPaint(
        painter: _GuidePainter(
          color: const Color(0xFFD8DEE9),
          hasChildren: hasChildren,
          isLastChild: isLastChild,
        ),
      ),
    );
  }
}

class _GuidePainter extends CustomPainter {
  _GuidePainter({
    required this.color,
    required this.hasChildren,
    required this.isLastChild,
  });

  final Color color;
  final bool hasChildren;
  final bool isLastChild;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;

    // Đường dọc: từ trên → giữa (nếu không phải con cuối) hoặc hết (nếu là con cuối).
    final midY = size.height / 2;
    if (!isLastChild) {
      canvas.drawLine(
        Offset(size.width / 2, 0),
        Offset(size.width / 2, size.height),
        paint,
      );
    } else {
      canvas.drawLine(
        Offset(size.width / 2, 0),
        Offset(size.width / 2, midY),
        paint,
      );
    }

    // Nhánh ngang nối từ đường dọc → card con.
    canvas.drawLine(
      Offset(size.width / 2, midY),
      Offset(size.width, midY),
      paint,
    );
  }

  @override
  bool shouldRepaint(_GuidePainter old) =>
      old.color != color ||
      old.hasChildren != hasChildren ||
      old.isLastChild != isLastChild;
}

/// Card hiển thị một vật tư (cha hoặc con) trong cây.
///
/// Bố cục 5 tầng để dễ quét mắt:
/// - Tầng 1: icon vật tư + tên nhóm (đậm) + mã sản phẩm + badge số con.
/// - Tầng 2: pill trạng thái duyệt (TBP / Mua).
/// - Tầng 3: khối số lượng (SL/máy, SL tổng, còn lại) trên nền nhạt.
/// - Tầng 4: đơn giá + thành tiền (chỉ khi có giá).
/// - Tầng 5: lưới thông tin (đơn vị, nhà sản xuất, model, tồn kho).
class _PartListCard extends StatelessWidget {
  const _PartListCard({
    required this.item,
    required this.depth,
    required this.isLastChild,
    required this.hasChildren,
    required this.childCount,
    required this.expanded,
    required this.selected,
    this.onToggleExpand,
    this.onTap,
    this.onToggleSelect,
  });

  final PartListModel item;
  final int depth;
  final bool isLastChild;
  final bool hasChildren;
  final int childCount;
  final bool expanded;
  final bool selected;
  final VoidCallback? onToggleExpand;
  final VoidCallback? onTap;
  final VoidCallback? onToggleSelect;

  bool get _isParent => depth == 0 && hasChildren;

  @override
  Widget build(BuildContext context) {
    final groupName = (item.groupMaterial ?? '').isNotEmpty
        ? item.groupMaterial!
        : 'Vật tư';
    final deviceCode = (item.productCode ?? '').isNotEmpty
        ? item.productCode!
        : null;
    final unitPrice = item.unitPriceQuote != null && item.unitPriceQuote! > 0
        ? _formatCurrency(item.unitPriceQuote!)
        : null;
    final totalPrice = item.totalPriceQuote != null && item.totalPriceQuote! > 0
        ? _formatCurrency(item.totalPriceQuote!)
        : null;

    // Tầng 5: thông tin chi tiết vật tư — chỉ hiện ô có dữ liệu.
    final infoItems = <McInfoEntry>[
      if ((item.unit ?? '').isNotEmpty)
        McInfoEntry(
          label: 'Đơn vị',
          value: item.unit!,
          icon: Icons.straighten_rounded,
        ),
      if ((item.manufacturer ?? '').isNotEmpty)
        McInfoEntry(
          label: 'Nhà SX',
          value: item.manufacturer!,
          icon: Icons.factory_outlined,
        ),
      if ((item.model ?? '').isNotEmpty)
        McInfoEntry(
          label: 'Model',
          value: item.model!,
          icon: Icons.label_outline_rounded,
        ),
      if (item.remainQuantity != null && item.remainQuantity! > 0)
        McInfoEntry(
          label: 'Tồn kho',
          value: item.remainQuantity!.toStringAsFixed(0),
          icon: Icons.warehouse_outlined,
        ),
    ];

    final card = McCard(
      onTap: onTap,
      backgroundColor: selected
          ? AppColors.tealA700.withValues(alpha: 0.05)
          : Colors.white,
      radius: 16,
      padding: const EdgeInsets.fromLTRB(13, 12, 13, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitle(groupName: groupName, deviceCode: deviceCode),
          _buildApprovalRow(),
          const SizedBox(height: 11),
          _buildQuantityRow(),
          if (unitPrice != null || totalPrice != null) ...[
            const SizedBox(height: 10),
            _buildPriceRow(unitPrice: unitPrice, totalPrice: totalPrice),
          ],
          if (infoItems.isNotEmpty) ...[
            const SizedBox(height: 10),
            McInfoGrid(items: infoItems, columns: 2),
          ],
        ],
      ),
    );

    final checkbox = Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Center(
        child: _SelectCircle(
          selected: selected,
          isParent: _isParent,
          onTap: onToggleSelect,
        ),
      ),
    );

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (depth > 0)
            _TreeGuideLine(
              depth: depth,
              hasChildren: hasChildren,
              isLastChild: isLastChild,
            ),
          checkbox,
          Expanded(child: card),
        ],
      ),
    );
  }

  /// Tầng 1: icon vật tư + tên nhóm (đậm) + mã sản phẩm + badge số con.
  Widget _buildTitle({required String groupName, required String? deviceCode}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _MaterialIconBox(isParent: _isParent),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                groupName,
                style: TextStyle(
                  fontSize: _isParent ? 15 : 14,
                  fontWeight: _isParent ? FontWeight.w700 : FontWeight.w600,
                  color: McSurface.textMain,
                  height: 1.25,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (deviceCode != null) ...[
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(
                      Icons.qr_code_2_rounded,
                      size: 12,
                      color: McSurface.textSub,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        deviceCode,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: McSurface.textSub,
                          height: 1.25,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        if (hasChildren) ...[
          const SizedBox(width: 8),
          _ExpandButton(expanded: expanded, onTap: onToggleExpand),
          const SizedBox(width: 6),
          _ChildCountBadge(count: childCount),
        ],
      ],
    );
  }

  /// Tầng 3: số lượng / máy, / tổng, / còn lại — dạng số lớn dễ đọc.
  Widget _buildQuantityRow() {
    final remain = item.remainQuantity != null && item.remainQuantity! > 0
        ? item.remainQuantity!.toStringAsFixed(0)
        : null;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FB),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: McValueCell(
              label: 'SL / máy',
              value: item.qtyMin?.toStringAsFixed(0) ?? '--',
              valueColor: const Color(0xFF1E88E5),
              icon: Icons.looks_one_rounded,
            ),
          ),
          Container(
            width: 1,
            height: 28,
            margin: const EdgeInsets.symmetric(horizontal: 10),
            color: McSurface.border,
          ),
          Expanded(
            child: McValueCell(
              label: 'SL tổng',
              value: item.qtyFull?.toStringAsFixed(0) ?? '--',
              valueColor: const Color(0xFF16A34A),
              icon: Icons.inventory_2_rounded,
            ),
          ),
          if (remain != null) ...[
            Container(
              width: 1,
              height: 28,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              color: McSurface.border,
            ),
            Expanded(
              child: McValueCell(
                label: 'Còn lại',
                value: remain,
                valueColor: const Color(0xFFEA580C),
                icon: Icons.pending_actions_rounded,
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Tầng 4: đơn giá + thành tiền — chỉ hiện khi có giá.
  Widget _buildPriceRow({
    required String? unitPrice,
    required String? totalPrice,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
        color: McSurface.accent.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.price_change_outlined,
            size: 13,
            color: McSurface.accent.withValues(alpha: 0.8),
          ),
          const SizedBox(width: 6),
          Text(
            unitPrice ?? '--',
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: McSurface.textSub,
              height: 1.2,
            ),
          ),
          const Spacer(),
          Text(
            'Tổng ',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: McSurface.textSub.withValues(alpha: 0.9),
              height: 1.2,
            ),
          ),
          Text(
            totalPrice ?? '--',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: McSurface.accent,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  /// Hàng trạng thái duyệt (TBP / Mua) — chỉ hiện khi backend có trả text.
  Widget _buildApprovalRow() {
    final chips = <Widget>[];
    final tbpText = (item.isApprovedTbpText ?? '').trim();
    final purchaseText = (item.isApprovedPurchaseText ?? '').trim();
    if (tbpText.isNotEmpty) {
      chips.add(_ApproveChip(label: 'TBP: $tbpText'));
    }
    if (purchaseText.isNotEmpty) {
      chips.add(_ApproveChip(label: 'Mua: $purchaseText'));
    }
    if (chips.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(spacing: 6, runSpacing: 4, children: chips),
    );
  }

  String _formatCurrency(double value) {
    if (value >= 1000000000) {
      return '${(value / 1000000000).toStringAsFixed(1)} tỷ';
    } else if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(1)} tr';
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(0)}K';
    }
    return value.toStringAsFixed(0);
  }
}

/// Action bar nổi phía dưới — hiện khi có ít nhất 1 phiếu được chọn.
/// Gồm: badge số phiếu + nút "Thao tác" (mở menu bulk) + nút close (clear).
class _SelectionActionBar extends StatelessWidget {
  const _SelectionActionBar({
    required this.count,
    required this.onAction,
    required this.onClear,
  });

  final int count;
  final VoidCallback onAction;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A101828),
              blurRadius: 22,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.tealA700.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 18,
                    color: AppColors.tealA700,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '$count phiếu',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.tealA700,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onClear,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  child: const Icon(
                    Icons.close_rounded,
                    size: 20,
                    color: McSurface.textSub,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 4),
            Material(
              color: AppColors.tealA700,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                onTap: onAction,
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.tune_rounded, size: 18, color: Colors.white),
                      SizedBox(width: 6),
                      Text(
                        'Thao tác',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Dấu tròn (checkbox) chọn/bỏ chọn phiếu. Tap độc lập với onTap của card.
class _SelectCircle extends StatelessWidget {
  const _SelectCircle({
    required this.selected,
    required this.isParent,
    this.onTap,
  });

  final bool selected;
  final bool isParent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final double size = isParent ? 26 : 22;
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: selected ? AppColors.tealA700 : Colors.white,
            border: Border.all(
              color: selected
                  ? AppColors.tealA700
                  : McSurface.textSub.withValues(alpha: 0.5),
              width: 1.6,
            ),
          ),
          alignment: Alignment.center,
          child: AnimatedScale(
            scale: selected ? 1 : 0,
            duration: const Duration(milliseconds: 140),
            curve: Curves.easeOutBack,
            child: Icon(
              Icons.check_rounded,
              size: size * 0.68,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

/// Nút mở rộng / thu gọn cho node cha (icon chevron xoay theo trạng thái).
class _ExpandButton extends StatelessWidget {
  const _ExpandButton({required this.expanded, this.onTap});

  final bool expanded;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 32,
        height: 32,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: McSurface.accent.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: AnimatedRotation(
          turns: expanded ? 0.25 : 0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: const Icon(
            Icons.chevron_right_rounded,
            size: 20,
            color: McSurface.accent,
          ),
        ),
      ),
    );
  }
}

/// Ô icon vuông bo tròn ở đầu card — phân biệt nhóm cha (cam) và lá (xanh).
class _MaterialIconBox extends StatelessWidget {
  const _MaterialIconBox({required this.isParent});

  final bool isParent;

  @override
  Widget build(BuildContext context) {
    final color = isParent ? McSurface.accent : const Color(0xFF1E88E5);
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        isParent ? Icons.category_rounded : Icons.inventory_2_rounded,
        size: 19,
        color: color,
      ),
    );
  }
}

/// Badge hiển thị số node con trực tiếp.
class _ChildCountBadge extends StatelessWidget {
  const _ChildCountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: McSurface.accent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.account_tree_rounded, size: 11, color: McSurface.accent),
          const SizedBox(width: 3),
          Text(
            '$count',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: McSurface.accent,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

/// Chip trạng thái duyệt (TBP / Mua).
/// Màu xác định theo text:
/// - duyệt / đồng ý / chấp nhận → xanh lá
/// - chờ / đang / pending → vàng
/// - huỷ / từ chối / không duyệt → đỏ
class _ApproveChip extends StatelessWidget {
  const _ApproveChip({required this.label});

  final String label;

  /// Màu chữ của chip theo nội dung text.
  Color get _color {
    final t = label.toLowerCase();
    if (t.contains('huỷ') ||
        t.contains('hủy') ||
        t.contains('từ chối') ||
        t.contains('không duyệt') ||
        t.contains('reject')) {
      return const Color(0xFFDC2626);
    }
    if (t.contains('chờ') ||
        t.contains('đang') ||
        t.contains('pending') ||
        t.contains('chưa')) {
      return const Color(0xFFD97706);
    }
    // Mặc định: đã duyệt → xanh lá
    return const Color(0xFF16A34A);
  }

  @override
  Widget build(BuildContext context) {
    return McStatusPill(
      label: label,
      color: _color,
      icon: Icons.verified_outlined,
      dense: true,
    );
  }
}
