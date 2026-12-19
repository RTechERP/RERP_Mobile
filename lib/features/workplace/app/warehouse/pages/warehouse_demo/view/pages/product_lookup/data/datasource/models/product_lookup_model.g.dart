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
      eInkCode: json['EInkCode'] as String?,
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
      'EInkCode': instance.eInkCode,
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
      productGroupNo: json['ProductGroupNo'] as String?,
      productGroupName: json['ProductGroupName'] as String?,
      maker: json['Maker'] as String?,
      firmName: json['FirmName'] as String?,
      serial: json['Serial'] as String?,
      serialNumber: json['SerialNumber'] as String?,
      unitCountName: json['UnitCountName'] as String?,
      note: json['Note'] as String?,
      number: (json['Number'] as num?)?.toDouble(),
      numberInStore: (json['NumberInStore'] as num?)?.toDouble(),
      borrowCustomer: json['BorrowCustomer'] as bool?,
      createDate: json['CreateDate'] == null
          ? null
          : DateTime.parse(json['CreateDate'] as String),
      productGroupRtcId: (json['ProductGroupRTCID'] as num?)?.toInt(),
      firmId: (json['FirmID'] as num?)?.toInt(),
      unitCountId: (json['UnitCountID'] as num?)?.toInt(),
      allLocations: json['AllLocations'] as String?,
      oldLocationName: json['OldLocationName'] as String?,
      locationType: (json['LocationType'] as num?)?.toInt(),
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
      'ProductGroupNo': instance.productGroupNo,
      'ProductGroupName': instance.productGroupName,
      'Maker': instance.maker,
      'FirmName': instance.firmName,
      'Serial': instance.serial,
      'SerialNumber': instance.serialNumber,
      'UnitCountName': instance.unitCountName,
      'Note': instance.note,
      'Number': instance.number,
      'NumberInStore': instance.numberInStore,
      'BorrowCustomer': instance.borrowCustomer,
      'CreateDate': instance.createDate?.toIso8601String(),
      'ProductGroupRTCID': instance.productGroupRtcId,
      'FirmID': instance.firmId,
      'UnitCountID': instance.unitCountId,
      'AllLocations': instance.allLocations,
      'OldLocationName': instance.oldLocationName,
      'LocationType': instance.locationType,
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

_$ProductLocationQrImpl _$$ProductLocationQrImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductLocationQrImpl(
      id: (json['ID'] as num?)?.toInt(),
      status: (json['Status'] as num?)?.toInt(),
      productRtcId: (json['ProductRTCID'] as num?)?.toInt(),
      productQrCode: json['ProductQRCode'] as String?,
      serial: json['Serial'] as String?,
      serialNumber: json['SerialNumber'] as String?,
      partNumber: json['PartNumber'] as String?,
      warehouseId: (json['WarehouseID'] as num?)?.toInt(),
      modulaLocationDetailId: (json['ModulaLocationDetailID'] as num?)?.toInt(),
      isDeleted: json['IsDeleted'] as bool?,
      productCode: json['ProductCode'] as String?,
      productName: json['ProductName'] as String?,
      productCodeRtc: json['ProductCodeRTC'] as String?,
      locationCode: json['LocationCode'] as String?,
      addressBox: json['AddressBox'] as String?,
      note: json['Note'] as String?,
      statusText: json['StatusText'] as String?,
      modulaLocationName: json['ModulaLocationName'] as String?,
      currentLocation: json['currentLocation'] as String?,
    );

Map<String, dynamic> _$$ProductLocationQrImplToJson(
        _$ProductLocationQrImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'Status': instance.status,
      'ProductRTCID': instance.productRtcId,
      'ProductQRCode': instance.productQrCode,
      'Serial': instance.serial,
      'SerialNumber': instance.serialNumber,
      'PartNumber': instance.partNumber,
      'WarehouseID': instance.warehouseId,
      'ModulaLocationDetailID': instance.modulaLocationDetailId,
      'IsDeleted': instance.isDeleted,
      'ProductCode': instance.productCode,
      'ProductName': instance.productName,
      'ProductCodeRTC': instance.productCodeRtc,
      'LocationCode': instance.locationCode,
      'AddressBox': instance.addressBox,
      'Note': instance.note,
      'StatusText': instance.statusText,
      'ModulaLocationName': instance.modulaLocationName,
      'currentLocation': instance.currentLocation,
    };

_$AssignQrcodeLocationsRequestImpl _$$AssignQrcodeLocationsRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$AssignQrcodeLocationsRequestImpl(
      warehouseID: (json['warehouseID'] as num).toInt(),
      productRTCQRCodeIDs: (json['productRTCQRCodeIDs'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      locationIDs: (json['locationIDs'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      replaceExisting: json['replaceExisting'] as bool,
    );

Map<String, dynamic> _$$AssignQrcodeLocationsRequestImplToJson(
        _$AssignQrcodeLocationsRequestImpl instance) =>
    <String, dynamic>{
      'warehouseID': instance.warehouseID,
      'productRTCQRCodeIDs': instance.productRTCQRCodeIDs,
      'locationIDs': instance.locationIDs,
      'replaceExisting': instance.replaceExisting,
    };
