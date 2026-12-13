// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_lookup_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SaleLocationNodeImpl _$$SaleLocationNodeImplFromJson(
        Map<String, dynamic> json) =>
    _$SaleLocationNodeImpl(
      id: (json['ID'] as num?)?.toInt(),
      parentId: (json['ParentID'] as num?)?.toInt(),
      levelType: json['LevelType'] as String?,
      warehouseId: (json['WarehouseID'] as num?)?.toInt(),
      productGroupId: (json['ProductGroupID'] as num?)?.toInt(),
      productGroupCode: json['ProductGroupCode'] as String?,
      productGroupName: json['ProductGroupName'] as String?,
      zoneName: json['ZoneName'] as String?,
      rackName: json['RackName'] as String?,
      aisleName: json['AisleName'] as String?,
      floorName: json['FloorName'] as String?,
      rowName: json['RowName'] as String?,
      binName: json['BinName'] as String?,
      locationCode: json['LocationCode'] as String?,
      locationName: json['LocationName'] as String?,
      fullPathText: json['FullPathText'] as String?,
      stt: (json['STT'] as num?)?.toInt(),
      isAssignable: json['IsAssignable'] as bool?,
      note: json['Note'] as String?,
      createdBy: json['CreatedBy'] as String?,
      createdDate: json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String),
      updatedBy: json['UpdatedBy'] as String?,
      updatedDate: json['UpdatedDate'] == null
          ? null
          : DateTime.parse(json['UpdatedDate'] as String),
      isDeleted: json['IsDeleted'],
      productCount: (json['ProductCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$SaleLocationNodeImplToJson(
        _$SaleLocationNodeImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'ParentID': instance.parentId,
      'LevelType': instance.levelType,
      'WarehouseID': instance.warehouseId,
      'ProductGroupID': instance.productGroupId,
      'ProductGroupCode': instance.productGroupCode,
      'ProductGroupName': instance.productGroupName,
      'ZoneName': instance.zoneName,
      'RackName': instance.rackName,
      'AisleName': instance.aisleName,
      'FloorName': instance.floorName,
      'RowName': instance.rowName,
      'BinName': instance.binName,
      'LocationCode': instance.locationCode,
      'LocationName': instance.locationName,
      'FullPathText': instance.fullPathText,
      'STT': instance.stt,
      'IsAssignable': instance.isAssignable,
      'Note': instance.note,
      'CreatedBy': instance.createdBy,
      'CreatedDate': instance.createdDate?.toIso8601String(),
      'UpdatedBy': instance.updatedBy,
      'UpdatedDate': instance.updatedDate?.toIso8601String(),
      'IsDeleted': instance.isDeleted,
      'ProductCount': instance.productCount,
    };

_$SaleProductImpl _$$SaleProductImplFromJson(Map<String, dynamic> json) =>
    _$SaleProductImpl(
      inventoryId: (json['InventoryID'] as num?)?.toInt(),
      warehouseId: (json['WarehouseID'] as num?)?.toInt(),
      warehouseCode: json['WarehouseCode'] as String?,
      warehouseName: json['WarehouseName'] as String?,
      productSaleId: (json['ProductSaleID'] as num?)?.toInt(),
      productCode: json['ProductCode'] as String?,
      productName: json['ProductName'] as String?,
      productNewCode: json['ProductNewCode'] as String?,
      qCode: json['QCode'] as String?,
      maker: json['Maker'] as String?,
      firmName: json['FirmName'] as String?,
      unit: json['Unit'] as String?,
      specifications: json['Specifications'] as String?,
      addressBox: json['AddressBox'] as String?,
      note: json['Note'] as String?,
      productGroupId: (json['ProductGroupID'] as num?)?.toInt(),
      productGroupCode: json['ProductGroupCode'] as String?,
      productGroupName: json['ProductGroupName'] as String?,
      locationQty: (json['LocationQty'] as num?)?.toDouble(),
      totalQuantityLast: (json['TotalQuantityLast'] as num?)?.toDouble(),
      linkId: (json['LinkID'] as num?)?.toInt(),
      locationId: (json['LocationID'] as num?)?.toInt(),
      zoneName: json['ZoneName'] as String?,
      rackName: json['RackName'] as String?,
      aisleName: json['AisleName'] as String?,
      floorName: json['FloorName'] as String?,
      rowName: json['RowName'] as String?,
      binName: json['BinName'] as String?,
      locationCode: json['LocationCode'] as String?,
      locationName: json['LocationName'] as String?,
      fullPathText: json['FullPathText'] as String?,
    );

Map<String, dynamic> _$$SaleProductImplToJson(_$SaleProductImpl instance) =>
    <String, dynamic>{
      'InventoryID': instance.inventoryId,
      'WarehouseID': instance.warehouseId,
      'WarehouseCode': instance.warehouseCode,
      'WarehouseName': instance.warehouseName,
      'ProductSaleID': instance.productSaleId,
      'ProductCode': instance.productCode,
      'ProductName': instance.productName,
      'ProductNewCode': instance.productNewCode,
      'QCode': instance.qCode,
      'Maker': instance.maker,
      'FirmName': instance.firmName,
      'Unit': instance.unit,
      'Specifications': instance.specifications,
      'AddressBox': instance.addressBox,
      'Note': instance.note,
      'ProductGroupID': instance.productGroupId,
      'ProductGroupCode': instance.productGroupCode,
      'ProductGroupName': instance.productGroupName,
      'LocationQty': instance.locationQty,
      'TotalQuantityLast': instance.totalQuantityLast,
      'LinkID': instance.linkId,
      'LocationID': instance.locationId,
      'ZoneName': instance.zoneName,
      'RackName': instance.rackName,
      'AisleName': instance.aisleName,
      'FloorName': instance.floorName,
      'RowName': instance.rowName,
      'BinName': instance.binName,
      'LocationCode': instance.locationCode,
      'LocationName': instance.locationName,
      'FullPathText': instance.fullPathText,
    };
