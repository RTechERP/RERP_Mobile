import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/utils/dialog/dialog_service.dart';
import 'package:rtc_erp/common/services/permissions/permission_service.dart';
import 'package:rtc_erp/common/enums/index.dart';
import 'package:rtc_erp/common/widgets/form/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_difference_chip.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_project_chips.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_location_picker_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/di/injection.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/repository/product_lookup_repo.dart';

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
    this.productLocations = const {},
    this.warehouseLocations = const [],
    this.productGroups = const [],
    this.sheetItems = const [],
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

  /// Sổ vị trí của các sản phẩm trong phiếu (khoá theo `ProductSaleID`).
  final Map<int, List<SaleProductLocation>> productLocations;

  /// Sơ đồ vị trí kho — dùng để lấy đường dẫn đầy đủ theo id vị trí.
  final List<SaleLocationNode> warehouseLocations;

  /// Danh mục nhóm sản phẩm để giải mã mã tem vị trí khi chọn trong sơ đồ.
  final List<InventoryCheckSaleProductGroup> productGroups;

  /// Toàn bộ dòng phiếu — để biết vị trí nào của sản phẩm đã xác nhận kiểm kê.
  final List<InventoryCountSaleSheetItem> sheetItems;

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
    Map<int, List<SaleProductLocation>> productLocations = const {},
    List<SaleLocationNode> warehouseLocations = const [],
    List<InventoryCheckSaleProductGroup> productGroups = const [],
    List<InventoryCountSaleSheetItem> sheetItems = const [],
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
        productLocations: productLocations,
        warehouseLocations: warehouseLocations,
        productGroups: productGroups,
        sheetItems: sheetItems,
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

  /// Đã xác nhận picker / phân bổ vị trí hay chưa.
  ///
  /// Khác với danh sách tick sẵn ban đầu: sản phẩm có 2+ vị trí được tick sẵn
  /// trên giao diện nhưng chưa từng xác nhận thì vẫn là `false`, nên bấm
  /// "Lưu số lượng" sẽ không gọi `assign-product-locations` nếu người dùng
  /// bỏ hết tick hoặc không đổi gì.
  bool _hasPickedLocations = false;

  /// Trạng thái lựa chọn trước khi mở picker/phân bổ, để khôi phục khi huỷ.
  ({List<InventoryCheckSalePickedLocation>? locations, bool confirmed})
      _selectionBeforeEdit = (locations: null, confirmed: false);

  /// Phân bổ trước khi mở picker/phân bổ, để khôi phục khi huỷ.
  Map<int, double> _draftQuantitiesBeforeEdit = {};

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
    final selected = {
      for (final picked
          in _selectedLocations ?? const <InventoryCheckSalePickedLocation>[])
        InventoryCheckSaleState.normalizeLocationCellCode(
          picked.label.split('›').last,
        ),
    }..remove('');
    final original = {
      for (final raw in _originalLocationNames())
        InventoryCheckSaleState.normalizeLocationCellCode(raw),
    }..remove('');
    return selected.length != original.length ||
        !selected.every(original.contains);
  }

  /// Phân bổ số lượng theo vị trí có khác số tồn vị trí hiện tại hay không.
  ///
  /// Dùng để tránh coi việc tick sẵn + prefill ban đầu là thay đổi, khi đó
  /// không hiện nút "Lưu vị trí" và không gọi lại `assign-product-locations`.
  bool get _quantitiesChanged {
    if (!_requiresAllocation) return false;
    final existing = <int, double>{};
    for (final link
        in widget.productLocations[widget.item.productSaleId] ??
            const <SaleProductLocation>[]) {
      final id = link.locationId;
      final qty = link.locationQty;
      if (id != null && id > 0 && qty != null) existing[id] = qty;
    }
    final picked = _pickedForAllocation;
    if (picked.isEmpty) return false;
    for (final location in picked) {
      final draft = _draftQuantities[location.id] ?? 0;
      final current = existing[location.id] ?? 0;
      if ((draft - current).abs() > 0.000001) return true;
    }
    return false;
  }

  /// Sản phẩm đã có vị trí lưu trữ hay chưa.
  ///
  /// Có vị trí khi phiếu trả ô lưu trữ (`AddressBox` / `LocationName`), dòng
  /// thuộc một ô cụ thể (`LocationID > 0`), hoặc sổ vị trí của sản phẩm có
  /// ít nhất một ô. Sản phẩm chưa có vị trí chỉ kiểm theo tổng tồn nên
  /// bottom sheet ẩn ô "Tồn vị trí" (tránh hiện `0` gây hiểu nhầm).
  bool get _hasLocation {
    if (InventoryCheckSaleState.locationBoxesOf(widget.item).isNotEmpty) {
      return true;
    }
    if ((widget.item.locationId ?? 0) > 0) return true;
    final links =
        widget.productLocations[widget.item.productSaleId] ??
        const <SaleProductLocation>[];
    return links.any((link) => (link.locationId ?? 0) > 0);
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
    /// sách đó (kể cả rỗng); nếu sản phẩm đang nằm ở 2+ vị trí thì tick sẵn
    /// toàn bộ vị trí của sản phẩm và đánh dấu đã xác nhận để mở thẳng sheet
    /// phân bổ (xem [initState] → [_maybeOpenInitialAllocationSheet]);
    /// ngược lại để `null` để lấy vị trí hiện tại từ `AddressBox` / `LocationName`.
    final initialIds = _initialLocationIds();
    final labelsById = _locationLabelsById();
    final initialLocations = [
      for (final id in initialIds)
        InventoryCheckSalePickedLocation(
          id: id,
          label: labelsById[id] ?? '',
        ),
    ];
    _selectedLocations = widget.stagedHasPickedLocations
        ? widget.stagedLocations
        : initialLocations.length >= 2
            ? initialLocations
            : null;
    _hasPickedLocations = widget.stagedHasPickedLocations;
    _selectionBeforeEdit = (
      locations: _selectedLocations,
      confirmed: _hasPickedLocations,
    );
    _draftQuantities = {
      ..._prefillQuantitiesFromSheet(initialLocations),
      ...widget.stagedLocationQuantities,
    };
  }

  /// Nạp sẵn phân bổ từ `LocationQty` của các dòng cùng sản phẩm trong phiếu
  /// (không gọi API) để mở bottomSheet là đã đúng tồn vị trí hiện tại.
  Map<int, double> _prefillQuantitiesFromSheet(
    List<InventoryCheckSalePickedLocation> picked,
  ) {
    final result = <int, double>{};
    final pickedIds = {for (final location in picked) location.id};
    for (final link
        in widget.productLocations[widget.item.productSaleId] ??
            const <SaleProductLocation>[]) {
      final id = link.locationId;
      final qty = link.locationQty;
      if (id != null && pickedIds.contains(id) && qty != null && qty > 0) {
        result.putIfAbsent(id, () => qty);
      }
    }
    return result;
  }

  /// Tổng phân bổ phải khớp: lấy `TotalQuantityLastActual` của cả sản phẩm
  /// (số hiển thị ở ô "Tổng tồn"), không lấy `InventoryQuantity` — trường
  /// này bằng tồn của riêng dòng vị trí hiện tại khi đã có sổ vị trí (vd
  /// dòng F4.1 chỉ 25 trong khi tổng sản phẩm là 53). Vì picker tick sẵn mọi
  /// vị trí của sản phẩm, phân bổ luôn tính trên tổng cả sản phẩm.
  double get _allocationTotal =>
      widget.item.displayTotalStockQuantity ?? widget.item.totalStockQuantity;

  /// Sản phẩm còn tồn và đã chọn từ 2 vị trí: phải nhập phân bổ thủ công.
  ///
  /// Chỉ áp dụng khi người dùng đã xác nhận picker/phân bổ, hoặc đã có nháp
  /// phân bổ từ trước — tick sẵn ban đầu không bắt buộc phải mở sheet phân bổ.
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
  ///
  /// Khi chưa có nháp phân bổ thủ công, chấp nhận trạng thái tồn vị trí hiện
  /// tại trong phiếu (`LocationQty`) là đã phân bổ đủ (vd `1-66101-9`:
  /// E4.1=20, E4.2=20, tổng=40) thay vì báo "Chưa phân bổ đủ".
  bool get _allocationComplete {
    if (!_requiresAllocation) return true;
    if (_draftQuantities.isEmpty) {
      final sheetQuantities = _prefillQuantitiesFromSheet(_pickedForAllocation);
      final sum = sheetQuantities.values.fold<double>(0, (s, e) => s + e);
      return sheetQuantities.length == _pickedForAllocation.length &&
          saleAssignAllocationMatches(sum, _allocationTotal);
    }
    final total = _allocationTotal;
    final pickedIds = {for (final p in _pickedForAllocation) p.id};
    if (!_draftQuantities.keys.every(pickedIds.contains) ||
        _draftQuantities.length != _pickedForAllocation.length) {
      return false;
    }
    final sum = _draftQuantities.values.fold<double>(0, (s, e) => s + e);
    return saleAssignAllocationMatches(sum, total);
  }

  /// Chỉ giữ phân bổ của các vị trí còn đang chọn và nạp lại `LocationQty`
  /// từ phiếu cho ô mới tick (tránh mất tồn vị trí cũ khi bỏ rồi tick lại).
  void _pruneDraftQuantities(List<InventoryCheckSalePickedLocation> picked) {
    final keepIds = {for (final p in picked) p.id};
    _draftQuantities.removeWhere((id, _) => !keepIds.contains(id));
    _draftQuantities.addAll(_prefillQuantitiesFromSheet(picked));
  }

  /// Mở bottom sheet phân bổ riêng và nhận kết quả về nháp.
  ///
  /// Trước khi mở, điền sẵn `LocationQty` của từng vị trí đang chọn từ bản đồ
  /// vị trí của phiếu (và sổ vị trí nếu gọi được) để thủ kho không quên tồn
  /// thực tế tại ô cũ.
  Future<void> _openAllocationSheet() async {
    if (!_requiresAllocation) return;
    final picked = _pickedLocationsWithLabels();
    final prefill = await _prefillLocationQuantities(picked);
    if (!mounted) return;
    final result = await InventoryCheckSaleAllocationSheet.show(
      context,
      item: widget.item,
      warehouseId: widget.warehouseId,
      productGroups: widget.productGroups,
      pickedLocations: picked,
      initialQuantities: prefill,
      sheetItems: widget.sheetItems,
    );
    if (!mounted || result == null) {
      // Huỷ sheet phân bổ → khôi phục lựa chọn trước khi mở picker/phân bổ.
      setState(() {
        _selectedLocations = _selectionBeforeEdit.locations;
        _hasPickedLocations = _selectionBeforeEdit.confirmed;
        _draftQuantities = {..._draftQuantitiesBeforeEdit};
      });
      return;
    }
    setState(() {
      _hasPickedLocations = true;
      _selectedLocations = result.pickedLocations.isNotEmpty
          ? result.pickedLocations
          : _selectedLocations;
      _draftQuantities = result.quantities;
    });
  }

  /// Nạp sẵn số lượng phân bổ từ tồn vị trí thực (`LocationQty`).
  ///
  /// Ưu tiên số đã nhập trong nháp; các vị trí chưa có số thì lấy `LocationQty`
  /// từ phiếu / sổ vị trí nếu > 0. Lỗi tải không chặn mở sheet phân bổ.
  Future<Map<int, double>> _prefillLocationQuantities(
    List<InventoryCheckSalePickedLocation> picked,
  ) async {
    final result = Map<int, double>.from(_draftQuantities);
    final links = widget.productLocations[widget.item.productSaleId] ??
        const <SaleProductLocation>[];
    for (final link in links) {
      final id = link.locationId;
      final qty = link.locationQty;
      if (id != null && id > 0 && qty != null && qty > 0) {
        result.putIfAbsent(id, () => qty);
      }
    }
    final warehouseId = widget.warehouseId;
    final productSaleId = widget.item.productSaleId;
    if (warehouseId == null || productSaleId == null || productSaleId <= 0) {
      return result;
    }
    try {
      final repo = getIt<ProductLookupSaleRepo>();
      final linksRes = await repo.getProductLocations(
        warehouseId: warehouseId,
        productSaleId: productSaleId,
      );
      linksRes.fold((_) {}, (links) {
        for (final link in links) {
          final id = link.locationId;
          final qty = link.locationQty;
          if (id != null && id > 0 && qty != null && qty > 0) {
            result.putIfAbsent(id, () => qty);
          }
        }
      });
    } catch (_) {
      // Không lấy được sổ vị trí thì vẫn dùng LocationQty từ phiếu.
    }
    return result;
  }

  /// Tập vị trí gốc của sản phẩm (mọi ô đang có của cùng `ProductSaleID`) để
  /// so sánh với lựa chọn hiện tại — tick sẵn ban đầu không tính là thay đổi.
  List<String> _originalLocationNames() {
    final labelsById = _locationLabelsById();
    final names = <String>[];
    for (final id in _initialLocationIds()) {
      final label = labelsById[id];
      if (label != null && label.isNotEmpty) {
        names.add(label.split('›').last.trim());
      }
    }
    return names.isEmpty ? _initialLocationNames(widget.item) : names;
  }

  /// Các ô vị trí hiện tại để chọn sẵn trong sơ đồ (tách từ `AddressBox`).
  static List<String> _initialLocationNames(InventoryCountSaleSheetItem item) =>
      InventoryCheckSaleState.locationBoxesOf(item);

  /// Toàn bộ id vị trí của sản phẩm trên sơ đồ (mọi dòng cùng `ProductSaleID`)
  /// để tick sẵn trong picker; khi chưa có sổ thì dùng id của riêng dòng hiện tại.
  List<int> _initialLocationIds() {
    final ids = <int>{};
    for (final link
        in widget.productLocations[widget.item.productSaleId] ?? const <SaleProductLocation>[]) {
      if (link.locationId != null && link.locationId! > 0) {
        ids.add(link.locationId!);
      }
    }
    if (ids.isEmpty &&
        widget.item.locationId != null &&
        widget.item.locationId! > 0) {
      ids.add(widget.item.locationId!);
    }
    return ids.toList();
  }

  /// Đường dẫn đầy đủ (`... › E4.1`) theo id vị trí từ sơ đồ kho, để tick
  /// sẵn đúng cả 2+ ô của cùng sản phẩm khi mở picker / phân bổ.
  Map<int, String> _locationLabelsById() => {
        for (final node in widget.warehouseLocations)
          if (!node.deleted && node.id != null && node.id! > 0)
            node.id!: node.pathLabel,
      };

  /// Các ô cần tick sẵn khi mở picker: ưu tiên lựa chọn đã xác nhận lần trước,
  /// lần đầu thì lấy toàn bộ vị trí của sản phẩm từ sơ đồ (theo id), dự phòng
  /// bằng `AddressBox` / `LocationName`.
  List<String> _currentLocationNames() {
    if (_hasPickedLocations) {
      return [
        for (final picked
            in _selectedLocations ?? const <InventoryCheckSalePickedLocation>[])
          picked.label.split('›').last.trim(),
      ];
    }
    final labelsById = _locationLabelsById();
    final names = <String>[];
    for (final id in _initialLocationIds()) {
      final label = labelsById[id];
      if (label != null && label.isNotEmpty) names.add(label.split('›').last.trim());
    }
    return names.isEmpty ? _initialLocationNames(widget.item) : names;
  }

  /// Các vị trí đã xác nhận để mở/hiển thị phân bổ, kèm đường dẫn đầy đủ.
  List<InventoryCheckSalePickedLocation> _pickedLocationsWithLabels() {
    final locations = _pickedForAllocation;
    final labelsById = _locationLabelsById();
    return [
      for (final picked in locations)
        InventoryCheckSalePickedLocation(
          id: picked.id,
          label: labelsById[picked.id] ?? picked.label,
        ),
    ];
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
                    if (item.projectCodesUnexported.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      _buildProjectRow(item),
                    ],
                    const SizedBox(height: 14),
                    _buildQuantityField(),
                    const SizedBox(height: 12),
                    _buildLocationField(),
                    if (_hasPickedLocations && (_selectedLocations?.length ?? 0) >= 2) ...[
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
  /// Gồm tổng tồn thực tế (số kỳ vọng), tồn tại vị trí của dòng (chỉ hiển
  /// thị khi sản phẩm đã có vị trí — sản phẩm chưa có vị trí kiểm theo tổng
  /// tồn nên ẩn ô này) và chênh lệch so với số lượng thực tế đang nhập.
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
          if (_hasLocation)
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

  /// Dòng mã dự án còn nhập chưa xuất của sản phẩm (MD mục 3.1.1).
  ///
  /// Một sản phẩm có thể có nhiều mã dự án nên hiển thị dạng chip, tự xuống
  /// dòng theo bề rộng sheet, kèm nhãn “Dự án chưa xuất” ở trên (khác card
  /// chỉ hiện chip). Chỉ để hiển thị khi đang đếm, không gửi lại trong
  /// `save-count-details`.
  Widget _buildProjectRow(InventoryCountSaleSheetItem item) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.folder_open_outlined,
            size: 15,
            color: AppColors.gray,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Dự án chưa xuất',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gray,
                  ),
                ),
                const SizedBox(height: 6),
                InventoryCheckSaleProjectChips(
                  codes: item.projectCodesUnexported,
                ),
              ],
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
    for (final raw in _currentLocationNames()) {
      final text = raw.split('›').last.trim();
      if (text.isNotEmpty && !labels.contains(text)) labels.add(text);
    }
    return labels.join(', ');
  }

  /// Vị trí đã xác nhận kiểm kê (`HasCounted` / `IsComplete`) của sản phẩm,
  /// ưu tiên dòng khớp với lựa chọn hiện tại (vd đang kiểm ở E4.2 thì lấy
  /// E4.2 thay vì dòng E4.1 đầu tiên trong phiếu).
  String? _countedLocationOfProduct(Iterable<String> keepCodes) {
    final labelsById = _locationLabelsById();
    final preferred = <String>[];
    final fallback = <String>[];
    for (final sheetItem in widget.sheetItems) {
      if (sheetItem.productSaleId != widget.item.productSaleId) continue;
      if (!sheetItem.hasCounted && !sheetItem.isComplete) continue;
      final id = sheetItem.locationId;
      final code = InventoryCheckSaleState.normalizeLocationCellCode(
        (id != null && id > 0 ? labelsById[id] : null) ??
            sheetItem.addressBox ??
            sheetItem.locationName ??
            '',
      );
      if (code.isEmpty) continue;
      if (keepCodes.contains(code)) {
        preferred.add(code);
      } else {
        fallback.add(code);
      }
    }
    return preferred.firstWhere(
      (code) => keepCodes.contains(code),
      orElse: () => fallback.isNotEmpty ? fallback.first : '',
    );
  }

  /// Cảnh báo vị trí đã kiểm kê sắp bị bỏ tick qua [DialogService].
  Future<void> _showCountedLocationRemovedWarning(
    String countedLocation,
    String removedLocation,
  ) async {
    await DialogService.showCountedLocationRemovedWarning(
      context: context,
      countedLocation: countedLocation,
      removedLocation: removedLocation,
    );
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

    /// Lưu lại trạng thái trước khi mở picker để huỷ sheet phân bổ có thể
    /// khôi phục nguyên lựa chọn.
    _selectionBeforeEdit = (
      locations: _selectedLocations,
      confirmed: _hasPickedLocations,
    );
    _draftQuantitiesBeforeEdit = {..._draftQuantities};

    final selected = await InventoryCheckSaleLocationPickerSheet.show(
      context,
      warehouseId: warehouseId,
      initialLocationNames: _currentLocationNames(),
      initialLocationIds: _initialLocationIds(),
      productGroups: widget.productGroups,
    );
    if (!mounted || selected == null) return;

    final keepCodes = {
      for (final p in selected)
        InventoryCheckSaleState.normalizeLocationCellCode(
          p.label.split('›').last,
        ),
    }..remove('');

    /// Bỏ tick vị trí của sản phẩm đã kiểm kê → cảnh báo và hoàn tác nguyên
    /// lựa chọn trước đó (không áp dụng lựa chọn mới, không gọi API).
    final countedLocation = _countedLocationOfProduct(keepCodes);
    if (countedLocation != null && countedLocation.isNotEmpty) {
      final removedCode = (() {
        for (final link
            in widget.productLocations[widget.item.productSaleId] ??
                const <SaleProductLocation>[]) {
          final label = _locationLabelsById()[link.locationId];
          final code = InventoryCheckSaleState.normalizeLocationCellCode(
            label ?? link.locationName ?? '',
          );
          if (code.isNotEmpty && !keepCodes.contains(code)) return code;
        }
        for (final sheetItem in widget.sheetItems) {
          if (sheetItem.productSaleId != widget.item.productSaleId) continue;
          final code = InventoryCheckSaleState.normalizeLocationCellCode(
            sheetItem.addressBox ?? sheetItem.locationName ?? '',
          );
          if (code.isNotEmpty && !keepCodes.contains(code)) return code;
        }
        return '';
      })();
      if (removedCode.isNotEmpty && removedCode != countedLocation) {
        await _showCountedLocationRemovedWarning(countedLocation, removedCode);
        if (!mounted) return;
        setState(() {
          _selectedLocations = _selectionBeforeEdit.locations;
          _hasPickedLocations = _selectionBeforeEdit.confirmed;
          _draftQuantities = {..._draftQuantitiesBeforeEdit};
        });
        return;
      }
    }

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
            if ((_locationChanged || _quantitiesChanged) &&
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

/// Kết quả xác nhận phân bổ: danh sách vị trí cuối cùng (đã thêm / xoá trong
/// sheet) cùng số lượng tương ứng.
class InventoryCheckSaleAllocationResult {
  const InventoryCheckSaleAllocationResult({
    required this.pickedLocations,
    required this.quantities,
  });

  /// Toàn bộ vị trí giữ lại + vừa thêm.
  final List<InventoryCheckSalePickedLocation> pickedLocations;

  /// Số lượng phân bổ theo id vị trí.
  final Map<int, double> quantities;
}

/// Bottom sheet nhập số lượng phân bổ theo từng vị trí cho 1 sản phẩm kiểm kê.
///
/// Tách riêng khỏi sheet sửa dòng (giống màn chuyển đổi vị trí): chỉ dùng
/// khi chọn từ 2 vị trí trở lên và sản phẩm còn tồn. Phải nhập đủ số lượng
/// cho mọi vị trí và tổng đúng bằng tồn thực tế
/// (`InventoryQuantity`) thì nút
/// "Xác nhận" mới sáng; chưa đủ thì nút mờ, không bấm được.
/// Cho phép thêm vị trí mới / xoá vị trí cũ ngay trong sheet: phân bổ của ô
/// bị xoá bỏ đi (về 0), các ô còn lại giữ nguyên số đã nhập.
/// Trả về [InventoryCheckSaleAllocationResult], null khi huỷ.
class InventoryCheckSaleAllocationSheet extends StatefulWidget {
  const InventoryCheckSaleAllocationSheet({
    super.key,
    required this.item,
    required this.pickedLocations,
    this.warehouseId,
    this.productGroups = const [],
    this.initialQuantities = const {},
    this.sheetItems = const [],
  });

  /// Dòng sản phẩm cần phân bổ (lấy tên + tồn để đối chiếu tổng).
  final InventoryCountSaleSheetItem item;

  /// Các vị trí đã chọn ở picker, theo thứ tự hiển thị.
  final List<InventoryCheckSalePickedLocation> pickedLocations;

  /// Id kho để mở sơ đồ thêm vị trí mới trong sheet phân bổ.
  final int? warehouseId;

  /// Danh mục nhóm sản phẩm để giải mã mã tem khi thêm vị trí.
  final List<InventoryCheckSaleProductGroup> productGroups;

  /// Số lượng đã nhập trước đó để prefill (0/trống hiện hint `0`).
  final Map<int, double> initialQuantities;

  /// Toàn bộ dòng phiếu — để kiểm tra vị trí bị xoá đã xác nhận kiểm kê chưa.
  final List<InventoryCountSaleSheetItem> sheetItems;

  /// Mở sheet và chờ kết quả phân bổ.
  static Future<InventoryCheckSaleAllocationResult?> show(
    BuildContext context, {
    required InventoryCountSaleSheetItem item,
    required List<InventoryCheckSalePickedLocation> pickedLocations,
    int? warehouseId,
    List<InventoryCheckSaleProductGroup> productGroups = const [],
    Map<int, double> initialQuantities = const {},
    List<InventoryCountSaleSheetItem> sheetItems = const [],
  }) {
    return showModalBottomSheet<InventoryCheckSaleAllocationResult?>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: true,
      enableDrag: true,
      builder: (_) => InventoryCheckSaleAllocationSheet(
        item: item,
        pickedLocations: pickedLocations,
        warehouseId: warehouseId,
        productGroups: productGroups,
        initialQuantities: initialQuantities,
        sheetItems: sheetItems,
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

  /// Danh sách vị trí hiện tại trong sheet (có thể thêm / xoá tại đây).
  late List<InventoryCheckSalePickedLocation> _locations;

  /// Thêm vị trí mới trong sheet phân bổ.
  final Set<int> _addedLocationIds = {};

  @override
  void initState() {
    super.initState();
    _locations = List<InventoryCheckSalePickedLocation>.from(
      widget.pickedLocations,
    );
    for (final picked in _locations) {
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

  /// Mở sơ đồ để thêm 1 vị trí mới (chỉ giữ các ô chưa có trong sheet).
  Future<void> _addLocation() async {
    final warehouseId = widget.warehouseId;
    if (warehouseId == null) return;
    final selected = await InventoryCheckSaleLocationPickerSheet.show(
      context,
      warehouseId: warehouseId,
      initialLocationNames: const [],
      initialLocationIds: [for (final picked in _locations) picked.id],
      productGroups: widget.productGroups,
    );
    if (!mounted || selected == null) return;
    final existingIds = {for (final picked in _locations) picked.id};
    final added = <InventoryCheckSalePickedLocation>[];
    for (final picked in selected) {
      if (!existingIds.add(picked.id)) continue;
      added.add(picked);
      _addedLocationIds.add(picked.id);
      _controllers[picked.id] = TextEditingController(text: '');
    }
    if (added.isEmpty) return;
    setState(() => _locations = [..._locations, ...added]);
  }

  /// Xoá vị trí [locationId] kèm phân bổ của nó.
  ///
  /// Số lượng của ô bị xoá không chuyển sang ô khác (ô còn lại như E4.2 giữ
  /// nguyên phân bổ); ô mới thêm tự nhập số để tổng khớp tồn. Nếu sản phẩm đã
  /// xác nhận kiểm kê ở vị trí khác thì cảnh báo "vị trí XX đã kiểm kê, xoá YY
  /// sẽ gây chênh lệch" và hoàn tác (không xoá).
  Future<void> _removeLocation(int locationId) async {
    if (_locations.length <= 1) return;
    final removedCode = InventoryCheckSaleState.normalizeLocationCellCode(
      _locations.firstWhere((p) => p.id == locationId).label.split('›').last,
    );
    final keepCodes = {
      for (final picked in _locations)
        if (picked.id != locationId)
          InventoryCheckSaleState.normalizeLocationCellCode(
            picked.label.split('›').last,
          ),
    }..remove('');
    String? countedCode;
    for (final sheetItem in widget.sheetItems) {
      if (sheetItem.productSaleId != widget.item.productSaleId) continue;
      if (!sheetItem.hasCounted && !sheetItem.isComplete) continue;
      final code = InventoryCheckSaleState.normalizeLocationCellCode(
        sheetItem.addressBox ?? sheetItem.locationName ?? '',
      );
      if (code.isNotEmpty) {
        countedCode = code;
        if (keepCodes.contains(code)) break;
      }
    }
    if (countedCode != null &&
        countedCode.isNotEmpty &&
        countedCode != removedCode) {
      await DialogService.showCountedLocationRemovedWarning(
        context: context,
        countedLocation: countedCode,
        removedLocation: removedCode,
      );
      if (!mounted) return;
      // Hoàn tác: giữ nguyên vị trí, không xoá.
      return;
    }
    final remaining = [
      for (final picked in _locations) if (picked.id != locationId) picked,
    ];
    _controllers.remove(locationId)?.dispose();
    _addedLocationIds.remove(locationId);
    setState(() => _locations = remaining);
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
    for (final picked in _locations) {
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
    if (result.length != _locations.length) return false;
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
                        for (final picked in _locations) ...[
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  picked.label.split('›').last.trim(),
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
                                width: 96,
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
                              if (_locations.length > 1) ...[
                                const SizedBox(width: 4),
                                IconButton(
                                  onPressed: () => _removeLocation(picked.id),
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    size: 18,
                                    color: AppColors.stateErrorColor,
                                  ),
                                  tooltip: 'Xoá vị trí',
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(
                                    minWidth: 32,
                                    minHeight: 32,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 8),
                        ],
                        if (widget.warehouseId != null)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: InkWell(
                              onTap: _addLocation,
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 4,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.add_circle_outline,
                                      size: 16,
                                      color: AppColors.primaryERP,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Thêm vị trí',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryERP,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        const SizedBox(height: 6),
                        Text(
                          complete
                              ? 'Đã phân bổ đủ ${_formatQty(allocated)}/${_formatQty(total)}'
                              : 'Đã nhập ${_formatQty(allocated)}/${_formatQty(total)}'
                                    '${remaining > 0.000001 ? ' • còn thiếu ${_formatQty(remaining)}' : ''}'
                                    '${remaining < -0.000001 ? ' • thừa ${_formatQty(-remaining)}' : ''}'
                                    '${result.length != _locations.length ? ' • chưa nhập đủ vị trí' : ''}',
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
                  onSave: () => Navigator.of(
                    context,
                  ).pop(InventoryCheckSaleAllocationResult(
                    pickedLocations: _locations,
                    quantities: _result,
                  )),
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
