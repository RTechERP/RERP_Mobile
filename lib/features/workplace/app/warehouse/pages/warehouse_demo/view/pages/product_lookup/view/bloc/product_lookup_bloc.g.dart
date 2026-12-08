// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_lookup_bloc.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ProductLookupStateCWProxy {
  ProductLookupState status(BaseStateStatus status);

  ProductLookupState message(String? message);

  ProductLookupState rackShelves(List<ProductLookupRackShelf> rackShelves);

  ProductLookupState locations(List<ProductLookupLocation> locations);

  ProductLookupState allProducts(List<ProductLookupItem> allProducts);

  ProductLookupState totalProductCount(int totalProductCount);

  ProductLookupState rackList(List<ProductLookupRackShelf> rackList);

  ProductLookupState shelfList(List<ProductLookupRackShelf> shelfList);

  ProductLookupState locationList(List<ProductLookupLocation> locationList);

  ProductLookupState unassignedLocationList(
      List<ProductLookupLocation> unassignedLocationList);

  ProductLookupState unassignedLocationIdSet(Set<int> unassignedLocationIdSet);

  ProductLookupState shelvesByRack(
      Map<int, List<ProductLookupRackShelf>> shelvesByRack);

  ProductLookupState locationsByShelf(
      Map<int, List<ProductLookupLocation>> locationsByShelf);

  ProductLookupState rackById(Map<int, ProductLookupRackShelf> rackById);

  ProductLookupState shelfById(Map<int, ProductLookupRackShelf> shelfById);

  ProductLookupState locationById(Map<int, ProductLookupLocation> locationById);

  ProductLookupState productSearchIndex(List<String> productSearchIndex);

  ProductLookupState visibleItems(List<ProductLookupItem> visibleItems);

  ProductLookupState visibleQrCount(int visibleQrCount);

  ProductLookupState keyword(String keyword);

  ProductLookupState selectedRackId(int? selectedRackId);

  ProductLookupState selectedShelfId(int? selectedShelfId);

  ProductLookupState selectedLocationId(int? selectedLocationId);

  ProductLookupState onlyUnassigned(bool onlyUnassigned);

  ProductLookupState unassignedProductCount(int unassignedProductCount);

  ProductLookupState unassignedLocationCount(int unassignedLocationCount);

  ProductLookupState locationCounts(Map<int, int> locationCounts);

  ProductLookupState rackCounts(Map<int, int> rackCounts);

  ProductLookupState shelfCounts(Map<int, int> shelfCounts);

  ProductLookupState isScanning(bool isScanning);

  ProductLookupState scanMessage(String? scanMessage);

  ProductLookupState drawerSearchKeyword(String? drawerSearchKeyword);

  ProductLookupState drawerSearchRequestId(int drawerSearchRequestId);

  ProductLookupState scannedLocationId(int? scannedLocationId);

  ProductLookupState transferQrItems(List<ProductLocationQr> transferQrItems);

  ProductLookupState selectedTransferQrLabels(
      Set<String> selectedTransferQrLabels);

  ProductLookupState selectedTransferLocationIds(
      Set<int> selectedTransferLocationIds);

  ProductLookupState transferCurrentLocationIds(
      Set<int> transferCurrentLocationIds);

  ProductLookupState isLoadingTransferLocations(
      bool isLoadingTransferLocations);

  ProductLookupState isSubmittingTransfer(bool isSubmittingTransfer);

  ProductLookupState transferMessage(String? transferMessage);

  ProductLookupState isTransferSuccess(bool isTransferSuccess);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ProductLookupState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ProductLookupState(...).copyWith(id: 12, name: "My name")
  /// ````
  ProductLookupState call({
    BaseStateStatus? status,
    String? message,
    List<ProductLookupRackShelf>? rackShelves,
    List<ProductLookupLocation>? locations,
    List<ProductLookupItem>? allProducts,
    int? totalProductCount,
    List<ProductLookupRackShelf>? rackList,
    List<ProductLookupRackShelf>? shelfList,
    List<ProductLookupLocation>? locationList,
    List<ProductLookupLocation>? unassignedLocationList,
    Set<int>? unassignedLocationIdSet,
    Map<int, List<ProductLookupRackShelf>>? shelvesByRack,
    Map<int, List<ProductLookupLocation>>? locationsByShelf,
    Map<int, ProductLookupRackShelf>? rackById,
    Map<int, ProductLookupRackShelf>? shelfById,
    Map<int, ProductLookupLocation>? locationById,
    List<String>? productSearchIndex,
    List<ProductLookupItem>? visibleItems,
    int? visibleQrCount,
    String? keyword,
    int? selectedRackId,
    int? selectedShelfId,
    int? selectedLocationId,
    bool? onlyUnassigned,
    int? unassignedProductCount,
    int? unassignedLocationCount,
    Map<int, int>? locationCounts,
    Map<int, int>? rackCounts,
    Map<int, int>? shelfCounts,
    bool? isScanning,
    String? scanMessage,
    String? drawerSearchKeyword,
    int? drawerSearchRequestId,
    int? scannedLocationId,
    List<ProductLocationQr>? transferQrItems,
    Set<String>? selectedTransferQrLabels,
    Set<int>? selectedTransferLocationIds,
    Set<int>? transferCurrentLocationIds,
    bool? isLoadingTransferLocations,
    bool? isSubmittingTransfer,
    String? transferMessage,
    bool? isTransferSuccess,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfProductLookupState.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfProductLookupState.copyWith.fieldName(...)`
class _$ProductLookupStateCWProxyImpl implements _$ProductLookupStateCWProxy {
  const _$ProductLookupStateCWProxyImpl(this._value);

  final ProductLookupState _value;

  @override
  ProductLookupState status(BaseStateStatus status) => this(status: status);

  @override
  ProductLookupState message(String? message) => this(message: message);

  @override
  ProductLookupState rackShelves(List<ProductLookupRackShelf> rackShelves) =>
      this(rackShelves: rackShelves);

  @override
  ProductLookupState locations(List<ProductLookupLocation> locations) =>
      this(locations: locations);

  @override
  ProductLookupState allProducts(List<ProductLookupItem> allProducts) =>
      this(allProducts: allProducts);

  @override
  ProductLookupState totalProductCount(int totalProductCount) =>
      this(totalProductCount: totalProductCount);

  @override
  ProductLookupState rackList(List<ProductLookupRackShelf> rackList) =>
      this(rackList: rackList);

  @override
  ProductLookupState shelfList(List<ProductLookupRackShelf> shelfList) =>
      this(shelfList: shelfList);

  @override
  ProductLookupState locationList(List<ProductLookupLocation> locationList) =>
      this(locationList: locationList);

  @override
  ProductLookupState unassignedLocationList(
          List<ProductLookupLocation> unassignedLocationList) =>
      this(unassignedLocationList: unassignedLocationList);

  @override
  ProductLookupState unassignedLocationIdSet(
          Set<int> unassignedLocationIdSet) =>
      this(unassignedLocationIdSet: unassignedLocationIdSet);

  @override
  ProductLookupState shelvesByRack(
          Map<int, List<ProductLookupRackShelf>> shelvesByRack) =>
      this(shelvesByRack: shelvesByRack);

  @override
  ProductLookupState locationsByShelf(
          Map<int, List<ProductLookupLocation>> locationsByShelf) =>
      this(locationsByShelf: locationsByShelf);

  @override
  ProductLookupState rackById(Map<int, ProductLookupRackShelf> rackById) =>
      this(rackById: rackById);

  @override
  ProductLookupState shelfById(Map<int, ProductLookupRackShelf> shelfById) =>
      this(shelfById: shelfById);

  @override
  ProductLookupState locationById(
          Map<int, ProductLookupLocation> locationById) =>
      this(locationById: locationById);

  @override
  ProductLookupState productSearchIndex(List<String> productSearchIndex) =>
      this(productSearchIndex: productSearchIndex);

  @override
  ProductLookupState visibleItems(List<ProductLookupItem> visibleItems) =>
      this(visibleItems: visibleItems);

  @override
  ProductLookupState visibleQrCount(int visibleQrCount) =>
      this(visibleQrCount: visibleQrCount);

  @override
  ProductLookupState keyword(String keyword) => this(keyword: keyword);

  @override
  ProductLookupState selectedRackId(int? selectedRackId) =>
      this(selectedRackId: selectedRackId);

  @override
  ProductLookupState selectedShelfId(int? selectedShelfId) =>
      this(selectedShelfId: selectedShelfId);

  @override
  ProductLookupState selectedLocationId(int? selectedLocationId) =>
      this(selectedLocationId: selectedLocationId);

  @override
  ProductLookupState onlyUnassigned(bool onlyUnassigned) =>
      this(onlyUnassigned: onlyUnassigned);

  @override
  ProductLookupState unassignedProductCount(int unassignedProductCount) =>
      this(unassignedProductCount: unassignedProductCount);

  @override
  ProductLookupState unassignedLocationCount(int unassignedLocationCount) =>
      this(unassignedLocationCount: unassignedLocationCount);

  @override
  ProductLookupState locationCounts(Map<int, int> locationCounts) =>
      this(locationCounts: locationCounts);

  @override
  ProductLookupState rackCounts(Map<int, int> rackCounts) =>
      this(rackCounts: rackCounts);

  @override
  ProductLookupState shelfCounts(Map<int, int> shelfCounts) =>
      this(shelfCounts: shelfCounts);

  @override
  ProductLookupState isScanning(bool isScanning) =>
      this(isScanning: isScanning);

  @override
  ProductLookupState scanMessage(String? scanMessage) =>
      this(scanMessage: scanMessage);

  @override
  ProductLookupState drawerSearchKeyword(String? drawerSearchKeyword) =>
      this(drawerSearchKeyword: drawerSearchKeyword);

  @override
  ProductLookupState drawerSearchRequestId(int drawerSearchRequestId) =>
      this(drawerSearchRequestId: drawerSearchRequestId);

  @override
  ProductLookupState scannedLocationId(int? scannedLocationId) =>
      this(scannedLocationId: scannedLocationId);

  @override
  ProductLookupState transferQrItems(List<ProductLocationQr> transferQrItems) =>
      this(transferQrItems: transferQrItems);

  @override
  ProductLookupState selectedTransferQrLabels(
          Set<String> selectedTransferQrLabels) =>
      this(selectedTransferQrLabels: selectedTransferQrLabels);

  @override
  ProductLookupState selectedTransferLocationIds(
          Set<int> selectedTransferLocationIds) =>
      this(selectedTransferLocationIds: selectedTransferLocationIds);

  @override
  ProductLookupState transferCurrentLocationIds(
          Set<int> transferCurrentLocationIds) =>
      this(transferCurrentLocationIds: transferCurrentLocationIds);

  @override
  ProductLookupState isLoadingTransferLocations(
          bool isLoadingTransferLocations) =>
      this(isLoadingTransferLocations: isLoadingTransferLocations);

  @override
  ProductLookupState isSubmittingTransfer(bool isSubmittingTransfer) =>
      this(isSubmittingTransfer: isSubmittingTransfer);

  @override
  ProductLookupState transferMessage(String? transferMessage) =>
      this(transferMessage: transferMessage);

  @override
  ProductLookupState isTransferSuccess(bool isTransferSuccess) =>
      this(isTransferSuccess: isTransferSuccess);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ProductLookupState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ProductLookupState(...).copyWith(id: 12, name: "My name")
  /// ````
  ProductLookupState call({
    Object? status = const $CopyWithPlaceholder(),
    Object? message = const $CopyWithPlaceholder(),
    Object? rackShelves = const $CopyWithPlaceholder(),
    Object? locations = const $CopyWithPlaceholder(),
    Object? allProducts = const $CopyWithPlaceholder(),
    Object? totalProductCount = const $CopyWithPlaceholder(),
    Object? rackList = const $CopyWithPlaceholder(),
    Object? shelfList = const $CopyWithPlaceholder(),
    Object? locationList = const $CopyWithPlaceholder(),
    Object? unassignedLocationList = const $CopyWithPlaceholder(),
    Object? unassignedLocationIdSet = const $CopyWithPlaceholder(),
    Object? shelvesByRack = const $CopyWithPlaceholder(),
    Object? locationsByShelf = const $CopyWithPlaceholder(),
    Object? rackById = const $CopyWithPlaceholder(),
    Object? shelfById = const $CopyWithPlaceholder(),
    Object? locationById = const $CopyWithPlaceholder(),
    Object? productSearchIndex = const $CopyWithPlaceholder(),
    Object? visibleItems = const $CopyWithPlaceholder(),
    Object? visibleQrCount = const $CopyWithPlaceholder(),
    Object? keyword = const $CopyWithPlaceholder(),
    Object? selectedRackId = const $CopyWithPlaceholder(),
    Object? selectedShelfId = const $CopyWithPlaceholder(),
    Object? selectedLocationId = const $CopyWithPlaceholder(),
    Object? onlyUnassigned = const $CopyWithPlaceholder(),
    Object? unassignedProductCount = const $CopyWithPlaceholder(),
    Object? unassignedLocationCount = const $CopyWithPlaceholder(),
    Object? locationCounts = const $CopyWithPlaceholder(),
    Object? rackCounts = const $CopyWithPlaceholder(),
    Object? shelfCounts = const $CopyWithPlaceholder(),
    Object? isScanning = const $CopyWithPlaceholder(),
    Object? scanMessage = const $CopyWithPlaceholder(),
    Object? drawerSearchKeyword = const $CopyWithPlaceholder(),
    Object? drawerSearchRequestId = const $CopyWithPlaceholder(),
    Object? scannedLocationId = const $CopyWithPlaceholder(),
    Object? transferQrItems = const $CopyWithPlaceholder(),
    Object? selectedTransferQrLabels = const $CopyWithPlaceholder(),
    Object? selectedTransferLocationIds = const $CopyWithPlaceholder(),
    Object? transferCurrentLocationIds = const $CopyWithPlaceholder(),
    Object? isLoadingTransferLocations = const $CopyWithPlaceholder(),
    Object? isSubmittingTransfer = const $CopyWithPlaceholder(),
    Object? transferMessage = const $CopyWithPlaceholder(),
    Object? isTransferSuccess = const $CopyWithPlaceholder(),
  }) {
    return ProductLookupState(
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as BaseStateStatus,
      message: message == const $CopyWithPlaceholder()
          ? _value.message
          // ignore: cast_nullable_to_non_nullable
          : message as String?,
      rackShelves:
          rackShelves == const $CopyWithPlaceholder() || rackShelves == null
              ? _value.rackShelves
              // ignore: cast_nullable_to_non_nullable
              : rackShelves as List<ProductLookupRackShelf>,
      locations: locations == const $CopyWithPlaceholder() || locations == null
          ? _value.locations
          // ignore: cast_nullable_to_non_nullable
          : locations as List<ProductLookupLocation>,
      allProducts:
          allProducts == const $CopyWithPlaceholder() || allProducts == null
              ? _value.allProducts
              // ignore: cast_nullable_to_non_nullable
              : allProducts as List<ProductLookupItem>,
      totalProductCount: totalProductCount == const $CopyWithPlaceholder() ||
              totalProductCount == null
          ? _value.totalProductCount
          // ignore: cast_nullable_to_non_nullable
          : totalProductCount as int,
      rackList: rackList == const $CopyWithPlaceholder() || rackList == null
          ? _value.rackList
          // ignore: cast_nullable_to_non_nullable
          : rackList as List<ProductLookupRackShelf>,
      shelfList: shelfList == const $CopyWithPlaceholder() || shelfList == null
          ? _value.shelfList
          // ignore: cast_nullable_to_non_nullable
          : shelfList as List<ProductLookupRackShelf>,
      locationList:
          locationList == const $CopyWithPlaceholder() || locationList == null
              ? _value.locationList
              // ignore: cast_nullable_to_non_nullable
              : locationList as List<ProductLookupLocation>,
      unassignedLocationList:
          unassignedLocationList == const $CopyWithPlaceholder() ||
                  unassignedLocationList == null
              ? _value.unassignedLocationList
              // ignore: cast_nullable_to_non_nullable
              : unassignedLocationList as List<ProductLookupLocation>,
      unassignedLocationIdSet:
          unassignedLocationIdSet == const $CopyWithPlaceholder() ||
                  unassignedLocationIdSet == null
              ? _value.unassignedLocationIdSet
              // ignore: cast_nullable_to_non_nullable
              : unassignedLocationIdSet as Set<int>,
      shelvesByRack:
          shelvesByRack == const $CopyWithPlaceholder() || shelvesByRack == null
              ? _value.shelvesByRack
              // ignore: cast_nullable_to_non_nullable
              : shelvesByRack as Map<int, List<ProductLookupRackShelf>>,
      locationsByShelf: locationsByShelf == const $CopyWithPlaceholder() ||
              locationsByShelf == null
          ? _value.locationsByShelf
          // ignore: cast_nullable_to_non_nullable
          : locationsByShelf as Map<int, List<ProductLookupLocation>>,
      rackById: rackById == const $CopyWithPlaceholder() || rackById == null
          ? _value.rackById
          // ignore: cast_nullable_to_non_nullable
          : rackById as Map<int, ProductLookupRackShelf>,
      shelfById: shelfById == const $CopyWithPlaceholder() || shelfById == null
          ? _value.shelfById
          // ignore: cast_nullable_to_non_nullable
          : shelfById as Map<int, ProductLookupRackShelf>,
      locationById:
          locationById == const $CopyWithPlaceholder() || locationById == null
              ? _value.locationById
              // ignore: cast_nullable_to_non_nullable
              : locationById as Map<int, ProductLookupLocation>,
      productSearchIndex: productSearchIndex == const $CopyWithPlaceholder() ||
              productSearchIndex == null
          ? _value.productSearchIndex
          // ignore: cast_nullable_to_non_nullable
          : productSearchIndex as List<String>,
      visibleItems:
          visibleItems == const $CopyWithPlaceholder() || visibleItems == null
              ? _value.visibleItems
              // ignore: cast_nullable_to_non_nullable
              : visibleItems as List<ProductLookupItem>,
      visibleQrCount: visibleQrCount == const $CopyWithPlaceholder() ||
              visibleQrCount == null
          ? _value.visibleQrCount
          // ignore: cast_nullable_to_non_nullable
          : visibleQrCount as int,
      keyword: keyword == const $CopyWithPlaceholder() || keyword == null
          ? _value.keyword
          // ignore: cast_nullable_to_non_nullable
          : keyword as String,
      selectedRackId: selectedRackId == const $CopyWithPlaceholder()
          ? _value.selectedRackId
          // ignore: cast_nullable_to_non_nullable
          : selectedRackId as int?,
      selectedShelfId: selectedShelfId == const $CopyWithPlaceholder()
          ? _value.selectedShelfId
          // ignore: cast_nullable_to_non_nullable
          : selectedShelfId as int?,
      selectedLocationId: selectedLocationId == const $CopyWithPlaceholder()
          ? _value.selectedLocationId
          // ignore: cast_nullable_to_non_nullable
          : selectedLocationId as int?,
      onlyUnassigned: onlyUnassigned == const $CopyWithPlaceholder() ||
              onlyUnassigned == null
          ? _value.onlyUnassigned
          // ignore: cast_nullable_to_non_nullable
          : onlyUnassigned as bool,
      unassignedProductCount:
          unassignedProductCount == const $CopyWithPlaceholder() ||
                  unassignedProductCount == null
              ? _value.unassignedProductCount
              // ignore: cast_nullable_to_non_nullable
              : unassignedProductCount as int,
      unassignedLocationCount:
          unassignedLocationCount == const $CopyWithPlaceholder() ||
                  unassignedLocationCount == null
              ? _value.unassignedLocationCount
              // ignore: cast_nullable_to_non_nullable
              : unassignedLocationCount as int,
      locationCounts: locationCounts == const $CopyWithPlaceholder() ||
              locationCounts == null
          ? _value.locationCounts
          // ignore: cast_nullable_to_non_nullable
          : locationCounts as Map<int, int>,
      rackCounts:
          rackCounts == const $CopyWithPlaceholder() || rackCounts == null
              ? _value.rackCounts
              // ignore: cast_nullable_to_non_nullable
              : rackCounts as Map<int, int>,
      shelfCounts:
          shelfCounts == const $CopyWithPlaceholder() || shelfCounts == null
              ? _value.shelfCounts
              // ignore: cast_nullable_to_non_nullable
              : shelfCounts as Map<int, int>,
      isScanning:
          isScanning == const $CopyWithPlaceholder() || isScanning == null
              ? _value.isScanning
              // ignore: cast_nullable_to_non_nullable
              : isScanning as bool,
      scanMessage: scanMessage == const $CopyWithPlaceholder()
          ? _value.scanMessage
          // ignore: cast_nullable_to_non_nullable
          : scanMessage as String?,
      drawerSearchKeyword: drawerSearchKeyword == const $CopyWithPlaceholder()
          ? _value.drawerSearchKeyword
          // ignore: cast_nullable_to_non_nullable
          : drawerSearchKeyword as String?,
      drawerSearchRequestId:
          drawerSearchRequestId == const $CopyWithPlaceholder() ||
                  drawerSearchRequestId == null
              ? _value.drawerSearchRequestId
              // ignore: cast_nullable_to_non_nullable
              : drawerSearchRequestId as int,
      scannedLocationId: scannedLocationId == const $CopyWithPlaceholder()
          ? _value.scannedLocationId
          // ignore: cast_nullable_to_non_nullable
          : scannedLocationId as int?,
      transferQrItems: transferQrItems == const $CopyWithPlaceholder() ||
              transferQrItems == null
          ? _value.transferQrItems
          // ignore: cast_nullable_to_non_nullable
          : transferQrItems as List<ProductLocationQr>,
      selectedTransferQrLabels:
          selectedTransferQrLabels == const $CopyWithPlaceholder() ||
                  selectedTransferQrLabels == null
              ? _value.selectedTransferQrLabels
              // ignore: cast_nullable_to_non_nullable
              : selectedTransferQrLabels as Set<String>,
      selectedTransferLocationIds:
          selectedTransferLocationIds == const $CopyWithPlaceholder() ||
                  selectedTransferLocationIds == null
              ? _value.selectedTransferLocationIds
              // ignore: cast_nullable_to_non_nullable
              : selectedTransferLocationIds as Set<int>,
      transferCurrentLocationIds:
          transferCurrentLocationIds == const $CopyWithPlaceholder() ||
                  transferCurrentLocationIds == null
              ? _value.transferCurrentLocationIds
              // ignore: cast_nullable_to_non_nullable
              : transferCurrentLocationIds as Set<int>,
      isLoadingTransferLocations:
          isLoadingTransferLocations == const $CopyWithPlaceholder() ||
                  isLoadingTransferLocations == null
              ? _value.isLoadingTransferLocations
              // ignore: cast_nullable_to_non_nullable
              : isLoadingTransferLocations as bool,
      isSubmittingTransfer:
          isSubmittingTransfer == const $CopyWithPlaceholder() ||
                  isSubmittingTransfer == null
              ? _value.isSubmittingTransfer
              // ignore: cast_nullable_to_non_nullable
              : isSubmittingTransfer as bool,
      transferMessage: transferMessage == const $CopyWithPlaceholder()
          ? _value.transferMessage
          // ignore: cast_nullable_to_non_nullable
          : transferMessage as String?,
      isTransferSuccess: isTransferSuccess == const $CopyWithPlaceholder() ||
              isTransferSuccess == null
          ? _value.isTransferSuccess
          // ignore: cast_nullable_to_non_nullable
          : isTransferSuccess as bool,
    );
  }
}

extension $ProductLookupStateCopyWith on ProductLookupState {
  /// Returns a callable class that can be used as follows: `instanceOfProductLookupState.copyWith(...)` or like so:`instanceOfProductLookupState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ProductLookupStateCWProxy get copyWith =>
      _$ProductLookupStateCWProxyImpl(this);
}
