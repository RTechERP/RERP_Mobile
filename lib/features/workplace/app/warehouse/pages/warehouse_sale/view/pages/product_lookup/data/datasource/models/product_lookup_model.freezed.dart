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
