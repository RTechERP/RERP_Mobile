// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'borrow_return_qr_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BorrowReturnLocationImpl _$$BorrowReturnLocationImplFromJson(
        Map<String, dynamic> json) =>
    _$BorrowReturnLocationImpl(
      id: (json['ID'] as num?)?.toInt(),
      locationCode: json['LocationCode'] as String?,
      locationCodeDisplay: json['LocationCodeDisplay'] as String?,
      rawLocationCode: json['RawLocationCode'] as String?,
      eInkCode: json['EInkCode'] as String?,
      locationName: json['LocationName'] as String?,
      rackName: json['RackName'] as String?,
      shelfName: json['ShelfName'] as String?,
      warehouseId: (json['WarehouseID'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$BorrowReturnLocationImplToJson(
        _$BorrowReturnLocationImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'LocationCode': instance.locationCode,
      'LocationCodeDisplay': instance.locationCodeDisplay,
      'RawLocationCode': instance.rawLocationCode,
      'EInkCode': instance.eInkCode,
      'LocationName': instance.locationName,
      'RackName': instance.rackName,
      'ShelfName': instance.shelfName,
      'WarehouseID': instance.warehouseId,
    };

_$BorrowReturnItemImpl _$$BorrowReturnItemImplFromJson(
        Map<String, dynamic> json) =>
    _$BorrowReturnItemImpl(
      id: (json['ID'] as num?)?.toInt(),
      historyProductRtcId: (json['HistoryProductRTCID'] as num?)?.toInt(),
      productRtcQrCodeId: (json['ProductRTCQRCodeID'] as num?)?.toInt(),
      productRtcId: (json['ProductRTCID'] as num?)?.toInt(),
      productQrCode: json['ProductQRCode'] as String?,
      productCode: json['ProductCode'] as String?,
      productName: json['ProductName'] as String?,
      productCodeRtc: json['ProductCodeRTC'] as String?,
      addressBox: json['AddressBox'] as String?,
      note: json['Note'] as String?,
      numberBorrow: (json['NumberBorrow'] as num?)?.toDouble(),
      warehouseId: (json['WarehouseID'] as num?)?.toInt(),
      expectedLocationIds: (json['ExpectedLocationIDs'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      expectedLocationCodes: (json['ExpectedLocationCodes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      expectedLocationNames: json['ExpectedLocationNames'] as String?,
    );

Map<String, dynamic> _$$BorrowReturnItemImplToJson(
        _$BorrowReturnItemImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'HistoryProductRTCID': instance.historyProductRtcId,
      'ProductRTCQRCodeID': instance.productRtcQrCodeId,
      'ProductRTCID': instance.productRtcId,
      'ProductQRCode': instance.productQrCode,
      'ProductCode': instance.productCode,
      'ProductName': instance.productName,
      'ProductCodeRTC': instance.productCodeRtc,
      'AddressBox': instance.addressBox,
      'Note': instance.note,
      'NumberBorrow': instance.numberBorrow,
      'WarehouseID': instance.warehouseId,
      'ExpectedLocationIDs': instance.expectedLocationIds,
      'ExpectedLocationCodes': instance.expectedLocationCodes,
      'ExpectedLocationNames': instance.expectedLocationNames,
    };
