import 'dart:async';

import 'package:flutter/material.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/base/widgets/qr_barcode_scanner_page.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/helpers/location_code_helper.dart';
import 'package:rtc_erp/common/services/device/pda_helper.dart';
import 'package:rtc_erp/common/utils/snack_bar_helper.dart';
import 'package:rtc_erp/di/injection.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_location_code_resolver.dart';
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

/// Bottom sheet chọn nhiều vị trí kho cho một dòng sản phẩm khi kiểm kê.
///
/// Dữ liệu lấy từ sơ đồ vị trí kho Sale của module tra cứu sản phẩm
/// (`GET /SaleWarehouseLocation/get-all` qua [ProductLookupSaleRepo.getLocations])
/// rồi dựng thành cây theo đường dẫn vị trí (`DỰ ÁN > Dãy 1 > Tầng 1 > Kệ A1`).
///
/// Chỉ các cấp lá (có id vị trí) mới chọn được; trả về danh sách vị trí đã chọn
/// (`null` = người dùng huỷ).
class InventoryCheckSaleLocationPickerSheet extends StatefulWidget {
  const InventoryCheckSaleLocationPickerSheet({
    super.key,
    required this.warehouseId,
    this.initialLocationNames = const [],
    this.initialLocationIds = const [],
    this.productGroups = const [],
  });

  /// Id kho đang kiểm kê (bắt buộc để lấy đúng sơ đồ vị trí của kho đó).
  final int warehouseId;

  /// Các ô vị trí hiện tại của dòng sản phẩm (`AddressBox` / `LocationName`)
  /// để chọn sẵn trên cây khi mở sheet.
  final List<String> initialLocationNames;

  /// Toàn bộ id vị trí hiện có của sản phẩm (mọi dòng cùng `ProductSaleID`)
  /// để tick sẵn trên sơ đồ, tránh bỏ sót ô khác khi chỉ đổi 1 dòng.
  final List<int> initialLocationIds;

  /// Danh mục nhóm sản phẩm (`GET /ProductGroup/product-group-new`) để giải
  /// mã `ProductGroupCode` trên tem vị trí (`HN.D.D2.T4.E4.3`).
  final List<InventoryCheckSaleProductGroup> productGroups;

  /// Mở sheet. Trả về các vị trí đã chọn hoặc null nếu huỷ.
  static Future<List<InventoryCheckSalePickedLocation>?> show(
    BuildContext context, {
    required int warehouseId,
    List<String> initialLocationNames = const [],
    List<int> initialLocationIds = const [],
    List<InventoryCheckSaleProductGroup> productGroups = const [],
  }) {
    return showModalBottomSheet<List<InventoryCheckSalePickedLocation>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => InventoryCheckSaleLocationPickerSheet(
        warehouseId: warehouseId,
        initialLocationNames: initialLocationNames,
        initialLocationIds: initialLocationIds,
        productGroups: productGroups,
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

  /// Danh sách node phẳng từ API để khớp mã quét với sơ đồ.
  List<SaleLocationNode> _locations = const [];

  /// Có phải thiết bị PDA hay không (PDA ẩn nút QR, dùng trigger phần cứng).
  bool? _isPda;

  /// Đăng ký trigger phần cứng PDA.
  StreamSubscription<Map<String, dynamic>>? _scanSub;

  /// Scroll tới dòng node vừa quét.
  final ScrollController _scrollController = ScrollController();

  /// Các node lá đang được chọn (nhiều vị trí).
  final Map<String, _PickerNode> _selectedLocations = {};

  /// GlobalKey của từng dòng để cuộn chính xác tới vị trí cần nhảy.
  final Map<String, GlobalKey> _rowKeys = {};

  /// Mã quét nhận được trước khi sơ đồ vị trí tải xong (xử lý sau khi load).
  String? _pendingScanCode;

  @override
  void initState() {
    super.initState();
    _initPda();
    _loadLocations();
  }

  @override
  void dispose() {
    _scanSub?.cancel();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  /// Xác định PDA để quyết định hiện nút QR hay nghe trigger phần cứng.
  Future<void> _initPda() async {
    final isPda = await PdaHelper.isPdaDevice();
    if (!mounted) return;
    setState(() => _isPda = isPda);
    if (isPda) _startScanListening();
  }

  void _startScanListening() {
    if (_scanSub != null || _isPda != true) return;
    _scanSub = PdaHelper.scanStream.listen((event) {
      if (event.containsKey('keyEvent')) return;
      final code = event['code']?.toString().trim();
      if (code == null || code.isEmpty) return;
      _handleScannedLocationCode(code);
    });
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
          _locations = locations;
          _roots = _buildTree(locations);
        });
        _preselectInitialLocations(locations);
        final pending = _pendingScanCode;
        if (pending != null) {
          _pendingScanCode = null;
          _handleScannedLocationCode(pending);
        }
      },
    );
  }

  /// Chọn sẵn các ô vị trí hiện tại của sản phẩm trên cây.
  ///
  /// `AddressBox` chỉ lưu mã ô (vd `E4.3`, `G1.1 ỐC`, `B2.1, F5.3`) không lưu
  /// khu vực, nên khớp theo `BinName` / đoạn cuối `LocationCode`; nếu mã ô
  /// trùng ở nhiều khu vực thì chọn sẵn tất cả để không bỏ sót ô cũ.
  void _preselectInitialLocations(List<SaleLocationNode> locations) {
    final cellCodes = <String>{};
    for (final raw in widget.initialLocationNames) {
      for (final chunk in raw.split(RegExp(r'[,;]+'))) {
        for (final match in RegExp(
          r'[A-Za-z]+\d+(?:\.[A-Za-z0-9]+)*',
        ).allMatches(chunk)) {
          cellCodes.add(match.group(0)!.toUpperCase());
        }
      }
    }
    /// Khớp trực tiếp theo id vị trí trước (nguồn chính xác từ phiếu),
    /// rồi mới khớp theo mã ô trong `AddressBox` khi không có id.
    final initialIds = widget.initialLocationIds.toSet();
    final binsById = <int, SaleLocationNode>{
      for (final location in locations)
        if (!location.deleted && location.id != null) location.id!: location,
    };
    final expanded = <String>{..._expandedKeys};
    final selected = <String, _PickerNode>{..._selectedLocations};
    _PickerNode? firstInitialNode;
    for (final node in _allNodes()) {
      final isInitialById = initialIds.contains(node.locationId);
      final location = binsById[node.locationId!];
      final searchText = (location?.searchText ?? '')
          .toUpperCase()
          .replaceAll(RegExp(r'[,;]+'), ' ');
      final nodeLabel = node.label.trim().toUpperCase();
      final matchedCode = isInitialById
          ? nodeLabel
          : cellCodes.firstWhere(
              (code) =>
                  nodeLabel == code ||
                  nodeLabel.startsWith('$code ') ||
                  nodeLabel.endsWith(' $code') ||
                  RegExp(r'(^|[^A-Z0-9])${RegExp.escape(code)}([^A-Z0-9]|$)')
                      .hasMatch(searchText),
              orElse: () => '',
            );
      if (matchedCode.isEmpty) continue;
      firstInitialNode ??= node;
      selected[node.key] = node;
      for (var i = 1; i <= node.pathParts.length; i++) {
        expanded.add(node.pathParts.sublist(0, i).join(' > '));
      }
    }
    if (cellCodes.isEmpty && initialIds.isEmpty) return;
    if (selected.length == _selectedLocations.length &&
        expanded.length == _expandedKeys.length) {
      return;
    }
    setState(() {
      _selectedLocations
        ..clear()
        ..addAll(selected);
      _expandedKeys
        ..clear()
        ..addAll(expanded);
    });
    final initial = firstInitialNode;
    if (initial != null) _scrollToNode(initial);
  }

  /// Tất cả node lá trong cây.
  Iterable<_PickerNode> _allNodes() sync* {
    for (final root in _roots) {
      yield* _walk(root);
    }
  }

  Iterable<_PickerNode> _walk(_PickerNode node) sync* {
    if (node.locationId != null) yield node;
    for (final child in node.children.values) {
      yield* _walk(child);
    }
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
          Expanded(child: _buildBody()),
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
        onChanged: (value) {
          // Trên mobile (Android / iOS), mã quét từ camera hệ thống hoặc máy
          // quét ngoài được nhập thẳng vào ô tìm kiếm như một lần gõ nhanh.
          // Nhận diện định dạng mã tem (`HN.D.D2.T4.E4.3`, `HN.6.D2.T4.E4.3`)
          // để xử lý y như quét qua nút QR / trigger PDA.
          final normalized = LocationCodeHelper.normalize(value).replaceAll(RegExp(r'\s+'), '');
          if (RegExp(r'^[A-Z0-9]+(\.[A-Z0-9]+){3,}$').hasMatch(normalized)) {
            _searchController.clear();
            setState(() => _keyword = '');
            _handleScannedLocationCode(value.trim());
            return;
          }
          setState(() => _keyword = value);
        },
        decoration: InputDecoration(
          isDense: true,
          hintText: 'Tìm vị trí...',
          prefixIcon: const Icon(Icons.search, size: 20),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_keyword.isNotEmpty)
                IconButton(
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _keyword = '');
                  },
                  icon: const Icon(Icons.clear, size: 18),
                ),
              if (_isPda == false)
                IconButton(
                  onPressed: _openQrScanner,
                  icon: const Icon(Icons.qr_code_scanner,
                      size: 20, color: AppColors.secondaryERP),
                  tooltip: 'Quét mã vị trí',
                ),
            ],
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

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          /// Dựng đủ mọi dòng đang mở (không lazy) để dòng đích luôn có
          /// `BuildContext`, nhờ đó tự cuộn tới vị trí cần nhảy chính xác.
          child: ListView(
            controller: _scrollController,
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
            children: [for (final row in rows) _buildRow(row)],
          ),
        ),
        _buildFooter(),
      ],
    );
  }

  /// Chân sheet: danh sách vị trí đã chọn + nút xác nhận.
  Widget _buildFooter() {
    final selected = _selectedLocations.values.toList();
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      decoration: const BoxDecoration(
        color: AppColors.backgroundLight,
        border: Border(top: BorderSide(color: AppColors.borderColor)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (selected.isNotEmpty) ...[
              Text(
                'Đã chọn ${selected.length} vị trí',
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.gray,
                ),
              ),
              const SizedBox(height: 6),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 72),
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final node in selected)
                        InkWell(
                          onTap: () => _toggleLocation(node),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.secondaryERP.withValues(
                                alpha: 0.1,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  node.label,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.secondaryERP,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.close, size: 12),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            ElevatedButton(
              onPressed:
                  selected.isEmpty ? null : () => _confirmLocations(selected),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryERP,
                disabledBackgroundColor: AppColors.borderColor,
                minimumSize: const Size.fromHeight(44),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                selected.isEmpty
                    ? 'Chọn vị trí'
                    : 'Xác nhận (${selected.length})',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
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
    final isSelected = isLeaf && _selectedLocations.containsKey(node.key);

    return KeyedSubtree(
      key: _rowKeys.putIfAbsent(node.key, () => GlobalKey()),
      child: ProductLocationTreeRow(
        label: node.label,
        depth: node.depth,
        icon: _iconOf(node),
        hasChildren: row.hasChildren,
        isExpanded: row.isExpanded,
        isBold: node.depth == 0,
        count: node.productCount > 0 ? node.productCount : null,
        isSelected: isSelected,
        showCheckbox: isLeaf,
        onTap: () {
          if (row.hasChildren) {
            setState(() {
              if (!_expandedKeys.remove(node.key)) _expandedKeys.add(node.key);
            });
            return;
          }
          if (isLeaf) _toggleLocation(node);
        },
      ),
    );
  }

  /// Mở camera quét mã vị trí (chỉ dùng trên Android / iOS).
  Future<void> _openQrScanner() async {
    final code = await QrBarcodeScannerPage.open(
      context,
      scanMode: ScanMode.all,
      title: 'Quét mã vị trí',
    );
    if (!mounted || code == null || code.trim().isEmpty) return;
    _handleScannedLocationCode(code.trim());
  }

  /// Xử lý mã vị trí từ trigger PDA hoặc camera QR: khớp đúng node trong sơ đồ
  /// (phân biệt các zone có cùng tên ô), tự expand cây tới ô đó và highlight.
  void _handleScannedLocationCode(String code) {
    if (_isLoading) {
      _pendingScanCode = code;
      return;
    }
    final scanned = LocationCodeHelper.normalize(code);
    if (scanned.isEmpty) return;

    final result = _findLocationNodes(scanned);
    debugPrint(
      '📍 picker scan "$code" → locations=${_locations.length}, '
      'groups=${widget.productGroups.length}, hits=${result.length}',
    );
    if (result.isEmpty) {
      final tail = scanned.split('.').last;
      final nearby = _locations
          .where((n) =>
              (n.binName ?? '').toUpperCase() == tail ||
              (n.locationCode ?? '').toUpperCase().endsWith('.$tail'))
          .take(8)
          .map((n) =>
              '${n.locationCode}|${n.zoneName}|${n.levelType}|${n.binName}')
          .join(' ; ');
      debugPrint('📍 picker nearby for "$tail": $nearby');
    }
    if (result.isEmpty) {
      context.showMessage(
        'Mã "$code" không khớp vị trí nào trong sơ đồ',
        type: SnackBarType.error,
      );
      return;
    }
    if (result.length > 1) {
      context.showMessage(
        'Mã "$code" trùng ở nhiều khu vực, vui lòng chọn đúng vị trí trong cây',
        type: SnackBarType.info,
      );
      return;
    }

    final node = result.first;
    setState(() {
      _searchController.clear();
      _keyword = '';
      _selectedLocations[node.key] = node;
      // Mở tất cả cấp dẫn tới node lá vừa quét.
      for (var i = 1; i <= node.pathParts.length; i++) {
        _expandedKeys.add(node.pathParts.sublist(0, i).join(' > '));
      }
    });
    _scrollToNode(node);
  }

  /// Tìm các node lá khớp [scanned].
  ///
  /// Mã tem `HN.<ProductGroupCode>.<đường dẫn ô>` (vd `HN.D.D2.T4.E4.3`) được
  /// giải mã qua danh mục nhóm sản phẩm để xác định đúng khu vực, rồi khớp
  /// đường dẫn với `LocationCode`. Nếu chỉ quét tên ô (`E4.3`, `A1.1`) và tên
  /// đó trùng ở nhiều zone thì trả tất cả để tránh nhảy nhầm khu vực.
  List<_PickerNode> _findLocationNodes(String scanned) {
    final resolver = InventoryCheckLocationCodeResolver(
      locations: _locations,
      groups: widget.productGroups,
    );
    return [
      for (final location in resolver.match(scanned))
        if (_nodeOf(location) case final node?) node,
    ];
  }

  /// Tìm node lá trong cây tương ứng với [location].
  _PickerNode? _nodeOf(SaleLocationNode location) {
    _PickerNode? current;
    Map<String, _PickerNode> siblings = {
      for (final root in _roots)
        root.key.toLowerCase().replaceAll(RegExp(r'\s+'), ' '): root,
    };
    for (final segment in location.pathParts) {
      final key = segment.toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
      current = siblings[key];
      if (current == null) return null;
      siblings = current.children;
    }
    return current?.locationId != null ? current : null;
  }

  /// Cuộn tới dòng của [node] sau khi khung cây đã render.
  void _scrollToNode(_PickerNode node) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final rowContext = _rowKeys[node.key]?.currentContext;
      if (rowContext != null) {
        Scrollable.ensureVisible(
          rowContext,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          alignment: 0.3,
        );
        return;
      }
      if (!_scrollController.hasClients) return;
      final targetIndex = _rows.indexWhere((r) => r.node.key == node.key);
      if (targetIndex < 0) return;
      final offset = targetIndex * 52.0 - 120;
      _scrollController.animateTo(
        offset < 0 ? 0 : offset,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  /// Bật / tắt chọn một vị trí lá.
  void _toggleLocation(_PickerNode node) {
    setState(() {
      if (_selectedLocations.containsKey(node.key)) {
        _selectedLocations.remove(node.key);
      } else {
        _selectedLocations[node.key] = node;
      }
    });
  }

  /// Xác nhận trả về danh sách vị trí đã chọn.
  void _confirmLocations(List<_PickerNode> nodes) {
    Navigator.pop(
      context,
      [
        for (final node in nodes)
          InventoryCheckSalePickedLocation(
            id: node.locationId!,
            label: node.pathLabel,
          ),
      ],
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
