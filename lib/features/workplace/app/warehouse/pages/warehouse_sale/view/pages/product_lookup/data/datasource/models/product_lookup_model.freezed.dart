// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_lookup_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SaleLocationNode _$SaleLocationNodeFromJson(Map<String, dynamic> json) {
  return _SaleLocationNode.fromJson(json);
}

/// @nodoc
mixin _$SaleLocationNode {
  /// Id node vị trí.
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Id node cha (`0` = node gốc).
  @JsonKey(name: 'ParentID')
  int? get parentId => throw _privateConstructorUsedError;

  /// Loại cấp của node (`"ROW"`, `"BIN"`...).
  @JsonKey(name: 'LevelType')
  String? get levelType => throw _privateConstructorUsedError;

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  /// Id nhóm sản phẩm gắn với vị trí (`0` = không gắn nhóm).
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId => throw _privateConstructorUsedError;

  /// Mã nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupCode')
  String? get productGroupCode => throw _privateConstructorUsedError;

  /// Tên nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName => throw _privateConstructorUsedError;

  /// Tên khu vực.
  @JsonKey(name: 'ZoneName')
  String? get zoneName => throw _privateConstructorUsedError;

  /// Tên kệ.
  @JsonKey(name: 'RackName')
  String? get rackName => throw _privateConstructorUsedError;

  /// Tên dãy.
  @JsonKey(name: 'AisleName')
  String? get aisleName => throw _privateConstructorUsedError;

  /// Tên tầng.
  @JsonKey(name: 'FloorName')
  String? get floorName => throw _privateConstructorUsedError;

  /// Tên hàng / pallet.
  @JsonKey(name: 'RowName')
  String? get rowName => throw _privateConstructorUsedError;

  /// Tên vị trí (bin).
  @JsonKey(name: 'BinName')
  String? get binName => throw _privateConstructorUsedError;

  /// Mã vị trí đầy đủ (vd. `HN.BQMS.PALLET-1`).
  @JsonKey(name: 'LocationCode')
  String? get locationCode => throw _privateConstructorUsedError;

  /// Tên vị trí ngắn.
  @JsonKey(name: 'LocationName')
  String? get locationName => throw _privateConstructorUsedError;

  /// Đường dẫn phân cấp dạng text (vd. `BQMS > Pallet 1`).
  @JsonKey(name: 'FullPathText')
  String? get fullPathText => throw _privateConstructorUsedError;

  /// Thứ tự hiển thị.
  @JsonKey(name: 'STT')
  int? get stt => throw _privateConstructorUsedError;

  /// Node này có gán được sản phẩm hay không.
  @JsonKey(name: 'IsAssignable')
  bool? get isAssignable => throw _privateConstructorUsedError;

  /// Ghi chú.
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;

  /// Người tạo.
  @JsonKey(name: 'CreatedBy')
  String? get createdBy => throw _privateConstructorUsedError;

  /// Ngày tạo.
  @JsonKey(name: 'CreatedDate')
  DateTime? get createdDate => throw _privateConstructorUsedError;

  /// Người cập nhật.
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy => throw _privateConstructorUsedError;

  /// Ngày cập nhật.
  @JsonKey(name: 'UpdatedDate')
  DateTime? get updatedDate => throw _privateConstructorUsedError;

  /// Đã bị xoá hay chưa (server có thể trả `true` hoặc `1`).
  @JsonKey(name: 'IsDeleted')
  Object? get isDeleted => throw _privateConstructorUsedError;

  /// Số sản phẩm đang nằm tại node này.
  @JsonKey(name: 'ProductCount')
  int? get productCount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SaleLocationNodeCopyWith<SaleLocationNode> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SaleLocationNodeCopyWith<$Res> {
  factory $SaleLocationNodeCopyWith(
          SaleLocationNode value, $Res Function(SaleLocationNode) then) =
      _$SaleLocationNodeCopyWithImpl<$Res, SaleLocationNode>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'ParentID') int? parentId,
      @JsonKey(name: 'LevelType') String? levelType,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'ProductGroupCode') String? productGroupCode,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'ZoneName') String? zoneName,
      @JsonKey(name: 'RackName') String? rackName,
      @JsonKey(name: 'AisleName') String? aisleName,
      @JsonKey(name: 'FloorName') String? floorName,
      @JsonKey(name: 'RowName') String? rowName,
      @JsonKey(name: 'BinName') String? binName,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'FullPathText') String? fullPathText,
      @JsonKey(name: 'STT') int? stt,
      @JsonKey(name: 'IsAssignable') bool? isAssignable,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'CreatedBy') String? createdBy,
      @JsonKey(name: 'CreatedDate') DateTime? createdDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy,
      @JsonKey(name: 'UpdatedDate') DateTime? updatedDate,
      @JsonKey(name: 'IsDeleted') Object? isDeleted,
      @JsonKey(name: 'ProductCount') int? productCount});
}

/// @nodoc
class _$SaleLocationNodeCopyWithImpl<$Res, $Val extends SaleLocationNode>
    implements $SaleLocationNodeCopyWith<$Res> {
  _$SaleLocationNodeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? parentId = freezed,
    Object? levelType = freezed,
    Object? warehouseId = freezed,
    Object? productGroupId = freezed,
    Object? productGroupCode = freezed,
    Object? productGroupName = freezed,
    Object? zoneName = freezed,
    Object? rackName = freezed,
    Object? aisleName = freezed,
    Object? floorName = freezed,
    Object? rowName = freezed,
    Object? binName = freezed,
    Object? locationCode = freezed,
    Object? locationName = freezed,
    Object? fullPathText = freezed,
    Object? stt = freezed,
    Object? isAssignable = freezed,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? createdDate = freezed,
    Object? updatedBy = freezed,
    Object? updatedDate = freezed,
    Object? isDeleted = freezed,
    Object? productCount = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      parentId: freezed == parentId
          ? _value.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as int?,
      levelType: freezed == levelType
          ? _value.levelType
          : levelType // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupCode: freezed == productGroupCode
          ? _value.productGroupCode
          : productGroupCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      zoneName: freezed == zoneName
          ? _value.zoneName
          : zoneName // ignore: cast_nullable_to_non_nullable
              as String?,
      rackName: freezed == rackName
          ? _value.rackName
          : rackName // ignore: cast_nullable_to_non_nullable
              as String?,
      aisleName: freezed == aisleName
          ? _value.aisleName
          : aisleName // ignore: cast_nullable_to_non_nullable
              as String?,
      floorName: freezed == floorName
          ? _value.floorName
          : floorName // ignore: cast_nullable_to_non_nullable
              as String?,
      rowName: freezed == rowName
          ? _value.rowName
          : rowName // ignore: cast_nullable_to_non_nullable
              as String?,
      binName: freezed == binName
          ? _value.binName
          : binName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      fullPathText: freezed == fullPathText
          ? _value.fullPathText
          : fullPathText // ignore: cast_nullable_to_non_nullable
              as String?,
      stt: freezed == stt
          ? _value.stt
          : stt // ignore: cast_nullable_to_non_nullable
              as int?,
      isAssignable: freezed == isAssignable
          ? _value.isAssignable
          : isAssignable // ignore: cast_nullable_to_non_nullable
              as bool?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      createdDate: freezed == createdDate
          ? _value.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isDeleted: freezed == isDeleted ? _value.isDeleted : isDeleted,
      productCount: freezed == productCount
          ? _value.productCount
          : productCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SaleLocationNodeImplCopyWith<$Res>
    implements $SaleLocationNodeCopyWith<$Res> {
  factory _$$SaleLocationNodeImplCopyWith(_$SaleLocationNodeImpl value,
          $Res Function(_$SaleLocationNodeImpl) then) =
      __$$SaleLocationNodeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'ParentID') int? parentId,
      @JsonKey(name: 'LevelType') String? levelType,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'ProductGroupCode') String? productGroupCode,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'ZoneName') String? zoneName,
      @JsonKey(name: 'RackName') String? rackName,
      @JsonKey(name: 'AisleName') String? aisleName,
      @JsonKey(name: 'FloorName') String? floorName,
      @JsonKey(name: 'RowName') String? rowName,
      @JsonKey(name: 'BinName') String? binName,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'FullPathText') String? fullPathText,
      @JsonKey(name: 'STT') int? stt,
      @JsonKey(name: 'IsAssignable') bool? isAssignable,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'CreatedBy') String? createdBy,
      @JsonKey(name: 'CreatedDate') DateTime? createdDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy,
      @JsonKey(name: 'UpdatedDate') DateTime? updatedDate,
      @JsonKey(name: 'IsDeleted') Object? isDeleted,
      @JsonKey(name: 'ProductCount') int? productCount});
}

/// @nodoc
class __$$SaleLocationNodeImplCopyWithImpl<$Res>
    extends _$SaleLocationNodeCopyWithImpl<$Res, _$SaleLocationNodeImpl>
    implements _$$SaleLocationNodeImplCopyWith<$Res> {
  __$$SaleLocationNodeImplCopyWithImpl(_$SaleLocationNodeImpl _value,
      $Res Function(_$SaleLocationNodeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? parentId = freezed,
    Object? levelType = freezed,
    Object? warehouseId = freezed,
    Object? productGroupId = freezed,
    Object? productGroupCode = freezed,
    Object? productGroupName = freezed,
    Object? zoneName = freezed,
    Object? rackName = freezed,
    Object? aisleName = freezed,
    Object? floorName = freezed,
    Object? rowName = freezed,
    Object? binName = freezed,
    Object? locationCode = freezed,
    Object? locationName = freezed,
    Object? fullPathText = freezed,
    Object? stt = freezed,
    Object? isAssignable = freezed,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? createdDate = freezed,
    Object? updatedBy = freezed,
    Object? updatedDate = freezed,
    Object? isDeleted = freezed,
    Object? productCount = freezed,
  }) {
    return _then(_$SaleLocationNodeImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      parentId: freezed == parentId
          ? _value.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as int?,
      levelType: freezed == levelType
          ? _value.levelType
          : levelType // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupCode: freezed == productGroupCode
          ? _value.productGroupCode
          : productGroupCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      zoneName: freezed == zoneName
          ? _value.zoneName
          : zoneName // ignore: cast_nullable_to_non_nullable
              as String?,
      rackName: freezed == rackName
          ? _value.rackName
          : rackName // ignore: cast_nullable_to_non_nullable
              as String?,
      aisleName: freezed == aisleName
          ? _value.aisleName
          : aisleName // ignore: cast_nullable_to_non_nullable
              as String?,
      floorName: freezed == floorName
          ? _value.floorName
          : floorName // ignore: cast_nullable_to_non_nullable
              as String?,
      rowName: freezed == rowName
          ? _value.rowName
          : rowName // ignore: cast_nullable_to_non_nullable
              as String?,
      binName: freezed == binName
          ? _value.binName
          : binName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      fullPathText: freezed == fullPathText
          ? _value.fullPathText
          : fullPathText // ignore: cast_nullable_to_non_nullable
              as String?,
      stt: freezed == stt
          ? _value.stt
          : stt // ignore: cast_nullable_to_non_nullable
              as int?,
      isAssignable: freezed == isAssignable
          ? _value.isAssignable
          : isAssignable // ignore: cast_nullable_to_non_nullable
              as bool?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      createdDate: freezed == createdDate
          ? _value.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isDeleted: freezed == isDeleted ? _value.isDeleted : isDeleted,
      productCount: freezed == productCount
          ? _value.productCount
          : productCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SaleLocationNodeImpl implements _SaleLocationNode {
  const _$SaleLocationNodeImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'ParentID') this.parentId,
      @JsonKey(name: 'LevelType') this.levelType,
      @JsonKey(name: 'WarehouseID') this.warehouseId,
      @JsonKey(name: 'ProductGroupID') this.productGroupId,
      @JsonKey(name: 'ProductGroupCode') this.productGroupCode,
      @JsonKey(name: 'ProductGroupName') this.productGroupName,
      @JsonKey(name: 'ZoneName') this.zoneName,
      @JsonKey(name: 'RackName') this.rackName,
      @JsonKey(name: 'AisleName') this.aisleName,
      @JsonKey(name: 'FloorName') this.floorName,
      @JsonKey(name: 'RowName') this.rowName,
      @JsonKey(name: 'BinName') this.binName,
      @JsonKey(name: 'LocationCode') this.locationCode,
      @JsonKey(name: 'LocationName') this.locationName,
      @JsonKey(name: 'FullPathText') this.fullPathText,
      @JsonKey(name: 'STT') this.stt,
      @JsonKey(name: 'IsAssignable') this.isAssignable,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'CreatedBy') this.createdBy,
      @JsonKey(name: 'CreatedDate') this.createdDate,
      @JsonKey(name: 'UpdatedBy') this.updatedBy,
      @JsonKey(name: 'UpdatedDate') this.updatedDate,
      @JsonKey(name: 'IsDeleted') this.isDeleted,
      @JsonKey(name: 'ProductCount') this.productCount});

  factory _$SaleLocationNodeImpl.fromJson(Map<String, dynamic> json) =>
      _$$SaleLocationNodeImplFromJson(json);

  /// Id node vị trí.
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Id node cha (`0` = node gốc).
  @override
  @JsonKey(name: 'ParentID')
  final int? parentId;

  /// Loại cấp của node (`"ROW"`, `"BIN"`...).
  @override
  @JsonKey(name: 'LevelType')
  final String? levelType;

  /// Id kho.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  /// Id nhóm sản phẩm gắn với vị trí (`0` = không gắn nhóm).
  @override
  @JsonKey(name: 'ProductGroupID')
  final int? productGroupId;

  /// Mã nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupCode')
  final String? productGroupCode;

  /// Tên nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupName')
  final String? productGroupName;

  /// Tên khu vực.
  @override
  @JsonKey(name: 'ZoneName')
  final String? zoneName;

  /// Tên kệ.
  @override
  @JsonKey(name: 'RackName')
  final String? rackName;

  /// Tên dãy.
  @override
  @JsonKey(name: 'AisleName')
  final String? aisleName;

  /// Tên tầng.
  @override
  @JsonKey(name: 'FloorName')
  final String? floorName;

  /// Tên hàng / pallet.
  @override
  @JsonKey(name: 'RowName')
  final String? rowName;

  /// Tên vị trí (bin).
  @override
  @JsonKey(name: 'BinName')
  final String? binName;

  /// Mã vị trí đầy đủ (vd. `HN.BQMS.PALLET-1`).
  @override
  @JsonKey(name: 'LocationCode')
  final String? locationCode;

  /// Tên vị trí ngắn.
  @override
  @JsonKey(name: 'LocationName')
  final String? locationName;

  /// Đường dẫn phân cấp dạng text (vd. `BQMS > Pallet 1`).
  @override
  @JsonKey(name: 'FullPathText')
  final String? fullPathText;

  /// Thứ tự hiển thị.
  @override
  @JsonKey(name: 'STT')
  final int? stt;

  /// Node này có gán được sản phẩm hay không.
  @override
  @JsonKey(name: 'IsAssignable')
  final bool? isAssignable;

  /// Ghi chú.
  @override
  @JsonKey(name: 'Note')
  final String? note;

  /// Người tạo.
  @override
  @JsonKey(name: 'CreatedBy')
  final String? createdBy;

  /// Ngày tạo.
  @override
  @JsonKey(name: 'CreatedDate')
  final DateTime? createdDate;

  /// Người cập nhật.
  @override
  @JsonKey(name: 'UpdatedBy')
  final String? updatedBy;

  /// Ngày cập nhật.
  @override
  @JsonKey(name: 'UpdatedDate')
  final DateTime? updatedDate;

  /// Đã bị xoá hay chưa (server có thể trả `true` hoặc `1`).
  @override
  @JsonKey(name: 'IsDeleted')
  final Object? isDeleted;

  /// Số sản phẩm đang nằm tại node này.
  @override
  @JsonKey(name: 'ProductCount')
  final int? productCount;

  @override
  String toString() {
    return 'SaleLocationNode(id: $id, parentId: $parentId, levelType: $levelType, warehouseId: $warehouseId, productGroupId: $productGroupId, productGroupCode: $productGroupCode, productGroupName: $productGroupName, zoneName: $zoneName, rackName: $rackName, aisleName: $aisleName, floorName: $floorName, rowName: $rowName, binName: $binName, locationCode: $locationCode, locationName: $locationName, fullPathText: $fullPathText, stt: $stt, isAssignable: $isAssignable, note: $note, createdBy: $createdBy, createdDate: $createdDate, updatedBy: $updatedBy, updatedDate: $updatedDate, isDeleted: $isDeleted, productCount: $productCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaleLocationNodeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.levelType, levelType) ||
                other.levelType == levelType) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.productGroupId, productGroupId) ||
                other.productGroupId == productGroupId) &&
            (identical(other.productGroupCode, productGroupCode) ||
                other.productGroupCode == productGroupCode) &&
            (identical(other.productGroupName, productGroupName) ||
                other.productGroupName == productGroupName) &&
            (identical(other.zoneName, zoneName) ||
                other.zoneName == zoneName) &&
            (identical(other.rackName, rackName) ||
                other.rackName == rackName) &&
            (identical(other.aisleName, aisleName) ||
                other.aisleName == aisleName) &&
            (identical(other.floorName, floorName) ||
                other.floorName == floorName) &&
            (identical(other.rowName, rowName) || other.rowName == rowName) &&
            (identical(other.binName, binName) || other.binName == binName) &&
            (identical(other.locationCode, locationCode) ||
                other.locationCode == locationCode) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.fullPathText, fullPathText) ||
                other.fullPathText == fullPathText) &&
            (identical(other.stt, stt) || other.stt == stt) &&
            (identical(other.isAssignable, isAssignable) ||
                other.isAssignable == isAssignable) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate) &&
            const DeepCollectionEquality().equals(other.isDeleted, isDeleted) &&
            (identical(other.productCount, productCount) ||
                other.productCount == productCount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        parentId,
        levelType,
        warehouseId,
        productGroupId,
        productGroupCode,
        productGroupName,
        zoneName,
        rackName,
        aisleName,
        floorName,
        rowName,
        binName,
        locationCode,
        locationName,
        fullPathText,
        stt,
        isAssignable,
        note,
        createdBy,
        createdDate,
        updatedBy,
        updatedDate,
        const DeepCollectionEquality().hash(isDeleted),
        productCount
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SaleLocationNodeImplCopyWith<_$SaleLocationNodeImpl> get copyWith =>
      __$$SaleLocationNodeImplCopyWithImpl<_$SaleLocationNodeImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SaleLocationNodeImplToJson(
      this,
    );
  }
}

abstract class _SaleLocationNode implements SaleLocationNode {
  const factory _SaleLocationNode(
          {@JsonKey(name: 'ID') final int? id,
          @JsonKey(name: 'ParentID') final int? parentId,
          @JsonKey(name: 'LevelType') final String? levelType,
          @JsonKey(name: 'WarehouseID') final int? warehouseId,
          @JsonKey(name: 'ProductGroupID') final int? productGroupId,
          @JsonKey(name: 'ProductGroupCode') final String? productGroupCode,
          @JsonKey(name: 'ProductGroupName') final String? productGroupName,
          @JsonKey(name: 'ZoneName') final String? zoneName,
          @JsonKey(name: 'RackName') final String? rackName,
          @JsonKey(name: 'AisleName') final String? aisleName,
          @JsonKey(name: 'FloorName') final String? floorName,
          @JsonKey(name: 'RowName') final String? rowName,
          @JsonKey(name: 'BinName') final String? binName,
          @JsonKey(name: 'LocationCode') final String? locationCode,
          @JsonKey(name: 'LocationName') final String? locationName,
          @JsonKey(name: 'FullPathText') final String? fullPathText,
          @JsonKey(name: 'STT') final int? stt,
          @JsonKey(name: 'IsAssignable') final bool? isAssignable,
          @JsonKey(name: 'Note') final String? note,
          @JsonKey(name: 'CreatedBy') final String? createdBy,
          @JsonKey(name: 'CreatedDate') final DateTime? createdDate,
          @JsonKey(name: 'UpdatedBy') final String? updatedBy,
          @JsonKey(name: 'UpdatedDate') final DateTime? updatedDate,
          @JsonKey(name: 'IsDeleted') final Object? isDeleted,
          @JsonKey(name: 'ProductCount') final int? productCount}) =
      _$SaleLocationNodeImpl;

  factory _SaleLocationNode.fromJson(Map<String, dynamic> json) =
      _$SaleLocationNodeImpl.fromJson;

  @override

  /// Id node vị trí.
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Id node cha (`0` = node gốc).
  @JsonKey(name: 'ParentID')
  int? get parentId;
  @override

  /// Loại cấp của node (`"ROW"`, `"BIN"`...).
  @JsonKey(name: 'LevelType')
  String? get levelType;
  @override

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override

  /// Id nhóm sản phẩm gắn với vị trí (`0` = không gắn nhóm).
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId;
  @override

  /// Mã nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupCode')
  String? get productGroupCode;
  @override

  /// Tên nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName;
  @override

  /// Tên khu vực.
  @JsonKey(name: 'ZoneName')
  String? get zoneName;
  @override

  /// Tên kệ.
  @JsonKey(name: 'RackName')
  String? get rackName;
  @override

  /// Tên dãy.
  @JsonKey(name: 'AisleName')
  String? get aisleName;
  @override

  /// Tên tầng.
  @JsonKey(name: 'FloorName')
  String? get floorName;
  @override

  /// Tên hàng / pallet.
  @JsonKey(name: 'RowName')
  String? get rowName;
  @override

  /// Tên vị trí (bin).
  @JsonKey(name: 'BinName')
  String? get binName;
  @override

  /// Mã vị trí đầy đủ (vd. `HN.BQMS.PALLET-1`).
  @JsonKey(name: 'LocationCode')
  String? get locationCode;
  @override

  /// Tên vị trí ngắn.
  @JsonKey(name: 'LocationName')
  String? get locationName;
  @override

  /// Đường dẫn phân cấp dạng text (vd. `BQMS > Pallet 1`).
  @JsonKey(name: 'FullPathText')
  String? get fullPathText;
  @override

  /// Thứ tự hiển thị.
  @JsonKey(name: 'STT')
  int? get stt;
  @override

  /// Node này có gán được sản phẩm hay không.
  @JsonKey(name: 'IsAssignable')
  bool? get isAssignable;
  @override

  /// Ghi chú.
  @JsonKey(name: 'Note')
  String? get note;
  @override

  /// Người tạo.
  @JsonKey(name: 'CreatedBy')
  String? get createdBy;
  @override

  /// Ngày tạo.
  @JsonKey(name: 'CreatedDate')
  DateTime? get createdDate;
  @override

  /// Người cập nhật.
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy;
  @override

  /// Ngày cập nhật.
  @JsonKey(name: 'UpdatedDate')
  DateTime? get updatedDate;
  @override

  /// Đã bị xoá hay chưa (server có thể trả `true` hoặc `1`).
  @JsonKey(name: 'IsDeleted')
  Object? get isDeleted;
  @override

  /// Số sản phẩm đang nằm tại node này.
  @JsonKey(name: 'ProductCount')
  int? get productCount;
  @override
  @JsonKey(ignore: true)
  _$$SaleLocationNodeImplCopyWith<_$SaleLocationNodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SaleProduct _$SaleProductFromJson(Map<String, dynamic> json) {
  return _SaleProduct.fromJson(json);
}

/// @nodoc
mixin _$SaleProduct {
  /// Id bản ghi tồn kho.
  @JsonKey(name: 'InventoryID')
  int? get inventoryId => throw _privateConstructorUsedError;

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  /// Mã kho (vd. `HN`).
  @JsonKey(name: 'WarehouseCode')
  String? get warehouseCode => throw _privateConstructorUsedError;

  /// Tên kho (vd. `KHO HN`).
  @JsonKey(name: 'WarehouseName')
  String? get warehouseName => throw _privateConstructorUsedError;

  /// Id sản phẩm kho sale.
  @JsonKey(name: 'ProductSaleID')
  int? get productSaleId => throw _privateConstructorUsedError;

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode => throw _privateConstructorUsedError;

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName => throw _privateConstructorUsedError;

  /// Mã sản phẩm mới.
  @JsonKey(name: 'ProductNewCode')
  String? get productNewCode => throw _privateConstructorUsedError;

  /// Mã Q (nếu có).
  @JsonKey(name: 'QCode')
  String? get qCode => throw _privateConstructorUsedError;

  /// Nhà sản xuất.
  @JsonKey(name: 'Maker')
  String? get maker => throw _privateConstructorUsedError;

  /// Tên hãng / đơn vị sản xuất (fallback cho [maker]).
  @JsonKey(name: 'FirmName')
  String? get firmName => throw _privateConstructorUsedError;

  /// Đơn vị tính.
  @JsonKey(name: 'Unit')
  String? get unit => throw _privateConstructorUsedError;

  /// Quy cách / thông số kỹ thuật.
  @JsonKey(name: 'Specifications')
  String? get specifications => throw _privateConstructorUsedError;

  /// Địa chỉ lưu kho (ô lưu trữ).
  @JsonKey(name: 'AddressBox')
  String? get addressBox => throw _privateConstructorUsedError;

  /// Ghi chú.
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;

  /// Id nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId => throw _privateConstructorUsedError;

  /// Mã nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupCode')
  String? get productGroupCode => throw _privateConstructorUsedError;

  /// Tên nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName => throw _privateConstructorUsedError;

  /// Số lượng tại vị trí đang tra cứu.
  @JsonKey(name: 'LocationQty')
  double? get locationQty => throw _privateConstructorUsedError;

  /// Số lượng tồn cuối.
  @JsonKey(name: 'TotalQuantityLast')
  double? get totalQuantityLast => throw _privateConstructorUsedError;

  /// Id bản ghi liên kết sản phẩm ↔ vị trí.
  @JsonKey(name: 'LinkID')
  int? get linkId => throw _privateConstructorUsedError;

  /// Id vị trí đang chứa sản phẩm (`0` / null = chưa gán vị trí).
  @JsonKey(name: 'LocationID')
  int? get locationId => throw _privateConstructorUsedError;

  /// Tên khu vực.
  @JsonKey(name: 'ZoneName')
  String? get zoneName => throw _privateConstructorUsedError;

  /// Tên kệ.
  @JsonKey(name: 'RackName')
  String? get rackName => throw _privateConstructorUsedError;

  /// Tên dãy.
  @JsonKey(name: 'AisleName')
  String? get aisleName => throw _privateConstructorUsedError;

  /// Tên tầng.
  @JsonKey(name: 'FloorName')
  String? get floorName => throw _privateConstructorUsedError;

  /// Tên hàng / pallet.
  @JsonKey(name: 'RowName')
  String? get rowName => throw _privateConstructorUsedError;

  /// Tên vị trí (bin).
  @JsonKey(name: 'BinName')
  String? get binName => throw _privateConstructorUsedError;

  /// Mã vị trí.
  @JsonKey(name: 'LocationCode')
  String? get locationCode => throw _privateConstructorUsedError;

  /// Tên vị trí.
  @JsonKey(name: 'LocationName')
  String? get locationName => throw _privateConstructorUsedError;

  /// Đường dẫn phân cấp dạng text.
  @JsonKey(name: 'FullPathText')
  String? get fullPathText => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SaleProductCopyWith<SaleProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SaleProductCopyWith<$Res> {
  factory $SaleProductCopyWith(
          SaleProduct value, $Res Function(SaleProduct) then) =
      _$SaleProductCopyWithImpl<$Res, SaleProduct>;
  @useResult
  $Res call(
      {@JsonKey(name: 'InventoryID') int? inventoryId,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseCode') String? warehouseCode,
      @JsonKey(name: 'WarehouseName') String? warehouseName,
      @JsonKey(name: 'ProductSaleID') int? productSaleId,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductNewCode') String? productNewCode,
      @JsonKey(name: 'QCode') String? qCode,
      @JsonKey(name: 'Maker') String? maker,
      @JsonKey(name: 'FirmName') String? firmName,
      @JsonKey(name: 'Unit') String? unit,
      @JsonKey(name: 'Specifications') String? specifications,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'ProductGroupCode') String? productGroupCode,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'LocationQty') double? locationQty,
      @JsonKey(name: 'TotalQuantityLast') double? totalQuantityLast,
      @JsonKey(name: 'LinkID') int? linkId,
      @JsonKey(name: 'LocationID') int? locationId,
      @JsonKey(name: 'ZoneName') String? zoneName,
      @JsonKey(name: 'RackName') String? rackName,
      @JsonKey(name: 'AisleName') String? aisleName,
      @JsonKey(name: 'FloorName') String? floorName,
      @JsonKey(name: 'RowName') String? rowName,
      @JsonKey(name: 'BinName') String? binName,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'FullPathText') String? fullPathText});
}

/// @nodoc
class _$SaleProductCopyWithImpl<$Res, $Val extends SaleProduct>
    implements $SaleProductCopyWith<$Res> {
  _$SaleProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inventoryId = freezed,
    Object? warehouseId = freezed,
    Object? warehouseCode = freezed,
    Object? warehouseName = freezed,
    Object? productSaleId = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productNewCode = freezed,
    Object? qCode = freezed,
    Object? maker = freezed,
    Object? firmName = freezed,
    Object? unit = freezed,
    Object? specifications = freezed,
    Object? addressBox = freezed,
    Object? note = freezed,
    Object? productGroupId = freezed,
    Object? productGroupCode = freezed,
    Object? productGroupName = freezed,
    Object? locationQty = freezed,
    Object? totalQuantityLast = freezed,
    Object? linkId = freezed,
    Object? locationId = freezed,
    Object? zoneName = freezed,
    Object? rackName = freezed,
    Object? aisleName = freezed,
    Object? floorName = freezed,
    Object? rowName = freezed,
    Object? binName = freezed,
    Object? locationCode = freezed,
    Object? locationName = freezed,
    Object? fullPathText = freezed,
  }) {
    return _then(_value.copyWith(
      inventoryId: freezed == inventoryId
          ? _value.inventoryId
          : inventoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseCode: freezed == warehouseCode
          ? _value.warehouseCode
          : warehouseCode // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseName: freezed == warehouseName
          ? _value.warehouseName
          : warehouseName // ignore: cast_nullable_to_non_nullable
              as String?,
      productSaleId: freezed == productSaleId
          ? _value.productSaleId
          : productSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      productCode: freezed == productCode
          ? _value.productCode
          : productCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      productNewCode: freezed == productNewCode
          ? _value.productNewCode
          : productNewCode // ignore: cast_nullable_to_non_nullable
              as String?,
      qCode: freezed == qCode
          ? _value.qCode
          : qCode // ignore: cast_nullable_to_non_nullable
              as String?,
      maker: freezed == maker
          ? _value.maker
          : maker // ignore: cast_nullable_to_non_nullable
              as String?,
      firmName: freezed == firmName
          ? _value.firmName
          : firmName // ignore: cast_nullable_to_non_nullable
              as String?,
      unit: freezed == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String?,
      specifications: freezed == specifications
          ? _value.specifications
          : specifications // ignore: cast_nullable_to_non_nullable
              as String?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupCode: freezed == productGroupCode
          ? _value.productGroupCode
          : productGroupCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationQty: freezed == locationQty
          ? _value.locationQty
          : locationQty // ignore: cast_nullable_to_non_nullable
              as double?,
      totalQuantityLast: freezed == totalQuantityLast
          ? _value.totalQuantityLast
          : totalQuantityLast // ignore: cast_nullable_to_non_nullable
              as double?,
      linkId: freezed == linkId
          ? _value.linkId
          : linkId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int?,
      zoneName: freezed == zoneName
          ? _value.zoneName
          : zoneName // ignore: cast_nullable_to_non_nullable
              as String?,
      rackName: freezed == rackName
          ? _value.rackName
          : rackName // ignore: cast_nullable_to_non_nullable
              as String?,
      aisleName: freezed == aisleName
          ? _value.aisleName
          : aisleName // ignore: cast_nullable_to_non_nullable
              as String?,
      floorName: freezed == floorName
          ? _value.floorName
          : floorName // ignore: cast_nullable_to_non_nullable
              as String?,
      rowName: freezed == rowName
          ? _value.rowName
          : rowName // ignore: cast_nullable_to_non_nullable
              as String?,
      binName: freezed == binName
          ? _value.binName
          : binName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      fullPathText: freezed == fullPathText
          ? _value.fullPathText
          : fullPathText // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SaleProductImplCopyWith<$Res>
    implements $SaleProductCopyWith<$Res> {
  factory _$$SaleProductImplCopyWith(
          _$SaleProductImpl value, $Res Function(_$SaleProductImpl) then) =
      __$$SaleProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'InventoryID') int? inventoryId,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseCode') String? warehouseCode,
      @JsonKey(name: 'WarehouseName') String? warehouseName,
      @JsonKey(name: 'ProductSaleID') int? productSaleId,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductNewCode') String? productNewCode,
      @JsonKey(name: 'QCode') String? qCode,
      @JsonKey(name: 'Maker') String? maker,
      @JsonKey(name: 'FirmName') String? firmName,
      @JsonKey(name: 'Unit') String? unit,
      @JsonKey(name: 'Specifications') String? specifications,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'ProductGroupCode') String? productGroupCode,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'LocationQty') double? locationQty,
      @JsonKey(name: 'TotalQuantityLast') double? totalQuantityLast,
      @JsonKey(name: 'LinkID') int? linkId,
      @JsonKey(name: 'LocationID') int? locationId,
      @JsonKey(name: 'ZoneName') String? zoneName,
      @JsonKey(name: 'RackName') String? rackName,
      @JsonKey(name: 'AisleName') String? aisleName,
      @JsonKey(name: 'FloorName') String? floorName,
      @JsonKey(name: 'RowName') String? rowName,
      @JsonKey(name: 'BinName') String? binName,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'FullPathText') String? fullPathText});
}

/// @nodoc
class __$$SaleProductImplCopyWithImpl<$Res>
    extends _$SaleProductCopyWithImpl<$Res, _$SaleProductImpl>
    implements _$$SaleProductImplCopyWith<$Res> {
  __$$SaleProductImplCopyWithImpl(
      _$SaleProductImpl _value, $Res Function(_$SaleProductImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inventoryId = freezed,
    Object? warehouseId = freezed,
    Object? warehouseCode = freezed,
    Object? warehouseName = freezed,
    Object? productSaleId = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productNewCode = freezed,
    Object? qCode = freezed,
    Object? maker = freezed,
    Object? firmName = freezed,
    Object? unit = freezed,
    Object? specifications = freezed,
    Object? addressBox = freezed,
    Object? note = freezed,
    Object? productGroupId = freezed,
    Object? productGroupCode = freezed,
    Object? productGroupName = freezed,
    Object? locationQty = freezed,
    Object? totalQuantityLast = freezed,
    Object? linkId = freezed,
    Object? locationId = freezed,
    Object? zoneName = freezed,
    Object? rackName = freezed,
    Object? aisleName = freezed,
    Object? floorName = freezed,
    Object? rowName = freezed,
    Object? binName = freezed,
    Object? locationCode = freezed,
    Object? locationName = freezed,
    Object? fullPathText = freezed,
  }) {
    return _then(_$SaleProductImpl(
      inventoryId: freezed == inventoryId
          ? _value.inventoryId
          : inventoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseCode: freezed == warehouseCode
          ? _value.warehouseCode
          : warehouseCode // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseName: freezed == warehouseName
          ? _value.warehouseName
          : warehouseName // ignore: cast_nullable_to_non_nullable
              as String?,
      productSaleId: freezed == productSaleId
          ? _value.productSaleId
          : productSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      productCode: freezed == productCode
          ? _value.productCode
          : productCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      productNewCode: freezed == productNewCode
          ? _value.productNewCode
          : productNewCode // ignore: cast_nullable_to_non_nullable
              as String?,
      qCode: freezed == qCode
          ? _value.qCode
          : qCode // ignore: cast_nullable_to_non_nullable
              as String?,
      maker: freezed == maker
          ? _value.maker
          : maker // ignore: cast_nullable_to_non_nullable
              as String?,
      firmName: freezed == firmName
          ? _value.firmName
          : firmName // ignore: cast_nullable_to_non_nullable
              as String?,
      unit: freezed == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String?,
      specifications: freezed == specifications
          ? _value.specifications
          : specifications // ignore: cast_nullable_to_non_nullable
              as String?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupCode: freezed == productGroupCode
          ? _value.productGroupCode
          : productGroupCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationQty: freezed == locationQty
          ? _value.locationQty
          : locationQty // ignore: cast_nullable_to_non_nullable
              as double?,
      totalQuantityLast: freezed == totalQuantityLast
          ? _value.totalQuantityLast
          : totalQuantityLast // ignore: cast_nullable_to_non_nullable
              as double?,
      linkId: freezed == linkId
          ? _value.linkId
          : linkId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int?,
      zoneName: freezed == zoneName
          ? _value.zoneName
          : zoneName // ignore: cast_nullable_to_non_nullable
              as String?,
      rackName: freezed == rackName
          ? _value.rackName
          : rackName // ignore: cast_nullable_to_non_nullable
              as String?,
      aisleName: freezed == aisleName
          ? _value.aisleName
          : aisleName // ignore: cast_nullable_to_non_nullable
              as String?,
      floorName: freezed == floorName
          ? _value.floorName
          : floorName // ignore: cast_nullable_to_non_nullable
              as String?,
      rowName: freezed == rowName
          ? _value.rowName
          : rowName // ignore: cast_nullable_to_non_nullable
              as String?,
      binName: freezed == binName
          ? _value.binName
          : binName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      fullPathText: freezed == fullPathText
          ? _value.fullPathText
          : fullPathText // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SaleProductImpl implements _SaleProduct {
  const _$SaleProductImpl(
      {@JsonKey(name: 'InventoryID') this.inventoryId,
      @JsonKey(name: 'WarehouseID') this.warehouseId,
      @JsonKey(name: 'WarehouseCode') this.warehouseCode,
      @JsonKey(name: 'WarehouseName') this.warehouseName,
      @JsonKey(name: 'ProductSaleID') this.productSaleId,
      @JsonKey(name: 'ProductCode') this.productCode,
      @JsonKey(name: 'ProductName') this.productName,
      @JsonKey(name: 'ProductNewCode') this.productNewCode,
      @JsonKey(name: 'QCode') this.qCode,
      @JsonKey(name: 'Maker') this.maker,
      @JsonKey(name: 'FirmName') this.firmName,
      @JsonKey(name: 'Unit') this.unit,
      @JsonKey(name: 'Specifications') this.specifications,
      @JsonKey(name: 'AddressBox') this.addressBox,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'ProductGroupID') this.productGroupId,
      @JsonKey(name: 'ProductGroupCode') this.productGroupCode,
      @JsonKey(name: 'ProductGroupName') this.productGroupName,
      @JsonKey(name: 'LocationQty') this.locationQty,
      @JsonKey(name: 'TotalQuantityLast') this.totalQuantityLast,
      @JsonKey(name: 'LinkID') this.linkId,
      @JsonKey(name: 'LocationID') this.locationId,
      @JsonKey(name: 'ZoneName') this.zoneName,
      @JsonKey(name: 'RackName') this.rackName,
      @JsonKey(name: 'AisleName') this.aisleName,
      @JsonKey(name: 'FloorName') this.floorName,
      @JsonKey(name: 'RowName') this.rowName,
      @JsonKey(name: 'BinName') this.binName,
      @JsonKey(name: 'LocationCode') this.locationCode,
      @JsonKey(name: 'LocationName') this.locationName,
      @JsonKey(name: 'FullPathText') this.fullPathText});

  factory _$SaleProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$SaleProductImplFromJson(json);

  /// Id bản ghi tồn kho.
  @override
  @JsonKey(name: 'InventoryID')
  final int? inventoryId;

  /// Id kho.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  /// Mã kho (vd. `HN`).
  @override
  @JsonKey(name: 'WarehouseCode')
  final String? warehouseCode;

  /// Tên kho (vd. `KHO HN`).
  @override
  @JsonKey(name: 'WarehouseName')
  final String? warehouseName;

  /// Id sản phẩm kho sale.
  @override
  @JsonKey(name: 'ProductSaleID')
  final int? productSaleId;

  /// Mã sản phẩm.
  @override
  @JsonKey(name: 'ProductCode')
  final String? productCode;

  /// Tên sản phẩm.
  @override
  @JsonKey(name: 'ProductName')
  final String? productName;

  /// Mã sản phẩm mới.
  @override
  @JsonKey(name: 'ProductNewCode')
  final String? productNewCode;

  /// Mã Q (nếu có).
  @override
  @JsonKey(name: 'QCode')
  final String? qCode;

  /// Nhà sản xuất.
  @override
  @JsonKey(name: 'Maker')
  final String? maker;

  /// Tên hãng / đơn vị sản xuất (fallback cho [maker]).
  @override
  @JsonKey(name: 'FirmName')
  final String? firmName;

  /// Đơn vị tính.
  @override
  @JsonKey(name: 'Unit')
  final String? unit;

  /// Quy cách / thông số kỹ thuật.
  @override
  @JsonKey(name: 'Specifications')
  final String? specifications;

  /// Địa chỉ lưu kho (ô lưu trữ).
  @override
  @JsonKey(name: 'AddressBox')
  final String? addressBox;

  /// Ghi chú.
  @override
  @JsonKey(name: 'Note')
  final String? note;

  /// Id nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupID')
  final int? productGroupId;

  /// Mã nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupCode')
  final String? productGroupCode;

  /// Tên nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupName')
  final String? productGroupName;

  /// Số lượng tại vị trí đang tra cứu.
  @override
  @JsonKey(name: 'LocationQty')
  final double? locationQty;

  /// Số lượng tồn cuối.
  @override
  @JsonKey(name: 'TotalQuantityLast')
  final double? totalQuantityLast;

  /// Id bản ghi liên kết sản phẩm ↔ vị trí.
  @override
  @JsonKey(name: 'LinkID')
  final int? linkId;

  /// Id vị trí đang chứa sản phẩm (`0` / null = chưa gán vị trí).
  @override
  @JsonKey(name: 'LocationID')
  final int? locationId;

  /// Tên khu vực.
  @override
  @JsonKey(name: 'ZoneName')
  final String? zoneName;

  /// Tên kệ.
  @override
  @JsonKey(name: 'RackName')
  final String? rackName;

  /// Tên dãy.
  @override
  @JsonKey(name: 'AisleName')
  final String? aisleName;

  /// Tên tầng.
  @override
  @JsonKey(name: 'FloorName')
  final String? floorName;

  /// Tên hàng / pallet.
  @override
  @JsonKey(name: 'RowName')
  final String? rowName;

  /// Tên vị trí (bin).
  @override
  @JsonKey(name: 'BinName')
  final String? binName;

  /// Mã vị trí.
  @override
  @JsonKey(name: 'LocationCode')
  final String? locationCode;

  /// Tên vị trí.
  @override
  @JsonKey(name: 'LocationName')
  final String? locationName;

  /// Đường dẫn phân cấp dạng text.
  @override
  @JsonKey(name: 'FullPathText')
  final String? fullPathText;

  @override
  String toString() {
    return 'SaleProduct(inventoryId: $inventoryId, warehouseId: $warehouseId, warehouseCode: $warehouseCode, warehouseName: $warehouseName, productSaleId: $productSaleId, productCode: $productCode, productName: $productName, productNewCode: $productNewCode, qCode: $qCode, maker: $maker, firmName: $firmName, unit: $unit, specifications: $specifications, addressBox: $addressBox, note: $note, productGroupId: $productGroupId, productGroupCode: $productGroupCode, productGroupName: $productGroupName, locationQty: $locationQty, totalQuantityLast: $totalQuantityLast, linkId: $linkId, locationId: $locationId, zoneName: $zoneName, rackName: $rackName, aisleName: $aisleName, floorName: $floorName, rowName: $rowName, binName: $binName, locationCode: $locationCode, locationName: $locationName, fullPathText: $fullPathText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaleProductImpl &&
            (identical(other.inventoryId, inventoryId) ||
                other.inventoryId == inventoryId) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.warehouseCode, warehouseCode) ||
                other.warehouseCode == warehouseCode) &&
            (identical(other.warehouseName, warehouseName) ||
                other.warehouseName == warehouseName) &&
            (identical(other.productSaleId, productSaleId) ||
                other.productSaleId == productSaleId) &&
            (identical(other.productCode, productCode) ||
                other.productCode == productCode) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productNewCode, productNewCode) ||
                other.productNewCode == productNewCode) &&
            (identical(other.qCode, qCode) || other.qCode == qCode) &&
            (identical(other.maker, maker) || other.maker == maker) &&
            (identical(other.firmName, firmName) ||
                other.firmName == firmName) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.specifications, specifications) ||
                other.specifications == specifications) &&
            (identical(other.addressBox, addressBox) ||
                other.addressBox == addressBox) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.productGroupId, productGroupId) ||
                other.productGroupId == productGroupId) &&
            (identical(other.productGroupCode, productGroupCode) ||
                other.productGroupCode == productGroupCode) &&
            (identical(other.productGroupName, productGroupName) ||
                other.productGroupName == productGroupName) &&
            (identical(other.locationQty, locationQty) ||
                other.locationQty == locationQty) &&
            (identical(other.totalQuantityLast, totalQuantityLast) ||
                other.totalQuantityLast == totalQuantityLast) &&
            (identical(other.linkId, linkId) || other.linkId == linkId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.zoneName, zoneName) ||
                other.zoneName == zoneName) &&
            (identical(other.rackName, rackName) ||
                other.rackName == rackName) &&
            (identical(other.aisleName, aisleName) ||
                other.aisleName == aisleName) &&
            (identical(other.floorName, floorName) ||
                other.floorName == floorName) &&
            (identical(other.rowName, rowName) || other.rowName == rowName) &&
            (identical(other.binName, binName) || other.binName == binName) &&
            (identical(other.locationCode, locationCode) ||
                other.locationCode == locationCode) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.fullPathText, fullPathText) ||
                other.fullPathText == fullPathText));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        inventoryId,
        warehouseId,
        warehouseCode,
        warehouseName,
        productSaleId,
        productCode,
        productName,
        productNewCode,
        qCode,
        maker,
        firmName,
        unit,
        specifications,
        addressBox,
        note,
        productGroupId,
        productGroupCode,
        productGroupName,
        locationQty,
        totalQuantityLast,
        linkId,
        locationId,
        zoneName,
        rackName,
        aisleName,
        floorName,
        rowName,
        binName,
        locationCode,
        locationName,
        fullPathText
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SaleProductImplCopyWith<_$SaleProductImpl> get copyWith =>
      __$$SaleProductImplCopyWithImpl<_$SaleProductImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SaleProductImplToJson(
      this,
    );
  }
}

abstract class _SaleProduct implements SaleProduct {
  const factory _SaleProduct(
          {@JsonKey(name: 'InventoryID') final int? inventoryId,
          @JsonKey(name: 'WarehouseID') final int? warehouseId,
          @JsonKey(name: 'WarehouseCode') final String? warehouseCode,
          @JsonKey(name: 'WarehouseName') final String? warehouseName,
          @JsonKey(name: 'ProductSaleID') final int? productSaleId,
          @JsonKey(name: 'ProductCode') final String? productCode,
          @JsonKey(name: 'ProductName') final String? productName,
          @JsonKey(name: 'ProductNewCode') final String? productNewCode,
          @JsonKey(name: 'QCode') final String? qCode,
          @JsonKey(name: 'Maker') final String? maker,
          @JsonKey(name: 'FirmName') final String? firmName,
          @JsonKey(name: 'Unit') final String? unit,
          @JsonKey(name: 'Specifications') final String? specifications,
          @JsonKey(name: 'AddressBox') final String? addressBox,
          @JsonKey(name: 'Note') final String? note,
          @JsonKey(name: 'ProductGroupID') final int? productGroupId,
          @JsonKey(name: 'ProductGroupCode') final String? productGroupCode,
          @JsonKey(name: 'ProductGroupName') final String? productGroupName,
          @JsonKey(name: 'LocationQty') final double? locationQty,
          @JsonKey(name: 'TotalQuantityLast') final double? totalQuantityLast,
          @JsonKey(name: 'LinkID') final int? linkId,
          @JsonKey(name: 'LocationID') final int? locationId,
          @JsonKey(name: 'ZoneName') final String? zoneName,
          @JsonKey(name: 'RackName') final String? rackName,
          @JsonKey(name: 'AisleName') final String? aisleName,
          @JsonKey(name: 'FloorName') final String? floorName,
          @JsonKey(name: 'RowName') final String? rowName,
          @JsonKey(name: 'BinName') final String? binName,
          @JsonKey(name: 'LocationCode') final String? locationCode,
          @JsonKey(name: 'LocationName') final String? locationName,
          @JsonKey(name: 'FullPathText') final String? fullPathText}) =
      _$SaleProductImpl;

  factory _SaleProduct.fromJson(Map<String, dynamic> json) =
      _$SaleProductImpl.fromJson;

  @override

  /// Id bản ghi tồn kho.
  @JsonKey(name: 'InventoryID')
  int? get inventoryId;
  @override

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override

  /// Mã kho (vd. `HN`).
  @JsonKey(name: 'WarehouseCode')
  String? get warehouseCode;
  @override

  /// Tên kho (vd. `KHO HN`).
  @JsonKey(name: 'WarehouseName')
  String? get warehouseName;
  @override

  /// Id sản phẩm kho sale.
  @JsonKey(name: 'ProductSaleID')
  int? get productSaleId;
  @override

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode;
  @override

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName;
  @override

  /// Mã sản phẩm mới.
  @JsonKey(name: 'ProductNewCode')
  String? get productNewCode;
  @override

  /// Mã Q (nếu có).
  @JsonKey(name: 'QCode')
  String? get qCode;
  @override

  /// Nhà sản xuất.
  @JsonKey(name: 'Maker')
  String? get maker;
  @override

  /// Tên hãng / đơn vị sản xuất (fallback cho [maker]).
  @JsonKey(name: 'FirmName')
  String? get firmName;
  @override

  /// Đơn vị tính.
  @JsonKey(name: 'Unit')
  String? get unit;
  @override

  /// Quy cách / thông số kỹ thuật.
  @JsonKey(name: 'Specifications')
  String? get specifications;
  @override

  /// Địa chỉ lưu kho (ô lưu trữ).
  @JsonKey(name: 'AddressBox')
  String? get addressBox;
  @override

  /// Ghi chú.
  @JsonKey(name: 'Note')
  String? get note;
  @override

  /// Id nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId;
  @override

  /// Mã nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupCode')
  String? get productGroupCode;
  @override

  /// Tên nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName;
  @override

  /// Số lượng tại vị trí đang tra cứu.
  @JsonKey(name: 'LocationQty')
  double? get locationQty;
  @override

  /// Số lượng tồn cuối.
  @JsonKey(name: 'TotalQuantityLast')
  double? get totalQuantityLast;
  @override

  /// Id bản ghi liên kết sản phẩm ↔ vị trí.
  @JsonKey(name: 'LinkID')
  int? get linkId;
  @override

  /// Id vị trí đang chứa sản phẩm (`0` / null = chưa gán vị trí).
  @JsonKey(name: 'LocationID')
  int? get locationId;
  @override

  /// Tên khu vực.
  @JsonKey(name: 'ZoneName')
  String? get zoneName;
  @override

  /// Tên kệ.
  @JsonKey(name: 'RackName')
  String? get rackName;
  @override

  /// Tên dãy.
  @JsonKey(name: 'AisleName')
  String? get aisleName;
  @override

  /// Tên tầng.
  @JsonKey(name: 'FloorName')
  String? get floorName;
  @override

  /// Tên hàng / pallet.
  @JsonKey(name: 'RowName')
  String? get rowName;
  @override

  /// Tên vị trí (bin).
  @JsonKey(name: 'BinName')
  String? get binName;
  @override

  /// Mã vị trí.
  @JsonKey(name: 'LocationCode')
  String? get locationCode;
  @override

  /// Tên vị trí.
  @JsonKey(name: 'LocationName')
  String? get locationName;
  @override

  /// Đường dẫn phân cấp dạng text.
  @JsonKey(name: 'FullPathText')
  String? get fullPathText;
  @override
  @JsonKey(ignore: true)
  _$$SaleProductImplCopyWith<_$SaleProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SaleAssignInventory _$SaleAssignInventoryFromJson(Map<String, dynamic> json) {
  return _SaleAssignInventory.fromJson(json);
}

/// @nodoc
mixin _$SaleAssignInventory {
  /// Id bản ghi tồn kho.
  @JsonKey(name: 'InventoryID')
  int? get inventoryId => throw _privateConstructorUsedError;

  /// Id sản phẩm kho sale.
  @JsonKey(name: 'ProductSaleID')
  int? get productSaleId => throw _privateConstructorUsedError;

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  /// Mã kho (vd. `HN`).
  @JsonKey(name: 'WarehouseCode')
  String? get warehouseCode => throw _privateConstructorUsedError;

  /// Tên kho (vd. `KHO HN`).
  @JsonKey(name: 'WarehouseName')
  String? get warehouseName => throw _privateConstructorUsedError;

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode => throw _privateConstructorUsedError;

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName => throw _privateConstructorUsedError;

  /// Mã sản phẩm mới.
  @JsonKey(name: 'ProductNewCode')
  String? get productNewCode => throw _privateConstructorUsedError;

  /// Số lượng tồn cuối.
  @JsonKey(name: 'TotalQuantityLast')
  double? get totalQuantityLast => throw _privateConstructorUsedError;

  /// Địa chỉ lưu kho (ô lưu trữ).
  @JsonKey(name: 'AddressBox')
  String? get addressBox => throw _privateConstructorUsedError;

  /// Danh sách id vị trí đang chứa sản phẩm.
  @JsonKey(name: 'LocationIDs')
  List<int>? get locationIds => throw _privateConstructorUsedError;

  /// Id nhóm sản phẩm (vd. `13`).
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId => throw _privateConstructorUsedError;

  /// Tên nhóm sản phẩm (vd. `KHO DỰ ÁN`).
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SaleAssignInventoryCopyWith<SaleAssignInventory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SaleAssignInventoryCopyWith<$Res> {
  factory $SaleAssignInventoryCopyWith(
          SaleAssignInventory value, $Res Function(SaleAssignInventory) then) =
      _$SaleAssignInventoryCopyWithImpl<$Res, SaleAssignInventory>;
  @useResult
  $Res call(
      {@JsonKey(name: 'InventoryID') int? inventoryId,
      @JsonKey(name: 'ProductSaleID') int? productSaleId,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseCode') String? warehouseCode,
      @JsonKey(name: 'WarehouseName') String? warehouseName,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductNewCode') String? productNewCode,
      @JsonKey(name: 'TotalQuantityLast') double? totalQuantityLast,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'LocationIDs') List<int>? locationIds,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'ProductGroupName') String? productGroupName});
}

/// @nodoc
class _$SaleAssignInventoryCopyWithImpl<$Res, $Val extends SaleAssignInventory>
    implements $SaleAssignInventoryCopyWith<$Res> {
  _$SaleAssignInventoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inventoryId = freezed,
    Object? productSaleId = freezed,
    Object? warehouseId = freezed,
    Object? warehouseCode = freezed,
    Object? warehouseName = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productNewCode = freezed,
    Object? totalQuantityLast = freezed,
    Object? addressBox = freezed,
    Object? locationIds = freezed,
    Object? productGroupId = freezed,
    Object? productGroupName = freezed,
  }) {
    return _then(_value.copyWith(
      inventoryId: freezed == inventoryId
          ? _value.inventoryId
          : inventoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      productSaleId: freezed == productSaleId
          ? _value.productSaleId
          : productSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseCode: freezed == warehouseCode
          ? _value.warehouseCode
          : warehouseCode // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseName: freezed == warehouseName
          ? _value.warehouseName
          : warehouseName // ignore: cast_nullable_to_non_nullable
              as String?,
      productCode: freezed == productCode
          ? _value.productCode
          : productCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      productNewCode: freezed == productNewCode
          ? _value.productNewCode
          : productNewCode // ignore: cast_nullable_to_non_nullable
              as String?,
      totalQuantityLast: freezed == totalQuantityLast
          ? _value.totalQuantityLast
          : totalQuantityLast // ignore: cast_nullable_to_non_nullable
              as double?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      locationIds: freezed == locationIds
          ? _value.locationIds
          : locationIds // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SaleAssignInventoryImplCopyWith<$Res>
    implements $SaleAssignInventoryCopyWith<$Res> {
  factory _$$SaleAssignInventoryImplCopyWith(_$SaleAssignInventoryImpl value,
          $Res Function(_$SaleAssignInventoryImpl) then) =
      __$$SaleAssignInventoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'InventoryID') int? inventoryId,
      @JsonKey(name: 'ProductSaleID') int? productSaleId,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseCode') String? warehouseCode,
      @JsonKey(name: 'WarehouseName') String? warehouseName,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductNewCode') String? productNewCode,
      @JsonKey(name: 'TotalQuantityLast') double? totalQuantityLast,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'LocationIDs') List<int>? locationIds,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'ProductGroupName') String? productGroupName});
}

/// @nodoc
class __$$SaleAssignInventoryImplCopyWithImpl<$Res>
    extends _$SaleAssignInventoryCopyWithImpl<$Res, _$SaleAssignInventoryImpl>
    implements _$$SaleAssignInventoryImplCopyWith<$Res> {
  __$$SaleAssignInventoryImplCopyWithImpl(_$SaleAssignInventoryImpl _value,
      $Res Function(_$SaleAssignInventoryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inventoryId = freezed,
    Object? productSaleId = freezed,
    Object? warehouseId = freezed,
    Object? warehouseCode = freezed,
    Object? warehouseName = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productNewCode = freezed,
    Object? totalQuantityLast = freezed,
    Object? addressBox = freezed,
    Object? locationIds = freezed,
    Object? productGroupId = freezed,
    Object? productGroupName = freezed,
  }) {
    return _then(_$SaleAssignInventoryImpl(
      inventoryId: freezed == inventoryId
          ? _value.inventoryId
          : inventoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      productSaleId: freezed == productSaleId
          ? _value.productSaleId
          : productSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseCode: freezed == warehouseCode
          ? _value.warehouseCode
          : warehouseCode // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseName: freezed == warehouseName
          ? _value.warehouseName
          : warehouseName // ignore: cast_nullable_to_non_nullable
              as String?,
      productCode: freezed == productCode
          ? _value.productCode
          : productCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      productNewCode: freezed == productNewCode
          ? _value.productNewCode
          : productNewCode // ignore: cast_nullable_to_non_nullable
              as String?,
      totalQuantityLast: freezed == totalQuantityLast
          ? _value.totalQuantityLast
          : totalQuantityLast // ignore: cast_nullable_to_non_nullable
              as double?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      locationIds: freezed == locationIds
          ? _value._locationIds
          : locationIds // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SaleAssignInventoryImpl implements _SaleAssignInventory {
  const _$SaleAssignInventoryImpl(
      {@JsonKey(name: 'InventoryID') this.inventoryId,
      @JsonKey(name: 'ProductSaleID') this.productSaleId,
      @JsonKey(name: 'WarehouseID') this.warehouseId,
      @JsonKey(name: 'WarehouseCode') this.warehouseCode,
      @JsonKey(name: 'WarehouseName') this.warehouseName,
      @JsonKey(name: 'ProductCode') this.productCode,
      @JsonKey(name: 'ProductName') this.productName,
      @JsonKey(name: 'ProductNewCode') this.productNewCode,
      @JsonKey(name: 'TotalQuantityLast') this.totalQuantityLast,
      @JsonKey(name: 'AddressBox') this.addressBox,
      @JsonKey(name: 'LocationIDs') final List<int>? locationIds,
      @JsonKey(name: 'ProductGroupID') this.productGroupId,
      @JsonKey(name: 'ProductGroupName') this.productGroupName})
      : _locationIds = locationIds;

  factory _$SaleAssignInventoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SaleAssignInventoryImplFromJson(json);

  /// Id bản ghi tồn kho.
  @override
  @JsonKey(name: 'InventoryID')
  final int? inventoryId;

  /// Id sản phẩm kho sale.
  @override
  @JsonKey(name: 'ProductSaleID')
  final int? productSaleId;

  /// Id kho.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  /// Mã kho (vd. `HN`).
  @override
  @JsonKey(name: 'WarehouseCode')
  final String? warehouseCode;

  /// Tên kho (vd. `KHO HN`).
  @override
  @JsonKey(name: 'WarehouseName')
  final String? warehouseName;

  /// Mã sản phẩm.
  @override
  @JsonKey(name: 'ProductCode')
  final String? productCode;

  /// Tên sản phẩm.
  @override
  @JsonKey(name: 'ProductName')
  final String? productName;

  /// Mã sản phẩm mới.
  @override
  @JsonKey(name: 'ProductNewCode')
  final String? productNewCode;

  /// Số lượng tồn cuối.
  @override
  @JsonKey(name: 'TotalQuantityLast')
  final double? totalQuantityLast;

  /// Địa chỉ lưu kho (ô lưu trữ).
  @override
  @JsonKey(name: 'AddressBox')
  final String? addressBox;

  /// Danh sách id vị trí đang chứa sản phẩm.
  final List<int>? _locationIds;

  /// Danh sách id vị trí đang chứa sản phẩm.
  @override
  @JsonKey(name: 'LocationIDs')
  List<int>? get locationIds {
    final value = _locationIds;
    if (value == null) return null;
    if (_locationIds is EqualUnmodifiableListView) return _locationIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Id nhóm sản phẩm (vd. `13`).
  @override
  @JsonKey(name: 'ProductGroupID')
  final int? productGroupId;

  /// Tên nhóm sản phẩm (vd. `KHO DỰ ÁN`).
  @override
  @JsonKey(name: 'ProductGroupName')
  final String? productGroupName;

  @override
  String toString() {
    return 'SaleAssignInventory(inventoryId: $inventoryId, productSaleId: $productSaleId, warehouseId: $warehouseId, warehouseCode: $warehouseCode, warehouseName: $warehouseName, productCode: $productCode, productName: $productName, productNewCode: $productNewCode, totalQuantityLast: $totalQuantityLast, addressBox: $addressBox, locationIds: $locationIds, productGroupId: $productGroupId, productGroupName: $productGroupName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaleAssignInventoryImpl &&
            (identical(other.inventoryId, inventoryId) ||
                other.inventoryId == inventoryId) &&
            (identical(other.productSaleId, productSaleId) ||
                other.productSaleId == productSaleId) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.warehouseCode, warehouseCode) ||
                other.warehouseCode == warehouseCode) &&
            (identical(other.warehouseName, warehouseName) ||
                other.warehouseName == warehouseName) &&
            (identical(other.productCode, productCode) ||
                other.productCode == productCode) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productNewCode, productNewCode) ||
                other.productNewCode == productNewCode) &&
            (identical(other.totalQuantityLast, totalQuantityLast) ||
                other.totalQuantityLast == totalQuantityLast) &&
            (identical(other.addressBox, addressBox) ||
                other.addressBox == addressBox) &&
            const DeepCollectionEquality()
                .equals(other._locationIds, _locationIds) &&
            (identical(other.productGroupId, productGroupId) ||
                other.productGroupId == productGroupId) &&
            (identical(other.productGroupName, productGroupName) ||
                other.productGroupName == productGroupName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      inventoryId,
      productSaleId,
      warehouseId,
      warehouseCode,
      warehouseName,
      productCode,
      productName,
      productNewCode,
      totalQuantityLast,
      addressBox,
      const DeepCollectionEquality().hash(_locationIds),
      productGroupId,
      productGroupName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SaleAssignInventoryImplCopyWith<_$SaleAssignInventoryImpl> get copyWith =>
      __$$SaleAssignInventoryImplCopyWithImpl<_$SaleAssignInventoryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SaleAssignInventoryImplToJson(
      this,
    );
  }
}

abstract class _SaleAssignInventory implements SaleAssignInventory {
  const factory _SaleAssignInventory(
          {@JsonKey(name: 'InventoryID') final int? inventoryId,
          @JsonKey(name: 'ProductSaleID') final int? productSaleId,
          @JsonKey(name: 'WarehouseID') final int? warehouseId,
          @JsonKey(name: 'WarehouseCode') final String? warehouseCode,
          @JsonKey(name: 'WarehouseName') final String? warehouseName,
          @JsonKey(name: 'ProductCode') final String? productCode,
          @JsonKey(name: 'ProductName') final String? productName,
          @JsonKey(name: 'ProductNewCode') final String? productNewCode,
          @JsonKey(name: 'TotalQuantityLast') final double? totalQuantityLast,
          @JsonKey(name: 'AddressBox') final String? addressBox,
          @JsonKey(name: 'LocationIDs') final List<int>? locationIds,
          @JsonKey(name: 'ProductGroupID') final int? productGroupId,
          @JsonKey(name: 'ProductGroupName') final String? productGroupName}) =
      _$SaleAssignInventoryImpl;

  factory _SaleAssignInventory.fromJson(Map<String, dynamic> json) =
      _$SaleAssignInventoryImpl.fromJson;

  @override

  /// Id bản ghi tồn kho.
  @JsonKey(name: 'InventoryID')
  int? get inventoryId;
  @override

  /// Id sản phẩm kho sale.
  @JsonKey(name: 'ProductSaleID')
  int? get productSaleId;
  @override

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override

  /// Mã kho (vd. `HN`).
  @JsonKey(name: 'WarehouseCode')
  String? get warehouseCode;
  @override

  /// Tên kho (vd. `KHO HN`).
  @JsonKey(name: 'WarehouseName')
  String? get warehouseName;
  @override

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode;
  @override

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName;
  @override

  /// Mã sản phẩm mới.
  @JsonKey(name: 'ProductNewCode')
  String? get productNewCode;
  @override

  /// Số lượng tồn cuối.
  @JsonKey(name: 'TotalQuantityLast')
  double? get totalQuantityLast;
  @override

  /// Địa chỉ lưu kho (ô lưu trữ).
  @JsonKey(name: 'AddressBox')
  String? get addressBox;
  @override

  /// Danh sách id vị trí đang chứa sản phẩm.
  @JsonKey(name: 'LocationIDs')
  List<int>? get locationIds;
  @override

  /// Id nhóm sản phẩm (vd. `13`).
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId;
  @override

  /// Tên nhóm sản phẩm (vd. `KHO DỰ ÁN`).
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName;
  @override
  @JsonKey(ignore: true)
  _$$SaleAssignInventoryImplCopyWith<_$SaleAssignInventoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SaleAssignProductLocationsRequest _$SaleAssignProductLocationsRequestFromJson(
    Map<String, dynamic> json) {
  return _SaleAssignProductLocationsRequest.fromJson(json);
}

/// @nodoc
mixin _$SaleAssignProductLocationsRequest {
  /// Id kho.
  @JsonKey(name: 'warehouseID')
  int get warehouseId => throw _privateConstructorUsedError;

  /// Danh sách id bản ghi tồn cần chuyển.
  @JsonKey(name: 'inventoryIDs')
  List<int> get inventoryIds => throw _privateConstructorUsedError;

  /// Danh sách id sản phẩm kho sale cần chuyển (nếu chuyển theo sản phẩm).
  @JsonKey(name: 'productSaleIDs')
  List<int> get productSaleIds => throw _privateConstructorUsedError;

  /// Danh sách id vị trí đích.
  @JsonKey(name: 'locationIDs')
  List<int> get locationIds => throw _privateConstructorUsedError;

  /// Thay thế các vị trí hiện tại của sản phẩm hay không.
  @JsonKey(name: 'replaceExisting')
  bool get replaceExisting => throw _privateConstructorUsedError;

  /// Tồn đầu kỳ phân bổ theo từng cặp (sản phẩm, vị trí) — MD mục 4.6.
  ///
  /// Chỉ gửi khi có dữ liệu (1 vị trí: toàn bộ tồn; nhiều vị trí: phân bổ
  /// chi tiết) để tương thích ngược khi server bản cũ chưa hỗ trợ.
  @JsonKey(name: 'locationQuantities', includeIfNull: false)
  List<SaleAssignLocationQuantity>? get locationQuantities =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SaleAssignProductLocationsRequestCopyWith<SaleAssignProductLocationsRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SaleAssignProductLocationsRequestCopyWith<$Res> {
  factory $SaleAssignProductLocationsRequestCopyWith(
          SaleAssignProductLocationsRequest value,
          $Res Function(SaleAssignProductLocationsRequest) then) =
      _$SaleAssignProductLocationsRequestCopyWithImpl<$Res,
          SaleAssignProductLocationsRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'warehouseID') int warehouseId,
      @JsonKey(name: 'inventoryIDs') List<int> inventoryIds,
      @JsonKey(name: 'productSaleIDs') List<int> productSaleIds,
      @JsonKey(name: 'locationIDs') List<int> locationIds,
      @JsonKey(name: 'replaceExisting') bool replaceExisting,
      @JsonKey(name: 'locationQuantities', includeIfNull: false)
      List<SaleAssignLocationQuantity>? locationQuantities});
}

/// @nodoc
class _$SaleAssignProductLocationsRequestCopyWithImpl<$Res,
        $Val extends SaleAssignProductLocationsRequest>
    implements $SaleAssignProductLocationsRequestCopyWith<$Res> {
  _$SaleAssignProductLocationsRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? warehouseId = null,
    Object? inventoryIds = null,
    Object? productSaleIds = null,
    Object? locationIds = null,
    Object? replaceExisting = null,
    Object? locationQuantities = freezed,
  }) {
    return _then(_value.copyWith(
      warehouseId: null == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int,
      inventoryIds: null == inventoryIds
          ? _value.inventoryIds
          : inventoryIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
      productSaleIds: null == productSaleIds
          ? _value.productSaleIds
          : productSaleIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
      locationIds: null == locationIds
          ? _value.locationIds
          : locationIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
      replaceExisting: null == replaceExisting
          ? _value.replaceExisting
          : replaceExisting // ignore: cast_nullable_to_non_nullable
              as bool,
      locationQuantities: freezed == locationQuantities
          ? _value.locationQuantities
          : locationQuantities // ignore: cast_nullable_to_non_nullable
              as List<SaleAssignLocationQuantity>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SaleAssignProductLocationsRequestImplCopyWith<$Res>
    implements $SaleAssignProductLocationsRequestCopyWith<$Res> {
  factory _$$SaleAssignProductLocationsRequestImplCopyWith(
          _$SaleAssignProductLocationsRequestImpl value,
          $Res Function(_$SaleAssignProductLocationsRequestImpl) then) =
      __$$SaleAssignProductLocationsRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'warehouseID') int warehouseId,
      @JsonKey(name: 'inventoryIDs') List<int> inventoryIds,
      @JsonKey(name: 'productSaleIDs') List<int> productSaleIds,
      @JsonKey(name: 'locationIDs') List<int> locationIds,
      @JsonKey(name: 'replaceExisting') bool replaceExisting,
      @JsonKey(name: 'locationQuantities', includeIfNull: false)
      List<SaleAssignLocationQuantity>? locationQuantities});
}

/// @nodoc
class __$$SaleAssignProductLocationsRequestImplCopyWithImpl<$Res>
    extends _$SaleAssignProductLocationsRequestCopyWithImpl<$Res,
        _$SaleAssignProductLocationsRequestImpl>
    implements _$$SaleAssignProductLocationsRequestImplCopyWith<$Res> {
  __$$SaleAssignProductLocationsRequestImplCopyWithImpl(
      _$SaleAssignProductLocationsRequestImpl _value,
      $Res Function(_$SaleAssignProductLocationsRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? warehouseId = null,
    Object? inventoryIds = null,
    Object? productSaleIds = null,
    Object? locationIds = null,
    Object? replaceExisting = null,
    Object? locationQuantities = freezed,
  }) {
    return _then(_$SaleAssignProductLocationsRequestImpl(
      warehouseId: null == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int,
      inventoryIds: null == inventoryIds
          ? _value._inventoryIds
          : inventoryIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
      productSaleIds: null == productSaleIds
          ? _value._productSaleIds
          : productSaleIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
      locationIds: null == locationIds
          ? _value._locationIds
          : locationIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
      replaceExisting: null == replaceExisting
          ? _value.replaceExisting
          : replaceExisting // ignore: cast_nullable_to_non_nullable
              as bool,
      locationQuantities: freezed == locationQuantities
          ? _value._locationQuantities
          : locationQuantities // ignore: cast_nullable_to_non_nullable
              as List<SaleAssignLocationQuantity>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SaleAssignProductLocationsRequestImpl
    implements _SaleAssignProductLocationsRequest {
  const _$SaleAssignProductLocationsRequestImpl(
      {@JsonKey(name: 'warehouseID') required this.warehouseId,
      @JsonKey(name: 'inventoryIDs') required final List<int> inventoryIds,
      @JsonKey(name: 'productSaleIDs') required final List<int> productSaleIds,
      @JsonKey(name: 'locationIDs') required final List<int> locationIds,
      @JsonKey(name: 'replaceExisting') required this.replaceExisting,
      @JsonKey(name: 'locationQuantities', includeIfNull: false)
      final List<SaleAssignLocationQuantity>? locationQuantities})
      : _inventoryIds = inventoryIds,
        _productSaleIds = productSaleIds,
        _locationIds = locationIds,
        _locationQuantities = locationQuantities;

  factory _$SaleAssignProductLocationsRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SaleAssignProductLocationsRequestImplFromJson(json);

  /// Id kho.
  @override
  @JsonKey(name: 'warehouseID')
  final int warehouseId;

  /// Danh sách id bản ghi tồn cần chuyển.
  final List<int> _inventoryIds;

  /// Danh sách id bản ghi tồn cần chuyển.
  @override
  @JsonKey(name: 'inventoryIDs')
  List<int> get inventoryIds {
    if (_inventoryIds is EqualUnmodifiableListView) return _inventoryIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_inventoryIds);
  }

  /// Danh sách id sản phẩm kho sale cần chuyển (nếu chuyển theo sản phẩm).
  final List<int> _productSaleIds;

  /// Danh sách id sản phẩm kho sale cần chuyển (nếu chuyển theo sản phẩm).
  @override
  @JsonKey(name: 'productSaleIDs')
  List<int> get productSaleIds {
    if (_productSaleIds is EqualUnmodifiableListView) return _productSaleIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_productSaleIds);
  }

  /// Danh sách id vị trí đích.
  final List<int> _locationIds;

  /// Danh sách id vị trí đích.
  @override
  @JsonKey(name: 'locationIDs')
  List<int> get locationIds {
    if (_locationIds is EqualUnmodifiableListView) return _locationIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_locationIds);
  }

  /// Thay thế các vị trí hiện tại của sản phẩm hay không.
  @override
  @JsonKey(name: 'replaceExisting')
  final bool replaceExisting;

  /// Tồn đầu kỳ phân bổ theo từng cặp (sản phẩm, vị trí) — MD mục 4.6.
  ///
  /// Chỉ gửi khi có dữ liệu (1 vị trí: toàn bộ tồn; nhiều vị trí: phân bổ
  /// chi tiết) để tương thích ngược khi server bản cũ chưa hỗ trợ.
  final List<SaleAssignLocationQuantity>? _locationQuantities;

  /// Tồn đầu kỳ phân bổ theo từng cặp (sản phẩm, vị trí) — MD mục 4.6.
  ///
  /// Chỉ gửi khi có dữ liệu (1 vị trí: toàn bộ tồn; nhiều vị trí: phân bổ
  /// chi tiết) để tương thích ngược khi server bản cũ chưa hỗ trợ.
  @override
  @JsonKey(name: 'locationQuantities', includeIfNull: false)
  List<SaleAssignLocationQuantity>? get locationQuantities {
    final value = _locationQuantities;
    if (value == null) return null;
    if (_locationQuantities is EqualUnmodifiableListView)
      return _locationQuantities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'SaleAssignProductLocationsRequest(warehouseId: $warehouseId, inventoryIds: $inventoryIds, productSaleIds: $productSaleIds, locationIds: $locationIds, replaceExisting: $replaceExisting, locationQuantities: $locationQuantities)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaleAssignProductLocationsRequestImpl &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            const DeepCollectionEquality()
                .equals(other._inventoryIds, _inventoryIds) &&
            const DeepCollectionEquality()
                .equals(other._productSaleIds, _productSaleIds) &&
            const DeepCollectionEquality()
                .equals(other._locationIds, _locationIds) &&
            (identical(other.replaceExisting, replaceExisting) ||
                other.replaceExisting == replaceExisting) &&
            const DeepCollectionEquality()
                .equals(other._locationQuantities, _locationQuantities));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      warehouseId,
      const DeepCollectionEquality().hash(_inventoryIds),
      const DeepCollectionEquality().hash(_productSaleIds),
      const DeepCollectionEquality().hash(_locationIds),
      replaceExisting,
      const DeepCollectionEquality().hash(_locationQuantities));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SaleAssignProductLocationsRequestImplCopyWith<
          _$SaleAssignProductLocationsRequestImpl>
      get copyWith => __$$SaleAssignProductLocationsRequestImplCopyWithImpl<
          _$SaleAssignProductLocationsRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SaleAssignProductLocationsRequestImplToJson(
      this,
    );
  }
}

abstract class _SaleAssignProductLocationsRequest
    implements SaleAssignProductLocationsRequest {
  const factory _SaleAssignProductLocationsRequest(
      {@JsonKey(name: 'warehouseID') required final int warehouseId,
      @JsonKey(name: 'inventoryIDs') required final List<int> inventoryIds,
      @JsonKey(name: 'productSaleIDs') required final List<int> productSaleIds,
      @JsonKey(name: 'locationIDs') required final List<int> locationIds,
      @JsonKey(name: 'replaceExisting') required final bool replaceExisting,
      @JsonKey(name: 'locationQuantities', includeIfNull: false)
      final List<SaleAssignLocationQuantity>?
          locationQuantities}) = _$SaleAssignProductLocationsRequestImpl;

  factory _SaleAssignProductLocationsRequest.fromJson(
          Map<String, dynamic> json) =
      _$SaleAssignProductLocationsRequestImpl.fromJson;

  @override

  /// Id kho.
  @JsonKey(name: 'warehouseID')
  int get warehouseId;
  @override

  /// Danh sách id bản ghi tồn cần chuyển.
  @JsonKey(name: 'inventoryIDs')
  List<int> get inventoryIds;
  @override

  /// Danh sách id sản phẩm kho sale cần chuyển (nếu chuyển theo sản phẩm).
  @JsonKey(name: 'productSaleIDs')
  List<int> get productSaleIds;
  @override

  /// Danh sách id vị trí đích.
  @JsonKey(name: 'locationIDs')
  List<int> get locationIds;
  @override

  /// Thay thế các vị trí hiện tại của sản phẩm hay không.
  @JsonKey(name: 'replaceExisting')
  bool get replaceExisting;
  @override

  /// Tồn đầu kỳ phân bổ theo từng cặp (sản phẩm, vị trí) — MD mục 4.6.
  ///
  /// Chỉ gửi khi có dữ liệu (1 vị trí: toàn bộ tồn; nhiều vị trí: phân bổ
  /// chi tiết) để tương thích ngược khi server bản cũ chưa hỗ trợ.
  @JsonKey(name: 'locationQuantities', includeIfNull: false)
  List<SaleAssignLocationQuantity>? get locationQuantities;
  @override
  @JsonKey(ignore: true)
  _$$SaleAssignProductLocationsRequestImplCopyWith<
          _$SaleAssignProductLocationsRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SaleAssignLocationQuantity _$SaleAssignLocationQuantityFromJson(
    Map<String, dynamic> json) {
  return _SaleAssignLocationQuantity.fromJson(json);
}

/// @nodoc
mixin _$SaleAssignLocationQuantity {
  /// Id bản ghi tồn kho (`Inventory.ID`).
  @JsonKey(name: 'inventoryID')
  int? get inventoryId => throw _privateConstructorUsedError;

  /// Id sản phẩm (`ProductSale.ID`).
  @JsonKey(name: 'productSaleID')
  int? get productSaleId => throw _privateConstructorUsedError;

  /// Id vị trí (`SaleWarehouseLocation.ID`).
  @JsonKey(name: 'locationID')
  int get locationId => throw _privateConstructorUsedError;

  /// Số lượng đầu kỳ tại vị trí (`>= 0`).
  @JsonKey(name: 'quantity')
  double get quantity => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SaleAssignLocationQuantityCopyWith<SaleAssignLocationQuantity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SaleAssignLocationQuantityCopyWith<$Res> {
  factory $SaleAssignLocationQuantityCopyWith(SaleAssignLocationQuantity value,
          $Res Function(SaleAssignLocationQuantity) then) =
      _$SaleAssignLocationQuantityCopyWithImpl<$Res,
          SaleAssignLocationQuantity>;
  @useResult
  $Res call(
      {@JsonKey(name: 'inventoryID') int? inventoryId,
      @JsonKey(name: 'productSaleID') int? productSaleId,
      @JsonKey(name: 'locationID') int locationId,
      @JsonKey(name: 'quantity') double quantity});
}

/// @nodoc
class _$SaleAssignLocationQuantityCopyWithImpl<$Res,
        $Val extends SaleAssignLocationQuantity>
    implements $SaleAssignLocationQuantityCopyWith<$Res> {
  _$SaleAssignLocationQuantityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inventoryId = freezed,
    Object? productSaleId = freezed,
    Object? locationId = null,
    Object? quantity = null,
  }) {
    return _then(_value.copyWith(
      inventoryId: freezed == inventoryId
          ? _value.inventoryId
          : inventoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      productSaleId: freezed == productSaleId
          ? _value.productSaleId
          : productSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationId: null == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SaleAssignLocationQuantityImplCopyWith<$Res>
    implements $SaleAssignLocationQuantityCopyWith<$Res> {
  factory _$$SaleAssignLocationQuantityImplCopyWith(
          _$SaleAssignLocationQuantityImpl value,
          $Res Function(_$SaleAssignLocationQuantityImpl) then) =
      __$$SaleAssignLocationQuantityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'inventoryID') int? inventoryId,
      @JsonKey(name: 'productSaleID') int? productSaleId,
      @JsonKey(name: 'locationID') int locationId,
      @JsonKey(name: 'quantity') double quantity});
}

/// @nodoc
class __$$SaleAssignLocationQuantityImplCopyWithImpl<$Res>
    extends _$SaleAssignLocationQuantityCopyWithImpl<$Res,
        _$SaleAssignLocationQuantityImpl>
    implements _$$SaleAssignLocationQuantityImplCopyWith<$Res> {
  __$$SaleAssignLocationQuantityImplCopyWithImpl(
      _$SaleAssignLocationQuantityImpl _value,
      $Res Function(_$SaleAssignLocationQuantityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inventoryId = freezed,
    Object? productSaleId = freezed,
    Object? locationId = null,
    Object? quantity = null,
  }) {
    return _then(_$SaleAssignLocationQuantityImpl(
      inventoryId: freezed == inventoryId
          ? _value.inventoryId
          : inventoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      productSaleId: freezed == productSaleId
          ? _value.productSaleId
          : productSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationId: null == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SaleAssignLocationQuantityImpl implements _SaleAssignLocationQuantity {
  const _$SaleAssignLocationQuantityImpl(
      {@JsonKey(name: 'inventoryID') this.inventoryId,
      @JsonKey(name: 'productSaleID') this.productSaleId,
      @JsonKey(name: 'locationID') required this.locationId,
      @JsonKey(name: 'quantity') required this.quantity});

  factory _$SaleAssignLocationQuantityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SaleAssignLocationQuantityImplFromJson(json);

  /// Id bản ghi tồn kho (`Inventory.ID`).
  @override
  @JsonKey(name: 'inventoryID')
  final int? inventoryId;

  /// Id sản phẩm (`ProductSale.ID`).
  @override
  @JsonKey(name: 'productSaleID')
  final int? productSaleId;

  /// Id vị trí (`SaleWarehouseLocation.ID`).
  @override
  @JsonKey(name: 'locationID')
  final int locationId;

  /// Số lượng đầu kỳ tại vị trí (`>= 0`).
  @override
  @JsonKey(name: 'quantity')
  final double quantity;

  @override
  String toString() {
    return 'SaleAssignLocationQuantity(inventoryId: $inventoryId, productSaleId: $productSaleId, locationId: $locationId, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaleAssignLocationQuantityImpl &&
            (identical(other.inventoryId, inventoryId) ||
                other.inventoryId == inventoryId) &&
            (identical(other.productSaleId, productSaleId) ||
                other.productSaleId == productSaleId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, inventoryId, productSaleId, locationId, quantity);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SaleAssignLocationQuantityImplCopyWith<_$SaleAssignLocationQuantityImpl>
      get copyWith => __$$SaleAssignLocationQuantityImplCopyWithImpl<
          _$SaleAssignLocationQuantityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SaleAssignLocationQuantityImplToJson(
      this,
    );
  }
}

abstract class _SaleAssignLocationQuantity
    implements SaleAssignLocationQuantity {
  const factory _SaleAssignLocationQuantity(
          {@JsonKey(name: 'inventoryID') final int? inventoryId,
          @JsonKey(name: 'productSaleID') final int? productSaleId,
          @JsonKey(name: 'locationID') required final int locationId,
          @JsonKey(name: 'quantity') required final double quantity}) =
      _$SaleAssignLocationQuantityImpl;

  factory _SaleAssignLocationQuantity.fromJson(Map<String, dynamic> json) =
      _$SaleAssignLocationQuantityImpl.fromJson;

  @override

  /// Id bản ghi tồn kho (`Inventory.ID`).
  @JsonKey(name: 'inventoryID')
  int? get inventoryId;
  @override

  /// Id sản phẩm (`ProductSale.ID`).
  @JsonKey(name: 'productSaleID')
  int? get productSaleId;
  @override

  /// Id vị trí (`SaleWarehouseLocation.ID`).
  @JsonKey(name: 'locationID')
  int get locationId;
  @override

  /// Số lượng đầu kỳ tại vị trí (`>= 0`).
  @JsonKey(name: 'quantity')
  double get quantity;
  @override
  @JsonKey(ignore: true)
  _$$SaleAssignLocationQuantityImplCopyWith<_$SaleAssignLocationQuantityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SaleProductLocation _$SaleProductLocationFromJson(Map<String, dynamic> json) {
  return _SaleProductLocation.fromJson(json);
}

/// @nodoc
mixin _$SaleProductLocation {
  /// Id liên kết sản phẩm ↔ vị trí.
  @JsonKey(name: 'LinkID')
  int? get linkId => throw _privateConstructorUsedError;

  /// Id vị trí.
  @JsonKey(name: 'LocationID')
  int? get locationId => throw _privateConstructorUsedError;

  /// Mã vị trí đầy đủ (vd. `HN.D.D1.K1.T1.K1-T1.1`).
  @JsonKey(name: 'LocationCode')
  String? get locationCode => throw _privateConstructorUsedError;

  /// Tên vị trí ngắn gọn.
  @JsonKey(name: 'LocationName')
  String? get locationName => throw _privateConstructorUsedError;

  /// Đường dẫn đầy đủ.
  @JsonKey(name: 'FullPathText')
  String? get fullPathText => throw _privateConstructorUsedError;

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  /// Id bản ghi tồn (nếu server trả).
  @JsonKey(name: 'InventoryID')
  int? get inventoryId => throw _privateConstructorUsedError;

  /// Id sản phẩm (nếu server trả).
  @JsonKey(name: 'ProductSaleID')
  int? get productSaleId => throw _privateConstructorUsedError;

  /// Vị trí chính của sản phẩm.
  @JsonKey(name: 'IsPrimary')
  bool? get isPrimary => throw _privateConstructorUsedError;

  /// Tồn hiện tại tại vị trí này (sổ cái theo vị trí).
  @JsonKey(name: 'LocationQty')
  double? get locationQty => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SaleProductLocationCopyWith<SaleProductLocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SaleProductLocationCopyWith<$Res> {
  factory $SaleProductLocationCopyWith(
          SaleProductLocation value, $Res Function(SaleProductLocation) then) =
      _$SaleProductLocationCopyWithImpl<$Res, SaleProductLocation>;
  @useResult
  $Res call(
      {@JsonKey(name: 'LinkID') int? linkId,
      @JsonKey(name: 'LocationID') int? locationId,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'FullPathText') String? fullPathText,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'InventoryID') int? inventoryId,
      @JsonKey(name: 'ProductSaleID') int? productSaleId,
      @JsonKey(name: 'IsPrimary') bool? isPrimary,
      @JsonKey(name: 'LocationQty') double? locationQty});
}

/// @nodoc
class _$SaleProductLocationCopyWithImpl<$Res, $Val extends SaleProductLocation>
    implements $SaleProductLocationCopyWith<$Res> {
  _$SaleProductLocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? linkId = freezed,
    Object? locationId = freezed,
    Object? locationCode = freezed,
    Object? locationName = freezed,
    Object? fullPathText = freezed,
    Object? warehouseId = freezed,
    Object? inventoryId = freezed,
    Object? productSaleId = freezed,
    Object? isPrimary = freezed,
    Object? locationQty = freezed,
  }) {
    return _then(_value.copyWith(
      linkId: freezed == linkId
          ? _value.linkId
          : linkId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      fullPathText: freezed == fullPathText
          ? _value.fullPathText
          : fullPathText // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      inventoryId: freezed == inventoryId
          ? _value.inventoryId
          : inventoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      productSaleId: freezed == productSaleId
          ? _value.productSaleId
          : productSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      isPrimary: freezed == isPrimary
          ? _value.isPrimary
          : isPrimary // ignore: cast_nullable_to_non_nullable
              as bool?,
      locationQty: freezed == locationQty
          ? _value.locationQty
          : locationQty // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SaleProductLocationImplCopyWith<$Res>
    implements $SaleProductLocationCopyWith<$Res> {
  factory _$$SaleProductLocationImplCopyWith(_$SaleProductLocationImpl value,
          $Res Function(_$SaleProductLocationImpl) then) =
      __$$SaleProductLocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'LinkID') int? linkId,
      @JsonKey(name: 'LocationID') int? locationId,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'FullPathText') String? fullPathText,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'InventoryID') int? inventoryId,
      @JsonKey(name: 'ProductSaleID') int? productSaleId,
      @JsonKey(name: 'IsPrimary') bool? isPrimary,
      @JsonKey(name: 'LocationQty') double? locationQty});
}

/// @nodoc
class __$$SaleProductLocationImplCopyWithImpl<$Res>
    extends _$SaleProductLocationCopyWithImpl<$Res, _$SaleProductLocationImpl>
    implements _$$SaleProductLocationImplCopyWith<$Res> {
  __$$SaleProductLocationImplCopyWithImpl(_$SaleProductLocationImpl _value,
      $Res Function(_$SaleProductLocationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? linkId = freezed,
    Object? locationId = freezed,
    Object? locationCode = freezed,
    Object? locationName = freezed,
    Object? fullPathText = freezed,
    Object? warehouseId = freezed,
    Object? inventoryId = freezed,
    Object? productSaleId = freezed,
    Object? isPrimary = freezed,
    Object? locationQty = freezed,
  }) {
    return _then(_$SaleProductLocationImpl(
      linkId: freezed == linkId
          ? _value.linkId
          : linkId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      fullPathText: freezed == fullPathText
          ? _value.fullPathText
          : fullPathText // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      inventoryId: freezed == inventoryId
          ? _value.inventoryId
          : inventoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      productSaleId: freezed == productSaleId
          ? _value.productSaleId
          : productSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      isPrimary: freezed == isPrimary
          ? _value.isPrimary
          : isPrimary // ignore: cast_nullable_to_non_nullable
              as bool?,
      locationQty: freezed == locationQty
          ? _value.locationQty
          : locationQty // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SaleProductLocationImpl implements _SaleProductLocation {
  const _$SaleProductLocationImpl(
      {@JsonKey(name: 'LinkID') this.linkId,
      @JsonKey(name: 'LocationID') this.locationId,
      @JsonKey(name: 'LocationCode') this.locationCode,
      @JsonKey(name: 'LocationName') this.locationName,
      @JsonKey(name: 'FullPathText') this.fullPathText,
      @JsonKey(name: 'WarehouseID') this.warehouseId,
      @JsonKey(name: 'InventoryID') this.inventoryId,
      @JsonKey(name: 'ProductSaleID') this.productSaleId,
      @JsonKey(name: 'IsPrimary') this.isPrimary,
      @JsonKey(name: 'LocationQty') this.locationQty});

  factory _$SaleProductLocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$SaleProductLocationImplFromJson(json);

  /// Id liên kết sản phẩm ↔ vị trí.
  @override
  @JsonKey(name: 'LinkID')
  final int? linkId;

  /// Id vị trí.
  @override
  @JsonKey(name: 'LocationID')
  final int? locationId;

  /// Mã vị trí đầy đủ (vd. `HN.D.D1.K1.T1.K1-T1.1`).
  @override
  @JsonKey(name: 'LocationCode')
  final String? locationCode;

  /// Tên vị trí ngắn gọn.
  @override
  @JsonKey(name: 'LocationName')
  final String? locationName;

  /// Đường dẫn đầy đủ.
  @override
  @JsonKey(name: 'FullPathText')
  final String? fullPathText;

  /// Id kho.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  /// Id bản ghi tồn (nếu server trả).
  @override
  @JsonKey(name: 'InventoryID')
  final int? inventoryId;

  /// Id sản phẩm (nếu server trả).
  @override
  @JsonKey(name: 'ProductSaleID')
  final int? productSaleId;

  /// Vị trí chính của sản phẩm.
  @override
  @JsonKey(name: 'IsPrimary')
  final bool? isPrimary;

  /// Tồn hiện tại tại vị trí này (sổ cái theo vị trí).
  @override
  @JsonKey(name: 'LocationQty')
  final double? locationQty;

  @override
  String toString() {
    return 'SaleProductLocation(linkId: $linkId, locationId: $locationId, locationCode: $locationCode, locationName: $locationName, fullPathText: $fullPathText, warehouseId: $warehouseId, inventoryId: $inventoryId, productSaleId: $productSaleId, isPrimary: $isPrimary, locationQty: $locationQty)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaleProductLocationImpl &&
            (identical(other.linkId, linkId) || other.linkId == linkId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.locationCode, locationCode) ||
                other.locationCode == locationCode) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.fullPathText, fullPathText) ||
                other.fullPathText == fullPathText) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.inventoryId, inventoryId) ||
                other.inventoryId == inventoryId) &&
            (identical(other.productSaleId, productSaleId) ||
                other.productSaleId == productSaleId) &&
            (identical(other.isPrimary, isPrimary) ||
                other.isPrimary == isPrimary) &&
            (identical(other.locationQty, locationQty) ||
                other.locationQty == locationQty));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      linkId,
      locationId,
      locationCode,
      locationName,
      fullPathText,
      warehouseId,
      inventoryId,
      productSaleId,
      isPrimary,
      locationQty);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SaleProductLocationImplCopyWith<_$SaleProductLocationImpl> get copyWith =>
      __$$SaleProductLocationImplCopyWithImpl<_$SaleProductLocationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SaleProductLocationImplToJson(
      this,
    );
  }
}

abstract class _SaleProductLocation implements SaleProductLocation {
  const factory _SaleProductLocation(
          {@JsonKey(name: 'LinkID') final int? linkId,
          @JsonKey(name: 'LocationID') final int? locationId,
          @JsonKey(name: 'LocationCode') final String? locationCode,
          @JsonKey(name: 'LocationName') final String? locationName,
          @JsonKey(name: 'FullPathText') final String? fullPathText,
          @JsonKey(name: 'WarehouseID') final int? warehouseId,
          @JsonKey(name: 'InventoryID') final int? inventoryId,
          @JsonKey(name: 'ProductSaleID') final int? productSaleId,
          @JsonKey(name: 'IsPrimary') final bool? isPrimary,
          @JsonKey(name: 'LocationQty') final double? locationQty}) =
      _$SaleProductLocationImpl;

  factory _SaleProductLocation.fromJson(Map<String, dynamic> json) =
      _$SaleProductLocationImpl.fromJson;

  @override

  /// Id liên kết sản phẩm ↔ vị trí.
  @JsonKey(name: 'LinkID')
  int? get linkId;
  @override

  /// Id vị trí.
  @JsonKey(name: 'LocationID')
  int? get locationId;
  @override

  /// Mã vị trí đầy đủ (vd. `HN.D.D1.K1.T1.K1-T1.1`).
  @JsonKey(name: 'LocationCode')
  String? get locationCode;
  @override

  /// Tên vị trí ngắn gọn.
  @JsonKey(name: 'LocationName')
  String? get locationName;
  @override

  /// Đường dẫn đầy đủ.
  @JsonKey(name: 'FullPathText')
  String? get fullPathText;
  @override

  /// Id kho.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override

  /// Id bản ghi tồn (nếu server trả).
  @JsonKey(name: 'InventoryID')
  int? get inventoryId;
  @override

  /// Id sản phẩm (nếu server trả).
  @JsonKey(name: 'ProductSaleID')
  int? get productSaleId;
  @override

  /// Vị trí chính của sản phẩm.
  @JsonKey(name: 'IsPrimary')
  bool? get isPrimary;
  @override

  /// Tồn hiện tại tại vị trí này (sổ cái theo vị trí).
  @JsonKey(name: 'LocationQty')
  double? get locationQty;
  @override
  @JsonKey(ignore: true)
  _$$SaleProductLocationImplCopyWith<_$SaleProductLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SaleRemoveProductLocationRequest _$SaleRemoveProductLocationRequestFromJson(
    Map<String, dynamic> json) {
  return _SaleRemoveProductLocationRequest.fromJson(json);
}

/// @nodoc
mixin _$SaleRemoveProductLocationRequest {
  /// Id liên kết cần gỡ (0/null = gỡ theo cặp bên dưới).
  @JsonKey(name: 'linkID')
  int? get linkId => throw _privateConstructorUsedError;

  /// Id bản ghi tồn kho.
  @JsonKey(name: 'inventoryID')
  int? get inventoryId => throw _privateConstructorUsedError;

  /// Id sản phẩm kho sale.
  @JsonKey(name: 'productSaleID')
  int? get productSaleId => throw _privateConstructorUsedError;

  /// Id vị trí cần gỡ khỏi sản phẩm.
  @JsonKey(name: 'locationID')
  int get locationId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SaleRemoveProductLocationRequestCopyWith<SaleRemoveProductLocationRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SaleRemoveProductLocationRequestCopyWith<$Res> {
  factory $SaleRemoveProductLocationRequestCopyWith(
          SaleRemoveProductLocationRequest value,
          $Res Function(SaleRemoveProductLocationRequest) then) =
      _$SaleRemoveProductLocationRequestCopyWithImpl<$Res,
          SaleRemoveProductLocationRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'linkID') int? linkId,
      @JsonKey(name: 'inventoryID') int? inventoryId,
      @JsonKey(name: 'productSaleID') int? productSaleId,
      @JsonKey(name: 'locationID') int locationId});
}

/// @nodoc
class _$SaleRemoveProductLocationRequestCopyWithImpl<$Res,
        $Val extends SaleRemoveProductLocationRequest>
    implements $SaleRemoveProductLocationRequestCopyWith<$Res> {
  _$SaleRemoveProductLocationRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? linkId = freezed,
    Object? inventoryId = freezed,
    Object? productSaleId = freezed,
    Object? locationId = null,
  }) {
    return _then(_value.copyWith(
      linkId: freezed == linkId
          ? _value.linkId
          : linkId // ignore: cast_nullable_to_non_nullable
              as int?,
      inventoryId: freezed == inventoryId
          ? _value.inventoryId
          : inventoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      productSaleId: freezed == productSaleId
          ? _value.productSaleId
          : productSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationId: null == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SaleRemoveProductLocationRequestImplCopyWith<$Res>
    implements $SaleRemoveProductLocationRequestCopyWith<$Res> {
  factory _$$SaleRemoveProductLocationRequestImplCopyWith(
          _$SaleRemoveProductLocationRequestImpl value,
          $Res Function(_$SaleRemoveProductLocationRequestImpl) then) =
      __$$SaleRemoveProductLocationRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'linkID') int? linkId,
      @JsonKey(name: 'inventoryID') int? inventoryId,
      @JsonKey(name: 'productSaleID') int? productSaleId,
      @JsonKey(name: 'locationID') int locationId});
}

/// @nodoc
class __$$SaleRemoveProductLocationRequestImplCopyWithImpl<$Res>
    extends _$SaleRemoveProductLocationRequestCopyWithImpl<$Res,
        _$SaleRemoveProductLocationRequestImpl>
    implements _$$SaleRemoveProductLocationRequestImplCopyWith<$Res> {
  __$$SaleRemoveProductLocationRequestImplCopyWithImpl(
      _$SaleRemoveProductLocationRequestImpl _value,
      $Res Function(_$SaleRemoveProductLocationRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? linkId = freezed,
    Object? inventoryId = freezed,
    Object? productSaleId = freezed,
    Object? locationId = null,
  }) {
    return _then(_$SaleRemoveProductLocationRequestImpl(
      linkId: freezed == linkId
          ? _value.linkId
          : linkId // ignore: cast_nullable_to_non_nullable
              as int?,
      inventoryId: freezed == inventoryId
          ? _value.inventoryId
          : inventoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      productSaleId: freezed == productSaleId
          ? _value.productSaleId
          : productSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationId: null == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SaleRemoveProductLocationRequestImpl
    implements _SaleRemoveProductLocationRequest {
  const _$SaleRemoveProductLocationRequestImpl(
      {@JsonKey(name: 'linkID') this.linkId,
      @JsonKey(name: 'inventoryID') this.inventoryId,
      @JsonKey(name: 'productSaleID') this.productSaleId,
      @JsonKey(name: 'locationID') required this.locationId});

  factory _$SaleRemoveProductLocationRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SaleRemoveProductLocationRequestImplFromJson(json);

  /// Id liên kết cần gỡ (0/null = gỡ theo cặp bên dưới).
  @override
  @JsonKey(name: 'linkID')
  final int? linkId;

  /// Id bản ghi tồn kho.
  @override
  @JsonKey(name: 'inventoryID')
  final int? inventoryId;

  /// Id sản phẩm kho sale.
  @override
  @JsonKey(name: 'productSaleID')
  final int? productSaleId;

  /// Id vị trí cần gỡ khỏi sản phẩm.
  @override
  @JsonKey(name: 'locationID')
  final int locationId;

  @override
  String toString() {
    return 'SaleRemoveProductLocationRequest(linkId: $linkId, inventoryId: $inventoryId, productSaleId: $productSaleId, locationId: $locationId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaleRemoveProductLocationRequestImpl &&
            (identical(other.linkId, linkId) || other.linkId == linkId) &&
            (identical(other.inventoryId, inventoryId) ||
                other.inventoryId == inventoryId) &&
            (identical(other.productSaleId, productSaleId) ||
                other.productSaleId == productSaleId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, linkId, inventoryId, productSaleId, locationId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SaleRemoveProductLocationRequestImplCopyWith<
          _$SaleRemoveProductLocationRequestImpl>
      get copyWith => __$$SaleRemoveProductLocationRequestImplCopyWithImpl<
          _$SaleRemoveProductLocationRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SaleRemoveProductLocationRequestImplToJson(
      this,
    );
  }
}

abstract class _SaleRemoveProductLocationRequest
    implements SaleRemoveProductLocationRequest {
  const factory _SaleRemoveProductLocationRequest(
          {@JsonKey(name: 'linkID') final int? linkId,
          @JsonKey(name: 'inventoryID') final int? inventoryId,
          @JsonKey(name: 'productSaleID') final int? productSaleId,
          @JsonKey(name: 'locationID') required final int locationId}) =
      _$SaleRemoveProductLocationRequestImpl;

  factory _SaleRemoveProductLocationRequest.fromJson(
          Map<String, dynamic> json) =
      _$SaleRemoveProductLocationRequestImpl.fromJson;

  @override

  /// Id liên kết cần gỡ (0/null = gỡ theo cặp bên dưới).
  @JsonKey(name: 'linkID')
  int? get linkId;
  @override

  /// Id bản ghi tồn kho.
  @JsonKey(name: 'inventoryID')
  int? get inventoryId;
  @override

  /// Id sản phẩm kho sale.
  @JsonKey(name: 'productSaleID')
  int? get productSaleId;
  @override

  /// Id vị trí cần gỡ khỏi sản phẩm.
  @JsonKey(name: 'locationID')
  int get locationId;
  @override
  @JsonKey(ignore: true)
  _$$SaleRemoveProductLocationRequestImplCopyWith<
          _$SaleRemoveProductLocationRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SaleAssignResult _$SaleAssignResultFromJson(Map<String, dynamic> json) {
  return _SaleAssignResult.fromJson(json);
}

/// @nodoc
mixin _$SaleAssignResult {
  /// Số sản phẩm đã được cập nhật vị trí.
  @JsonKey(name: 'UpdatedProductCount')
  int? get updatedProductCount => throw _privateConstructorUsedError;

  /// Số vị trí đích đã gán.
  @JsonKey(name: 'LocationCount')
  int? get locationCount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SaleAssignResultCopyWith<SaleAssignResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SaleAssignResultCopyWith<$Res> {
  factory $SaleAssignResultCopyWith(
          SaleAssignResult value, $Res Function(SaleAssignResult) then) =
      _$SaleAssignResultCopyWithImpl<$Res, SaleAssignResult>;
  @useResult
  $Res call(
      {@JsonKey(name: 'UpdatedProductCount') int? updatedProductCount,
      @JsonKey(name: 'LocationCount') int? locationCount});
}

/// @nodoc
class _$SaleAssignResultCopyWithImpl<$Res, $Val extends SaleAssignResult>
    implements $SaleAssignResultCopyWith<$Res> {
  _$SaleAssignResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? updatedProductCount = freezed,
    Object? locationCount = freezed,
  }) {
    return _then(_value.copyWith(
      updatedProductCount: freezed == updatedProductCount
          ? _value.updatedProductCount
          : updatedProductCount // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCount: freezed == locationCount
          ? _value.locationCount
          : locationCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SaleAssignResultImplCopyWith<$Res>
    implements $SaleAssignResultCopyWith<$Res> {
  factory _$$SaleAssignResultImplCopyWith(_$SaleAssignResultImpl value,
          $Res Function(_$SaleAssignResultImpl) then) =
      __$$SaleAssignResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'UpdatedProductCount') int? updatedProductCount,
      @JsonKey(name: 'LocationCount') int? locationCount});
}

/// @nodoc
class __$$SaleAssignResultImplCopyWithImpl<$Res>
    extends _$SaleAssignResultCopyWithImpl<$Res, _$SaleAssignResultImpl>
    implements _$$SaleAssignResultImplCopyWith<$Res> {
  __$$SaleAssignResultImplCopyWithImpl(_$SaleAssignResultImpl _value,
      $Res Function(_$SaleAssignResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? updatedProductCount = freezed,
    Object? locationCount = freezed,
  }) {
    return _then(_$SaleAssignResultImpl(
      updatedProductCount: freezed == updatedProductCount
          ? _value.updatedProductCount
          : updatedProductCount // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCount: freezed == locationCount
          ? _value.locationCount
          : locationCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SaleAssignResultImpl implements _SaleAssignResult {
  const _$SaleAssignResultImpl(
      {@JsonKey(name: 'UpdatedProductCount') this.updatedProductCount,
      @JsonKey(name: 'LocationCount') this.locationCount});

  factory _$SaleAssignResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SaleAssignResultImplFromJson(json);

  /// Số sản phẩm đã được cập nhật vị trí.
  @override
  @JsonKey(name: 'UpdatedProductCount')
  final int? updatedProductCount;

  /// Số vị trí đích đã gán.
  @override
  @JsonKey(name: 'LocationCount')
  final int? locationCount;

  @override
  String toString() {
    return 'SaleAssignResult(updatedProductCount: $updatedProductCount, locationCount: $locationCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaleAssignResultImpl &&
            (identical(other.updatedProductCount, updatedProductCount) ||
                other.updatedProductCount == updatedProductCount) &&
            (identical(other.locationCount, locationCount) ||
                other.locationCount == locationCount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, updatedProductCount, locationCount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SaleAssignResultImplCopyWith<_$SaleAssignResultImpl> get copyWith =>
      __$$SaleAssignResultImplCopyWithImpl<_$SaleAssignResultImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SaleAssignResultImplToJson(
      this,
    );
  }
}

abstract class _SaleAssignResult implements SaleAssignResult {
  const factory _SaleAssignResult(
          {@JsonKey(name: 'UpdatedProductCount') final int? updatedProductCount,
          @JsonKey(name: 'LocationCount') final int? locationCount}) =
      _$SaleAssignResultImpl;

  factory _SaleAssignResult.fromJson(Map<String, dynamic> json) =
      _$SaleAssignResultImpl.fromJson;

  @override

  /// Số sản phẩm đã được cập nhật vị trí.
  @JsonKey(name: 'UpdatedProductCount')
  int? get updatedProductCount;
  @override

  /// Số vị trí đích đã gán.
  @JsonKey(name: 'LocationCount')
  int? get locationCount;
  @override
  @JsonKey(ignore: true)
  _$$SaleAssignResultImplCopyWith<_$SaleAssignResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
