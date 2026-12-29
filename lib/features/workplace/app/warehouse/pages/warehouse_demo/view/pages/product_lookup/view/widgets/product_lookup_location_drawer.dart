import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/helpers/location_code_helper.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_drawer_skeleton.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_location_tree.dart';

/// Drawer cây vị trí kho: Kệ → Giá → Vị trí.
///
/// Mỗi node đều hiển thị badge số lượng sản phẩm đang nằm tại đó.
/// Bấm vào kệ / giá sẽ xổ xuống danh sách node con (có animation).
class ProductLookupLocationDrawer extends StatefulWidget {
  const ProductLookupLocationDrawer({
    super.key,
    required this.racks,
    required this.shelves,
    required this.locations,
    required this.shelvesByRack,
    required this.locationsByShelf,
    required this.productCountOfLocation,
    required this.productCountOfRack,
    required this.productCountOfShelf,
    required this.unassignedProductCount,
    required this.unassignedLocationCount,
    required this.unassignedLocations,
    required this.totalProductCount,
    required this.selectedRackId,
    required this.selectedShelfId,
    required this.selectedLocationId,
    required this.onlyUnassigned,
    required this.isLoading,
    required this.onSelect,
    this.initialSearchKeyword,
    this.searchRequestId = 0,
    this.onSearchApplied,
  });

  /// Danh sách kệ (cấp 1).
  final List<ProductLookupRackShelf> racks;

  /// Danh sách giá để đồ (cấp 2).
  final List<ProductLookupRackShelf> shelves;

  /// Danh sách vị trí (cấp 3).
  final List<ProductLookupLocation> locations;

  /// Map `rackId` → danh sách giá con (tra cứu O(1) thay vì quét lại).
  final Map<int, List<ProductLookupRackShelf>> shelvesByRack;

  /// Map `shelfId` → danh sách vị trí (tra cứu O(1) thay vì quét lại).
  final Map<int, List<ProductLookupLocation>> locationsByShelf;

  /// Đếm sản phẩm tại 1 vị trí.
  final int Function(int? locationId) productCountOfLocation;

  /// Đếm sản phẩm trong 1 kệ.
  final int Function(int? rackId) productCountOfRack;

  /// Đếm sản phẩm trong 1 giá.
  final int Function(int? shelfId) productCountOfShelf;

  /// Số sản phẩm chưa được gán ô vị trí.
  final int unassignedProductCount;

  /// Số vị trí chưa được gán giá để đồ nào.
  final int unassignedLocationCount;

  /// Danh sách vị trí chưa được gán giá để đồ nào.
  final List<ProductLookupLocation> unassignedLocations;

  /// Tổng số sản phẩm trong kho.
  final int totalProductCount;

  /// Id kệ đang chọn (null = tất cả).
  final int? selectedRackId;

  /// Id giá đang chọn (null = tất cả).
  final int? selectedShelfId;

  /// Id vị trí đang chọn (null = tất cả).
  final int? selectedLocationId;

  /// Đang lọc chỉ sản phẩm chưa gán vị trí.
  final bool onlyUnassigned;

  /// Đang tải dữ liệu vị trí hay không (hiển thị skeleton trong drawer).
  final bool isLoading;

  /// Callback chọn node.
  ///
  /// [rackId] / [shelfId] / [locationId] null = không lọc ở cấp đó.
  /// [onlyUnassigned] = true → chỉ lấy sản phẩm chưa gán vị trí.
  final void Function({
    required int? rackId,
    required int? shelfId,
    required int? locationId,
    required bool onlyUnassigned,
  })
  onSelect;

  /// Mã đã quét cần điền sẵn vào ô tìm kiếm của drawer.
  ///
  /// Chỉ dùng để điền từ khoá tìm kiếm — không tự chọn vị trí nào.
  final String? initialSearchKeyword;

  /// Bộ đếm yêu cầu điền từ khoá tìm kiếm.
  ///
  /// Tăng mỗi lần cần điền lại → drawer nhận biết yêu cầu mới.
  final int searchRequestId;

  /// Callback báo đã áp dụng xong từ khoá tìm kiếm.
  ///
  /// Gọi sau khi từ khoá đã được điền vào ô → bloc xoá mã điền sẵn.
  final VoidCallback? onSearchApplied;

  @override
  State<ProductLookupLocationDrawer> createState() =>
      _ProductLookupLocationDrawerState();
}

class _ProductLookupLocationDrawerState
    extends State<ProductLookupLocationDrawer> {
  /// Id kệ đang mở xuống (null = không mở kệ nào).
  int? _expandedRackId;

  /// Id giá đang mở xuống (null = không mở giá nào).
  int? _expandedShelfId;

  /// Nhóm "Vị trí chưa gán" đang mở xuống hay không.
  ///
  /// `null` = tự động theo bộ lọc đang chọn; để `true` / `false` khi người
  /// dùng tự bấm mũi tên để mở / đóng.
  bool? _unassignedExpanded;

  /// Từ khoá đang lọc cây vị trí (theo tên / mã kệ, giá, vị trí).
  final TextEditingController _searchController = TextEditingController();

  /// Timer debounce cho ô tìm kiếm trong drawer.
  Timer? _searchDebounce;

  /// Từ khoá đang lọc cây vị trí (đã lowercase).
  String _keyword = '';

  /// Cache kết quả tìm kiếm của drawer.
  _SearchCache? _searchCacheValue;

  /// Scroll controller của cây vị trí — dùng để cuộn tới vị trí đang chọn.
  final ScrollController _scrollController = ScrollController();

  /// Key của dòng vị trí đang được chọn — dùng để cuộn tới khi mở drawer.
  final GlobalKey _selectedLocationKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _expandedRackId = widget.selectedRackId;
    _expandedShelfId = widget.selectedShelfId;
    _applyInitialKeyword();

    /// Drawer được build lại mỗi lần mở → cuộn tới vị trí đang chọn.
    ///
    /// Phải đợi animation mở của drawer kết thúc thì cây vị trí mới có
    /// layout đúng (vị trí đang chọn có thể nằm sâu trong nhóm "chưa gán").
    _scheduleScrollToSelectedLocation();
  }

  /// Hẹn giờ cuộn tới vị trí đang chọn.
  ///
  /// Chờ animation mở drawer kết thúc rồi mới cuộn — gọi sớm thì render
  /// object chưa đúng vị trí nên cuộn sai hoặc không cuộn.
  void _scheduleScrollToSelectedLocation() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _scrollToSelectedLocation();
    });
  }

  @override
  void didUpdateWidget(covariant ProductLookupLocationDrawer oldWidget) {
    super.didUpdateWidget(oldWidget);

    /// Đồng bộ nhánh đang mở theo vị trí đang chọn — để mở lại drawer vẫn
    /// thấy đúng cây đang lọc (vd. sau khi quét mã QR).
    if (oldWidget.selectedRackId != widget.selectedRackId &&
        widget.selectedRackId != null) {
      _expandedRackId = widget.selectedRackId;
    }
    if (oldWidget.selectedShelfId != widget.selectedShelfId &&
        widget.selectedShelfId != null) {
      _expandedShelfId = widget.selectedShelfId;
    }
    if (oldWidget.selectedLocationId != widget.selectedLocationId) {
      final locationId = widget.selectedLocationId;
      final isUnassigned =
          locationId != null &&
          widget.unassignedLocations.any((e) => e.id == locationId);
      if (isUnassigned) _unassignedExpanded = true;
    }

    /// Yêu cầu mới điền từ khoá tìm kiếm (vd. quét mã trùng vị trí).
    if (oldWidget.searchRequestId != widget.searchRequestId) {
      _applyInitialKeyword();
    }

    /// Vị trí đang chọn thay đổi → cuộn tới vị trí đó.
    if (oldWidget.selectedLocationId != widget.selectedLocationId) {
      _scheduleScrollToSelectedLocation();
    }
  }

  /// Cuộn cây vị trí tới dòng của vị trí đang được chọn.
  ///
  /// Drawer được build lại mỗi lần mở nên cần cuộn lại sau khi cây dựng xong
  /// — vị trí đang chọn có thể nằm sâu trong nhóm "Vị trí chưa gán".
  void _scrollToSelectedLocation() {
    final locationId = widget.selectedLocationId;
    if (locationId == null) return;

    final context = _selectedLocationKey.currentContext;
    if (context == null) return;

    final renderObject = context.findRenderObject();
    if (renderObject == null) return;

    /// `getOffsetToReveal` tính offset để đưa vị trí vào giữa khung nhìn —
    /// `ensureVisible` chỉ cuộn tới mép viewport.
    final viewport = RenderAbstractViewport.maybeOf(renderObject);
    if (viewport == null) return;

    final reveal = viewport.getOffsetToReveal(renderObject, 0.5);
    if (!reveal.offset.isFinite) return;

    final target = reveal.offset.clamp(
      _scrollController.position.minScrollExtent,
      _scrollController.position.maxScrollExtent,
    );

    /// Cuộn ngay (không animation) để vị trí đang chọn luôn nằm trong khung
    /// khi drawer mở — người dùng không phải tìm lại vị trí vừa chọn.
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

      /// Vẽ lại để danh sách kết quả lọc theo từ khoá mới (trường hợp
      /// drawer đang mở sẵn khi quét mã).
      setState(() {});

      widget.onSearchApplied?.call();
    });
  }

  /// Nhóm "Vị trí chưa gán" có đang mở xuống không.
  ///
  /// Ưu tiên trạng thái người dùng tự điều khiển, nếu không thì mở khi
  /// đang lọc nhóm này hoặc vị trí đang chọn thuộc nhóm "chưa gán" — để đóng
  /// mở lại drawer vẫn nhớ vị trí đã chọn.
  bool get _isUnassignedExpanded {
    final manual = _unassignedExpanded;
    if (manual != null) return manual;

    if (widget.onlyUnassigned) return true;
    final selectedId = widget.selectedLocationId;
    if (selectedId == null) return false;
    return widget.unassignedLocations.any((e) => e.id == selectedId);
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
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

  /// Ô tìm kiếm theo Kệ / Giá / Vị trí trong cây vị trí.
  Widget _buildSearchBox(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: TextField(
        controller: _searchController,
        textInputAction: TextInputAction.search,
        onChanged: _onSearchChanged,
        style: const TextStyle(fontSize: 13),
        decoration: InputDecoration(
          hintText: 'Tìm kệ, giá, vị trí...',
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

  /// Kiểm tra chuỗi có chứa từ khoá không.
  bool _matches(String? value) {
    final text = (value ?? '').trim().toLowerCase();
    return text.isNotEmpty && text.contains(_keyword);
  }

  /// Kiểm tra mã kệ / giá có khớp từ khoá không.
  ///
  /// So theo kiểu "chuỗi chứa" sau khi bỏ ký tự đặc biệt — nên `K2-T6.2`
  /// vẫn ra kết quả của `K2.T6.2` nhưng không khớp nhầm mã thiếu cấp.
  bool _matchesCode(String? value) {
    final key = LocationCodeHelper.searchKey(_keyword);
    if (key.isEmpty) return false;

    final text = LocationCodeHelper.searchKey(value ?? '');
    return text.isNotEmpty && text.contains(key);
  }

  /// Danh sách kệ khớp từ khoá (theo tên hoặc mã).
  List<ProductLookupRackShelf> get _matchedRacks => _searchCache.racks;

  /// Danh sách giá để đồ khớp từ khoá (theo tên, mã hoặc tên kệ cha).
  List<ProductLookupRackShelf> get _matchedShelves => _searchCache.shelves;

  /// Danh sách vị trí khớp từ khoá (theo tên, mã hoặc tên kệ / giá).
  List<ProductLookupLocation> get _matchedLocations => _searchCache.locations;

  /// Cache kết quả tìm kiếm theo từ khoá — chỉ quét lại dữ liệu khi từ khoá đổi.
  _SearchCache get _searchCache {
    final cached = _searchCacheValue;
    if (cached != null && cached.keyword == _keyword) return cached;
    final result = _SearchCache(
      keyword: _keyword,
      racks: widget.racks
          .where((e) => _matches(e.name) || _matchesCode(e.code))
          .toList(growable: false),
      shelves: widget.shelves
          .where(
            (e) =>
                _matches(e.name) ||
                _matchesCode(e.code) ||
                _matches(e.parentName),
          )
          .toList(growable: false),
      locations: widget.locations
          .where((e) => isLocationMatching(e, _keyword))
          .toList(growable: false),
    );
    _searchCacheValue = result;
    return result;
  }

  /// Header: tiêu đề + nút bỏ lọc.
  Widget _buildHeader(BuildContext context) {
    final hasFilter =
        widget.selectedRackId != null ||
        widget.selectedShelfId != null ||
        widget.selectedLocationId != null ||
        widget.onlyUnassigned;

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
                  'Chọn kệ / giá / vị trí',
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
                widget.onSelect(
                  rackId: null,
                  shelfId: null,
                  locationId: null,
                  onlyUnassigned: false,
                );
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

  /// Cây vị trí: kệ → giá → vị trí.
  ///
  /// Khi đang tìm kiếm, hiển thị kết quả dạng danh sách phẳng theo 3 nhóm
  /// (Kệ / Giá / Vị trí) thay vì cây phân cấp.
  Widget _buildTree() {
    if (widget.isLoading) return const ProductLookupDrawerSkeleton();

    if (_isSearching) return _buildSearchResults();

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.only(top: 12, bottom: 16),
      itemCount: widget.racks.length + 2,
      itemBuilder: (context, index) {
        /// ===== GỐC CÂY: TẤT CẢ TRONG KHO =====
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: ProductLocationTreeRow(
              label: 'Tất cả trong kho',
              count: widget.totalProductCount,
              depth: 0,
              isBold: true,
              isSelected:
                  !widget.onlyUnassigned &&
                  widget.selectedRackId == null &&
                  widget.selectedShelfId == null &&
                  widget.selectedLocationId == null,
              onTap: () => widget.onSelect(
                rackId: null,
                shelfId: null,
                locationId: null,
                onlyUnassigned: false,
              ),
            ),
          );
        }

        /// ===== SẢN PHẨM CHƯA GÁN VỊ TRÍ =====
        if (index == 1) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProductLocationTreeRow(
                label: 'Vị trí chưa gán',
                count: widget.unassignedLocationCount,
                depth: 0,
                icon: Icons.help_outline,
                isBold: true,
                hasChildren: widget.unassignedLocations.isNotEmpty,
                isExpanded: _isUnassignedExpanded,
                isSelected: widget.onlyUnassigned,
                onTap: () {
                  setState(() {
                    _unassignedExpanded = !_isUnassignedExpanded;
                  });
                  widget.onSelect(
                    rackId: null,
                    shelfId: null,
                    locationId: null,
                    onlyUnassigned: true,
                  );
                },
              ),
              ProductLocationTreeGroup(
                isExpanded: _isUnassignedExpanded,
                childDepth: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final location in widget.unassignedLocations)
                      ProductLocationTreeRow(
                        key: widget.selectedLocationId == location.id
                            ? _selectedLocationKey
                            : null,
                        label: _locationLabel(location),
                        count: widget.productCountOfLocation(location.id),
                        depth: 1,
                        icon: Icons.square_foot_outlined,
                        isSelected: widget.selectedLocationId == location.id,
                        onTap: () {
                          /// Ghi nhớ nhóm đang mở để đóng mở lại drawer vẫn
                          /// thấy đúng vị trí đã chọn.
                          setState(() {
                            _unassignedExpanded = true;
                          });
                          widget.onSelect(
                            rackId: null,
                            shelfId: null,
                            locationId: location.id,
                            onlyUnassigned: false,
                          );
                        },
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Divider(height: 1, indent: 16, endIndent: 16),
              const SizedBox(height: 6),
            ],
          );
        }

        /// ===== CÁC KỆ =====
        return _buildRackNode(widget.racks[index - 2]);
      },
    );
  }

  /// Kết quả tìm kiếm: danh sách phẳng theo 3 nhóm Kệ / Giá / Vị trí.
  Widget _buildSearchResults() {
    final racks = _matchedRacks;
    final shelves = _matchedShelves;
    final locations = _matchedLocations;

    if (racks.isEmpty && shelves.isEmpty && locations.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Không tìm thấy kệ, giá hoặc vị trí phù hợp',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: AppColors.gray),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount:
          (racks.isEmpty ? 0 : racks.length + 1) +
          (shelves.isEmpty ? 0 : shelves.length + 1) +
          (locations.isEmpty ? 0 : locations.length + 1),
      itemBuilder: (context, index) {
        /// ===== NHÓM KỆ =====
        if (racks.isNotEmpty) {
          if (index == 0) {
            return _buildGroupLabel(label: 'Kệ (${racks.length})');
          }
          if (index <= racks.length) {
            final rack = racks[index - 1];
            return ProductLocationTreeRow(
              label: rack.codeNameLabel,
              count: widget.productCountOfRack(rack.id),
              depth: 0,
              icon: Icons.warehouse_outlined,
              isSelected: widget.selectedRackId == rack.id,
              onTap: () {
                widget.onSelect(
                  rackId: rack.id,
                  shelfId: null,
                  locationId: null,
                  onlyUnassigned: false,
                );
                Navigator.of(context).pop();
              },
            );
          }
          index -= racks.length + 1;
        }

        /// ===== NHÓM GIÁ ĐỂ ĐỒ =====
        if (shelves.isNotEmpty) {
          if (index == 0) {
            return _buildGroupLabel(label: 'Giá để đồ (${shelves.length})');
          }
          if (index <= shelves.length) {
            final shelf = shelves[index - 1];
            return ProductLocationTreeRow(
              label: _shelfLabel(shelf),
              count: widget.productCountOfShelf(shelf.id),
              depth: 0,
              icon: Icons.shelves,
              isSelected: widget.selectedShelfId == shelf.id,
              onTap: () {
                widget.onSelect(
                  rackId: shelf.parentId,
                  shelfId: shelf.id,
                  locationId: null,
                  onlyUnassigned: false,
                );
                Navigator.of(context).pop();
              },
            );
          }
          index -= shelves.length + 1;
        }

        /// ===== NHÓM VỊ TRÍ =====
        if (locations.isNotEmpty) {
          if (index == 0) {
            return _buildGroupLabel(label: 'Vị trí (${locations.length})');
          }
          final location = locations[index - 1];
          return ProductLocationTreeRow(
            label: _locationLabel(location),
            count: widget.productCountOfLocation(location.id),
            depth: 0,
            icon: Icons.square_foot_outlined,
            isSelected: widget.selectedLocationId == location.id,
            onTap: () {
              widget.onSelect(
                rackId: location.rackId,
                shelfId: location.shelfId,
                locationId: location.id,
                onlyUnassigned: false,
              );
              Navigator.of(context).pop();
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  /// Nhãn nhóm kết quả tìm kiếm.
  Widget _buildGroupLabel({required String label}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 4),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: AppColors.gray,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  /// Nhãn hiển thị của node vị trí — chỉ tên (`Vị trí 2`).
  ///
  /// Mã đầy đủ đã hiện ở node kệ cha nên không cần lặp lại ở cấp con.
  String _locationLabel(ProductLookupLocation location) => location.nameLabel;

  /// Nhãn hiển thị của node giá để đồ — chỉ tên (`Tầng 6`).
  String _shelfLabel(ProductLookupRackShelf shelf) => shelf.nameLabel;

  /// Node kệ — bấm để xổ xuống danh sách giá bên dưới.
  Widget _buildRackNode(ProductLookupRackShelf rack) {
    final rackId = rack.id;
    final isExpanded = rackId != null && _expandedRackId == rackId;
    final count = widget.productCountOfRack(rackId);

    final shelves = widget.shelvesByRack[rackId] ?? const [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProductLocationTreeRow(
          label: rack.codeNameLabel,
          count: count,
          depth: 0,
          icon: Icons.warehouse_outlined,
          hasChildren: shelves.isNotEmpty,
          isExpanded: isExpanded,
          isSelected: widget.selectedRackId == rackId,
          onTap: () {
            setState(() {
              _expandedRackId = isExpanded ? null : rackId;
              _expandedShelfId = null;
            });
            widget.onSelect(
              rackId: rackId,
              shelfId: null,
              locationId: null,
              onlyUnassigned: false,
            );
          },
        ),
        ProductLocationTreeGroup(
          isExpanded: isExpanded,
          childDepth: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [for (final shelf in shelves) _buildShelfNode(shelf)],
          ),
        ),
      ],
    );
  }

  /// Node giá để đồ — bấm để xổ xuống danh sách vị trí.
  Widget _buildShelfNode(ProductLookupRackShelf shelf) {
    final shelfId = shelf.id;
    final isExpanded = shelfId != null && _expandedShelfId == shelfId;
    final count = widget.productCountOfShelf(shelfId);

    final locations = widget.locationsByShelf[shelfId] ?? const [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProductLocationTreeRow(
          label: _shelfLabel(shelf),
          count: count,
          depth: 1,
          icon: Icons.shelves,
          hasChildren: locations.isNotEmpty,
          isExpanded: isExpanded,
          isSelected: widget.selectedShelfId == shelfId,
          onTap: () {
            setState(() {
              _expandedShelfId = isExpanded ? null : shelfId;
            });
            widget.onSelect(
              rackId: widget.selectedRackId,
              shelfId: shelfId,
              locationId: null,
              onlyUnassigned: false,
            );
          },
        ),
        ProductLocationTreeGroup(
          isExpanded: isExpanded,
          childDepth: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final location in locations)
                ProductLocationTreeRow(
                  key: widget.selectedLocationId == location.id
                      ? _selectedLocationKey
                      : null,
                  label: _locationLabel(location),
                  count: widget.productCountOfLocation(location.id),
                  depth: 2,
                  icon: Icons.square_foot_outlined,
                  isSelected: widget.selectedLocationId == location.id,
                  onTap: () => widget.onSelect(
                    rackId: widget.selectedRackId,
                    shelfId: widget.selectedShelfId,
                    locationId: location.id,
                    onlyUnassigned: false,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Kết quả tìm kiếm trong drawer, cache theo từ khoá.
class _SearchCache {
  const _SearchCache({
    required this.keyword,
    required this.racks,
    required this.shelves,
    required this.locations,
  });

  /// Từ khoá mà kết quả này được tính.
  final String keyword;

  /// Kệ khớp từ khoá.
  final List<ProductLookupRackShelf> racks;

  /// Giá để đồ khớp từ khoá.
  final List<ProductLookupRackShelf> shelves;

  /// Vị trí khớp từ khoá.
  final List<ProductLookupLocation> locations;
}
