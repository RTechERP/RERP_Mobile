import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_drawer_skeleton.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_location_tree.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_sale_location_tree.dart';

/// Drawer sơ đồ vị trí kho sale.
///
/// Cây phân cấp tổng quát (Khu vực → Kệ / Dãy → Tầng → Hàng / Pallet →
/// Vị trí). Mỗi node hiển thị badge số lượng sản phẩm đang nằm trong nhánh.
class ProductLookupSaleLocationDrawer extends StatefulWidget {
  const ProductLookupSaleLocationDrawer({
    super.key,
    required this.rootNodes,
    required this.childrenOf,
    required this.productCountOf,
    required this.selectedLocationId,
    required this.onSelect,
    this.totalProductCount = 0,
    this.isLoading = false,
    this.initialSearchKeyword,
    this.searchRequestId = 0,
    this.onSearchApplied,
  });

  /// Các node gốc của cây.
  final List<SaleLocationNode> rootNodes;

  /// Lấy danh sách node con của 1 node.
  final List<SaleLocationNode> Function(int? parentId) childrenOf;

  /// Đếm số sản phẩm (gồm cả nhánh con) tại 1 node.
  final int Function(int? locationId) productCountOf;

  /// Id node đang chọn (null = tất cả).
  final int? selectedLocationId;

  /// Chọn node để lọc sản phẩm.
  final void Function(int? locationId) onSelect;

  /// Tổng số sản phẩm trong kho.
  final int totalProductCount;

  /// Đang tải dữ liệu vị trí hay không (hiển thị skeleton).
  final bool isLoading;

  /// Mã đã quét cần điền sẵn vào ô tìm kiếm của drawer.
  final String? initialSearchKeyword;

  /// Bộ đếm yêu cầu điền từ khoá tìm kiếm.
  final int searchRequestId;

  /// Callback báo đã áp dụng xong từ khoá tìm kiếm.
  final VoidCallback? onSearchApplied;

  @override
  State<ProductLookupSaleLocationDrawer> createState() =>
      _ProductLookupSaleLocationDrawerState();
}

class _ProductLookupSaleLocationDrawerState
    extends State<ProductLookupSaleLocationDrawer> {
  /// Tập id các node đang mở nhánh.
  final Set<int> _expandedIds = {};

  /// Từ khoá đang lọc cây vị trí.
  final TextEditingController _searchController = TextEditingController();

  /// Timer debounce cho ô tìm kiếm trong drawer.
  Timer? _searchDebounce;

  /// Từ khoá đang lọc cây vị trí (đã lowercase).
  String _keyword = '';

  /// Scroll controller của cây vị trí — dùng để cuộn tới vị trí đang chọn.
  final ScrollController _scrollController = ScrollController();

  /// Key của dòng vị trí đang được chọn — dùng để cuộn tới khi mở drawer.
  final GlobalKey _selectedLocationKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    /// Mở sẵn các nhánh dẫn tới node đang chọn để thấy ngay vị trí đang lọc.
    _expandPathToSelected();
    _applyInitialKeyword();
    _scheduleScrollToSelectedLocation();
  }

  @override
  void didUpdateWidget(covariant ProductLookupSaleLocationDrawer oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.selectedLocationId != widget.selectedLocationId) {
      _expandPathToSelected();
      _scheduleScrollToSelectedLocation();
    }

    /// Yêu cầu mới điền từ khoá tìm kiếm (vd. quét mã trùng vị trí).
    if (oldWidget.searchRequestId != widget.searchRequestId) {
      _applyInitialKeyword();
    }
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// Mở toàn bộ nhánh cha của node đang chọn.
  void _expandPathToSelected() {
    final selectedId = widget.selectedLocationId;
    if (selectedId == null) return;

    /// Duyệt cây theo chiều sâu để tìm đường đi tới node đang chọn.
    bool visit(SaleLocationNode node) {
      final id = node.id;
      if (id == null) return false;
      if (id == selectedId) return true;

      for (final child in widget.childrenOf(id)) {
        if (visit(child)) {
          _expandedIds.add(id);
          return true;
        }
      }
      return false;
    }

    for (final root in widget.rootNodes) {
      if (visit(root)) break;
    }
  }

  /// Hẹn giờ cuộn tới vị trí đang chọn.
  void _scheduleScrollToSelectedLocation() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _scrollToSelectedLocation();
    });
  }

  /// Cuộn cây vị trí tới dòng của vị trí đang được chọn.
  void _scrollToSelectedLocation() {
    final context = _selectedLocationKey.currentContext;
    if (context == null) return;

    final renderObject = context.findRenderObject();
    if (renderObject == null) return;

    final viewport = RenderAbstractViewport.maybeOf(renderObject);
    if (viewport == null) return;

    final reveal = viewport.getOffsetToReveal(renderObject, 0.5);
    if (!reveal.offset.isFinite) return;

    final target = reveal.offset.clamp(
      _scrollController.position.minScrollExtent,
      _scrollController.position.maxScrollExtent,
    );
    _scrollController.jumpTo(target);
  }

  /// Điền mã đã quét vào ô tìm kiếm của drawer.
  ///
  /// Chỉ điền từ khoá — KHÔNG tự chọn vị trí nào, người dùng tự chọn trong
  /// danh sách kết quả. Vẽ xong mới báo cho bloc biết để xoá mã điền sẵn.
  void _applyInitialKeyword() {
    final keyword = widget.initialSearchKeyword?.trim() ?? '';
    if (keyword.isEmpty) return;

    _searchController.text = keyword;
    _keyword = keyword.toLowerCase();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {});
      widget.onSearchApplied?.call();
    });
  }

  /// Gõ tìm kiếm — debounce 250ms trước khi lọc cây vị trí.
  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      setState(() => _keyword = value.trim().toLowerCase());
    });
  }

  /// Có đang tìm kiếm hay không.
  bool get _isSearching => _keyword.isNotEmpty;

  /// Mở / đóng nhánh 1 node.
  void _toggleExpand(int? locationId) {
    if (locationId == null) return;
    setState(() {
      if (!_expandedIds.remove(locationId)) _expandedIds.add(locationId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.sizeOf(context).width * 0.82,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      elevation: 8,
      shadowColor: Colors.black.withValues(alpha: 0.18),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(left: Radius.circular(20)),
      ),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            _buildSearchBox(context),
            const Divider(height: 1),
            Expanded(child: _buildTree()),
          ],
        ),
      ),
    );
  }

  /// Ô tìm kiếm theo tên / mã vị trí trong cây.
  Widget _buildSearchBox(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: TextField(
        controller: _searchController,
        textInputAction: TextInputAction.search,
        onChanged: _onSearchChanged,
        style: const TextStyle(fontSize: 13),
        decoration: InputDecoration(
          hintText: 'Tìm khu vực, kệ, dãy, tầng, vị trí...',
          hintStyle: const TextStyle(color: AppColors.hintText, fontSize: 13),
          prefixIcon: const Icon(Icons.search, color: AppColors.gray, size: 18),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 34,
            minHeight: 34,
          ),
          suffixIcon: _keyword.isEmpty
              ? const SizedBox.shrink()
              : IconButton(
                  icon: const Icon(
                    Icons.close,
                    color: AppColors.gray,
                    size: 16,
                  ),
                  onPressed: () {
                    _searchDebounce?.cancel();
                    _searchController.clear();
                    setState(() => _keyword = '');
                  },
                ),
          isDense: true,
          filled: true,
          fillColor: AppColors.backgroundLight,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 10,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: AppColors.primaryERP,
              width: 1.2,
            ),
          ),
        ),
      ),
    );
  }

  /// Header: tiêu đề + nút bỏ lọc.
  Widget _buildHeader(BuildContext context) {
    final hasFilter = widget.selectedLocationId != null;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 10, 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFF1EC), Color(0xFFFFF8F5), Colors.white],
        ),
        border: const Border(bottom: BorderSide(color: Color(0xFFF3E4DE))),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primaryERP,
                  AppColors.primaryERP.withValues(alpha: 0.75),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(11),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryERP.withValues(alpha: 0.28),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Icon(
              Icons.account_tree_outlined,
              color: Colors.white,
              size: 19,
            ),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Sơ đồ vị trí kho',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.heading,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Chọn khu vực / kệ / tầng / vị trí',
                  style: TextStyle(
                    fontSize: 10.5,
                    color: AppColors.gray,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          if (hasFilter)
            TextButton(
              onPressed: () {
                _searchDebounce?.cancel();
                _searchController.clear();
                setState(() => _keyword = '');
                widget.onSelect(null);
              },
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primaryERP,
                backgroundColor: AppColors.primaryERP.withValues(alpha: 0.1),
                padding: const EdgeInsets.symmetric(horizontal: 11),
                minimumSize: const Size(0, 30),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Bỏ lọc',
                style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
              ),
            ),
        ],
      ),
    );
  }

  /// Cây vị trí: hiển thị kết quả phẳng khi tìm kiếm, cây phân cấp khi không.
  Widget _buildTree() {
    if (widget.isLoading) return const ProductLookupSaleDrawerSkeleton();
    if (_isSearching) return _buildSearchResults();

    return ListView(
      controller: _scrollController,
      padding: const EdgeInsets.only(top: 12, bottom: 16),
      children: [
        /// ===== GỐC CÂY: TẤT CẢ TRONG KHO =====
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: ProductLocationTreeRow(
            label: 'Tất cả trong kho',
            count: widget.totalProductCount,
            depth: 0,
            isBold: true,
            isSelected: widget.selectedLocationId == null,
            onTap: () => widget.onSelect(null),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(height: 1),
        ),
        const SizedBox(height: 6),

        /// ===== CÂY VỊ TRÍ =====
        for (final root in widget.rootNodes)
          SaleLocationTreeNode(
            node: root,
            childrenOf: widget.childrenOf,
            productCountOf: widget.productCountOf,
            selectedLocationId: widget.selectedLocationId,
            expandedIds: _expandedIds,
            onToggleExpand: _toggleExpand,
            onSelect: widget.onSelect,
            selectedLocationKey: _selectedLocationKey,
          ),
      ],
    );
  }

  /// Kết quả tìm kiếm: danh sách phẳng các node khớp từ khoá.
  Widget _buildSearchResults() {
    final matched = <SaleLocationNode>[];
    for (final node in widget.rootNodes) {
      _collectMatched(node, matched);
    }

    if (matched.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Không tìm thấy vị trí phù hợp',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: AppColors.gray),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      itemCount: matched.length,
      itemBuilder: (context, index) {
        final node = matched[index];
        final id = node.id;
        final hasChildren = widget.childrenOf(id).isNotEmpty;

        return ProductLocationTreeRow(
          label: node.nodeName,
          count: widget.productCountOf(id),
          depth: 0,
          icon: SaleLocationTreeNode.iconOf(node, hasChildren),
          isSelected: widget.selectedLocationId == id,
          onTap: () {
            widget.onSelect(id);
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  /// Duyệt cây theo chiều sâu, gom các node khớp từ khoá vào [result].
  void _collectMatched(SaleLocationNode node, List<SaleLocationNode> result) {
    final id = node.id;

    if (node.searchText.contains(_keyword)) result.add(node);

    for (final child in widget.childrenOf(id)) {
      _collectMatched(child, result);
    }
  }
}
