import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/services/permissions/permission_service.dart';
import 'package:rtc_erp/common/enums/index.dart';
import 'package:rtc_erp/common/widgets/form/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_difference_chip.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_location_picker_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';

/// Kết quả nhập từ bottom sheet cập nhật kết quả kiểm kê.
///
/// Mỗi hành động trả về một kết quả riêng: [InventoryCountSaleItemSaveResult]
/// cho nút "Lưu số lượng", [InventoryCountSaleLocationSaveResult] cho nút
/// "Lưu vị trí". Hai thao tác độc lập nên người dùng có thể đổi vị trí mà
/// không cần nhập số lượng trước.
class InventoryCountSaleItemEditResult {
  const InventoryCountSaleItemEditResult({
    required this.quantityActual,
    required this.note,
    this.pickedLocations = const [],
    this.locationQuantities = const {},
    this.hasPickedLocations = false,
  });

  /// Số lượng thực tế đã kiểm kê.
  final double quantityActual;

  /// Ghi chú kèm theo.
  final String note;

  /// Vị trí đã xác nhận trong picker tại thời điểm bấm "Lưu số lượng".
  ///
  /// Bắt buộc mang theo: sheet trước đây chỉ giữ lựa chọn này trong state
  /// cục bộ và chỉ trả về khi bấm "Lưu vị trí". Người dùng chọn vị trí rồi
  /// bấm "Lưu số lượng" sẽ mất lựa chọn, nháp gửi lên server với
  /// `LocationID = 0` và bị lưu vào dòng chưa có vị trí.
  final List<InventoryCheckSalePickedLocation> pickedLocations;

  /// Số lượng phân bổ thủ công theo từng vị trí (key = id vị trí).
  final Map<int, double> locationQuantities;

  /// Đã xác nhận picker vị trí hay chưa (kể cả khi bỏ hết tick).
  final bool hasPickedLocations;
}

/// Kết quả xác nhận vị trí từ nút "Lưu vị trí".
class InventoryCountSaleLocationSaveResult {
  const InventoryCountSaleLocationSaveResult({
    required this.pickedLocations,
    this.locationQuantities = const {},
  });

  /// Toàn bộ vị trí người dùng xác nhận lần cuối trong picker.
  final List<InventoryCheckSalePickedLocation> pickedLocations;

  /// Số lượng phân bổ thủ công theo từng vị trí (key = id vị trí).
  ///
  /// Chỉ có khi chọn từ 2 vị trí trở lên và sản phẩm còn tồn; rỗng = BLoC
  /// tự suy phân bổ từ `LocationQty` cũ như trước.
  final Map<int, double> locationQuantities;
}

/// Bottom sheet nhập số lượng thực tế, ghi chú và chọn vị trí cho một dòng
/// sản phẩm trong phiếu kiểm kê.
///
/// Quét mã không mở sheet này: mỗi lượt quét được màn ngoài cộng thẳng vào
/// nháp. Sheet chỉ mở khi người dùng bấm vào card để chỉnh sửa tay.
///
/// Có nút "Huỷ" và "Lưu số lượng" (chỉ cập nhật số lượng + ghi chú). Nút
/// "Lưu vị trí" chỉ hiện sau khi người dùng đã chọn và xác nhận vị trí trong
/// picker, tránh bấm nhầm khi chỉ mở sheet để nhập số lượng. Các nút lưu chỉ
/// ghi vào nháp — server chỉ nhận khi bấm "Xác nhận đã kiểm vị trí".
class InventoryCheckSaleSheetItemEditSheet extends StatefulWidget {
  const InventoryCheckSaleSheetItemEditSheet({
    super.key,
    required this.item,
    this.warehouseId,
    this.stagedQuantity,
    this.stagedNote,
    this.stagedLocations = const [],
    this.stagedHasPickedLocations = false,
    this.stagedLocationQuantities = const {},
    this.productGroups = const [],
  });

  /// Dòng sản phẩm cần cập nhật kết quả kiểm kê.
  final InventoryCountSaleSheetItem item;

  /// Id kho của đợt kiểm kê — dùng để lấy sơ đồ vị trí kho khi chọn vị trí.
  final int? warehouseId;

  /// Số lượng đã nhập trong nháp (chưa lưu lên server) — hiển thị sẵn.
  final double? stagedQuantity;

  /// Ghi chú đã nhập trong nháp (chưa lưu lên server) — hiển thị sẵn.
  final String? stagedNote;

  /// Các vị trí mới đã chọn trong nháp (chưa lưu lên server) — hiển thị sẵn.
  final List<InventoryCheckSalePickedLocation> stagedLocations;

  /// Đã xác nhận picker vị trí trong nháp hay chưa.
  final bool stagedHasPickedLocations;

  /// Số lượng phân bổ thủ công theo từng vị trí đã nhập trong nháp.
  final Map<int, double> stagedLocationQuantities;

  /// Danh mục nhóm sản phẩm để giải mã mã tem vị trí khi chọn trong sơ đồ.
  final List<InventoryCheckSaleProductGroup> productGroups;

  /// Mở bottom sheet. Trả về kết quả lưu vị trí / lưu số lượng, hoặc null nếu
  /// người dùng huỷ.
  static Future<Object?> show(
    BuildContext context,
    InventoryCountSaleSheetItem item, {
    int? warehouseId,
    double? stagedQuantity,
    String? stagedNote,
    List<InventoryCheckSalePickedLocation> stagedLocations = const [],
    bool stagedHasPickedLocations = false,
    Map<int, double> stagedLocationQuantities = const {},
    List<InventoryCheckSaleProductGroup> productGroups = const [],
  }) {
    return showModalBottomSheet<Object>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => InventoryCheckSaleSheetItemEditSheet(
        item: item,
        warehouseId: warehouseId,
        stagedQuantity: stagedQuantity,
        stagedNote: stagedNote,
        stagedLocations: stagedLocations,
        stagedHasPickedLocations: stagedHasPickedLocations,
        stagedLocationQuantities: stagedLocationQuantities,
        productGroups: productGroups,
      ),
    );
  }

  @override
  State<InventoryCheckSaleSheetItemEditSheet> createState() =>
      _InventoryCheckSaleSheetItemEditSheetState();
}

class _InventoryCheckSaleSheetItemEditSheetState
    extends State<InventoryCheckSaleSheetItemEditSheet> {
  /// Controller ô số lượng thực tế.
  late final TextEditingController _quantityController;

  /// Controller ô ghi chú.
  late final TextEditingController _noteController;

  /// Lỗi hiển thị dưới ô số lượng thực tế.
  String? _quantityError;

  /// Số lượng thực tế đang nhập.
  ///
  /// `null` = người dùng chưa nhập/quét gì (dòng chưa kiểm kê, ô nhập mới mở
  /// ở giá trị 0). Nếu dòng đã kiểm kê rồi thì khởi tạo theo số lượng thực tế
  /// đã lưu trên card; nếu đã có nháp trong phiếu thì lấy giá trị đã nhập để
  /// không mất dữ liệu.
  double? _quantity;

  /// Toàn bộ vị trí người dùng xác nhận lần cuối (cả vị trí cũ lẫn mới).
  ///
  /// Rỗng = chưa từng mở picker; payload sẽ giữ nguyên `LocationIDs` từ tồn
  /// kho. Khi đã xác nhận picker, danh sách này là nguồn duy nhất để gán
  /// (`replaceExisting: true`), nên bỏ tick ô nào là ô đó được loại bỏ.
  List<InventoryCheckSalePickedLocation>? _selectedLocations;

  /// Đã xác nhận picker vị trí hay chưa.
  bool _hasPickedLocations = false;

  /// Số lượng phân bổ thủ công theo từng vị trí (key = id vị trí).
  ///
  /// Nhập qua bottom sheet riêng [InventoryCheckSaleAllocationSheet]; sheet
  /// này chỉ giữ nháp và trạng thái để bật/tắt nút "Lưu vị trí".
  Map<int, double> _draftQuantities = {};

  /// Vị trí có thay đổi so với vị trí ban đầu của sản phẩm hay không.
  ///
  /// Chỉ khi danh sách ô đã xác nhận trong picker khác tập ô gốc trong
  /// `AddressBox` (bỏ tick ô cũ hoặc tick thêm ô mới) thì nút "Lưu vị trí"
  /// mới hiện — xác nhận picker mà không đổi gì thì không có nút để tránh
  /// bấm nhầm.
  bool get _locationChanged {
    if (!_hasPickedLocations) return false;

    String codeOf(String raw) {
      final match = RegExp(
        r'[A-Za-z]+\d+(?:\.[A-Za-z0-9]+)*',
      ).firstMatch(raw.trim());
      return (match?.group(0) ?? raw.trim()).toUpperCase();
    }

    final original = {
      for (final raw in _initialLocationNames(widget.item)) codeOf(raw),
    }..remove('');
    final selected = {
      for (final picked
          in _selectedLocations ?? const <InventoryCheckSalePickedLocation>[])
        codeOf(picked.label.split('›').last),
    }..remove('');

    return selected.length != original.length ||
        !selected.every(original.contains);
  }

  /// Chênh lệch giữa số lượng thực tế đang nhập và số lượng kỳ vọng.
  ///
  /// `null` = chưa nhập số lượng → chưa hiển thị chênh lệch.
  double? get _difference {
    final quantity = _quantity;
    if (quantity == null) return null;
    return quantity - widget.item.expectedQuantity;
  }

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    // Số lượng thực tế khởi tạo lấy theo card đang hiển thị:
    // - đã có nháp trong phiếu → lấy số lượng đã nhập,
    // - đã kiểm kê rồi (server đã trả kết quả) → lấy số lượng thực tế đã lưu,
    // - chưa kiểm kê → để trống, hiển thị "-" (không mặc định là 0 để tránh
    //   lưu nhầm 0 khi người dùng chưa đếm).
    final staged = widget.stagedQuantity ?? item.quantityActual;
    _quantityController = TextEditingController(
      text: staged == null ? '-' : _formatQty(staged),
    );
    _noteController = TextEditingController(
      text: widget.stagedNote ?? item.note ?? '',
    );
    _quantity = staged;

    /// Vị trí khởi tạo: nếu đã xác nhận picker lần trước thì dùng đúng danh
    /// sách đó (kể cả rỗng); chưa từng xác nhận thì `null` để lấy vị trí hiện
    /// tại từ `AddressBox` / `LocationName` của sản phẩm.
    _selectedLocations = widget.stagedHasPickedLocations
        ? widget.stagedLocations
        : null;
    _hasPickedLocations = widget.stagedHasPickedLocations;
    _draftQuantities = {...widget.stagedLocationQuantities};
  }

  /// Tổng phân bổ phải khớp: lấy `TotalQuantityLastActual` của cả sản phẩm
  /// (số hiển thị ở ô "Tổng tồn"), không lấy `InventoryQuantity` — trường
  /// này bằng tồn của riêng dòng vị trí hiện tại khi đã có sổ vị trí (vd
  /// dòng E4.4 chỉ 20 trong khi tổng sản phẩm là 40).
  double get _allocationTotal =>
      widget.item.displayTotalStockQuantity ?? widget.item.totalStockQuantity;

  /// Sản phẩm còn tồn và đã chọn từ 2 vị trí: phải nhập phân bổ thủ công.
  bool get _requiresAllocation {
    final locations = _hasPickedLocations
        ? (_selectedLocations ?? const [])
        : const [];
    return _allocationTotal > 0 && locations.length >= 2;
  }

  /// Danh sách vị trí đã xác nhận để mở/hiển thị phân bổ.
  List<InventoryCheckSalePickedLocation> get _pickedForAllocation =>
      _hasPickedLocations ? (_selectedLocations ?? const []) : const [];

  /// Đã nhập đủ mọi vị trí và tổng khớp tồn hay chưa.
  bool get _allocationComplete {
    if (!_requiresAllocation) return true;
    final total = _allocationTotal;
    final pickedIds = {for (final p in _pickedForAllocation) p.id};
    if (!_draftQuantities.keys.every(pickedIds.contains) ||
        _draftQuantities.length != _pickedForAllocation.length) {
      return false;
    }
    final sum = _draftQuantities.values.fold<double>(0, (s, e) => s + e);
    return saleAssignAllocationMatches(sum, total);
  }

  /// Chỉ giữ phân bổ của các vị trí còn đang chọn.
  void _pruneDraftQuantities(List<InventoryCheckSalePickedLocation> picked) {
    final keepIds = {for (final p in picked) p.id};
    _draftQuantities.removeWhere((id, _) => !keepIds.contains(id));
  }

  /// Mở bottom sheet phân bổ riêng và nhận kết quả về nháp.
  Future<void> _openAllocationSheet() async {
    if (!_requiresAllocation) return;
    final result = await InventoryCheckSaleAllocationSheet.show(
      context,
      item: widget.item,
      pickedLocations: _pickedForAllocation,
      initialQuantities: _draftQuantities,
    );
    if (!mounted || result == null) return;
    setState(() => _draftQuantities = result);
  }

  /// Các ô vị trí hiện tại để chọn sẵn trong sơ đồ (tách từ `AddressBox`).
  static List<String> _initialLocationNames(InventoryCountSaleSheetItem item) =>
      InventoryCheckSaleState.locationBoxesOf(item);

  /// Các ô cần tick sẵn khi mở picker: ưu tiên lựa chọn đã xác nhận lần trước,
  /// lần đầu thì lấy vị trí cũ từ `AddressBox` / `LocationName`.
  List<String> _currentLocationNames() {
    if (_hasPickedLocations) {
      return [
        for (final picked
            in _selectedLocations ?? const <InventoryCheckSalePickedLocation>[])
          picked.label.split('›').last.trim(),
      ];
    }
    return _initialLocationNames(widget.item);
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(item),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow(item),
                    const SizedBox(height: 14),
                    _buildQuantityField(),
                    const SizedBox(height: 12),
                    _buildLocationField(),
                    if (_requiresAllocation) ...[
                      const SizedBox(height: 12),
                      _buildAllocationEntry(),
                    ],
                    const SizedBox(height: 12),
                    _buildNoteField(),
                  ],
                ),
              ),
            ),
            _buildActions(),
          ],
        ),
      ),
    );
  }

  /// Header: icon + tên sản phẩm + mã + chip chênh lệch + nút đóng.
  Widget _buildHeader(InventoryCountSaleSheetItem item) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 12, 14),
      decoration: const BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: AppColors.secondaryERP.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.edit_note_outlined,
              color: AppColors.secondaryERP,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Tên sản phẩm — hiển thị đầy đủ, tự giãn nhiều dòng.
                Text(
                  _orDash(item.productName),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.enableText,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 3),

                /// Mã sản phẩm gốc + mã nội bộ (mã mới).
                Text(
                  [
                    _orDash(item.productCode),
                    if ((item.productNewCode ?? '').trim().isNotEmpty)
                      item.productNewCode!.trim(),
                  ].join(' · '),
                  style: const TextStyle(fontSize: 12, color: AppColors.gray),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (_difference != null) ...[
                  const SizedBox(height: 6),
                  InventoryCheckSaleDifferenceChip(difference: _difference),
                ],
              ],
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

  /// Dải thông tin số lượng của sản phẩm.
  ///
  /// Gồm tổng tồn thực tế (số kỳ vọng), tồn tại vị trí của dòng và chênh
  /// lệch so với số lượng thực tế đang nhập.
  Widget _buildInfoRow(InventoryCountSaleSheetItem item) {
    final difference = _difference;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _InfoCell(
              label: 'Tổng tồn',
              value: _formatQty(item.displayTotalStockQuantity),
              highlighted: true,
            ),
          ),
          Expanded(
            child: _InfoCell(
              label: 'Tồn vị trí',
              value: _formatQty(item.locationStockQuantity),
            ),
          ),
          Expanded(
            child: _InfoCell(
              label: 'Chênh lệch',
              value: difference == null ? '--' : _formatQty(difference),
              valueColor: _differenceColor(difference),
            ),
          ),
        ],
      ),
    );
  }

  /// Ô nhập số lượng thực tế dạng: nút `-` | giá trị | nút `+`.
  ///
  /// Nút `+` / `-` hoạt động ở cả 2 chế độ (quét mã / nhập tay) — mỗi lần
  /// bấm tăng hoặc giảm số lượng thực tế đúng 1 đơn vị.
  Widget _buildQuantityField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Số lượng thực tế *',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: AppColors.gray,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            _StepButton(
              icon: Icons.remove,
              onPressed: () => _changeQuantity(-1),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _quantityError != null
                        ? Colors.redAccent
                        : AppColors.hintText,
                    width: 1.4,
                  ),
                ),
                child: TextField(
                  controller: _quantityController,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.enableText,
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],
                  onChanged: (value) {
                    final quantity = _parseQty(value);
                    if (_quantityError == null && quantity == _quantity) return;
                    setState(() {
                      _quantity = quantity;
                      _quantityError = null;
                    });
                  },
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 14,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorText: _quantityError,
                  ),
                ),
              ),
            ),
            _StepButton(icon: Icons.add, onPressed: () => _changeQuantity(1)),
          ],
        ),
      ],
    );
  }

  /// Ô chọn vị trí kho của dòng sản phẩm.
  ///
  /// Bấm vào mở [InventoryCheckSaleLocationPickerSheet] lấy sơ đồ vị trí từ
  /// module tra cứu sản phẩm (`product_lookup`) của kho đang kiểm kê.
  Widget _buildLocationField() {
    final location = _displayLocations();
    final hasLocation = location.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Vị trí',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: AppColors.gray,
          ),
        ),
        const SizedBox(height: 6),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _openLocationPicker,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 12, 10, 12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.hintText, width: 1.4),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.place_outlined,
                    size: 18,
                    color: hasLocation
                        ? AppColors.secondaryERP
                        : AppColors.gray,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      hasLocation ? location : 'Chọn vị trí',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: hasLocation
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: hasLocation
                            ? AppColors.enableText
                            : AppColors.gray,
                      ),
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
        ),
      ],
    );
  }

  /// Vị trí hiển thị trên field: đã xác nhận picker thì hiện đúng danh sách
  /// cuối cùng (bỏ tick là mất); chưa xác nhận thì hiện vị trí hiện tại của
  /// sản phẩm + các ô mới chọn.
  String _displayLocations() {
    final selected = _selectedLocations;
    if (_hasPickedLocations && selected != null) {
      return selected.map((e) => e.label.split('›').last.trim()).join(', ');
    }
    final labels = <String>[];
    for (final raw in _initialLocationNames(widget.item)) {
      final text = raw.trim();
      if (text.isNotEmpty && !labels.contains(text)) labels.add(text);
    }
    return labels.join(', ');
  }

  /// Mở sheet chọn vị trí và cập nhật danh sách vị trí mới chọn.
  Future<void> _openLocationPicker() async {
    final warehouseId = widget.warehouseId;
    if (warehouseId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Chưa xác định được kho của đợt kiểm kê')),
      );
      return;
    }

    final selected = await InventoryCheckSaleLocationPickerSheet.show(
      context,
      warehouseId: warehouseId,
      initialLocationNames: _currentLocationNames(),
      productGroups: widget.productGroups,
    );
    if (!mounted || selected == null) return;

    /// Lưu nguyên danh sách xác nhận: bỏ tick ô nào thì ô đó không còn được
    /// gửi lên API gán vị trí nữa.
    setState(() {
      _selectedLocations = selected;
      _hasPickedLocations = true;
      _pruneDraftQuantities(selected);
    });

    /// Chọn từ 2 vị trí trở lên mà sản phẩm còn tồn: tự mở ngay sheet
    /// phân bổ để nhập số lượng từng vị trí, không cần chạm thêm hàng
    /// phân bổ trong edit sheet.
    if (_requiresAllocation) {
      await _openAllocationSheet();
    }
  }

  /// Tăng / giảm số lượng thực tế theo [delta] đơn vị.
  ///
  /// Ô đang trống (hiển thị `-`) được coi là mốc `-1`: bấm `+` ra `0`, bấm `-`
  /// ra `-1`. Cho phép giá trị âm vì người dùng có thể cần ghi nhận chênh lệch
  /// âm khi kiểm kê.
  void _changeQuantity(int delta) {
    final current = _quantity ?? _parseQty(_quantityController.text) ?? -1;
    final next = current + delta;

    setState(() {
      _quantity = next;
      _quantityError = null;
      _quantityController.text = _formatQty(next);
    });
  }

  /// Màu chênh lệch: xanh khi khớp, đỏ khi lệch, xám khi chưa nhập.
  static Color? _differenceColor(double? difference) {
    if (difference == null) return null;
    if (difference == 0) return AppColors.stateSuccessColor;
    return AppColors.stateErrorColor;
  }

  /// Điểm mở bottom sheet phân bổ riêng (không nhập inline trong edit).
  ///
  /// Chỉ hiện khi [_requiresAllocation]. Đã phân bổ đủ thì hiện tổng đã nhập;
  /// chưa đủ thì nhắc chạm để nhập. Nút "Lưu vị trí" bị khóa đến khi đủ.
  Widget _buildAllocationEntry() {
    final total = _allocationTotal;
    final allocated = _draftQuantities.values.fold<double>(0, (s, e) => s + e);
    final complete = _allocationComplete;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _openAllocationSheet,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 12, 10, 12),
          decoration: BoxDecoration(
            color: AppColors.backgroundLight,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: complete
                  ? AppColors.stateSuccessColor
                  : AppColors.hintText,
              width: 1.4,
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.pie_chart_outline,
                size: 18,
                color: complete
                    ? AppColors.stateSuccessColor
                    : AppColors.primaryERP,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Phân bổ số lượng theo vị trí *',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.enableText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      complete
                          ? 'Đã phân bổ đủ ${_formatQty(allocated)}/${_formatQty(total)}'
                          : 'Chưa phân bổ đủ — chạm để nhập (tồn: ${_formatQty(total)})',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: complete
                            ? AppColors.stateSuccessColor
                            : AppColors.gray,
                        fontWeight: complete
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                complete ? Icons.check_circle_outline : Icons.chevron_right,
                size: 18,
                color: complete ? AppColors.stateSuccessColor : AppColors.gray,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Ô nhập ghi chú — tự giãn theo nội dung khi nhập.
  Widget _buildNoteField() {
    return TextField(
      controller: _noteController,
      minLines: 1,
      keyboardType: TextInputType.multiline,
      textInputAction: TextInputAction.newline,
      decoration: formInputDecoration(
        context,
        label: 'Ghi chú',
        icon: Icons.notes_outlined,
      ),
    );
  }

  /// Hành động: huỷ / lưu vị trí (chỉ hiện khi vị trí thật sự thay đổi) /
  /// lưu số lượng.
  ///
  /// "Lưu vị trí" không validate số lượng nên người dùng có thể đổi vị trí mà
  /// chưa nhập số lượng kiểm kê; chỉ hiện khi [_locationChanged] (bỏ tick ô cũ
  /// hoặc chọn ô mới) để tránh bấm nhầm lúc chỉ mở sheet để nhập số lượng hay
  /// xác nhận picker mà không đổi gì.
  Widget _buildActions() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.borderColor)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.gray,
                  side: const BorderSide(color: AppColors.borderColor),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('Huỷ'),
              ),
            ),
            // MD mục 2.1: thiếu N1/N144 thì không hiện nút ghi vị trí.
            if (_locationChanged &&
                PermissionService.canAssignSaleLocation) ...[
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  // Chưa phân bổ đủ (hoặc tổng chưa khớp tồn) thì nút mờ,
                  // không bấm được — người dùng phải mở sheet phân bổ nhập đủ.
                  onPressed: _allocationComplete ? _handleSaveLocation : null,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primaryERP,
                    disabledForegroundColor: AppColors.gray,
                    side: BorderSide(
                      color: _allocationComplete
                          ? AppColors.primaryERP
                          : AppColors.borderColor,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    minimumSize: const Size.fromHeight(48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Lưu vị trí',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton(
                onPressed: _handleSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryERP,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Lưu số lượng',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Lưu riêng vị trí: chỉ trả về danh sách ô đã xác nhận trong picker.
  ///
  /// Nếu chưa từng mở picker thì không có gì để lưu, đóng sheet như huỷ.
  void _handleSaveLocation() {
    if (!_hasPickedLocations) {
      Navigator.pop(context);
      return;
    }
    if (_requiresAllocation && !_allocationComplete) {
      _openAllocationSheet();
      return;
    }
    Navigator.pop(
      context,
      InventoryCountSaleLocationSaveResult(
        pickedLocations: _selectedLocations ?? const [],
        locationQuantities: _requiresAllocation
            ? {..._draftQuantities}
            : const {},
      ),
    );
  }

  /// Validate số lượng thực tế rồi trả kết quả về màn (chỉ lưu giá trị, chưa
  /// gửi lên server).
  ///
  /// Dùng [_quantity] (null khi người dùng chưa nhập/quét gì) để bắt buộc
  /// nhập liệu trước khi lưu — tránh lưu nhầm 0 cho dòng chưa kiểm. Muốn lưu
  /// kết quả 0 thì gõ "0" vào ô nhập.
  void _handleSave() {
    final quantity = _quantity;

    if (quantity == null || quantity < 0) {
      setState(() => _quantityError = 'Vui lòng nhập số lượng thực tế hợp lệ');
      return;
    }

    Navigator.pop(
      context,
      InventoryCountSaleItemEditResult(
        quantityActual: quantity,
        note: _noteController.text.trim(),
        // Mang theo lựa chọn vị trí trong picker: thiếu nó thì màn ngoài
        // stage nháp với `LocationID = 0` và số lượng bị lưu vào dòng
        // chưa có vị trí dù người dùng đã chọn ô mới.
        pickedLocations: _hasPickedLocations
            ? (_selectedLocations ?? const <InventoryCheckSalePickedLocation>[])
            : const <InventoryCheckSalePickedLocation>[],
        locationQuantities: _requiresAllocation
            ? {..._draftQuantities}
            : const <int, double>{},
        hasPickedLocations: _hasPickedLocations,
      ),
    );
  }

  /// Parse số lượng từ chuỗi nhập (chấp nhận cả dấu phẩy thập phân).
  static double? _parseQty(String raw) {
    return double.tryParse(raw.trim().replaceAll(',', '.'));
  }

  /// Text hiển thị, `--` nếu rỗng.
  static String _orDash(String? value) {
    final trimmed = (value ?? '').trim();
    return trimmed.isEmpty ? '--' : trimmed;
  }

  /// Format số lượng — bỏ phần thập phân `,00` nếu là số nguyên.
  static String _formatQty(num? value) {
    if (value == null) return '--';
    if (value == value.roundToDouble()) return value.toStringAsFixed(0);
    return value.toStringAsFixed(2);
  }
}

/// Bottom sheet nhập số lượng phân bổ theo từng vị trí cho 1 sản phẩm kiểm kê.
///
/// Tách riêng khỏi sheet sửa dòng (giống màn chuyển đổi vị trí): chỉ dùng
/// khi chọn từ 2 vị trí trở lên và sản phẩm còn tồn. Phải nhập đủ số lượng
/// cho mọi vị trí và tổng đúng bằng tồn thực tế
/// (`InventoryQuantity`) thì nút
/// "Xác nhận" mới sáng; chưa đủ thì nút mờ, không bấm được.
/// Trả về map phân bổ (`locationId` → số lượng), null khi huỷ.
class InventoryCheckSaleAllocationSheet extends StatefulWidget {
  const InventoryCheckSaleAllocationSheet({
    super.key,
    required this.item,
    required this.pickedLocations,
    this.initialQuantities = const {},
  });

  /// Dòng sản phẩm cần phân bổ (lấy tên + tồn để đối chiếu tổng).
  final InventoryCountSaleSheetItem item;

  /// Các vị trí đã chọn ở picker, theo thứ tự hiển thị.
  final List<InventoryCheckSalePickedLocation> pickedLocations;

  /// Số lượng đã nhập trước đó để prefill (0/trống hiện hint `0`).
  final Map<int, double> initialQuantities;

  /// Mở sheet và chờ kết quả phân bổ.
  static Future<Map<int, double>?> show(
    BuildContext context, {
    required InventoryCountSaleSheetItem item,
    required List<InventoryCheckSalePickedLocation> pickedLocations,
    Map<int, double> initialQuantities = const {},
  }) {
    return showModalBottomSheet<Map<int, double>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      builder: (_) => InventoryCheckSaleAllocationSheet(
        item: item,
        pickedLocations: pickedLocations,
        initialQuantities: initialQuantities,
      ),
    );
  }

  @override
  State<InventoryCheckSaleAllocationSheet> createState() =>
      _InventoryCheckSaleAllocationSheetState();
}

class _InventoryCheckSaleAllocationSheetState
    extends State<InventoryCheckSaleAllocationSheet> {
  /// Controller ô số lượng theo id vị trí.
  final Map<int, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    for (final picked in widget.pickedLocations) {
      final qty = widget.initialQuantities[picked.id];
      _controllers[picked.id] = TextEditingController(
        text: qty == null || qty == 0 ? '' : _formatQty(qty),
      );
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  /// Số lượng dạng text gọn (`1` thay vì `1.0`).
  static String _formatQty(num value) => value == value.roundToDouble()
      ? value.toStringAsFixed(0)
      : value.toString();

  /// Đọc số đã nhập (chấp nhận dấu phẩy thập phân), null khi trống/sai/âm.
  double? _parse(int locationId) {
    final text = (_controllers[locationId]?.text ?? '').trim().replaceAll(
      ',',
      '.',
    );
    if (text.isEmpty) return null;
    final value = double.tryParse(text);
    if (value == null || value < 0) return null;
    return value;
  }

  /// Map phân bổ hiện tại (chỉ gồm ô đã nhập hợp lệ).
  Map<int, double> get _result {
    final result = <int, double>{};
    for (final picked in widget.pickedLocations) {
      final qty = _parse(picked.id);
      if (qty != null) result[picked.id] = qty;
    }
    return result;
  }

  /// Đã nhập đủ mọi vị trí và tổng đúng bằng tồn hay chưa.
  bool get _allComplete {
    final total =
        widget.item.displayTotalStockQuantity ?? widget.item.totalStockQuantity;
    final result = _result;
    if (result.length != widget.pickedLocations.length) return false;
    final sum = result.values.fold<double>(0, (s, e) => s + e);
    return saleAssignAllocationMatches(sum, total);
  }

  @override
  Widget build(BuildContext context) {
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final total =
        widget.item.displayTotalStockQuantity ?? widget.item.totalStockQuantity;
    final result = _result;
    final allocated = result.values.fold<double>(0, (s, e) => s + e);
    final remaining = total - allocated;
    final complete = _allComplete;
    final productName = (widget.item.productName ?? '').trim();
    final productCode = (widget.item.productCode ?? '').trim();
    final name = productName.isNotEmpty
        ? productName
        : (productCode.isNotEmpty ? productCode : 'Sản phẩm');

    return AnimatedPadding(
      duration: const Duration(milliseconds: 150),
      padding: EdgeInsets.only(bottom: keyboardInset),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.88,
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
                'Phân bổ số lượng theo vị trí',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.heading,
                ),
              ),
              const SizedBox(height: 4),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Nhập số lượng cho từng vị trí. Tổng các vị trí phải '
                  'bằng số tồn.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: AppColors.gray),
                ),
              ),
              const SizedBox(height: 8),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.borderColor),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.heading,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Tồn: ${_formatQty(total)}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryERP,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        for (final picked in widget.pickedLocations) ...[
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  picked.label,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.heading,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              SizedBox(
                                width: 110,
                                child: TextField(
                                  key: ValueKey('ic_alloc_${picked.id}'),
                                  controller: _controllers[picked.id],
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                  textInputAction: TextInputAction.next,
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(fontSize: 13),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                      RegExp(r'[0-9.,]'),
                                    ),
                                  ],
                                  decoration: const InputDecoration(
                                    isDense: true,
                                    filled: true,
                                    fillColor: AppColors.backgroundLight,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 10,
                                    ),
                                    hintText: '0',
                                    hintStyle: TextStyle(
                                      color: AppColors.hintText,
                                      fontSize: 13,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                      borderSide: BorderSide.none,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                      borderSide: BorderSide.none,
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                      borderSide: BorderSide(
                                        color: AppColors.primaryERP,
                                        width: 1.2,
                                      ),
                                    ),
                                  ),
                                  onChanged: (_) => setState(() {}),
                                  onTap: () {
                                    final controller = _controllers[picked.id];
                                    if (controller == null ||
                                        controller.text.isEmpty) {
                                      return;
                                    }
                                    controller.selection = TextSelection(
                                      baseOffset: 0,
                                      extentOffset: controller.text.length,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                        ],
                        Text(
                          complete
                              ? 'Đã phân bổ đủ ${_formatQty(allocated)}/${_formatQty(total)}'
                              : 'Đã nhập ${_formatQty(allocated)}/${_formatQty(total)}'
                                    '${remaining > 0.000001 ? ' • còn thiếu ${_formatQty(remaining)}' : ''}'
                                    '${remaining < -0.000001 ? ' • thừa ${_formatQty(-remaining)}' : ''}'
                                    '${result.length != widget.pickedLocations.length ? ' • chưa nhập đủ vị trí' : ''}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: complete
                                ? Colors.green[700]
                                : Colors.red[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: AppColors.borderColor)),
                ),
                child: FormActions(
                  mode: FormActionMode.edit,
                  cancelText: 'Huỷ',
                  saveText: 'Xác nhận',
                  saveEnabled: complete,
                  onCancel: () => Navigator.of(context).pop(),
                  onSave: () => Navigator.of(context).pop(_result),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Nút tăng / giảm số lượng thực tế.
class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onPressed});

  /// Icon hiển thị trên nút.
  final IconData icon;

  /// Callback khi bấm nút.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primaryERP.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 46,
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primaryERP.withValues(alpha: 0.4),
            ),
          ),
          child: Icon(icon, size: 22, color: AppColors.primaryERP),
        ),
      ),
    );
  }
}

/// Một ô thông tin nhỏ trong dải tồn kho.
///
/// [highlighted] (Tổng tồn): chỉ đổi màu giá trị, nhãn giữ nguyên.
class _InfoCell extends StatelessWidget {
  const _InfoCell({
    required this.label,
    required this.value,
    this.valueColor,
    this.highlighted = false,
  });

  final String label;
  final String value;

  /// Màu hiển thị giá trị (dùng cho ô chênh lệch).
  final Color? valueColor;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 10.5, color: AppColors.gray),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w800,
            color: highlighted
                ? AppColors.secondaryERP
                : (valueColor ?? AppColors.enableText),
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
