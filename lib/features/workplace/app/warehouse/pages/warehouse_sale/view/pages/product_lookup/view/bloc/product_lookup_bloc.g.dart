// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_lookup_bloc.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ProductLookupSaleStateCWProxy {
  ProductLookupSaleState status(BaseStateStatus status);

  ProductLookupSaleState message(String? message);

  ProductLookupSaleState locations(List<SaleLocationNode> locations);

  ProductLookupSaleState products(List<SaleProduct> products);

  ProductLookupSaleState rootItems(List<SaleLocationTreeItem> rootItems);

  ProductLookupSaleState nodeById(Map<int, SaleLocationNode> nodeById);

  ProductLookupSaleState totalProductCount(int totalProductCount);

  ProductLookupSaleState visibleItems(List<SaleProduct> visibleItems);

  ProductLookupSaleState keyword(String keyword);

  ProductLookupSaleState productGroupId(int productGroupId);

  ProductLookupSaleState selectedLocationId(int? selectedLocationId);

  ProductLookupSaleState includeUnassigned(bool includeUnassigned);

  ProductLookupSaleState isProductsLoading(bool isProductsLoading);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ProductLookupSaleState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ProductLookupSaleState(...).copyWith(id: 12, name: "My name")
  /// ````
  ProductLookupSaleState call({
    BaseStateStatus? status,
    String? message,
    List<SaleLocationNode>? locations,
    List<SaleProduct>? products,
    List<SaleLocationTreeItem>? rootItems,
    Map<int, SaleLocationNode>? nodeById,
    int? totalProductCount,
    List<SaleProduct>? visibleItems,
    String? keyword,
    int? productGroupId,
    int? selectedLocationId,
    bool? includeUnassigned,
    bool? isProductsLoading,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfProductLookupSaleState.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfProductLookupSaleState.copyWith.fieldName(...)`
class _$ProductLookupSaleStateCWProxyImpl
    implements _$ProductLookupSaleStateCWProxy {
  const _$ProductLookupSaleStateCWProxyImpl(this._value);

  final ProductLookupSaleState _value;

  @override
  ProductLookupSaleState status(BaseStateStatus status) => this(status: status);

  @override
  ProductLookupSaleState message(String? message) => this(message: message);

  @override
  ProductLookupSaleState locations(List<SaleLocationNode> locations) =>
      this(locations: locations);

  @override
  ProductLookupSaleState products(List<SaleProduct> products) =>
      this(products: products);

  @override
  ProductLookupSaleState rootItems(List<SaleLocationTreeItem> rootItems) =>
      this(rootItems: rootItems);

  @override
  ProductLookupSaleState nodeById(Map<int, SaleLocationNode> nodeById) =>
      this(nodeById: nodeById);

  @override
  ProductLookupSaleState totalProductCount(int totalProductCount) =>
      this(totalProductCount: totalProductCount);

  @override
  ProductLookupSaleState visibleItems(List<SaleProduct> visibleItems) =>
      this(visibleItems: visibleItems);

  @override
  ProductLookupSaleState keyword(String keyword) => this(keyword: keyword);

  @override
  ProductLookupSaleState productGroupId(int productGroupId) =>
      this(productGroupId: productGroupId);

  @override
  ProductLookupSaleState selectedLocationId(int? selectedLocationId) =>
      this(selectedLocationId: selectedLocationId);

  @override
  ProductLookupSaleState includeUnassigned(bool includeUnassigned) =>
      this(includeUnassigned: includeUnassigned);

  @override
  ProductLookupSaleState isProductsLoading(bool isProductsLoading) =>
      this(isProductsLoading: isProductsLoading);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ProductLookupSaleState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ProductLookupSaleState(...).copyWith(id: 12, name: "My name")
  /// ````
  ProductLookupSaleState call({
    Object? status = const $CopyWithPlaceholder(),
    Object? message = const $CopyWithPlaceholder(),
    Object? locations = const $CopyWithPlaceholder(),
    Object? products = const $CopyWithPlaceholder(),
    Object? rootItems = const $CopyWithPlaceholder(),
    Object? nodeById = const $CopyWithPlaceholder(),
    Object? totalProductCount = const $CopyWithPlaceholder(),
    Object? visibleItems = const $CopyWithPlaceholder(),
    Object? keyword = const $CopyWithPlaceholder(),
    Object? productGroupId = const $CopyWithPlaceholder(),
    Object? selectedLocationId = const $CopyWithPlaceholder(),
    Object? includeUnassigned = const $CopyWithPlaceholder(),
    Object? isProductsLoading = const $CopyWithPlaceholder(),
  }) {
    return ProductLookupSaleState(
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as BaseStateStatus,
      message: message == const $CopyWithPlaceholder()
          ? _value.message
          // ignore: cast_nullable_to_non_nullable
          : message as String?,
      locations: locations == const $CopyWithPlaceholder() || locations == null
          ? _value.locations
          // ignore: cast_nullable_to_non_nullable
          : locations as List<SaleLocationNode>,
      products: products == const $CopyWithPlaceholder() || products == null
          ? _value.products
          // ignore: cast_nullable_to_non_nullable
          : products as List<SaleProduct>,
      rootItems: rootItems == const $CopyWithPlaceholder() || rootItems == null
          ? _value.rootItems
          // ignore: cast_nullable_to_non_nullable
          : rootItems as List<SaleLocationTreeItem>,
      nodeById: nodeById == const $CopyWithPlaceholder() || nodeById == null
          ? _value.nodeById
          // ignore: cast_nullable_to_non_nullable
          : nodeById as Map<int, SaleLocationNode>,
      totalProductCount: totalProductCount == const $CopyWithPlaceholder() ||
              totalProductCount == null
          ? _value.totalProductCount
          // ignore: cast_nullable_to_non_nullable
          : totalProductCount as int,
      visibleItems:
          visibleItems == const $CopyWithPlaceholder() || visibleItems == null
              ? _value.visibleItems
              // ignore: cast_nullable_to_non_nullable
              : visibleItems as List<SaleProduct>,
      keyword: keyword == const $CopyWithPlaceholder() || keyword == null
          ? _value.keyword
          // ignore: cast_nullable_to_non_nullable
          : keyword as String,
      productGroupId: productGroupId == const $CopyWithPlaceholder() ||
              productGroupId == null
          ? _value.productGroupId
          // ignore: cast_nullable_to_non_nullable
          : productGroupId as int,
      selectedLocationId: selectedLocationId == const $CopyWithPlaceholder()
          ? _value.selectedLocationId
          // ignore: cast_nullable_to_non_nullable
          : selectedLocationId as int?,
      includeUnassigned: includeUnassigned == const $CopyWithPlaceholder() ||
              includeUnassigned == null
          ? _value.includeUnassigned
          // ignore: cast_nullable_to_non_nullable
          : includeUnassigned as bool,
      isProductsLoading: isProductsLoading == const $CopyWithPlaceholder() ||
              isProductsLoading == null
          ? _value.isProductsLoading
          // ignore: cast_nullable_to_non_nullable
          : isProductsLoading as bool,
    );
  }
}

extension $ProductLookupSaleStateCopyWith on ProductLookupSaleState {
  /// Returns a callable class that can be used as follows: `instanceOfProductLookupSaleState.copyWith(...)` or like so:`instanceOfProductLookupSaleState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ProductLookupSaleStateCWProxy get copyWith =>
      _$ProductLookupSaleStateCWProxyImpl(this);
}
