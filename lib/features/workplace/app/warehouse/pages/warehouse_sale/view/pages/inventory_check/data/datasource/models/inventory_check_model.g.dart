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
      productGroupId: (json['ProductGroupID'] as num?)?.toInt(),
      productGroupName: json['ProductGroupName'] as String?,
      productGroupCode: json['ProductGroupCode'] as String?,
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
      'ProductGroupID': instance.productGroupId,
      'ProductGroupName': instance.productGroupName,
      'ProductGroupCode': instance.productGroupCode,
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
          productGroupId: (json['ProductGroupID'] as num?)?.toInt(),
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
      'ProductGroupID': instance.productGroupId,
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
      productGroupId: (json['ProductGroupID'] as num?)?.toInt(),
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
      'ProductGroupID': instance.productGroupId,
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
          productGroupId: (json['ProductGroupID'] as num?)?.toInt(),
          productGroupName: json['ProductGroupName'] as String?,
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
      'ProductGroupID': instance.productGroupId,
      'ProductGroupName': instance.productGroupName,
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

_$InventoryCheckSaleProductGroupImpl
    _$$InventoryCheckSaleProductGroupImplFromJson(Map<String, dynamic> json) =>
        _$InventoryCheckSaleProductGroupImpl(
          id: (json['ID'] as num?)?.toInt(),
          groupCode: json['ProductGroupID'] as String?,
          groupName: json['ProductGroupName'] as String?,
          isVisible: json['IsVisible'] as bool?,
          employeeId: (json['EmployeeID'] as num?)?.toInt(),
          parentId: (json['ParentID'] as num?)?.toInt(),
          stt: (json['STT'] as num?)?.toInt(),
          isView: (json['IsView'] as num?)?.toInt(),
        );

Map<String, dynamic> _$$InventoryCheckSaleProductGroupImplToJson(
        _$InventoryCheckSaleProductGroupImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'ProductGroupID': instance.groupCode,
      'ProductGroupName': instance.groupName,
      'IsVisible': instance.isVisible,
      'EmployeeID': instance.employeeId,
      'ParentID': instance.parentId,
      'STT': instance.stt,
      'IsView': instance.isView,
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
          (json['WarehouseInventoryCountSaleID'] as num?)?.toInt(),
      productSaleId: (json['ProductSaleID'] as num?)?.toInt(),
      productCode: json['ProductCode'] as String?,
      productName: json['ProductName'] as String?,
      productNewCode: json['ProductNewCode'] as String?,
      qCode: json['QCode'] as String?,
      maker: json['Maker'] as String?,
      unitName: json['Unit'] as String?,
      addressBox: json['AddressBox'] as String?,
      locationName: json['LocationName'] as String?,
      productGroupRtcId: (json['ProductGroupID'] as num?)?.toInt(),
      productGroupName: json['ProductGroupName'] as String?,
      locationId: (json['LocationID'] as num?)?.toInt(),
      locationCode: json['LocationCode'] as String?,
      fullPathText: json['FullPathText'] as String?,
      hasLocationLedger: json['HasLocationLedger'] as bool?,
      isComplete: json['IsComplete'] as bool? ?? false,
      serial: json['Serial'] as String?,
      numberInStore: (json['InventoryQuantity'] as num?)?.toDouble() ?? 0,
      totalQuantityLastActual:
          (json['TotalQuantityLastActual'] as num?)?.toDouble(),
      locationQty: (json['LocationQty'] as num?)?.toDouble(),
      locationCount: (json['LocationCount'] as num?)?.toInt(),
      totalActualByProduct: (json['TotalActualByProduct'] as num?)?.toDouble(),
      quantityActual: (json['QuantityActual'] as num?)?.toDouble(),
      difference: (json['Difference'] as num?)?.toDouble(),
      note: json['Note'] as String?,
      hasCounted: json['HasCounted'] as bool? ?? false,
      projectCodeUnexported: json['ProjectCodeUnexported'] as String?,
    );

Map<String, dynamic> _$$InventoryCountSaleSheetItemImplToJson(
        _$InventoryCountSaleSheetItemImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'WarehouseInventoryCountSaleID': instance.warehouseInventoryCountSaleId,
      'ProductSaleID': instance.productSaleId,
      'ProductCode': instance.productCode,
      'ProductName': instance.productName,
      'ProductNewCode': instance.productNewCode,
      'QCode': instance.qCode,
      'Maker': instance.maker,
      'Unit': instance.unitName,
      'AddressBox': instance.addressBox,
      'LocationName': instance.locationName,
      'ProductGroupID': instance.productGroupRtcId,
      'ProductGroupName': instance.productGroupName,
      'LocationID': instance.locationId,
      'LocationCode': instance.locationCode,
      'FullPathText': instance.fullPathText,
      'HasLocationLedger': instance.hasLocationLedger,
      'IsComplete': instance.isComplete,
      'Serial': instance.serial,
      'InventoryQuantity': instance.numberInStore,
      'TotalQuantityLastActual': instance.totalQuantityLastActual,
      'LocationQty': instance.locationQty,
      'LocationCount': instance.locationCount,
      'TotalActualByProduct': instance.totalActualByProduct,
      'QuantityActual': instance.quantityActual,
      'Difference': instance.difference,
      'Note': instance.note,
      'HasCounted': instance.hasCounted,
      'ProjectCodeUnexported': instance.projectCodeUnexported,
    };
