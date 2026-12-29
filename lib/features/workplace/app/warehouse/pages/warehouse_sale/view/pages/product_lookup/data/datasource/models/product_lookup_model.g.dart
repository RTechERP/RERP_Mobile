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

_$SaleAssignInventoryImpl _$$SaleAssignInventoryImplFromJson(
        Map<String, dynamic> json) =>
    _$SaleAssignInventoryImpl(
      inventoryId: (json['InventoryID'] as num?)?.toInt(),
      productSaleId: (json['ProductSaleID'] as num?)?.toInt(),
      warehouseId: (json['WarehouseID'] as num?)?.toInt(),
      warehouseCode: json['WarehouseCode'] as String?,
      warehouseName: json['WarehouseName'] as String?,
      productCode: json['ProductCode'] as String?,
      productName: json['ProductName'] as String?,
      productNewCode: json['ProductNewCode'] as String?,
      totalQuantityLast: (json['TotalQuantityLast'] as num?)?.toDouble(),
      addressBox: json['AddressBox'] as String?,
      locationIds: (json['LocationIDs'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      productGroupId: (json['ProductGroupID'] as num?)?.toInt(),
      productGroupName: json['ProductGroupName'] as String?,
    );

Map<String, dynamic> _$$SaleAssignInventoryImplToJson(
        _$SaleAssignInventoryImpl instance) =>
    <String, dynamic>{
      'InventoryID': instance.inventoryId,
      'ProductSaleID': instance.productSaleId,
      'WarehouseID': instance.warehouseId,
      'WarehouseCode': instance.warehouseCode,
      'WarehouseName': instance.warehouseName,
      'ProductCode': instance.productCode,
      'ProductName': instance.productName,
      'ProductNewCode': instance.productNewCode,
      'TotalQuantityLast': instance.totalQuantityLast,
      'AddressBox': instance.addressBox,
      'LocationIDs': instance.locationIds,
      'ProductGroupID': instance.productGroupId,
      'ProductGroupName': instance.productGroupName,
    };

_$SaleAssignProductLocationsRequestImpl
    _$$SaleAssignProductLocationsRequestImplFromJson(
            Map<String, dynamic> json) =>
        _$SaleAssignProductLocationsRequestImpl(
          warehouseId: (json['warehouseID'] as num).toInt(),
          inventoryIds: (json['inventoryIDs'] as List<dynamic>)
              .map((e) => (e as num).toInt())
              .toList(),
          productSaleIds: (json['productSaleIDs'] as List<dynamic>)
              .map((e) => (e as num).toInt())
              .toList(),
          locationIds: (json['locationIDs'] as List<dynamic>)
              .map((e) => (e as num).toInt())
              .toList(),
          replaceExisting: json['replaceExisting'] as bool,
          locationQuantities: (json['locationQuantities'] as List<dynamic>?)
              ?.map((e) => SaleAssignLocationQuantity.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$SaleAssignProductLocationsRequestImplToJson(
    _$SaleAssignProductLocationsRequestImpl instance) {
  final val = <String, dynamic>{
    'warehouseID': instance.warehouseId,
    'inventoryIDs': instance.inventoryIds,
    'productSaleIDs': instance.productSaleIds,
    'locationIDs': instance.locationIds,
    'replaceExisting': instance.replaceExisting,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('locationQuantities', instance.locationQuantities);
  return val;
}

_$SaleAssignLocationQuantityImpl _$$SaleAssignLocationQuantityImplFromJson(
        Map<String, dynamic> json) =>
    _$SaleAssignLocationQuantityImpl(
      inventoryId: (json['inventoryID'] as num?)?.toInt(),
      productSaleId: (json['productSaleID'] as num?)?.toInt(),
      locationId: (json['locationID'] as num).toInt(),
      quantity: (json['quantity'] as num).toDouble(),
    );

Map<String, dynamic> _$$SaleAssignLocationQuantityImplToJson(
        _$SaleAssignLocationQuantityImpl instance) =>
    <String, dynamic>{
      'inventoryID': instance.inventoryId,
      'productSaleID': instance.productSaleId,
      'locationID': instance.locationId,
      'quantity': instance.quantity,
    };

_$SaleProductLocationImpl _$$SaleProductLocationImplFromJson(
        Map<String, dynamic> json) =>
    _$SaleProductLocationImpl(
      linkId: (json['LinkID'] as num?)?.toInt(),
      locationId: (json['LocationID'] as num?)?.toInt(),
      locationCode: json['LocationCode'] as String?,
      locationName: json['LocationName'] as String?,
      fullPathText: json['FullPathText'] as String?,
      warehouseId: (json['WarehouseID'] as num?)?.toInt(),
      inventoryId: (json['InventoryID'] as num?)?.toInt(),
      productSaleId: (json['ProductSaleID'] as num?)?.toInt(),
      isPrimary: json['IsPrimary'] as bool?,
      locationQty: (json['LocationQty'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$SaleProductLocationImplToJson(
        _$SaleProductLocationImpl instance) =>
    <String, dynamic>{
      'LinkID': instance.linkId,
      'LocationID': instance.locationId,
      'LocationCode': instance.locationCode,
      'LocationName': instance.locationName,
      'FullPathText': instance.fullPathText,
      'WarehouseID': instance.warehouseId,
      'InventoryID': instance.inventoryId,
      'ProductSaleID': instance.productSaleId,
      'IsPrimary': instance.isPrimary,
      'LocationQty': instance.locationQty,
    };

_$SaleRemoveProductLocationRequestImpl
    _$$SaleRemoveProductLocationRequestImplFromJson(
            Map<String, dynamic> json) =>
        _$SaleRemoveProductLocationRequestImpl(
          linkId: (json['linkID'] as num?)?.toInt(),
          inventoryId: (json['inventoryID'] as num?)?.toInt(),
          productSaleId: (json['productSaleID'] as num?)?.toInt(),
          locationId: (json['locationID'] as num).toInt(),
        );

Map<String, dynamic> _$$SaleRemoveProductLocationRequestImplToJson(
        _$SaleRemoveProductLocationRequestImpl instance) =>
    <String, dynamic>{
      'linkID': instance.linkId,
      'inventoryID': instance.inventoryId,
      'productSaleID': instance.productSaleId,
      'locationID': instance.locationId,
    };

_$SaleAssignResultImpl _$$SaleAssignResultImplFromJson(
        Map<String, dynamic> json) =>
    _$SaleAssignResultImpl(
      updatedProductCount: (json['UpdatedProductCount'] as num?)?.toInt(),
      locationCount: (json['LocationCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$SaleAssignResultImplToJson(
        _$SaleAssignResultImpl instance) =>
    <String, dynamic>{
      'UpdatedProductCount': instance.updatedProductCount,
      'LocationCount': instance.locationCount,
    };
