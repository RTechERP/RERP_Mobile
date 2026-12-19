// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'borrow_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BorrowHistoryItem _$BorrowHistoryItemFromJson(Map<String, dynamic> json) {
  return _BorrowHistoryItem.fromJson(json);
}

/// @nodoc
mixin _$BorrowHistoryItem {
  /// Id phiếu mượn.
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Trạng thái phiếu (1 = đang mượn, 4 = đăng ký trả).
  @JsonKey(name: 'Status')
  int? get status => throw _privateConstructorUsedError;

  /// Trạng thái mới của phiếu (dùng để hiển thị chip).
  @JsonKey(name: 'StatusNew')
  int? get statusNew => throw _privateConstructorUsedError;

  /// Nhãn trạng thái do server trả về (vd. `Đăng ký trả`).
  @JsonKey(name: 'StatusText')
  String? get statusText => throw _privateConstructorUsedError;

  /// Id sản phẩm RTC.
  @JsonKey(name: 'ProductRTCID')
  int? get productRtcId => throw _privateConstructorUsedError;

  /// Id QR code sản phẩm.
  @JsonKey(name: 'ProductRTCQRCodeID')
  int? get productRtcQrCodeId => throw _privateConstructorUsedError;

  /// Thời điểm mượn (ISO).
  @JsonKey(name: 'DateBorrow')
  String? get dateBorrow => throw _privateConstructorUsedError;

  /// Hạn trả dự kiến (ISO).
  @JsonKey(name: 'DateReturnExpected')
  String? get dateReturnExpected => throw _privateConstructorUsedError;

  /// Thời điểm trả thực tế (ISO, null = chưa trả).
  @JsonKey(name: 'DateReturn')
  String? get dateReturn => throw _privateConstructorUsedError;

  /// Id người mượn.
  @JsonKey(name: 'PeopleID')
  int? get peopleId => throw _privateConstructorUsedError;

  /// Họ tên người mượn (vd. `R0198 - Nguyễn Thanh Chiến`).
  @JsonKey(name: 'FullName')
  String? get fullName => throw _privateConstructorUsedError;

  /// Người mượn trước đó.
  @JsonKey(name: 'OldBorrower')
  String? get oldBorrower => throw _privateConstructorUsedError;

  /// Dự án sử dụng.
  @JsonKey(name: 'Project')
  String? get project => throw _privateConstructorUsedError;

  /// Ghi chú.
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;

  /// Số lượng đã mượn.
  @JsonKey(name: 'NumberBorrow')
  double? get numberBorrow => throw _privateConstructorUsedError;

  /// Người quản lý đã xác nhận hay chưa.
  @JsonKey(name: 'AdminConfirm')
  bool get adminConfirm => throw _privateConstructorUsedError;

  /// Mã phiếu xuất kho liên quan.
  @JsonKey(name: 'BillExportCode')
  String? get billExportCode => throw _privateConstructorUsedError;

  /// Nhãn loại phiếu xuất kho.
  @JsonKey(name: 'BillTypeText')
  String? get billTypeText => throw _privateConstructorUsedError;

  /// Id nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupRTCID')
  int? get productGroupRtcId => throw _privateConstructorUsedError;

  /// Tên nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName => throw _privateConstructorUsedError;

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode => throw _privateConstructorUsedError;

  /// Mã nội bộ sản phẩm.
  @JsonKey(name: 'ProductCodeRTC')
  String? get productCodeRtc => throw _privateConstructorUsedError;

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName => throw _privateConstructorUsedError;

  /// Nhà sản xuất.
  @JsonKey(name: 'Maker')
  String? get maker => throw _privateConstructorUsedError;

  /// Tên đơn vị tính (vd. `PCS`).
  @JsonKey(name: 'UnitCountName')
  String? get unitCountName => throw _privateConstructorUsedError;

  /// Số lượng còn lại.
  @JsonKey(name: 'Number')
  double? get number => throw _privateConstructorUsedError;

  /// Trạng thái sản phẩm.
  @JsonKey(name: 'StatusProduct')
  bool get statusProduct => throw _privateConstructorUsedError;

  /// Số serial.
  @JsonKey(name: 'Serial')
  String? get serial => throw _privateConstructorUsedError;

  /// Số serial.
  @JsonKey(name: 'SerialNumber')
  String? get serialNumber => throw _privateConstructorUsedError;

  /// Part number.
  @JsonKey(name: 'PartNumber')
  String? get partNumber => throw _privateConstructorUsedError;

  /// Địa chỉ lưu kho (ô lưu trữ) — hiển thị là "vị trí hộp".
  @JsonKey(name: 'AddressBox')
  String? get addressBox => throw _privateConstructorUsedError;

  /// QR code sản phẩm.
  @JsonKey(name: 'ProductQRCode')
  String? get productQrCode => throw _privateConstructorUsedError;

  /// Tên phòng ban của người mượn.
  @JsonKey(name: 'DepartmentName')
  String? get departmentName => throw _privateConstructorUsedError;

  /// Vị trí kho Modula (tủ / kệ).
  @JsonKey(name: 'ModulaLocationName')
  String? get modulaLocationName => throw _privateConstructorUsedError;

  /// Mã vị trí kho Modula.
  @JsonKey(name: 'ModulaLocationCode')
  String? get modulaLocationCode => throw _privateConstructorUsedError;

  /// Id ô Modula chi tiết.
  @JsonKey(name: 'ModulaLocationDetailID')
  int? get modulaLocationDetailId => throw _privateConstructorUsedError;

  /// Mã ô Modula chi tiết.
  @JsonKey(name: 'ModulaLocationDetailCode')
  String? get modulaLocationDetailCode => throw _privateConstructorUsedError;

  /// Tên ô Modula chi tiết.
  @JsonKey(name: 'ModulaLocationDetailName')
  String? get modulaLocationDetailName => throw _privateConstructorUsedError;

  /// Tên kho.
  @JsonKey(name: 'WarehouseName')
  String? get warehouseName => throw _privateConstructorUsedError;

  /// Vị trí trả sản phẩm (sau khi trả).
  @JsonKey(name: 'ReturnLocationName')
  String? get returnLocationName => throw _privateConstructorUsedError;

  /// Sản phẩm đã có QR hay chưa.
  @JsonKey(name: 'HasQRCode')
  bool get hasQrCode => throw _privateConstructorUsedError;

  /// Trạng thái xác nhận vị trí (dùng để sinh nhãn khi server không trả text).
  @JsonKey(name: 'LocationConfirmStatus')
  int? get locationConfirmStatus => throw _privateConstructorUsedError;

  /// Nhãn xác nhận vị trí do server trả về (vd. `Chưa có QR`).
  @JsonKey(name: 'LocationConfirmText')
  String? get locationConfirmText => throw _privateConstructorUsedError;

  /// Trạng thái người mượn.
  @JsonKey(name: 'StatusPerson')
  int? get statusPerson => throw _privateConstructorUsedError;

  /// Nhãn trạng thái người mượn.
  @JsonKey(name: 'StatusPersonText')
  String? get statusPersonText => throw _privateConstructorUsedError;

  /// Bản ghi đã bị xoá hay chưa.
  @JsonKey(name: 'IsDelete')
  bool get isDelete => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BorrowHistoryItemCopyWith<BorrowHistoryItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BorrowHistoryItemCopyWith<$Res> {
  factory $BorrowHistoryItemCopyWith(
          BorrowHistoryItem value, $Res Function(BorrowHistoryItem) then) =
      _$BorrowHistoryItemCopyWithImpl<$Res, BorrowHistoryItem>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Status') int? status,
      @JsonKey(name: 'StatusNew') int? statusNew,
      @JsonKey(name: 'StatusText') String? statusText,
      @JsonKey(name: 'ProductRTCID') int? productRtcId,
      @JsonKey(name: 'ProductRTCQRCodeID') int? productRtcQrCodeId,
      @JsonKey(name: 'DateBorrow') String? dateBorrow,
      @JsonKey(name: 'DateReturnExpected') String? dateReturnExpected,
      @JsonKey(name: 'DateReturn') String? dateReturn,
      @JsonKey(name: 'PeopleID') int? peopleId,
      @JsonKey(name: 'FullName') String? fullName,
      @JsonKey(name: 'OldBorrower') String? oldBorrower,
      @JsonKey(name: 'Project') String? project,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'NumberBorrow') double? numberBorrow,
      @JsonKey(name: 'AdminConfirm') bool adminConfirm,
      @JsonKey(name: 'BillExportCode') String? billExportCode,
      @JsonKey(name: 'BillTypeText') String? billTypeText,
      @JsonKey(name: 'ProductGroupRTCID') int? productGroupRtcId,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'Maker') String? maker,
      @JsonKey(name: 'UnitCountName') String? unitCountName,
      @JsonKey(name: 'Number') double? number,
      @JsonKey(name: 'StatusProduct') bool statusProduct,
      @JsonKey(name: 'Serial') String? serial,
      @JsonKey(name: 'SerialNumber') String? serialNumber,
      @JsonKey(name: 'PartNumber') String? partNumber,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'ProductQRCode') String? productQrCode,
      @JsonKey(name: 'DepartmentName') String? departmentName,
      @JsonKey(name: 'ModulaLocationName') String? modulaLocationName,
      @JsonKey(name: 'ModulaLocationCode') String? modulaLocationCode,
      @JsonKey(name: 'ModulaLocationDetailID') int? modulaLocationDetailId,
      @JsonKey(name: 'ModulaLocationDetailCode')
      String? modulaLocationDetailCode,
      @JsonKey(name: 'ModulaLocationDetailName')
      String? modulaLocationDetailName,
      @JsonKey(name: 'WarehouseName') String? warehouseName,
      @JsonKey(name: 'ReturnLocationName') String? returnLocationName,
      @JsonKey(name: 'HasQRCode') bool hasQrCode,
      @JsonKey(name: 'LocationConfirmStatus') int? locationConfirmStatus,
      @JsonKey(name: 'LocationConfirmText') String? locationConfirmText,
      @JsonKey(name: 'StatusPerson') int? statusPerson,
      @JsonKey(name: 'StatusPersonText') String? statusPersonText,
      @JsonKey(name: 'IsDelete') bool isDelete});
}

/// @nodoc
class _$BorrowHistoryItemCopyWithImpl<$Res, $Val extends BorrowHistoryItem>
    implements $BorrowHistoryItemCopyWith<$Res> {
  _$BorrowHistoryItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? status = freezed,
    Object? statusNew = freezed,
    Object? statusText = freezed,
    Object? productRtcId = freezed,
    Object? productRtcQrCodeId = freezed,
    Object? dateBorrow = freezed,
    Object? dateReturnExpected = freezed,
    Object? dateReturn = freezed,
    Object? peopleId = freezed,
    Object? fullName = freezed,
    Object? oldBorrower = freezed,
    Object? project = freezed,
    Object? note = freezed,
    Object? numberBorrow = freezed,
    Object? adminConfirm = null,
    Object? billExportCode = freezed,
    Object? billTypeText = freezed,
    Object? productGroupRtcId = freezed,
    Object? productGroupName = freezed,
    Object? productCode = freezed,
    Object? productCodeRtc = freezed,
    Object? productName = freezed,
    Object? maker = freezed,
    Object? unitCountName = freezed,
    Object? number = freezed,
    Object? statusProduct = null,
    Object? serial = freezed,
    Object? serialNumber = freezed,
    Object? partNumber = freezed,
    Object? addressBox = freezed,
    Object? productQrCode = freezed,
    Object? departmentName = freezed,
    Object? modulaLocationName = freezed,
    Object? modulaLocationCode = freezed,
    Object? modulaLocationDetailId = freezed,
    Object? modulaLocationDetailCode = freezed,
    Object? modulaLocationDetailName = freezed,
    Object? warehouseName = freezed,
    Object? returnLocationName = freezed,
    Object? hasQrCode = null,
    Object? locationConfirmStatus = freezed,
    Object? locationConfirmText = freezed,
    Object? statusPerson = freezed,
    Object? statusPersonText = freezed,
    Object? isDelete = null,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      statusNew: freezed == statusNew
          ? _value.statusNew
          : statusNew // ignore: cast_nullable_to_non_nullable
              as int?,
      statusText: freezed == statusText
          ? _value.statusText
          : statusText // ignore: cast_nullable_to_non_nullable
              as String?,
      productRtcId: freezed == productRtcId
          ? _value.productRtcId
          : productRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcQrCodeId: freezed == productRtcQrCodeId
          ? _value.productRtcQrCodeId
          : productRtcQrCodeId // ignore: cast_nullable_to_non_nullable
              as int?,
      dateBorrow: freezed == dateBorrow
          ? _value.dateBorrow
          : dateBorrow // ignore: cast_nullable_to_non_nullable
              as String?,
      dateReturnExpected: freezed == dateReturnExpected
          ? _value.dateReturnExpected
          : dateReturnExpected // ignore: cast_nullable_to_non_nullable
              as String?,
      dateReturn: freezed == dateReturn
          ? _value.dateReturn
          : dateReturn // ignore: cast_nullable_to_non_nullable
              as String?,
      peopleId: freezed == peopleId
          ? _value.peopleId
          : peopleId // ignore: cast_nullable_to_non_nullable
              as int?,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      oldBorrower: freezed == oldBorrower
          ? _value.oldBorrower
          : oldBorrower // ignore: cast_nullable_to_non_nullable
              as String?,
      project: freezed == project
          ? _value.project
          : project // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      numberBorrow: freezed == numberBorrow
          ? _value.numberBorrow
          : numberBorrow // ignore: cast_nullable_to_non_nullable
              as double?,
      adminConfirm: null == adminConfirm
          ? _value.adminConfirm
          : adminConfirm // ignore: cast_nullable_to_non_nullable
              as bool,
      billExportCode: freezed == billExportCode
          ? _value.billExportCode
          : billExportCode // ignore: cast_nullable_to_non_nullable
              as String?,
      billTypeText: freezed == billTypeText
          ? _value.billTypeText
          : billTypeText // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupRtcId: freezed == productGroupRtcId
          ? _value.productGroupRtcId
          : productGroupRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      productCode: freezed == productCode
          ? _value.productCode
          : productCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productCodeRtc: freezed == productCodeRtc
          ? _value.productCodeRtc
          : productCodeRtc // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      maker: freezed == maker
          ? _value.maker
          : maker // ignore: cast_nullable_to_non_nullable
              as String?,
      unitCountName: freezed == unitCountName
          ? _value.unitCountName
          : unitCountName // ignore: cast_nullable_to_non_nullable
              as String?,
      number: freezed == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as double?,
      statusProduct: null == statusProduct
          ? _value.statusProduct
          : statusProduct // ignore: cast_nullable_to_non_nullable
              as bool,
      serial: freezed == serial
          ? _value.serial
          : serial // ignore: cast_nullable_to_non_nullable
              as String?,
      serialNumber: freezed == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      partNumber: freezed == partNumber
          ? _value.partNumber
          : partNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      productQrCode: freezed == productQrCode
          ? _value.productQrCode
          : productQrCode // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentName: freezed == departmentName
          ? _value.departmentName
          : departmentName // ignore: cast_nullable_to_non_nullable
              as String?,
      modulaLocationName: freezed == modulaLocationName
          ? _value.modulaLocationName
          : modulaLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      modulaLocationCode: freezed == modulaLocationCode
          ? _value.modulaLocationCode
          : modulaLocationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      modulaLocationDetailId: freezed == modulaLocationDetailId
          ? _value.modulaLocationDetailId
          : modulaLocationDetailId // ignore: cast_nullable_to_non_nullable
              as int?,
      modulaLocationDetailCode: freezed == modulaLocationDetailCode
          ? _value.modulaLocationDetailCode
          : modulaLocationDetailCode // ignore: cast_nullable_to_non_nullable
              as String?,
      modulaLocationDetailName: freezed == modulaLocationDetailName
          ? _value.modulaLocationDetailName
          : modulaLocationDetailName // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseName: freezed == warehouseName
          ? _value.warehouseName
          : warehouseName // ignore: cast_nullable_to_non_nullable
              as String?,
      returnLocationName: freezed == returnLocationName
          ? _value.returnLocationName
          : returnLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      hasQrCode: null == hasQrCode
          ? _value.hasQrCode
          : hasQrCode // ignore: cast_nullable_to_non_nullable
              as bool,
      locationConfirmStatus: freezed == locationConfirmStatus
          ? _value.locationConfirmStatus
          : locationConfirmStatus // ignore: cast_nullable_to_non_nullable
              as int?,
      locationConfirmText: freezed == locationConfirmText
          ? _value.locationConfirmText
          : locationConfirmText // ignore: cast_nullable_to_non_nullable
              as String?,
      statusPerson: freezed == statusPerson
          ? _value.statusPerson
          : statusPerson // ignore: cast_nullable_to_non_nullable
              as int?,
      statusPersonText: freezed == statusPersonText
          ? _value.statusPersonText
          : statusPersonText // ignore: cast_nullable_to_non_nullable
              as String?,
      isDelete: null == isDelete
          ? _value.isDelete
          : isDelete // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BorrowHistoryItemImplCopyWith<$Res>
    implements $BorrowHistoryItemCopyWith<$Res> {
  factory _$$BorrowHistoryItemImplCopyWith(_$BorrowHistoryItemImpl value,
          $Res Function(_$BorrowHistoryItemImpl) then) =
      __$$BorrowHistoryItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Status') int? status,
      @JsonKey(name: 'StatusNew') int? statusNew,
      @JsonKey(name: 'StatusText') String? statusText,
      @JsonKey(name: 'ProductRTCID') int? productRtcId,
      @JsonKey(name: 'ProductRTCQRCodeID') int? productRtcQrCodeId,
      @JsonKey(name: 'DateBorrow') String? dateBorrow,
      @JsonKey(name: 'DateReturnExpected') String? dateReturnExpected,
      @JsonKey(name: 'DateReturn') String? dateReturn,
      @JsonKey(name: 'PeopleID') int? peopleId,
      @JsonKey(name: 'FullName') String? fullName,
      @JsonKey(name: 'OldBorrower') String? oldBorrower,
      @JsonKey(name: 'Project') String? project,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'NumberBorrow') double? numberBorrow,
      @JsonKey(name: 'AdminConfirm') bool adminConfirm,
      @JsonKey(name: 'BillExportCode') String? billExportCode,
      @JsonKey(name: 'BillTypeText') String? billTypeText,
      @JsonKey(name: 'ProductGroupRTCID') int? productGroupRtcId,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'Maker') String? maker,
      @JsonKey(name: 'UnitCountName') String? unitCountName,
      @JsonKey(name: 'Number') double? number,
      @JsonKey(name: 'StatusProduct') bool statusProduct,
      @JsonKey(name: 'Serial') String? serial,
      @JsonKey(name: 'SerialNumber') String? serialNumber,
      @JsonKey(name: 'PartNumber') String? partNumber,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'ProductQRCode') String? productQrCode,
      @JsonKey(name: 'DepartmentName') String? departmentName,
      @JsonKey(name: 'ModulaLocationName') String? modulaLocationName,
      @JsonKey(name: 'ModulaLocationCode') String? modulaLocationCode,
      @JsonKey(name: 'ModulaLocationDetailID') int? modulaLocationDetailId,
      @JsonKey(name: 'ModulaLocationDetailCode')
      String? modulaLocationDetailCode,
      @JsonKey(name: 'ModulaLocationDetailName')
      String? modulaLocationDetailName,
      @JsonKey(name: 'WarehouseName') String? warehouseName,
      @JsonKey(name: 'ReturnLocationName') String? returnLocationName,
      @JsonKey(name: 'HasQRCode') bool hasQrCode,
      @JsonKey(name: 'LocationConfirmStatus') int? locationConfirmStatus,
      @JsonKey(name: 'LocationConfirmText') String? locationConfirmText,
      @JsonKey(name: 'StatusPerson') int? statusPerson,
      @JsonKey(name: 'StatusPersonText') String? statusPersonText,
      @JsonKey(name: 'IsDelete') bool isDelete});
}

/// @nodoc
class __$$BorrowHistoryItemImplCopyWithImpl<$Res>
    extends _$BorrowHistoryItemCopyWithImpl<$Res, _$BorrowHistoryItemImpl>
    implements _$$BorrowHistoryItemImplCopyWith<$Res> {
  __$$BorrowHistoryItemImplCopyWithImpl(_$BorrowHistoryItemImpl _value,
      $Res Function(_$BorrowHistoryItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? status = freezed,
    Object? statusNew = freezed,
    Object? statusText = freezed,
    Object? productRtcId = freezed,
    Object? productRtcQrCodeId = freezed,
    Object? dateBorrow = freezed,
    Object? dateReturnExpected = freezed,
    Object? dateReturn = freezed,
    Object? peopleId = freezed,
    Object? fullName = freezed,
    Object? oldBorrower = freezed,
    Object? project = freezed,
    Object? note = freezed,
    Object? numberBorrow = freezed,
    Object? adminConfirm = null,
    Object? billExportCode = freezed,
    Object? billTypeText = freezed,
    Object? productGroupRtcId = freezed,
    Object? productGroupName = freezed,
    Object? productCode = freezed,
    Object? productCodeRtc = freezed,
    Object? productName = freezed,
    Object? maker = freezed,
    Object? unitCountName = freezed,
    Object? number = freezed,
    Object? statusProduct = null,
    Object? serial = freezed,
    Object? serialNumber = freezed,
    Object? partNumber = freezed,
    Object? addressBox = freezed,
    Object? productQrCode = freezed,
    Object? departmentName = freezed,
    Object? modulaLocationName = freezed,
    Object? modulaLocationCode = freezed,
    Object? modulaLocationDetailId = freezed,
    Object? modulaLocationDetailCode = freezed,
    Object? modulaLocationDetailName = freezed,
    Object? warehouseName = freezed,
    Object? returnLocationName = freezed,
    Object? hasQrCode = null,
    Object? locationConfirmStatus = freezed,
    Object? locationConfirmText = freezed,
    Object? statusPerson = freezed,
    Object? statusPersonText = freezed,
    Object? isDelete = null,
  }) {
    return _then(_$BorrowHistoryItemImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      statusNew: freezed == statusNew
          ? _value.statusNew
          : statusNew // ignore: cast_nullable_to_non_nullable
              as int?,
      statusText: freezed == statusText
          ? _value.statusText
          : statusText // ignore: cast_nullable_to_non_nullable
              as String?,
      productRtcId: freezed == productRtcId
          ? _value.productRtcId
          : productRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productRtcQrCodeId: freezed == productRtcQrCodeId
          ? _value.productRtcQrCodeId
          : productRtcQrCodeId // ignore: cast_nullable_to_non_nullable
              as int?,
      dateBorrow: freezed == dateBorrow
          ? _value.dateBorrow
          : dateBorrow // ignore: cast_nullable_to_non_nullable
              as String?,
      dateReturnExpected: freezed == dateReturnExpected
          ? _value.dateReturnExpected
          : dateReturnExpected // ignore: cast_nullable_to_non_nullable
              as String?,
      dateReturn: freezed == dateReturn
          ? _value.dateReturn
          : dateReturn // ignore: cast_nullable_to_non_nullable
              as String?,
      peopleId: freezed == peopleId
          ? _value.peopleId
          : peopleId // ignore: cast_nullable_to_non_nullable
              as int?,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      oldBorrower: freezed == oldBorrower
          ? _value.oldBorrower
          : oldBorrower // ignore: cast_nullable_to_non_nullable
              as String?,
      project: freezed == project
          ? _value.project
          : project // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      numberBorrow: freezed == numberBorrow
          ? _value.numberBorrow
          : numberBorrow // ignore: cast_nullable_to_non_nullable
              as double?,
      adminConfirm: null == adminConfirm
          ? _value.adminConfirm
          : adminConfirm // ignore: cast_nullable_to_non_nullable
              as bool,
      billExportCode: freezed == billExportCode
          ? _value.billExportCode
          : billExportCode // ignore: cast_nullable_to_non_nullable
              as String?,
      billTypeText: freezed == billTypeText
          ? _value.billTypeText
          : billTypeText // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupRtcId: freezed == productGroupRtcId
          ? _value.productGroupRtcId
          : productGroupRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      productCode: freezed == productCode
          ? _value.productCode
          : productCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productCodeRtc: freezed == productCodeRtc
          ? _value.productCodeRtc
          : productCodeRtc // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      maker: freezed == maker
          ? _value.maker
          : maker // ignore: cast_nullable_to_non_nullable
              as String?,
      unitCountName: freezed == unitCountName
          ? _value.unitCountName
          : unitCountName // ignore: cast_nullable_to_non_nullable
              as String?,
      number: freezed == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as double?,
      statusProduct: null == statusProduct
          ? _value.statusProduct
          : statusProduct // ignore: cast_nullable_to_non_nullable
              as bool,
      serial: freezed == serial
          ? _value.serial
          : serial // ignore: cast_nullable_to_non_nullable
              as String?,
      serialNumber: freezed == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      partNumber: freezed == partNumber
          ? _value.partNumber
          : partNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      productQrCode: freezed == productQrCode
          ? _value.productQrCode
          : productQrCode // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentName: freezed == departmentName
          ? _value.departmentName
          : departmentName // ignore: cast_nullable_to_non_nullable
              as String?,
      modulaLocationName: freezed == modulaLocationName
          ? _value.modulaLocationName
          : modulaLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      modulaLocationCode: freezed == modulaLocationCode
          ? _value.modulaLocationCode
          : modulaLocationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      modulaLocationDetailId: freezed == modulaLocationDetailId
          ? _value.modulaLocationDetailId
          : modulaLocationDetailId // ignore: cast_nullable_to_non_nullable
              as int?,
      modulaLocationDetailCode: freezed == modulaLocationDetailCode
          ? _value.modulaLocationDetailCode
          : modulaLocationDetailCode // ignore: cast_nullable_to_non_nullable
              as String?,
      modulaLocationDetailName: freezed == modulaLocationDetailName
          ? _value.modulaLocationDetailName
          : modulaLocationDetailName // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseName: freezed == warehouseName
          ? _value.warehouseName
          : warehouseName // ignore: cast_nullable_to_non_nullable
              as String?,
      returnLocationName: freezed == returnLocationName
          ? _value.returnLocationName
          : returnLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      hasQrCode: null == hasQrCode
          ? _value.hasQrCode
          : hasQrCode // ignore: cast_nullable_to_non_nullable
              as bool,
      locationConfirmStatus: freezed == locationConfirmStatus
          ? _value.locationConfirmStatus
          : locationConfirmStatus // ignore: cast_nullable_to_non_nullable
              as int?,
      locationConfirmText: freezed == locationConfirmText
          ? _value.locationConfirmText
          : locationConfirmText // ignore: cast_nullable_to_non_nullable
              as String?,
      statusPerson: freezed == statusPerson
          ? _value.statusPerson
          : statusPerson // ignore: cast_nullable_to_non_nullable
              as int?,
      statusPersonText: freezed == statusPersonText
          ? _value.statusPersonText
          : statusPersonText // ignore: cast_nullable_to_non_nullable
              as String?,
      isDelete: null == isDelete
          ? _value.isDelete
          : isDelete // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BorrowHistoryItemImpl implements _BorrowHistoryItem {
  const _$BorrowHistoryItemImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'Status') this.status,
      @JsonKey(name: 'StatusNew') this.statusNew,
      @JsonKey(name: 'StatusText') this.statusText,
      @JsonKey(name: 'ProductRTCID') this.productRtcId,
      @JsonKey(name: 'ProductRTCQRCodeID') this.productRtcQrCodeId,
      @JsonKey(name: 'DateBorrow') this.dateBorrow,
      @JsonKey(name: 'DateReturnExpected') this.dateReturnExpected,
      @JsonKey(name: 'DateReturn') this.dateReturn,
      @JsonKey(name: 'PeopleID') this.peopleId,
      @JsonKey(name: 'FullName') this.fullName,
      @JsonKey(name: 'OldBorrower') this.oldBorrower,
      @JsonKey(name: 'Project') this.project,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'NumberBorrow') this.numberBorrow,
      @JsonKey(name: 'AdminConfirm') this.adminConfirm = false,
      @JsonKey(name: 'BillExportCode') this.billExportCode,
      @JsonKey(name: 'BillTypeText') this.billTypeText,
      @JsonKey(name: 'ProductGroupRTCID') this.productGroupRtcId,
      @JsonKey(name: 'ProductGroupName') this.productGroupName,
      @JsonKey(name: 'ProductCode') this.productCode,
      @JsonKey(name: 'ProductCodeRTC') this.productCodeRtc,
      @JsonKey(name: 'ProductName') this.productName,
      @JsonKey(name: 'Maker') this.maker,
      @JsonKey(name: 'UnitCountName') this.unitCountName,
      @JsonKey(name: 'Number') this.number,
      @JsonKey(name: 'StatusProduct') this.statusProduct = false,
      @JsonKey(name: 'Serial') this.serial,
      @JsonKey(name: 'SerialNumber') this.serialNumber,
      @JsonKey(name: 'PartNumber') this.partNumber,
      @JsonKey(name: 'AddressBox') this.addressBox,
      @JsonKey(name: 'ProductQRCode') this.productQrCode,
      @JsonKey(name: 'DepartmentName') this.departmentName,
      @JsonKey(name: 'ModulaLocationName') this.modulaLocationName,
      @JsonKey(name: 'ModulaLocationCode') this.modulaLocationCode,
      @JsonKey(name: 'ModulaLocationDetailID') this.modulaLocationDetailId,
      @JsonKey(name: 'ModulaLocationDetailCode') this.modulaLocationDetailCode,
      @JsonKey(name: 'ModulaLocationDetailName') this.modulaLocationDetailName,
      @JsonKey(name: 'WarehouseName') this.warehouseName,
      @JsonKey(name: 'ReturnLocationName') this.returnLocationName,
      @JsonKey(name: 'HasQRCode') this.hasQrCode = false,
      @JsonKey(name: 'LocationConfirmStatus') this.locationConfirmStatus,
      @JsonKey(name: 'LocationConfirmText') this.locationConfirmText,
      @JsonKey(name: 'StatusPerson') this.statusPerson,
      @JsonKey(name: 'StatusPersonText') this.statusPersonText,
      @JsonKey(name: 'IsDelete') this.isDelete = false});

  factory _$BorrowHistoryItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$BorrowHistoryItemImplFromJson(json);

  /// Id phiếu mượn.
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Trạng thái phiếu (1 = đang mượn, 4 = đăng ký trả).
  @override
  @JsonKey(name: 'Status')
  final int? status;

  /// Trạng thái mới của phiếu (dùng để hiển thị chip).
  @override
  @JsonKey(name: 'StatusNew')
  final int? statusNew;

  /// Nhãn trạng thái do server trả về (vd. `Đăng ký trả`).
  @override
  @JsonKey(name: 'StatusText')
  final String? statusText;

  /// Id sản phẩm RTC.
  @override
  @JsonKey(name: 'ProductRTCID')
  final int? productRtcId;

  /// Id QR code sản phẩm.
  @override
  @JsonKey(name: 'ProductRTCQRCodeID')
  final int? productRtcQrCodeId;

  /// Thời điểm mượn (ISO).
  @override
  @JsonKey(name: 'DateBorrow')
  final String? dateBorrow;

  /// Hạn trả dự kiến (ISO).
  @override
  @JsonKey(name: 'DateReturnExpected')
  final String? dateReturnExpected;

  /// Thời điểm trả thực tế (ISO, null = chưa trả).
  @override
  @JsonKey(name: 'DateReturn')
  final String? dateReturn;

  /// Id người mượn.
  @override
  @JsonKey(name: 'PeopleID')
  final int? peopleId;

  /// Họ tên người mượn (vd. `R0198 - Nguyễn Thanh Chiến`).
  @override
  @JsonKey(name: 'FullName')
  final String? fullName;

  /// Người mượn trước đó.
  @override
  @JsonKey(name: 'OldBorrower')
  final String? oldBorrower;

  /// Dự án sử dụng.
  @override
  @JsonKey(name: 'Project')
  final String? project;

  /// Ghi chú.
  @override
  @JsonKey(name: 'Note')
  final String? note;

  /// Số lượng đã mượn.
  @override
  @JsonKey(name: 'NumberBorrow')
  final double? numberBorrow;

  /// Người quản lý đã xác nhận hay chưa.
  @override
  @JsonKey(name: 'AdminConfirm')
  final bool adminConfirm;

  /// Mã phiếu xuất kho liên quan.
  @override
  @JsonKey(name: 'BillExportCode')
  final String? billExportCode;

  /// Nhãn loại phiếu xuất kho.
  @override
  @JsonKey(name: 'BillTypeText')
  final String? billTypeText;

  /// Id nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupRTCID')
  final int? productGroupRtcId;

  /// Tên nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupName')
  final String? productGroupName;

  /// Mã sản phẩm.
  @override
  @JsonKey(name: 'ProductCode')
  final String? productCode;

  /// Mã nội bộ sản phẩm.
  @override
  @JsonKey(name: 'ProductCodeRTC')
  final String? productCodeRtc;

  /// Tên sản phẩm.
  @override
  @JsonKey(name: 'ProductName')
  final String? productName;

  /// Nhà sản xuất.
  @override
  @JsonKey(name: 'Maker')
  final String? maker;

  /// Tên đơn vị tính (vd. `PCS`).
  @override
  @JsonKey(name: 'UnitCountName')
  final String? unitCountName;

  /// Số lượng còn lại.
  @override
  @JsonKey(name: 'Number')
  final double? number;

  /// Trạng thái sản phẩm.
  @override
  @JsonKey(name: 'StatusProduct')
  final bool statusProduct;

  /// Số serial.
  @override
  @JsonKey(name: 'Serial')
  final String? serial;

  /// Số serial.
  @override
  @JsonKey(name: 'SerialNumber')
  final String? serialNumber;

  /// Part number.
  @override
  @JsonKey(name: 'PartNumber')
  final String? partNumber;

  /// Địa chỉ lưu kho (ô lưu trữ) — hiển thị là "vị trí hộp".
  @override
  @JsonKey(name: 'AddressBox')
  final String? addressBox;

  /// QR code sản phẩm.
  @override
  @JsonKey(name: 'ProductQRCode')
  final String? productQrCode;

  /// Tên phòng ban của người mượn.
  @override
  @JsonKey(name: 'DepartmentName')
  final String? departmentName;

  /// Vị trí kho Modula (tủ / kệ).
  @override
  @JsonKey(name: 'ModulaLocationName')
  final String? modulaLocationName;

  /// Mã vị trí kho Modula.
  @override
  @JsonKey(name: 'ModulaLocationCode')
  final String? modulaLocationCode;

  /// Id ô Modula chi tiết.
  @override
  @JsonKey(name: 'ModulaLocationDetailID')
  final int? modulaLocationDetailId;

  /// Mã ô Modula chi tiết.
  @override
  @JsonKey(name: 'ModulaLocationDetailCode')
  final String? modulaLocationDetailCode;

  /// Tên ô Modula chi tiết.
  @override
  @JsonKey(name: 'ModulaLocationDetailName')
  final String? modulaLocationDetailName;

  /// Tên kho.
  @override
  @JsonKey(name: 'WarehouseName')
  final String? warehouseName;

  /// Vị trí trả sản phẩm (sau khi trả).
  @override
  @JsonKey(name: 'ReturnLocationName')
  final String? returnLocationName;

  /// Sản phẩm đã có QR hay chưa.
  @override
  @JsonKey(name: 'HasQRCode')
  final bool hasQrCode;

  /// Trạng thái xác nhận vị trí (dùng để sinh nhãn khi server không trả text).
  @override
  @JsonKey(name: 'LocationConfirmStatus')
  final int? locationConfirmStatus;

  /// Nhãn xác nhận vị trí do server trả về (vd. `Chưa có QR`).
  @override
  @JsonKey(name: 'LocationConfirmText')
  final String? locationConfirmText;

  /// Trạng thái người mượn.
  @override
  @JsonKey(name: 'StatusPerson')
  final int? statusPerson;

  /// Nhãn trạng thái người mượn.
  @override
  @JsonKey(name: 'StatusPersonText')
  final String? statusPersonText;

  /// Bản ghi đã bị xoá hay chưa.
  @override
  @JsonKey(name: 'IsDelete')
  final bool isDelete;

  @override
  String toString() {
    return 'BorrowHistoryItem(id: $id, status: $status, statusNew: $statusNew, statusText: $statusText, productRtcId: $productRtcId, productRtcQrCodeId: $productRtcQrCodeId, dateBorrow: $dateBorrow, dateReturnExpected: $dateReturnExpected, dateReturn: $dateReturn, peopleId: $peopleId, fullName: $fullName, oldBorrower: $oldBorrower, project: $project, note: $note, numberBorrow: $numberBorrow, adminConfirm: $adminConfirm, billExportCode: $billExportCode, billTypeText: $billTypeText, productGroupRtcId: $productGroupRtcId, productGroupName: $productGroupName, productCode: $productCode, productCodeRtc: $productCodeRtc, productName: $productName, maker: $maker, unitCountName: $unitCountName, number: $number, statusProduct: $statusProduct, serial: $serial, serialNumber: $serialNumber, partNumber: $partNumber, addressBox: $addressBox, productQrCode: $productQrCode, departmentName: $departmentName, modulaLocationName: $modulaLocationName, modulaLocationCode: $modulaLocationCode, modulaLocationDetailId: $modulaLocationDetailId, modulaLocationDetailCode: $modulaLocationDetailCode, modulaLocationDetailName: $modulaLocationDetailName, warehouseName: $warehouseName, returnLocationName: $returnLocationName, hasQrCode: $hasQrCode, locationConfirmStatus: $locationConfirmStatus, locationConfirmText: $locationConfirmText, statusPerson: $statusPerson, statusPersonText: $statusPersonText, isDelete: $isDelete)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BorrowHistoryItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.statusNew, statusNew) ||
                other.statusNew == statusNew) &&
            (identical(other.statusText, statusText) ||
                other.statusText == statusText) &&
            (identical(other.productRtcId, productRtcId) ||
                other.productRtcId == productRtcId) &&
            (identical(other.productRtcQrCodeId, productRtcQrCodeId) ||
                other.productRtcQrCodeId == productRtcQrCodeId) &&
            (identical(other.dateBorrow, dateBorrow) ||
                other.dateBorrow == dateBorrow) &&
            (identical(other.dateReturnExpected, dateReturnExpected) ||
                other.dateReturnExpected == dateReturnExpected) &&
            (identical(other.dateReturn, dateReturn) ||
                other.dateReturn == dateReturn) &&
            (identical(other.peopleId, peopleId) ||
                other.peopleId == peopleId) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.oldBorrower, oldBorrower) ||
                other.oldBorrower == oldBorrower) &&
            (identical(other.project, project) || other.project == project) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.numberBorrow, numberBorrow) ||
                other.numberBorrow == numberBorrow) &&
            (identical(other.adminConfirm, adminConfirm) ||
                other.adminConfirm == adminConfirm) &&
            (identical(other.billExportCode, billExportCode) ||
                other.billExportCode == billExportCode) &&
            (identical(other.billTypeText, billTypeText) ||
                other.billTypeText == billTypeText) &&
            (identical(other.productGroupRtcId, productGroupRtcId) ||
                other.productGroupRtcId == productGroupRtcId) &&
            (identical(other.productGroupName, productGroupName) ||
                other.productGroupName == productGroupName) &&
            (identical(other.productCode, productCode) ||
                other.productCode == productCode) &&
            (identical(other.productCodeRtc, productCodeRtc) ||
                other.productCodeRtc == productCodeRtc) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.maker, maker) || other.maker == maker) &&
            (identical(other.unitCountName, unitCountName) ||
                other.unitCountName == unitCountName) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.statusProduct, statusProduct) ||
                other.statusProduct == statusProduct) &&
            (identical(other.serial, serial) || other.serial == serial) &&
            (identical(other.serialNumber, serialNumber) ||
                other.serialNumber == serialNumber) &&
            (identical(other.partNumber, partNumber) ||
                other.partNumber == partNumber) &&
            (identical(other.addressBox, addressBox) ||
                other.addressBox == addressBox) &&
            (identical(other.productQrCode, productQrCode) ||
                other.productQrCode == productQrCode) &&
            (identical(other.departmentName, departmentName) ||
                other.departmentName == departmentName) &&
            (identical(other.modulaLocationName, modulaLocationName) ||
                other.modulaLocationName == modulaLocationName) &&
            (identical(other.modulaLocationCode, modulaLocationCode) ||
                other.modulaLocationCode == modulaLocationCode) &&
            (identical(other.modulaLocationDetailId, modulaLocationDetailId) ||
                other.modulaLocationDetailId == modulaLocationDetailId) &&
            (identical(
                    other.modulaLocationDetailCode, modulaLocationDetailCode) ||
                other.modulaLocationDetailCode == modulaLocationDetailCode) &&
            (identical(
                    other.modulaLocationDetailName, modulaLocationDetailName) ||
                other.modulaLocationDetailName == modulaLocationDetailName) &&
            (identical(other.warehouseName, warehouseName) ||
                other.warehouseName == warehouseName) &&
            (identical(other.returnLocationName, returnLocationName) ||
                other.returnLocationName == returnLocationName) &&
            (identical(other.hasQrCode, hasQrCode) ||
                other.hasQrCode == hasQrCode) &&
            (identical(other.locationConfirmStatus, locationConfirmStatus) ||
                other.locationConfirmStatus == locationConfirmStatus) &&
            (identical(other.locationConfirmText, locationConfirmText) ||
                other.locationConfirmText == locationConfirmText) &&
            (identical(other.statusPerson, statusPerson) ||
                other.statusPerson == statusPerson) &&
            (identical(other.statusPersonText, statusPersonText) ||
                other.statusPersonText == statusPersonText) &&
            (identical(other.isDelete, isDelete) || other.isDelete == isDelete));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        status,
        statusNew,
        statusText,
        productRtcId,
        productRtcQrCodeId,
        dateBorrow,
        dateReturnExpected,
        dateReturn,
        peopleId,
        fullName,
        oldBorrower,
        project,
        note,
        numberBorrow,
        adminConfirm,
        billExportCode,
        billTypeText,
        productGroupRtcId,
        productGroupName,
        productCode,
        productCodeRtc,
        productName,
        maker,
        unitCountName,
        number,
        statusProduct,
        serial,
        serialNumber,
        partNumber,
        addressBox,
        productQrCode,
        departmentName,
        modulaLocationName,
        modulaLocationCode,
        modulaLocationDetailId,
        modulaLocationDetailCode,
        modulaLocationDetailName,
        warehouseName,
        returnLocationName,
        hasQrCode,
        locationConfirmStatus,
        locationConfirmText,
        statusPerson,
        statusPersonText,
        isDelete
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BorrowHistoryItemImplCopyWith<_$BorrowHistoryItemImpl> get copyWith =>
      __$$BorrowHistoryItemImplCopyWithImpl<_$BorrowHistoryItemImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BorrowHistoryItemImplToJson(
      this,
    );
  }
}

abstract class _BorrowHistoryItem implements BorrowHistoryItem {
  const factory _BorrowHistoryItem(
      {@JsonKey(name: 'ID') final int? id,
      @JsonKey(name: 'Status') final int? status,
      @JsonKey(name: 'StatusNew') final int? statusNew,
      @JsonKey(name: 'StatusText') final String? statusText,
      @JsonKey(name: 'ProductRTCID') final int? productRtcId,
      @JsonKey(name: 'ProductRTCQRCodeID') final int? productRtcQrCodeId,
      @JsonKey(name: 'DateBorrow') final String? dateBorrow,
      @JsonKey(name: 'DateReturnExpected') final String? dateReturnExpected,
      @JsonKey(name: 'DateReturn') final String? dateReturn,
      @JsonKey(name: 'PeopleID') final int? peopleId,
      @JsonKey(name: 'FullName') final String? fullName,
      @JsonKey(name: 'OldBorrower') final String? oldBorrower,
      @JsonKey(name: 'Project') final String? project,
      @JsonKey(name: 'Note') final String? note,
      @JsonKey(name: 'NumberBorrow') final double? numberBorrow,
      @JsonKey(name: 'AdminConfirm') final bool adminConfirm,
      @JsonKey(name: 'BillExportCode') final String? billExportCode,
      @JsonKey(name: 'BillTypeText') final String? billTypeText,
      @JsonKey(name: 'ProductGroupRTCID') final int? productGroupRtcId,
      @JsonKey(name: 'ProductGroupName') final String? productGroupName,
      @JsonKey(name: 'ProductCode') final String? productCode,
      @JsonKey(name: 'ProductCodeRTC') final String? productCodeRtc,
      @JsonKey(name: 'ProductName') final String? productName,
      @JsonKey(name: 'Maker') final String? maker,
      @JsonKey(name: 'UnitCountName') final String? unitCountName,
      @JsonKey(name: 'Number') final double? number,
      @JsonKey(name: 'StatusProduct') final bool statusProduct,
      @JsonKey(name: 'Serial') final String? serial,
      @JsonKey(name: 'SerialNumber') final String? serialNumber,
      @JsonKey(name: 'PartNumber') final String? partNumber,
      @JsonKey(name: 'AddressBox') final String? addressBox,
      @JsonKey(name: 'ProductQRCode') final String? productQrCode,
      @JsonKey(name: 'DepartmentName') final String? departmentName,
      @JsonKey(name: 'ModulaLocationName') final String? modulaLocationName,
      @JsonKey(name: 'ModulaLocationCode') final String? modulaLocationCode,
      @JsonKey(name: 'ModulaLocationDetailID')
      final int? modulaLocationDetailId,
      @JsonKey(name: 'ModulaLocationDetailCode')
      final String? modulaLocationDetailCode,
      @JsonKey(name: 'ModulaLocationDetailName')
      final String? modulaLocationDetailName,
      @JsonKey(name: 'WarehouseName') final String? warehouseName,
      @JsonKey(name: 'ReturnLocationName') final String? returnLocationName,
      @JsonKey(name: 'HasQRCode') final bool hasQrCode,
      @JsonKey(name: 'LocationConfirmStatus') final int? locationConfirmStatus,
      @JsonKey(name: 'LocationConfirmText') final String? locationConfirmText,
      @JsonKey(name: 'StatusPerson') final int? statusPerson,
      @JsonKey(name: 'StatusPersonText') final String? statusPersonText,
      @JsonKey(name: 'IsDelete')
      final bool isDelete}) = _$BorrowHistoryItemImpl;

  factory _BorrowHistoryItem.fromJson(Map<String, dynamic> json) =
      _$BorrowHistoryItemImpl.fromJson;

  @override

  /// Id phiếu mượn.
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Trạng thái phiếu (1 = đang mượn, 4 = đăng ký trả).
  @JsonKey(name: 'Status')
  int? get status;
  @override

  /// Trạng thái mới của phiếu (dùng để hiển thị chip).
  @JsonKey(name: 'StatusNew')
  int? get statusNew;
  @override

  /// Nhãn trạng thái do server trả về (vd. `Đăng ký trả`).
  @JsonKey(name: 'StatusText')
  String? get statusText;
  @override

  /// Id sản phẩm RTC.
  @JsonKey(name: 'ProductRTCID')
  int? get productRtcId;
  @override

  /// Id QR code sản phẩm.
  @JsonKey(name: 'ProductRTCQRCodeID')
  int? get productRtcQrCodeId;
  @override

  /// Thời điểm mượn (ISO).
  @JsonKey(name: 'DateBorrow')
  String? get dateBorrow;
  @override

  /// Hạn trả dự kiến (ISO).
  @JsonKey(name: 'DateReturnExpected')
  String? get dateReturnExpected;
  @override

  /// Thời điểm trả thực tế (ISO, null = chưa trả).
  @JsonKey(name: 'DateReturn')
  String? get dateReturn;
  @override

  /// Id người mượn.
  @JsonKey(name: 'PeopleID')
  int? get peopleId;
  @override

  /// Họ tên người mượn (vd. `R0198 - Nguyễn Thanh Chiến`).
  @JsonKey(name: 'FullName')
  String? get fullName;
  @override

  /// Người mượn trước đó.
  @JsonKey(name: 'OldBorrower')
  String? get oldBorrower;
  @override

  /// Dự án sử dụng.
  @JsonKey(name: 'Project')
  String? get project;
  @override

  /// Ghi chú.
  @JsonKey(name: 'Note')
  String? get note;
  @override

  /// Số lượng đã mượn.
  @JsonKey(name: 'NumberBorrow')
  double? get numberBorrow;
  @override

  /// Người quản lý đã xác nhận hay chưa.
  @JsonKey(name: 'AdminConfirm')
  bool get adminConfirm;
  @override

  /// Mã phiếu xuất kho liên quan.
  @JsonKey(name: 'BillExportCode')
  String? get billExportCode;
  @override

  /// Nhãn loại phiếu xuất kho.
  @JsonKey(name: 'BillTypeText')
  String? get billTypeText;
  @override

  /// Id nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupRTCID')
  int? get productGroupRtcId;
  @override

  /// Tên nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName;
  @override

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode;
  @override

  /// Mã nội bộ sản phẩm.
  @JsonKey(name: 'ProductCodeRTC')
  String? get productCodeRtc;
  @override

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName;
  @override

  /// Nhà sản xuất.
  @JsonKey(name: 'Maker')
  String? get maker;
  @override

  /// Tên đơn vị tính (vd. `PCS`).
  @JsonKey(name: 'UnitCountName')
  String? get unitCountName;
  @override

  /// Số lượng còn lại.
  @JsonKey(name: 'Number')
  double? get number;
  @override

  /// Trạng thái sản phẩm.
  @JsonKey(name: 'StatusProduct')
  bool get statusProduct;
  @override

  /// Số serial.
  @JsonKey(name: 'Serial')
  String? get serial;
  @override

  /// Số serial.
  @JsonKey(name: 'SerialNumber')
  String? get serialNumber;
  @override

  /// Part number.
  @JsonKey(name: 'PartNumber')
  String? get partNumber;
  @override

  /// Địa chỉ lưu kho (ô lưu trữ) — hiển thị là "vị trí hộp".
  @JsonKey(name: 'AddressBox')
  String? get addressBox;
  @override

  /// QR code sản phẩm.
  @JsonKey(name: 'ProductQRCode')
  String? get productQrCode;
  @override

  /// Tên phòng ban của người mượn.
  @JsonKey(name: 'DepartmentName')
  String? get departmentName;
  @override

  /// Vị trí kho Modula (tủ / kệ).
  @JsonKey(name: 'ModulaLocationName')
  String? get modulaLocationName;
  @override

  /// Mã vị trí kho Modula.
  @JsonKey(name: 'ModulaLocationCode')
  String? get modulaLocationCode;
  @override

  /// Id ô Modula chi tiết.
  @JsonKey(name: 'ModulaLocationDetailID')
  int? get modulaLocationDetailId;
  @override

  /// Mã ô Modula chi tiết.
  @JsonKey(name: 'ModulaLocationDetailCode')
  String? get modulaLocationDetailCode;
  @override

  /// Tên ô Modula chi tiết.
  @JsonKey(name: 'ModulaLocationDetailName')
  String? get modulaLocationDetailName;
  @override

  /// Tên kho.
  @JsonKey(name: 'WarehouseName')
  String? get warehouseName;
  @override

  /// Vị trí trả sản phẩm (sau khi trả).
  @JsonKey(name: 'ReturnLocationName')
  String? get returnLocationName;
  @override

  /// Sản phẩm đã có QR hay chưa.
  @JsonKey(name: 'HasQRCode')
  bool get hasQrCode;
  @override

  /// Trạng thái xác nhận vị trí (dùng để sinh nhãn khi server không trả text).
  @JsonKey(name: 'LocationConfirmStatus')
  int? get locationConfirmStatus;
  @override

  /// Nhãn xác nhận vị trí do server trả về (vd. `Chưa có QR`).
  @JsonKey(name: 'LocationConfirmText')
  String? get locationConfirmText;
  @override

  /// Trạng thái người mượn.
  @JsonKey(name: 'StatusPerson')
  int? get statusPerson;
  @override

  /// Nhãn trạng thái người mượn.
  @JsonKey(name: 'StatusPersonText')
  String? get statusPersonText;
  @override

  /// Bản ghi đã bị xoá hay chưa.
  @JsonKey(name: 'IsDelete')
  bool get isDelete;
  @override
  @JsonKey(ignore: true)
  _$$BorrowHistoryItemImplCopyWith<_$BorrowHistoryItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
