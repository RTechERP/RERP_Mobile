import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_select_sheet.dart';

/// Bottom sheet bộ lọc của màn tra cứu sản phẩm.
///
/// Gồm 4 trường:
/// - Kệ: chọn 1 kệ trong kho (dữ liệu lấy từ API `get-rack-shelves`).
/// - Giá để đồ: chọn 1 giá thuộc kệ đang chọn (dữ liệu từ API).
/// - Vị trí (Hộp): chọn 1 hộp thuộc giá đang chọn (dữ liệu từ API `get-all`).
/// - Tìm kiếm theo từ khoá: lọc theo mã / tên SP, serial, mã QR.
///
/// Từ khoá độc lập với sơ đồ vị trí nên được áp dụng riêng.
class ProductLookupFilterSheet extends StatefulWidget {
  const ProductLookupFilterSheet({
    super.key,
    required this.racks,
    required this.shelves,
    required this.locations,
    required this.selectedRackId,
    required this.selectedShelfId,
    required this.selectedLocationId,
    required this.initialKeyword,
    required this.onApply,
  });

  /// Danh sách kệ trong kho.
  final List<ProductLookupRackShelf> racks;

  /// Danh sách giá để đồ trong kho.
  final List<ProductLookupRackShelf> shelves;

  /// Danh sách vị trí (hộp) trong kho.
  final List<ProductLookupLocation> locations;

  /// Id kệ đang chọn (null = tất cả).
  final int? selectedRackId;

  /// Id giá để đồ đang chọn (null = tất cả).
  final int? selectedShelfId;

  /// Id vị trí đang chọn (null = tất cả).
  final int? selectedLocationId;

  /// Từ khoá đang áp dụng.
  final String initialKeyword;

  /// Áp dụng bộ lọc.
  ///
  /// Giá trị `null` ở mỗi cấp nghĩa là "không lọc ở cấp đó".
  final void Function({
    required int? rackId,
    required int? shelfId,
    required int? locationId,
    required String keyword,
  })
  onApply;

  /// Mở sheet bộ lọc.
  static Future<void> show(
    BuildContext context, {
    required List<ProductLookupRackShelf> racks,
    required List<ProductLookupRackShelf> shelves,
    required List<ProductLookupLocation> locations,
    required int? selectedRackId,
    required int? selectedShelfId,
    required int? selectedLocationId,
    required String initialKeyword,
    required void Function({
      required int? rackId,
      required int? shelfId,
      required int? locationId,
      required String keyword,
    })
    onApply,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ProductLookupFilterSheet(
        racks: racks,
        shelves: shelves,
        locations: locations,
        selectedRackId: selectedRackId,
        selectedShelfId: selectedShelfId,
        selectedLocationId: selectedLocationId,
        initialKeyword: initialKeyword,
        onApply: onApply,
      ),
    );
  }

  @override
  State<ProductLookupFilterSheet> createState() =>
      _ProductLookupFilterSheetState();
}

class _ProductLookupFilterSheetState extends State<ProductLookupFilterSheet> {
  late int? _rackId;
  late int? _shelfId;
  late int? _locationId;
  late final TextEditingController _keywordController;

  @override
  void initState() {
    super.initState();
    _rackId = widget.selectedRackId;
    _shelfId = widget.selectedShelfId;
    _locationId = widget.selectedLocationId;
    _keywordController = TextEditingController(text: widget.initialKeyword);
  }

  @override
  void dispose() {
    _keywordController.dispose();
    super.dispose();
  }

  /// Danh sách giá để đồ lọc theo kệ đang chọn.
  List<ProductLookupRackShelf> get _visibleShelves {
    final rackId = _rackId;
    if (rackId == null) return widget.shelves;
    return widget.shelves.where((e) => e.parentId == rackId).toList();
  }

  /// Danh sách vị trí lọc theo giá đang chọn.
  List<ProductLookupLocation> get _visibleLocations {
    final shelfId = _shelfId;
    if (shelfId == null) return widget.locations;
    return widget.locations.where((e) => e.shelfId == shelfId).toList();
  }

  /// Tên kệ đang chọn.
  String get _rackLabel {
    final id = _rackId;
    if (id == null) return 'Tất cả kệ';
    for (final rack in widget.racks) {
      if (rack.id == id) return rack.displayLabel;
    }
    return 'Tất cả kệ';
  }

  /// Tên giá để đồ đang chọn.
  String get _shelfLabel {
    final id = _shelfId;
    if (id == null) return 'Tất cả giá để đồ';
    for (final shelf in widget.shelves) {
      if (shelf.id == id) return shelf.displayLabel;
    }
    return 'Tất cả giá để đồ';
  }

  /// Tên vị trí đang chọn.
  String get _locationLabel {
    final id = _locationId;
    if (id == null) return 'Tất cả vị trí';
    for (final location in widget.locations) {
      if (location.id == id) return location.displayLabel;
    }
    return 'Tất cả vị trí';
  }

  /// Mở sheet chọn kệ.
  Future<void> _pickRack() async {
    if (widget.racks.isEmpty) return;
    await ProductLookupSelectSheet.show<ProductLookupRackShelf>(
      context,
      title: 'Chọn kệ',
      hintText: 'Tìm theo tên hoặc mã kệ...',
      items: widget.racks,
      labelOf: (item) => item.displayLabel,
      searchTextOf: (item) => item.searchText,
      initialSelectedItem: _findRack(widget.racks, _rackId),
      clearLabel: 'Tất cả kệ',
      onClear: () => setState(() {
        _rackId = null;
        _shelfId = null;
        _locationId = null;
      }),
      onSelected: (item) => setState(() {
        _rackId = item.id;
        // Đổi kệ thì các cấp con cũ không còn hợp lệ.
        _shelfId = null;
        _locationId = null;
      }),
    );
  }

  /// Mở sheet chọn giá để đồ.
  Future<void> _pickShelf() async {
    final shelves = _visibleShelves;
    if (shelves.isEmpty) return;
    await ProductLookupSelectSheet.show<ProductLookupRackShelf>(
      context,
      title: 'Chọn giá để đồ',
      hintText: 'Tìm theo mã hoặc tên giá...',
      items: shelves,
      labelOf: (item) => item.displayLabel,
      searchTextOf: (item) => item.searchText,
      initialSelectedItem: _findRack(shelves, _shelfId),
      clearLabel: 'Tất cả giá để đồ',
      onClear: () => setState(() {
        _shelfId = null;
        _locationId = null;
      }),
      onSelected: (item) => setState(() {
        _shelfId = item.id;
        // Đổi giá thì vị trí cũ không còn hợp lệ.
        _locationId = null;
      }),
    );
  }

  /// Mở sheet chọn vị trí (hộp).
  Future<void> _pickLocation() async {
    final locations = _visibleLocations;
    if (locations.isEmpty) return;
    await ProductLookupSelectSheet.show<ProductLookupLocation>(
      context,
      title: 'Chọn vị trí (hộp)',
      hintText: 'Tìm theo mã hoặc tên vị trí...',
      items: locations,
      labelOf: (item) => item.displayLabel,
      searchTextOf: (item) => item.searchText,
      initialSelectedItem: _findLocation(locations, _locationId),
      clearLabel: 'Tất cả vị trí',
      onClear: () => setState(() => _locationId = null),
      onSelected: (item) => setState(() => _locationId = item.id),
    );
  }

  /// Tìm kệ theo id.
  static ProductLookupRackShelf? _findRack(
    List<ProductLookupRackShelf> items,
    int? id,
  ) {
    if (id == null) return null;
    for (final item in items) {
      if (item.id == id) return item;
    }
    return null;
  }

  /// Tìm vị trí theo id.
  static ProductLookupLocation? _findLocation(
    List<ProductLookupLocation> items,
    int? id,
  ) {
    if (id == null) return null;
    for (final item in items) {
      if (item.id == id) return item;
    }
    return null;
  }

  /// Áp dụng bộ lọc và đóng sheet.
  void _apply() {
    widget.onApply(
      rackId: _rackId,
      shelfId: _shelfId,
      locationId: _locationId,
      keyword: _keywordController.text.trim(),
    );
    Navigator.of(context).pop();
  }

  /// Xoá toàn bộ bộ lọc.
  void _clear() {
    setState(() {
      _rackId = null;
      _shelfId = null;
      _locationId = null;
      _keywordController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 10),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.line,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Bộ lọc tra cứu',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.heading,
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// ===== TỪ KHOÁ =====
                    const Text(
                      'Tìm kiếm theo từ khoá',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.heading,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _keywordController,
                      textInputAction: TextInputAction.search,
                      style: const TextStyle(fontSize: 13.5),
                      decoration: InputDecoration(
                        hintText: 'Mã SP, tên SP, serial, mã QR...',
                        hintStyle: const TextStyle(
                          color: AppColors.hintText,
                          fontSize: 13.5,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          size: 18,
                          color: AppColors.gray,
                        ),
                        prefixIconConstraints: const BoxConstraints(
                          minWidth: 34,
                          minHeight: 34,
                        ),
                        isDense: true,
                        filled: true,
                        fillColor: AppColors.backgroundLight,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.borderColor,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.borderColor,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.primaryERP,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    /// ===== KỆ =====
                    _buildField(
                      label: 'Kệ',
                      icon: Icons.warehouse_outlined,
                      value: _rackLabel,
                                      onTap: _pickRack,
                    ),
                    const SizedBox(height: 12),

                    /// ===== GIÁ ĐỂ ĐỒ =====
                    _buildField(
                      label: 'Giá để đồ',
                      icon: Icons.shelves,
                      value: _shelfLabel,
                                      onTap: _pickShelf,
                    ),
                    const SizedBox(height: 12),

                    /// ===== VỊ TRÍ (HỘP) =====
                    _buildField(
                      label: 'Vị trí (hộp)',
                      icon: Icons.square_foot_outlined,
                      value: _locationLabel,
                                      onTap: _pickLocation,
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 16 + bottomInset),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _clear,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primaryERP,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: AppColors.primaryERP),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Xoá lọc',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _apply,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryERP,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Áp dụng',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Một ô chọn: nhãn + giá trị hiện tại + mũi tên mở sheet.
  Widget _buildField({
    required String label,
    required IconData icon,
    required String value,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.heading,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Row(
              children: [
                Icon(icon, size: 18, color: AppColors.gray),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.enableText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  size: 18,
                  color: AppColors.gray,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
