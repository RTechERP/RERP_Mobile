import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rtc_erp/base/bloc/bloc_status.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/utils/navigation/navigation_utils.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/rental_vehicle/view/widgets/list_header.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/bloc/product_lookup_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_card.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_filter_sheet.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_location_drawer.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_skeleton.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/widgets/sale_gdn_empty_view.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/widgets/sale_gdn_error_view.dart';

/// Màn "Tra cứu": tìm sản phẩm trong kho sale theo sơ đồ vị trí
/// (Khu vực → Kệ / Dãy → Tầng → Hàng / Pallet → Vị trí) và theo từ khoá.
class ProductLookupSaleScreen extends StatefulWidget {
  const ProductLookupSaleScreen({super.key});

  @override
  State<ProductLookupSaleScreen> createState() =>
      _ProductLookupSaleScreenState();
}

class _ProductLookupSaleScreenState
    extends
        BaseShareState<
          ProductLookupSaleScreen,
          ProductLookupSaleEvent,
          ProductLookupSaleState,
          ProductLookupSaleBloc
        > {
  /// Key của Scaffold — dùng để mở drawer vị trí tự động khi vào màn.
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();

    /// Bloc là singleton dùng chung → vào lại màn từ menu chức năng phải
    /// xoá bộ lọc cũ để quay về mặc định "tất cả trong kho".
    bloc.add(const ProductLookupSaleEvent.fetch(resetFilter: true));
  }

  /// Mở drawer sơ đồ vị trí kho.
  void _openDrawer() {
    if (!mounted) return;
    _scaffoldKey.currentState?.openEndDrawer();
  }

  /// Mở bottom sheet bộ lọc (từ khoá + bao gồm chưa gán vị trí).
  Future<void> _openFilterSheet() async {
    final state = bloc.state;
    final path = state.selectedLocationPathParts.join(' › ');

    await ProductLookupSaleFilterSheet.show(
      context,
      locationPath: path,
      initialKeyword: state.keyword,
      includeUnassigned: state.includeUnassigned,
      onApply: ({required String keyword, required bool includeUnassigned}) {
        bloc.add(
          ProductLookupSaleEvent.applyFilter(
            locationId: state.selectedLocationId,
            productGroupId: state.productGroupId,
            keyword: keyword,
            includeUnassigned: includeUnassigned,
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
          BlocBuilder<ProductLookupSaleBloc, ProductLookupSaleState>(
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
          BlocBuilder<ProductLookupSaleBloc, ProductLookupSaleState>(
            bloc: bloc,
            buildWhen: (prev, curr) =>
                prev.hasAnyFilter != curr.hasAnyFilter ||
                prev.keyword != curr.keyword ||
                prev.includeUnassigned != curr.includeUnassigned,
            builder: (context, state) => IconButton(
              icon: Icon(
                Icons.filter_alt_outlined,
                color: state.hasAnyFilter ? AppColors.primaryERP : null,
              ),
              tooltip: 'Bộ lọc',
              onPressed: _openFilterSheet,
            ),
          ),
        ],
      ),
      endDrawer: BlocBuilder<ProductLookupSaleBloc, ProductLookupSaleState>(
        bloc: bloc,
        buildWhen: (prev, curr) =>
            prev.status != curr.status ||
            prev.rootItems != curr.rootItems ||
            prev.totalProductCount != curr.totalProductCount ||
            prev.selectedLocationId != curr.selectedLocationId,
        builder: (context, state) => ProductLookupSaleLocationDrawer(
          rootItems: state.rootItems,
          productCountOf: state.productCountOf,
          selectedLocationId: state.selectedLocationId,
          totalProductCount: state.totalProductCount,
          isLoading: state.status == BaseStateStatus.loading,
          onSelect: (item) =>
              bloc.add(ProductLookupSaleEvent.selectLocation(item.locationId)),
        ),
      ),
      body: _buildContent(),
    );
  }

  /// Nội dung chính: loading / lỗi / danh sách sản phẩm tra cứu được.
  Widget _buildContent() {
    return blocBuilder((context, state) {
      /// Chỉ hiện skeleton khi chưa có dữ liệu gì để hiển thị. Khi đã có danh
      /// sách, việc tải lại theo bộ lọc mới giữ nguyên nội dung cũ thay vì
      /// nháy skeleton.
      if (state.status == BaseStateStatus.loading && state.products.isEmpty) {
        return const ProductLookupSaleSkeletonList();
      }
      if (state.status == BaseStateStatus.failed && state.products.isEmpty) {
        return SaleGdnErrorView(
          message: state.message ?? 'Đã xảy ra lỗi',
          onRetry: () => bloc.add(const ProductLookupSaleEvent.fetch()),
        );
      }

      return BlocBuilder<ProductLookupSaleBloc, ProductLookupSaleState>(
        bloc: bloc,
        builder: (context, state) => _buildList(context, state),
      );
    });
  }

  /// Đường dẫn vị trí đang áp dụng, hiển thị trong [ListHeader].
  ///
  /// Trả về null khi không có bộ lọc vị trí nào.
  String? _buildLocationLabel(ProductLookupSaleState state) {
    final parts = <String>[
      if (state.selectedLocationPathParts.isNotEmpty)
        state.selectedLocationPathParts.join(' › '),
      if (state.includeUnassigned) 'Bao gồm chưa gán vị trí',
      if (state.keyword.trim().isNotEmpty) '"${state.keyword.trim()}"',
    ];

    if (parts.isEmpty) return null;
    return parts.join(' › ');
  }

  /// Danh sách sản phẩm tra cứu được.
  Widget _buildList(BuildContext context, ProductLookupSaleState state) {
    final items = state.visibleItems;

    return Column(
      children: [
        ListHeader(
          total: items.length,
          dateStart: null,
          dateEnd: null,
          isSearching: state.keyword.trim().isNotEmpty,
          unitLabel: 'sản phẩm',
          locationLabel: _buildLocationLabel(state),
          onClearLocation: () {
            bloc.add(
              const ProductLookupSaleEvent.applyFilter(
                locationId: null,
                productGroupId: 0,
                keyword: '',
                includeUnassigned: false,
              ),
            );
          },
        ),
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(
                child: items.isEmpty
                    ? SaleGdnEmptyView(
                        message: state.hasAnyFilter
                            ? 'Không tìm thấy sản phẩm phù hợp'
                            : 'Kho chưa có sản phẩm nào',
                      )
                    : RefreshIndicator(
                        onRefresh: () async =>
                            bloc.add(const ProductLookupSaleEvent.fetch()),
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(12, 10, 12, 20),
                          itemCount: items.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) =>
                              ProductLookupSaleCard(item: items[index]),
                        ),
                      ),
              ),

              /// Đang tải lại theo bộ lọc mới → phủ lớp mờ + spinner thay vì
              /// để dữ liệu cũ tự dưng nhảy sang dữ liệu mới.
              if (state.isProductsLoading)
                const Positioned.fill(child: ProductLookupSaleLoadingOverlay()),
            ],
          ),
        ),
      ],
    );
  }
}
