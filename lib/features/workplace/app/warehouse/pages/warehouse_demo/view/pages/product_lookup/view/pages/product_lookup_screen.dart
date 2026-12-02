import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rtc_erp/base/bloc/bloc_status.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/utils/navigation/navigation_utils.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/bloc/product_lookup_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_card.dart';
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
  late final TextEditingController _searchController;

  /// Key của Scaffold — dùng để mở drawer vị trí tự động khi vào màn.
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  /// Timer debounce tìm kiếm — tránh dựng lại list ở mỗi ký tự gõ.
  Timer? _searchDebounce;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    bloc.add(const ProductLookupEvent.fetch());

    // Mở drawer sơ đồ vị trí ngay khi vào màn để người dùng chọn vị trí trước.
    WidgetsBinding.instance.addPostFrameCallback((_) => _openDrawer());
  }

  /// Mở drawer sơ đồ vị trí kho.
  void _openDrawer() {
    if (!mounted) return;
    _scaffoldKey.currentState?.openEndDrawer();
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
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
        return const Column(
          children: [
            SizedBox(height: 62),
            Expanded(child: ProductLookupSkeletonList()),
          ],
        );
      }
      if (state.status == BaseStateStatus.failed && state.allProducts.isEmpty) {
        return SaleGdnErrorView(
          message: state.message ?? 'Đã xảy ra lỗi',
          onRetry: () => bloc.add(const ProductLookupEvent.fetch()),
        );
      }

      return Column(
        children: [
          _buildSearchBar(context, state),
          _buildLocationFilterBar(context, state),
          /// Danh sách sản phẩm tách riêng `BlocBuilder` để đổi từ khoá /
          /// bộ lọc không dựng lại thanh filter & ô tìm kiếm.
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

  /// Ô tìm kiếm theo từ khoá.
  Widget _buildSearchBar(BuildContext context, ProductLookupState state) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
      child: TextField(
        controller: _searchController,
        textInputAction: TextInputAction.search,
        onChanged: _onSearchChanged,
        onSubmitted: (value) => bloc.add(ProductLookupEvent.search(value)),
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          hintText: 'Mã SP, tên SP, serial, mã QR, mã vị trí...',
          hintStyle: const TextStyle(color: AppColors.hintText, fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: AppColors.gray, size: 20),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 36,
            minHeight: 36,
          ),
          suffixIcon: state.keyword.isEmpty
              ? const SizedBox.shrink()
              : IconButton(
                  icon: const Icon(
                    Icons.close,
                    color: AppColors.gray,
                    size: 18,
                  ),
                  onPressed: () {
                    _searchDebounce?.cancel();
                    _searchController.clear();
                    bloc.add(const ProductLookupEvent.search(''));
                  },
                ),
          isDense: true,
          filled: true,
          fillColor: AppColors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.borderColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primaryERP, width: 1.5),
          ),
        ),
      ),
    );
  }

  /// Gõ tìm kiếm — debounce 300ms trước khi áp dụng bộ lọc.
  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      bloc.add(ProductLookupEvent.search(value));
    });
  }

  /// Thanh hiển thị bộ lọc vị trí đang áp dụng.
  Widget _buildLocationFilterBar(
    BuildContext context,
    ProductLookupState state,
  ) {
    if (!state.hasLocationFilter) return const SizedBox.shrink();

    final parts = <String>[
      if (state.onlyUnassigned)
        'Vị trí chưa gán'
      else ...[
        if (state.selectedRack != null)
          'Kệ: ${state.selectedRack!.name ?? state.selectedRack!.code ?? '--'}',
        if (state.selectedShelf != null)
          'Giá: ${state.selectedShelf!.code ?? state.selectedShelf!.name ?? '--'}',
        if (state.selectedLocation != null)
          'Vị trí: ${state.selectedLocation!.locationCode ?? '--'}',
      ],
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
                onTap: () => bloc.add(
                  const ProductLookupEvent.applyLocationFilter(
                    rackId: null,
                    shelfId: null,
                    locationId: null,
                  ),
                ),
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
