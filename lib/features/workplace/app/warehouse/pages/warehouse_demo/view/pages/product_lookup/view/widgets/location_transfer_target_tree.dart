import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_location_tree.dart';

/// Cây vị trí kho nhúng thẳng trong khối "Vị trí mới".
///
/// Người dùng mở kệ → giá → vị trí và tích chọn vị trí đích ngay tại chỗ,
/// không cần mở bottom sheet riêng. Có ô tìm kiếm để lọc nhanh khi kho
/// nhiều vị trí. Các vị trí đã chọn được gom lên đầu dạng chip để dễ kiểm
/// tra và bỏ chọn nhanh.
class LocationTransferTargetTree extends StatefulWidget {
  const LocationTransferTargetTree({
    super.key,
    required this.racks,
    required this.shelvesByRack,
    required this.locationsByShelf,
    required this.selectedLocationIds,
    required this.onToggleLocation,
    this.excludedLocationIds = const {},
    this.otherLocations = const [],
  });

  /// Danh sách kệ (cấp 1).
  final List<ProductLookupRackShelf> racks;

  /// Map `rackId` → danh sách giá con.
  final Map<int, List<ProductLookupRackShelf>> shelvesByRack;

  /// Map `shelfId` → danh sách vị trí.
  final Map<int, List<ProductLookupLocation>> locationsByShelf;

  /// Tập id vị trí đang được chọn.
  final Set<int> selectedLocationIds;

  /// Tập id vị trí không được chọn làm vị trí đích (vị trí hiện tại của SP).
  final Set<int> excludedLocationIds;

  /// Nhóm "Vị trí khác (chưa gán kệ / giá)" — các vị trí không thuộc kệ nào.
  final List<ProductLookupLocation> otherLocations;

  /// Bấm 1 vị trí để chọn / bỏ chọn.
  final void Function(int locationId) onToggleLocation;

  @override
  State<LocationTransferTargetTree> createState() =>
      _LocationTransferTargetTreeState();
}

class _LocationTransferTargetTreeState
    extends State<LocationTransferTargetTree> {
  /// Id kệ đang mở xuống.
  int? _expandedRackId;

  /// Id giá đang mở xuống.
  int? _expandedShelfId;

  /// Nhóm "Vị trí khác (chưa gán kệ / giá)" đang mở xuống hay không.
  bool _isOtherExpanded = false;

  /// Controller của ô tìm kiếm.
  final TextEditingController _searchController = TextEditingController();

  /// Từ khoá tìm kiếm (đã lowercase).
  String _keyword = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildSearchBox(),
        const SizedBox(height: 8),
        if (widget.racks.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text(
              'Kho chưa có vị trí nào',
              style: TextStyle(fontSize: 12.5, color: AppColors.gray),
            ),
          )
        else if (_keyword.isNotEmpty)
          _buildSearchResults()
        else ...[
          _buildTree(),
          _buildOtherLocations(),
        ],
      ],
    );
  }

  /// Ô tìm kiếm kệ / giá / vị trí.
  Widget _buildSearchBox() {
    return TextField(
      controller: _searchController,
      onChanged: (value) =>
          setState(() => _keyword = value.trim().toLowerCase()),
      style: const TextStyle(fontSize: 13),
      textInputAction: TextInputAction.search,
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
                icon: const Icon(Icons.close, color: AppColors.gray, size: 16),
                onPressed: () {
                  _searchController.clear();
                  setState(() => _keyword = '');
                },
              ),
        isDense: true,
        filled: true,
        fillColor: AppColors.backgroundLight,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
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
          borderSide: const BorderSide(color: AppColors.primaryERP, width: 1.2),
        ),
      ),
    );
  }

  /// Cây kệ → giá → vị trí.
  Widget _buildTree() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [for (final rack in widget.racks) _buildRackNode(rack)],
    );
  }

  /// Kết quả tìm kiếm: danh sách phẳng các vị trí khớp từ khoá.
  Widget _buildSearchResults() {
    final matched = _matchedLocations;

    if (matched.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Text(
          'Không tìm thấy vị trí phù hợp',
          style: TextStyle(fontSize: 12.5, color: AppColors.gray),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final location in matched)
          if (location.id != null)
            ProductLocationTreeRow(
              label: _fullPath(location),
              depth: 0,
              icon: Icons.square_foot_outlined,
              showCheckbox: true,
              isSelected: widget.selectedLocationIds.contains(location.id),
              onTap: () => widget.onToggleLocation(location.id!),
            ),
      ],
    );
  }

  /// Node kệ + nhánh giá / vị trí bên dưới.
  Widget _buildRackNode(ProductLookupRackShelf rack) {
    final shelves = widget.shelvesByRack[rack.id] ?? const [];
    final isExpanded = _expandedRackId == rack.id;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProductLocationTreeRow(
          label: rack.nameLabel,
          depth: 0,
          icon: Icons.warehouse_outlined,
          isBold: true,
          hasChildren: shelves.isNotEmpty,
          isExpanded: isExpanded,
          onTap: () => setState(() {
            _expandedRackId = isExpanded ? null : rack.id;
            _expandedShelfId = null;
          }),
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

  /// Node giá để đồ + nhánh vị trí bên dưới.
  Widget _buildShelfNode(ProductLookupRackShelf shelf) {
    final locations = (widget.locationsByShelf[shelf.id] ?? const [])
        .where((e) => !_isExcluded(e))
        .toList(growable: false);
    final isExpanded = _expandedShelfId == shelf.id;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProductLocationTreeRow(
          label: shelf.nameLabel,
          depth: 1,
          icon: Icons.shelves,
          hasChildren: locations.isNotEmpty,
          isExpanded: isExpanded,
          onTap: () => setState(() {
            _expandedShelfId = isExpanded ? null : shelf.id;
          }),
        ),
        ProductLocationTreeGroup(
          isExpanded: isExpanded,
          childDepth: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final location in locations)
                if (location.id != null)
                  ProductLocationTreeRow(
                    label: location.nameLabel,
                    depth: 2,
                    icon: Icons.square_foot_outlined,
                    showCheckbox: true,
                    isSelected: widget.selectedLocationIds.contains(
                      location.id,
                    ),
                    onTap: () => widget.onToggleLocation(location.id!),
                  ),
            ],
          ),
        ),
      ],
    );
  }

  /// Danh sách vị trí khớp từ khoá (theo tên / mã kệ, giá, vị trí).
  List<ProductLookupLocation> get _matchedLocations {
    final shelfNames = <int, String>{};
    for (final entry in widget.shelvesByRack.entries) {
      for (final shelf in entry.value) {
        final shelfId = shelf.id;
        if (shelfId == null) continue;
        shelfNames[shelfId] = shelf.nameLabel;
      }
    }

    final result = <ProductLookupLocation>[];
    for (final entry in widget.locationsByShelf.entries) {
      final shelfName = shelfNames[entry.key] ?? '';

      for (final location in entry.value) {
        if (_isExcluded(location)) continue;

        final haystack = [
          location.nameLabel,
          location.locationCode,
          location.locationCodeDisplay,
          location.rackName,
          location.shelfName,
          shelfName,
        ].map((e) => (e ?? '').toLowerCase()).join(' ');

        if (haystack.contains(_keyword)) result.add(location);
      }
    }

    /// Nhóm "Vị trí khác" không thuộc giá nào nên không có trong map.
    for (final location in widget.otherLocations) {
      if (_isExcluded(location)) continue;

      final haystack = [
        location.nameLabel,
        location.locationCode,
        location.locationCodeDisplay,
      ].map((e) => (e ?? '').toLowerCase()).join(' ');

      if (haystack.contains(_keyword)) result.add(location);
    }

    return result;
  }

  /// Nhóm "Vị trí khác (chưa gán kệ / giá)" — các vị trí không thuộc kệ nào.
  ///
  /// Hiển thị dưới cùng cây kệ, tương ứng nhóm "Vị trí chưa gán" của bản Web.
  Widget _buildOtherLocations() {
    final locations = widget.otherLocations
        .where((e) => !_isExcluded(e))
        .toList(growable: false);
    if (locations.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 10),
        const Divider(height: 1, color: AppColors.borderColor),
        const SizedBox(height: 6),
        ProductLocationTreeRow(
          label: 'Vị trí khác (chưa gán kệ / giá)',
          depth: 0,
          icon: Icons.help_outline,
          isBold: true,
          hasChildren: true,
          isExpanded: _isOtherExpanded,
          onTap: () => setState(() => _isOtherExpanded = !_isOtherExpanded),
        ),
        ProductLocationTreeGroup(
          isExpanded: _isOtherExpanded,
          childDepth: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final location in locations)
                if (location.id != null)
                  ProductLocationTreeRow(
                    label: location.nameLabel,
                    depth: 1,
                    icon: Icons.square_foot_outlined,
                    showCheckbox: true,
                    isSelected: widget.selectedLocationIds.contains(
                      location.id,
                    ),
                    onTap: () => widget.onToggleLocation(location.id!),
                  ),
            ],
          ),
        ),
      ],
    );
  }

  /// Vị trí này có đang là vị trí hiện tại của sản phẩm đang chuyển không.
  ///
  /// Vị trí hiện tại không thể là vị trí đích — không hiện trong cây chọn.
  bool _isExcluded(ProductLookupLocation location) {
    final id = location.id;
    if (id == null) return false;
    return widget.excludedLocationIds.contains(id);
  }

  /// Đường dẫn đầy đủ của 1 vị trí: `Kệ 9 › Tầng 3 › Vị trí 8`.
  ///
  /// Dùng khi tìm kiếm để người dùng biết vị trí nằm ở kệ / giá nào.
  String _fullPath(ProductLookupLocation location) {
    final parts = <String>[
      if ((location.rackName ?? '').trim().isNotEmpty)
        (location.rackName ?? '').trim(),
      if ((location.shelfName ?? '').trim().isNotEmpty)
        (location.shelfName ?? '').trim(),
    ];

    parts.add(location.nameLabel);
    return parts.join(' › ');
  }
}
