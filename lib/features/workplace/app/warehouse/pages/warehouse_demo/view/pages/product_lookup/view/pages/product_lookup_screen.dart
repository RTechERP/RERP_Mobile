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
import 'package:rtc_erp/common/utils/snack_bar_helper.dart';
import 'package:rtc_erp/common/utils/navigation/navigation_utils.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/rental_vehicle/view/widgets/list_header.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/bloc/product_lookup_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_card.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_filter_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_location_drawer.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_skeleton.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/widgets/sale_gdn_empty_view.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/widgets/sale_gdn_error_view.dart';
import 'package:rtc_erp/routes/route_names.dart';

/// Màn "Tra cứu": tìm sản phẩm trong kho demo theo cây vị trí
/// (Kệ → Giá → Vị trí) và theo từ khoá (mã / tên SP, serial, mã QR).
class ProductLookupScreen extends StatefulWidget {
  const ProductLookupScreen({super.key});

  @override
  State<ProductLookupScreen> createState() => _ProductLookupScreenState();
}

class _ProductLookupScreenState
    extends
        BaseShareState<
          ProductLookupScreen,
          ProductLookupEvent,
          ProductLookupState,
          ProductLookupBloc
        > {
  /// Key của Scaffold — dùng để mở drawer vị trí tự động khi vào màn.
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  /// Yêu cầu mở drawer sơ đồ vị trí đã xử lý gần nhất.
  ///
  /// Dùng để không mở lại drawer khi state đổi vì lý do khác (vd. hiện thông
  /// báo kết quả quét).
  int _handledDrawerRequestId = 0;

  /// Subscription nhận mã quét từ phần cứng PDA (nút trigger).
  ///
  /// Mã quét được đưa vào cùng event [ProductLookupEvent.scanQr] như khi quét
  /// bằng camera, nên kết quả xử lý hoàn toàn giống nhau.
  StreamSubscription<Map<String, dynamic>>? _scanSub;

  @override
  void initState() {
    super.initState();

    /// Bloc là singleton dùng chung giữa các màn → vào lại màn từ menu chức
    /// năng phải xoá bộ lọc vị trí cũ để quay về mặc định "vị trí chưa gán".
    bloc.add(const ProductLookupEvent.fetch(resetFilter: true));

    /// Máy PDA quét bằng nút trigger thay vì camera → nghe mã quét trực tiếp.
    _scanSub = PdaHelper.scanStream.listen(_handleScanEvent);
  }

  @override
  void dispose() {
    _scanSub?.cancel();
    super.dispose();
  }

  /// Nhận sự kiện quét từ phần cứng PDA.
  ///
  /// Sự kiện bấm nút trigger không mang mã (mã đến ở event kế tiếp) nên bỏ qua.
  void _handleScanEvent(Map<String, dynamic> event) {
    if (!mounted) return;
    if (event.containsKey('keyEvent')) return;

    final code = event['code']?.toString().trim();
    if (code == null || code.isEmpty) return;

    bloc.add(ProductLookupEvent.scanQr(code));
  }

  /// Mở drawer sơ đồ vị trí kho.
  void _openDrawer() {
    if (!mounted) return;
    _scaffoldKey.currentState?.openEndDrawer();
  }

  /// Mở trang quét QR để tra cứu nhanh vị trí bằng mã vị trí / mã QR SP.
  ///
  /// Trên máy PDA, đầu đọc mã của máy hoạt động qua nút quét (trigger) chứ
  /// không qua camera → nhắc người dùng dùng trigger thay vì mở trang quét.
  Future<void> _openScanner() async {
    if (await PdaHelper.isPdaDevice()) {
      if (!mounted) return;
      showMessage(
        context,
        'Thiết bị PDA: vui lòng dùng nút quét (trigger) trên máy để quét mã',
        type: SnackBarType.info,
      );
      return;
    }

    if (!mounted) return;
    final code = await QrBarcodeScannerPage.open(
      context,
      scanMode: ScanMode.all,
      title: 'Quét mã vị trí / mã QR',
    );
    if (!mounted || code == null || code.trim().isEmpty) return;
    bloc.add(ProductLookupEvent.scanQr(code));
  }

  /// Mở bottom sheet bộ lọc (Kệ / Giá / Vị trí / từ khoá).
  Future<void> _openFilterSheet() async {
    final state = bloc.state;

    await ProductLookupFilterSheet.show(
      context,
      racks: state.racks,
      shelves: state.allShelves,
      locations: state.allLocations,
      selectedRackId: state.selectedRackId,
      selectedShelfId: state.selectedShelfId,
      selectedLocationId: state.selectedLocationId,
      initialKeyword: state.keyword,
      onApply:
          ({
            required int? rackId,
            required int? shelfId,
            required int? locationId,
            required String keyword,
          }) {
            bloc.add(
              ProductLookupEvent.applyFilter(
                rackId: rackId,
                shelfId: shelfId,
                locationId: locationId,
                keyword: keyword,
              ),
            );
          },
    );
  }

  @override
  Widget renderUI(BuildContext context) {
    return BaseScaffold(
      scaffoldKey: _scaffoldKey,
      appBar: AppBarCommon(
        centerTitle: false,
        title: const Text('Vị trí sản phẩm'),
        onBackTap: () => onBack(context),
        actions: [
          BlocBuilder<ProductLookupBloc, ProductLookupState>(
            bloc: bloc,
            buildWhen: (prev, curr) =>
                prev.status != curr.status ||
                prev.isScanning != curr.isScanning ||
                prev.scannedLocationId != curr.scannedLocationId,
            builder: (context, state) {
              final isReady =
                  state.status == BaseStateStatus.success &&
                  state.allProducts.isNotEmpty;

              /// Chưa tải xong dữ liệu kho → ẩn hẳn nút quét.
              if (!isReady) return const SizedBox.shrink();

              final hasScanned = state.scannedLocationId != null;

              return IconButton(
                icon: Icon(
                  Icons.qr_code_scanner_outlined,
                  color: hasScanned ? AppColors.primaryERP : null,
                ),
                tooltip: 'Quét mã vị trí / mã QR',
                onPressed: state.isScanning ? null : _openScanner,
              );
            },
          ),
          BlocBuilder<ProductLookupBloc, ProductLookupState>(
            bloc: bloc,
            buildWhen: (prev, curr) =>
                prev.hasLocationFilter != curr.hasLocationFilter,
            builder: (context, state) => IconButton(
              icon: Icon(
                Icons.account_tree_outlined,
                color: state.hasLocationFilter ? AppColors.primaryERP : null,
              ),
              tooltip: 'Sơ đồ vị trí kho',
              onPressed: _openDrawer,
            ),
          ),
          BlocBuilder<ProductLookupBloc, ProductLookupState>(
            bloc: bloc,
            buildWhen: (prev, curr) =>
                prev.hasLocationFilter != curr.hasLocationFilter ||
                prev.keyword != curr.keyword,
            builder: (context, state) => IconButton(
              icon: Icon(
                Icons.filter_alt_outlined,
                color:
                    state.hasLocationFilter || state.keyword.trim().isNotEmpty
                    ? AppColors.primaryERP
                    : null,
              ),
              tooltip: 'Bộ lọc',
              onPressed: _openFilterSheet,
            ),
          ),
        ],
      ),
      endDrawer: BlocBuilder<ProductLookupBloc, ProductLookupState>(
        bloc: bloc,
        buildWhen: (prev, curr) =>
            prev.status != curr.status ||
            prev.rackList != curr.rackList ||
            prev.shelfList != curr.shelfList ||
            prev.locationList != curr.locationList ||
            prev.shelvesByRack != curr.shelvesByRack ||
            prev.locationsByShelf != curr.locationsByShelf ||
            prev.locationCounts != curr.locationCounts ||
            prev.rackCounts != curr.rackCounts ||
            prev.shelfCounts != curr.shelfCounts ||
            prev.unassignedProductCount != curr.unassignedProductCount ||
            prev.unassignedLocationCount != curr.unassignedLocationCount ||
            prev.totalProductCount != curr.totalProductCount ||
            prev.selectedRackId != curr.selectedRackId ||
            prev.selectedShelfId != curr.selectedShelfId ||
            prev.selectedLocationId != curr.selectedLocationId ||
            prev.onlyUnassigned != curr.onlyUnassigned ||
            prev.drawerSearchKeyword != curr.drawerSearchKeyword ||
            prev.drawerSearchRequestId != curr.drawerSearchRequestId,
        builder: (context, state) => ProductLookupLocationDrawer(
          racks: state.racks,
          shelves: state.allShelves,
          locations: state.allLocations,
          shelvesByRack: state.shelvesByRack,
          locationsByShelf: state.locationsByShelf,
          productCountOfLocation: state.productCountOf,
          productCountOfRack: state.rackProductCount,
          productCountOfShelf: state.shelfProductCount,
          unassignedProductCount: state.unassignedProductCount,
          unassignedLocationCount: state.unassignedLocationCount,
          unassignedLocations: state.unassignedLocations,
          totalProductCount: state.totalProductCount,
          selectedRackId: state.selectedRackId,
          selectedShelfId: state.selectedShelfId,
          selectedLocationId: state.selectedLocationId,
          onlyUnassigned: state.onlyUnassigned,
          isLoading: state.status == BaseStateStatus.loading,
          initialSearchKeyword: state.drawerSearchKeyword,
          searchRequestId: state.drawerSearchRequestId,
          onSearchApplied: () =>
              bloc.add(const ProductLookupEvent.clearDrawerSearch()),
          onSelect:
              ({
                required int? rackId,
                required int? shelfId,
                required int? locationId,
                required bool onlyUnassigned,
              }) {
                bloc.add(
                  ProductLookupEvent.applyLocationFilter(
                    rackId: rackId,
                    shelfId: shelfId,
                    locationId: locationId,
                    onlyUnassigned: onlyUnassigned,
                  ),
                );
              },
        ),
      ),
      floatingActionButton: BlocBuilder<ProductLookupBloc, ProductLookupState>(
        bloc: bloc,
        buildWhen: (prev, curr) =>
            prev.status != curr.status ||
            prev.visibleItems != curr.visibleItems,
        builder: (context, state) {
          final isReady =
              state.status == BaseStateStatus.success &&
              state.visibleItems.isNotEmpty;

          /// Chưa có sản phẩm nào → ẩn hẳn nút chuyển vị trí.
          if (!isReady) return const SizedBox.shrink();

          return FloatingActionButton(
            onPressed: () => context.push(
              RouteNames.warehouseDemoProductLocationTransfer,
            ),
            backgroundColor: AppColors.primaryERP,
            foregroundColor: Colors.white,
            elevation: 6,
            shape: const CircleBorder(),
            tooltip: 'Chuyển vị trí',
            child: const Icon(Icons.swap_horiz_rounded, size: 28),
          );
        },
      ),
      body: BlocListener<ProductLookupBloc, ProductLookupState>(
        bloc: bloc,
        listenWhen: (prev, curr) =>
            prev.scanMessage != curr.scanMessage ||
            prev.isScanning != curr.isScanning ||
            prev.drawerSearchRequestId != curr.drawerSearchRequestId,
        listener: (context, state) {
          final message = state.scanMessage;
          if (message != null && message.isNotEmpty) {
            context.showMessage(message, type: SnackBarType.error);
            bloc.add(const ProductLookupEvent.clearScanMessage());
          }

          /// Mã quét khớp nhiều vị trí → mở drawer sơ đồ vị trí, mã đã quét
          /// được điền sẵn vào ô tìm kiếm (không tự chọn vị trí nào).
          if (state.drawerSearchRequestId > _handledDrawerRequestId) {
            _handledDrawerRequestId = state.drawerSearchRequestId;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              _openDrawer();
            });
          }
        },
        child: Stack(
          children: [
            _buildContent(),
            BlocBuilder<ProductLookupBloc, ProductLookupState>(
              bloc: bloc,
              buildWhen: (prev, curr) => prev.isScanning != curr.isScanning,
              builder: (context, state) => state.isScanning
                  ? const Positioned.fill(
                      child: Center(
                        child: SizedBox(
                          width: 26,
                          height: 26,
                          child: CircularProgressIndicator(strokeWidth: 2.5),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  /// Nội dung chính: loading / lỗi / danh sách sản phẩm tra cứu được.
  Widget _buildContent() {
    return blocBuilder((context, state) {
      if (state.status == BaseStateStatus.loading) {
        return const ProductLookupSkeletonList();
      }
      if (state.status == BaseStateStatus.failed && state.allProducts.isEmpty) {
        return SaleGdnErrorView(
          message: state.message ?? 'Đã xảy ra lỗi',
          onRetry: () => bloc.add(const ProductLookupEvent.fetch()),
        );
      }

      return BlocBuilder<ProductLookupBloc, ProductLookupState>(
        bloc: bloc,
        builder: (context, state) => _buildList(context, state),
      );
    });
  }

  /// Đường dẫn vị trí đang áp dụng, hiển thị trong [ListHeader].
  ///
  /// Chỉ cấp kệ hiện mã đầy đủ (vd. `HN.DEMO.K1 - Kệ 1`), các cấp con
  /// (tầng, vị trí) chỉ hiện tên vì mã đã có ở node kệ cha.
  ///
  /// Trả về null khi không có bộ lọc vị trí nào.
  String? _buildLocationLabel(ProductLookupState state) {
    final parts = <String>[
      if (state.onlyUnassigned)
        'Vị trí chưa gán'
      else ...[
        if (state.selectedRack != null) state.selectedRack!.codeNameLabel,
        if (state.selectedShelf != null) state.selectedShelf!.nameLabel,
        if (state.selectedLocation != null) state.selectedLocation!.nameLabel,
      ],
      if (state.keyword.trim().isNotEmpty) '"${state.keyword.trim()}"',
    ];

    if (parts.isEmpty) return null;
    return parts.join(' › ');
  }

  /// Danh sách sản phẩm tra cứu được.
  Widget _buildList(BuildContext context, ProductLookupState state) {
    final items = state.visibleItems;

    return Column(
      children: [
        ListHeader(
          total: items.length,
          dateStart: null,
          dateEnd: null,
          isSearching: state.keyword.trim().isNotEmpty,
          unitLabel: 'sản phẩm',
          trailing: _buildQrChip(state.visibleQrCount),
          locationLabel: _buildLocationLabel(state),
          onClearLocation: () {
            bloc.add(
              const ProductLookupEvent.applyFilter(
                rackId: null,
                shelfId: null,
                locationId: null,
                keyword: '',
              ),
            );
          },
        ),
        Expanded(
          child: items.isEmpty
              ? SaleGdnEmptyView(
                  message:
                      state.hasLocationFilter || state.keyword.trim().isNotEmpty
                      ? 'Không tìm thấy sản phẩm phù hợp'
                      : 'Kho chưa có sản phẩm nào',
                )
              : RefreshIndicator(
                  onRefresh: () async =>
                      bloc.add(const ProductLookupEvent.fetch()),
                  child: ListView.separated(
                    /// Padding dưới chừa chỗ cho nút FAB chuyển vị trí.
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 80),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) => ProductLookupCard(
                      item: items[index],
                      unassignedLocationIds: state.unassignedLocationIds,
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  /// Chip tổng số mã QR đang hiển thị — nằm bên phải trong [ListHeader].
  Widget _buildQrChip(int qrCount) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.qr_code_2_outlined,
            size: 14,
            color: AppColors.primaryERP,
          ),
          const SizedBox(width: 6),
          Text(
            '$qrCount mã QR',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryERP,
            ),
          ),
        ],
      ),
    );
  }
}
