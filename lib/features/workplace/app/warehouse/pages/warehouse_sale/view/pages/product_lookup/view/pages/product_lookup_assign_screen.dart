import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/base/widgets/qr_barcode_scanner_page.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/enums/index.dart';
import 'package:rtc_erp/common/services/device/pda_helper.dart';
import 'package:rtc_erp/common/utils/navigation/navigation_utils.dart';
import 'package:rtc_erp/common/utils/snack_bar_helper.dart';
import 'package:rtc_erp/common/widgets/form/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/bloc/product_lookup_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_assign_inventory_card.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_assign_target_tree.dart';

/// Màn "Chuyển đổi vị trí": chuyển sản phẩm tồn của kho sale sang vị trí mới.
///
/// Dùng chung [ProductLookupSaleBloc] với màn tra cứu nên không cần truyền dữ
/// liệu qua constructor.
///
/// Kho có thể có vài chục nghìn dòng tồn, nên màn được thiết kế để chỉ dựng
/// phần đang nhìn thấy:
/// 1. Hai tab "Sản phẩm" / "Vị trí" thay cho việc nhồi cả hai khối vào một
///    `SingleChildScrollView` (mỗi tab có toàn bộ chiều cao màn hình).
/// 2. Danh sách sản phẩm dùng `ListView.builder` nên chỉ dựng vài chục thẻ
///    quanh viewport thay vì toàn bộ dữ liệu.
/// 3. Tìm kiếm là action trên AppBar và lọc trong bloc trên chuỗi đã chuẩn hoá
///    sẵn, có debounce để không lọc lại ở mỗi ký tự.
/// 4. Thanh thao tác [FormActions] luôn nằm ngoài vùng cuộn.
///
/// Bố cục theo 1 pattern chung: AppBar (tiêu đề + actions + tab) → header phụ
/// (ô tìm kiếm / dòng tóm tắt) → nội dung co giãn → thanh thao tác.
class ProductLookupSaleAssignScreen extends StatefulWidget {
  const ProductLookupSaleAssignScreen({super.key});

  @override
  State<ProductLookupSaleAssignScreen> createState() =>
      _ProductLookupSaleAssignScreenState();
}

class _ProductLookupSaleAssignScreenState
    extends
        BaseShareState<
          ProductLookupSaleAssignScreen,
          ProductLookupSaleEvent,
          ProductLookupSaleState,
          ProductLookupSaleBloc
        > {
  /// Tab đang mở: 0 = sản phẩm, 1 = vị trí.
  int _tabIndex = 0;

  /// Ô tìm kiếm đang mở hay không (bật từ action trên AppBar).
  bool _isSearchOpen = false;

  /// Controller ô tìm kiếm dùng chung cho cả 2 tab.
  final TextEditingController _searchController = TextEditingController();

  /// Focus của ô tìm kiếm để tự mở bàn phím khi bấm action.
  final FocusNode _searchFocus = FocusNode();

  /// Hẹn giờ debounce cho ô tìm kiếm.
  Timer? _searchDebounce;

  /// Độ trễ trước khi thực sự lọc danh sách theo từ khoá.
  static const Duration _searchDelay = Duration(milliseconds: 300);

  /// Từ khoá đang áp dụng cho cây vị trí (đã lowercase).
  String _treeKeyword = '';

  /// Subscription nhận mã quét từ phần cứng PDA (nút trigger).
  StreamSubscription<Map<String, dynamic>>? _scanSub;

  /// Thiết bị hiện tại có phải PDA hay không (null = đang kiểm tra).
  ///
  /// PDA quét bằng nút trigger phần cứng nên không cần action quét QR bằng
  /// camera; máy Android thường / iOS mới hiện nút quét QR trên AppBar.
  bool? _isPda;

  /// Sheet nhập phân bổ số lượng đang mở hay không (chặn quét chồng khi
  /// đang nhập số cho nhiều vị trí).
  bool _isAllocationSheetOpen = false;

  /// Controller cuộn danh sách sản phẩm để nhảy tới dòng vừa quét.
  final ScrollController _productListController = ScrollController();

  /// Yêu cầu quét đã xử lý gần nhất (tránh cuộn/báo lại khi state đổi vì
  /// lý do khác).
  int _handledScanRequestId = 0;

  @override
  void initState() {
    super.initState();
    bloc.add(const ProductLookupSaleEvent.loadAssignInventories());
    _checkPdaDevice();
  }

  @override
  void dispose() {
    _scanSub?.cancel();
    _searchDebounce?.cancel();
    _searchController.dispose();
    _searchFocus.dispose();
    _productListController.dispose();
    super.dispose();
  }

  /// Kiểm tra thiết bị 1 lần khi mở màn: PDA thì nghe trigger phần cứng,
  /// máy thường thì hiện nút quét QR bằng camera trên AppBar.
  Future<void> _checkPdaDevice() async {
    final isPda = await PdaHelper.isPdaDevice();
    if (!mounted) return;
    setState(() => _isPda = isPda);
    if (isPda) _startScanListening();
  }

  /// Bắt đầu nghe mã quét từ phần cứng PDA.
  void _startScanListening() {
    if (_scanSub != null || _isPda != true) return;
    _scanSub = PdaHelper.scanStream.listen(_handleScanEvent);
  }

  /// Nhận sự kiện quét từ phần cứng PDA.
  ///
  /// Sự kiện bấm nút trigger không mang mã (mã đến ở event kế tiếp) nên bỏ
  /// qua. Đang mở sheet phân bổ thì bỏ qua để không làm đổi lựa chọn giữa
  /// lúc nhập số.
  void _handleScanEvent(Map<String, dynamic> event) {
    if (!mounted || _isAllocationSheetOpen) return;
    if (event.containsKey('keyEvent')) return;

    final code = event['code']?.toString().trim();
    if (code == null || code.isEmpty) return;

    _dispatchScannedCode(code);
  }

  /// Mã quét được đưa vào cùng 1 event như khi quét bằng camera để kết quả
  /// xử lý hoàn toàn giống nhau: chọn sản phẩm khớp, giữ nguyên danh sách.
  void _dispatchScannedCode(String code) {
    if (_tabIndex != 0) setState(() => _tabIndex = 0);
    bloc.add(ProductLookupSaleEvent.scanAssignProductCode(code));
  }

  /// Mở trang quét QR bằng camera để quét `ProductNewCode` (máy thường).
  ///
  /// Trên máy PDA, đầu đọc mã hoạt động qua nút quét (trigger) chứ không
  /// qua camera → nhắc người dùng dùng trigger thay vì mở trang quét.
  Future<void> _openProductScanner() async {
    if (await PdaHelper.isPdaDevice()) {
      if (!mounted) return;
      showMessage(
        context,
        'Thiết bị PDA: vui lòng dùng nút quét (trigger) trên máy để quét mã ProductNewCode',
        type: SnackBarType.info,
      );
      return;
    }

    if (!mounted) return;
    final code = await QrBarcodeScannerPage.open(
      context,
      scanMode: ScanMode.all,
      title: 'Quét mã sản phẩm (ProductNewCode)',
    );
    if (!mounted || code == null || code.trim().isEmpty) return;
    _dispatchScannedCode(code);
  }

  /// Bật / tắt ô tìm kiếm từ action trên AppBar.
  void _toggleSearch() {
    setState(() => _isSearchOpen = !_isSearchOpen);
    if (_isSearchOpen) {
      _searchFocus.requestFocus();
    } else {
      _clearSearch();
    }
  }

  /// Xoá từ khoá ở cả 2 tab.
  void _clearSearch() {
    _searchDebounce?.cancel();
    _searchController.clear();
    bloc.add(const ProductLookupSaleEvent.searchAssignInventories(''));
    if (_treeKeyword.isNotEmpty) setState(() => _treeKeyword = '');
  }

  /// Gõ từ khoá → chờ 300ms rồi mới lọc để không quét cả danh sách mỗi ký tự.
  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(_searchDelay, () {
      if (!mounted) return;
      bloc.add(ProductLookupSaleEvent.searchAssignInventories(value));
      setState(() => _treeKeyword = value.trim().toLowerCase());
    });
  }

  @override
  Widget renderUI(BuildContext context) {
    return Stack(
      children: [
        BaseScaffold(
          appBar: AppBarCommon(
            centerTitle: false,
            title: const Text('Chuyển đổi vị trí'),
            onBackTap: () => onBack(context),

            /// ===== ACTIONS: lọc nhóm sản phẩm + tìm kiếm =====
            actions: [
              /// Lọc theo nhóm sản phẩm chỉ áp dụng cho tab sản phẩm.
              if (_tabIndex == 0)
                blocBuilder(
                  buildWhen: (p, c) =>
                      p.assignProductGroupId != c.assignProductGroupId ||
                      p.assignProductGroupOptions !=
                          c.assignProductGroupOptions,
                  (context, state) => _AssignGroupFilterAction(
                    options: state.assignProductGroupOptions,
                    selectedGroupId: state.assignProductGroupId,
                    onPressed: () => _openGroupFilterSheet(state),
                  ),
                ),

              /// Quét QR `ProductNewCode`: chỉ ở tab Sản phẩm; PDA đã có nút
              /// trigger phần cứng nên chỉ máy thường mới hiện action camera,
              /// chưa kiểm tra xong thiết bị thì ẩn để tránh nháy icon.
              if (_tabIndex == 0 && _isPda == false)
                IconButton(
                  tooltip: 'Quét mã sản phẩm (ProductNewCode)',
                  icon: const Icon(Icons.qr_code_scanner_outlined),
                  onPressed: _openProductScanner,
                ),
              IconButton(
                tooltip: _isSearchOpen ? 'Đóng tìm kiếm' : 'Tìm kiếm',
                icon: Icon(
                  _isSearchOpen ? Icons.search_off_rounded : Icons.search,
                  color: _isSearchOpen ? AppColors.primaryERP : null,
                ),
                onPressed: _toggleSearch,
              ),
            ],

            /// ===== TAB nằm trong AppBar, tách khỏi nội dung =====
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(58),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                child: blocBuilder(
                  (context, state) => _AssignTabBar(
                    index: _tabIndex,
                    productCount: state.assignVisibleInventories.length,
                    onChanged: (index) => setState(() => _tabIndex = index),
                  ),
                ),
              ),
            ),
          ),
          body: BlocListener<ProductLookupSaleBloc, ProductLookupSaleState>(
            bloc: bloc,
            listenWhen: (prev, curr) =>
                (prev.assignMessage != curr.assignMessage &&
                    curr.assignMessage != null) ||
                prev.assignScanRequestId != curr.assignScanRequestId,
            listener: (context, state) {
              /// Kết quả quét `ProductNewCode`: báo tìm thấy/không tìm thấy
              /// và cuộn tới dòng khớp trong danh sách.
              if (state.assignScanRequestId != _handledScanRequestId) {
                _handledScanRequestId = state.assignScanRequestId;
                final scanMessage = state.assignScanMessage;
                if (scanMessage != null && scanMessage.isNotEmpty) {
                  context.showMessage(
                    scanMessage,
                    type: state.assignScanMessageIsError
                        ? SnackBarType.error
                        : SnackBarType.success,
                  );
                }
                if (!state.assignScanMessageIsError &&
                    state.assignScannedInventoryId != null) {
                  _scrollToScannedItem(state);
                }
                return;
              }

              final message = state.assignMessage;
              if (message == null || message.isEmpty) return;

              context.showMessage(
                message,
                type: state.isAssignSuccess
                    ? SnackBarType.success
                    : SnackBarType.error,
              );

              /// Chuyển thành công → đóng màn, quay lại màn tra cứu (bloc đã
              /// tải lại dữ liệu kho nên vị trí mới hiển thị ngay).
              if (!state.isAssignSuccess) return;
              onBack(context);
            },
            child: blocBuilder(
              (context, state) => _buildContent(context, state),
            ),
          ),
        ),

        /// ===== LOADING OVERLAY KHI ĐANG SUBMIT =====
        blocBuilder(
          buildWhen: (p, c) => p.isAssignSubmitting != c.isAssignSubmitting,
          (context, state) {
            if (!state.isAssignSubmitting) return const SizedBox.shrink();
            return Positioned.fill(
              child: AbsorbPointer(
                child: Container(
                  color: Colors.black.withValues(alpha: 0.45),
                  alignment: Alignment.center,
                  child: Lottie.asset(
                    'assets/lotties/Loading.json',
                    width: 240,
                    height: 240,
                    repeat: true,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  /// Mở bottom sheet chọn kho để lọc danh sách tồn.
  ///
  /// Danh sách kho lấy từ dữ liệu đã tải (`ProductGroupID` / `ProductGroupName`)
  /// nên không gọi thêm API.
  Future<void> _openGroupFilterSheet(ProductLookupSaleState state) async {
    final selectedGroupId = await AssignProductGroupSheet.show(
      context,
      options: state.assignProductGroupOptions,
      selectedGroupId: state.assignProductGroupId,
    );

    /// Sheet trả null khi người dùng đóng mà không chọn gì.
    if (!mounted || selectedGroupId == null) return;
    bloc.add(
      ProductLookupSaleEvent.selectAssignProductGroup(
        selectedGroupId == _allGroupsValue ? null : selectedGroupId,
      ),
    );
  }

  /// Giá trị đại diện "tất cả kho" mà sheet trả về.
  static const int _allGroupsValue = -1;

  /// Nội dung màn: header phụ + vùng nội dung co giãn + thanh thao tác.
  Widget _buildContent(BuildContext context, ProductLookupSaleState state) {
    return Column(
      children: [
        /// ===== HEADER PHỤ: ô tìm kiếm (chỉ hiện khi mở từ action) =====
        if (_isSearchOpen)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: _AssignSearchField(
              controller: _searchController,
              focusNode: _searchFocus,
              hintText: _tabIndex == 0
                  ? 'Tìm mã / mã mới (ProductNewCode) / tên sản phẩm, ô lưu...'
                  : 'Tìm kho, dãy, tầng, kệ, vị trí...',
              onChanged: _onSearchChanged,
              onClear: _clearSearch,
            ),
          ),

        /// ===== VÙNG NỘI DUNG =====
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
            child: Container(
              /// Nền trắng bao quanh cả danh sách phiếu sản phẩm lẫn cây vị
              /// trí, tách khỏi nền xám của scaffold.
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.borderColor),
              ),
              clipBehavior: Clip.antiAlias,
              child: IndexedStack(
                index: _tabIndex,

                /// Cả 2 tab cùng được bố cục với ràng buộc chặt để `Expanded`
                /// bên trong mỗi tab luôn có chiều cao xác định (không
                /// overflow), và trạng thái mở nhánh của cây vị trí được giữ
                /// khi đổi tab.
                sizing: StackFit.expand,
                children: [_buildProductTab(state), _buildTargetTab(state)],
              ),
            ),
          ),
        ),

        /// ===== THANH THAO TÁC =====
        Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: AppColors.borderColor)),
          ),
          child: FormActions(
            mode: FormActionMode.edit,
            cancelText: 'Huỷ',
            saveEnabled: state.canConfirmAssign,
            saveText: state.hasIncompleteAllocations
                ? 'Nhập số lượng & Lưu'
                : 'Lưu',
            onCancel: () => onBack(context),
            onSave: () => _onSave(state),
          ),
        ),
      ],
    );
  }

  /// Tab 1: dòng tóm tắt + danh sách sản phẩm tồn (lazy).
  Widget _buildProductTab(ProductLookupSaleState state) {
    final items = state.assignVisibleInventories;
    final selectedCount = state.selectedAssignInventoryIds.length;

    /// "Chọn tất cả" chỉ tính trên danh sách đang hiển thị; số đã chọn trong
    /// danh sách này do bloc đếm sẵn.
    final isAllVisibleSelected =
        items.isNotEmpty && state.assignVisibleSelectedCount == items.length;

    return Column(
      children: [
        /// ===== CHIP LỌC CÓ TỒN / KHÔNG TỒN =====
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
          child: _AssignStockFilterBar(
            selected: state.assignStockFilter,
            onChanged: (filter) => bloc.add(
              ProductLookupSaleEvent.selectAssignStockFilter(filter),
            ),
          ),
        ),

        /// ===== DÒNG TÓM TẮT + CHỌN TẤT CẢ =====
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _summaryText(state, items.length, selectedCount),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gray,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: items.isEmpty
                    ? null
                    : () => bloc.add(
                        isAllVisibleSelected
                            ? const ProductLookupSaleEvent.clearAllAssignInventories()
                            : const ProductLookupSaleEvent.selectAllAssignInventories(),
                      ),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  child: Text(
                    isAllVisibleSelected ? 'Bỏ chọn tất cả' : 'Chọn tất cả',
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryERP,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        /// ===== DANH SÁCH SẢN PHẨM (CHỈ DỰNG PHẦN ĐANG THẤY) =====
        Expanded(child: _buildProductList(state, items)),
      ],
    );
  }

  /// Bấm Lưu: còn dòng có tồn chưa phân bổ đủ (nhiều vị trí) → mở sheet nhập
  /// phân bổ; đủ rồi (hoặc không phải nhập) → gửi API ngay.
  Future<void> _onSave(ProductLookupSaleState state) async {
    if (state.hasIncompleteAllocations) {
      final saved = await _openAllocationSheet(state);
      // Bloc xử lý event theo thứ tự nên confirmAssign (dispatch sau
      // setAssignQuantities) sẽ thấy phân bổ mới nhất dù state chưa kịp emit.
      if (saved && mounted) {
        bloc.add(const ProductLookupSaleEvent.confirmAssign());
      }
      return;
    }
    bloc.add(const ProductLookupSaleEvent.confirmAssign());
  }

  /// Thứ tự vị trí đích theo thứ tự duyệt cây (như tag ở tab Vị trí).
  List<int> _orderedLocationIds(ProductLookupSaleState state) {
    final orderIndex = _locationOrderIndex(state.rootItems);
    return state.selectedAssignLocationIds.toList(growable: false)..sort(
      (a, b) => (orderIndex[a] ?? 1 << 30).compareTo(orderIndex[b] ?? 1 << 30),
    );
  }

  /// Mở sheet nhập số lượng phân bổ cho các sản phẩm còn tồn.
  /// Trả true khi thủ kho xác nhận đủ số lượng trong sheet.
  Future<bool> _openAllocationSheet(ProductLookupSaleState state) async {
    final locationIds = _orderedLocationIds(state);
    if (locationIds.isEmpty) return false;

    final items = [
      for (final item in state.selectedAssignInventories)
        if (state.requiresManualAllocation(item)) item,
    ];
    if (items.isEmpty) return false;

    /// Đang tải LocationQty cũ để prefill; lỗi được xử lý trong bloc
    /// (prefill mặc định vẫn dựng được từ số tồn).
    Map<String, double> prefill;
    try {
      prefill = await bloc.loadAssignQuantityPrefill(locationIds);
    } catch (_) {
      prefill = {...state.assignQuantities};
    }
    if (!mounted) return false;

    /// Lựa chọn có thể đã đổi trong lúc chờ tải → chỉ nhập cho các cặp
    /// còn chọn tại thời điểm mở sheet.
    final liveItems = [
      for (final item in items)
        if (bloc.state.selectedAssignInventoryIds.contains(item.inventoryId) &&
            bloc.state.requiresManualAllocation(item))
          item,
    ];
    final liveLocationIds = [
      for (final id in locationIds)
        if (bloc.state.selectedAssignLocationIds.contains(id)) id,
    ];
    if (liveItems.isEmpty || liveLocationIds.length < 2) return false;

    _isAllocationSheetOpen = true;
    final result = await AssignQuantityAllocationSheet.show(
      context,
      items: liveItems,
      locationIds: liveLocationIds,
      locationLabel: (id) =>
          _locationLabel(bloc.state, bloc.state.treeItemByLocationId, id),
      initialQuantities: prefill,
    );
    _isAllocationSheetOpen = false;
    if (result == null || !mounted) return false;
    bloc.add(ProductLookupSaleEvent.setAssignQuantities(result));
    return true;
  }

  /// Cuộn danh sách tới dòng sản phẩm vừa quét khớp `ProductNewCode`.
  ///
  /// Danh sách được giữ nguyên sau khi quét nên cuộn theo vị trí thực của
  /// dòng khớp trong danh sách đang hiển thị; dòng khớp đang bị bộ lọc che
  /// khuất thì không cuộn được (vẫn đã được chọn trong bloc).
  void _scrollToScannedItem(ProductLookupSaleState state) {
    final scannedId = state.assignScannedInventoryId;
    if (scannedId == null || _tabIndex != 0) return;

    final items = state.assignVisibleInventories;
    var index = -1;
    for (var i = 0; i < items.length; i++) {
      if (items[i].inventoryId == scannedId) {
        index = i;
        break;
      }
    }
    if (index < 0 || !_productListController.hasClients) return;

    /// Chiều cao xấp xỉ 1 thẻ (~96) + khoảng cách 8: nhảy thẳng tới vùng
    /// chứa dòng khớp, ListView vẫn dựng tiếp các thẻ quanh đó.
    final target = index * 104.0;
    final maxExtent = _productListController.position.maxScrollExtent;
    _productListController.animateTo(
      target < maxExtent ? target : maxExtent,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  /// Dòng tóm tắt: số đã chọn + số dòng đang hiển thị, kèm bộ lọc đang áp dụng.
  String _summaryText(
    ProductLookupSaleState state,
    int visibleCount,
    int selectedCount,
  ) {
    final filters = _activeFilters(state);
    final suffix = filters.isEmpty ? '' : ' khớp ${filters.join(' • ')}';
    return 'Đã chọn $selectedCount • $visibleCount$suffix';
  }

  /// Các bộ lọc đang áp dụng dạng nhãn để hiển thị lại cho người dùng.
  List<String> _activeFilters(ProductLookupSaleState state) {
    final groupId = state.assignProductGroupId;
    return [
      if (groupId != null)
        state.assignProductGroupOptions[groupId] ??
            ProductLookupSaleState.unknownProductGroupLabel,
      if (state.assignStockFilter == SaleAssignStockFilter.inStock) 'Có tồn',
      if (state.assignStockFilter == SaleAssignStockFilter.outOfStock)
        'Không tồn',
      if (state.assignKeyword.isNotEmpty) '"${state.assignKeyword}"',
    ];
  }

  /// Thông báo khi danh sách sản phẩm tồn rỗng (khác nhau theo bộ lọc).
  String _emptyText(ProductLookupSaleState state) {
    final filters = _activeFilters(state);
    if (filters.isEmpty) return 'Kho chưa có sản phẩm tồn nào';
    return 'Không tìm thấy sản phẩm khớp ${filters.join(' • ')}';
  }

  /// Danh sách sản phẩm tồn dạng lazy, hoặc trạng thái rỗng / đang tải.
  Widget _buildProductList(
    ProductLookupSaleState state,
    List<SaleAssignInventory> items,
  ) {
    if (state.isAssignInventoriesLoading && items.isEmpty) {
      return const Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2.5),
        ),
      );
    }

    if (items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            _emptyText(state),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12.5, color: AppColors.gray),
          ),
        ),
      );
    }

    return ListView.builder(
      controller: _productListController,
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),

      /// Dựng sẵn thêm một đoạn quanh viewport để cuộn mượt mà không phải
      /// dựng toàn bộ danh sách.
      cacheExtent: 600,
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final id = item.inventoryId;
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: ProductLookupSaleAssignInventoryCard(
            item: item,

            /// STT theo vị trí trong danh sách đang hiển thị (bắt đầu từ 1).
            index: index + 1,
            isSelected:
                id != null && state.selectedAssignInventoryIds.contains(id),
            onTap: id == null
                ? null
                : () => bloc.add(
                    ProductLookupSaleEvent.toggleAssignInventory(id),
                  ),
          ),
        );
      },
    );
  }

  /// Tab 2: tag các vị trí đã chọn + cây vị trí đích.
  Widget _buildTargetTab(ProductLookupSaleState state) {
    final selectedIds = state.selectedAssignLocationIds;

    /// Map vị trí dựng 1 lần cho cả tab: getter [treeItemByLocationId] duyệt
    /// toàn bộ cây mỗi lần gọi, không thể gọi lại cho từng chip.
    final treeItemByLocationId = state.treeItemByLocationId;

    /// Set chỉ giữ thứ tự bấm nên tag nhảy loạn giữa các lần chọn → sắp lại
    /// theo đúng thứ tự cấp trên cây (kho → dãy → tầng → kệ → vị trí).
    final orderIndex = _locationOrderIndex(state.rootItems);
    final selectedIdList = selectedIds.toList(growable: false)
      ..sort(
        (a, b) =>
            (orderIndex[a] ?? 1 << 30).compareTo(orderIndex[b] ?? 1 << 30),
      );

    return Column(
      children: [
        /// ===== TAG CÁC VỊ TRÍ ĐÃ CHỌN =====
        if (selectedIdList.isNotEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 12, bottom: 4),
            child: SizedBox(
              height: 46,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: selectedIdList.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final id = selectedIdList[index];
                  return _AssignSelectedLocationChip(
                    label: _locationLabel(state, treeItemByLocationId, id),
                    onRemove: () => bloc.add(
                      ProductLookupSaleEvent.toggleAssignLocation(id),
                    ),
                  );
                },
              ),
            ),
          ),

        /// ===== CÂY VỊ TRÍ ĐÍCH (co giãn, tự cuộn bên trong) =====
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            child: SyncAssignTargetTree(
              rootItems: state.rootItems,
              selectedLocationIds: selectedIds,
              keyword: _treeKeyword,
              onToggleLocation: (id) =>
                  bloc.add(ProductLookupSaleEvent.toggleAssignLocation(id)),
            ),
          ),
        ),
      ],
    );
  }

  /// Map id vị trí → thứ hạng của nó khi duyệt cây theo thứ tự hiển thị.
  ///
  /// Cây đã được sắp tự nhiên ở mỗi cấp, nên thứ hạng duyệt trước = thứ tự
  /// đúng để sắp các tag vị trí đã chọn thay vì theo thứ tự bấm.
  static Map<int, int> _locationOrderIndex(List<SaleLocationTreeItem> roots) {
    final index = <int, int>{};
    var rank = 0;

    void walk(SaleLocationTreeItem item) {
      final id = item.locationId;
      if (id != null) index[id] = rank++;
      for (final child in item.children) {
        walk(child);
      }
    }

    for (final root in roots) {
      walk(root);
    }
    return index;
  }

  /// Nhãn đường dẫn đầy đủ của 1 vị trí theo id.
  ///
  /// [treeItemByLocationId] là map dựng sẵn từ state để không phải duyệt cây
  /// lại cho từng vị trí.
  String _locationLabel(
    ProductLookupSaleState state,
    Map<int, SaleLocationTreeItem> treeItemByLocationId,
    int locationId,
  ) {
    final item = treeItemByLocationId[locationId];
    if (item != null) return item.pathParts.join(' › ');

    final node = state.nodeById[locationId];
    return node?.pathLabel ?? 'Vị trí $locationId';
  }
}

/// Nút lọc nhóm sản phẩm trên AppBar.
///
/// Hiện badge số nhóm đang lọc (chỉ 1) để người dùng biết danh sách đã bị lọc
/// dù chip không còn hiển thị trên màn.
class _AssignGroupFilterAction extends StatelessWidget {
  const _AssignGroupFilterAction({
    required this.options,
    required this.selectedGroupId,
    required this.onPressed,
  });

  /// Các nhóm sản phẩm có sản phẩm tồn: id → tên.
  final Map<int, String> options;

  /// Nhóm đang lọc (null = tất cả).
  final int? selectedGroupId;

  /// Mở sheet chọn nhóm.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isFiltered = selectedGroupId != null;

    return IconButton(
      tooltip: 'Lọc theo kho',
      onPressed: options.isEmpty ? null : onPressed,
      icon: Badge(
        isLabelVisible: isFiltered,
        backgroundColor: AppColors.primaryERP,
        child: Icon(
          Icons.filter_list_rounded,
          color: isFiltered ? AppColors.primaryERP : null,
        ),
      ),
    );
  }
}

/// Bottom sheet chọn kho để lọc danh sách sản phẩm tồn.
///
/// Dù nhóm được lưu dưới `ProductGroupID`, với người dùng đây là "kho" nên
/// toàn bộ nhãn trên UI đều gọi là kho. Có ô tìm kiếm ngay trong sheet để lọc
/// danh sách kho dài.
///
/// Trả về `ProductGroupID` được chọn, với quy ước:
/// - `-1` = tất cả kho (bỏ lọc).
/// - `null` = đóng sheet mà không chọn.
class AssignProductGroupSheet extends StatefulWidget {
  const AssignProductGroupSheet({
    super.key,
    required this.options,
    required this.selectedGroupId,
  });

  /// Các nhóm sản phẩm có sản phẩm tồn: id → tên (đã sắp theo tên tự nhiên).
  final Map<int, String> options;

  /// Nhóm đang lọc (null = tất cả).
  final int? selectedGroupId;

  /// Mở sheet và chờ nhóm được chọn.
  static Future<int?> show(
    BuildContext context, {
    required Map<int, String> options,
    required int? selectedGroupId,
  }) {
    return showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AssignProductGroupSheet(
        options: options,
        selectedGroupId: selectedGroupId,
      ),
    );
  }

  @override
  State<AssignProductGroupSheet> createState() =>
      _AssignProductGroupSheetState();
}

class _AssignProductGroupSheetState extends State<AssignProductGroupSheet> {
  /// Ô tìm kiếm kho trong sheet.
  final TextEditingController _searchController = TextEditingController();

  /// Từ khoá đang lọc danh sách kho (đã lowercase).
  String _keyword = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Các kho khớp từ khoá, giữ nguyên thứ tự đã sắp từ bloc.
  Map<int, String> get _filteredOptions {
    if (_keyword.isEmpty) return widget.options;
    return {
      for (final entry in widget.options.entries)
        if (entry.value.toLowerCase().contains(_keyword))
          entry.key: entry.value,
    };
  }

  @override
  Widget build(BuildContext context) {
    final options = _filteredOptions;

    /// Chiều cao bàn phím đang mở: sheet phải chừa chỗ cho nó, nếu không ô tìm
    /// kiếm và danh sách kho bị đẩy xuống dưới bàn phím.
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight = MediaQuery.of(context).size.height * 0.75 - keyboardInset;

    return AnimatedPadding(
      /// Đẩy cả sheet lên trên bàn phím thay vì để nó che mất ô tìm kiếm.
      duration: const Duration(milliseconds: 150),
      padding: EdgeInsets.only(bottom: keyboardInset),
      child: Container(
        constraints: BoxConstraints(maxHeight: maxHeight > 0 ? maxHeight : 0),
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
                'Lọc theo kho',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.heading,
                ),
              ),
              const SizedBox(height: 12),

              /// ===== TÌM KIẾM KHO =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) =>
                      setState(() => _keyword = value.trim().toLowerCase()),
                  style: const TextStyle(fontSize: 13),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Tìm kho...',
                    hintStyle: const TextStyle(
                      color: AppColors.hintText,
                      fontSize: 13,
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
                    suffixIcon: _keyword.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(
                              Icons.close,
                              size: 16,
                              color: AppColors.gray,
                            ),
                            onPressed: () {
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
              ),

              /// Danh sách co giãn: kho HN có tới 24 kho nên phải cuộn được.
              Flexible(
                child: options.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.fromLTRB(16, 24, 16, 24),
                        child: Text(
                          'Không tìm thấy kho phù hợp',
                          style: TextStyle(fontSize: 13, color: AppColors.gray),
                        ),
                      )
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                        shrinkWrap: true,
                        children: [
                          if (_keyword.isEmpty)
                            _AssignGroupOptionTile(
                              label: 'Tất cả kho',
                              isSelected: widget.selectedGroupId == null,
                              onTap: () => Navigator.of(context).pop(-1),
                            ),
                          for (final entry in options.entries)
                            _AssignGroupOptionTile(
                              label: entry.value,
                              isSelected: widget.selectedGroupId == entry.key,
                              onTap: () => Navigator.of(context).pop(entry.key),
                            ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 1 dòng lựa chọn nhóm trong [AssignProductGroupSheet].
class _AssignGroupOptionTile extends StatelessWidget {
  const _AssignGroupOptionTile({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  /// Tên nhóm sản phẩm.
  final String label;

  /// Dòng này có đang được chọn hay không.
  final bool isSelected;

  /// Chọn nhóm này.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primaryERP : AppColors.enableText;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
          child: Row(
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                size: 18,
                color: isSelected ? AppColors.primaryERP : AppColors.gray,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Thanh chuyển tab giữa "Sản phẩm" và "Vị trí".
///
/// Badge chỉ hiện tổng số sản phẩm của tab sản phẩm; tab vị trí không có badge
/// nên không để lại khoảng trống trên nền xám.
class _AssignTabBar extends StatelessWidget {
  const _AssignTabBar({
    required this.index,
    required this.productCount,
    required this.onChanged,
  });

  /// Tab đang mở (0 = sản phẩm, 1 = vị trí).
  final int index;

  /// Tổng số sản phẩm trong danh sách đang hiển thị.
  final int productCount;

  /// Đổi tab.
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _AssignTabButton(
            label: 'Sản phẩm',
            badge: '$productCount',
            icon: Icons.inventory_2_outlined,
            isActive: index == 0,
            onTap: () => onChanged(0),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _AssignTabButton(
            label: 'Vị trí',
            badge: null,
            icon: Icons.place_outlined,
            isActive: index == 1,
            onTap: () => onChanged(1),
          ),
        ),
      ],
    );
  }
}

/// 1 nút tab trong [_AssignTabBar].
class _AssignTabButton extends StatelessWidget {
  const _AssignTabButton({
    required this.label,
    required this.badge,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  /// Nhãn tab.
  final String label;

  /// Số lượng nhỏ hiển thị cạnh nhãn (null = không hiện gì).
  final String? badge;

  /// Icon của tab.
  final IconData icon;

  /// Tab đang chọn hay không.
  final bool isActive;

  /// Bấm chọn tab.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.primaryERP : AppColors.gray;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.primaryERP.withValues(alpha: 0.1)
                : AppColors.backgroundLight,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isActive
                  ? AppColors.primaryERP.withValues(alpha: 0.35)
                  : AppColors.borderColor,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 15, color: color),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ),
              if (badge != null) ...[
                const SizedBox(width: 5),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.primaryERP : AppColors.gray,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    badge!,
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Ô tìm kiếm dùng chung cho cả 2 tab.
class _AssignSearchField extends StatelessWidget {
  const _AssignSearchField({
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.onChanged,
    required this.onClear,
  });

  /// Controller nội dung ô tìm kiếm.
  final TextEditingController controller;

  /// Focus để tự mở bàn phím khi hiện ô.
  final FocusNode focusNode;

  /// Gợi ý trong ô.
  final String hintText;

  /// Gõ từ khoá.
  final ValueChanged<String> onChanged;

  /// Xoá từ khoá.
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        return TextField(
          controller: controller,
          focusNode: focusNode,
          onChanged: onChanged,
          style: const TextStyle(fontSize: 13),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(color: AppColors.hintText, fontSize: 13),
            prefixIcon: const Icon(
              Icons.search,
              color: AppColors.gray,
              size: 18,
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 34,
              minHeight: 34,
            ),
            suffixIcon: value.text.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    icon: const Icon(
                      Icons.close,
                      color: AppColors.gray,
                      size: 16,
                    ),
                    onPressed: onClear,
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
        );
      },
    );
  }
}

/// Tag 1 vị trí đã chọn — bấm để bỏ chọn.
///
/// Được làm rộng rãi (đường dẫn tối đa 2 dòng) để đọc rõ vị trí thay vì bị cắt
/// ngay sau vài ký tự.
class _AssignSelectedLocationChip extends StatelessWidget {
  const _AssignSelectedLocationChip({
    required this.label,
    required this.onRemove,
  });

  /// Tên vị trí (đường dẫn đầy đủ).
  final String label;

  /// Bấm chip để bỏ chọn vị trí.
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onRemove,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primaryERP.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primaryERP.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                size: 14,
                color: AppColors.primaryERP,
              ),
              const SizedBox(width: 6),
              ConstrainedBox(
                /// Rộng rãi + cho 2 dòng để đường dẫn vị trí dài vẫn đọc được;
                /// dãy tag đã cuộn ngang nên không lo tràn màn hình.
                constraints: const BoxConstraints(maxWidth: 300),
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                    color: AppColors.primaryERP,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.close_rounded,
                size: 14,
                color: AppColors.primaryERP,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Thanh chip lọc có tồn / không tồn cho tab Sản phẩm.
///
/// Lọc cục bộ trên danh sách đã tải (`SaleAssignStockFilter`), không gọi API.
class _AssignStockFilterBar extends StatelessWidget {
  const _AssignStockFilterBar({
    required this.selected,
    required this.onChanged,
  });

  /// Bộ lọc đang chọn.
  final SaleAssignStockFilter selected;

  /// Đổi bộ lọc.
  final ValueChanged<SaleAssignStockFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _AssignStockChip(
            label: 'Tất cả',
            isSelected: selected == SaleAssignStockFilter.all,
            onTap: () => onChanged(SaleAssignStockFilter.all),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _AssignStockChip(
            label: 'Có tồn',
            isSelected: selected == SaleAssignStockFilter.inStock,
            onTap: () => onChanged(SaleAssignStockFilter.inStock),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _AssignStockChip(
            label: 'Không tồn',
            isSelected: selected == SaleAssignStockFilter.outOfStock,
            onTap: () => onChanged(SaleAssignStockFilter.outOfStock),
          ),
        ),
      ],
    );
  }
}

/// 1 chip trong [_AssignStockFilterBar].
class _AssignStockChip extends StatelessWidget {
  const _AssignStockChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  /// Nhãn chip.
  final String label;

  /// Chip đang được chọn hay không.
  final bool isSelected;

  /// Bấm chip.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primaryERP : AppColors.gray;
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primaryERP.withValues(alpha: 0.1)
                : AppColors.backgroundLight,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected
                  ? AppColors.primaryERP.withValues(alpha: 0.35)
                  : AppColors.borderColor,
            ),
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}

/// Sheet nhập số lượng phân bổ cho từng sản phẩm ở nhiều vị trí đích.
///
/// Chỉ hiện cho sản phẩm còn tồn khi chọn từ 2 vị trí trở lên: mỗi sản phẩm
/// phải nhập đủ số lượng cho mọi vị trí và tổng đúng bằng số tồn
/// (`TotalQuantityLast`), nút Lưu chỉ bật khi mọi sản phẩm đều đạt.
/// Trả về map phân bổ (`<InventoryID>|<LocationID>` → số lượng), null khi
/// đóng mà không lưu.
class AssignQuantityAllocationSheet extends StatefulWidget {
  const AssignQuantityAllocationSheet({
    super.key,
    required this.items,
    required this.locationIds,
    required this.locationLabel,
    required this.initialQuantities,
  });

  /// Các dòng tồn cần nhập phân bổ (đã lọc còn tồn + đang chọn).
  final List<SaleAssignInventory> items;

  /// Các vị trí đích đang chọn, theo thứ tự hiển thị trên cây.
  final List<int> locationIds;

  /// Nhãn đường dẫn của vị trí theo id.
  final String Function(int locationId) locationLabel;

  /// Số lượng prefill (ưu tiên đã nhập trước, sau đó suy từ LocationQty cũ).
  final Map<String, double> initialQuantities;

  /// Mở sheet và chờ kết quả phân bổ.
  static Future<Map<String, double>?> show(
    BuildContext context, {
    required List<SaleAssignInventory> items,
    required List<int> locationIds,
    required String Function(int locationId) locationLabel,
    required Map<String, double> initialQuantities,
  }) {
    return showModalBottomSheet<Map<String, double>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      builder: (_) => AssignQuantityAllocationSheet(
        items: items,
        locationIds: locationIds,
        locationLabel: locationLabel,
        initialQuantities: initialQuantities,
      ),
    );
  }

  @override
  State<AssignQuantityAllocationSheet> createState() =>
      _AssignQuantityAllocationSheetState();
}

class _AssignQuantityAllocationSheetState
    extends State<AssignQuantityAllocationSheet> {
  /// Controller nhập số lượng theo key `<InventoryID>|<LocationID>`.
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    for (final item in widget.items) {
      final inventoryId = item.inventoryId;
      if (inventoryId == null) continue;
      for (final locationId in widget.locationIds) {
        final key = ProductLookupSaleState.assignQuantityKey(
          inventoryId,
          locationId,
        );
        final value = widget.initialQuantities[key];
        _controllers[key] = TextEditingController(
          text: value == null ? '' : _formatQty(value),
        );
      }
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
  static String _formatQty(double value) => value == value.roundToDouble()
      ? value.toStringAsFixed(0)
      : value.toString();

  /// Đọc số đã nhập (chấp nhận dấu phẩy thập phân), null khi trống/sai định dạng.
  double? _parse(String key) {
    final text = (_controllers[key]?.text ?? '').trim().replaceAll(',', '.');
    if (text.isEmpty) return null;
    return double.tryParse(text);
  }

  /// Tổng đã phân bổ + còn thiếu của 1 sản phẩm; null khi chưa nhập đủ ô.
  ({double allocated, double total, bool complete}) _summaryOf(
    SaleAssignInventory item,
  ) {
    final inventoryId = item.inventoryId;
    final total = item.totalQuantityLast ?? 0;
    if (inventoryId == null) {
      return (allocated: 0, total: total, complete: false);
    }
    var sum = 0.0;
    for (final locationId in widget.locationIds) {
      final qty = _parse(
        ProductLookupSaleState.assignQuantityKey(inventoryId, locationId),
      );
      if (qty == null || qty < 0) {
        return (allocated: sum, total: total, complete: false);
      }
      sum += qty;
    }
    return (
      allocated: sum,
      total: total,
      complete: saleAssignAllocationMatches(sum, total),
    );
  }

  /// Mọi sản phẩm đã phân bổ đủ và tổng đúng bằng số tồn hay chưa.
  bool get _allComplete => widget.items.every((e) => _summaryOf(e).complete);

  /// Map phân bổ hiện tại để trả về khi bấm Lưu.
  Map<String, double> get _result => {
    for (final entry in _controllers.entries)
      if (_parse(entry.key) != null) entry.key: _parse(entry.key)!,
  };

  @override
  Widget build(BuildContext context) {
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;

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
                  'Nhập số lượng cho từng vị trí. Tổng các vị trí của mỗi '
                  'sản phẩm phải bằng số tồn.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: AppColors.gray),
                ),
              ),
              const SizedBox(height: 8),
              Flexible(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  shrinkWrap: true,
                  itemCount: widget.items.length,
                  itemBuilder: (context, index) =>
                      _buildItemCard(widget.items[index]),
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
                  saveText: 'Lưu',
                  saveEnabled: _allComplete,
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

  /// Khối nhập phân bổ của 1 sản phẩm: tên + tồn + các ô vị trí + trạng thái tổng.
  Widget _buildItemCard(SaleAssignInventory item) {
    final summary = _summaryOf(item);
    final remaining = summary.total - summary.allocated;
    final name = (item.productName ?? '').trim().isNotEmpty
        ? item.productName!
        : (item.productCode ?? 'Sản phẩm');

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
                'Tồn: ${_formatQty(summary.total)}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryERP,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (final locationId in widget.locationIds) ...[
            _buildLocationRow(item, locationId),
            const SizedBox(height: 8),
          ],
          Text(
            summary.complete
                ? 'Đã phân bổ đủ ${_formatQty(summary.allocated)}/'
                      '${_formatQty(summary.total)}'
                : 'Đã nhập ${_formatQty(summary.allocated)}/'
                      '${_formatQty(summary.total)}'
                      '${remaining > 0 ? ' • còn thiếu ${_formatQty(remaining)}' : ''}'
                      '${remaining < 0 ? ' • thừa ${_formatQty(-remaining)}' : ''}',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: summary.complete ? Colors.green[700] : Colors.red[600],
            ),
          ),
        ],
      ),
    );
  }

  /// 1 dòng vị trí: nhãn đường dẫn + ô nhập số lượng.
  Widget _buildLocationRow(SaleAssignInventory item, int locationId) {
    final key = ProductLookupSaleState.assignQuantityKey(
      item.inventoryId ?? 0,
      locationId,
    );
    return Row(
      children: [
        Expanded(
          child: Text(
            widget.locationLabel(locationId),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: AppColors.heading),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 110,
          child: TextField(
            key: ValueKey(key),
            controller: _controllers[key],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.next,
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 13),
            decoration: const InputDecoration(
              isDense: true,
              filled: true,
              fillColor: AppColors.backgroundLight,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              hintText: '0',
              hintStyle: TextStyle(color: AppColors.hintText, fontSize: 13),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide(color: AppColors.primaryERP, width: 1.2),
              ),
            ),
            onChanged: (_) => setState(() {}),
            onTap: () {
              final controller = _controllers[key];
              if (controller == null || controller.text.isEmpty) return;
              controller.selection = TextSelection(
                baseOffset: 0,
                extentOffset: controller.text.length,
              );
            },
          ),
        ),
      ],
    );
  }
}
