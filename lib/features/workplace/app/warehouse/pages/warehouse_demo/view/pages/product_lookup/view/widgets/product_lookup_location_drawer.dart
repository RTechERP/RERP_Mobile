import 'dart:async';

import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_drawer_skeleton.dart';

/// Kích thước icon node trong cây vị trí.
const double _kIconSize = 30;

/// Khoảng cách ngang giữa tâm icon của node cha và mép trái icon node con.
const double _kDepthIndent = 34;

/// Lề trái của mép trang trí (viền / nền) của node ở cấp gốc.
const double _kRootIconLeft = 12;

/// Khoảng cách từ tâm icon node cha tới mép trái icon node con.
///
/// Nhánh ngang nối từ đường dọc (đi qua tâm icon cha) tới gần mép icon con.
const double _kBranchLen = 12;

/// Khoảng hở giữa đầu nhánh ngang và mép trái icon node con.
///
/// Giữ cho nhánh không dính sát vào viền icon.
const double _kIconGap = 7;

/// Khoảng hở bên trong giữa viền / nền của node và mép trái icon.
///
/// Áp dụng cho node cấp gốc (các cấp con đã có nhánh ngang ngăn cách).
const double _kRowPad = 8;

/// Khoảng cách từ mép dưới của icon node cha tới đỉnh nhóm node con.
///
/// Dùng để kéo đường kết nối dọc lên chạm đáy icon cha.
const double _kConnectorRise = 9;

/// Mép trái icon node theo cấp (toạ độ ngang tuyệt đối trong drawer).
double _iconLeft(int depth) =>
    _kRootIconLeft + _kRowPad + depth * _kDepthIndent;

/// Toạ độ đường kết nối dọc của các node con thuộc node cha ở cấp [depth].
///
/// Chạy qua tâm icon của node cha.
double _connectorX(int depth) => _iconLeft(depth) + _kIconSize / 2;

/// Mép trái nội dung của 1 dòng node theo cấp.
///
/// Cấp gốc bắt đầu từ lề trang trí, cấp con bắt đầu từ đường kết nối dọc.
double _contentLeft(int depth) =>
    depth == 0 ? _kRootIconLeft : _connectorX(depth - 1);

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
  bool _unassignedExpanded = false;

  /// Từ khoá đang lọc cây vị trí (theo tên / mã kệ, giá, vị trí).
  final TextEditingController _searchController = TextEditingController();

  /// Timer debounce cho ô tìm kiếm trong drawer.
  Timer? _searchDebounce;

  /// Từ khoá đang lọc cây vị trí (đã lowercase).
  String _keyword = '';

  /// Cache kết quả tìm kiếm của drawer.
  _SearchCache? _searchCacheValue;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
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
          .where((e) => _matches(e.name) || _matches(e.code))
          .toList(growable: false),
      shelves: widget.shelves
          .where(
            (e) =>
                _matches(e.name) || _matches(e.code) || _matches(e.parentName),
          )
          .toList(growable: false),
      locations: widget.locations
          .where(
            (e) =>
                _matches(e.locationName) ||
                _matches(e.locationCode) ||
                _matches(e.locationCodeDisplay) ||
                _matches(e.rawLocationCode) ||
                _matches(e.rackName) ||
                _matches(e.shelfName),
          )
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
      padding: const EdgeInsets.only(top: 12, bottom: 16),
      itemCount: widget.racks.length + 2,
      itemBuilder: (context, index) {
        /// ===== GỐC CÂY: TẤT CẢ TRONG KHO =====
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _RootNode(
              label: 'Tất cả trong kho',
              count: widget.totalProductCount,
              selected:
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
              _RootNode(
                label: 'Vị trí chưa gán',
                count: widget.unassignedLocationCount,
                subtitle: widget.unassignedProductCount == 0
                    ? null
                    : '${widget.unassignedProductCount} sản phẩm chưa gán',
                icon: Icons.help_outline,
                hasChildren: widget.unassignedLocations.isNotEmpty,
                isExpanded: _unassignedExpanded,
                selected: widget.onlyUnassigned,
                onTap: () {
                  setState(() {
                    _unassignedExpanded = !_unassignedExpanded;
                  });
                  widget.onSelect(
                    rackId: null,
                    shelfId: null,
                    locationId: null,
                    onlyUnassigned: true,
                  );
                },
              ),
              _ExpandableGroup(
                isExpanded: _unassignedExpanded,
                childDepth: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final location in widget.unassignedLocations)
                      _TreeRow(
                        label: _locationLabel(location),
                        subtitle: location.locationName,
                        count: widget.productCountOfLocation(location.id),
                        depth: 1,
                        icon: Icons.square_foot_outlined,
                        isSelected: widget.selectedLocationId == location.id,
                        onTap: () => widget.onSelect(
                          rackId: null,
                          shelfId: null,
                          locationId: location.id,
                          onlyUnassigned: false,
                        ),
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
            return _TreeRow(
              label: rack.name ?? rack.code ?? '--',
              subtitle: rack.code,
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
            return _TreeRow(
              label: _shelfLabel(shelf),
              subtitle: shelf.name,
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
          return _TreeRow(
            label: _locationLabel(location),
            subtitle: location.locationName,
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

  /// Nhãn hiển thị của node vị trí: mã vị trí (`K9.T4.VT3`) là định danh
  /// duy nhất, còn `LocationName` là mô tả tường minh nên hiển thị ở dòng phụ.
  String _locationLabel(ProductLookupLocation location) {
    final code = (location.locationCode ?? '').trim();
    if (code.isNotEmpty) return code;
    final display = (location.locationCodeDisplay ?? '').trim();
    if (display.isNotEmpty) return display;
    final name = (location.locationName ?? '').trim();
    return name.isEmpty ? '--' : name;
  }

  /// Nhãn hiển thị của node giá để đồ: `Giá K9.T4`.
  ///
  /// Mã giá (`Code`) là định danh duy nhất (`K9.T4`), còn `Name` là mô tả
  /// tường minh (`Tầng 3`) nên hiển thị ở dòng phụ.
  String _shelfLabel(ProductLookupRackShelf shelf) {
    final code = (shelf.code ?? '').trim();
    if (code.isNotEmpty) return 'Giá $code';
    return (shelf.name ?? '').trim().isEmpty ? '--' : shelf.name!.trim();
  }

  /// Node kệ — bấm để xổ xuống danh sách giá bên dưới.
  Widget _buildRackNode(ProductLookupRackShelf rack) {
    final rackId = rack.id;
    final isExpanded = rackId != null && _expandedRackId == rackId;
    final count = widget.productCountOfRack(rackId);

    final shelves = widget.shelvesByRack[rackId] ?? const [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _TreeRow(
          label: rack.name ?? rack.code ?? '--',
          subtitle: rack.code,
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
        _ExpandableGroup(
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
        _TreeRow(
          label: _shelfLabel(shelf),
          subtitle: shelf.name,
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
        _ExpandableGroup(
          isExpanded: isExpanded,
          childDepth: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final location in locations)
                _TreeRow(
                  label: _locationLabel(location),
                  subtitle: location.locationName,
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

/// Nhóm node con — hiện / ẩn trực tiếp (không animation để tránh lag).
///
/// Vẽ thêm đường dọc nối từ node cha xuống các node con để cây rõ ràng.
class _ExpandableGroup extends StatelessWidget {
  const _ExpandableGroup({
    required this.isExpanded,
    required this.child,
    this.childDepth = 1,
  });

  /// Đang mở hay không.
  final bool isExpanded;

  /// Nội dung nhóm con.
  final Widget child;

  /// Cấp của các node con (dùng để canh đường kết nối).
  final int childDepth;

  @override
  Widget build(BuildContext context) {
    if (!isExpanded) return const SizedBox.shrink();

    // Trục dọc nối cha → con, chạy qua tâm icon của node cha.
    final connectorX = _connectorX(childDepth - 1);

    return Stack(
      children: [
        /// Đường dọc nối node cha xuống các node con.
        Positioned(
          left: connectorX - 0.75,
          top: -_kConnectorRise,
          bottom: 0,
          child: Container(width: 1.5, color: AppColors.borderColor),
        ),
        child,
      ],
    );
  }
}

/// Node gốc của cây (Tất cả trong kho / Vị trí chưa gán).
class _RootNode extends StatelessWidget {
  const _RootNode({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
    this.icon = Icons.inventory_2_outlined,
    this.hasChildren = false,
    this.isExpanded = false,
    this.subtitle,
  });

  final String label;

  /// Mô tả phụ (vd. số sản phẩm chưa gán vị trí).
  final String? subtitle;

  final int count;
  final bool selected;
  final VoidCallback onTap;
  final IconData icon;

  /// Node có nhánh con hay không (hiển thị mũi tên).
  final bool hasChildren;

  /// Nhánh con đang mở hay không.
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    return _TreeRow(
      label: label,
      subtitle: subtitle,
      count: count,
      depth: 0,
      icon: icon,
      isSelected: selected,
      isBold: true,
      hasChildren: hasChildren,
      isExpanded: isExpanded,
      onTap: onTap,
    );
  }
}

/// Một dòng trong cây vị trí.
class _TreeRow extends StatelessWidget {
  const _TreeRow({
    required this.label,
    required this.count,
    required this.depth,
    required this.isSelected,
    required this.onTap,
    this.subtitle,
    this.icon = Icons.place_outlined,
    this.hasChildren = false,
    this.isExpanded = false,
    this.isBold = false,
  });

  /// Tên node.
  final String label;

  /// Mã node hiển thị phụ.
  final String? subtitle;

  /// Số lượng sản phẩm (badge).
  final int count;

  /// Cấp thụt lề (0 = gốc, 1 = kệ, 2 = giá, 3 = vị trí).
  final int depth;

  /// Icon đại diện.
  final IconData icon;

  /// Node có nhánh con hay không (hiển thị mũi tên).
  final bool hasChildren;

  /// Nhánh con đang mở hay không.
  final bool isExpanded;

  /// Node đang được chọn hay không.
  final bool isSelected;

  /// Node gốc (in đậm).
  final bool isBold;

  /// Bấm vào node.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Thụt lề theo cấp nằm ngoài decoration để viền / nền của node được chọn
    // không tràn ra đè lên đường kết nối của node cha.
    final indent = _contentLeft(depth);

    return Padding(
      padding: EdgeInsets.only(left: indent),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          splashColor: AppColors.primaryERP.withValues(alpha: 0.08),
          highlightColor: AppColors.primaryERP.withValues(alpha: 0.04),
          child: Container(
            padding: EdgeInsets.fromLTRB(depth == 0 ? _kRowPad : 0, 9, 10, 9),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primaryERP.withValues(alpha: 0.09)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: isSelected
                  ? Border.all(
                      color: AppColors.primaryERP.withValues(alpha: 0.28),
                    )
                  : null,
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.primaryERP.withValues(alpha: 0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              children: [
                /// Nhánh ngang nối từ đường dọc của node cha vào icon.
                if (depth > 0) ...[
                  Container(
                    width: _kBranchLen,
                    height: 1.5,
                    color: AppColors.borderColor,
                  ),
                  const SizedBox(width: _kIconGap),
                ],

                /// Icon node — bo tròn, đổi màu khi được chọn.
                Container(
                  width: _kIconSize,
                  height: _kIconSize,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? LinearGradient(
                            colors: [
                              AppColors.primaryERP,
                              AppColors.primaryERP.withValues(alpha: 0.78),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: isSelected ? null : AppColors.backgroundLight,
                    borderRadius: BorderRadius.circular(9),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.primaryERP.withValues(
                                alpha: 0.3,
                              ),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Icon(
                    icon,
                    size: 15,
                    color: isSelected ? Colors.white : AppColors.gray,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: isBold ? 13.5 : 13,
                          fontWeight: isBold
                              ? FontWeight.w700
                              : (isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500),
                          color: isSelected
                              ? AppColors.primaryERP
                              : AppColors.enableText,
                          height: 1.2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if ((subtitle ?? '').trim().isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 1),
                          child: Text(
                            subtitle!.trim(),
                            style: const TextStyle(
                              fontSize: 10.5,
                              color: AppColors.gray,
                              height: 1.25,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _CountBadge(count: count, isSelected: isSelected),
                if (hasChildren) ...[
                  const SizedBox(width: 4),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                    color: isSelected ? AppColors.primaryERP : AppColors.gray,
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

/// Badge số lượng sản phẩm.
class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count, this.isSelected = false});

  /// Số lượng sản phẩm.
  final int count;

  /// Node đang được chọn hay không (đổi màu badge).
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final hasItems = count > 0;

    return Container(
      constraints: const BoxConstraints(minWidth: 28),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: isSelected && hasItems
            ? LinearGradient(
                colors: [
                  AppColors.primaryERP,
                  AppColors.primaryERP.withValues(alpha: 0.85),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: isSelected && hasItems
            ? null
            : (hasItems
                  ? AppColors.primaryERP.withValues(alpha: 0.1)
                  : AppColors.backgroundLight),
        borderRadius: BorderRadius.circular(20),
        border: isSelected && hasItems
            ? null
            : Border.all(
                color: hasItems
                    ? AppColors.primaryERP.withValues(alpha: 0.28)
                    : AppColors.borderColor,
              ),
      ),
      child: Text(
        '$count',
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: isSelected && hasItems
              ? Colors.white
              : (hasItems ? AppColors.primaryERP : AppColors.gray),
        ),
      ),
    );
  }
}
