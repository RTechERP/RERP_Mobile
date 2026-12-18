import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rtc_erp/base/bloc/bloc_status.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
  import 'package:rtc_erp/base/widgets/qr_barcode_scanner_page.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/services/device/pda_helper.dart';
import 'package:rtc_erp/common/utils/dialog/dialog_service.dart';
import 'package:rtc_erp/common/utils/snack_bar_helper.dart' show SnackBarType;
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_location_list.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_location_progress_card.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_sheet_filter_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_sheet_item_card.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_sheet_item_detail_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_sheet_item_edit_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/widgets/sale_gdn_error_view.dart';

/// Tab hiển thị trong màn chi tiết đợt kiểm kê.
enum _SheetTab {
  /// Danh sách vị trí kiểm kê (vị trí kho / tủ Modula / ô Modula).
  locations,

  /// Danh sách sản phẩm của vị trí đang chọn.
  products,
}

/// Màn chi tiết phiếu kiểm kê: thông tin đợt kiểm kê + danh sách sản phẩm
/// đã kiểm kê.
///
/// Dữ liệu lấy từ API `GET /WarehouseInventoryCountSale/get-inventory-sheet?countId=X`.
class InventoryCheckSaleSheetScreen extends StatefulWidget {
  const InventoryCheckSaleSheetScreen({super.key, required this.countId});

  /// Id của đợt kiểm kê cần xem chi tiết.
  final int countId;

  @override
  State<InventoryCheckSaleSheetScreen> createState() =>
      _InventoryCheckSaleSheetScreenState();
}

class _InventoryCheckSaleSheetScreenState
    extends
        BaseState<
          InventoryCheckSaleSheetScreen,
          InventoryCheckSaleEvent,
          InventoryCheckSaleState,
          InventoryCheckSaleBloc
        > {
  /// Đang xem tab nào: vị trí hay sản phẩm.
  ///
  /// Mặc định hiển thị danh sách vị trí; chỉ khi người dùng chọn 1 vị trí
  /// mới chuyển sang tab sản phẩm của vị trí đó.
  _SheetTab _tab = _SheetTab.locations;

  /// Nhóm vị trí đang xem trong tab vị trí.
  InventoryLocationSaleGroup _locationGroup =
      InventoryLocationSaleGroup.productLocation;

  /// Người dùng đã chọn vị trí (hoặc "Tất cả") để xem sản phẩm hay chưa.
  bool _hasPickedLocation = false;

  /// Đang ở chế độ tìm kiếm: tiêu đề AppBar đổi thành ô nhập.
  bool _isSearching = false;

  /// Controller của ô nhập tìm kiếm trên AppBar.
  final TextEditingController _searchController = TextEditingController();

  /// Focus node của ô nhập tìm kiếm để tự mở bàn phím.
  final FocusNode _searchFocusNode = FocusNode();

  /// Từ khoá tìm kiếm vị trí (lọc cục bộ danh sách vị trí).
  String _locationKeyword = '';

  /// Subscription nhận mã quét từ phần cứng PDA ở tab sản phẩm.
  ///
  /// Màn là nguồn quét duy nhất: mỗi mã quét khớp sản phẩm sẽ fill mã/tên lên
  /// ô hiển thị, đánh dấu card đã quét (đưa lên đầu danh sách) và mở bottom
  /// sheet để người dùng tự nhập số lượng thực tế. Mã không khớp thì hiện
  /// thông báo lỗi.
  StreamSubscription<Map<String, dynamic>>? _scanSub;

  /// Ô nhập mã sản phẩm (người dùng gõ tay hoặc quét PDA điền vào).
  final TextEditingController _scanController = TextEditingController();

  /// Tên sản phẩm khớp với mã đang nhập — hiển thị dưới ô nhập (chỉ đọc).
  String? _scanProductName;

  /// Lượt quét gần nhất đã khớp mã đã nhập hay chưa (đổi icon sang màu xanh).
  bool _scanMatched = false;

  /// Tên vị trí đang lọc sản phẩm (null = không lọc theo vị trí).
  ///
  /// Lưu cục bộ vì một số lựa chọn không suy ra được tên từ API
  /// (vd. "Tất cả vị trí kho" là bộ lọc rỗng).
  String? _locationFilterLabel;

  /// Thiết bị hiện tại có phải PDA hay không (null = đang kiểm tra).
  ///
  /// PDA quét bằng nút trigger phần cứng nên không cần action quét QR bằng
  /// camera; máy Android thường / iOS mới hiện action này ở tab sản phẩm.
  bool? _isPda;

  @override
  void initState() {
    super.initState();
    bloc.add(InventoryCheckSaleEvent.fetchSheet(widget.countId));
    _checkPdaDevice();
  }

  /// Kiểm tra thiết bị 1 lần khi mở màn để quyết định có hiện action quét QR.
  Future<void> _checkPdaDevice() async {
    final isPda = await PdaHelper.isPdaDevice();
    if (!mounted) return;
    setState(() => _isPda = isPda);

    /// Người dùng có thể đã vào tab sản phẩm trước khi kiểm tra xong → bắt đầu
    /// nghe trigger PDA ngay sau khi biết đúng loại thiết bị.
    if (isPda && _tab == _SheetTab.products) _startScanListening();
  }

  @override
  void dispose() {
    _scanSub?.cancel();
    _scanController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  bool listenWhen(
    InventoryCheckSaleState previous,
    InventoryCheckSaleState current,
  ) {
    return previous.sheet != current.sheet ||
        previous.message != current.message ||
        previous.saveCountDetailsSuccess != current.saveCountDetailsSuccess ||
        previous.confirmCompleteSuccess != current.confirmCompleteSuccess ||
        previous.confirmCompleteError != current.confirmCompleteError;
  }

  @override
  void listener(BuildContext context, InventoryCheckSaleState state) {
    if (state.status == BaseStateStatus.failed &&
        (state.message ?? '').isNotEmpty) {
      context.showMessage(state.message!, type: SnackBarType.error);
      return;
    }

    // Lưu kết quả kiểm kê thành công → báo cho người dùng (phiếu đã được
    // tải lại trong bloc) và quay lại tab vị trí, vị trí đã chọn vẫn giữ.
    if (state.saveCountDetailsSuccess) {
      context.showMessage(
        'Cập nhật kết quả kiểm kê thành công',
        type: SnackBarType.success,
      );
      // Quay lại tab vị trí, vị trí đang chọn vẫn được giữ nguyên.
      _scanController.clear();
      _scanProductName = null;
      _scanMatched = false;
      _switchTab(_SheetTab.locations);
      return;
    }

    // Xác nhận hoàn thành / mở lại đợt kiểm kê thành công → tải lại phiếu để
    // cập nhật trạng thái hiển thị.
    if (state.confirmCompleteSuccess) {
      context.showMessage(
        state.confirmCompleteMessage ?? '',
        type: SnackBarType.success,
      );
      bloc.add(InventoryCheckSaleEvent.fetchSheet(widget.countId));
      return;
    }

    final confirmCompleteError = state.confirmCompleteError;
    if (confirmCompleteError != null && confirmCompleteError.isNotEmpty) {
      context.showMessage(confirmCompleteError, type: SnackBarType.error);
      return;
    }

    // Nhóm sản phẩm phụ thuộc kho của phiếu → tải lại khi biết kho.
    final warehouseId = state.sheet?.master?.warehouseId;
    if (warehouseId == null) return;
    if (warehouseId == state.productGroupsRtcWarehouseId) return;

    bloc.add(
      InventoryCheckSaleEvent.fetchProductGroupsRtc(
        warehouseId: warehouseId,
        warehouseType: warehouseId,
      ),
    );
  }

  @override
  Widget renderUI(BuildContext context) {
    return BaseScaffold(
      appBar: AppBarCommon(
        centerTitle: false,
        title: _isSearching
            ? _buildSearchField()
            : const Text('Chi tiết đợt kiểm kê'),
        onBackTap: () => context.pop(),
        actions: [
          /// Bộ lọc chỉ dùng cho tab sản phẩm; tab vị trí đã có ô tìm kiếm riêng.
          if (_tab == _SheetTab.products)
            BlocBuilder<InventoryCheckSaleBloc, InventoryCheckSaleState>(
              bloc: bloc,
              buildWhen: (prev, curr) =>
                  prev.sheetKeyword != curr.sheetKeyword ||
                  prev.sheetFilter != curr.sheetFilter ||
                  prev.sheetProductGroupId != curr.sheetProductGroupId,
              builder: (context, state) => IconButton(
                icon: Icon(
                  Icons.tune,
                  color: _hasFilter(state) ? AppColors.primaryERP : null,
                ),
                tooltip: 'Bộ lọc',
                onPressed: _showFilterSheet,
              ),
            ),
          IconButton(
            icon: Icon(
              _isSearching ? Icons.close : Icons.search,
              color: _isSearching ? AppColors.primaryERP : null,
            ),
            tooltip: 'Tìm kiếm',
            onPressed: _toggleSearch,
          ),

          /// Quét QR chỉ hiện ở tab sản phẩm trên máy thường (Android / iOS):
          /// PDA đã có nút trigger phần cứng để quét.
          if (_tab == _SheetTab.products && _isPda == false)
            IconButton(
              icon: const Icon(Icons.qr_code_scanner),
              tooltip: 'Quét QR sản phẩm',
              onPressed: _openQrScanner,
            ),
          const SizedBox(width: 4),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(52),
          child: _buildTabBar(),
        ),
      ),
      body: BlocBuilder<InventoryCheckSaleBloc, InventoryCheckSaleState>(
        bloc: bloc,
        buildWhen: (prev, curr) =>
            prev.sheet != curr.sheet ||
            prev.isLoadingSheet != curr.isLoadingSheet ||
            prev.locationFilter != curr.locationFilter ||
            prev.sheetKeyword != curr.sheetKeyword ||
            prev.sheetFilter != curr.sheetFilter ||
            prev.sheetProductGroupId != curr.sheetProductGroupId ||
            prev.stagedCountEdits != curr.stagedCountEdits ||
            prev.scannedItemKeys != curr.scannedItemKeys ||
            prev.scopedItemCount != curr.scopedItemCount ||
            prev.scopedDifferenceQuantity != curr.scopedDifferenceQuantity ||
            prev.filteredCountedCount != curr.filteredCountedCount ||
            prev.filteredCountedDifferenceCount !=
                curr.filteredCountedDifferenceCount,
        builder: (context, state) {
          if (_tab == _SheetTab.locations) {
            return _buildLocationsTab(context, state);
          }

          // Chưa chọn vị trí nào → nhắc người dùng chọn vị trí trước.
          if (!_hasPickedLocation) {
            return _buildNoLocationSelected(context);
          }

          if (state.isLoadingSheet) {
            return const Center(child: CircularProgressIndicator());
          }

          final sheet = state.sheet;
          if (sheet == null) {
            return SaleGdnErrorView(
              message: 'Không tải được dữ liệu phiếu kiểm kê',
              onRetry: () =>
                  bloc.add(InventoryCheckSaleEvent.fetchSheet(widget.countId)),
            );
          }

          return Column(
            children: [Expanded(child: _buildContent(context, state, sheet))],
          );
        },
      ),
      floatingActionButton: null,
    );
  }

  /// Bật/tắt chế độ tìm kiếm (tiêu đề AppBar ↔ ô nhập).
  void _toggleSearch() {
    if (_isSearching) {
      setState(() => _isSearching = false);
      _searchController.clear();
      // Xoá từ khoá theo tab đang mở để không ảnh hưởng tab còn lại.
      if (_tab == _SheetTab.locations) {
        _applyLocationKeyword('');
      } else {
        bloc.add(const InventoryCheckSaleEvent.searchSheet(''));
      }
      return;
    }

    setState(() => _isSearching = true);
    // Mở bàn phím ngay sau khi ô nhập được dựng.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _searchFocusNode.requestFocus();
    });
  }

  /// Ô nhập tìm kiếm thay cho tiêu đề AppBar.
  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      focusNode: _searchFocusNode,
      autofocus: true,
      textInputAction: TextInputAction.search,
      onChanged: _onSearchChanged,
      onSubmitted: (_) => _searchController.clear(),
      style: const TextStyle(fontSize: 15),
      decoration: InputDecoration(
        isDense: true,
        hintText: _tab == _SheetTab.locations
            ? 'Tìm vị trí theo tên / mã'
            : 'Tìm sản phẩm theo mã / tên',
        hintStyle: const TextStyle(fontSize: 14, color: AppColors.gray),
        prefixIcon: const Icon(Icons.search, size: 18, color: AppColors.gray),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 34,
          minHeight: 34,
        ),
        filled: true,
        fillColor: AppColors.backgroundLight,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 10,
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
            color: AppColors.secondaryERP,
            width: 1.4,
          ),
        ),
      ),
    );
  }

  /// Xử lý nhập từ khoá → lọc theo tab đang mở.
  ///
  /// - Tab vị trí → lọc cục bộ danh sách vị trí.
  /// - Tab sản phẩm → lọc danh sách sản phẩm trong phiếu.
  void _onSearchChanged(String value) {
    if (_tab == _SheetTab.locations) {
      _applyLocationKeyword(value);
      return;
    }
    bloc.add(InventoryCheckSaleEvent.searchSheet(value));
  }

  /// Áp dụng từ khoá lọc danh sách vị trí.
  void _applyLocationKeyword(String value) {
    final keyword = value.trim();
    if (keyword == _locationKeyword) return;
    setState(() => _locationKeyword = keyword);
  }

  /// Thanh chuyển tab: Vị trí / Sản phẩm.
  Widget _buildTabBar() {
    return Container(
      height: 52,
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.borderColor)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _SheetTabButton(
              label: 'Vị trí',
              icon: Icons.place_outlined,
              isActive: _tab == _SheetTab.locations,
              onTap: () => _switchTab(_SheetTab.locations),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _SheetTabButton(
              label: 'Sản phẩm',
              icon: Icons.inventory_2_outlined,
              isActive: _tab == _SheetTab.products,
              onTap: () => _switchTab(_SheetTab.products),
            ),
          ),
        ],
      ),
    );
  }

  /// Nội dung khi vào tab sản phẩm mà chưa chọn vị trí nào.
  Widget _buildNoLocationSelected(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.place_outlined,
              size: 46,
              color: AppColors.gray.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 14),
            const Text(
              'Chưa chọn vị trí kiểm kê',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
                color: AppColors.enableText,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Vui lòng chọn vị trí ở tab "Vị trí" để xem danh sách sản phẩm',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.5, color: AppColors.gray),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: () => _switchTab(_SheetTab.locations),
              icon: const Icon(Icons.arrow_back, size: 16),
              label: const Text('Chọn vị trí'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryERP,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Nội dung tab vị trí: card nhóm vị trí + danh sách vị trí.
  Widget _buildLocationsTab(
    BuildContext context,
    InventoryCheckSaleState state,
  ) {
    final groups = state.sheetLocationGroups;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        /// ===== CARD NHÓM VỊ TRÍ =====
        InventoryCheckSaleLocationProgressCard(
          counts: state.locationCounts,
          activeGroup: _locationGroup,
          onSelectGroup: _handleLocationGroupSelected,
        ),

        /// ===== DANH SÁCH VỊ TRÍ =====
        Expanded(
          child: InventoryCheckSaleLocationList(
            groups: groups,
            group: _locationGroup,
            selectedLocation: state.locationFilter,
            keyword: _locationKeyword,
            allTotal: state.locationCounts.warehouse,
            allCounted: state.locationCounts.warehouseCounted,
            onSelectLocation: _handleLocationSelected,
          ),
        ),
      ],
    );
  }

  /// Xử lý bấm 1 trong 2 ô của card "Vị trí sản phẩm".
  ///
  /// - Ô "Chưa có vị trí" → nhảy sang tab sản phẩm, lọc sản phẩm chưa có vị trí.
  /// - Ô "Có vị trí" → chỉ đổi danh sách vị trí bên dưới, không nhảy tab.
  ///   Người dùng bấm 1 vị trí cụ thể mới lọc sản phẩm.
  void _handleLocationGroupSelected(InventoryLocationSaleGroup group) {
    bloc.add(InventoryCheckSaleEvent.selectLocationScope(group));

    if (group == InventoryLocationSaleGroup.noLocation) {
      setState(() {
        _locationGroup = group;
        _hasPickedLocation = true;
        _locationFilterLabel = 'Chưa có vị trí';
      });
      _switchTab(_SheetTab.products);
      return;
    }

    setState(() {
      _locationGroup = group;
      _hasPickedLocation = false;
      _locationFilterLabel = null;
    });
  }

  /// Chọn 1 vị trí → lọc sản phẩm theo vị trí đó rồi chuyển tab.
  ///
  /// [name] = `null` → bỏ lọc vị trí, xem toàn bộ sản phẩm.
  void _handleLocationSelected(String? name) {
    bloc.add(InventoryCheckSaleEvent.selectLocation(name));
    setState(() {
      _hasPickedLocation = true;
      _locationFilterLabel = switch (name) {
        null => 'Tất cả vị trí',
        kAnyLocationFilter => 'Tất cả vị trí có sản phẩm',
        kNoLocationFilter => 'Chưa có vị trí',
        _ => name,
      };
    });
    _switchTab(_SheetTab.products);
  }

  /// Chuyển tab hiển thị.
  void _switchTab(_SheetTab tab) {
    if (_tab == tab) return;

    // Đang tìm kiếm thì xoá từ khoá vì 2 tab lọc theo 2 tiêu chí khác nhau.
    if (_isSearching) {
      _searchController.clear();
      if (_tab == _SheetTab.locations) _applyLocationKeyword('');
      if (tab == _SheetTab.products) {
        bloc.add(const InventoryCheckSaleEvent.searchSheet(''));
      }
    }

    setState(() => _tab = tab);

    // Vào tab sản phẩm: bắt đầu nghe mã quét từ phần cứng PDA. Bộ lọc
    // trạng thái mặc định là "Chưa kiểm" (đặt sẵn khi tải phiếu) và giữ
    // nguyên lựa chọn của người dùng nếu đã đổi.
    if (tab == _SheetTab.products) {
      _startScanListening();
      return;
    }

    // Rời khỏi tab sản phẩm → ngừng nghe quét và đóng bottom sheet đang mở
    // (lưu nháp trước). Số liệu tiến độ theo vị trí không cần gọi lại API vì
    // đã được cập nhật từ dữ liệu server + nháp trong phiếu.
    _stopScanListening();
  }

  /// Nội dung màn: header thông tin đợt + thanh tìm kiếm + danh sách sản phẩm.
  Widget _buildContent(
    BuildContext context,
    InventoryCheckSaleState state,
    InventoryCountSaleSheet sheet,
  ) {
    final items = state.visibleSheetItems;

    return CustomScrollView(
      slivers: [
        /// ===== THANH VỊ TRÍ ĐANG LỌC =====
        SliverToBoxAdapter(
          child: _SelectedLocationBar(
            locationName: _selectedLocationName(),
            onClear: _clearLocationFilter,
          ),
        ),

        /// ===== Ô SẢN PHẨM VỪA QUÉT (mã / tên) =====
        SliverToBoxAdapter(
          child: _ScanField(
            controller: _scanController,
            productName: _scanProductName,
            isMatched: _scanMatched,
            onChanged: _handleScanCodeChanged,
          ),
        ),

        /// ===== NÚT XÁC NHẬN ĐÃ KIỂM VỊ TRÍ =====
        SliverToBoxAdapter(
          child: _ConfirmLocationButton(
            stagedCount: state.stagedCountEdits.length,
            onPressed: () => _handleConfirmLocation(),
          ),
        ),

        /// ===== TIÊU ĐỀ DANH SÁCH SẢN PHẨM =====
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: Row(
              children: [
                const Icon(
                  Icons.inventory_2_outlined,
                  size: 16,
                  color: AppColors.secondaryERP,
                ),
                const SizedBox(width: 6),
                Text(
                  _sheetTitle(state),
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.enableText,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  _sheetCountLabel(state),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray,
                  ),
                ),
                const Spacer(),
                if (_sheetFilterLabel(state) != null) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: _sheetFilterColor(state).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _sheetFilterColor(state).withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.filter_alt,
                          size: 11,
                          color: _sheetFilterColor(state),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _sheetFilterLabel(state)!,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: _sheetFilterColor(state),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        /// ===== DANH SÁCH SẢN PHẨM =====
        if (items.isEmpty)
          SliverToBoxAdapter(child: const _EmptyItems())
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            sliver: SliverList.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = items[index];
                return InventoryCountSaleSheetItemCard(
                  item: item,
                  index: index + 1,
                  stagedQuantity:
                      state.stagedCountEdits[item.stagedKey]?.quantityActual,
                  isScanned: state.isScanned(item),
                  onTap: () => _handleItemTap(item),
                );
              },
            ),
          ),
      ],
    );
  }

  /// Xác nhận đã kiểm vị trí → gửi toàn bộ kết quả đã nhập lên server.
  ///
  /// Gửi tất cả các dòng đang chờ lưu trong phiếu (nháp), không phụ thuộc
  /// đang xem vị trí / bộ lọc nào.
  Future<void> _handleConfirmLocation() async {
    final staged = bloc.state.stagedCountEdits.values.toList();
    if (staged.isEmpty) {
      context.showMessage(
        'Chưa có sản phẩm nào được cập nhật',
        type: SnackBarType.info,
      );
      return;
    }

    final confirmed = await DialogService.showConfirmInventoryCountLocation(
      context: context,
      countCode: bloc.state.sheet?.master?.code ?? '',
      stagedCount: staged.length,
    );
    if (!mounted || !confirmed) return;

    bloc.add(
      InventoryCheckSaleEvent.saveCountDetails(
        countId: widget.countId,
        changedItems: staged.map((edit) => edit.toJson()).toList(),
      ),
    );
  }

  /// Xử lý khi bấm vào card một dòng sản phẩm.
  ///
  /// - Đợt kiểm kê đã hoàn thành → mở sheet chi tiết thông tin.
  /// - Đợt kiểm kê đang thực hiện → mở sheet nhập số lượng thực tế + ghi chú
  ///   để cập nhật kết quả kiểm kê.
  void _handleItemTap(InventoryCountSaleSheetItem item) {
    final isComplete = bloc.state.sheet?.master?.isComplete ?? false;
    if (isComplete) {
      InventoryCheckSaleSheetItemDetailSheet.show(context, item);
      return;
    }
    _openEditItemSheet(item);
  }

  /// Mở bottom sheet nhập số lượng thực tế + ghi chú rồi lưu vào nháp.
  ///
  /// Nháp chỉ được gửi lên server khi người dùng bấm nút
  /// "Xác nhận đã kiểm vị trí".
  Future<void> _openEditItemSheet(InventoryCountSaleSheetItem item) async {
    final result = await _openItemSheet(item);
    if (!mounted || result == null) return;

    _stageCountEdit(item, result);

    context.showMessage(
      'Đã cập nhật số lượng thực tế — bấm "Xác nhận đã kiểm vị trí" để lưu',
      type: SnackBarType.success,
    );
  }

  /// Mở bottom sheet nhập số lượng cho một sản phẩm.
  ///
  /// Dùng cho cả 2 luồng: bấm vào card để chỉnh sửa tay và quét mã xong (để
  /// người dùng tự nhập số lượng, không tự cộng). Trả về kết quả nhập của
  /// bottom sheet (null = người dùng huỷ).
  Future<InventoryCountSaleItemEditResult?> _openItemSheet(
    InventoryCountSaleSheetItem item,
  ) async {
    /// Quét liên tiếp khi sheet đang mở → bỏ qua lượt mới thay vì mở chồng.
    if (_isItemSheetOpen) return null;
    _isItemSheetOpen = true;

    final staged = bloc.state.stagedCountEdits[item.stagedKey];

    try {
      return await InventoryCheckSaleSheetItemEditSheet.show(
        context,
        item,
        stagedQuantity: staged?.quantityActual,
        stagedNote: staged?.note,
      );
    } finally {
      _isItemSheetOpen = false;
    }
  }

  /// Lưu kết quả kiểm kê của 1 sản phẩm vào nháp trong phiếu.
  ///
  /// Nháp chỉ được gửi lên server khi người dùng bấm "Xác nhận đã kiểm vị trí".
  void _stageCountEdit(
    InventoryCountSaleSheetItem item,
    InventoryCountSaleItemEditResult result,
  ) {
    final productSaleId = item.productSaleId;
    if (productSaleId == null) return;

    bloc.add(
      InventoryCheckSaleEvent.stageCountDetail(
        InventoryCountSaleStagedEdit(
          rowKey: item.stagedKey,
          itemId: item.id ?? 0,
          productSaleId: productSaleId,
          quantityActual: result.quantityActual,
          note: result.note,
        ),
      ),
    );
  }

  // ==========================================================================
  // QUÉT MÃ TỪ PHẦN CỨNG PDA (tab sản phẩm)
  // ==========================================================================

  /// Bắt đầu nghe mã quét từ phần cứng PDA.
  ///
  /// Màn là nguồn quét duy nhất ở tab sản phẩm: mỗi mã quét khớp sản phẩm sẽ
  /// fill mã/tên lên ô 2 dòng và cộng thẳng vào card, không mở bottom sheet.
  void _startScanListening() {
    if (_scanSub != null) return;

    /// Máy thường (Android / iOS) không có đầu đọc phần cứng: không đăng ký
    /// EventChannel để tránh lỗi thiếu plugin, và đã có action quét QR camera.
    if (_isPda != true) return;
    _scanSub = PdaHelper.scanStream.listen(_handleScanEvent);
  }

  /// Ngừng nghe mã quét khi rời tab sản phẩm.
  void _stopScanListening() {
    _scanSub?.cancel();
    _scanSub = null;
  }

  /// Nhận sự kiện quét từ phần cứng PDA.
  void _handleScanEvent(Map<String, dynamic> event) {
    if (!mounted) return;

    // Sự kiện bấm nút quét native — mã quét sẽ đến ở event tiếp theo.
    if (event.containsKey('keyEvent')) return;

    final code = event['code']?.toString().trim();
    if (code == null || code.isEmpty) return;

    _handleScannedCode(code);
  }

  /// Đang mở bottom sheet cập nhật số lượng hay không (chặn mở chồng khi quét
  /// liên tiếp lúc sheet đang hiển thị).
  bool _isItemSheetOpen = false;

  /// Xử lý mã vừa quét ở tab sản phẩm.
  ///
  /// Người dùng không cần nhập mã: mã QR quét được tự fill lên ô mã và tên
  /// sản phẩm tương ứng, đồng thời:
  /// - đánh dấu card là đã quét và đưa lên đầu danh sách,
  /// - mở bottom sheet để người dùng tự nhập số lượng thực tế (không tự cộng).
  Future<void> _handleScannedCode(String code) async {
    final target = _findItemByCode(code);
    if (target == null) {
      context.showMessage(
        'Mã "$code" không khớp sản phẩm nào trong danh sách',
        type: SnackBarType.error,
      );
      return;
    }

    // Fill đúng 2 chỗ: mã sản phẩm (dòng trên) và tên sản phẩm (dòng dưới),
    // lấy theo dữ liệu danh mục của sản phẩm khớp mã QR vừa quét.
    final productCode = (target.productCode ?? code).trim();
    setState(() {
      _scanProductName = target.productName;
      _scanMatched = true;
    });
    _scanController.value = TextEditingValue(
      text: productCode,
      selection: TextSelection.collapsed(offset: productCode.length),
    );

    bloc.add(InventoryCheckSaleEvent.countScannedItem(target));

    // Mở sheet để nhập số lượng thực tế cho sản phẩm vừa quét.
    await _openEditItemSheet(target);
  }

  /// Mở trang quét QR bằng camera để lấy mã sản phẩm (máy Android / iOS).
  ///
  /// Mã quét được xử lý y như mã từ trigger PDA: cùng đi qua
  /// [_handleScannedCode] nên kết quả cộng nháp / đưa card lên đầu giống hệt.
  Future<void> _openQrScanner() async {
    final code = await QrBarcodeScannerPage.open(
      context,
      scanMode: ScanMode.all,
      title: 'Quét mã sản phẩm',
    );
    if (!mounted || code == null || code.trim().isEmpty) return;
    _handleScannedCode(code);
  }

  /// Xử lý khi mã sản phẩm trong ô nhập thay đổi.
  ///
  /// Không tự điền tên khi gõ tay: tên chỉ hiện sau khi quét. Sửa mã thì xoá
  /// tên + tắt icon xanh để tránh hiển thị kết quả không còn đúng.
  void _handleScanCodeChanged(String value) {
    if (_scanProductName == null && !_scanMatched) return;
    setState(() {
      _scanProductName = null;
      _scanMatched = false;
    });
  }

  /// Tìm dòng sản phẩm trong danh sách đang xem khớp mã vừa quét.
  ///
  /// Không tìm thấy trả về `null` — người dùng có thể đang lọc theo vị trí
  /// nên sản phẩm cần kiểm không nằm trong danh sách hiện tại.
  InventoryCountSaleSheetItem? _findItemByCode(String code) {
    final target = code.trim().toLowerCase();

    for (final item in bloc.state.visibleSheetItems) {
      if (_matchesItemCode(item, target)) return item;
    }
    return null;
  }

  /// Mã vừa quét có khớp sản phẩm hay không.
  ///
  /// So khớp chính xác với các mã nhận diện của sản phẩm: mã sản phẩm,
  /// mã nội bộ và mã QR.
  bool _matchesItemCode(InventoryCountSaleSheetItem item, String code) {
    final target = code.trim().toLowerCase();
    if (target.isEmpty) return false;

    return _equalsCode(item.productCode, target) ||
        _equalsCode(item.productCodeRtc, target) ||
        _equalsCode(item.qCode, target);
  }

  /// So khớp chính xác một mã trong sản phẩm với mã vừa quét.
  static bool _equalsCode(String? value, String code) {
    return (value ?? '').trim().toLowerCase() == code;
  }

  /// Đang có bộ lọc đang áp dụng hay không.
  bool _hasFilter(InventoryCheckSaleState state) =>
      state.sheetKeyword.isNotEmpty ||
      state.sheetProductGroupId != null ||
      (state.sheetFilter != null &&
          state.sheetFilter != InventoryCheckSaleSheetFilter.all);

  /// Bỏ lọc theo vị trí → xem lại toàn bộ sản phẩm của đợt.
  void _clearLocationFilter() {
    bloc.add(InventoryCheckSaleEvent.clearLocationFilter());
    setState(() {
      _hasPickedLocation = true;
      _locationFilterLabel = null;
    });
    _switchTab(_SheetTab.products);
  }

  /// Tên vị trí đang được chọn để lọc (null = không lọc theo vị trí).
  String? _selectedLocationName() => _locationFilterLabel;

  /// Nhãn bộ lọc trạng thái kiểm kê đang áp dụng (null = không lọc trạng thái).
  ///
  /// Hiển thị trên tiêu đề danh sách sản phẩm để người dùng biết đang xem
  /// phần nào — ví dụ sau khi bấm ô "Chưa có" thì lọc "Chưa kiểm".
  String? _sheetFilterLabel(InventoryCheckSaleState state) {
    return switch (state.sheetFilter) {
      null => null,
      InventoryCheckSaleSheetFilter.all => 'Tất cả',
      InventoryCheckSaleSheetFilter.counted => 'Đã kiểm',
      InventoryCheckSaleSheetFilter.notCounted => 'Chưa kiểm',
      InventoryCheckSaleSheetFilter.difference => 'Chênh lệch',
    };
  }

  /// Màu của chip bộ lọc trạng thái — theo đúng nghĩa của trạng thái:
  /// đã kiểm (xanh), chưa kiểm (vàng), chênh lệch (đỏ), tất cả (xám).
  Color _sheetFilterColor(InventoryCheckSaleState state) {
    return switch (state.sheetFilter) {
      InventoryCheckSaleSheetFilter.counted => AppColors.stateSuccessColor,
      InventoryCheckSaleSheetFilter.notCounted => AppColors.stateWarningColor,
      InventoryCheckSaleSheetFilter.difference => AppColors.stateErrorColor,
      _ => AppColors.gray,
    };
  }

  /// Tiêu đề danh sách sản phẩm theo bộ lọc trạng thái đang áp dụng.
  ///
  /// `null` (không lọc trạng thái) và "Tất cả" đều hiển thị "Sản phẩm" — trạng
  /// thái đang áp dụng đã hiện ở chip bộ lọc cạnh bên.
  String _sheetTitle(InventoryCheckSaleState state) {
    return switch (state.sheetFilter) {
      null => 'Sản phẩm',
      InventoryCheckSaleSheetFilter.all => 'Sản phẩm',
      InventoryCheckSaleSheetFilter.counted => 'Sản phẩm đã kiểm',
      InventoryCheckSaleSheetFilter.notCounted => 'Sản phẩm chưa kiểm',
      InventoryCheckSaleSheetFilter.difference => 'Sản phẩm chênh lệch',
    };
  }

  /// Số liệu hiển thị cạnh tiêu đề danh sách sản phẩm.
  ///
  /// - "Tất cả" → tổng số sản phẩm trong phạm vi (vd "26").
  /// - "Đã kiểm" / "Chưa kiểm" → số đã kiểm / tổng của nhóm đang lọc
  ///   (vd "6/6", "0/20").
  /// - "Chênh lệch" → số dòng đã đối chiếu / tổng lượng chênh lệch
  ///   (vd "0/8").
  String _sheetCountLabel(InventoryCheckSaleState state) {
    switch (state.sheetFilter) {
      case null:
      case InventoryCheckSaleSheetFilter.all:
        return '(${state.scopedItemCount})';
      case InventoryCheckSaleSheetFilter.counted:
      case InventoryCheckSaleSheetFilter.notCounted:
        return '(${state.filteredCountedCount}/${state.visibleSheetItems.length})';
      case InventoryCheckSaleSheetFilter.difference:
        final total = _formatQty(state.scopedDifferenceQuantity);
        return '(${state.filteredCountedDifferenceCount}/$total)';
    }
  }

  /// Format số lượng — bỏ phần thập phân `,00` nếu là số nguyên.
  static String _formatQty(num? value) {
    if (value == null) return '0';
    if (value == value.roundToDouble()) return value.toStringAsFixed(0);
    return value.toStringAsFixed(2);
  }

  /// Mở bottom sheet bộ lọc sản phẩm (trạng thái, nhóm SP).
  void _showFilterSheet() {
    final state = bloc.state;
    InventoryCheckSaleSheetFilterSheet.show(
      context,
      initialFilter: state.sheetFilter ?? InventoryCheckSaleSheetFilter.all,
      productGroups: state.productGroupsRtc,
      initialProductGroupId: state.sheetProductGroupId,
      filterCounts: state.scopedFilterCounts,
      onApply:
          ({
            required InventoryCheckSaleSheetFilter? filter,
            required int? productGroupId,
          }) {
            bloc.add(InventoryCheckSaleEvent.filterSheet(filter));
            bloc.add(
              InventoryCheckSaleEvent.filterSheetProductGroup(productGroupId),
            );
          },
    );
  }
}

/// Header gradient: mã đợt, tên đợt và trạng thái.
///
/// Số liệu tổng hợp nằm ở bảng báo cáo bên dưới nên không lặp lại ở đây.
/// Thanh hiển thị vị trí đang lọc sản phẩm, kèm nút quay lại danh sách vị trí.
class _SelectedLocationBar extends StatelessWidget {
  const _SelectedLocationBar({
    required this.locationName,
    required this.onClear,
  });

  /// Tên vị trí đang lọc (null = không lọc theo vị trí).
  final String? locationName;

  /// Callback bỏ lọc theo vị trí.
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final name = locationName;
    if (name == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.fromLTRB(12, 9, 6, 9),
      decoration: BoxDecoration(
        color: AppColors.secondaryERP.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.secondaryERP.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.place, size: 15, color: AppColors.secondaryERP),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Vị trí đang kiểm',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gray,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.secondaryERP,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onClear,
            icon: const Icon(
              Icons.close,
              size: 16,
              color: AppColors.secondaryERP,
            ),
            tooltip: 'Bỏ lọc vị trí',
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }
}

/// Ô hiển thị mã + tên sản phẩm vừa quét (2 dòng, dòng tên chỉ đọc).
///
/// Người dùng không cần nhập: mã QR quét được tự fill lên dòng mã, tên sản
/// phẩm tương ứng hiện ở dòng dưới và icon chuyển màu xanh lá khi khớp.
class _ScanField extends StatelessWidget {
  const _ScanField({
    required this.controller,
    required this.productName,
    required this.isMatched,
    required this.onChanged,
  });

  /// Controller của ô nhập mã sản phẩm.
  final TextEditingController controller;

  /// Tên sản phẩm khớp với mã đang nhập (null = chưa khớp).
  final String? productName;

  /// Lượt quét gần nhất đã khớp mã đã nhập → icon chuyển màu xanh lá.
  final bool isMatched;

  /// Callback khi mã sản phẩm thay đổi.
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final name = (productName ?? '').trim();

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          /// ===== DÒNG NHẬP MÃ SẢN PHẨM =====
          TextField(
            controller: controller,
            onChanged: onChanged,
            textInputAction: TextInputAction.done,
            style: const TextStyle(fontSize: 13, color: AppColors.enableText),
            decoration: InputDecoration(
              isDense: true,
              hintText: 'Mã sản phẩm',
              hintStyle: const TextStyle(fontSize: 12.5, color: AppColors.gray),
              prefixIcon: Icon(
                isMatched ? Icons.check_circle : Icons.qr_code_scanner,
                size: 16,
                color: isMatched ? AppColors.stateSuccessColor : AppColors.gray,
              ),
              prefixIconConstraints: const BoxConstraints(
                minWidth: 32,
                minHeight: 32,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 12,
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ),

          /// ===== TÊN SẢN PHẨM (tự điền, chỉ đọc) =====
          Container(
            padding: const EdgeInsets.fromLTRB(0, 8, 10, 10),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.borderColor)),
            ),
            child: Row(
              children: [
                // Cùng bề rộng + cỡ icon với ô mã để 2 dòng thẳng hàng.
                SizedBox(
                  width: 32,
                  child: Icon(
                    name.isEmpty
                        ? Icons.inventory_2_outlined
                        : Icons.check_circle,
                    size: 16,
                    color: isMatched
                        ? AppColors.stateSuccessColor
                        : AppColors.gray,
                  ),
                ),
                const SizedBox(width: 2),
                Expanded(
                  child: Text(
                    name.isEmpty ? 'Tên sản phẩm' : name,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: name.isEmpty
                          ? FontWeight.w400
                          : FontWeight.w700,
                      color: name.isEmpty
                          ? AppColors.gray
                          : AppColors.enableText,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Nút chuyển tab Vị trí / Sản phẩm.
class _SheetTabButton extends StatelessWidget {
  const _SheetTabButton({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  /// Nhãn tab.
  final String label;

  /// Icon tab.
  final IconData icon;

  /// Tab đang active.
  final bool isActive;

  /// Callback khi bấm tab.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.primaryERP.withValues(alpha: 0.1)
                : AppColors.backgroundLight,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isActive
                  ? AppColors.primaryERP.withValues(alpha: 0.4)
                  : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 15,
                color: isActive ? AppColors.primaryERP : AppColors.gray,
              ),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: isActive ? AppColors.primaryERP : AppColors.gray,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Nút "Xác nhận đã kiểm vị trí" — gửi toàn bộ kết quả đã nhập lên server.
///
/// Hiển thị số dòng đang chờ lưu để người dùng biết còn bao nhiêu sản
/// phẩm chưa được gửi đi.
class _ConfirmLocationButton extends StatelessWidget {
  const _ConfirmLocationButton({
    required this.stagedCount,
    required this.onPressed,
  });

  /// Số dòng sản phẩm đã nhập nhưng chưa lưu lên server.
  final int stagedCount;

  /// Callback khi bấm nút.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: const Icon(
          Icons.verified_outlined,
          size: 18,
          color: Colors.white,
        ),
        label: Text(
          stagedCount > 0
              ? 'Xác nhận đã kiểm vị trí ($stagedCount)'
              : 'Xác nhận đã kiểm vị trí',
          style: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.stateSuccessColor,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

/// Trạng thái rỗng khi phiếu không có sản phẩm nào.
class _EmptyItems extends StatelessWidget {
  const _EmptyItems();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 40, 16, 40),
      child: Column(
        children: [
          const Icon(
            Icons.inventory_2_outlined,
            size: 46,
            color: AppColors.gray,
          ),
          const SizedBox(height: 12),
          const Text(
            'Chưa có sản phẩm nào trong phiếu kiểm kê',
            style: TextStyle(color: AppColors.gray, fontSize: 13),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
