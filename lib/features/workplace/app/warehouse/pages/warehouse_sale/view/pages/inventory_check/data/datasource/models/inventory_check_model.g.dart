// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_check_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InventoryCheckSaleEmployeeImpl _$$InventoryCheckSaleEmployeeImplFromJson(
        Map<String, dynamic> json) =>
    _$InventoryCheckSaleEmployeeImpl(
      id: (json['ID'] as num?)?.toInt(),
      code: json['Code'] as String?,
      fullName: json['FullName'] as String?,
    );

Map<String, dynamic> _$$InventoryCheckSaleEmployeeImplToJson(
        _$InventoryCheckSaleEmployeeImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'Code': instance.code,
      'FullName': instance.fullName,
    };

_$InventoryCountSaleItemImpl _$$InventoryCountSaleItemImplFromJson(
        Map<String, dynamic> json) =>
    _$InventoryCountSaleItemImpl(
      id: (json['ID'] as num?)?.toInt(),
      code: json['Code'] as String?,
      name: json['Name'] as String?,
      warehouseId: (json['WareHouseID'] as num?)?.toInt(),
      warehouseName: json['WarehouseName'] as String?,
      employeeId: (json['EmployeeID'] as num?)?.toInt(),
      employeeName: json['EmployeeName'] as String?,
      employeeCode: json['EmployeeCode'] as String?,
      dateCount: json['DateCount'] as String?,
      note: json['Note'] as String?,
      createdDate: json['CreatedDate'] as String?,
      createdBy: json['CreatedBy'] as String?,
      updatedDate: json['UpdatedDate'] as String?,
      updatedBy: json['UpdatedBy'] as String?,
      isDeleted: json['IsDeleted'] as bool?,
      isComplete: json['IsComplete'] as bool?,
      totalItems: (json['TotalItems'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$InventoryCountSaleItemImplToJson(
        _$InventoryCountSaleItemImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'Code': instance.code,
      'Name': instance.name,
      'WareHouseID': instance.warehouseId,
      'WarehouseName': instance.warehouseName,
      'EmployeeID': instance.employeeId,
      'EmployeeName': instance.employeeName,
      'EmployeeCode': instance.employeeCode,
      'DateCount': instance.dateCount,
      'Note': instance.note,
      'CreatedDate': instance.createdDate,
      'CreatedBy': instance.createdBy,
      'UpdatedDate': instance.updatedDate,
      'UpdatedBy': instance.updatedBy,
      'IsDeleted': instance.isDeleted,
      'IsComplete': instance.isComplete,
      'TotalItems': instance.totalItems,
    };

_$InventoryCountSaleSavePayloadImpl
    _$$InventoryCountSaleSavePayloadImplFromJson(Map<String, dynamic> json) =>
        _$InventoryCountSaleSavePayloadImpl(
          id: (json['ID'] as num?)?.toInt() ?? 0,
          code: json['Code'] as String,
          name: json['Name'] as String,
          warehouseId: (json['WarehouseID'] as num).toInt(),
          employeeId: (json['EmployeeID'] as num).toInt(),
          dateCount: json['DateCount'] as String,
          note: json['Note'] as String?,
          isComplete: json['IsComplete'] as bool? ?? false,
        );

Map<String, dynamic> _$$InventoryCountSaleSavePayloadImplToJson(
        _$InventoryCountSaleSavePayloadImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'Code': instance.code,
      'Name': instance.name,
      'WarehouseID': instance.warehouseId,
      'EmployeeID': instance.employeeId,
      'DateCount': instance.dateCount,
      'Note': instance.note,
      'IsComplete': instance.isComplete,
    };

_$InventoryCountSaleSaveResultImpl _$$InventoryCountSaleSaveResultImplFromJson(
        Map<String, dynamic> json) =>
    _$InventoryCountSaleSaveResultImpl(
      id: (json['ID'] as num?)?.toInt(),
      code: json['Code'] as String?,
      name: json['Name'] as String?,
      warehouseId: (json['WareHouseID'] as num?)?.toInt(),
      employeeId: (json['EmployeeID'] as num?)?.toInt(),
      dateCount: json['DateCount'] as String?,
      note: json['Note'] as String?,
      createdDate: json['CreatedDate'] as String?,
      createdBy: json['CreatedBy'] as String?,
      updatedDate: json['UpdatedDate'] as String?,
      updatedBy: json['UpdatedBy'] as String?,
      isDeleted: json['IsDeleted'] as bool?,
      isComplete: json['IsComplete'] as bool?,
    );

Map<String, dynamic> _$$InventoryCountSaleSaveResultImplToJson(
        _$InventoryCountSaleSaveResultImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'Code': instance.code,
      'Name': instance.name,
      'WareHouseID': instance.warehouseId,
      'EmployeeID': instance.employeeId,
      'DateCount': instance.dateCount,
      'Note': instance.note,
      'CreatedDate': instance.createdDate,
      'CreatedBy': instance.createdBy,
      'UpdatedDate': instance.updatedDate,
      'UpdatedBy': instance.updatedBy,
      'IsDeleted': instance.isDeleted,
      'IsComplete': instance.isComplete,
    };

_$InventoryCountSaleDetailImpl _$$InventoryCountSaleDetailImplFromJson(
        Map<String, dynamic> json) =>
    _$InventoryCountSaleDetailImpl(
      id: (json['ID'] as num?)?.toInt(),
      code: json['Code'] as String?,
      name: json['Name'] as String?,
      warehouseId: (json['WareHouseID'] as num?)?.toInt(),
      employeeId: (json['EmployeeID'] as num?)?.toInt(),
      dateCount: json['DateCount'] as String?,
      note: json['Note'] as String?,
      createdDate: json['CreatedDate'] as String?,
      createdBy: json['CreatedBy'] as String?,
      updatedDate: json['UpdatedDate'] as String?,
      updatedBy: json['UpdatedBy'] as String?,
      isDeleted: json['IsDeleted'] as bool?,
      isComplete: json['IsComplete'] as bool?,
    );

Map<String, dynamic> _$$InventoryCountSaleDetailImplToJson(
        _$InventoryCountSaleDetailImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'Code': instance.code,
      'Name': instance.name,
      'WareHouseID': instance.warehouseId,
      'EmployeeID': instance.employeeId,
      'DateCount': instance.dateCount,
      'Note': instance.note,
      'CreatedDate': instance.createdDate,
      'CreatedBy': instance.createdBy,
      'UpdatedDate': instance.updatedDate,
      'UpdatedBy': instance.updatedBy,
      'IsDeleted': instance.isDeleted,
      'IsComplete': instance.isComplete,
    };

_$InventoryCountSaleSheetImpl _$$InventoryCountSaleSheetImplFromJson(
        Map<String, dynamic> json) =>
    _$InventoryCountSaleSheetImpl(
      master: json['Master'] == null
          ? null
          : InventoryCountSaleSheetMaster.fromJson(
              json['Master'] as Map<String, dynamic>),
      items: (json['Items'] as List<dynamic>?)
              ?.map((e) => InventoryCountSaleSheetItem.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$InventoryCountSaleSheetImplToJson(
        _$InventoryCountSaleSheetImpl instance) =>
    <String, dynamic>{
      'Master': instance.master,
      'Items': instance.items,
    };

_$InventoryCountSaleSheetMasterImpl
    _$$InventoryCountSaleSheetMasterImplFromJson(Map<String, dynamic> json) =>
        _$InventoryCountSaleSheetMasterImpl(
          id: (json['ID'] as num?)?.toInt(),
          code: json['Code'] as String?,
          name: json['Name'] as String?,
          warehouseId: (json['WareHouseID'] as num?)?.toInt(),
          warehouseName: json['WarehouseName'] as String?,
          employeeId: (json['EmployeeID'] as num?)?.toInt(),
          employeeName: json['EmployeeName'] as String?,
          employeeCode: json['EmployeeCode'] as String?,
          dateCount: json['DateCount'] as String?,
          note: json['Note'] as String?,
          createdDate: json['CreatedDate'] as String?,
          createdBy: json['CreatedBy'] as String?,
          updatedDate: json['UpdatedDate'] as String?,
          updatedBy: json['UpdatedBy'] as String?,
          isDeleted: json['IsDeleted'] as bool?,
          isComplete: json['IsComplete'] as bool?,
        );

Map<String, dynamic> _$$InventoryCountSaleSheetMasterImplToJson(
        _$InventoryCountSaleSheetMasterImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'Code': instance.code,
      'Name': instance.name,
      'WareHouseID': instance.warehouseId,
      'WarehouseName': instance.warehouseName,
      'EmployeeID': instance.employeeId,
      'EmployeeName': instance.employeeName,
      'EmployeeCode': instance.employeeCode,
      'DateCount': instance.dateCount,
      'Note': instance.note,
      'CreatedDate': instance.createdDate,
      'CreatedBy': instance.createdBy,
      'UpdatedDate': instance.updatedDate,
      'UpdatedBy': instance.updatedBy,
      'IsDeleted': instance.isDeleted,
      'IsComplete': instance.isComplete,
    };

_$InventoryCheckSaleWarehouseImpl _$$InventoryCheckSaleWarehouseImplFromJson(
        Map<String, dynamic> json) =>
    _$InventoryCheckSaleWarehouseImpl(
      id: (json['ID'] as num?)?.toInt(),
      warehouseCode: json['WarehouseCode'] as String?,
      warehouseName: json['WarehouseName'] as String?,
    );

Map<String, dynamic> _$$InventoryCheckSaleWarehouseImplToJson(
        _$InventoryCheckSaleWarehouseImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'WarehouseCode': instance.warehouseCode,
      'WarehouseName': instance.warehouseName,
    };

_$InventoryProductGroupRtcSaleImpl _$$InventoryProductGroupRtcSaleImplFromJson(
        Map<String, dynamic> json) =>
    _$InventoryProductGroupRtcSaleImpl(
      id: (json['ID'] as num?)?.toInt(),
      groupNo: json['ProductGroupNo'] as String?,
      groupName: json['ProductGroupName'] as String?,
      numberOrder: (json['NumberOrder'] as num?)?.toInt(),
      warehouseId: (json['WarehouseID'] as num?)?.toInt(),
      warehouseType: (json['WarehouseType'] as num?)?.toInt(),
      isDeleted: json['IsDeleted'] as bool? ?? false,
    );

Map<String, dynamic> _$$InventoryProductGroupRtcSaleImplToJson(
        _$InventoryProductGroupRtcSaleImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'ProductGroupNo': instance.groupNo,
      'ProductGroupName': instance.groupName,
      'NumberOrder': instance.numberOrder,
      'WarehouseID': instance.warehouseId,
      'WarehouseType': instance.warehouseType,
      'IsDeleted': instance.isDeleted,
    };

_$InventoryCountSaleSheetItemImpl _$$InventoryCountSaleSheetItemImplFromJson(
        Map<String, dynamic> json) =>
    _$InventoryCountSaleSheetItemImpl(
      id: (json['ID'] as num?)?.toInt(),
      warehouseInventoryCountSaleId:
          (json['WarehouseInventoryCountID'] as num?)?.toInt(),
      productRtcId: (json['ProductRTCID'] as num?)?.toInt(),
      productCode: json['ProductCode'] as String?,
      productName: json['ProductName'] as String?,
      productCodeRtc: json['ProductCodeRTC'] as String?,
      maker: json['Maker'] as String?,
      unitName: json['UnitName'] as String?,
      addressBox: json['AddressBox'] as String?,
      locationName: json['LocationName'] as String?,
      serialNumber: json['SerialNumber'] as String?,
      serial: json['Serial'] as String?,
      partNumber: json['PartNumber'] as String?,
      productGroupRtcId: (json['ProductGroupRTCID'] as num?)?.toInt(),
      productGroupName: json['ProductGroupName'] as String?,
      modulaLocationName: json['ModulaLocationName'] as String?,
      numberInStore: (json['NumberInStore'] as num?)?.toInt() ?? 0,
      inventoryReal: (json['InventoryReal'] as num?)?.toInt() ?? 0,
      numberImport: (json['NumberImport'] as num?)?.toDouble() ?? 0,
      numberExport: (json['NumberExport'] as num?)?.toDouble() ?? 0,
      numberBorrowing: (json['NumberBorrowing'] as num?)?.toInt() ?? 0,
      quantityExportMuon: (json['QuantityExportMuon'] as num?)?.toInt() ?? 0,
      quantityActual: (json['QuantityActual'] as num?)?.toDouble(),
      difference: (json['Difference'] as num?)?.toDouble(),
      note: json['Note'] as String?,
      hasCounted: json['HasCounted'] as bool? ?? false,
      borrowedQuantity: (json['BorrowedQuantity'] as num?)?.toDouble(),
      customerBorrowedQuantity:
          (json['CustomerBorrowedQuantity'] as num?)?.toDouble(),
      inventoryQuantity: (json['InventoryQuantity'] as num?)?.toDouble(),
      productLocationId: (json['ProductLocationID'] as num?)?.toInt(),
      updatedDate: json['UpdatedDate'] as String?,
      updatedBy: json['UpdatedBy'] as String?,
    );

Map<String, dynamic> _$$InventoryCountSaleSheetItemImplToJson(
        _$InventoryCountSaleSheetItemImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'WarehouseInventoryCountID': instance.warehouseInventoryCountSaleId,
      'ProductRTCID': instance.productRtcId,
      'ProductCode': instance.productCode,
      'ProductName': instance.productName,
      'ProductCodeRTC': instance.productCodeRtc,
      'Maker': instance.maker,
      'UnitName': instance.unitName,
      'AddressBox': instance.addressBox,
      'LocationName': instance.locationName,
      'SerialNumber': instance.serialNumber,
      'Serial': instance.serial,
      'PartNumber': instance.partNumber,
      'ProductGroupRTCID': instance.productGroupRtcId,
      'ProductGroupName': instance.productGroupName,
      'ModulaLocationName': instance.modulaLocationName,
      'NumberInStore': instance.numberInStore,
      'InventoryReal': instance.inventoryReal,
      'NumberImport': instance.numberImport,
      'NumberExport': instance.numberExport,
      'NumberBorrowing': instance.numberBorrowing,
      'QuantityExportMuon': instance.quantityExportMuon,
      'QuantityActual': instance.quantityActual,
      'Difference': instance.difference,
      'Note': instance.note,
      'HasCounted': instance.hasCounted,
      'BorrowedQuantity': instance.borrowedQuantity,
      'CustomerBorrowedQuantity': instance.customerBorrowedQuantity,
      'InventoryQuantity': instance.inventoryQuantity,
      'ProductLocationID': instance.productLocationId,
      'UpdatedDate': instance.updatedDate,
      'UpdatedBy': instance.updatedBy,
    };

_$InventoryProductLocationSaleImpl _$$InventoryProductLocationSaleImplFromJson(
        Map<String, dynamic> json) =>
    _$InventoryProductLocationSaleImpl(
      id: (json['ID'] as num?)?.toInt(),
      locationCode: json['LocationCode'] as String?,
      locationName: json['LocationName'] as String?,
      oldLocationName: json['OldLocationName'] as String?,
      warehouseId: (json['WarehouseID'] as num?)?.toInt(),
      locationType: (json['LocationType'] as num?)?.toInt(),
      stt: (json['STT'] as num?)?.toInt(),
      totalCount: (json['TotalCount'] as num?)?.toInt() ?? 0,
      countedCount: (json['CountedCount'] as num?)?.toInt() ?? 0,
      uncountedCount: (json['UncountedCount'] as num?)?.toInt() ?? 0,
      isCompleted: json['IsCompleted'] as bool? ?? false,
    );

Map<String, dynamic> _$$InventoryProductLocationSaleImplToJson(
        _$InventoryProductLocationSaleImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'LocationCode': instance.locationCode,
      'LocationName': instance.locationName,
      'OldLocationName': instance.oldLocationName,
      'WarehouseID': instance.warehouseId,
      'LocationType': instance.locationType,
      'STT': instance.stt,
      'TotalCount': instance.totalCount,
      'CountedCount': instance.countedCount,
      'UncountedCount': instance.uncountedCount,
      'IsCompleted': instance.isCompleted,
    };

_$InventoryModulaLocationSaleGroupImpl
    _$$InventoryModulaLocationSaleGroupImplFromJson(
            Map<String, dynamic> json) =>
        _$InventoryModulaLocationSaleGroupImpl(
          id: (json['ModulaLocationID'] as num?)?.toInt(),
          stt: (json['STT'] as num?)?.toInt(),
          code: json['Code'] as String?,
          name: json['Name'] as String?,
          totalCount: (json['TotalCount'] as num?)?.toInt() ?? 0,
          countedCount: (json['CountedCount'] as num?)?.toInt() ?? 0,
          uncountedCount: (json['UncountedCount'] as num?)?.toInt() ?? 0,
          isCompleted: json['IsCompleted'] as bool? ?? false,
        );

Map<String, dynamic> _$$InventoryModulaLocationSaleGroupImplToJson(
        _$InventoryModulaLocationSaleGroupImpl instance) =>
    <String, dynamic>{
      'ModulaLocationID': instance.id,
      'STT': instance.stt,
      'Code': instance.code,
      'Name': instance.name,
      'TotalCount': instance.totalCount,
      'CountedCount': instance.countedCount,
      'UncountedCount': instance.uncountedCount,
      'IsCompleted': instance.isCompleted,
    };

_$InventoryModulaLocationSaleDetailImpl
    _$$InventoryModulaLocationSaleDetailImplFromJson(
            Map<String, dynamic> json) =>
        _$InventoryModulaLocationSaleDetailImpl(
          modulaLocationId: (json['ModulaLocationID'] as num?)?.toInt(),
          modulaStt: (json['ModulaSTT'] as num?)?.toInt(),
          modulaLocationCode: json['ModulaLocationCode'] as String?,
          name: json['Name'] as String?,
          detailId: (json['ModulaLocationDetailID'] as num?)?.toInt(),
          detailStt: (json['DetailSTT'] as num?)?.toInt(),
          detailCode: json['ModulaLocationDetailCode'] as String?,
          detailName: json['ModulaLocationDetailName'] as String?,
          locationName: json['LocationName'] as String?,
          totalCount: (json['TotalCount'] as num?)?.toInt() ?? 0,
          countedCount: (json['CountedCount'] as num?)?.toInt() ?? 0,
          uncountedCount: (json['UncountedCount'] as num?)?.toInt() ?? 0,
          isCompleted: json['IsCompleted'] as bool? ?? false,
        );

Map<String, dynamic> _$$InventoryModulaLocationSaleDetailImplToJson(
        _$InventoryModulaLocationSaleDetailImpl instance) =>
    <String, dynamic>{
      'ModulaLocationID': instance.modulaLocationId,
      'ModulaSTT': instance.modulaStt,
      'ModulaLocationCode': instance.modulaLocationCode,
      'Name': instance.name,
      'ModulaLocationDetailID': instance.detailId,
      'DetailSTT': instance.detailStt,
      'ModulaLocationDetailCode': instance.detailCode,
      'ModulaLocationDetailName': instance.detailName,
      'LocationName': instance.locationName,
      'TotalCount': instance.totalCount,
      'CountedCount': instance.countedCount,
      'UncountedCount': instance.uncountedCount,
      'IsCompleted': instance.isCompleted,
    };

_$InventoryLocationSaleProgressImpl
    _$$InventoryLocationSaleProgressImplFromJson(Map<String, dynamic> json) =>
        _$InventoryLocationSaleProgressImpl(
          productLocations: (json['ProductLocations'] as List<dynamic>?)
                  ?.map((e) => InventoryProductLocationSale.fromJson(
                      e as Map<String, dynamic>))
                  .toList() ??
              const [],
          modulaLocationGroups: (json['ModulaLocationGroups'] as List<dynamic>?)
                  ?.map((e) => InventoryModulaLocationSaleGroup.fromJson(
                      e as Map<String, dynamic>))
                  .toList() ??
              const [],
          modulaLocations: (json['ModulaLocations'] as List<dynamic>?)
                  ?.map((e) => InventoryModulaLocationSaleDetail.fromJson(
                      e as Map<String, dynamic>))
                  .toList() ??
              const [],
        );

Map<String, dynamic> _$$InventoryLocationSaleProgressImplToJson(
        _$InventoryLocationSaleProgressImpl instance) =>
    <String, dynamic>{
      'ProductLocations': instance.productLocations,
      'ModulaLocationGroups': instance.modulaLocationGroups,
      'ModulaLocations': instance.modulaLocations,
    };
