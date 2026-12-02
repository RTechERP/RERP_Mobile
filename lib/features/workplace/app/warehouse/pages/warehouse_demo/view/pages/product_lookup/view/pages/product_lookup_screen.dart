import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rtc_erp/base/bloc/bloc_status.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/utils/navigation/navigation_utils.dart';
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
        title: const Text('Tra cứu sản phẩm'),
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

      return Column(
        children: [
          _buildLocationFilterBar(context, state),
          /// Danh sách sản phẩm tách riêng `BlocBuilder` để đổi bộ lọc
          /// không dựng lại thanh filter.
          Expanded(
            child: BlocBuilder<ProductLookupBloc, ProductLookupState>(
              bloc: bloc,
              buildWhen: (prev, curr) =>
                  prev.visibleItems != curr.visibleItems ||
                  prev.unassignedLocationIdSet != curr.unassignedLocationIdSet,
              builder: (context, state) => _buildList(context, state),
            ),
          ),
        ],
      );
    });
  }

  /// Thanh hiển thị bộ lọc vị trí đang áp dụng.
  Widget _buildLocationFilterBar(
    BuildContext context,
    ProductLookupState state,
  ) {
    if (!state.hasLocationFilter && state.keyword.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    final parts = <String>[
      if (state.onlyUnassigned)
        'Vị trí chưa gán'
      else ...[
        if (state.selectedRack != null) 'Kệ: ${state.selectedRack!.displayLabel}',
        if (state.selectedShelf != null)
          'Giá: ${state.selectedShelf!.displayLabel}',
        if (state.selectedLocation != null)
          'Vị trí: ${state.selectedLocation!.displayLabel}',
      ],
      if (state.keyword.trim().isNotEmpty) '"${state.keyword.trim()}"',
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: AnimatedSize(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: Container(
          padding: const EdgeInsets.fromLTRB(10, 8, 6, 8),
          decoration: BoxDecoration(
            color: AppColors.colorMainSecondary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.place_outlined,
                size: 15,
                color: AppColors.secondaryERP,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  child: Text(
                    parts.join(' › '),
                    key: ValueKey(parts.join(' › ')),
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.secondaryERP,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  bloc.add(
                    const ProductLookupEvent.applyFilter(
                      rackId: null,
                      shelfId: null,
                      locationId: null,
                      keyword: '',
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(20),
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(
                    Icons.close,
                    size: 15,
                    color: AppColors.secondaryERP,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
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

    return RefreshIndicator(
      onRefresh: () async => bloc.add(const ProductLookupEvent.fetch()),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
        itemCount: items.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          if (index == 0) {
            return _ResultHeader(total: items.length);
          }
          return ProductLookupCard(
            item: items[index - 1],
            unassignedLocationIds: state.unassignedLocationIds,
          );
        },
      ),
    );
  }
}

/// Header kết quả: tổng số sản phẩm tìm được.
class _ResultHeader extends StatelessWidget {
  const _ResultHeader({required this.total});

  /// Tổng số sản phẩm tìm được.
  final int total;

  @override
  Widget build(BuildContext context) {
    return Text(
      'Tìm thấy $total sản phẩm',
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: AppColors.heading,
      ),
    );
  }
}
