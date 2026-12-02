// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_lookup_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductLookupRackShelfImpl _$$ProductLookupRackShelfImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductLookupRackShelfImpl(
      id: (json['ID'] as num?)?.toInt(),
      warehouseId: (json['WarehouseID'] as num?)?.toInt(),
      warehouseType: (json['WarehouseType'] as num?)?.toInt(),
      parentId: (json['ParentID'] as num?)?.toInt(),
      code: json['Code'] as String?,
      name: json['Name'] as String?,
      parentCode: json['ParentCode'] as String?,
      parentName: json['ParentName'] as String?,
      childCount: (json['ChildCount'] as num?)?.toInt(),
      locationCount: (json['LocationCount'] as num?)?.toInt(),
      assignedProductCount: (json['AssignedProductCount'] as num?)?.toInt(),
      stt: (json['STT'] as num?)?.toInt(),
      isDeleted: json['IsDeleted'],
    );

Map<String, dynamic> _$$ProductLookupRackShelfImplToJson(
        _$ProductLookupRackShelfImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'WarehouseID': instance.warehouseId,
      'WarehouseType': instance.warehouseType,
      'ParentID': instance.parentId,
      'Code': instance.code,
      'Name': instance.name,
      'ParentCode': instance.parentCode,
      'ParentName': instance.parentName,
      'ChildCount': instance.childCount,
      'LocationCount': instance.locationCount,
      'AssignedProductCount': instance.assignedProductCount,
      'STT': instance.stt,
      'IsDeleted': instance.isDeleted,
    };

_$ProductLookupLocationImpl _$$ProductLookupLocationImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductLookupLocationImpl(
      id: (json['ID'] as num?)?.toInt(),
      warehouseId: (json['WarehouseID'] as num?)?.toInt(),
      warehouseType: (json['WarehouseType'] as num?)?.toInt(),
      rackId: (json['RackID'] as num?)?.toInt(),
      rackCode: json['RackCode'] as String?,
      rackName: json['RackName'] as String?,
      shelfId: (json['ShelfID'] as num?)?.toInt(),
      shelfCode: json['ShelfCode'] as String?,
      shelfName: json['ShelfName'] as String?,
      locationCode: json['LocationCode'] as String?,
      locationName: json['LocationName'] as String?,
      oldLocationName: json['OldLocationName'] as String?,
      fullPathText: json['FullPathText'] as String?,
      locationCodeDisplay: json['LocationCodeDisplay'] as String?,
      rawLocationCode: json['RawLocationCode'] as String?,
      locationType: (json['LocationType'] as num?)?.toInt(),
      locationTypeText: json['LocationTypeText'] as String?,
      coordinatesX: (json['CoordinatesX'] as num?)?.toDouble(),
      coordinatesY: (json['CoordinatesY'] as num?)?.toDouble(),
      createdDate: json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String),
      createdBy: json['CreatedBy'] as String?,
      updatedDate: json['UpdatedDate'] == null
          ? null
          : DateTime.parse(json['UpdatedDate'] as String),
      updatedBy: json['UpdatedBy'] as String?,
      stt: (json['STT'] as num?)?.toInt(),
      isDeleted: json['IsDeleted'],
    );

Map<String, dynamic> _$$ProductLookupLocationImplToJson(
        _$ProductLookupLocationImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'WarehouseID': instance.warehouseId,
      'WarehouseType': instance.warehouseType,
      'RackID': instance.rackId,
      'RackCode': instance.rackCode,
      'RackName': instance.rackName,
      'ShelfID': instance.shelfId,
      'ShelfCode': instance.shelfCode,
      'ShelfName': instance.shelfName,
      'LocationCode': instance.locationCode,
      'LocationName': instance.locationName,
      'OldLocationName': instance.oldLocationName,
      'FullPathText': instance.fullPathText,
      'LocationCodeDisplay': instance.locationCodeDisplay,
      'RawLocationCode': instance.rawLocationCode,
      'LocationType': instance.locationType,
      'LocationTypeText': instance.locationTypeText,
      'CoordinatesX': instance.coordinatesX,
      'CoordinatesY': instance.coordinatesY,
      'CreatedDate': instance.createdDate?.toIso8601String(),
      'CreatedBy': instance.createdBy,
      'UpdatedDate': instance.updatedDate?.toIso8601String(),
      'UpdatedBy': instance.updatedBy,
      'STT': instance.stt,
      'IsDeleted': instance.isDeleted,
    };

_$ProductLookupItemImpl _$$ProductLookupItemImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductLookupItemImpl(
      linkId: (json['LinkID'] as num?)?.toInt(),
      id: (json['ID'] as num?)?.toInt(),
      productRtcQrCodeId: (json['ProductRTCQRCodeID'] as num?)?.toInt(),
      productQrCode: json['ProductQRCode'] as String?,
      qrStatus: (json['QRStatus'] as num?)?.toInt(),
      qrStatusText: json['QRStatusText'] as String?,
      productCode: json['ProductCode'] as String?,
      productName: json['ProductName'] as String?,
      productCodeRtc: json['ProductCodeRTC'] as String?,
      productGroupName: json['ProductGroupName'] as String?,
      maker: json['Maker'] as String?,
      serialNumber: json['SerialNumber'] as String?,
      partNumber: json['PartNumber'] as String?,
      rackId: (json['RackID'] as num?)?.toInt(),
      rackCode: json['RackCode'] as String?,
      rackName: json['RackName'] as String?,
      shelfId: (json['ShelfID'] as num?)?.toInt(),
      shelfCode: json['ShelfCode'] as String?,
      shelfName: json['ShelfName'] as String?,
      productLocationId: (json['ProductLocationID'] as num?)?.toInt(),
      locationCode: json['LocationCode'] as String?,
      locationName: json['LocationName'] as String?,
      addressBox: json['AddressBox'] as String?,
      warehouseId: (json['WarehouseID'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ProductLookupItemImplToJson(
        _$ProductLookupItemImpl instance) =>
    <String, dynamic>{
      'LinkID': instance.linkId,
      'ID': instance.id,
      'ProductRTCQRCodeID': instance.productRtcQrCodeId,
      'ProductQRCode': instance.productQrCode,
      'QRStatus': instance.qrStatus,
      'QRStatusText': instance.qrStatusText,
      'ProductCode': instance.productCode,
      'ProductName': instance.productName,
      'ProductCodeRTC': instance.productCodeRtc,
      'ProductGroupName': instance.productGroupName,
      'Maker': instance.maker,
      'SerialNumber': instance.serialNumber,
      'PartNumber': instance.partNumber,
      'RackID': instance.rackId,
      'RackCode': instance.rackCode,
      'RackName': instance.rackName,
      'ShelfID': instance.shelfId,
      'ShelfCode': instance.shelfCode,
      'ShelfName': instance.shelfName,
      'ProductLocationID': instance.productLocationId,
      'LocationCode': instance.locationCode,
      'LocationName': instance.locationName,
      'AddressBox': instance.addressBox,
      'WarehouseID': instance.warehouseId,
    };
