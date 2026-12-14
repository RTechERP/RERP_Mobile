// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_check_bloc.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$InventoryCheckSaleStateCWProxy {
  InventoryCheckSaleState status(BaseStateStatus status);

  InventoryCheckSaleState message(String? message);

  InventoryCheckSaleState items(List<InventoryCountSaleItem> items);

  InventoryCheckSaleState employees(List<InventoryCheckSaleEmployee> employees);

  InventoryCheckSaleState warehouses(
      List<InventoryCheckSaleWarehouse> warehouses);

  InventoryCheckSaleState searchKeyword(String searchKeyword);

  InventoryCheckSaleState employeeId(int? employeeId);

  InventoryCheckSaleState warehouseId(int? warehouseId);

  InventoryCheckSaleState dateStart(DateTime? dateStart);

  InventoryCheckSaleState dateEnd(DateTime? dateEnd);

  InventoryCheckSaleState generatedCode(String? generatedCode);

  InventoryCheckSaleState isGeneratingCode(bool isGeneratingCode);

  InventoryCheckSaleState isSaving(bool isSaving);

  InventoryCheckSaleState saveSuccess(bool saveSuccess);

  InventoryCheckSaleState savedResult(
      InventoryCountSaleSaveResult? savedResult);

  InventoryCheckSaleState detail(InventoryCountSaleDetail? detail);

  InventoryCheckSaleState isLoadingDetail(bool isLoadingDetail);

  InventoryCheckSaleState isDeleting(bool isDeleting);

  InventoryCheckSaleState deleteSuccess(bool deleteSuccess);

  InventoryCheckSaleState deleteError(String? deleteError);

  InventoryCheckSaleState sheet(InventoryCountSaleSheet? sheet);

  InventoryCheckSaleState allSheetItems(
      List<InventoryCountSaleSheetItem> allSheetItems);

  InventoryCheckSaleState noLocationSheetItems(
      List<InventoryCountSaleSheetItem> noLocationSheetItems);

  InventoryCheckSaleState isLoadingLocationCounts(bool isLoadingLocationCounts);

  InventoryCheckSaleState sheetCountId(int? sheetCountId);

  InventoryCheckSaleState locationProgress(
      InventoryLocationSaleProgress? locationProgress);

  InventoryCheckSaleState isLoadingLocationProgress(
      bool isLoadingLocationProgress);

  InventoryCheckSaleState productLocationId(int? productLocationId);

  InventoryCheckSaleState modulaLocationId(int? modulaLocationId);

  InventoryCheckSaleState modulaLocationDetailId(int? modulaLocationDetailId);

  InventoryCheckSaleState locationScope(
      InventoryLocationSaleGroup? locationScope);

  InventoryCheckSaleState isLoadingSheet(bool isLoadingSheet);

  InventoryCheckSaleState sheetKeyword(String sheetKeyword);

  InventoryCheckSaleState sheetFilter(
      InventoryCheckSaleSheetFilter? sheetFilter);

  InventoryCheckSaleState productGroupsRtc(
      List<InventoryProductGroupRtcSale> productGroupsRtc);

  InventoryCheckSaleState isLoadingProductGroupsRtc(
      bool isLoadingProductGroupsRtc);

  InventoryCheckSaleState productGroupsRtcWarehouseId(
      int? productGroupsRtcWarehouseId);

  InventoryCheckSaleState sheetProductGroupId(int? sheetProductGroupId);

  InventoryCheckSaleState saveCountDetailsSuccess(bool saveCountDetailsSuccess);

  InventoryCheckSaleState stagedCountEdits(
      Map<String, InventoryCountSaleStagedEdit> stagedCountEdits);

  InventoryCheckSaleState scannedItemKeys(Set<String> scannedItemKeys);

  InventoryCheckSaleState openedCountFromScan(
      InventoryCountSaleItem? openedCountFromScan);

  InventoryCheckSaleState scanCountMessage(String? scanCountMessage);

  InventoryCheckSaleState confirmCompleteSuccess(bool confirmCompleteSuccess);

  InventoryCheckSaleState confirmCompleteMessage(
      String? confirmCompleteMessage);

  InventoryCheckSaleState confirmCompleteError(String? confirmCompleteError);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `InventoryCheckSaleState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// InventoryCheckSaleState(...).copyWith(id: 12, name: "My name")
  /// ````
  InventoryCheckSaleState call({
    BaseStateStatus? status,
    String? message,
    List<InventoryCountSaleItem>? items,
    List<InventoryCheckSaleEmployee>? employees,
    List<InventoryCheckSaleWarehouse>? warehouses,
    String? searchKeyword,
    int? employeeId,
    int? warehouseId,
    DateTime? dateStart,
    DateTime? dateEnd,
    String? generatedCode,
    bool? isGeneratingCode,
    bool? isSaving,
    bool? saveSuccess,
    InventoryCountSaleSaveResult? savedResult,
    InventoryCountSaleDetail? detail,
    bool? isLoadingDetail,
    bool? isDeleting,
    bool? deleteSuccess,
    String? deleteError,
    InventoryCountSaleSheet? sheet,
    List<InventoryCountSaleSheetItem>? allSheetItems,
    List<InventoryCountSaleSheetItem>? noLocationSheetItems,
    bool? isLoadingLocationCounts,
    int? sheetCountId,
    InventoryLocationSaleProgress? locationProgress,
    bool? isLoadingLocationProgress,
    int? productLocationId,
    int? modulaLocationId,
    int? modulaLocationDetailId,
    InventoryLocationSaleGroup? locationScope,
    bool? isLoadingSheet,
    String? sheetKeyword,
    InventoryCheckSaleSheetFilter? sheetFilter,
    List<InventoryProductGroupRtcSale>? productGroupsRtc,
    bool? isLoadingProductGroupsRtc,
    int? productGroupsRtcWarehouseId,
    int? sheetProductGroupId,
    bool? saveCountDetailsSuccess,
    Map<String, InventoryCountSaleStagedEdit>? stagedCountEdits,
    Set<String>? scannedItemKeys,
    InventoryCountSaleItem? openedCountFromScan,
    String? scanCountMessage,
    bool? confirmCompleteSuccess,
    String? confirmCompleteMessage,
    String? confirmCompleteError,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfInventoryCheckSaleState.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfInventoryCheckSaleState.copyWith.fieldName(...)`
class _$InventoryCheckSaleStateCWProxyImpl
    implements _$InventoryCheckSaleStateCWProxy {
  const _$InventoryCheckSaleStateCWProxyImpl(this._value);

  final InventoryCheckSaleState _value;

  @override
  InventoryCheckSaleState status(BaseStateStatus status) =>
      this(status: status);

  @override
  InventoryCheckSaleState message(String? message) => this(message: message);

  @override
  InventoryCheckSaleState items(List<InventoryCountSaleItem> items) =>
      this(items: items);

  @override
  InventoryCheckSaleState employees(
          List<InventoryCheckSaleEmployee> employees) =>
      this(employees: employees);

  @override
  InventoryCheckSaleState warehouses(
          List<InventoryCheckSaleWarehouse> warehouses) =>
      this(warehouses: warehouses);

  @override
  InventoryCheckSaleState searchKeyword(String searchKeyword) =>
      this(searchKeyword: searchKeyword);

  @override
  InventoryCheckSaleState employeeId(int? employeeId) =>
      this(employeeId: employeeId);

  @override
  InventoryCheckSaleState warehouseId(int? warehouseId) =>
      this(warehouseId: warehouseId);

  @override
  InventoryCheckSaleState dateStart(DateTime? dateStart) =>
      this(dateStart: dateStart);

  @override
  InventoryCheckSaleState dateEnd(DateTime? dateEnd) => this(dateEnd: dateEnd);

  @override
  InventoryCheckSaleState generatedCode(String? generatedCode) =>
      this(generatedCode: generatedCode);

  @override
  InventoryCheckSaleState isGeneratingCode(bool isGeneratingCode) =>
      this(isGeneratingCode: isGeneratingCode);

  @override
  InventoryCheckSaleState isSaving(bool isSaving) => this(isSaving: isSaving);

  @override
  InventoryCheckSaleState saveSuccess(bool saveSuccess) =>
      this(saveSuccess: saveSuccess);

  @override
  InventoryCheckSaleState savedResult(
          InventoryCountSaleSaveResult? savedResult) =>
      this(savedResult: savedResult);

  @override
  InventoryCheckSaleState detail(InventoryCountSaleDetail? detail) =>
      this(detail: detail);

  @override
  InventoryCheckSaleState isLoadingDetail(bool isLoadingDetail) =>
      this(isLoadingDetail: isLoadingDetail);

  @override
  InventoryCheckSaleState isDeleting(bool isDeleting) =>
      this(isDeleting: isDeleting);

  @override
  InventoryCheckSaleState deleteSuccess(bool deleteSuccess) =>
      this(deleteSuccess: deleteSuccess);

  @override
  InventoryCheckSaleState deleteError(String? deleteError) =>
      this(deleteError: deleteError);

  @override
  InventoryCheckSaleState sheet(InventoryCountSaleSheet? sheet) =>
      this(sheet: sheet);

  @override
  InventoryCheckSaleState allSheetItems(
          List<InventoryCountSaleSheetItem> allSheetItems) =>
      this(allSheetItems: allSheetItems);

  @override
  InventoryCheckSaleState noLocationSheetItems(
          List<InventoryCountSaleSheetItem> noLocationSheetItems) =>
      this(noLocationSheetItems: noLocationSheetItems);

  @override
  InventoryCheckSaleState isLoadingLocationCounts(
          bool isLoadingLocationCounts) =>
      this(isLoadingLocationCounts: isLoadingLocationCounts);

  @override
  InventoryCheckSaleState sheetCountId(int? sheetCountId) =>
      this(sheetCountId: sheetCountId);

  @override
  InventoryCheckSaleState locationProgress(
          InventoryLocationSaleProgress? locationProgress) =>
      this(locationProgress: locationProgress);

  @override
  InventoryCheckSaleState isLoadingLocationProgress(
          bool isLoadingLocationProgress) =>
      this(isLoadingLocationProgress: isLoadingLocationProgress);

  @override
  InventoryCheckSaleState productLocationId(int? productLocationId) =>
      this(productLocationId: productLocationId);

  @override
  InventoryCheckSaleState modulaLocationId(int? modulaLocationId) =>
      this(modulaLocationId: modulaLocationId);

  @override
  InventoryCheckSaleState modulaLocationDetailId(int? modulaLocationDetailId) =>
      this(modulaLocationDetailId: modulaLocationDetailId);

  @override
  InventoryCheckSaleState locationScope(
          InventoryLocationSaleGroup? locationScope) =>
      this(locationScope: locationScope);

  @override
  InventoryCheckSaleState isLoadingSheet(bool isLoadingSheet) =>
      this(isLoadingSheet: isLoadingSheet);

  @override
  InventoryCheckSaleState sheetKeyword(String sheetKeyword) =>
      this(sheetKeyword: sheetKeyword);

  @override
  InventoryCheckSaleState sheetFilter(
          InventoryCheckSaleSheetFilter? sheetFilter) =>
      this(sheetFilter: sheetFilter);

  @override
  InventoryCheckSaleState productGroupsRtc(
          List<InventoryProductGroupRtcSale> productGroupsRtc) =>
      this(productGroupsRtc: productGroupsRtc);

  @override
  InventoryCheckSaleState isLoadingProductGroupsRtc(
          bool isLoadingProductGroupsRtc) =>
      this(isLoadingProductGroupsRtc: isLoadingProductGroupsRtc);

  @override
  InventoryCheckSaleState productGroupsRtcWarehouseId(
          int? productGroupsRtcWarehouseId) =>
      this(productGroupsRtcWarehouseId: productGroupsRtcWarehouseId);

  @override
  InventoryCheckSaleState sheetProductGroupId(int? sheetProductGroupId) =>
      this(sheetProductGroupId: sheetProductGroupId);

  @override
  InventoryCheckSaleState saveCountDetailsSuccess(
          bool saveCountDetailsSuccess) =>
      this(saveCountDetailsSuccess: saveCountDetailsSuccess);

  @override
  InventoryCheckSaleState stagedCountEdits(
          Map<String, InventoryCountSaleStagedEdit> stagedCountEdits) =>
      this(stagedCountEdits: stagedCountEdits);

  @override
  InventoryCheckSaleState scannedItemKeys(Set<String> scannedItemKeys) =>
      this(scannedItemKeys: scannedItemKeys);

  @override
  InventoryCheckSaleState openedCountFromScan(
          InventoryCountSaleItem? openedCountFromScan) =>
      this(openedCountFromScan: openedCountFromScan);

  @override
  InventoryCheckSaleState scanCountMessage(String? scanCountMessage) =>
      this(scanCountMessage: scanCountMessage);

  @override
  InventoryCheckSaleState confirmCompleteSuccess(bool confirmCompleteSuccess) =>
      this(confirmCompleteSuccess: confirmCompleteSuccess);

  @override
  InventoryCheckSaleState confirmCompleteMessage(
          String? confirmCompleteMessage) =>
      this(confirmCompleteMessage: confirmCompleteMessage);

  @override
  InventoryCheckSaleState confirmCompleteError(String? confirmCompleteError) =>
      this(confirmCompleteError: confirmCompleteError);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `InventoryCheckSaleState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// InventoryCheckSaleState(...).copyWith(id: 12, name: "My name")
  /// ````
  InventoryCheckSaleState call({
    Object? status = const $CopyWithPlaceholder(),
    Object? message = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
    Object? employees = const $CopyWithPlaceholder(),
    Object? warehouses = const $CopyWithPlaceholder(),
    Object? searchKeyword = const $CopyWithPlaceholder(),
    Object? employeeId = const $CopyWithPlaceholder(),
    Object? warehouseId = const $CopyWithPlaceholder(),
    Object? dateStart = const $CopyWithPlaceholder(),
    Object? dateEnd = const $CopyWithPlaceholder(),
    Object? generatedCode = const $CopyWithPlaceholder(),
    Object? isGeneratingCode = const $CopyWithPlaceholder(),
    Object? isSaving = const $CopyWithPlaceholder(),
    Object? saveSuccess = const $CopyWithPlaceholder(),
    Object? savedResult = const $CopyWithPlaceholder(),
    Object? detail = const $CopyWithPlaceholder(),
    Object? isLoadingDetail = const $CopyWithPlaceholder(),
    Object? isDeleting = const $CopyWithPlaceholder(),
    Object? deleteSuccess = const $CopyWithPlaceholder(),
    Object? deleteError = const $CopyWithPlaceholder(),
    Object? sheet = const $CopyWithPlaceholder(),
    Object? allSheetItems = const $CopyWithPlaceholder(),
    Object? noLocationSheetItems = const $CopyWithPlaceholder(),
    Object? isLoadingLocationCounts = const $CopyWithPlaceholder(),
    Object? sheetCountId = const $CopyWithPlaceholder(),
    Object? locationProgress = const $CopyWithPlaceholder(),
    Object? isLoadingLocationProgress = const $CopyWithPlaceholder(),
    Object? productLocationId = const $CopyWithPlaceholder(),
    Object? modulaLocationId = const $CopyWithPlaceholder(),
    Object? modulaLocationDetailId = const $CopyWithPlaceholder(),
    Object? locationScope = const $CopyWithPlaceholder(),
    Object? isLoadingSheet = const $CopyWithPlaceholder(),
    Object? sheetKeyword = const $CopyWithPlaceholder(),
    Object? sheetFilter = const $CopyWithPlaceholder(),
    Object? productGroupsRtc = const $CopyWithPlaceholder(),
    Object? isLoadingProductGroupsRtc = const $CopyWithPlaceholder(),
    Object? productGroupsRtcWarehouseId = const $CopyWithPlaceholder(),
    Object? sheetProductGroupId = const $CopyWithPlaceholder(),
    Object? saveCountDetailsSuccess = const $CopyWithPlaceholder(),
    Object? stagedCountEdits = const $CopyWithPlaceholder(),
    Object? scannedItemKeys = const $CopyWithPlaceholder(),
    Object? openedCountFromScan = const $CopyWithPlaceholder(),
    Object? scanCountMessage = const $CopyWithPlaceholder(),
    Object? confirmCompleteSuccess = const $CopyWithPlaceholder(),
    Object? confirmCompleteMessage = const $CopyWithPlaceholder(),
    Object? confirmCompleteError = const $CopyWithPlaceholder(),
  }) {
    return InventoryCheckSaleState(
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as BaseStateStatus,
      message: message == const $CopyWithPlaceholder()
          ? _value.message
          // ignore: cast_nullable_to_non_nullable
          : message as String?,
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<InventoryCountSaleItem>,
      employees: employees == const $CopyWithPlaceholder() || employees == null
          ? _value.employees
          // ignore: cast_nullable_to_non_nullable
          : employees as List<InventoryCheckSaleEmployee>,
      warehouses:
          warehouses == const $CopyWithPlaceholder() || warehouses == null
              ? _value.warehouses
              // ignore: cast_nullable_to_non_nullable
              : warehouses as List<InventoryCheckSaleWarehouse>,
      searchKeyword:
          searchKeyword == const $CopyWithPlaceholder() || searchKeyword == null
              ? _value.searchKeyword
              // ignore: cast_nullable_to_non_nullable
              : searchKeyword as String,
      employeeId: employeeId == const $CopyWithPlaceholder()
          ? _value.employeeId
          // ignore: cast_nullable_to_non_nullable
          : employeeId as int?,
      warehouseId: warehouseId == const $CopyWithPlaceholder()
          ? _value.warehouseId
          // ignore: cast_nullable_to_non_nullable
          : warehouseId as int?,
      dateStart: dateStart == const $CopyWithPlaceholder()
          ? _value.dateStart
          // ignore: cast_nullable_to_non_nullable
          : dateStart as DateTime?,
      dateEnd: dateEnd == const $CopyWithPlaceholder()
          ? _value.dateEnd
          // ignore: cast_nullable_to_non_nullable
          : dateEnd as DateTime?,
      generatedCode: generatedCode == const $CopyWithPlaceholder()
          ? _value.generatedCode
          // ignore: cast_nullable_to_non_nullable
          : generatedCode as String?,
      isGeneratingCode: isGeneratingCode == const $CopyWithPlaceholder() ||
              isGeneratingCode == null
          ? _value.isGeneratingCode
          // ignore: cast_nullable_to_non_nullable
          : isGeneratingCode as bool,
      isSaving: isSaving == const $CopyWithPlaceholder() || isSaving == null
          ? _value.isSaving
          // ignore: cast_nullable_to_non_nullable
          : isSaving as bool,
      saveSuccess:
          saveSuccess == const $CopyWithPlaceholder() || saveSuccess == null
              ? _value.saveSuccess
              // ignore: cast_nullable_to_non_nullable
              : saveSuccess as bool,
      savedResult: savedResult == const $CopyWithPlaceholder()
          ? _value.savedResult
          // ignore: cast_nullable_to_non_nullable
          : savedResult as InventoryCountSaleSaveResult?,
      detail: detail == const $CopyWithPlaceholder()
          ? _value.detail
          // ignore: cast_nullable_to_non_nullable
          : detail as InventoryCountSaleDetail?,
      isLoadingDetail: isLoadingDetail == const $CopyWithPlaceholder() ||
              isLoadingDetail == null
          ? _value.isLoadingDetail
          // ignore: cast_nullable_to_non_nullable
          : isLoadingDetail as bool,
      isDeleting:
          isDeleting == const $CopyWithPlaceholder() || isDeleting == null
              ? _value.isDeleting
              // ignore: cast_nullable_to_non_nullable
              : isDeleting as bool,
      deleteSuccess:
          deleteSuccess == const $CopyWithPlaceholder() || deleteSuccess == null
              ? _value.deleteSuccess
              // ignore: cast_nullable_to_non_nullable
              : deleteSuccess as bool,
      deleteError: deleteError == const $CopyWithPlaceholder()
          ? _value.deleteError
          // ignore: cast_nullable_to_non_nullable
          : deleteError as String?,
      sheet: sheet == const $CopyWithPlaceholder()
          ? _value.sheet
          // ignore: cast_nullable_to_non_nullable
          : sheet as InventoryCountSaleSheet?,
      allSheetItems:
          allSheetItems == const $CopyWithPlaceholder() || allSheetItems == null
              ? _value.allSheetItems
              // ignore: cast_nullable_to_non_nullable
              : allSheetItems as List<InventoryCountSaleSheetItem>,
      noLocationSheetItems:
          noLocationSheetItems == const $CopyWithPlaceholder() ||
                  noLocationSheetItems == null
              ? _value.noLocationSheetItems
              // ignore: cast_nullable_to_non_nullable
              : noLocationSheetItems as List<InventoryCountSaleSheetItem>,
      isLoadingLocationCounts:
          isLoadingLocationCounts == const $CopyWithPlaceholder() ||
                  isLoadingLocationCounts == null
              ? _value.isLoadingLocationCounts
              // ignore: cast_nullable_to_non_nullable
              : isLoadingLocationCounts as bool,
      sheetCountId: sheetCountId == const $CopyWithPlaceholder()
          ? _value.sheetCountId
          // ignore: cast_nullable_to_non_nullable
          : sheetCountId as int?,
      locationProgress: locationProgress == const $CopyWithPlaceholder()
          ? _value.locationProgress
          // ignore: cast_nullable_to_non_nullable
          : locationProgress as InventoryLocationSaleProgress?,
      isLoadingLocationProgress:
          isLoadingLocationProgress == const $CopyWithPlaceholder() ||
                  isLoadingLocationProgress == null
              ? _value.isLoadingLocationProgress
              // ignore: cast_nullable_to_non_nullable
              : isLoadingLocationProgress as bool,
      productLocationId: productLocationId == const $CopyWithPlaceholder()
          ? _value.productLocationId
          // ignore: cast_nullable_to_non_nullable
          : productLocationId as int?,
      modulaLocationId: modulaLocationId == const $CopyWithPlaceholder()
          ? _value.modulaLocationId
          // ignore: cast_nullable_to_non_nullable
          : modulaLocationId as int?,
      modulaLocationDetailId:
          modulaLocationDetailId == const $CopyWithPlaceholder()
              ? _value.modulaLocationDetailId
              // ignore: cast_nullable_to_non_nullable
              : modulaLocationDetailId as int?,
      locationScope: locationScope == const $CopyWithPlaceholder()
          ? _value.locationScope
          // ignore: cast_nullable_to_non_nullable
          : locationScope as InventoryLocationSaleGroup?,
      isLoadingSheet: isLoadingSheet == const $CopyWithPlaceholder() ||
              isLoadingSheet == null
          ? _value.isLoadingSheet
          // ignore: cast_nullable_to_non_nullable
          : isLoadingSheet as bool,
      sheetKeyword:
          sheetKeyword == const $CopyWithPlaceholder() || sheetKeyword == null
              ? _value.sheetKeyword
              // ignore: cast_nullable_to_non_nullable
              : sheetKeyword as String,
      sheetFilter: sheetFilter == const $CopyWithPlaceholder()
          ? _value.sheetFilter
          // ignore: cast_nullable_to_non_nullable
          : sheetFilter as InventoryCheckSaleSheetFilter?,
      productGroupsRtc: productGroupsRtc == const $CopyWithPlaceholder() ||
              productGroupsRtc == null
          ? _value.productGroupsRtc
          // ignore: cast_nullable_to_non_nullable
          : productGroupsRtc as List<InventoryProductGroupRtcSale>,
      isLoadingProductGroupsRtc:
          isLoadingProductGroupsRtc == const $CopyWithPlaceholder() ||
                  isLoadingProductGroupsRtc == null
              ? _value.isLoadingProductGroupsRtc
              // ignore: cast_nullable_to_non_nullable
              : isLoadingProductGroupsRtc as bool,
      productGroupsRtcWarehouseId:
          productGroupsRtcWarehouseId == const $CopyWithPlaceholder()
              ? _value.productGroupsRtcWarehouseId
              // ignore: cast_nullable_to_non_nullable
              : productGroupsRtcWarehouseId as int?,
      sheetProductGroupId: sheetProductGroupId == const $CopyWithPlaceholder()
          ? _value.sheetProductGroupId
          // ignore: cast_nullable_to_non_nullable
          : sheetProductGroupId as int?,
      saveCountDetailsSuccess:
          saveCountDetailsSuccess == const $CopyWithPlaceholder() ||
                  saveCountDetailsSuccess == null
              ? _value.saveCountDetailsSuccess
              // ignore: cast_nullable_to_non_nullable
              : saveCountDetailsSuccess as bool,
      stagedCountEdits: stagedCountEdits == const $CopyWithPlaceholder() ||
              stagedCountEdits == null
          ? _value.stagedCountEdits
          // ignore: cast_nullable_to_non_nullable
          : stagedCountEdits as Map<String, InventoryCountSaleStagedEdit>,
      scannedItemKeys: scannedItemKeys == const $CopyWithPlaceholder() ||
              scannedItemKeys == null
          ? _value.scannedItemKeys
          // ignore: cast_nullable_to_non_nullable
          : scannedItemKeys as Set<String>,
      openedCountFromScan: openedCountFromScan == const $CopyWithPlaceholder()
          ? _value.openedCountFromScan
          // ignore: cast_nullable_to_non_nullable
          : openedCountFromScan as InventoryCountSaleItem?,
      scanCountMessage: scanCountMessage == const $CopyWithPlaceholder()
          ? _value.scanCountMessage
          // ignore: cast_nullable_to_non_nullable
          : scanCountMessage as String?,
      confirmCompleteSuccess:
          confirmCompleteSuccess == const $CopyWithPlaceholder() ||
                  confirmCompleteSuccess == null
              ? _value.confirmCompleteSuccess
              // ignore: cast_nullable_to_non_nullable
              : confirmCompleteSuccess as bool,
      confirmCompleteMessage:
          confirmCompleteMessage == const $CopyWithPlaceholder()
              ? _value.confirmCompleteMessage
              // ignore: cast_nullable_to_non_nullable
              : confirmCompleteMessage as String?,
      confirmCompleteError: confirmCompleteError == const $CopyWithPlaceholder()
          ? _value.confirmCompleteError
          // ignore: cast_nullable_to_non_nullable
          : confirmCompleteError as String?,
    );
  }
}

extension $InventoryCheckSaleStateCopyWith on InventoryCheckSaleState {
  /// Returns a callable class that can be used as follows: `instanceOfInventoryCheckSaleState.copyWith(...)` or like so:`instanceOfInventoryCheckSaleState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$InventoryCheckSaleStateCWProxy get copyWith =>
      _$InventoryCheckSaleStateCWProxyImpl(this);
}
