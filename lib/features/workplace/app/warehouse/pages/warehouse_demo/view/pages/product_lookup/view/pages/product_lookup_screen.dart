import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rtc_erp/base/bloc/bloc_status.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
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

/// Màn "Tra cứu": tìm sản phẩm trong kho demo theo cây vị trí
/// (Kệ → Giá → Vị trí) và theo từ khoá (mã / tên SP, serial, mã QR).
class ProductLookupScreen extends StatefulWidget {
  const ProductLookupScreen({super.key});

  @override
  State<ProductLookupScreen> createState() => _ProductLookupScreenState();
}

class _ProductLookupScreenState
    extends
        BaseState<
          ProductLookupScreen,
          ProductLookupEvent,
          ProductLookupState,
          ProductLookupBloc
        > {
  /// Key của Scaffold — dùng để mở drawer vị trí tự động khi vào màn.
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    bloc.add(const ProductLookupEvent.fetch());

    // Mở drawer sơ đồ vị trí ngay khi vào màn để người dùng chọn vị trí trước.
    WidgetsBinding.instance.addPostFrameCallback((_) => _openDrawer());
  }

  /// Mở drawer sơ đồ vị trí kho.
  void _openDrawer() {
    if (!mounted) return;
    _scaffoldKey.currentState?.openEndDrawer();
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
      onApply: ({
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
                color: state.hasLocationFilter || state.keyword.trim().isNotEmpty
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
            prev.onlyUnassigned != curr.onlyUnassigned,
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
          onSelect: ({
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
      body: _buildContent(),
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
  /// Trả về null khi không có bộ lọc vị trí nào.
  String? _buildLocationLabel(ProductLookupState state) {
    final parts = <String>[
      if (state.onlyUnassigned)
        'Vị trí chưa gán'
      else ...[
        if (state.selectedRack != null) state.selectedRack!.nameLabel,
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

    if (items.isEmpty) {
      return SaleGdnEmptyView(
        message: state.hasLocationFilter || state.keyword.trim().isNotEmpty
            ? 'Không tìm thấy sản phẩm phù hợp'
            : 'Kho chưa có sản phẩm nào',
      );
    }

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
          child: RefreshIndicator(
            onRefresh: () async => bloc.add(const ProductLookupEvent.fetch()),
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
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
