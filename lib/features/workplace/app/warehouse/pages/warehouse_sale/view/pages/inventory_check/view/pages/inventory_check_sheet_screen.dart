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
import 'package:rtc_erp/common/helpers/location_code_helper.dart';
import 'package:rtc_erp/common/services/device/pda_helper.dart';
import 'package:rtc_erp/common/utils/dialog/base_dialog/base_dialog.dart';
import 'package:rtc_erp/common/utils/dialog/dialog_service.dart';
import 'package:rtc_erp/common/utils/navigation/navigation_utils.dart';
import 'package:rtc_erp/common/utils/snack_bar_helper.dart' show SnackBarType;
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_location_list.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_location_picker_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_location_code_resolver.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_location_progress_card.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_product_group_list.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_sheet_filter_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_sheet_item_card.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_sheet_item_detail_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_sheet_item_edit_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_summary_row.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/widgets/sale_gdn_error_view.dart';

/// Tab hiển thị trong màn chi tiết đợt kiểm kê.
///
/// Flow đi theo thứ tự: chọn nhóm sản phẩm → chọn vị trí của nhóm đó → xem
/// sản phẩm của vị trí đã chọn.
enum _SheetTab {
  /// Danh sách nhóm sản phẩm của phiếu (bước 1).
  productGroups,

  /// Danh sách vị trí thuộc nhóm sản phẩm đang chọn (bước 2).
  locations,

  /// Danh sách sản phẩm của vị trí đang chọn (bước 3).
  products,
}

/// Tham số điều hướng sang màn chi tiết đợt kiểm kê.
///
/// Truyền qua `GoRoute.extra` thay cho id trần: [productGroupId] cho phép màn
/// chi tiết dựng đúng giao diện 2 tab / 3 tab ngay từ frame đầu tiên.
class InventoryCheckSaleSheetArgs {
  const InventoryCheckSaleSheetArgs({
    required this.countId,
    this.productGroupId,
  });

  /// Id đợt kiểm kê cần xem chi tiết.
  final int countId;

  /// Nhóm sản phẩm của đợt (null = kiểm kê tất cả nhóm).
  final int? productGroupId;
}

/// Màn chi tiết phiếu kiểm kê: thông tin đợt kiểm kê + danh sách sản phẩm
/// đã kiểm kê.
///
/// Dữ liệu lấy từ API `GET /WarehouseInventoryCountSale/get-inventory-sheet?countId=X`.
class InventoryCheckSaleSheetScreen extends StatefulWidget {
  const InventoryCheckSaleSheetScreen({
    super.key,
    required this.countId,
    this.productGroupId,
  });

  /// Id của đợt kiểm kê cần xem chi tiết.
  final int countId;

  /// Nhóm sản phẩm của đợt kiểm kê lấy từ card danh sách.
  ///
  /// Có giá trị → màn hình dựng ngay giao diện 2 tab "Vị trí - Sản phẩm" thay vì
  /// hiện 3 tab rồi mới rút gọn sau khi API phiếu trả về. `null` = kiểm kê tất
  /// cả nhóm → giữ flow 3 tab.
  final int? productGroupId;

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
  /// Đang xem tab nào: nhóm sản phẩm / vị trí / sản phẩm.
  ///
  /// Mặc định mở tab nhóm sản phẩm vì flow bắt đầu bằng việc chọn nhóm; chỉ
  /// khi chọn nhóm mới sang được tab vị trí, và chọn vị trí mới sang tab sản
  /// phẩm.
  _SheetTab _tab = _SheetTab.productGroups;

  /// Người dùng đã chọn nhóm sản phẩm hay chưa.
  ///
  /// Giữ cục bộ để tab vị trí phản hồi ngay khi bấm nhóm, không phải chờ bloc
  /// emit state mới.
  bool _hasPickedProductGroup = false;

  /// Phiếu chỉ có đúng 1 nhóm sản phẩm hay chưa biết.
  ///
  /// Khi phiếu chỉ có 1 nhóm thì bước chọn nhóm là thừa: màn hình rút gọn còn
  /// 2 tab "Vị trí - Sản phẩm" và tự chọn sẵn nhóm đó. Có nhiều nhóm thì giữ
  /// nguyên flow 3 tab.
  bool _singleProductGroup = false;

  /// Đã đồng bộ trạng thái rút gọn tab từ dữ liệu phiếu hay chưa (chạy 1 lần).
  bool _tabModeSynced = false;

  /// Người dùng đã chọn vị trí (hoặc "Tất cả") để xem sản phẩm hay chưa.
  bool _hasPickedLocation = false;

  /// Đang ở chế độ tìm kiếm: tiêu đề AppBar đổi thành ô nhập.
  bool _isSearching = false;

  /// Controller của ô nhập tìm kiếm trên AppBar.
  final TextEditingController _searchController = TextEditingController();

  /// Focus node của ô nhập tìm kiếm để tự mở bàn phím.
  final FocusNode _searchFocusNode = FocusNode();

  /// Từ khoá tìm kiếm nhóm sản phẩm (lọc cục bộ danh sách nhóm).
  String _productGroupKeyword = '';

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
  ///
  /// Controller tự tô màu để phân biệt mã sản phẩm (màu nhấn) với mã nội bộ
  /// (xám) khi cả hai cùng nằm trên một dòng.
  final _ScanCodeController _scanController = _ScanCodeController();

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
    // Biết trước nhóm sản phẩm từ card danh sách → dựng thẳng giao diện 2 tab,
    // tránh chớp sang 3 tab rồi mới rút gọn khi API phiếu trả về.
    if (widget.productGroupId != null) {
      _singleProductGroup = true;
      _hasPickedProductGroup = true;
      _tab = _SheetTab.locations;
      _tabModeSynced = true;
    }
    bloc.add(InventoryCheckSaleEvent.fetchSheet(widget.countId));
    // Lọc theo nhóm ngay khi biết trước; fetchSheet chạy trước nên sẽ không bị
    // reset bởi lần emit khởi tạo của nó.
    if (widget.productGroupId != null) {
      bloc.add(
        InventoryCheckSaleEvent.filterSheetProductGroup(widget.productGroupId),
      );
    }
    _checkPdaDevice();
  }

  /// Kiểm tra thiết bị 1 lần khi mở màn để quyết định có hiện action quét QR.
  Future<void> _checkPdaDevice() async {
    final isPda = await PdaHelper.isPdaDevice();
    if (!mounted) return;
    setState(() => _isPda = isPda);

    /// Người dùng có thể đã vào tab sản phẩm trước khi kiểm tra xong → bắt đầu
    /// nghe trigger PDA ngay sau khi biết đúng loại thiết bị.
    if (isPda && (_tab == _SheetTab.products || _tab == _SheetTab.locations)) {
      _startScanListening();
    }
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

    // Phiếu vừa tải xong → quyết định UI 2 tab hay 3 tab theo số nhóm sản phẩm.
    _syncTabMode(state);

    // Lưu kết quả kiểm kê thành công → báo cho người dùng (phiếu đã được
    // tải lại trong bloc) và quay lại tab vị trí, vị trí đã chọn vẫn giữ.
    if (state.saveCountDetailsSuccess) {
      context.showMessage(
        'Cập nhật kết quả kiểm kê thành công',
        type: SnackBarType.success,
      );
      // Quay lại tab vị trí và init lại màn như vừa mở: bỏ vị trí đang lọc,
      // từ khoá, ô quét để cây vị trí hiển thị lại từ đầu với số liệu mới.
      _scanController.clear();
      _scanProductName = null;
      _scanMatched = false;
      _switchTab(_SheetTab.locations);
      _resetLocalViewState();
      return;
    }

    // Xác nhận hoàn thành / mở lại đợt kiểm kê thành công → tải lại phiếu để
    // cập nhật trạng thái hiển thị.
    if (state.confirmCompleteSuccess) {
      context.showMessage(
        state.confirmCompleteMessage ?? '',
        type: SnackBarType.success,
      );
      // Phiếu được tải lại và bỏ nhóm/vị trí đang chọn → đồng bộ lại bước
      // điều hướng để người dùng chọn lại từ tab "Nhóm SP".
      setState(() {
        _hasPickedProductGroup = false;
        _hasPickedLocation = false;
        _locationFilterLabel = null;
        _tab = _SheetTab.productGroups;
        // Tải lại từ đầu nên phải quyết định lại UI 2 tab / 3 tab.
        _resetTabMode();
      });
      bloc.add(InventoryCheckSaleEvent.fetchSheet(widget.countId));
      return;
    }

    final confirmCompleteError = state.confirmCompleteError;
    if (confirmCompleteError != null && confirmCompleteError.isNotEmpty) {
      context.showMessage(confirmCompleteError, type: SnackBarType.error);
    }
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
          /// Khi đang tìm kiếm, ô nhập chiếm toàn bộ chiều rộng: ẩn bộ lọc và
          /// quét QR, chỉ giữ nút đóng để thoát chế độ tìm kiếm.
          if (!_isSearching) ...[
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

            /// Tải lại danh sách vị trí: gọi lại API phiếu kiểm kê để cây vị
            /// trí + số sản phẩm mỗi vị trí khớp với server (dữ liệu có thể đã
            /// thay đổi do người khác kiểm kê cùng lúc).
            ///
            /// Icon giữ tĩnh `refresh` kể cả đang tải — không đổi thành
            /// spinner; lần bấm thừa khi đang tải được chặn trong
            /// [_reloadLocations].
            if (_tab == _SheetTab.locations)
              IconButton(
                icon: const Icon(Icons.refresh),
                tooltip: 'Tải lại danh sách vị trí',
                onPressed: _reloadLocations,
              ),

            /// Quét mã vị trí trên máy thường (Android / iOS); PDA đã có nút
            /// trigger phần cứng nên không hiện nút này.
            if (_tab == _SheetTab.locations && _isPda == false)
              IconButton(
                icon: const Icon(Icons.qr_code_scanner),
                tooltip: 'Quét mã vị trí',
                onPressed: _openLocationQrScanner,
              ),

            /// Quét QR chỉ hiện ở tab sản phẩm trên máy thường (Android / iOS):
            /// PDA đã có nút trigger phần cứng để quét.
            if (_tab == _SheetTab.products && _isPda == false)
              IconButton(
                icon: const Icon(Icons.qr_code_scanner),
                tooltip: 'Quét QR sản phẩm',
                onPressed: _openQrScanner,
              ),
          ],
          IconButton(
            icon: Icon(
              _isSearching ? Icons.close : Icons.search,
              color: _isSearching ? AppColors.primaryERP : null,
            ),
            tooltip: 'Tìm kiếm',
            onPressed: _toggleSearch,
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
            prev.isSilentReloadingSheet != curr.isSilentReloadingSheet ||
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
          /// ===== TAB 1: NHÓM SẢN PHẨM =====
          if (_tab == _SheetTab.productGroups) {
            return _buildProductGroupsTab(context, state);
          }

          /// ===== TAB 2: VỊ TRÍ (chỉ sau khi đã chọn nhóm sản phẩm) =====
          if (_tab == _SheetTab.locations) {
            if (!_hasPickedProductGroup) {
              return _buildNoProductGroupSelected(context);
            }

            /// Đang tải phiếu (lần đầu hoặc bấm tải lại) → hiện loading thay vì
            /// danh sách rỗng, vì lúc này `sheet` đã bị xoá để dựng lại từ đầu.
            if (state.isLoadingSheet) {
              return const Center(child: CircularProgressIndicator());
            }
            return _buildLocationsTab(context, state);
          }

          // Chưa chọn vị trí nào → nhắc người dùng chọn vị trí trước.
          if (!_hasPickedLocation) {
            return _buildNoLocationSelected(context);
          }

          // Tab Sản phẩm hiện indicator cả khi reload thường lẫn silent-reload
          // (vd. sau khi lưu vị trí); tab Vị trí ở trên chỉ hiện khi reload thường.
          if (state.isLoadingSheet || state.isSilentReloadingSheet) {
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

  /// Kết thúc lượt tìm kiếm: đóng ô nhập nhưng giữ nguyên từ khoá đang áp dụng.
  ///
  /// Dùng khi người dùng bấm "search" trên bàn phím. Nút đóng (X) mới là thao
  /// tác xoá từ khoá (xem [_toggleSearch]).
  void _completeSearch() {
    _searchFocusNode.unfocus();
    if (!_isSearching) return;
    setState(() => _isSearching = false);
  }

  /// Bật/tắt chế độ tìm kiếm (tiêu đề AppBar ↔ ô nhập).
  void _toggleSearch() {
    if (_isSearching) {
      setState(() => _isSearching = false);
      _clearCurrentSearchText();
      return;
    }

    _openSearchField();
  }

  /// Mở ô tìm kiếm và nạp sẵn từ khoá đang áp dụng của tab hiện tại.
  ///
  /// Nhờ vậy sau khi lọc bằng quét mã dự án (chưa từng mở ô tìm kiếm), bấm
  /// Tìm kiếm hoặc bấm vào chip từ khoá là thấy ngay từ khoá cũ trong ô để
  /// sửa / xoá, thay vì ô trống không biết đang lọc theo cái gì.
  void _openSearchField() {
    final currentKeyword = switch (_tab) {
      _SheetTab.productGroups => _productGroupKeyword,
      _SheetTab.locations => _locationKeyword,
      _SheetTab.products => bloc.state.sheetKeyword,
    };
    _searchController.text = currentKeyword;
    _searchController.selection = TextSelection(
      baseOffset: 0,
      extentOffset: currentKeyword.length,
    );

    setState(() => _isSearching = true);
    // Mở bàn phím ngay sau khi ô nhập được dựng.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _searchFocusNode.requestFocus();
    });
  }

  /// Xoá nội dung ô tìm kiếm và bỏ từ khoá của tab đang mở.
  ///
  /// Không đóng ô nhập — dùng cho nút xoá (X) trong ô tìm kiếm khi người
  /// dùng muốn bỏ lọc nhưng vẫn ở lại màn để tìm tiếp.
  void _clearCurrentSearchText() {
    _searchController.clear();
    // Xoá từ khoá theo tab đang mở để không ảnh hưởng tab còn lại.
    if (_tab == _SheetTab.productGroups) {
      setState(() => _productGroupKeyword = '');
    } else if (_tab == _SheetTab.locations) {
      _applyLocationKeyword('');
    } else {
      bloc.add(const InventoryCheckSaleEvent.searchSheet(''));
    }
  }

  /// Ô nhập tìm kiếm thay cho tiêu đề AppBar.
  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      focusNode: _searchFocusNode,
      autofocus: true,
      textInputAction: TextInputAction.search,
      onChanged: _onSearchChanged,

      /// Bấm "search" trên bàn phím: kết thúc lượt tìm kiếm — thu ô nhập lại
      /// nhưng GIỮ từ khoá để danh sách vẫn đang lọc (icon bộ lọc chuyển màu
      /// nhấn báo đang có từ khoá áp dụng). Khác nút đóng: nút đóng xoá từ khoá.
      onSubmitted: (_) => _completeSearch(),
      style: const TextStyle(fontSize: 15),
      decoration: InputDecoration(
        isDense: true,
        hintText: switch (_tab) {
          _SheetTab.productGroups => 'Tìm nhóm sản phẩm',
          _SheetTab.locations => 'Tìm vị trí theo tên / mã',
          _SheetTab.products => 'Tìm theo mã SP / mã nội bộ / tên / mã dự án',
        },
        hintStyle: const TextStyle(fontSize: 14, color: AppColors.gray),
        prefixIcon: const Icon(Icons.search, size: 18, color: AppColors.gray),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 34,
          minHeight: 34,
        ),
        // Nút xoá ngay trong ô: bỏ từ khoá nhưng vẫn ở lại ô nhập để tìm
        // tiếp, không phải đóng ô tìm kiếm rồi mở lại.
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: _searchController,
          builder: (context, value, _) {
            if (value.text.isEmpty) return const SizedBox.shrink();
            return IconButton(
              onPressed: _clearCurrentSearchText,
              icon: const Icon(Icons.close, size: 18, color: AppColors.gray),
              tooltip: 'Xoá từ khoá',
            );
          },
        ),
        suffixIconConstraints: const BoxConstraints(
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
    if (_tab == _SheetTab.productGroups) {
      setState(() => _productGroupKeyword = value.trim());
      return;
    }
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

  /// Tải lại cây danh sách vị trí của đợt kiểm kê đang xem.
  ///
  /// Coi như mở lại màn: gửi [InventoryCheckSaleEvent.reloadSheet] (xoá phiếu
  /// cũ, hiện loading toàn màn tới khi phiếu mới về) và đặt lại toàn bộ trạng
  /// thái UI cục bộ (ô tìm kiếm, từ khoá, vị trí đang chọn) về mặc định.
  ///
  /// Reload huỷ nháp chưa lưu (xem `_onReloadSheet`) nên phải hỏi trước khi mất
  /// số liệu người dùng vừa đếm.
  Future<void> _reloadLocations() async {
    // Đang tải lại rồi thì bỏ qua lần bấm thừa (icon reload giữ tĩnh nên
    // không có spinner/visual báo đang tải để người dùng tự biết).
    if (bloc.state.isLoadingSheet || bloc.state.isSilentReloadingSheet) {
      return;
    }

    final stagedCount = bloc.state.stagedCountEdits.values
        .where((edit) => edit.hasQuantity)
        .length;
    if (stagedCount > 0) {
      final confirmed = await DialogService.showConfirmDialog(
        context: context,
        title: 'Tải lại danh sách vị trí',
        message:
            '$stagedCount sản phẩm đã nhập số lượng nhưng chưa lưu. '
            'Tải lại sẽ huỷ các kết quả này — bạn có chắc chắn?',
      );
      if (!mounted || !confirmed) return;
    }

    _resetLocalViewState();
    bloc.add(const InventoryCheckSaleEvent.reloadSheet());
  }

  /// Đặt lại trạng thái UI cục bộ về như lần đầu vào màn.
  ///
  /// Giữ nguyên nhóm sản phẩm đang xem ([_hasPickedProductGroup]) vì nhóm đó
  /// thuộc phạm vi màn hình, chỉ bỏ phần điều hướng và lọc của phiên làm việc:
  /// thoát tìm kiếm, xoá từ khoá, bỏ vị trí đang chọn và quay về tab vị trí.
  void _resetLocalViewState() {
    _searchController.clear();
    _searchFocusNode.unfocus();
    setState(() {
      _isSearching = false;
      _productGroupKeyword = '';
      _locationKeyword = '';
      _hasPickedLocation = false;
      _locationFilterLabel = null;
      if (_hasPickedProductGroup) _tab = _SheetTab.locations;
    });
  }

  /// Thanh chuyển tab: Nhóm SP / Vị trí / Sản phẩm.
  ///
  /// Hiển thị như một stepper thu nhỏ: số thứ tự bước nằm trong vòng tròn, bước
  /// đang xem được tô đậm, bước đã hoàn thành đổi sang màu xanh để người dùng
  /// biết mình đang ở đâu trong flow.
  ///
  /// Phiếu chỉ có 1 nhóm sản phẩm thì bỏ tab "Nhóm SP" (nhóm đã được chọn sẵn),
  /// chỉ còn "Vị trí - Sản phẩm".
  Widget _buildTabBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.borderColor)),
      ),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            if (!_singleProductGroup) ...[
              Expanded(
                child: _SheetTabButton(
                  step: 1,
                  label: 'Nhóm SP',
                  isActive: _tab == _SheetTab.productGroups,
                  isDone: _hasPickedProductGroup,
                  onTap: () => _switchTab(_SheetTab.productGroups),
                ),
              ),
              const SizedBox(width: 4),
            ],
            Expanded(
              child: _SheetTabButton(
                step: _singleProductGroup ? 1 : 2,
                label: 'Vị trí',
                isActive: _tab == _SheetTab.locations,
                isDone: _hasPickedLocation,
                onTap: () => _switchTab(_SheetTab.locations),
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: _SheetTabButton(
                step: _singleProductGroup ? 2 : 3,
                label: 'Sản phẩm',
                isActive: _tab == _SheetTab.products,
                isDone: false,
                onTap: () => _switchTab(_SheetTab.products),
              ),
            ),
          ],
        ),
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

  /// Nội dung tab nhóm sản phẩm: danh sách nhóm lấy từ `ProductGroupID` /
  /// `ProductGroupName` của các dòng sản phẩm trong phiếu.
  ///
  /// Chọn 1 nhóm → tự chuyển sang tab vị trí của nhóm đó.
  Widget _buildProductGroupsTab(
    BuildContext context,
    InventoryCheckSaleState state,
  ) {
    final groups = state.sheetProductGroups;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: InventoryCheckSaleProductGroupList(
            groups: groups,
            selectedGroupId: state.sheetProductGroupId,
            keyword: _productGroupKeyword,
            totalItems: state.sheetTotalItems,
            stockTotal: state.sheetStockTotal,
            onSelectGroup: _handleProductGroupSelected,
          ),
        ),
      ],
    );
  }

  /// Xử lý chọn nhóm sản phẩm → lọc vị trí / sản phẩm theo nhóm rồi sang tab
  /// vị trí.
  ///
  /// Đổi nhóm thì vị trí đã chọn không còn ý nghĩa (vị trí thuộc nhóm cũ) nên
  /// bỏ luôn lựa chọn vị trí để người dùng chọn lại.
  void _handleProductGroupSelected(InventorySheetProductGroupSale group) {
    bloc.add(InventoryCheckSaleEvent.filterSheetProductGroup(group.id));
    bloc.add(const InventoryCheckSaleEvent.clearLocationFilter());
    setState(() {
      _hasPickedProductGroup = true;
      _hasPickedLocation = false;
      _locationFilterLabel = null;
    });
    _switchTab(_SheetTab.locations);
  }

  /// Nội dung tab vị trí khi chưa chọn nhóm sản phẩm.
  Widget _buildNoProductGroupSelected(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.category_outlined,
              size: 46,
              color: AppColors.gray.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 14),
            const Text(
              'Chưa chọn nhóm sản phẩm',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
                color: AppColors.enableText,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Vui lòng chọn nhóm sản phẩm ở tab "Nhóm SP" để xem vị trí',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.5, color: AppColors.gray),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: () => _switchTab(_SheetTab.productGroups),
              icon: const Icon(Icons.arrow_back, size: 16),
              label: const Text('Chọn nhóm sản phẩm'),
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

  /// Nội dung tab vị trí: card tiến độ + danh sách vị trí (gồm cả "Chưa có
  /// vị trí", không tách riêng nữa).
  Widget _buildLocationsTab(
    BuildContext context,
    InventoryCheckSaleState state,
  ) {
    final groups = state.sheetLocationGroups;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        /// ===== CARD TIẾN ĐỘ CỦA NHÓM SẢN PHẨM ĐANG XEM =====
        InventoryCheckSaleLocationProgressCard(
          title: state.selectedProductGroup?.name,
          total: state.scopedTotalItems,
          counted: state.scopedCountedItems,
          completed: state.scopedCompletedItems,
        ),

        /// ===== TỔNG QUAN (chỉ khi phiếu có 1 nhóm sản phẩm) =====
        /// Lúc này không có tab "Nhóm SP" để hiển thị dòng tổng, nên đặt luôn
        /// ở tab vị trí.
        if (_singleProductGroup)
          InventoryCheckSaleSummaryRow(
            margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            totalItems: state.sheetTotalItems,
            stockTotal: state.sheetStockTotal,
          ),

        /// ===== DANH SÁCH VỊ TRÍ =====
        Expanded(
          child: InventoryCheckSaleLocationList(
            groups: groups,
            selectedLocation: state.locationFilter,
            keyword: _locationKeyword,
            noLocationTotal: state.scopedNoLocationItems,
            noLocationCounted: state.scopedNoLocationCountedItems,
            noLocationCompleted: state.scopedNoLocationCompletedItems,
            onSelectLocation: _handleLocationSelected,
          ),
        ),
      ],
    );
  }

  /// Xoá mã + tên sản phẩm đang hiển thị ở ô quét.
  ///
  /// Phải gọi trong `setState` (trừ khi nơi gọi đã tự setState) để ô quét
  /// dựng lại trạng thái trống.
  void _resetScanField() {
    _scanController.clear();
    _scanProductName = null;
    _scanMatched = false;
  }

  /// Chọn 1 vị trí → lọc sản phẩm theo vị trí đó rồi chuyển tab sản phẩm.
  ///
  /// [name] = `null` → xem toàn bộ sản phẩm của nhóm đang chọn.
  ///
  /// Đổi vị trí là đổi ngữ cảnh kiểm kê nên xoá luôn mã sản phẩm vừa quét ở
  /// vị trí cũ — giữ lại sẽ hiển thị sản phẩm của vị trí trước dù đã sang
  /// vị trí mới. Luồng quét sản phẩm ở vị trí khác: hàm này chạy trước rồi
  /// `_handleScannedCode` mới fill mã của sản phẩm vừa quét lên sau.
  void _handleLocationSelected(String? name) {
    bloc.add(InventoryCheckSaleEvent.selectLocation(name));
    setState(() {
      _resetScanField();
      _hasPickedLocation = true;
      _locationFilterLabel = switch (name) {
        null => 'Tất cả vị trí',
        kAnyLocationFilter => 'Tất cả vị trí',
        kNoLocationFilter => 'Chưa có vị trí',
        _ => name,
      };
    });
    _switchTab(_SheetTab.products);
  }

  /// Chuyển tab hiển thị.
  ///
  /// Tab bị khoá theo flow: phải chọn nhóm sản phẩm mới sang được tab vị trí,
  /// phải chọn vị trí mới sang được tab sản phẩm. Bấm khi chưa đủ điều kiện thì
  /// hiện thông báo hướng dẫn thay vì mở tab rỗng.
  void _switchTab(_SheetTab tab) {
    if (_tab == tab) return;

    if (tab == _SheetTab.locations && !_hasPickedProductGroup) {
      context.showMessage(
        'Vui lòng chọn nhóm sản phẩm trước',
        type: SnackBarType.info,
      );
      return;
    }
    if (tab == _SheetTab.products && !_hasPickedLocation) {
      context.showMessage(
        'Vui lòng chọn vị trí trước',
        type: SnackBarType.info,
      );
      return;
    }

    // Đang tìm kiếm thì đóng ô tìm kiếm và xoá từ khoá vì mỗi tab lọc theo
    // tiêu chí khác nhau.
    if (_isSearching) {
      _searchFocusNode.unfocus();
      _searchController.clear();
      if (_tab == _SheetTab.productGroups) {
        setState(() => _productGroupKeyword = '');
      }
      if (_tab == _SheetTab.locations) _applyLocationKeyword('');
      if (tab == _SheetTab.products) {
        bloc.add(const InventoryCheckSaleEvent.searchSheet(''));
      }
    }

    final previousTab = _tab;
    setState(() {
      _tab = tab;
      _isSearching = false;
    });

    // Vào tab sản phẩm hoặc tab vị trí: bắt đầu nghe mã quét từ phần cứng
    // PDA. Bộ lọc trạng thái do `_onSelectLocation` đặt theo vị trí vừa chọn:
    // vị trí đã xong mở với "Đã kiểm", chưa xong mở với "Chưa kiểm"; người
    // dùng vẫn đổi được bằng sheet bộ lọc khi đang ở tab sản phẩm.
    if (tab == _SheetTab.products || tab == _SheetTab.locations) {
      _startScanListening();
    }

    // Vào hoặc rời tab sản phẩm (kể cả chuyển vị trí qua lại) → xoá nội
    // dung mã + tên vừa quét để không hiển thị sản phẩm của vị trí cũ.
    // Luồng quét sản phẩm ở vị trí khác đổi vị trí qua
    // `_handleLocationSelected` rồi mới fill mã mới lên sau nên không bị
    // xoá mất. Chỉ dừng nghe quét khi rời cả 2 tab có quét.
    if (previousTab == _SheetTab.products || tab == _SheetTab.products) {
      setState(_resetScanField);
    }
    if (tab == _SheetTab.productGroups) {
      _stopScanListening();
    }
  }

  /// Đồng bộ chế độ tab theo nhóm sản phẩm của đợt kiểm kê.
  ///
  /// - Đợt có `ProductGroupID` (chỉ kiểm kê 1 nhóm) → chọn sẵn nhóm đó, rút gọn
  ///   còn 2 tab "Vị trí - Sản phẩm".
  /// - `ProductGroupID` null (kiểm kê tất cả) → giữ nguyên flow 3 tab.
  ///
  /// Chỉ chạy 1 lần cho mỗi lần tải phiếu để không ghi đè thao tác của người dùng
  /// (vd. đang ở tab sản phẩm mà bị kéo về tab vị trí).
  void _syncTabMode(InventoryCheckSaleState state) {
    if (_tabModeSynced) return;
    if (state.isLoadingSheet) return;

    final master = state.sheet?.master;
    if (master == null) return;

    _tabModeSynced = true;

    final groupId = master.productGroupId;
    if (groupId == null) {
      if (_singleProductGroup) setState(() => _singleProductGroup = false);
      return;
    }

    bloc.add(InventoryCheckSaleEvent.filterSheetProductGroup(groupId));
    setState(() {
      _singleProductGroup = true;
      _hasPickedProductGroup = true;
      _tab = _SheetTab.locations;
    });
  }

  /// Đặt lại trạng thái tab khi phiếu được tải lại từ đầu.
  ///
  /// Biết trước nhóm sản phẩm từ card danh sách thì dựng lại ngay giao diện 2
  /// tab thay vì quay về flow 3 tab.
  void _resetTabMode() {
    final groupId = widget.productGroupId;
    _tabModeSynced = groupId != null;
    _singleProductGroup = groupId != null;
    if (groupId != null) {
      _hasPickedProductGroup = true;
      _tab = _SheetTab.locations;
    }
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

        /// ===== HÀNG TỪ KHOÁ ĐANG TÌM =====
        /// Chỉ hiện khi đang lọc theo từ khóa (gõ tay / quét mã dự án): bấm
        /// vào chip để mở lại ô tìm kiếm đã nạp sẵn từ khóa cũ mà sửa, bấm
        /// "Xoá" để bỏ lọc ngay tại chỗ.
        if (state.sheetKeyword.trim().isNotEmpty)
          SliverToBoxAdapter(
            child: _ActiveSearchBar(
              keyword: state.sheetKeyword.trim(),
              onTap: _openSearchField,
              onClear: _clearSheetKeyword,
            ),
          ),

        /// ===== THANH TIÊU ĐỀ DANH SÁCH SẢN PHẨM =====
        /// Đặt ngay dưới thanh vị trí: đây là thông tin phạm vi danh sách đang
        /// xem, nên thuộc cùng cụm với vị trí thay vì chen giữa ô quét / nút
        /// xác nhận và danh sách card.
        ///
        /// Chip trạng thái lọc nằm bên trái, icon + số liệu (vd "0/26") nằm
        /// bên phải. Cả thanh nằm trong một khối nền nhạt bo góc để tách khỏi
        /// danh sách card bên dưới; chip co giãn được nên nhãn dài
        /// ("Chưa kiểm - không tồn") tự ellipsis, không làm tràn Row.
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
            decoration: BoxDecoration(
              color: AppColors.backgroundLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Row(
              children: [
                /// ===== CHIP TRẠNG THÁI LỌC =====
                Expanded(child: _buildFilterChip(state)),

                /// ===== SỐ LIỆU DANH SÁCH =====
                _buildCountBadge(state),
              ],
            ),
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
        /// Đợt kiểm kê đã hoàn thành thì không còn gì để xác nhận/lưu nữa
        /// (cùng điều kiện khiến bấm card mở detail sheet thay vì edit sheet
        /// ở `_handleItemTap`) → ẩn nút thay vì hiện nút bấm không có tác dụng.
        if (!(sheet.master?.isComplete ?? false))
          SliverToBoxAdapter(
            child: _ConfirmLocationButton(
              stagedCount: state.scopedStagedCountEdits.length,
              onPressed: () => _handleConfirmLocation(),
            ),
          ),
        // (Khoảng cách quanh nút xác nhận: margin top/bottom 12 trong
        // `_ConfirmLocationButton` — trên là ô quét, dưới là card đầu tiên.
        // Khi nút ẩn (đợt hoàn thành) thì padding top 12 của danh sách bên
        // dưới bù khoảng này để card không dính ô quét.)

        /// ===== DANH SÁCH SẢN PHẨM =====
        if (items.isEmpty)
          SliverToBoxAdapter(
            child: _EmptyItems(
              hasKeywordFilter: state.sheetKeyword.trim().isNotEmpty,
              onClearKeyword: _clearSheetKeyword,
            ),
          )
        else
          SliverPadding(
            // Top 12: bù khoảng dưới nút xác nhận khi nút bị ẩn (đợt hoàn
            // thành); khi nút hiện thì cộng với margin bottom của nút
            // (12) thành 24 giữa nút và card đầu tiên.
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            sliver: SliverList.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = items[index];
                return InventoryCountSaleSheetItemCard(
                  item: item,
                  index: index + 1,
                  stagedQuantity:
                      state.stagedCountEdits[item.stagedKey]?.hasQuantity ==
                          true
                      ? state.stagedCountEdits[item.stagedKey]?.quantityActual
                      : null,
                  locationLabel: state.displayLocationOf(item),
                  otherLocationLabels: state.displayOtherLocationsOf(item),
                  note: state.displayNoteOf(item),
                  isScanned: state.isScanned(item),
                  onTap: () => _handleItemTap(item),
                );
              },
            ),
          ),
      ],
    );
  }

  /// Xác nhận đã kiểm vị trí → gửi kết quả đã nhập của **vị trí đang kiểm** lên server.
  ///
  /// Theo MD mục 7.2, nút này gọi `save-count-details` với `IsComplete: true`
  /// trên từng dòng để vừa lưu số lượng vừa chốt hoàn thành dòng vị trí đó
  /// trong cùng một request — không còn nút/API `complete-location` riêng.
  /// Chỉ gửi các dòng thuộc phạm vi vị trí đang lọc (xem
  /// [InventoryCheckSaleState.scopedStagedCountEdits]) để xác nhận ở vị trí này
  /// không kéo theo nháp của vị trí khác.
  Future<void> _handleConfirmLocation() async {
    final staged = bloc.state.scopedStagedCountEdits;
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
        // MD 7.2: IsComplete=true từng dòng để lưu SL + chốt hoàn thành luôn.
        changedItems: [
          for (final edit in staged) {...edit.toJson(), 'IsComplete': true},
        ],
        submittedRowKeys: [for (final edit in staged) edit.rowKey],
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
      InventoryCheckSaleSheetItemDetailSheet.show(
        context,
        item,
        warehouseName: bloc.state.sheet?.master?.warehouseName,
      );
      return;
    }
    _openEditItemSheet(item);
  }

  /// Mở bottom sheet chỉnh sửa một dòng sản phẩm và lưu kết quả vào nháp.
  ///
  /// Nút "Lưu vị trí" chỉ cập nhật vị trí (`assign-product-locations`), nút
  /// "Lưu số lượng" chỉ cập nhật số lượng + ghi chú trong nháp (gửi lên server
  /// khi bấm "Xác nhận đã kiểm vị trí"). Hai thao tác độc lập nên không bắt
  /// người dùng phải nhập số lượng trước khi đổi vị trí.
  Future<void> _openEditItemSheet(InventoryCountSaleSheetItem item) async {
    final result = await _openItemSheet(item);
    if (!mounted || result == null) return;

    if (result is InventoryCountSaleLocationSaveResult) {
      final previous = bloc.state.stagedCountEdits[item.stagedKey];
      _stageCountEdit(
        item,
        InventoryCountSaleItemEditResult(
          quantityActual: previous?.quantityActual ?? 0,
          note: previous?.note ?? '',
        ),
        pickedLocations: result.pickedLocations,
        pickedLocationQuantities: result.locationQuantities,
        hasPickedLocations: true,
        hasQuantity: previous?.hasQuantity ?? false,
      );
      context.showMessage(
        'Đã cập nhật vị trí sản phẩm',
        type: SnackBarType.success,
      );
      return;
    }

    if (result is InventoryCountSaleItemEditResult) {
      final previous = bloc.state.stagedCountEdits[item.stagedKey];
      // Ưu tiên vị trí sheet vừa trả về cùng "Lưu số lượng" (người dùng chọn
      // vị trí rồi bấm luôn nút này); sheet chưa xác nhận picker lần nào
      // (`hasPickedLocations = false`) mới quay về nháp đã stage trước đó.
      final picked = result.hasPickedLocations
          ? null
          : (previous?.hasPickedLocations == true ? previous! : null);
      _stageCountEdit(
        item,
        result,
        pickedLocations: result.hasPickedLocations
            ? result.pickedLocations
            : picked == null
            ? const []
            : [
                for (
                  var i = 0;
                  i < picked.pickedLocationIds.length &&
                      i < picked.pickedLocationLabels.length;
                  i++
                )
                  InventoryCheckSalePickedLocation(
                    id: picked.pickedLocationIds[i],
                    label: picked.pickedLocationLabels[i],
                  ),
              ],
        pickedLocationQuantities: result.hasPickedLocations
            ? result.locationQuantities
            : picked?.pickedLocationQuantities ?? const {},
        hasPickedLocations: result.hasPickedLocations || picked != null,
        hasQuantity: true,
      );
      context.showMessage(
        'Đã cập nhật số lượng thực tế — bấm "Xác nhận đã kiểm vị trí" để lưu',
        type: SnackBarType.success,
      );
    }
  }

  /// Mở bottom sheet nhập số lượng / chọn vị trí cho một sản phẩm.
  ///
  /// Dùng cho cả 2 luồng: bấm vào card để chỉnh sửa tay và quét mã xong (để
  /// người dùng tự nhập số lượng, không tự cộng). Trả về kết quả nhập của
  /// bottom sheet (null = người dùng huỷ).
  Future<Object?> _openItemSheet(InventoryCountSaleSheetItem item) async {
    /// Quét liên tiếp khi sheet đang mở → bỏ qua lượt mới thay vì mở chồng.
    if (_isItemSheetOpen) return null;
    _isItemSheetOpen = true;

    final staged = bloc.state.stagedCountEdits[item.stagedKey];
    final picked = staged?.hasPickedLocations == true ? staged! : null;
    final stagedLocations = <InventoryCheckSalePickedLocation>[
      if (picked != null)
        for (
          var i = 0;
          i < picked.pickedLocationIds.length &&
              i < picked.pickedLocationLabels.length;
          i++
        )
          InventoryCheckSalePickedLocation(
            id: picked.pickedLocationIds[i],
            label: picked.pickedLocationLabels[i],
          ),
    ];
    final warehouseId =
        bloc.state.sheet?.master?.warehouseId ?? bloc.state.warehouseId;
    final productGroups = await bloc.loadProductGroups(warehouseId);
    if (!mounted) return null;

    try {
      return await InventoryCheckSaleSheetItemEditSheet.show(
        context,
        item,
        warehouseId: warehouseId,
        stagedQuantity: staged?.quantityActual,
        stagedNote: staged?.note,
        stagedLocations: stagedLocations,
        stagedHasPickedLocations: staged?.hasPickedLocations ?? false,
        stagedLocationQuantities: picked?.pickedLocationQuantities ?? const {},
        productLocations: bloc.state.productLocations,
        warehouseLocations: bloc.state.warehouseLocations,
        productGroups: productGroups,
        sheetItems: bloc.state.allSheetItems,
      );
    } finally {
      _isItemSheetOpen = false;
    }
  }

  /// Lưu kết quả kiểm kê của 1 sản phẩm vào nháp trong phiếu.
  ///
  /// [hasQuantity] = `false` khi người dùng chỉ bấm "Lưu vị trí": lưu vị trí
  /// đã chọn vào nháp nhưng không đánh dấu dòng đã nhập số lượng.
  void _stageCountEdit(
    InventoryCountSaleSheetItem item,
    InventoryCountSaleItemEditResult result, {
    List<InventoryCheckSalePickedLocation> pickedLocations = const [],
    Map<int, double> pickedLocationQuantities = const {},
    bool hasPickedLocations = false,
    bool hasQuantity = true,
  }) {
    final productSaleId = item.productSaleId;
    if (productSaleId == null) return;

    bloc.add(
      InventoryCheckSaleEvent.stageCountDetail(
        InventoryCountSaleStagedEdit(
          rowKey: item.stagedKey,
          itemId: item.id ?? 0,
          productSaleId: productSaleId,
          quantityActual: result.quantityActual,
          hasQuantity: hasQuantity,
          note: result.note,
          locationId: item.locationId ?? 0,
          inventoryQuantity: item.numberInStore,
          totalQuantityLastActual: item.totalQuantityLastActual ?? 0,
          isComplete: item.isComplete,
          pickedLocationIds: [for (final picked in pickedLocations) picked.id],
          pickedLocationLabels: [
            for (final picked in pickedLocations) picked.label,
          ],
          pickedLocationQuantities: pickedLocationQuantities,
          hasPickedLocations: hasPickedLocations,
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

  /// Ngừng nghe mã quét khi rời các tab có quét.
  void _stopScanListening() {
    _scanSub?.cancel();
    _scanSub = null;
  }

  /// Nhận sự kiện quét từ phần cứng PDA.
  void _handleScanEvent(Map<String, dynamic> event) {
    if (!mounted || _isSwitchDialogOpen || _isItemSheetOpen) return;

    // Sự kiện bấm nút quét native — mã quét sẽ đến ở event tiếp theo.
    if (event.containsKey('keyEvent')) return;

    final code = event['code']?.toString().trim();
    if (code == null || code.isEmpty) return;

    if (_tab == _SheetTab.locations) {
      unawaited(_handleScannedLocationCode(code));
    } else if (_tab == _SheetTab.products) {
      _handleScannedCode(code);
    }
  }

  /// Đang mở dialog xác nhận chuyển vị trí hay không (chặn quét chồng).
  bool _isSwitchDialogOpen = false;

  /// Đang mở bottom sheet cập nhật số lượng hay không (chặn mở chồng khi quét
  /// liên tiếp lúc sheet đang hiển thị).
  bool _isItemSheetOpen = false;

  /// Xử lý mã vừa quét ở tab sản phẩm.
  ///
  /// Người dùng không cần nhập mã: mã QR quét được tự fill lên ô mã và tên
  /// sản phẩm tương ứng, đồng thời:
  /// - đánh dấu card là đã quét và đưa lên đầu danh sách,
  /// - mở bottom sheet để người dùng tự nhập số lượng thực tế (không tự cộng).
  ///
  /// Nếu sản phẩm đang ở vị trí khác vị trí đang kiểm (kể cả khi đang ở
  /// "Chưa có vị trí"), hỏi xác nhận chuyển vị trí đang kiểm sang vị trí của
  /// sản phẩm đó (xem [_confirmSwitchLocation]).
  ///
  /// Đợt kiểm kê đã hoàn thành thì không hỏi chuyển vị trí, không cộng nháp
  /// và không mở edit sheet — chỉ fill ô quét rồi mở detail sheet xem thông
  /// tin, cùng hành vi với bấm card ở [_handleItemTap].
  Future<void> _handleScannedCode(String code) async {
    // Mã dự án chưa xuất (MD mục 3.1.1): quét mã dự án không mở sheet nhập
    // số lượng mà lọc danh sách xuống các dòng thuộc dự án đó. Server không
    // tìm `keyword` theo mã dự án nên mobile tự lọc qua `searchSheet`.
    if (_matchesAnyProjectCode(code)) {
      _scanController.clear();
      setState(() {
        _scanProductName = null;
        _scanMatched = false;
      });
      bloc.add(InventoryCheckSaleEvent.searchSheet(code.trim()));
      context.showMessage(
        'Đã lọc sản phẩm thuộc dự án "${code.trim()}"',
        type: SnackBarType.info,
      );
      return;
    }

    final target = _findItemByCode(code) ?? _findItemInSheetByCode(code);
    if (target == null) {
      context.showMessage(
        'Mã "$code" không khớp sản phẩm nào trong danh sách',
        type: SnackBarType.error,
      );
      return;
    }

    // Đợt kiểm kê đã hoàn thành → chỉ xem thông tin sản phẩm vừa quét:
    // fill ô quét rồi mở detail sheet, bỏ qua hỏi chuyển vị trí, cộng nháp
    // và edit sheet (giống hệt bấm card ở `_handleItemTap`).
    final isComplete = bloc.state.sheet?.master?.isComplete ?? false;
    if (isComplete) {
      final productCode = (target.productCode ?? '').trim();
      final newCode = (target.productNewCode ?? '').trim();
      setState(() {
        _scanProductName = target.productName;
        _scanMatched = true;
      });
      _scanController.setCodes(
        productCode: productCode.isEmpty ? null : productCode,
        newCode: newCode.isEmpty ? null : newCode,
      );
      await InventoryCheckSaleSheetItemDetailSheet.show(
        context,
        target,
        warehouseName: bloc.state.sheet?.master?.warehouseName,
      );
      return;
    }

    final location = bloc.state.locationFilter;
    final currentBoxes = InventoryCheckSaleState.locationBoxesOf(target);
    final needsSwitch = location == kNoLocationFilter
        ? currentBoxes.isNotEmpty
        : location != null &&
              location != kAnyLocationFilter &&
              !currentBoxes.contains(location);

    if (needsSwitch) {
      _isSwitchDialogOpen = true;
      final confirmed = await _confirmSwitchLocation(target, currentBoxes);
      _isSwitchDialogOpen = false;
      if (!confirmed) {
        // Người dùng không muốn chuyển → giữ nguyên màn, xoá sạch ô quét để
        // lần quét sau không bị nối vào mã cũ đã fill.
        if (mounted) {
          setState(() {
            _scanProductName = null;
            _scanMatched = false;
          });
          _scanController.clear();
        }
        return;
      }
    }

    // Chuyển vị trí đang kiểm sang đúng vị trí của sản phẩm vừa quét → danh
    // sách phiếu sản phẩm được lọc lại để hiện đúng sản phẩm đó.
    if (needsSwitch) {
      _handleLocationSelected(_resolveSwitchLocation(currentBoxes));
    }

    // Fill mã sản phẩm / mã nội bộ và tên sản phẩm theo dữ liệu danh mục.
    final productCode = (target.productCode ?? '').trim();
    final newCode = (target.productNewCode ?? '').trim();
    setState(() {
      _scanProductName = target.productName;
      _scanMatched = true;
    });
    _scanController.setCodes(
      productCode: productCode.isEmpty ? null : productCode,
      newCode: newCode.isEmpty ? null : newCode,
    );

    bloc.add(InventoryCheckSaleEvent.countScannedItem(target));

    // Mở sheet để nhập số lượng thực tế cho sản phẩm vừa quét.
    await _openEditItemSheet(target);
  }

  /// Tìm dòng sản phẩm trong toàn bộ phiếu (cùng nhóm đang chọn) khớp mã quét.
  ///
  /// Dùng khi sản phẩm không nằm trong phạm vi vị trí đang lọc → cần hỏi
  /// người dùng có muốn chuyển sang vị trí của sản phẩm hay không.
  InventoryCountSaleSheetItem? _findItemInSheetByCode(String code) {
    final target = code.trim().toLowerCase();
    if (target.isEmpty) return null;

    final state = bloc.state;
    for (final item in state.allSheetItems) {
      if (!state.isInSelectedProductGroup(item)) continue;
      if (_matchesItemCode(item, target)) return item;
    }
    return null;
  }

  /// Hỏi xác nhận chuyển vị trí đang kiểm sang vị trí của sản phẩm vừa quét.
  ///
  /// Dialog nổi bật thông tin sản phẩm + vị trí hiện tại và vị trí đang kiểm
  /// để người dùng đối chiếu trước khi bấm Có / Không. Trả `true` nếu đồng ý;
  /// `false` (hoặc đóng dialog) thì giữ nguyên trạng thái màn hiện tại.
  Future<bool> _confirmSwitchLocation(
    InventoryCountSaleSheetItem item,
    List<String> currentBoxes,
  ) async {
    final currentLocation = currentBoxes.isEmpty
        ? 'Chưa có vị trí'
        : currentBoxes.join(', ');
    final code = (item.productCode ?? '').trim().isNotEmpty
        ? item.productCode!.trim()
        : (item.productNewCode ?? '').trim();
    final checkingLocation = _locationFilterLabel ?? 'Chưa có vị trí';

    bool confirmed = false;
    await BaseDialog.twoOptionVerticalDialog(
      context: context,
      image: const Icon(
        Icons.place_outlined,
        size: 52,
        color: AppColors.secondaryERP,
      ),
      title: 'Sản phẩm đã có vị trí',
      descriptionWidget: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          _DialogInfoBox(
            label: 'Sản phẩm vừa quét',
            value: code,
            subtitle: (item.productName ?? '').trim().isEmpty
                ? null
                : item.productName!.trim(),
          ),
          const SizedBox(height: 8),
          _DialogLocationRow(
            label: 'Vị trí hiện tại',
            location: currentLocation,
            color: AppColors.stateWarningColor,
          ),
          const SizedBox(height: 8),
          _DialogLocationRow(
            label: 'Vị trí đang kiểm',
            location: checkingLocation,
            color: AppColors.secondaryERP,
          ),
          const SizedBox(height: 10),
          const Text(
            'Bạn có muốn chuyển vị trí để tiếp tục kiểm kê không?',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: AppColors.enableText),
          ),
        ],
      ),
      contentTopButton: 'Có, chuyển vị trí',
      topButtonFunc: () {
        confirmed = true;
        onBack(context);
      },
      contentBottomButton: 'Không, giữ nguyên',
      bottomButtonFunc: () {
        confirmed = false;
        onBack(context);
      },
    );
    return confirmed;
  }

  /// Chọn tên vị trí để gán vào `locationFilter` sau khi xác nhận chuyển.
  ///
  /// Ưu tiên tên ô có trong cây vị trí đang hiển thị (để card vị trí được
  /// highlight đúng); nếu không có thì dùng nguyên `AddressBox` của sản phẩm.
  String? _resolveSwitchLocation(List<String> currentBoxes) {
    if (currentBoxes.isEmpty) return kNoLocationFilter;
    final names = {
      for (final group in bloc.state.sheetLocationGroups)
        for (final location in group.locations) location.name,
    };
    for (final box in currentBoxes) {
      if (names.contains(box)) return box;
    }
    return currentBoxes.first;
  }

  /// Mở trang quét QR bằng camera để lấy mã sản phẩm (máy Android / iOS).
  ///
  /// Mã quét được xử lý y như mã từ trigger PDA: cùng đi qua
  /// [_handleScannedCode] nên kết quả cộng nháp / đưa card lên đầu giống hệt.
  Future<void> _openQrScanner() async {
    final code = await QrBarcodeScannerPage.open(
      context,
      scanMode: ScanMode.all,
      title: 'Quét mã sản phẩm / dự án',
    );
    if (!mounted || code == null || code.trim().isEmpty) return;
    _handleScannedCode(code);
  }

  /// Mở trang quét QR bằng camera để lấy mã vị trí (máy Android / iOS).
  ///
  /// Mã quét được xử lý y như mã từ trigger PDA ở tab vị trí.
  Future<void> _openLocationQrScanner() async {
    final code = await QrBarcodeScannerPage.open(
      context,
      scanMode: ScanMode.all,
      title: 'Quét mã vị trí',
    );
    if (!mounted || code == null || code.trim().isEmpty) return;
    await _handleScannedLocationCode(code);
  }

  /// Xử lý mã vị trí vừa quét ở tab vị trí.
  ///
  /// - Mã tem `HN.<ProductGroupCode>.<đường dẫn ô>` (vd `HN.D.D2.T4.E4.3`):
  ///   giải mã mã nhóm qua `GET /ProductGroup/product-group-new` để xác định
  ///   đúng khu vực, khớp `LocationCode` trên sơ đồ kho rồi ánh xạ về ô
  ///   `AddressBox` tương ứng trong phiếu.
  /// - Mã vị trí cũ (`Kho AGV`, `HÀNG LẺ CẢC DỰ ÁN`, `T3.0`...): giữ nguyên
  ///   cách khớp trực tiếp với danh sách `AddressBox` của phiếu.
  Future<void> _handleScannedLocationCode(String code) async {
    final scanned = LocationCodeHelper.normalize(code);
    if (scanned.isEmpty) return;

    final warehouseId =
        bloc.state.sheet?.master?.warehouseId ?? bloc.state.warehouseId;
    final groups = warehouseId == null
        ? const <InventoryCheckSaleProductGroup>[]
        : await bloc.loadProductGroups(warehouseId);
    if (!mounted) return;

    final names = <String, String>{};
    for (final group in bloc.state.sheetLocationGroups) {
      for (final location in group.locations) {
        final normalized = InventoryCheckSaleState.normalizeLocationName(
          location.name,
        ).toUpperCase();
        names.putIfAbsent(normalized, () => location.name);
        // `AddressBox` thường kèm mô tả (`G1.1 ỐC`) → thêm mã ô đầu chuỗi.
        final cellCode = normalized.split(RegExp(r'\s')).first;
        if (cellCode.isNotEmpty) {
          names.putIfAbsent(cellCode, () => location.name);
        }
      }
    }

    // 1) Mã thuộc sơ đồ kho (có mã nhóm / LocationCode / tên ô) → vào thẳng ô.
    final resolver = InventoryCheckLocationCodeResolver(
      locations: bloc.state.warehouseLocations,
      groups: groups,
    );
    final hits = resolver.match(scanned);
    if (hits.length == 1) {
      final binName = (hits.first.binName ?? '').trim().toUpperCase();
      final sheetName =
          names[binName] ??
          names.entries
              .where(
                (e) =>
                    e.key.startsWith('$binName ') ||
                    e.key.startsWith('$binName,'),
              )
              .map((e) => e.value)
              .firstOrNull ??
          binName;
      _handleLocationSelected(sheetName);
      return;
    }
    if (hits.length > 1) {
      context.showMessage(
        'Mã "$code" trùng ở nhiều khu vực, vui lòng chọn đúng vị trí trong danh sách',
        type: SnackBarType.info,
      );
      return;
    }

    // 2) Vị trí cũ → khớp nguyên chuỗi / mã ô trong phiếu như trước.
    final matched = names[scanned];
    if (matched == null) {
      context.showMessage(
        'Mã "$code" không khớp vị trí nào trong danh sách',
        type: SnackBarType.error,
      );
      return;
    }
    _handleLocationSelected(matched);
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
  /// So khớp chính xác với `ProductNewCode` (mã nội bộ mới) hoặc
  /// `ProductCode` (mã sản phẩm gốc) vì tem hàng thực tế có thể in một trong
  /// hai mã.
  bool _matchesItemCode(InventoryCountSaleSheetItem item, String code) {
    final target = code.trim().toLowerCase();
    if (target.isEmpty) return false;

    return _equalsCode(item.productNewCode, target) ||
        _equalsCode(item.productCode, target);
  }

  /// So khớp chính xác một mã trong sản phẩm với mã vừa quét.
  static bool _equalsCode(String? value, String code) {
    return (value ?? '').trim().toLowerCase() == code;
  }

  /// Mã vừa quét có khớp đúng một mã trong `ProjectCodeUnexported` của dòng
  /// nào trong phiếu (cùng nhóm đang chọn) hay không.
  ///
  /// Field này nối nhiều mã bằng dấu phẩy theo sản phẩm + kho (MD mục
  /// 3.1.1) nên tách theo dấu phẩy và so khớp chính xác từng mã — tránh
  /// quét trúng một phần mã dự án rồi lọc nhầm cả danh sách.
  bool _matchesAnyProjectCode(String code) {
    final target = code.trim().toLowerCase();
    if (target.isEmpty) return false;

    final state = bloc.state;
    for (final item in state.allSheetItems) {
      if (!state.isInSelectedProductGroup(item)) continue;
      final raw = item.projectCodeUnexported;
      if (raw == null || raw.trim().isEmpty) continue;
      for (final part in raw.split(',')) {
        if (part.trim().toLowerCase() == target) return true;
      }
    }
    return false;
  }

  /// Đang có bộ lọc đang áp dụng hay không.
  bool _hasFilter(InventoryCheckSaleState state) =>
      state.sheetKeyword.isNotEmpty ||
      state.sheetProductGroupId != null ||
      (state.sheetFilter != null &&
          state.sheetFilter != InventoryCheckSaleSheetFilter.all);

  /// Bỏ lọc theo vị trí → xem lại toàn bộ sản phẩm của đợt.
  /// Bỏ lọc theo vị trí → quay lại tab vị trí để chọn vị trí khác.
  ///
  /// Nút x nằm trên thanh "Vị trí đang kiểm" ở tab sản phẩm, nên bấm x nghĩa là
  /// người dùng muốn đổi vị trí: xoá lọc rồi nhảy về tab vị trí, đồng thời bỏ
  /// cờ đã chọn vị trí để tab sản phẩm yêu cầu chọn lại.
  void _clearLocationFilter() {
    bloc.add(InventoryCheckSaleEvent.clearLocationFilter());
    setState(() {
      _resetScanField();
      _hasPickedLocation = false;
      _locationFilterLabel = null;
    });
    _switchTab(_SheetTab.locations);
  }

  /// Bỏ từ khóa lọc danh sách sản phẩm (gõ tay hoặc quét mã dự án).
  ///
  /// Dùng cho nút Xoá trên [_ActiveSearchBar] và nút bỏ lọc ở trạng thái
  /// rỗng: xoá keyword tại chỗ, không cần mở lại ô tìm kiếm trên AppBar.
  /// Đồng bộ xoá luôn nội dung ô tìm kiếm nếu đang mở.
  void _clearSheetKeyword() {
    _searchController.clear();
    bloc.add(const InventoryCheckSaleEvent.searchSheet(''));
  }

  /// Tên vị trí đang được chọn để lọc (null = không lọc theo vị trí).
  String? _selectedLocationName() => _locationFilterLabel;

  /// Chip trạng thái lọc ở header danh sách sản phẩm.
  ///
  /// Không có bộ lọc trạng thái (hoặc lọc "Tất cả") thì hiển thị chip trung
  /// tính "Tất cả sản phẩm" để header luôn cân đối, không bị trống một bên.
  Widget _buildFilterChip(InventoryCheckSaleState state) {
    final label = _sheetFilterLabel(state);
    final color = _sheetFilterColor(state);

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.filter_alt, size: 12, color: color),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                label ?? 'Tất cả sản phẩm',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Badge số liệu danh sách sản phẩm (vd "0/26") ở cuối header.
  ///
  /// Số liệu ý nghĩa theo bộ lọc đang chọn (xem [_sheetCountLabel]); badge
  /// dùng màu trung tính để không tranh màu với chip trạng thái.
  Widget _buildCountBadge(InventoryCheckSaleState state) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.inventory_2_outlined,
            size: 12,
            color: AppColors.secondaryERP,
          ),
          const SizedBox(width: 5),
          Text(
            _sheetCountLabel(state),
            maxLines: 1,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: AppColors.heading,
            ),
          ),
        ],
      ),
    );
  }

  /// Nhãn bộ lọc trạng thái kiểm kê đang áp dụng (null = không lọc trạng thái).
  ///
  /// Hiển thị trong chip ở header danh sách sản phẩm để người dùng biết đang
  /// xem phần nào, vd "Chưa kiểm - có tồn".
  String? _sheetFilterLabel(InventoryCheckSaleState state) {
    return switch (state.sheetFilter) {
      null => null,
      InventoryCheckSaleSheetFilter.all => 'Tất cả',
      InventoryCheckSaleSheetFilter.counted => 'Đã kiểm',
      InventoryCheckSaleSheetFilter.notCounted => 'Chưa kiểm',
      InventoryCheckSaleSheetFilter.notCountedInStock => 'Chưa kiểm - có tồn',
      InventoryCheckSaleSheetFilter.notCountedOutStock =>
        'Chưa kiểm - không tồn',
      InventoryCheckSaleSheetFilter.difference => 'Chênh lệch',
    };
  }

  /// Màu của chip bộ lọc trạng thái — theo đúng nghĩa của trạng thái:
  /// đã kiểm (xanh), chưa kiểm (vàng), chênh lệch (đỏ), tất cả (xám).
  Color _sheetFilterColor(InventoryCheckSaleState state) {
    return switch (state.sheetFilter) {
      InventoryCheckSaleSheetFilter.counted => AppColors.stateSuccessColor,
      InventoryCheckSaleSheetFilter.notCounted => AppColors.stateWarningColor,
      InventoryCheckSaleSheetFilter.notCountedInStock =>
        AppColors.stateWarningColor,
      InventoryCheckSaleSheetFilter.notCountedOutStock =>
        AppColors.stateWarningColor,
      InventoryCheckSaleSheetFilter.difference => AppColors.stateErrorColor,
      _ => AppColors.gray,
    };
  }

  /// Số liệu hiển thị cạnh icon danh sách sản phẩm.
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
        return '${state.scopedItemCount}';
      case InventoryCheckSaleSheetFilter.counted:
      case InventoryCheckSaleSheetFilter.notCounted:
      case InventoryCheckSaleSheetFilter.notCountedInStock:
      case InventoryCheckSaleSheetFilter.notCountedOutStock:
        return '${state.filteredCountedCount}/${state.visibleSheetItems.length}';
      case InventoryCheckSaleSheetFilter.difference:
        final total = _formatQty(state.scopedDifferenceQuantity);
        return '${state.filteredCountedDifferenceCount}/$total';
    }
  }

  /// Format số lượng — bỏ phần thập phân `,00` nếu là số nguyên.
  static String _formatQty(num? value) {
    if (value == null) return '0';
    if (value == value.roundToDouble()) return value.toStringAsFixed(0);
    return value.toStringAsFixed(2);
  }

  /// Mở bottom sheet bộ lọc sản phẩm (trạng thái kiểm kê).
  void _showFilterSheet() {
    final state = bloc.state;
    InventoryCheckSaleSheetFilterSheet.show(
      context,
      initialFilter: state.sheetFilter ?? InventoryCheckSaleSheetFilter.all,
      filterCounts: state.scopedFilterCounts,
      onApply: (filter) {
        bloc.add(InventoryCheckSaleEvent.filterSheet(filter));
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

/// Hàng hiển thị từ khoá đang tìm trên danh sách sản phẩm.
///
/// Chỉ hiện khi đang có từ khoá (gõ tay / quét mã dự án). Bấm vào chip để
/// mở lại ô tìm kiếm với từ khoá cũ đã nạp sẵn mà sửa; bấm "Xoá" để bỏ lọc
/// ngay, không phải mở ô tìm kiếm rồi bấm đóng.
class _ActiveSearchBar extends StatelessWidget {
  const _ActiveSearchBar({
    required this.keyword,
    required this.onTap,
    required this.onClear,
  });

  /// Từ khoá đang áp dụng (đã trim).
  final String keyword;

  /// Bấm vào chip → mở lại ô tìm kiếm để sửa từ khoá.
  final VoidCallback onTap;

  /// Bấm Xoá → bỏ lọc từ khoá.
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          Flexible(
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryERP.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.primaryERP.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.search,
                      size: 14,
                      color: AppColors.primaryERP,
                    ),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        keyword,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryERP,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.edit,
                      size: 12,
                      color: AppColors.primaryERP,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          TextButton.icon(
            onPressed: onClear,
            icon: const Icon(Icons.close, size: 15),
            label: const Text('Xoá'),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primaryERP,
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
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
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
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
              hintText: 'Mã sản phẩm / mã nội bộ',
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

/// Controller của ô quét: giữ 2 mã và tô màu khác nhau cho từng mã.
///
/// Mã sản phẩm (mã gốc in trên tem hàng) tô màu nhấn, mã nội bộ (mã mới dùng
/// để quét) tô xám để người dùng phân biệt ngay trên cùng một dòng.
class _ScanCodeController extends TextEditingController {
  /// Mã sản phẩm gốc (null = chưa có).
  String? _productCode;

  /// Mã nội bộ / mã mới (null = chưa có).
  String? _newCode;

  /// Gán 2 mã và hiển thị dạng `mã sản phẩm - mã nội bộ`.
  void setCodes({String? productCode, String? newCode}) {
    _productCode = (productCode ?? '').trim();
    _newCode = (newCode ?? '').trim();
    text = [
      if (_productCode!.isNotEmpty) _productCode,
      if (_newCode!.isNotEmpty) _newCode,
    ].join(' - ');
    selection = TextSelection.collapsed(offset: text.length);
  }

  /// Xoá nội dung và bỏ màu phân biệt của lượt quét trước.
  @override
  void clear() {
    _productCode = null;
    _newCode = null;
    super.clear();
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final old = (_productCode ?? '').trim();
    final inner = (_newCode ?? '').trim();

    // Chỉ tô màu khi nội dung hiện tại đúng chuỗi vừa set (gõ tay / xoá /
    // đổi mã thì hiển thị nguyên văn, không bao giờ cắt chuỗi ngoài độ dài).
    final expected = [
      if (old.isNotEmpty) old,
      if (inner.isNotEmpty) inner,
    ].join(' - ');
    if (old.isEmpty || inner.isEmpty || text != expected) {
      return TextSpan(text: text, style: style);
    }

    final separator = text.substring(old.length, text.length - inner.length);
    return TextSpan(
      style: style,
      children: [
        TextSpan(
          text: old,
          style: const TextStyle(color: AppColors.secondaryERP),
        ),
        TextSpan(text: separator, style: style),
        TextSpan(
          text: inner,
          style: const TextStyle(color: AppColors.gray),
        ),
      ],
    );
  }
}

/// Nút chuyển tab Nhóm SP / Vị trí / Sản phẩm (dạng stepper thu nhỏ).
class _SheetTabButton extends StatelessWidget {
  const _SheetTabButton({
    required this.step,
    required this.label,
    required this.isActive,
    required this.isDone,
    required this.onTap,
  });

  /// Số thứ tự bước (1 → 3).
  final int step;

  /// Nhãn tab.
  final String label;

  /// Tab đang active.
  final bool isActive;

  /// Bước đã hoàn thành (đã chọn nhóm / vị trí) → tô màu xanh.
  final bool isDone;

  /// Callback khi bấm tab.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final activeColor = isDone
        ? AppColors.stateSuccessColor
        : AppColors.primaryERP;
    final color = isActive
        ? activeColor
        : isDone
        ? AppColors.stateSuccessColor
        : AppColors.gray;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isActive ? AppColors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Vòng tròn số bước: đã xong hiện dấu check.
              Container(
                width: 17,
                height: 17,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color.withValues(
                    alpha: isActive || isDone ? 0.16 : 0.1,
                  ),
                  shape: BoxShape.circle,
                ),
                child: isDone
                    ? Icon(Icons.check, size: 11, color: color)
                    : Text(
                        '$step',
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          color: color,
                        ),
                      ),
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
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
      // Top 12 cách ô quét phía trên; bottom 12 cách card đầu tiên bên dưới
      // (danh sách còn cộng thêm padding top 12 nên tổng khoảng nút→card là
      // 24, khớp nhịp dọc 12 của cả màn).
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 12),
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

/// Ô thông tin nổi bật trong dialog xác nhận chuyển vị trí.
class _DialogInfoBox extends StatelessWidget {
  const _DialogInfoBox({
    required this.label,
    required this.value,
    this.subtitle,
  });

  final String label;
  final String value;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: AppColors.gray),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.secondaryERP,
            ),
          ),
          if ((subtitle ?? '').isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.enableText,
                height: 1.25,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Dòng vị trí nổi bật bằng màu trong dialog xác nhận chuyển vị trí.
class _DialogLocationRow extends StatelessWidget {
  const _DialogLocationRow({
    required this.label,
    required this.location,
    required this.color,
  });

  final String label;
  final String location;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        children: [
          Icon(Icons.place_outlined, size: 16, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 10.5, color: AppColors.gray),
                ),
                const SizedBox(height: 2),
                Text(
                  location,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: color,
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

/// Trạng thái rỗng khi danh sách sản phẩm không có dòng nào khớp lọc.
class _EmptyItems extends StatelessWidget {
  const _EmptyItems({this.hasKeywordFilter = false, this.onClearKeyword});

  /// Đang có từ khoá lọc danh sách (gõ tay / quét mã dự án) hay không.
  final bool hasKeywordFilter;

  /// Callback bỏ lọc từ khoá — chỉ truyền khi [hasKeywordFilter] là `true`.
  final VoidCallback? onClearKeyword;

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
          Text(
            hasKeywordFilter
                ? 'Không có sản phẩm nào khớp từ khoá đang lọc'
                : 'Chưa có sản phẩm nào trong phiếu kiểm kê',
            style: const TextStyle(color: AppColors.gray, fontSize: 13),
            textAlign: TextAlign.center,
          ),
          if (hasKeywordFilter && onClearKeyword != null) ...[
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: onClearKeyword,
              icon: const Icon(Icons.close, size: 16),
              label: const Text('Bỏ lọc từ khoá'),
            ),
          ],
        ],
      ),
    );
  }
}
