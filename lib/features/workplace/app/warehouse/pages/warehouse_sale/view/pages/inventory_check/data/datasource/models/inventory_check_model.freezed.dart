// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_check_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InventoryCheckSaleEmployee _$InventoryCheckSaleEmployeeFromJson(
    Map<String, dynamic> json) {
  return _InventoryCheckSaleEmployee.fromJson(json);
}

/// @nodoc
mixin _$InventoryCheckSaleEmployee {
  /// Id nhân viên (khớp với `EmployeeID` của đợt kiểm kê).
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Mã nhân viên (vd. `R0316`).
  @JsonKey(name: 'Code')
  String? get code => throw _privateConstructorUsedError;

  /// Họ tên nhân viên.
  @JsonKey(name: 'FullName')
  String? get fullName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryCheckSaleEmployeeCopyWith<InventoryCheckSaleEmployee>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryCheckSaleEmployeeCopyWith<$Res> {
  factory $InventoryCheckSaleEmployeeCopyWith(InventoryCheckSaleEmployee value,
          $Res Function(InventoryCheckSaleEmployee) then) =
      _$InventoryCheckSaleEmployeeCopyWithImpl<$Res,
          InventoryCheckSaleEmployee>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'FullName') String? fullName});
}

/// @nodoc
class _$InventoryCheckSaleEmployeeCopyWithImpl<$Res,
        $Val extends InventoryCheckSaleEmployee>
    implements $InventoryCheckSaleEmployeeCopyWith<$Res> {
  _$InventoryCheckSaleEmployeeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? code = freezed,
    Object? fullName = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryCheckSaleEmployeeImplCopyWith<$Res>
    implements $InventoryCheckSaleEmployeeCopyWith<$Res> {
  factory _$$InventoryCheckSaleEmployeeImplCopyWith(
          _$InventoryCheckSaleEmployeeImpl value,
          $Res Function(_$InventoryCheckSaleEmployeeImpl) then) =
      __$$InventoryCheckSaleEmployeeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'FullName') String? fullName});
}

/// @nodoc
class __$$InventoryCheckSaleEmployeeImplCopyWithImpl<$Res>
    extends _$InventoryCheckSaleEmployeeCopyWithImpl<$Res,
        _$InventoryCheckSaleEmployeeImpl>
    implements _$$InventoryCheckSaleEmployeeImplCopyWith<$Res> {
  __$$InventoryCheckSaleEmployeeImplCopyWithImpl(
      _$InventoryCheckSaleEmployeeImpl _value,
      $Res Function(_$InventoryCheckSaleEmployeeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? code = freezed,
    Object? fullName = freezed,
  }) {
    return _then(_$InventoryCheckSaleEmployeeImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryCheckSaleEmployeeImpl implements _InventoryCheckSaleEmployee {
  const _$InventoryCheckSaleEmployeeImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'Code') this.code,
      @JsonKey(name: 'FullName') this.fullName});

  factory _$InventoryCheckSaleEmployeeImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryCheckSaleEmployeeImplFromJson(json);

  /// Id nhân viên (khớp với `EmployeeID` của đợt kiểm kê).
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Mã nhân viên (vd. `R0316`).
  @override
  @JsonKey(name: 'Code')
  final String? code;

  /// Họ tên nhân viên.
  @override
  @JsonKey(name: 'FullName')
  final String? fullName;

  @override
  String toString() {
    return 'InventoryCheckSaleEmployee(id: $id, code: $code, fullName: $fullName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryCheckSaleEmployeeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, code, fullName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryCheckSaleEmployeeImplCopyWith<_$InventoryCheckSaleEmployeeImpl>
      get copyWith => __$$InventoryCheckSaleEmployeeImplCopyWithImpl<
          _$InventoryCheckSaleEmployeeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryCheckSaleEmployeeImplToJson(
      this,
    );
  }
}

abstract class _InventoryCheckSaleEmployee
    implements InventoryCheckSaleEmployee {
  const factory _InventoryCheckSaleEmployee(
          {@JsonKey(name: 'ID') final int? id,
          @JsonKey(name: 'Code') final String? code,
          @JsonKey(name: 'FullName') final String? fullName}) =
      _$InventoryCheckSaleEmployeeImpl;

  factory _InventoryCheckSaleEmployee.fromJson(Map<String, dynamic> json) =
      _$InventoryCheckSaleEmployeeImpl.fromJson;

  @override

  /// Id nhân viên (khớp với `EmployeeID` của đợt kiểm kê).
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Mã nhân viên (vd. `R0316`).
  @JsonKey(name: 'Code')
  String? get code;
  @override

  /// Họ tên nhân viên.
  @JsonKey(name: 'FullName')
  String? get fullName;
  @override
  @JsonKey(ignore: true)
  _$$InventoryCheckSaleEmployeeImplCopyWith<_$InventoryCheckSaleEmployeeImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryCountSaleItem _$InventoryCountSaleItemFromJson(
    Map<String, dynamic> json) {
  return _InventoryCountSaleItem.fromJson(json);
}

/// @nodoc
mixin _$InventoryCountSaleItem {
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Mã đợt kiểm kê (vd. `KiemKe_20261018_01`).
  @JsonKey(name: 'Code')
  String? get code => throw _privateConstructorUsedError;

  /// Tên đợt kiểm kê (vd. `Đợt kiểm kê ngày 18/10/2026`).
  @JsonKey(name: 'Name')
  String? get name => throw _privateConstructorUsedError;

  /// Id kho thực hiện kiểm kê (khớp `ID` của API `get-warehouses`).
  @JsonKey(name: 'WareHouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  /// Tên kho.
  @JsonKey(name: 'WarehouseName')
  String? get warehouseName => throw _privateConstructorUsedError;

  /// Id nhóm sản phẩm của đợt kiểm kê (null = kiểm kê tất cả nhóm).
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId => throw _privateConstructorUsedError;

  /// Tên nhóm sản phẩm của đợt kiểm kê (vd. `VISION`, `Tất cả`).
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName => throw _privateConstructorUsedError;

  /// Mã nhóm sản phẩm của đợt kiểm kê (vd. `V`).
  @JsonKey(name: 'ProductGroupCode')
  String? get productGroupCode => throw _privateConstructorUsedError;

  /// Id nhân viên kiểm kê.
  @JsonKey(name: 'EmployeeID')
  int? get employeeId => throw _privateConstructorUsedError;

  /// Họ tên nhân viên kiểm kê.
  @JsonKey(name: 'EmployeeName')
  String? get employeeName => throw _privateConstructorUsedError;

  /// Mã nhân viên kiểm kê.
  @JsonKey(name: 'EmployeeCode')
  String? get employeeCode => throw _privateConstructorUsedError;

  /// Thời điểm kiểm kê (ISO `yyyy-MM-ddTHH:mm:ss`).
  @JsonKey(name: 'DateCount')
  String? get dateCount => throw _privateConstructorUsedError;

  /// Ghi chú của đợt kiểm kê.
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;
  @JsonKey(name: 'CreatedDate')
  String? get createdDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'CreatedBy')
  String? get createdBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedDate')
  String? get updatedDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'IsDeleted')
  bool? get isDeleted => throw _privateConstructorUsedError;

  /// Đợt kiểm kê đã hoàn thành hay chưa.
  @JsonKey(name: 'IsComplete')
  bool? get isComplete => throw _privateConstructorUsedError;

  /// Tổng số sản phẩm đã kiểm kê.
  @JsonKey(name: 'TotalItems')
  int? get totalItems => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryCountSaleItemCopyWith<InventoryCountSaleItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryCountSaleItemCopyWith<$Res> {
  factory $InventoryCountSaleItemCopyWith(InventoryCountSaleItem value,
          $Res Function(InventoryCountSaleItem) then) =
      _$InventoryCountSaleItemCopyWithImpl<$Res, InventoryCountSaleItem>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'WareHouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseName') String? warehouseName,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'ProductGroupCode') String? productGroupCode,
      @JsonKey(name: 'EmployeeID') int? employeeId,
      @JsonKey(name: 'EmployeeName') String? employeeName,
      @JsonKey(name: 'EmployeeCode') String? employeeCode,
      @JsonKey(name: 'DateCount') String? dateCount,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'CreatedDate') String? createdDate,
      @JsonKey(name: 'CreatedBy') String? createdBy,
      @JsonKey(name: 'UpdatedDate') String? updatedDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy,
      @JsonKey(name: 'IsDeleted') bool? isDeleted,
      @JsonKey(name: 'IsComplete') bool? isComplete,
      @JsonKey(name: 'TotalItems') int? totalItems});
}

/// @nodoc
class _$InventoryCountSaleItemCopyWithImpl<$Res,
        $Val extends InventoryCountSaleItem>
    implements $InventoryCountSaleItemCopyWith<$Res> {
  _$InventoryCountSaleItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? warehouseId = freezed,
    Object? warehouseName = freezed,
    Object? productGroupId = freezed,
    Object? productGroupName = freezed,
    Object? productGroupCode = freezed,
    Object? employeeId = freezed,
    Object? employeeName = freezed,
    Object? employeeCode = freezed,
    Object? dateCount = freezed,
    Object? note = freezed,
    Object? createdDate = freezed,
    Object? createdBy = freezed,
    Object? updatedDate = freezed,
    Object? updatedBy = freezed,
    Object? isDeleted = freezed,
    Object? isComplete = freezed,
    Object? totalItems = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseName: freezed == warehouseName
          ? _value.warehouseName
          : warehouseName // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupCode: freezed == productGroupCode
          ? _value.productGroupCode
          : productGroupCode // ignore: cast_nullable_to_non_nullable
              as String?,
      employeeId: freezed == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int?,
      employeeName: freezed == employeeName
          ? _value.employeeName
          : employeeName // ignore: cast_nullable_to_non_nullable
              as String?,
      employeeCode: freezed == employeeCode
          ? _value.employeeCode
          : employeeCode // ignore: cast_nullable_to_non_nullable
              as String?,
      dateCount: freezed == dateCount
          ? _value.dateCount
          : dateCount // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdDate: freezed == createdDate
          ? _value.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
      isComplete: freezed == isComplete
          ? _value.isComplete
          : isComplete // ignore: cast_nullable_to_non_nullable
              as bool?,
      totalItems: freezed == totalItems
          ? _value.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryCountSaleItemImplCopyWith<$Res>
    implements $InventoryCountSaleItemCopyWith<$Res> {
  factory _$$InventoryCountSaleItemImplCopyWith(
          _$InventoryCountSaleItemImpl value,
          $Res Function(_$InventoryCountSaleItemImpl) then) =
      __$$InventoryCountSaleItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'WareHouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseName') String? warehouseName,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'ProductGroupCode') String? productGroupCode,
      @JsonKey(name: 'EmployeeID') int? employeeId,
      @JsonKey(name: 'EmployeeName') String? employeeName,
      @JsonKey(name: 'EmployeeCode') String? employeeCode,
      @JsonKey(name: 'DateCount') String? dateCount,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'CreatedDate') String? createdDate,
      @JsonKey(name: 'CreatedBy') String? createdBy,
      @JsonKey(name: 'UpdatedDate') String? updatedDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy,
      @JsonKey(name: 'IsDeleted') bool? isDeleted,
      @JsonKey(name: 'IsComplete') bool? isComplete,
      @JsonKey(name: 'TotalItems') int? totalItems});
}

/// @nodoc
class __$$InventoryCountSaleItemImplCopyWithImpl<$Res>
    extends _$InventoryCountSaleItemCopyWithImpl<$Res,
        _$InventoryCountSaleItemImpl>
    implements _$$InventoryCountSaleItemImplCopyWith<$Res> {
  __$$InventoryCountSaleItemImplCopyWithImpl(
      _$InventoryCountSaleItemImpl _value,
      $Res Function(_$InventoryCountSaleItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? warehouseId = freezed,
    Object? warehouseName = freezed,
    Object? productGroupId = freezed,
    Object? productGroupName = freezed,
    Object? productGroupCode = freezed,
    Object? employeeId = freezed,
    Object? employeeName = freezed,
    Object? employeeCode = freezed,
    Object? dateCount = freezed,
    Object? note = freezed,
    Object? createdDate = freezed,
    Object? createdBy = freezed,
    Object? updatedDate = freezed,
    Object? updatedBy = freezed,
    Object? isDeleted = freezed,
    Object? isComplete = freezed,
    Object? totalItems = freezed,
  }) {
    return _then(_$InventoryCountSaleItemImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseName: freezed == warehouseName
          ? _value.warehouseName
          : warehouseName // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupCode: freezed == productGroupCode
          ? _value.productGroupCode
          : productGroupCode // ignore: cast_nullable_to_non_nullable
              as String?,
      employeeId: freezed == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int?,
      employeeName: freezed == employeeName
          ? _value.employeeName
          : employeeName // ignore: cast_nullable_to_non_nullable
              as String?,
      employeeCode: freezed == employeeCode
          ? _value.employeeCode
          : employeeCode // ignore: cast_nullable_to_non_nullable
              as String?,
      dateCount: freezed == dateCount
          ? _value.dateCount
          : dateCount // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdDate: freezed == createdDate
          ? _value.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
      isComplete: freezed == isComplete
          ? _value.isComplete
          : isComplete // ignore: cast_nullable_to_non_nullable
              as bool?,
      totalItems: freezed == totalItems
          ? _value.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryCountSaleItemImpl implements _InventoryCountSaleItem {
  const _$InventoryCountSaleItemImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'Code') this.code,
      @JsonKey(name: 'Name') this.name,
      @JsonKey(name: 'WareHouseID') this.warehouseId,
      @JsonKey(name: 'WarehouseName') this.warehouseName,
      @JsonKey(name: 'ProductGroupID') this.productGroupId,
      @JsonKey(name: 'ProductGroupName') this.productGroupName,
      @JsonKey(name: 'ProductGroupCode') this.productGroupCode,
      @JsonKey(name: 'EmployeeID') this.employeeId,
      @JsonKey(name: 'EmployeeName') this.employeeName,
      @JsonKey(name: 'EmployeeCode') this.employeeCode,
      @JsonKey(name: 'DateCount') this.dateCount,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'CreatedDate') this.createdDate,
      @JsonKey(name: 'CreatedBy') this.createdBy,
      @JsonKey(name: 'UpdatedDate') this.updatedDate,
      @JsonKey(name: 'UpdatedBy') this.updatedBy,
      @JsonKey(name: 'IsDeleted') this.isDeleted,
      @JsonKey(name: 'IsComplete') this.isComplete,
      @JsonKey(name: 'TotalItems') this.totalItems});

  factory _$InventoryCountSaleItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$InventoryCountSaleItemImplFromJson(json);

  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Mã đợt kiểm kê (vd. `KiemKe_20261018_01`).
  @override
  @JsonKey(name: 'Code')
  final String? code;

  /// Tên đợt kiểm kê (vd. `Đợt kiểm kê ngày 18/10/2026`).
  @override
  @JsonKey(name: 'Name')
  final String? name;

  /// Id kho thực hiện kiểm kê (khớp `ID` của API `get-warehouses`).
  @override
  @JsonKey(name: 'WareHouseID')
  final int? warehouseId;

  /// Tên kho.
  @override
  @JsonKey(name: 'WarehouseName')
  final String? warehouseName;

  /// Id nhóm sản phẩm của đợt kiểm kê (null = kiểm kê tất cả nhóm).
  @override
  @JsonKey(name: 'ProductGroupID')
  final int? productGroupId;

  /// Tên nhóm sản phẩm của đợt kiểm kê (vd. `VISION`, `Tất cả`).
  @override
  @JsonKey(name: 'ProductGroupName')
  final String? productGroupName;

  /// Mã nhóm sản phẩm của đợt kiểm kê (vd. `V`).
  @override
  @JsonKey(name: 'ProductGroupCode')
  final String? productGroupCode;

  /// Id nhân viên kiểm kê.
  @override
  @JsonKey(name: 'EmployeeID')
  final int? employeeId;

  /// Họ tên nhân viên kiểm kê.
  @override
  @JsonKey(name: 'EmployeeName')
  final String? employeeName;

  /// Mã nhân viên kiểm kê.
  @override
  @JsonKey(name: 'EmployeeCode')
  final String? employeeCode;

  /// Thời điểm kiểm kê (ISO `yyyy-MM-ddTHH:mm:ss`).
  @override
  @JsonKey(name: 'DateCount')
  final String? dateCount;

  /// Ghi chú của đợt kiểm kê.
  @override
  @JsonKey(name: 'Note')
  final String? note;
  @override
  @JsonKey(name: 'CreatedDate')
  final String? createdDate;
  @override
  @JsonKey(name: 'CreatedBy')
  final String? createdBy;
  @override
  @JsonKey(name: 'UpdatedDate')
  final String? updatedDate;
  @override
  @JsonKey(name: 'UpdatedBy')
  final String? updatedBy;
  @override
  @JsonKey(name: 'IsDeleted')
  final bool? isDeleted;

  /// Đợt kiểm kê đã hoàn thành hay chưa.
  @override
  @JsonKey(name: 'IsComplete')
  final bool? isComplete;

  /// Tổng số sản phẩm đã kiểm kê.
  @override
  @JsonKey(name: 'TotalItems')
  final int? totalItems;

  @override
  String toString() {
    return 'InventoryCountSaleItem(id: $id, code: $code, name: $name, warehouseId: $warehouseId, warehouseName: $warehouseName, productGroupId: $productGroupId, productGroupName: $productGroupName, productGroupCode: $productGroupCode, employeeId: $employeeId, employeeName: $employeeName, employeeCode: $employeeCode, dateCount: $dateCount, note: $note, createdDate: $createdDate, createdBy: $createdBy, updatedDate: $updatedDate, updatedBy: $updatedBy, isDeleted: $isDeleted, isComplete: $isComplete, totalItems: $totalItems)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryCountSaleItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.warehouseName, warehouseName) ||
                other.warehouseName == warehouseName) &&
            (identical(other.productGroupId, productGroupId) ||
                other.productGroupId == productGroupId) &&
            (identical(other.productGroupName, productGroupName) ||
                other.productGroupName == productGroupName) &&
            (identical(other.productGroupCode, productGroupCode) ||
                other.productGroupCode == productGroupCode) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            (identical(other.employeeCode, employeeCode) ||
                other.employeeCode == employeeCode) &&
            (identical(other.dateCount, dateCount) ||
                other.dateCount == dateCount) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.isComplete, isComplete) ||
                other.isComplete == isComplete) &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        code,
        name,
        warehouseId,
        warehouseName,
        productGroupId,
        productGroupName,
        productGroupCode,
        employeeId,
        employeeName,
        employeeCode,
        dateCount,
        note,
        createdDate,
        createdBy,
        updatedDate,
        updatedBy,
        isDeleted,
        isComplete,
        totalItems
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryCountSaleItemImplCopyWith<_$InventoryCountSaleItemImpl>
      get copyWith => __$$InventoryCountSaleItemImplCopyWithImpl<
          _$InventoryCountSaleItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryCountSaleItemImplToJson(
      this,
    );
  }
}

abstract class _InventoryCountSaleItem implements InventoryCountSaleItem {
  const factory _InventoryCountSaleItem(
          {@JsonKey(name: 'ID') final int? id,
          @JsonKey(name: 'Code') final String? code,
          @JsonKey(name: 'Name') final String? name,
          @JsonKey(name: 'WareHouseID') final int? warehouseId,
          @JsonKey(name: 'WarehouseName') final String? warehouseName,
          @JsonKey(name: 'ProductGroupID') final int? productGroupId,
          @JsonKey(name: 'ProductGroupName') final String? productGroupName,
          @JsonKey(name: 'ProductGroupCode') final String? productGroupCode,
          @JsonKey(name: 'EmployeeID') final int? employeeId,
          @JsonKey(name: 'EmployeeName') final String? employeeName,
          @JsonKey(name: 'EmployeeCode') final String? employeeCode,
          @JsonKey(name: 'DateCount') final String? dateCount,
          @JsonKey(name: 'Note') final String? note,
          @JsonKey(name: 'CreatedDate') final String? createdDate,
          @JsonKey(name: 'CreatedBy') final String? createdBy,
          @JsonKey(name: 'UpdatedDate') final String? updatedDate,
          @JsonKey(name: 'UpdatedBy') final String? updatedBy,
          @JsonKey(name: 'IsDeleted') final bool? isDeleted,
          @JsonKey(name: 'IsComplete') final bool? isComplete,
          @JsonKey(name: 'TotalItems') final int? totalItems}) =
      _$InventoryCountSaleItemImpl;

  factory _InventoryCountSaleItem.fromJson(Map<String, dynamic> json) =
      _$InventoryCountSaleItemImpl.fromJson;

  @override
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Mã đợt kiểm kê (vd. `KiemKe_20261018_01`).
  @JsonKey(name: 'Code')
  String? get code;
  @override

  /// Tên đợt kiểm kê (vd. `Đợt kiểm kê ngày 18/10/2026`).
  @JsonKey(name: 'Name')
  String? get name;
  @override

  /// Id kho thực hiện kiểm kê (khớp `ID` của API `get-warehouses`).
  @JsonKey(name: 'WareHouseID')
  int? get warehouseId;
  @override

  /// Tên kho.
  @JsonKey(name: 'WarehouseName')
  String? get warehouseName;
  @override

  /// Id nhóm sản phẩm của đợt kiểm kê (null = kiểm kê tất cả nhóm).
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId;
  @override

  /// Tên nhóm sản phẩm của đợt kiểm kê (vd. `VISION`, `Tất cả`).
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName;
  @override

  /// Mã nhóm sản phẩm của đợt kiểm kê (vd. `V`).
  @JsonKey(name: 'ProductGroupCode')
  String? get productGroupCode;
  @override

  /// Id nhân viên kiểm kê.
  @JsonKey(name: 'EmployeeID')
  int? get employeeId;
  @override

  /// Họ tên nhân viên kiểm kê.
  @JsonKey(name: 'EmployeeName')
  String? get employeeName;
  @override

  /// Mã nhân viên kiểm kê.
  @JsonKey(name: 'EmployeeCode')
  String? get employeeCode;
  @override

  /// Thời điểm kiểm kê (ISO `yyyy-MM-ddTHH:mm:ss`).
  @JsonKey(name: 'DateCount')
  String? get dateCount;
  @override

  /// Ghi chú của đợt kiểm kê.
  @JsonKey(name: 'Note')
  String? get note;
  @override
  @JsonKey(name: 'CreatedDate')
  String? get createdDate;
  @override
  @JsonKey(name: 'CreatedBy')
  String? get createdBy;
  @override
  @JsonKey(name: 'UpdatedDate')
  String? get updatedDate;
  @override
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy;
  @override
  @JsonKey(name: 'IsDeleted')
  bool? get isDeleted;
  @override

  /// Đợt kiểm kê đã hoàn thành hay chưa.
  @JsonKey(name: 'IsComplete')
  bool? get isComplete;
  @override

  /// Tổng số sản phẩm đã kiểm kê.
  @JsonKey(name: 'TotalItems')
  int? get totalItems;
  @override
  @JsonKey(ignore: true)
  _$$InventoryCountSaleItemImplCopyWith<_$InventoryCountSaleItemImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryCountSaleSavePayload _$InventoryCountSaleSavePayloadFromJson(
    Map<String, dynamic> json) {
  return _InventoryCountSaleSavePayload.fromJson(json);
}

/// @nodoc
mixin _$InventoryCountSaleSavePayload {
  /// Id đợt kiểm kê — 0 khi tạo mới.
  @JsonKey(name: 'ID')
  int get id => throw _privateConstructorUsedError;

  /// Mã đợt kiểm kê (sinh từ API `generate-code`).
  @JsonKey(name: 'Code')
  String get code => throw _privateConstructorUsedError;

  /// Tên đợt kiểm kê.
  @JsonKey(name: 'Name')
  String get name => throw _privateConstructorUsedError;

  /// Id kho thực hiện kiểm kê (1 = Kho Demo, 2 = Kho Modula, 3 = Kho AGV).
  @JsonKey(name: 'WarehouseID')
  int get warehouseId => throw _privateConstructorUsedError;

  /// Id nhân viên kiểm kê.
  @JsonKey(name: 'EmployeeID')
  int get employeeId => throw _privateConstructorUsedError;

  /// Id nhóm sản phẩm cần kiểm kê (null = kiểm kê toàn kho).
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId => throw _privateConstructorUsedError;

  /// Thời điểm kiểm kê (ISO).
  @JsonKey(name: 'DateCount')
  String get dateCount => throw _privateConstructorUsedError;

  /// Ghi chú của đợt kiểm kê.
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;

  /// Đợt kiểm kê đã hoàn thành hay chưa.
  @JsonKey(name: 'IsComplete')
  bool get isComplete => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryCountSaleSavePayloadCopyWith<InventoryCountSaleSavePayload>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryCountSaleSavePayloadCopyWith<$Res> {
  factory $InventoryCountSaleSavePayloadCopyWith(
          InventoryCountSaleSavePayload value,
          $Res Function(InventoryCountSaleSavePayload) then) =
      _$InventoryCountSaleSavePayloadCopyWithImpl<$Res,
          InventoryCountSaleSavePayload>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int id,
      @JsonKey(name: 'Code') String code,
      @JsonKey(name: 'Name') String name,
      @JsonKey(name: 'WarehouseID') int warehouseId,
      @JsonKey(name: 'EmployeeID') int employeeId,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'DateCount') String dateCount,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'IsComplete') bool isComplete});
}

/// @nodoc
class _$InventoryCountSaleSavePayloadCopyWithImpl<$Res,
        $Val extends InventoryCountSaleSavePayload>
    implements $InventoryCountSaleSavePayloadCopyWith<$Res> {
  _$InventoryCountSaleSavePayloadCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? name = null,
    Object? warehouseId = null,
    Object? employeeId = null,
    Object? productGroupId = freezed,
    Object? dateCount = null,
    Object? note = freezed,
    Object? isComplete = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      warehouseId: null == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int,
      employeeId: null == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      dateCount: null == dateCount
          ? _value.dateCount
          : dateCount // ignore: cast_nullable_to_non_nullable
              as String,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      isComplete: null == isComplete
          ? _value.isComplete
          : isComplete // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryCountSaleSavePayloadImplCopyWith<$Res>
    implements $InventoryCountSaleSavePayloadCopyWith<$Res> {
  factory _$$InventoryCountSaleSavePayloadImplCopyWith(
          _$InventoryCountSaleSavePayloadImpl value,
          $Res Function(_$InventoryCountSaleSavePayloadImpl) then) =
      __$$InventoryCountSaleSavePayloadImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int id,
      @JsonKey(name: 'Code') String code,
      @JsonKey(name: 'Name') String name,
      @JsonKey(name: 'WarehouseID') int warehouseId,
      @JsonKey(name: 'EmployeeID') int employeeId,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'DateCount') String dateCount,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'IsComplete') bool isComplete});
}

/// @nodoc
class __$$InventoryCountSaleSavePayloadImplCopyWithImpl<$Res>
    extends _$InventoryCountSaleSavePayloadCopyWithImpl<$Res,
        _$InventoryCountSaleSavePayloadImpl>
    implements _$$InventoryCountSaleSavePayloadImplCopyWith<$Res> {
  __$$InventoryCountSaleSavePayloadImplCopyWithImpl(
      _$InventoryCountSaleSavePayloadImpl _value,
      $Res Function(_$InventoryCountSaleSavePayloadImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? name = null,
    Object? warehouseId = null,
    Object? employeeId = null,
    Object? productGroupId = freezed,
    Object? dateCount = null,
    Object? note = freezed,
    Object? isComplete = null,
  }) {
    return _then(_$InventoryCountSaleSavePayloadImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      warehouseId: null == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int,
      employeeId: null == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      dateCount: null == dateCount
          ? _value.dateCount
          : dateCount // ignore: cast_nullable_to_non_nullable
              as String,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      isComplete: null == isComplete
          ? _value.isComplete
          : isComplete // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryCountSaleSavePayloadImpl
    implements _InventoryCountSaleSavePayload {
  const _$InventoryCountSaleSavePayloadImpl(
      {@JsonKey(name: 'ID') this.id = 0,
      @JsonKey(name: 'Code') required this.code,
      @JsonKey(name: 'Name') required this.name,
      @JsonKey(name: 'WarehouseID') required this.warehouseId,
      @JsonKey(name: 'EmployeeID') required this.employeeId,
      @JsonKey(name: 'ProductGroupID') this.productGroupId,
      @JsonKey(name: 'DateCount') required this.dateCount,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'IsComplete') this.isComplete = false});

  factory _$InventoryCountSaleSavePayloadImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryCountSaleSavePayloadImplFromJson(json);

  /// Id đợt kiểm kê — 0 khi tạo mới.
  @override
  @JsonKey(name: 'ID')
  final int id;

  /// Mã đợt kiểm kê (sinh từ API `generate-code`).
  @override
  @JsonKey(name: 'Code')
  final String code;

  /// Tên đợt kiểm kê.
  @override
  @JsonKey(name: 'Name')
  final String name;

  /// Id kho thực hiện kiểm kê (1 = Kho Demo, 2 = Kho Modula, 3 = Kho AGV).
  @override
  @JsonKey(name: 'WarehouseID')
  final int warehouseId;

  /// Id nhân viên kiểm kê.
  @override
  @JsonKey(name: 'EmployeeID')
  final int employeeId;

  /// Id nhóm sản phẩm cần kiểm kê (null = kiểm kê toàn kho).
  @override
  @JsonKey(name: 'ProductGroupID')
  final int? productGroupId;

  /// Thời điểm kiểm kê (ISO).
  @override
  @JsonKey(name: 'DateCount')
  final String dateCount;

  /// Ghi chú của đợt kiểm kê.
  @override
  @JsonKey(name: 'Note')
  final String? note;

  /// Đợt kiểm kê đã hoàn thành hay chưa.
  @override
  @JsonKey(name: 'IsComplete')
  final bool isComplete;

  @override
  String toString() {
    return 'InventoryCountSaleSavePayload(id: $id, code: $code, name: $name, warehouseId: $warehouseId, employeeId: $employeeId, productGroupId: $productGroupId, dateCount: $dateCount, note: $note, isComplete: $isComplete)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryCountSaleSavePayloadImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.productGroupId, productGroupId) ||
                other.productGroupId == productGroupId) &&
            (identical(other.dateCount, dateCount) ||
                other.dateCount == dateCount) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.isComplete, isComplete) ||
                other.isComplete == isComplete));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, code, name, warehouseId,
      employeeId, productGroupId, dateCount, note, isComplete);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryCountSaleSavePayloadImplCopyWith<
          _$InventoryCountSaleSavePayloadImpl>
      get copyWith => __$$InventoryCountSaleSavePayloadImplCopyWithImpl<
          _$InventoryCountSaleSavePayloadImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryCountSaleSavePayloadImplToJson(
      this,
    );
  }
}

abstract class _InventoryCountSaleSavePayload
    implements InventoryCountSaleSavePayload {
  const factory _InventoryCountSaleSavePayload(
          {@JsonKey(name: 'ID') final int id,
          @JsonKey(name: 'Code') required final String code,
          @JsonKey(name: 'Name') required final String name,
          @JsonKey(name: 'WarehouseID') required final int warehouseId,
          @JsonKey(name: 'EmployeeID') required final int employeeId,
          @JsonKey(name: 'ProductGroupID') final int? productGroupId,
          @JsonKey(name: 'DateCount') required final String dateCount,
          @JsonKey(name: 'Note') final String? note,
          @JsonKey(name: 'IsComplete') final bool isComplete}) =
      _$InventoryCountSaleSavePayloadImpl;

  factory _InventoryCountSaleSavePayload.fromJson(Map<String, dynamic> json) =
      _$InventoryCountSaleSavePayloadImpl.fromJson;

  @override

  /// Id đợt kiểm kê — 0 khi tạo mới.
  @JsonKey(name: 'ID')
  int get id;
  @override

  /// Mã đợt kiểm kê (sinh từ API `generate-code`).
  @JsonKey(name: 'Code')
  String get code;
  @override

  /// Tên đợt kiểm kê.
  @JsonKey(name: 'Name')
  String get name;
  @override

  /// Id kho thực hiện kiểm kê (1 = Kho Demo, 2 = Kho Modula, 3 = Kho AGV).
  @JsonKey(name: 'WarehouseID')
  int get warehouseId;
  @override

  /// Id nhân viên kiểm kê.
  @JsonKey(name: 'EmployeeID')
  int get employeeId;
  @override

  /// Id nhóm sản phẩm cần kiểm kê (null = kiểm kê toàn kho).
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId;
  @override

  /// Thời điểm kiểm kê (ISO).
  @JsonKey(name: 'DateCount')
  String get dateCount;
  @override

  /// Ghi chú của đợt kiểm kê.
  @JsonKey(name: 'Note')
  String? get note;
  @override

  /// Đợt kiểm kê đã hoàn thành hay chưa.
  @JsonKey(name: 'IsComplete')
  bool get isComplete;
  @override
  @JsonKey(ignore: true)
  _$$InventoryCountSaleSavePayloadImplCopyWith<
          _$InventoryCountSaleSavePayloadImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryCountSaleSaveResult _$InventoryCountSaleSaveResultFromJson(
    Map<String, dynamic> json) {
  return _InventoryCountSaleSaveResult.fromJson(json);
}

/// @nodoc
mixin _$InventoryCountSaleSaveResult {
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'Code')
  String? get code => throw _privateConstructorUsedError;
  @JsonKey(name: 'Name')
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'WareHouseID')
  int? get warehouseId => throw _privateConstructorUsedError;
  @JsonKey(name: 'EmployeeID')
  int? get employeeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'DateCount')
  String? get dateCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;
  @JsonKey(name: 'CreatedDate')
  String? get createdDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'CreatedBy')
  String? get createdBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedDate')
  String? get updatedDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'IsDeleted')
  bool? get isDeleted => throw _privateConstructorUsedError;
  @JsonKey(name: 'IsComplete')
  bool? get isComplete => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryCountSaleSaveResultCopyWith<InventoryCountSaleSaveResult>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryCountSaleSaveResultCopyWith<$Res> {
  factory $InventoryCountSaleSaveResultCopyWith(
          InventoryCountSaleSaveResult value,
          $Res Function(InventoryCountSaleSaveResult) then) =
      _$InventoryCountSaleSaveResultCopyWithImpl<$Res,
          InventoryCountSaleSaveResult>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'WareHouseID') int? warehouseId,
      @JsonKey(name: 'EmployeeID') int? employeeId,
      @JsonKey(name: 'DateCount') String? dateCount,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'CreatedDate') String? createdDate,
      @JsonKey(name: 'CreatedBy') String? createdBy,
      @JsonKey(name: 'UpdatedDate') String? updatedDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy,
      @JsonKey(name: 'IsDeleted') bool? isDeleted,
      @JsonKey(name: 'IsComplete') bool? isComplete});
}

/// @nodoc
class _$InventoryCountSaleSaveResultCopyWithImpl<$Res,
        $Val extends InventoryCountSaleSaveResult>
    implements $InventoryCountSaleSaveResultCopyWith<$Res> {
  _$InventoryCountSaleSaveResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? warehouseId = freezed,
    Object? employeeId = freezed,
    Object? dateCount = freezed,
    Object? note = freezed,
    Object? createdDate = freezed,
    Object? createdBy = freezed,
    Object? updatedDate = freezed,
    Object? updatedBy = freezed,
    Object? isDeleted = freezed,
    Object? isComplete = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      employeeId: freezed == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int?,
      dateCount: freezed == dateCount
          ? _value.dateCount
          : dateCount // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdDate: freezed == createdDate
          ? _value.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
      isComplete: freezed == isComplete
          ? _value.isComplete
          : isComplete // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryCountSaleSaveResultImplCopyWith<$Res>
    implements $InventoryCountSaleSaveResultCopyWith<$Res> {
  factory _$$InventoryCountSaleSaveResultImplCopyWith(
          _$InventoryCountSaleSaveResultImpl value,
          $Res Function(_$InventoryCountSaleSaveResultImpl) then) =
      __$$InventoryCountSaleSaveResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'WareHouseID') int? warehouseId,
      @JsonKey(name: 'EmployeeID') int? employeeId,
      @JsonKey(name: 'DateCount') String? dateCount,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'CreatedDate') String? createdDate,
      @JsonKey(name: 'CreatedBy') String? createdBy,
      @JsonKey(name: 'UpdatedDate') String? updatedDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy,
      @JsonKey(name: 'IsDeleted') bool? isDeleted,
      @JsonKey(name: 'IsComplete') bool? isComplete});
}

/// @nodoc
class __$$InventoryCountSaleSaveResultImplCopyWithImpl<$Res>
    extends _$InventoryCountSaleSaveResultCopyWithImpl<$Res,
        _$InventoryCountSaleSaveResultImpl>
    implements _$$InventoryCountSaleSaveResultImplCopyWith<$Res> {
  __$$InventoryCountSaleSaveResultImplCopyWithImpl(
      _$InventoryCountSaleSaveResultImpl _value,
      $Res Function(_$InventoryCountSaleSaveResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? warehouseId = freezed,
    Object? employeeId = freezed,
    Object? dateCount = freezed,
    Object? note = freezed,
    Object? createdDate = freezed,
    Object? createdBy = freezed,
    Object? updatedDate = freezed,
    Object? updatedBy = freezed,
    Object? isDeleted = freezed,
    Object? isComplete = freezed,
  }) {
    return _then(_$InventoryCountSaleSaveResultImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      employeeId: freezed == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int?,
      dateCount: freezed == dateCount
          ? _value.dateCount
          : dateCount // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdDate: freezed == createdDate
          ? _value.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
      isComplete: freezed == isComplete
          ? _value.isComplete
          : isComplete // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryCountSaleSaveResultImpl
    implements _InventoryCountSaleSaveResult {
  const _$InventoryCountSaleSaveResultImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'Code') this.code,
      @JsonKey(name: 'Name') this.name,
      @JsonKey(name: 'WareHouseID') this.warehouseId,
      @JsonKey(name: 'EmployeeID') this.employeeId,
      @JsonKey(name: 'DateCount') this.dateCount,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'CreatedDate') this.createdDate,
      @JsonKey(name: 'CreatedBy') this.createdBy,
      @JsonKey(name: 'UpdatedDate') this.updatedDate,
      @JsonKey(name: 'UpdatedBy') this.updatedBy,
      @JsonKey(name: 'IsDeleted') this.isDeleted,
      @JsonKey(name: 'IsComplete') this.isComplete});

  factory _$InventoryCountSaleSaveResultImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryCountSaleSaveResultImplFromJson(json);

  @override
  @JsonKey(name: 'ID')
  final int? id;
  @override
  @JsonKey(name: 'Code')
  final String? code;
  @override
  @JsonKey(name: 'Name')
  final String? name;
  @override
  @JsonKey(name: 'WareHouseID')
  final int? warehouseId;
  @override
  @JsonKey(name: 'EmployeeID')
  final int? employeeId;
  @override
  @JsonKey(name: 'DateCount')
  final String? dateCount;
  @override
  @JsonKey(name: 'Note')
  final String? note;
  @override
  @JsonKey(name: 'CreatedDate')
  final String? createdDate;
  @override
  @JsonKey(name: 'CreatedBy')
  final String? createdBy;
  @override
  @JsonKey(name: 'UpdatedDate')
  final String? updatedDate;
  @override
  @JsonKey(name: 'UpdatedBy')
  final String? updatedBy;
  @override
  @JsonKey(name: 'IsDeleted')
  final bool? isDeleted;
  @override
  @JsonKey(name: 'IsComplete')
  final bool? isComplete;

  @override
  String toString() {
    return 'InventoryCountSaleSaveResult(id: $id, code: $code, name: $name, warehouseId: $warehouseId, employeeId: $employeeId, dateCount: $dateCount, note: $note, createdDate: $createdDate, createdBy: $createdBy, updatedDate: $updatedDate, updatedBy: $updatedBy, isDeleted: $isDeleted, isComplete: $isComplete)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryCountSaleSaveResultImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.dateCount, dateCount) ||
                other.dateCount == dateCount) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.isComplete, isComplete) ||
                other.isComplete == isComplete));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      code,
      name,
      warehouseId,
      employeeId,
      dateCount,
      note,
      createdDate,
      createdBy,
      updatedDate,
      updatedBy,
      isDeleted,
      isComplete);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryCountSaleSaveResultImplCopyWith<
          _$InventoryCountSaleSaveResultImpl>
      get copyWith => __$$InventoryCountSaleSaveResultImplCopyWithImpl<
          _$InventoryCountSaleSaveResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryCountSaleSaveResultImplToJson(
      this,
    );
  }
}

abstract class _InventoryCountSaleSaveResult
    implements InventoryCountSaleSaveResult {
  const factory _InventoryCountSaleSaveResult(
          {@JsonKey(name: 'ID') final int? id,
          @JsonKey(name: 'Code') final String? code,
          @JsonKey(name: 'Name') final String? name,
          @JsonKey(name: 'WareHouseID') final int? warehouseId,
          @JsonKey(name: 'EmployeeID') final int? employeeId,
          @JsonKey(name: 'DateCount') final String? dateCount,
          @JsonKey(name: 'Note') final String? note,
          @JsonKey(name: 'CreatedDate') final String? createdDate,
          @JsonKey(name: 'CreatedBy') final String? createdBy,
          @JsonKey(name: 'UpdatedDate') final String? updatedDate,
          @JsonKey(name: 'UpdatedBy') final String? updatedBy,
          @JsonKey(name: 'IsDeleted') final bool? isDeleted,
          @JsonKey(name: 'IsComplete') final bool? isComplete}) =
      _$InventoryCountSaleSaveResultImpl;

  factory _InventoryCountSaleSaveResult.fromJson(Map<String, dynamic> json) =
      _$InventoryCountSaleSaveResultImpl.fromJson;

  @override
  @JsonKey(name: 'ID')
  int? get id;
  @override
  @JsonKey(name: 'Code')
  String? get code;
  @override
  @JsonKey(name: 'Name')
  String? get name;
  @override
  @JsonKey(name: 'WareHouseID')
  int? get warehouseId;
  @override
  @JsonKey(name: 'EmployeeID')
  int? get employeeId;
  @override
  @JsonKey(name: 'DateCount')
  String? get dateCount;
  @override
  @JsonKey(name: 'Note')
  String? get note;
  @override
  @JsonKey(name: 'CreatedDate')
  String? get createdDate;
  @override
  @JsonKey(name: 'CreatedBy')
  String? get createdBy;
  @override
  @JsonKey(name: 'UpdatedDate')
  String? get updatedDate;
  @override
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy;
  @override
  @JsonKey(name: 'IsDeleted')
  bool? get isDeleted;
  @override
  @JsonKey(name: 'IsComplete')
  bool? get isComplete;
  @override
  @JsonKey(ignore: true)
  _$$InventoryCountSaleSaveResultImplCopyWith<
          _$InventoryCountSaleSaveResultImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryCountSaleDetail _$InventoryCountSaleDetailFromJson(
    Map<String, dynamic> json) {
  return _InventoryCountSaleDetail.fromJson(json);
}

/// @nodoc
mixin _$InventoryCountSaleDetail {
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'Code')
  String? get code => throw _privateConstructorUsedError;
  @JsonKey(name: 'Name')
  String? get name => throw _privateConstructorUsedError;

  /// Id kho thực hiện kiểm kê (khớp `ID` của API `get-warehouses`).
  @JsonKey(name: 'WareHouseID')
  int? get warehouseId => throw _privateConstructorUsedError;
  @JsonKey(name: 'EmployeeID')
  int? get employeeId => throw _privateConstructorUsedError;

  /// Id nhóm sản phẩm của đợt kiểm kê (null = toàn kho).
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId => throw _privateConstructorUsedError;
  @JsonKey(name: 'DateCount')
  String? get dateCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;
  @JsonKey(name: 'CreatedDate')
  String? get createdDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'CreatedBy')
  String? get createdBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedDate')
  String? get updatedDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'IsDeleted')
  bool? get isDeleted => throw _privateConstructorUsedError;
  @JsonKey(name: 'IsComplete')
  bool? get isComplete => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryCountSaleDetailCopyWith<InventoryCountSaleDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryCountSaleDetailCopyWith<$Res> {
  factory $InventoryCountSaleDetailCopyWith(InventoryCountSaleDetail value,
          $Res Function(InventoryCountSaleDetail) then) =
      _$InventoryCountSaleDetailCopyWithImpl<$Res, InventoryCountSaleDetail>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'WareHouseID') int? warehouseId,
      @JsonKey(name: 'EmployeeID') int? employeeId,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'DateCount') String? dateCount,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'CreatedDate') String? createdDate,
      @JsonKey(name: 'CreatedBy') String? createdBy,
      @JsonKey(name: 'UpdatedDate') String? updatedDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy,
      @JsonKey(name: 'IsDeleted') bool? isDeleted,
      @JsonKey(name: 'IsComplete') bool? isComplete});
}

/// @nodoc
class _$InventoryCountSaleDetailCopyWithImpl<$Res,
        $Val extends InventoryCountSaleDetail>
    implements $InventoryCountSaleDetailCopyWith<$Res> {
  _$InventoryCountSaleDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? warehouseId = freezed,
    Object? employeeId = freezed,
    Object? productGroupId = freezed,
    Object? dateCount = freezed,
    Object? note = freezed,
    Object? createdDate = freezed,
    Object? createdBy = freezed,
    Object? updatedDate = freezed,
    Object? updatedBy = freezed,
    Object? isDeleted = freezed,
    Object? isComplete = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      employeeId: freezed == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      dateCount: freezed == dateCount
          ? _value.dateCount
          : dateCount // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdDate: freezed == createdDate
          ? _value.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
      isComplete: freezed == isComplete
          ? _value.isComplete
          : isComplete // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryCountSaleDetailImplCopyWith<$Res>
    implements $InventoryCountSaleDetailCopyWith<$Res> {
  factory _$$InventoryCountSaleDetailImplCopyWith(
          _$InventoryCountSaleDetailImpl value,
          $Res Function(_$InventoryCountSaleDetailImpl) then) =
      __$$InventoryCountSaleDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'WareHouseID') int? warehouseId,
      @JsonKey(name: 'EmployeeID') int? employeeId,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'DateCount') String? dateCount,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'CreatedDate') String? createdDate,
      @JsonKey(name: 'CreatedBy') String? createdBy,
      @JsonKey(name: 'UpdatedDate') String? updatedDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy,
      @JsonKey(name: 'IsDeleted') bool? isDeleted,
      @JsonKey(name: 'IsComplete') bool? isComplete});
}

/// @nodoc
class __$$InventoryCountSaleDetailImplCopyWithImpl<$Res>
    extends _$InventoryCountSaleDetailCopyWithImpl<$Res,
        _$InventoryCountSaleDetailImpl>
    implements _$$InventoryCountSaleDetailImplCopyWith<$Res> {
  __$$InventoryCountSaleDetailImplCopyWithImpl(
      _$InventoryCountSaleDetailImpl _value,
      $Res Function(_$InventoryCountSaleDetailImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? warehouseId = freezed,
    Object? employeeId = freezed,
    Object? productGroupId = freezed,
    Object? dateCount = freezed,
    Object? note = freezed,
    Object? createdDate = freezed,
    Object? createdBy = freezed,
    Object? updatedDate = freezed,
    Object? updatedBy = freezed,
    Object? isDeleted = freezed,
    Object? isComplete = freezed,
  }) {
    return _then(_$InventoryCountSaleDetailImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      employeeId: freezed == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      dateCount: freezed == dateCount
          ? _value.dateCount
          : dateCount // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdDate: freezed == createdDate
          ? _value.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
      isComplete: freezed == isComplete
          ? _value.isComplete
          : isComplete // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryCountSaleDetailImpl implements _InventoryCountSaleDetail {
  const _$InventoryCountSaleDetailImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'Code') this.code,
      @JsonKey(name: 'Name') this.name,
      @JsonKey(name: 'WareHouseID') this.warehouseId,
      @JsonKey(name: 'EmployeeID') this.employeeId,
      @JsonKey(name: 'ProductGroupID') this.productGroupId,
      @JsonKey(name: 'DateCount') this.dateCount,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'CreatedDate') this.createdDate,
      @JsonKey(name: 'CreatedBy') this.createdBy,
      @JsonKey(name: 'UpdatedDate') this.updatedDate,
      @JsonKey(name: 'UpdatedBy') this.updatedBy,
      @JsonKey(name: 'IsDeleted') this.isDeleted,
      @JsonKey(name: 'IsComplete') this.isComplete});

  factory _$InventoryCountSaleDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$InventoryCountSaleDetailImplFromJson(json);

  @override
  @JsonKey(name: 'ID')
  final int? id;
  @override
  @JsonKey(name: 'Code')
  final String? code;
  @override
  @JsonKey(name: 'Name')
  final String? name;

  /// Id kho thực hiện kiểm kê (khớp `ID` của API `get-warehouses`).
  @override
  @JsonKey(name: 'WareHouseID')
  final int? warehouseId;
  @override
  @JsonKey(name: 'EmployeeID')
  final int? employeeId;

  /// Id nhóm sản phẩm của đợt kiểm kê (null = toàn kho).
  @override
  @JsonKey(name: 'ProductGroupID')
  final int? productGroupId;
  @override
  @JsonKey(name: 'DateCount')
  final String? dateCount;
  @override
  @JsonKey(name: 'Note')
  final String? note;
  @override
  @JsonKey(name: 'CreatedDate')
  final String? createdDate;
  @override
  @JsonKey(name: 'CreatedBy')
  final String? createdBy;
  @override
  @JsonKey(name: 'UpdatedDate')
  final String? updatedDate;
  @override
  @JsonKey(name: 'UpdatedBy')
  final String? updatedBy;
  @override
  @JsonKey(name: 'IsDeleted')
  final bool? isDeleted;
  @override
  @JsonKey(name: 'IsComplete')
  final bool? isComplete;

  @override
  String toString() {
    return 'InventoryCountSaleDetail(id: $id, code: $code, name: $name, warehouseId: $warehouseId, employeeId: $employeeId, productGroupId: $productGroupId, dateCount: $dateCount, note: $note, createdDate: $createdDate, createdBy: $createdBy, updatedDate: $updatedDate, updatedBy: $updatedBy, isDeleted: $isDeleted, isComplete: $isComplete)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryCountSaleDetailImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.productGroupId, productGroupId) ||
                other.productGroupId == productGroupId) &&
            (identical(other.dateCount, dateCount) ||
                other.dateCount == dateCount) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.isComplete, isComplete) ||
                other.isComplete == isComplete));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      code,
      name,
      warehouseId,
      employeeId,
      productGroupId,
      dateCount,
      note,
      createdDate,
      createdBy,
      updatedDate,
      updatedBy,
      isDeleted,
      isComplete);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryCountSaleDetailImplCopyWith<_$InventoryCountSaleDetailImpl>
      get copyWith => __$$InventoryCountSaleDetailImplCopyWithImpl<
          _$InventoryCountSaleDetailImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryCountSaleDetailImplToJson(
      this,
    );
  }
}

abstract class _InventoryCountSaleDetail implements InventoryCountSaleDetail {
  const factory _InventoryCountSaleDetail(
          {@JsonKey(name: 'ID') final int? id,
          @JsonKey(name: 'Code') final String? code,
          @JsonKey(name: 'Name') final String? name,
          @JsonKey(name: 'WareHouseID') final int? warehouseId,
          @JsonKey(name: 'EmployeeID') final int? employeeId,
          @JsonKey(name: 'ProductGroupID') final int? productGroupId,
          @JsonKey(name: 'DateCount') final String? dateCount,
          @JsonKey(name: 'Note') final String? note,
          @JsonKey(name: 'CreatedDate') final String? createdDate,
          @JsonKey(name: 'CreatedBy') final String? createdBy,
          @JsonKey(name: 'UpdatedDate') final String? updatedDate,
          @JsonKey(name: 'UpdatedBy') final String? updatedBy,
          @JsonKey(name: 'IsDeleted') final bool? isDeleted,
          @JsonKey(name: 'IsComplete') final bool? isComplete}) =
      _$InventoryCountSaleDetailImpl;

  factory _InventoryCountSaleDetail.fromJson(Map<String, dynamic> json) =
      _$InventoryCountSaleDetailImpl.fromJson;

  @override
  @JsonKey(name: 'ID')
  int? get id;
  @override
  @JsonKey(name: 'Code')
  String? get code;
  @override
  @JsonKey(name: 'Name')
  String? get name;
  @override

  /// Id kho thực hiện kiểm kê (khớp `ID` của API `get-warehouses`).
  @JsonKey(name: 'WareHouseID')
  int? get warehouseId;
  @override
  @JsonKey(name: 'EmployeeID')
  int? get employeeId;
  @override

  /// Id nhóm sản phẩm của đợt kiểm kê (null = toàn kho).
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId;
  @override
  @JsonKey(name: 'DateCount')
  String? get dateCount;
  @override
  @JsonKey(name: 'Note')
  String? get note;
  @override
  @JsonKey(name: 'CreatedDate')
  String? get createdDate;
  @override
  @JsonKey(name: 'CreatedBy')
  String? get createdBy;
  @override
  @JsonKey(name: 'UpdatedDate')
  String? get updatedDate;
  @override
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy;
  @override
  @JsonKey(name: 'IsDeleted')
  bool? get isDeleted;
  @override
  @JsonKey(name: 'IsComplete')
  bool? get isComplete;
  @override
  @JsonKey(ignore: true)
  _$$InventoryCountSaleDetailImplCopyWith<_$InventoryCountSaleDetailImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryCountSaleSheet _$InventoryCountSaleSheetFromJson(
    Map<String, dynamic> json) {
  return _InventoryCountSaleSheet.fromJson(json);
}

/// @nodoc
mixin _$InventoryCountSaleSheet {
  /// Thông tin đợt kiểm kê.
  @JsonKey(name: 'Master')
  InventoryCountSaleSheetMaster? get master =>
      throw _privateConstructorUsedError;

  /// Danh sách sản phẩm đã kiểm kê.
  @JsonKey(name: 'Items')
  List<InventoryCountSaleSheetItem> get items =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryCountSaleSheetCopyWith<InventoryCountSaleSheet> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryCountSaleSheetCopyWith<$Res> {
  factory $InventoryCountSaleSheetCopyWith(InventoryCountSaleSheet value,
          $Res Function(InventoryCountSaleSheet) then) =
      _$InventoryCountSaleSheetCopyWithImpl<$Res, InventoryCountSaleSheet>;
  @useResult
  $Res call(
      {@JsonKey(name: 'Master') InventoryCountSaleSheetMaster? master,
      @JsonKey(name: 'Items') List<InventoryCountSaleSheetItem> items});

  $InventoryCountSaleSheetMasterCopyWith<$Res>? get master;
}

/// @nodoc
class _$InventoryCountSaleSheetCopyWithImpl<$Res,
        $Val extends InventoryCountSaleSheet>
    implements $InventoryCountSaleSheetCopyWith<$Res> {
  _$InventoryCountSaleSheetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? master = freezed,
    Object? items = null,
  }) {
    return _then(_value.copyWith(
      master: freezed == master
          ? _value.master
          : master // ignore: cast_nullable_to_non_nullable
              as InventoryCountSaleSheetMaster?,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<InventoryCountSaleSheetItem>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $InventoryCountSaleSheetMasterCopyWith<$Res>? get master {
    if (_value.master == null) {
      return null;
    }

    return $InventoryCountSaleSheetMasterCopyWith<$Res>(_value.master!,
        (value) {
      return _then(_value.copyWith(master: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InventoryCountSaleSheetImplCopyWith<$Res>
    implements $InventoryCountSaleSheetCopyWith<$Res> {
  factory _$$InventoryCountSaleSheetImplCopyWith(
          _$InventoryCountSaleSheetImpl value,
          $Res Function(_$InventoryCountSaleSheetImpl) then) =
      __$$InventoryCountSaleSheetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'Master') InventoryCountSaleSheetMaster? master,
      @JsonKey(name: 'Items') List<InventoryCountSaleSheetItem> items});

  @override
  $InventoryCountSaleSheetMasterCopyWith<$Res>? get master;
}

/// @nodoc
class __$$InventoryCountSaleSheetImplCopyWithImpl<$Res>
    extends _$InventoryCountSaleSheetCopyWithImpl<$Res,
        _$InventoryCountSaleSheetImpl>
    implements _$$InventoryCountSaleSheetImplCopyWith<$Res> {
  __$$InventoryCountSaleSheetImplCopyWithImpl(
      _$InventoryCountSaleSheetImpl _value,
      $Res Function(_$InventoryCountSaleSheetImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? master = freezed,
    Object? items = null,
  }) {
    return _then(_$InventoryCountSaleSheetImpl(
      master: freezed == master
          ? _value.master
          : master // ignore: cast_nullable_to_non_nullable
              as InventoryCountSaleSheetMaster?,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<InventoryCountSaleSheetItem>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryCountSaleSheetImpl implements _InventoryCountSaleSheet {
  const _$InventoryCountSaleSheetImpl(
      {@JsonKey(name: 'Master') this.master,
      @JsonKey(name: 'Items')
      final List<InventoryCountSaleSheetItem> items = const []})
      : _items = items;

  factory _$InventoryCountSaleSheetImpl.fromJson(Map<String, dynamic> json) =>
      _$$InventoryCountSaleSheetImplFromJson(json);

  /// Thông tin đợt kiểm kê.
  @override
  @JsonKey(name: 'Master')
  final InventoryCountSaleSheetMaster? master;

  /// Danh sách sản phẩm đã kiểm kê.
  final List<InventoryCountSaleSheetItem> _items;

  /// Danh sách sản phẩm đã kiểm kê.
  @override
  @JsonKey(name: 'Items')
  List<InventoryCountSaleSheetItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'InventoryCountSaleSheet(master: $master, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryCountSaleSheetImpl &&
            (identical(other.master, master) || other.master == master) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, master, const DeepCollectionEquality().hash(_items));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryCountSaleSheetImplCopyWith<_$InventoryCountSaleSheetImpl>
      get copyWith => __$$InventoryCountSaleSheetImplCopyWithImpl<
          _$InventoryCountSaleSheetImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryCountSaleSheetImplToJson(
      this,
    );
  }
}

abstract class _InventoryCountSaleSheet implements InventoryCountSaleSheet {
  const factory _InventoryCountSaleSheet(
          {@JsonKey(name: 'Master') final InventoryCountSaleSheetMaster? master,
          @JsonKey(name: 'Items')
          final List<InventoryCountSaleSheetItem> items}) =
      _$InventoryCountSaleSheetImpl;

  factory _InventoryCountSaleSheet.fromJson(Map<String, dynamic> json) =
      _$InventoryCountSaleSheetImpl.fromJson;

  @override

  /// Thông tin đợt kiểm kê.
  @JsonKey(name: 'Master')
  InventoryCountSaleSheetMaster? get master;
  @override

  /// Danh sách sản phẩm đã kiểm kê.
  @JsonKey(name: 'Items')
  List<InventoryCountSaleSheetItem> get items;
  @override
  @JsonKey(ignore: true)
  _$$InventoryCountSaleSheetImplCopyWith<_$InventoryCountSaleSheetImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryCountSaleSheetMaster _$InventoryCountSaleSheetMasterFromJson(
    Map<String, dynamic> json) {
  return _InventoryCountSaleSheetMaster.fromJson(json);
}

/// @nodoc
mixin _$InventoryCountSaleSheetMaster {
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'Code')
  String? get code => throw _privateConstructorUsedError;
  @JsonKey(name: 'Name')
  String? get name => throw _privateConstructorUsedError;

  /// Id kho thực hiện kiểm kê (khớp `ID` của API `get-warehouses`).
  @JsonKey(name: 'WareHouseID')
  int? get warehouseId => throw _privateConstructorUsedError;
  @JsonKey(name: 'WarehouseName')
  String? get warehouseName => throw _privateConstructorUsedError;

  /// Id nhóm sản phẩm của đợt (null = kiểm kê tất cả nhóm).
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId => throw _privateConstructorUsedError;

  /// Tên nhóm sản phẩm của đợt (vd. `VISION`, `Tất cả`).
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName => throw _privateConstructorUsedError;
  @JsonKey(name: 'EmployeeID')
  int? get employeeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'EmployeeName')
  String? get employeeName => throw _privateConstructorUsedError;
  @JsonKey(name: 'EmployeeCode')
  String? get employeeCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'DateCount')
  String? get dateCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;
  @JsonKey(name: 'CreatedDate')
  String? get createdDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'CreatedBy')
  String? get createdBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedDate')
  String? get updatedDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'IsDeleted')
  bool? get isDeleted => throw _privateConstructorUsedError;
  @JsonKey(name: 'IsComplete')
  bool? get isComplete => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryCountSaleSheetMasterCopyWith<InventoryCountSaleSheetMaster>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryCountSaleSheetMasterCopyWith<$Res> {
  factory $InventoryCountSaleSheetMasterCopyWith(
          InventoryCountSaleSheetMaster value,
          $Res Function(InventoryCountSaleSheetMaster) then) =
      _$InventoryCountSaleSheetMasterCopyWithImpl<$Res,
          InventoryCountSaleSheetMaster>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'WareHouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseName') String? warehouseName,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'EmployeeID') int? employeeId,
      @JsonKey(name: 'EmployeeName') String? employeeName,
      @JsonKey(name: 'EmployeeCode') String? employeeCode,
      @JsonKey(name: 'DateCount') String? dateCount,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'CreatedDate') String? createdDate,
      @JsonKey(name: 'CreatedBy') String? createdBy,
      @JsonKey(name: 'UpdatedDate') String? updatedDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy,
      @JsonKey(name: 'IsDeleted') bool? isDeleted,
      @JsonKey(name: 'IsComplete') bool? isComplete});
}

/// @nodoc
class _$InventoryCountSaleSheetMasterCopyWithImpl<$Res,
        $Val extends InventoryCountSaleSheetMaster>
    implements $InventoryCountSaleSheetMasterCopyWith<$Res> {
  _$InventoryCountSaleSheetMasterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? warehouseId = freezed,
    Object? warehouseName = freezed,
    Object? productGroupId = freezed,
    Object? productGroupName = freezed,
    Object? employeeId = freezed,
    Object? employeeName = freezed,
    Object? employeeCode = freezed,
    Object? dateCount = freezed,
    Object? note = freezed,
    Object? createdDate = freezed,
    Object? createdBy = freezed,
    Object? updatedDate = freezed,
    Object? updatedBy = freezed,
    Object? isDeleted = freezed,
    Object? isComplete = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseName: freezed == warehouseName
          ? _value.warehouseName
          : warehouseName // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      employeeId: freezed == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int?,
      employeeName: freezed == employeeName
          ? _value.employeeName
          : employeeName // ignore: cast_nullable_to_non_nullable
              as String?,
      employeeCode: freezed == employeeCode
          ? _value.employeeCode
          : employeeCode // ignore: cast_nullable_to_non_nullable
              as String?,
      dateCount: freezed == dateCount
          ? _value.dateCount
          : dateCount // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdDate: freezed == createdDate
          ? _value.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
      isComplete: freezed == isComplete
          ? _value.isComplete
          : isComplete // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryCountSaleSheetMasterImplCopyWith<$Res>
    implements $InventoryCountSaleSheetMasterCopyWith<$Res> {
  factory _$$InventoryCountSaleSheetMasterImplCopyWith(
          _$InventoryCountSaleSheetMasterImpl value,
          $Res Function(_$InventoryCountSaleSheetMasterImpl) then) =
      __$$InventoryCountSaleSheetMasterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'WareHouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseName') String? warehouseName,
      @JsonKey(name: 'ProductGroupID') int? productGroupId,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'EmployeeID') int? employeeId,
      @JsonKey(name: 'EmployeeName') String? employeeName,
      @JsonKey(name: 'EmployeeCode') String? employeeCode,
      @JsonKey(name: 'DateCount') String? dateCount,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'CreatedDate') String? createdDate,
      @JsonKey(name: 'CreatedBy') String? createdBy,
      @JsonKey(name: 'UpdatedDate') String? updatedDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy,
      @JsonKey(name: 'IsDeleted') bool? isDeleted,
      @JsonKey(name: 'IsComplete') bool? isComplete});
}

/// @nodoc
class __$$InventoryCountSaleSheetMasterImplCopyWithImpl<$Res>
    extends _$InventoryCountSaleSheetMasterCopyWithImpl<$Res,
        _$InventoryCountSaleSheetMasterImpl>
    implements _$$InventoryCountSaleSheetMasterImplCopyWith<$Res> {
  __$$InventoryCountSaleSheetMasterImplCopyWithImpl(
      _$InventoryCountSaleSheetMasterImpl _value,
      $Res Function(_$InventoryCountSaleSheetMasterImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? warehouseId = freezed,
    Object? warehouseName = freezed,
    Object? productGroupId = freezed,
    Object? productGroupName = freezed,
    Object? employeeId = freezed,
    Object? employeeName = freezed,
    Object? employeeCode = freezed,
    Object? dateCount = freezed,
    Object? note = freezed,
    Object? createdDate = freezed,
    Object? createdBy = freezed,
    Object? updatedDate = freezed,
    Object? updatedBy = freezed,
    Object? isDeleted = freezed,
    Object? isComplete = freezed,
  }) {
    return _then(_$InventoryCountSaleSheetMasterImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseName: freezed == warehouseName
          ? _value.warehouseName
          : warehouseName // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupId: freezed == productGroupId
          ? _value.productGroupId
          : productGroupId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      employeeId: freezed == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int?,
      employeeName: freezed == employeeName
          ? _value.employeeName
          : employeeName // ignore: cast_nullable_to_non_nullable
              as String?,
      employeeCode: freezed == employeeCode
          ? _value.employeeCode
          : employeeCode // ignore: cast_nullable_to_non_nullable
              as String?,
      dateCount: freezed == dateCount
          ? _value.dateCount
          : dateCount // ignore: cast_nullable_to_non_nullable
              as String?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdDate: freezed == createdDate
          ? _value.createdDate
          : createdDate // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeleted: freezed == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool?,
      isComplete: freezed == isComplete
          ? _value.isComplete
          : isComplete // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryCountSaleSheetMasterImpl
    implements _InventoryCountSaleSheetMaster {
  const _$InventoryCountSaleSheetMasterImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'Code') this.code,
      @JsonKey(name: 'Name') this.name,
      @JsonKey(name: 'WareHouseID') this.warehouseId,
      @JsonKey(name: 'WarehouseName') this.warehouseName,
      @JsonKey(name: 'ProductGroupID') this.productGroupId,
      @JsonKey(name: 'ProductGroupName') this.productGroupName,
      @JsonKey(name: 'EmployeeID') this.employeeId,
      @JsonKey(name: 'EmployeeName') this.employeeName,
      @JsonKey(name: 'EmployeeCode') this.employeeCode,
      @JsonKey(name: 'DateCount') this.dateCount,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'CreatedDate') this.createdDate,
      @JsonKey(name: 'CreatedBy') this.createdBy,
      @JsonKey(name: 'UpdatedDate') this.updatedDate,
      @JsonKey(name: 'UpdatedBy') this.updatedBy,
      @JsonKey(name: 'IsDeleted') this.isDeleted,
      @JsonKey(name: 'IsComplete') this.isComplete});

  factory _$InventoryCountSaleSheetMasterImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryCountSaleSheetMasterImplFromJson(json);

  @override
  @JsonKey(name: 'ID')
  final int? id;
  @override
  @JsonKey(name: 'Code')
  final String? code;
  @override
  @JsonKey(name: 'Name')
  final String? name;

  /// Id kho thực hiện kiểm kê (khớp `ID` của API `get-warehouses`).
  @override
  @JsonKey(name: 'WareHouseID')
  final int? warehouseId;
  @override
  @JsonKey(name: 'WarehouseName')
  final String? warehouseName;

  /// Id nhóm sản phẩm của đợt (null = kiểm kê tất cả nhóm).
  @override
  @JsonKey(name: 'ProductGroupID')
  final int? productGroupId;

  /// Tên nhóm sản phẩm của đợt (vd. `VISION`, `Tất cả`).
  @override
  @JsonKey(name: 'ProductGroupName')
  final String? productGroupName;
  @override
  @JsonKey(name: 'EmployeeID')
  final int? employeeId;
  @override
  @JsonKey(name: 'EmployeeName')
  final String? employeeName;
  @override
  @JsonKey(name: 'EmployeeCode')
  final String? employeeCode;
  @override
  @JsonKey(name: 'DateCount')
  final String? dateCount;
  @override
  @JsonKey(name: 'Note')
  final String? note;
  @override
  @JsonKey(name: 'CreatedDate')
  final String? createdDate;
  @override
  @JsonKey(name: 'CreatedBy')
  final String? createdBy;
  @override
  @JsonKey(name: 'UpdatedDate')
  final String? updatedDate;
  @override
  @JsonKey(name: 'UpdatedBy')
  final String? updatedBy;
  @override
  @JsonKey(name: 'IsDeleted')
  final bool? isDeleted;
  @override
  @JsonKey(name: 'IsComplete')
  final bool? isComplete;

  @override
  String toString() {
    return 'InventoryCountSaleSheetMaster(id: $id, code: $code, name: $name, warehouseId: $warehouseId, warehouseName: $warehouseName, productGroupId: $productGroupId, productGroupName: $productGroupName, employeeId: $employeeId, employeeName: $employeeName, employeeCode: $employeeCode, dateCount: $dateCount, note: $note, createdDate: $createdDate, createdBy: $createdBy, updatedDate: $updatedDate, updatedBy: $updatedBy, isDeleted: $isDeleted, isComplete: $isComplete)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryCountSaleSheetMasterImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.warehouseName, warehouseName) ||
                other.warehouseName == warehouseName) &&
            (identical(other.productGroupId, productGroupId) ||
                other.productGroupId == productGroupId) &&
            (identical(other.productGroupName, productGroupName) ||
                other.productGroupName == productGroupName) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            (identical(other.employeeCode, employeeCode) ||
                other.employeeCode == employeeCode) &&
            (identical(other.dateCount, dateCount) ||
                other.dateCount == dateCount) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.isComplete, isComplete) ||
                other.isComplete == isComplete));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      code,
      name,
      warehouseId,
      warehouseName,
      productGroupId,
      productGroupName,
      employeeId,
      employeeName,
      employeeCode,
      dateCount,
      note,
      createdDate,
      createdBy,
      updatedDate,
      updatedBy,
      isDeleted,
      isComplete);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryCountSaleSheetMasterImplCopyWith<
          _$InventoryCountSaleSheetMasterImpl>
      get copyWith => __$$InventoryCountSaleSheetMasterImplCopyWithImpl<
          _$InventoryCountSaleSheetMasterImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryCountSaleSheetMasterImplToJson(
      this,
    );
  }
}

abstract class _InventoryCountSaleSheetMaster
    implements InventoryCountSaleSheetMaster {
  const factory _InventoryCountSaleSheetMaster(
          {@JsonKey(name: 'ID') final int? id,
          @JsonKey(name: 'Code') final String? code,
          @JsonKey(name: 'Name') final String? name,
          @JsonKey(name: 'WareHouseID') final int? warehouseId,
          @JsonKey(name: 'WarehouseName') final String? warehouseName,
          @JsonKey(name: 'ProductGroupID') final int? productGroupId,
          @JsonKey(name: 'ProductGroupName') final String? productGroupName,
          @JsonKey(name: 'EmployeeID') final int? employeeId,
          @JsonKey(name: 'EmployeeName') final String? employeeName,
          @JsonKey(name: 'EmployeeCode') final String? employeeCode,
          @JsonKey(name: 'DateCount') final String? dateCount,
          @JsonKey(name: 'Note') final String? note,
          @JsonKey(name: 'CreatedDate') final String? createdDate,
          @JsonKey(name: 'CreatedBy') final String? createdBy,
          @JsonKey(name: 'UpdatedDate') final String? updatedDate,
          @JsonKey(name: 'UpdatedBy') final String? updatedBy,
          @JsonKey(name: 'IsDeleted') final bool? isDeleted,
          @JsonKey(name: 'IsComplete') final bool? isComplete}) =
      _$InventoryCountSaleSheetMasterImpl;

  factory _InventoryCountSaleSheetMaster.fromJson(Map<String, dynamic> json) =
      _$InventoryCountSaleSheetMasterImpl.fromJson;

  @override
  @JsonKey(name: 'ID')
  int? get id;
  @override
  @JsonKey(name: 'Code')
  String? get code;
  @override
  @JsonKey(name: 'Name')
  String? get name;
  @override

  /// Id kho thực hiện kiểm kê (khớp `ID` của API `get-warehouses`).
  @JsonKey(name: 'WareHouseID')
  int? get warehouseId;
  @override
  @JsonKey(name: 'WarehouseName')
  String? get warehouseName;
  @override

  /// Id nhóm sản phẩm của đợt (null = kiểm kê tất cả nhóm).
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupId;
  @override

  /// Tên nhóm sản phẩm của đợt (vd. `VISION`, `Tất cả`).
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName;
  @override
  @JsonKey(name: 'EmployeeID')
  int? get employeeId;
  @override
  @JsonKey(name: 'EmployeeName')
  String? get employeeName;
  @override
  @JsonKey(name: 'EmployeeCode')
  String? get employeeCode;
  @override
  @JsonKey(name: 'DateCount')
  String? get dateCount;
  @override
  @JsonKey(name: 'Note')
  String? get note;
  @override
  @JsonKey(name: 'CreatedDate')
  String? get createdDate;
  @override
  @JsonKey(name: 'CreatedBy')
  String? get createdBy;
  @override
  @JsonKey(name: 'UpdatedDate')
  String? get updatedDate;
  @override
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy;
  @override
  @JsonKey(name: 'IsDeleted')
  bool? get isDeleted;
  @override
  @JsonKey(name: 'IsComplete')
  bool? get isComplete;
  @override
  @JsonKey(ignore: true)
  _$$InventoryCountSaleSheetMasterImplCopyWith<
          _$InventoryCountSaleSheetMasterImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryCheckSaleWarehouse _$InventoryCheckSaleWarehouseFromJson(
    Map<String, dynamic> json) {
  return _InventoryCheckSaleWarehouse.fromJson(json);
}

/// @nodoc
mixin _$InventoryCheckSaleWarehouse {
  /// Id kho (khớp `WarehouseID` của đợt kiểm kê).
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Mã kho (vd. `HN`, `HCM`, `BN`).
  @JsonKey(name: 'WarehouseCode')
  String? get warehouseCode => throw _privateConstructorUsedError;

  /// Tên kho (vd. `KHO HN`).
  @JsonKey(name: 'WarehouseName')
  String? get warehouseName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryCheckSaleWarehouseCopyWith<InventoryCheckSaleWarehouse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryCheckSaleWarehouseCopyWith<$Res> {
  factory $InventoryCheckSaleWarehouseCopyWith(
          InventoryCheckSaleWarehouse value,
          $Res Function(InventoryCheckSaleWarehouse) then) =
      _$InventoryCheckSaleWarehouseCopyWithImpl<$Res,
          InventoryCheckSaleWarehouse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'WarehouseCode') String? warehouseCode,
      @JsonKey(name: 'WarehouseName') String? warehouseName});
}

/// @nodoc
class _$InventoryCheckSaleWarehouseCopyWithImpl<$Res,
        $Val extends InventoryCheckSaleWarehouse>
    implements $InventoryCheckSaleWarehouseCopyWith<$Res> {
  _$InventoryCheckSaleWarehouseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? warehouseCode = freezed,
    Object? warehouseName = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseCode: freezed == warehouseCode
          ? _value.warehouseCode
          : warehouseCode // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseName: freezed == warehouseName
          ? _value.warehouseName
          : warehouseName // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryCheckSaleWarehouseImplCopyWith<$Res>
    implements $InventoryCheckSaleWarehouseCopyWith<$Res> {
  factory _$$InventoryCheckSaleWarehouseImplCopyWith(
          _$InventoryCheckSaleWarehouseImpl value,
          $Res Function(_$InventoryCheckSaleWarehouseImpl) then) =
      __$$InventoryCheckSaleWarehouseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'WarehouseCode') String? warehouseCode,
      @JsonKey(name: 'WarehouseName') String? warehouseName});
}

/// @nodoc
class __$$InventoryCheckSaleWarehouseImplCopyWithImpl<$Res>
    extends _$InventoryCheckSaleWarehouseCopyWithImpl<$Res,
        _$InventoryCheckSaleWarehouseImpl>
    implements _$$InventoryCheckSaleWarehouseImplCopyWith<$Res> {
  __$$InventoryCheckSaleWarehouseImplCopyWithImpl(
      _$InventoryCheckSaleWarehouseImpl _value,
      $Res Function(_$InventoryCheckSaleWarehouseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? warehouseCode = freezed,
    Object? warehouseName = freezed,
  }) {
    return _then(_$InventoryCheckSaleWarehouseImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseCode: freezed == warehouseCode
          ? _value.warehouseCode
          : warehouseCode // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseName: freezed == warehouseName
          ? _value.warehouseName
          : warehouseName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryCheckSaleWarehouseImpl
    implements _InventoryCheckSaleWarehouse {
  const _$InventoryCheckSaleWarehouseImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'WarehouseCode') this.warehouseCode,
      @JsonKey(name: 'WarehouseName') this.warehouseName});

  factory _$InventoryCheckSaleWarehouseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryCheckSaleWarehouseImplFromJson(json);

  /// Id kho (khớp `WarehouseID` của đợt kiểm kê).
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Mã kho (vd. `HN`, `HCM`, `BN`).
  @override
  @JsonKey(name: 'WarehouseCode')
  final String? warehouseCode;

  /// Tên kho (vd. `KHO HN`).
  @override
  @JsonKey(name: 'WarehouseName')
  final String? warehouseName;

  @override
  String toString() {
    return 'InventoryCheckSaleWarehouse(id: $id, warehouseCode: $warehouseCode, warehouseName: $warehouseName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryCheckSaleWarehouseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.warehouseCode, warehouseCode) ||
                other.warehouseCode == warehouseCode) &&
            (identical(other.warehouseName, warehouseName) ||
                other.warehouseName == warehouseName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, warehouseCode, warehouseName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryCheckSaleWarehouseImplCopyWith<_$InventoryCheckSaleWarehouseImpl>
      get copyWith => __$$InventoryCheckSaleWarehouseImplCopyWithImpl<
          _$InventoryCheckSaleWarehouseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryCheckSaleWarehouseImplToJson(
      this,
    );
  }
}

abstract class _InventoryCheckSaleWarehouse
    implements InventoryCheckSaleWarehouse {
  const factory _InventoryCheckSaleWarehouse(
          {@JsonKey(name: 'ID') final int? id,
          @JsonKey(name: 'WarehouseCode') final String? warehouseCode,
          @JsonKey(name: 'WarehouseName') final String? warehouseName}) =
      _$InventoryCheckSaleWarehouseImpl;

  factory _InventoryCheckSaleWarehouse.fromJson(Map<String, dynamic> json) =
      _$InventoryCheckSaleWarehouseImpl.fromJson;

  @override

  /// Id kho (khớp `WarehouseID` của đợt kiểm kê).
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Mã kho (vd. `HN`, `HCM`, `BN`).
  @JsonKey(name: 'WarehouseCode')
  String? get warehouseCode;
  @override

  /// Tên kho (vd. `KHO HN`).
  @JsonKey(name: 'WarehouseName')
  String? get warehouseName;
  @override
  @JsonKey(ignore: true)
  _$$InventoryCheckSaleWarehouseImplCopyWith<_$InventoryCheckSaleWarehouseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryCheckSaleProductGroup _$InventoryCheckSaleProductGroupFromJson(
    Map<String, dynamic> json) {
  return _InventoryCheckSaleProductGroup.fromJson(json);
}

/// @nodoc
mixin _$InventoryCheckSaleProductGroup {
  /// Id nhóm sản phẩm (khớp `ProductGroupID` trong payload lưu đợt kiểm kê).
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Mã nhóm sản phẩm (vd. `V`).
  @JsonKey(name: 'ProductGroupID')
  String? get groupCode => throw _privateConstructorUsedError;

  /// Tên nhóm sản phẩm (vd. `VISION`).
  @JsonKey(name: 'ProductGroupName')
  String? get groupName => throw _privateConstructorUsedError;

  /// Nhóm đang hiển thị hay bị ẩn.
  @JsonKey(name: 'IsVisible')
  bool? get isVisible => throw _privateConstructorUsedError;

  /// Id nhân viên phụ trách nhóm.
  @JsonKey(name: 'EmployeeID')
  int? get employeeId => throw _privateConstructorUsedError;

  /// Id nhóm cha (0 = nhóm gốc).
  @JsonKey(name: 'ParentID')
  int? get parentId => throw _privateConstructorUsedError;

  /// Thứ tự hiển thị.
  @JsonKey(name: 'STT')
  int? get stt => throw _privateConstructorUsedError;

  /// Cờ xem của nhóm.
  @JsonKey(name: 'IsView')
  int? get isView => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryCheckSaleProductGroupCopyWith<InventoryCheckSaleProductGroup>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryCheckSaleProductGroupCopyWith<$Res> {
  factory $InventoryCheckSaleProductGroupCopyWith(
          InventoryCheckSaleProductGroup value,
          $Res Function(InventoryCheckSaleProductGroup) then) =
      _$InventoryCheckSaleProductGroupCopyWithImpl<$Res,
          InventoryCheckSaleProductGroup>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'ProductGroupID') String? groupCode,
      @JsonKey(name: 'ProductGroupName') String? groupName,
      @JsonKey(name: 'IsVisible') bool? isVisible,
      @JsonKey(name: 'EmployeeID') int? employeeId,
      @JsonKey(name: 'ParentID') int? parentId,
      @JsonKey(name: 'STT') int? stt,
      @JsonKey(name: 'IsView') int? isView});
}

/// @nodoc
class _$InventoryCheckSaleProductGroupCopyWithImpl<$Res,
        $Val extends InventoryCheckSaleProductGroup>
    implements $InventoryCheckSaleProductGroupCopyWith<$Res> {
  _$InventoryCheckSaleProductGroupCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? groupCode = freezed,
    Object? groupName = freezed,
    Object? isVisible = freezed,
    Object? employeeId = freezed,
    Object? parentId = freezed,
    Object? stt = freezed,
    Object? isView = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      groupCode: freezed == groupCode
          ? _value.groupCode
          : groupCode // ignore: cast_nullable_to_non_nullable
              as String?,
      groupName: freezed == groupName
          ? _value.groupName
          : groupName // ignore: cast_nullable_to_non_nullable
              as String?,
      isVisible: freezed == isVisible
          ? _value.isVisible
          : isVisible // ignore: cast_nullable_to_non_nullable
              as bool?,
      employeeId: freezed == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int?,
      parentId: freezed == parentId
          ? _value.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as int?,
      stt: freezed == stt
          ? _value.stt
          : stt // ignore: cast_nullable_to_non_nullable
              as int?,
      isView: freezed == isView
          ? _value.isView
          : isView // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryCheckSaleProductGroupImplCopyWith<$Res>
    implements $InventoryCheckSaleProductGroupCopyWith<$Res> {
  factory _$$InventoryCheckSaleProductGroupImplCopyWith(
          _$InventoryCheckSaleProductGroupImpl value,
          $Res Function(_$InventoryCheckSaleProductGroupImpl) then) =
      __$$InventoryCheckSaleProductGroupImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'ProductGroupID') String? groupCode,
      @JsonKey(name: 'ProductGroupName') String? groupName,
      @JsonKey(name: 'IsVisible') bool? isVisible,
      @JsonKey(name: 'EmployeeID') int? employeeId,
      @JsonKey(name: 'ParentID') int? parentId,
      @JsonKey(name: 'STT') int? stt,
      @JsonKey(name: 'IsView') int? isView});
}

/// @nodoc
class __$$InventoryCheckSaleProductGroupImplCopyWithImpl<$Res>
    extends _$InventoryCheckSaleProductGroupCopyWithImpl<$Res,
        _$InventoryCheckSaleProductGroupImpl>
    implements _$$InventoryCheckSaleProductGroupImplCopyWith<$Res> {
  __$$InventoryCheckSaleProductGroupImplCopyWithImpl(
      _$InventoryCheckSaleProductGroupImpl _value,
      $Res Function(_$InventoryCheckSaleProductGroupImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? groupCode = freezed,
    Object? groupName = freezed,
    Object? isVisible = freezed,
    Object? employeeId = freezed,
    Object? parentId = freezed,
    Object? stt = freezed,
    Object? isView = freezed,
  }) {
    return _then(_$InventoryCheckSaleProductGroupImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      groupCode: freezed == groupCode
          ? _value.groupCode
          : groupCode // ignore: cast_nullable_to_non_nullable
              as String?,
      groupName: freezed == groupName
          ? _value.groupName
          : groupName // ignore: cast_nullable_to_non_nullable
              as String?,
      isVisible: freezed == isVisible
          ? _value.isVisible
          : isVisible // ignore: cast_nullable_to_non_nullable
              as bool?,
      employeeId: freezed == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as int?,
      parentId: freezed == parentId
          ? _value.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as int?,
      stt: freezed == stt
          ? _value.stt
          : stt // ignore: cast_nullable_to_non_nullable
              as int?,
      isView: freezed == isView
          ? _value.isView
          : isView // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryCheckSaleProductGroupImpl
    implements _InventoryCheckSaleProductGroup {
  const _$InventoryCheckSaleProductGroupImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'ProductGroupID') this.groupCode,
      @JsonKey(name: 'ProductGroupName') this.groupName,
      @JsonKey(name: 'IsVisible') this.isVisible,
      @JsonKey(name: 'EmployeeID') this.employeeId,
      @JsonKey(name: 'ParentID') this.parentId,
      @JsonKey(name: 'STT') this.stt,
      @JsonKey(name: 'IsView') this.isView});

  factory _$InventoryCheckSaleProductGroupImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryCheckSaleProductGroupImplFromJson(json);

  /// Id nhóm sản phẩm (khớp `ProductGroupID` trong payload lưu đợt kiểm kê).
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Mã nhóm sản phẩm (vd. `V`).
  @override
  @JsonKey(name: 'ProductGroupID')
  final String? groupCode;

  /// Tên nhóm sản phẩm (vd. `VISION`).
  @override
  @JsonKey(name: 'ProductGroupName')
  final String? groupName;

  /// Nhóm đang hiển thị hay bị ẩn.
  @override
  @JsonKey(name: 'IsVisible')
  final bool? isVisible;

  /// Id nhân viên phụ trách nhóm.
  @override
  @JsonKey(name: 'EmployeeID')
  final int? employeeId;

  /// Id nhóm cha (0 = nhóm gốc).
  @override
  @JsonKey(name: 'ParentID')
  final int? parentId;

  /// Thứ tự hiển thị.
  @override
  @JsonKey(name: 'STT')
  final int? stt;

  /// Cờ xem của nhóm.
  @override
  @JsonKey(name: 'IsView')
  final int? isView;

  @override
  String toString() {
    return 'InventoryCheckSaleProductGroup(id: $id, groupCode: $groupCode, groupName: $groupName, isVisible: $isVisible, employeeId: $employeeId, parentId: $parentId, stt: $stt, isView: $isView)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryCheckSaleProductGroupImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupCode, groupCode) ||
                other.groupCode == groupCode) &&
            (identical(other.groupName, groupName) ||
                other.groupName == groupName) &&
            (identical(other.isVisible, isVisible) ||
                other.isVisible == isVisible) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.stt, stt) || other.stt == stt) &&
            (identical(other.isView, isView) || other.isView == isView));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, groupCode, groupName,
      isVisible, employeeId, parentId, stt, isView);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryCheckSaleProductGroupImplCopyWith<
          _$InventoryCheckSaleProductGroupImpl>
      get copyWith => __$$InventoryCheckSaleProductGroupImplCopyWithImpl<
          _$InventoryCheckSaleProductGroupImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryCheckSaleProductGroupImplToJson(
      this,
    );
  }
}

abstract class _InventoryCheckSaleProductGroup
    implements InventoryCheckSaleProductGroup {
  const factory _InventoryCheckSaleProductGroup(
          {@JsonKey(name: 'ID') final int? id,
          @JsonKey(name: 'ProductGroupID') final String? groupCode,
          @JsonKey(name: 'ProductGroupName') final String? groupName,
          @JsonKey(name: 'IsVisible') final bool? isVisible,
          @JsonKey(name: 'EmployeeID') final int? employeeId,
          @JsonKey(name: 'ParentID') final int? parentId,
          @JsonKey(name: 'STT') final int? stt,
          @JsonKey(name: 'IsView') final int? isView}) =
      _$InventoryCheckSaleProductGroupImpl;

  factory _InventoryCheckSaleProductGroup.fromJson(Map<String, dynamic> json) =
      _$InventoryCheckSaleProductGroupImpl.fromJson;

  @override

  /// Id nhóm sản phẩm (khớp `ProductGroupID` trong payload lưu đợt kiểm kê).
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Mã nhóm sản phẩm (vd. `V`).
  @JsonKey(name: 'ProductGroupID')
  String? get groupCode;
  @override

  /// Tên nhóm sản phẩm (vd. `VISION`).
  @JsonKey(name: 'ProductGroupName')
  String? get groupName;
  @override

  /// Nhóm đang hiển thị hay bị ẩn.
  @JsonKey(name: 'IsVisible')
  bool? get isVisible;
  @override

  /// Id nhân viên phụ trách nhóm.
  @JsonKey(name: 'EmployeeID')
  int? get employeeId;
  @override

  /// Id nhóm cha (0 = nhóm gốc).
  @JsonKey(name: 'ParentID')
  int? get parentId;
  @override

  /// Thứ tự hiển thị.
  @JsonKey(name: 'STT')
  int? get stt;
  @override

  /// Cờ xem của nhóm.
  @JsonKey(name: 'IsView')
  int? get isView;
  @override
  @JsonKey(ignore: true)
  _$$InventoryCheckSaleProductGroupImplCopyWith<
          _$InventoryCheckSaleProductGroupImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryProductGroupRtcSale _$InventoryProductGroupRtcSaleFromJson(
    Map<String, dynamic> json) {
  return _InventoryProductGroupRtcSale.fromJson(json);
}

/// @nodoc
mixin _$InventoryProductGroupRtcSale {
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Mã nhóm sản phẩm (vd. `N30`).
  @JsonKey(name: 'ProductGroupNo')
  String? get groupNo => throw _privateConstructorUsedError;

  /// Tên nhóm sản phẩm (vd. `CAMERA CARD`).
  @JsonKey(name: 'ProductGroupName')
  String? get groupName => throw _privateConstructorUsedError;

  /// Thứ tự hiển thị.
  @JsonKey(name: 'NumberOrder')
  int? get numberOrder => throw _privateConstructorUsedError;

  /// Id kho chứa nhóm sản phẩm.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  /// Loại kho (1 = kho demo).
  @JsonKey(name: 'WarehouseType')
  int? get warehouseType => throw _privateConstructorUsedError;

  /// Nhóm đã bị xoá hay chưa.
  @JsonKey(name: 'IsDeleted')
  bool get isDeleted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryProductGroupRtcSaleCopyWith<InventoryProductGroupRtcSale>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryProductGroupRtcSaleCopyWith<$Res> {
  factory $InventoryProductGroupRtcSaleCopyWith(
          InventoryProductGroupRtcSale value,
          $Res Function(InventoryProductGroupRtcSale) then) =
      _$InventoryProductGroupRtcSaleCopyWithImpl<$Res,
          InventoryProductGroupRtcSale>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'ProductGroupNo') String? groupNo,
      @JsonKey(name: 'ProductGroupName') String? groupName,
      @JsonKey(name: 'NumberOrder') int? numberOrder,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseType') int? warehouseType,
      @JsonKey(name: 'IsDeleted') bool isDeleted});
}

/// @nodoc
class _$InventoryProductGroupRtcSaleCopyWithImpl<$Res,
        $Val extends InventoryProductGroupRtcSale>
    implements $InventoryProductGroupRtcSaleCopyWith<$Res> {
  _$InventoryProductGroupRtcSaleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? groupNo = freezed,
    Object? groupName = freezed,
    Object? numberOrder = freezed,
    Object? warehouseId = freezed,
    Object? warehouseType = freezed,
    Object? isDeleted = null,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      groupNo: freezed == groupNo
          ? _value.groupNo
          : groupNo // ignore: cast_nullable_to_non_nullable
              as String?,
      groupName: freezed == groupName
          ? _value.groupName
          : groupName // ignore: cast_nullable_to_non_nullable
              as String?,
      numberOrder: freezed == numberOrder
          ? _value.numberOrder
          : numberOrder // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseType: freezed == warehouseType
          ? _value.warehouseType
          : warehouseType // ignore: cast_nullable_to_non_nullable
              as int?,
      isDeleted: null == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryProductGroupRtcSaleImplCopyWith<$Res>
    implements $InventoryProductGroupRtcSaleCopyWith<$Res> {
  factory _$$InventoryProductGroupRtcSaleImplCopyWith(
          _$InventoryProductGroupRtcSaleImpl value,
          $Res Function(_$InventoryProductGroupRtcSaleImpl) then) =
      __$$InventoryProductGroupRtcSaleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'ProductGroupNo') String? groupNo,
      @JsonKey(name: 'ProductGroupName') String? groupName,
      @JsonKey(name: 'NumberOrder') int? numberOrder,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'WarehouseType') int? warehouseType,
      @JsonKey(name: 'IsDeleted') bool isDeleted});
}

/// @nodoc
class __$$InventoryProductGroupRtcSaleImplCopyWithImpl<$Res>
    extends _$InventoryProductGroupRtcSaleCopyWithImpl<$Res,
        _$InventoryProductGroupRtcSaleImpl>
    implements _$$InventoryProductGroupRtcSaleImplCopyWith<$Res> {
  __$$InventoryProductGroupRtcSaleImplCopyWithImpl(
      _$InventoryProductGroupRtcSaleImpl _value,
      $Res Function(_$InventoryProductGroupRtcSaleImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? groupNo = freezed,
    Object? groupName = freezed,
    Object? numberOrder = freezed,
    Object? warehouseId = freezed,
    Object? warehouseType = freezed,
    Object? isDeleted = null,
  }) {
    return _then(_$InventoryProductGroupRtcSaleImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      groupNo: freezed == groupNo
          ? _value.groupNo
          : groupNo // ignore: cast_nullable_to_non_nullable
              as String?,
      groupName: freezed == groupName
          ? _value.groupName
          : groupName // ignore: cast_nullable_to_non_nullable
              as String?,
      numberOrder: freezed == numberOrder
          ? _value.numberOrder
          : numberOrder // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseType: freezed == warehouseType
          ? _value.warehouseType
          : warehouseType // ignore: cast_nullable_to_non_nullable
              as int?,
      isDeleted: null == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryProductGroupRtcSaleImpl
    implements _InventoryProductGroupRtcSale {
  const _$InventoryProductGroupRtcSaleImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'ProductGroupNo') this.groupNo,
      @JsonKey(name: 'ProductGroupName') this.groupName,
      @JsonKey(name: 'NumberOrder') this.numberOrder,
      @JsonKey(name: 'WarehouseID') this.warehouseId,
      @JsonKey(name: 'WarehouseType') this.warehouseType,
      @JsonKey(name: 'IsDeleted') this.isDeleted = false});

  factory _$InventoryProductGroupRtcSaleImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryProductGroupRtcSaleImplFromJson(json);

  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Mã nhóm sản phẩm (vd. `N30`).
  @override
  @JsonKey(name: 'ProductGroupNo')
  final String? groupNo;

  /// Tên nhóm sản phẩm (vd. `CAMERA CARD`).
  @override
  @JsonKey(name: 'ProductGroupName')
  final String? groupName;

  /// Thứ tự hiển thị.
  @override
  @JsonKey(name: 'NumberOrder')
  final int? numberOrder;

  /// Id kho chứa nhóm sản phẩm.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  /// Loại kho (1 = kho demo).
  @override
  @JsonKey(name: 'WarehouseType')
  final int? warehouseType;

  /// Nhóm đã bị xoá hay chưa.
  @override
  @JsonKey(name: 'IsDeleted')
  final bool isDeleted;

  @override
  String toString() {
    return 'InventoryProductGroupRtcSale(id: $id, groupNo: $groupNo, groupName: $groupName, numberOrder: $numberOrder, warehouseId: $warehouseId, warehouseType: $warehouseType, isDeleted: $isDeleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryProductGroupRtcSaleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupNo, groupNo) || other.groupNo == groupNo) &&
            (identical(other.groupName, groupName) ||
                other.groupName == groupName) &&
            (identical(other.numberOrder, numberOrder) ||
                other.numberOrder == numberOrder) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.warehouseType, warehouseType) ||
                other.warehouseType == warehouseType) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, groupNo, groupName,
      numberOrder, warehouseId, warehouseType, isDeleted);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryProductGroupRtcSaleImplCopyWith<
          _$InventoryProductGroupRtcSaleImpl>
      get copyWith => __$$InventoryProductGroupRtcSaleImplCopyWithImpl<
          _$InventoryProductGroupRtcSaleImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryProductGroupRtcSaleImplToJson(
      this,
    );
  }
}

abstract class _InventoryProductGroupRtcSale
    implements InventoryProductGroupRtcSale {
  const factory _InventoryProductGroupRtcSale(
          {@JsonKey(name: 'ID') final int? id,
          @JsonKey(name: 'ProductGroupNo') final String? groupNo,
          @JsonKey(name: 'ProductGroupName') final String? groupName,
          @JsonKey(name: 'NumberOrder') final int? numberOrder,
          @JsonKey(name: 'WarehouseID') final int? warehouseId,
          @JsonKey(name: 'WarehouseType') final int? warehouseType,
          @JsonKey(name: 'IsDeleted') final bool isDeleted}) =
      _$InventoryProductGroupRtcSaleImpl;

  factory _InventoryProductGroupRtcSale.fromJson(Map<String, dynamic> json) =
      _$InventoryProductGroupRtcSaleImpl.fromJson;

  @override
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Mã nhóm sản phẩm (vd. `N30`).
  @JsonKey(name: 'ProductGroupNo')
  String? get groupNo;
  @override

  /// Tên nhóm sản phẩm (vd. `CAMERA CARD`).
  @JsonKey(name: 'ProductGroupName')
  String? get groupName;
  @override

  /// Thứ tự hiển thị.
  @JsonKey(name: 'NumberOrder')
  int? get numberOrder;
  @override

  /// Id kho chứa nhóm sản phẩm.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override

  /// Loại kho (1 = kho demo).
  @JsonKey(name: 'WarehouseType')
  int? get warehouseType;
  @override

  /// Nhóm đã bị xoá hay chưa.
  @JsonKey(name: 'IsDeleted')
  bool get isDeleted;
  @override
  @JsonKey(ignore: true)
  _$$InventoryProductGroupRtcSaleImplCopyWith<
          _$InventoryProductGroupRtcSaleImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryCountSaleSheetItem _$InventoryCountSaleSheetItemFromJson(
    Map<String, dynamic> json) {
  return _InventoryCountSaleSheetItem.fromJson(json);
}

/// @nodoc
mixin _$InventoryCountSaleSheetItem {
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Id đợt kiểm kê cha.
  @JsonKey(name: 'WarehouseInventoryCountSaleID')
  int? get warehouseInventoryCountSaleId => throw _privateConstructorUsedError;

  /// Id sản phẩm bán (khớp `ProductSaleID` của API lưu kết quả kiểm kê).
  @JsonKey(name: 'ProductSaleID')
  int? get productSaleId => throw _privateConstructorUsedError;

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode => throw _privateConstructorUsedError;

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName => throw _privateConstructorUsedError;

  /// Mã sản phẩm mới (`ProductNewCode`) — mã dùng để hiển thị và quét.
  @JsonKey(name: 'ProductNewCode')
  String? get productNewCode => throw _privateConstructorUsedError;

  /// Mã QR của sản phẩm.
  @JsonKey(name: 'QCode')
  String? get qCode => throw _privateConstructorUsedError;

  /// Nhà sản xuất.
  @JsonKey(name: 'Maker')
  String? get maker => throw _privateConstructorUsedError;

  /// Đơn vị tính.
  @JsonKey(name: 'Unit')
  String? get unitName => throw _privateConstructorUsedError;

  /// Địa chỉ kho (ô lưu trữ).
  @JsonKey(name: 'AddressBox')
  String? get addressBox => throw _privateConstructorUsedError;

  /// Vị trí lưu kho.
  @JsonKey(name: 'LocationName')
  String? get locationName => throw _privateConstructorUsedError;

  /// Id nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupRtcId => throw _privateConstructorUsedError;

  /// Tên nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName => throw _privateConstructorUsedError;

  /// Id vị trí của dòng phiếu (mỗi dòng thuộc đúng 1 vị trí).
  @JsonKey(name: 'LocationID')
  int? get locationId => throw _privateConstructorUsedError;

  /// Mã vị trí của dòng phiếu (vd. `HN.6.D2.T4.G4.1`).
  @JsonKey(name: 'LocationCode')
  String? get locationCode => throw _privateConstructorUsedError;

  /// Đường dẫn đầy đủ của vị trí (vd. `KHO DỰ ÁN > ... > G4.1`).
  @JsonKey(name: 'FullPathText')
  String? get fullPathText => throw _privateConstructorUsedError;

  /// Đã có sổ cái tồn theo vị trí hay chưa (`HasLocationLedger`).
  ///
  /// Khi `true`, `InventoryQuantity` của dòng bằng `LocationQty`; khi
  /// `false`, `InventoryQuantity` bằng tồn thực tế của cả sản phẩm.
  @JsonKey(name: 'HasLocationLedger')
  bool? get hasLocationLedger => throw _privateConstructorUsedError;

  /// Đã xác nhận hoàn thành kiểm kê tại vị trí của dòng này hay chưa.
  ///
  /// Hoàn thành / mở lại quản lý độc lập theo từng cặp
  /// `(ProductSaleID, LocationID)` — hoàn thành vị trí này không ảnh
  /// hưởng trạng thái của sản phẩm ở vị trí khác.
  @JsonKey(name: 'IsComplete')
  bool get isComplete => throw _privateConstructorUsedError;

  /// Serial của sản phẩm tại dòng này.
  @JsonKey(name: 'Serial')
  String? get serial => throw _privateConstructorUsedError;

  /// Tồn thực tế của sản phẩm (`InventoryQuantity`).
  ///
  /// Có thể nhận số nguyên hoặc số thập phân (`.xx`) từ API nên lưu `double`
  /// để không mất phần lẻ khi parse — đây là tổng tồn dùng để tính chênh lệch
  /// kiểm kê và là tổng phải khớp khi phân bổ số lượng theo nhiều vị trí.
  @JsonKey(name: 'InventoryQuantity')
  double get numberInStore => throw _privateConstructorUsedError;

  /// Tổng tồn đã chốt của lần kiểm trước (`TotalQuantityLastActual`).
  ///
  /// Chỉ để tham chiếu, không dùng làm số kỳ vọng hay tổng phân bổ.
  @JsonKey(name: 'TotalQuantityLastActual')
  double? get totalQuantityLastActual => throw _privateConstructorUsedError;

  /// Tồn tại vị trí của dòng này theo sổ vị trí (`LocationQty`).
  ///
  /// Chỉ là số tồn nằm ở ô của dòng phiếu, không phải tổng tồn của sản
  /// phẩm — xem `locationStockQuantity`.
  @JsonKey(name: 'LocationQty')
  double? get locationQty => throw _privateConstructorUsedError;

  /// Số vị trí sản phẩm đang có (`LocationCount`).
  @JsonKey(name: 'LocationCount')
  int? get locationCount => throw _privateConstructorUsedError;

  /// Tổng số lượng thực tế đã kiểm của sản phẩm (`TotalActualByProduct`).
  @JsonKey(name: 'TotalActualByProduct')
  double? get totalActualByProduct => throw _privateConstructorUsedError;

  /// Số lượng thực tế kiểm kê (null = chưa kiểm kê).
  @JsonKey(name: 'QuantityActual')
  double? get quantityActual => throw _privateConstructorUsedError;

  /// Chênh lệch giữa thực tế và tồn kho (null = chưa kiểm kê).
  @JsonKey(name: 'Difference')
  double? get difference => throw _privateConstructorUsedError;

  /// Ghi chú của dòng kiểm kê.
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;

  /// Đã kiểm kê dòng này hay chưa.
  @JsonKey(name: 'HasCounted')
  bool get hasCounted => throw _privateConstructorUsedError;

  /// Mã dự án còn nhập chưa xuất của sản phẩm tại kho của đợt kiểm kê
  /// (MD mục 3.1.1).
  ///
  /// Nhiều mã nối bằng `", "`. Phạm vi theo sản phẩm + kho, không theo
  /// vị trí — các dòng cùng `ProductSaleID` có cùng giá trị. Chỉ để hiển
  /// thị / tìm kiếm cục bộ trên mobile, không gửi lại trong
  /// `save-count-details`. Có thể `null`/rỗng/không có khi backend chưa
  /// triển khai.
  @JsonKey(name: 'ProjectCodeUnexported')
  String? get projectCodeUnexported => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryCountSaleSheetItemCopyWith<InventoryCountSaleSheetItem>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryCountSaleSheetItemCopyWith<$Res> {
  factory $InventoryCountSaleSheetItemCopyWith(
          InventoryCountSaleSheetItem value,
          $Res Function(InventoryCountSaleSheetItem) then) =
      _$InventoryCountSaleSheetItemCopyWithImpl<$Res,
          InventoryCountSaleSheetItem>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'WarehouseInventoryCountSaleID')
      int? warehouseInventoryCountSaleId,
      @JsonKey(name: 'ProductSaleID') int? productSaleId,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductNewCode') String? productNewCode,
      @JsonKey(name: 'QCode') String? qCode,
      @JsonKey(name: 'Maker') String? maker,
      @JsonKey(name: 'Unit') String? unitName,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'ProductGroupID') int? productGroupRtcId,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'LocationID') int? locationId,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'FullPathText') String? fullPathText,
      @JsonKey(name: 'HasLocationLedger') bool? hasLocationLedger,
      @JsonKey(name: 'IsComplete') bool isComplete,
      @JsonKey(name: 'Serial') String? serial,
      @JsonKey(name: 'InventoryQuantity') double numberInStore,
      @JsonKey(name: 'TotalQuantityLastActual') double? totalQuantityLastActual,
      @JsonKey(name: 'LocationQty') double? locationQty,
      @JsonKey(name: 'LocationCount') int? locationCount,
      @JsonKey(name: 'TotalActualByProduct') double? totalActualByProduct,
      @JsonKey(name: 'QuantityActual') double? quantityActual,
      @JsonKey(name: 'Difference') double? difference,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'HasCounted') bool hasCounted,
      @JsonKey(name: 'ProjectCodeUnexported') String? projectCodeUnexported});
}

/// @nodoc
class _$InventoryCountSaleSheetItemCopyWithImpl<$Res,
        $Val extends InventoryCountSaleSheetItem>
    implements $InventoryCountSaleSheetItemCopyWith<$Res> {
  _$InventoryCountSaleSheetItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? warehouseInventoryCountSaleId = freezed,
    Object? productSaleId = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productNewCode = freezed,
    Object? qCode = freezed,
    Object? maker = freezed,
    Object? unitName = freezed,
    Object? addressBox = freezed,
    Object? locationName = freezed,
    Object? productGroupRtcId = freezed,
    Object? productGroupName = freezed,
    Object? locationId = freezed,
    Object? locationCode = freezed,
    Object? fullPathText = freezed,
    Object? hasLocationLedger = freezed,
    Object? isComplete = null,
    Object? serial = freezed,
    Object? numberInStore = null,
    Object? totalQuantityLastActual = freezed,
    Object? locationQty = freezed,
    Object? locationCount = freezed,
    Object? totalActualByProduct = freezed,
    Object? quantityActual = freezed,
    Object? difference = freezed,
    Object? note = freezed,
    Object? hasCounted = null,
    Object? projectCodeUnexported = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseInventoryCountSaleId: freezed == warehouseInventoryCountSaleId
          ? _value.warehouseInventoryCountSaleId
          : warehouseInventoryCountSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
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
      unitName: freezed == unitName
          ? _value.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupRtcId: freezed == productGroupRtcId
          ? _value.productGroupRtcId
          : productGroupRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      fullPathText: freezed == fullPathText
          ? _value.fullPathText
          : fullPathText // ignore: cast_nullable_to_non_nullable
              as String?,
      hasLocationLedger: freezed == hasLocationLedger
          ? _value.hasLocationLedger
          : hasLocationLedger // ignore: cast_nullable_to_non_nullable
              as bool?,
      isComplete: null == isComplete
          ? _value.isComplete
          : isComplete // ignore: cast_nullable_to_non_nullable
              as bool,
      serial: freezed == serial
          ? _value.serial
          : serial // ignore: cast_nullable_to_non_nullable
              as String?,
      numberInStore: null == numberInStore
          ? _value.numberInStore
          : numberInStore // ignore: cast_nullable_to_non_nullable
              as double,
      totalQuantityLastActual: freezed == totalQuantityLastActual
          ? _value.totalQuantityLastActual
          : totalQuantityLastActual // ignore: cast_nullable_to_non_nullable
              as double?,
      locationQty: freezed == locationQty
          ? _value.locationQty
          : locationQty // ignore: cast_nullable_to_non_nullable
              as double?,
      locationCount: freezed == locationCount
          ? _value.locationCount
          : locationCount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalActualByProduct: freezed == totalActualByProduct
          ? _value.totalActualByProduct
          : totalActualByProduct // ignore: cast_nullable_to_non_nullable
              as double?,
      quantityActual: freezed == quantityActual
          ? _value.quantityActual
          : quantityActual // ignore: cast_nullable_to_non_nullable
              as double?,
      difference: freezed == difference
          ? _value.difference
          : difference // ignore: cast_nullable_to_non_nullable
              as double?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      hasCounted: null == hasCounted
          ? _value.hasCounted
          : hasCounted // ignore: cast_nullable_to_non_nullable
              as bool,
      projectCodeUnexported: freezed == projectCodeUnexported
          ? _value.projectCodeUnexported
          : projectCodeUnexported // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryCountSaleSheetItemImplCopyWith<$Res>
    implements $InventoryCountSaleSheetItemCopyWith<$Res> {
  factory _$$InventoryCountSaleSheetItemImplCopyWith(
          _$InventoryCountSaleSheetItemImpl value,
          $Res Function(_$InventoryCountSaleSheetItemImpl) then) =
      __$$InventoryCountSaleSheetItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'WarehouseInventoryCountSaleID')
      int? warehouseInventoryCountSaleId,
      @JsonKey(name: 'ProductSaleID') int? productSaleId,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductNewCode') String? productNewCode,
      @JsonKey(name: 'QCode') String? qCode,
      @JsonKey(name: 'Maker') String? maker,
      @JsonKey(name: 'Unit') String? unitName,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'ProductGroupID') int? productGroupRtcId,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'LocationID') int? locationId,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'FullPathText') String? fullPathText,
      @JsonKey(name: 'HasLocationLedger') bool? hasLocationLedger,
      @JsonKey(name: 'IsComplete') bool isComplete,
      @JsonKey(name: 'Serial') String? serial,
      @JsonKey(name: 'InventoryQuantity') double numberInStore,
      @JsonKey(name: 'TotalQuantityLastActual') double? totalQuantityLastActual,
      @JsonKey(name: 'LocationQty') double? locationQty,
      @JsonKey(name: 'LocationCount') int? locationCount,
      @JsonKey(name: 'TotalActualByProduct') double? totalActualByProduct,
      @JsonKey(name: 'QuantityActual') double? quantityActual,
      @JsonKey(name: 'Difference') double? difference,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'HasCounted') bool hasCounted,
      @JsonKey(name: 'ProjectCodeUnexported') String? projectCodeUnexported});
}

/// @nodoc
class __$$InventoryCountSaleSheetItemImplCopyWithImpl<$Res>
    extends _$InventoryCountSaleSheetItemCopyWithImpl<$Res,
        _$InventoryCountSaleSheetItemImpl>
    implements _$$InventoryCountSaleSheetItemImplCopyWith<$Res> {
  __$$InventoryCountSaleSheetItemImplCopyWithImpl(
      _$InventoryCountSaleSheetItemImpl _value,
      $Res Function(_$InventoryCountSaleSheetItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? warehouseInventoryCountSaleId = freezed,
    Object? productSaleId = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productNewCode = freezed,
    Object? qCode = freezed,
    Object? maker = freezed,
    Object? unitName = freezed,
    Object? addressBox = freezed,
    Object? locationName = freezed,
    Object? productGroupRtcId = freezed,
    Object? productGroupName = freezed,
    Object? locationId = freezed,
    Object? locationCode = freezed,
    Object? fullPathText = freezed,
    Object? hasLocationLedger = freezed,
    Object? isComplete = null,
    Object? serial = freezed,
    Object? numberInStore = null,
    Object? totalQuantityLastActual = freezed,
    Object? locationQty = freezed,
    Object? locationCount = freezed,
    Object? totalActualByProduct = freezed,
    Object? quantityActual = freezed,
    Object? difference = freezed,
    Object? note = freezed,
    Object? hasCounted = null,
    Object? projectCodeUnexported = freezed,
  }) {
    return _then(_$InventoryCountSaleSheetItemImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      warehouseInventoryCountSaleId: freezed == warehouseInventoryCountSaleId
          ? _value.warehouseInventoryCountSaleId
          : warehouseInventoryCountSaleId // ignore: cast_nullable_to_non_nullable
              as int?,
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
      unitName: freezed == unitName
          ? _value.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String?,
      addressBox: freezed == addressBox
          ? _value.addressBox
          : addressBox // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupRtcId: freezed == productGroupRtcId
          ? _value.productGroupRtcId
          : productGroupRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      fullPathText: freezed == fullPathText
          ? _value.fullPathText
          : fullPathText // ignore: cast_nullable_to_non_nullable
              as String?,
      hasLocationLedger: freezed == hasLocationLedger
          ? _value.hasLocationLedger
          : hasLocationLedger // ignore: cast_nullable_to_non_nullable
              as bool?,
      isComplete: null == isComplete
          ? _value.isComplete
          : isComplete // ignore: cast_nullable_to_non_nullable
              as bool,
      serial: freezed == serial
          ? _value.serial
          : serial // ignore: cast_nullable_to_non_nullable
              as String?,
      numberInStore: null == numberInStore
          ? _value.numberInStore
          : numberInStore // ignore: cast_nullable_to_non_nullable
              as double,
      totalQuantityLastActual: freezed == totalQuantityLastActual
          ? _value.totalQuantityLastActual
          : totalQuantityLastActual // ignore: cast_nullable_to_non_nullable
              as double?,
      locationQty: freezed == locationQty
          ? _value.locationQty
          : locationQty // ignore: cast_nullable_to_non_nullable
              as double?,
      locationCount: freezed == locationCount
          ? _value.locationCount
          : locationCount // ignore: cast_nullable_to_non_nullable
              as int?,
      totalActualByProduct: freezed == totalActualByProduct
          ? _value.totalActualByProduct
          : totalActualByProduct // ignore: cast_nullable_to_non_nullable
              as double?,
      quantityActual: freezed == quantityActual
          ? _value.quantityActual
          : quantityActual // ignore: cast_nullable_to_non_nullable
              as double?,
      difference: freezed == difference
          ? _value.difference
          : difference // ignore: cast_nullable_to_non_nullable
              as double?,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      hasCounted: null == hasCounted
          ? _value.hasCounted
          : hasCounted // ignore: cast_nullable_to_non_nullable
              as bool,
      projectCodeUnexported: freezed == projectCodeUnexported
          ? _value.projectCodeUnexported
          : projectCodeUnexported // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryCountSaleSheetItemImpl
    implements _InventoryCountSaleSheetItem {
  const _$InventoryCountSaleSheetItemImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'WarehouseInventoryCountSaleID')
      this.warehouseInventoryCountSaleId,
      @JsonKey(name: 'ProductSaleID') this.productSaleId,
      @JsonKey(name: 'ProductCode') this.productCode,
      @JsonKey(name: 'ProductName') this.productName,
      @JsonKey(name: 'ProductNewCode') this.productNewCode,
      @JsonKey(name: 'QCode') this.qCode,
      @JsonKey(name: 'Maker') this.maker,
      @JsonKey(name: 'Unit') this.unitName,
      @JsonKey(name: 'AddressBox') this.addressBox,
      @JsonKey(name: 'LocationName') this.locationName,
      @JsonKey(name: 'ProductGroupID') this.productGroupRtcId,
      @JsonKey(name: 'ProductGroupName') this.productGroupName,
      @JsonKey(name: 'LocationID') this.locationId,
      @JsonKey(name: 'LocationCode') this.locationCode,
      @JsonKey(name: 'FullPathText') this.fullPathText,
      @JsonKey(name: 'HasLocationLedger') this.hasLocationLedger,
      @JsonKey(name: 'IsComplete') this.isComplete = false,
      @JsonKey(name: 'Serial') this.serial,
      @JsonKey(name: 'InventoryQuantity') this.numberInStore = 0,
      @JsonKey(name: 'TotalQuantityLastActual') this.totalQuantityLastActual,
      @JsonKey(name: 'LocationQty') this.locationQty,
      @JsonKey(name: 'LocationCount') this.locationCount,
      @JsonKey(name: 'TotalActualByProduct') this.totalActualByProduct,
      @JsonKey(name: 'QuantityActual') this.quantityActual,
      @JsonKey(name: 'Difference') this.difference,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'HasCounted') this.hasCounted = false,
      @JsonKey(name: 'ProjectCodeUnexported') this.projectCodeUnexported});

  factory _$InventoryCountSaleSheetItemImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryCountSaleSheetItemImplFromJson(json);

  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Id đợt kiểm kê cha.
  @override
  @JsonKey(name: 'WarehouseInventoryCountSaleID')
  final int? warehouseInventoryCountSaleId;

  /// Id sản phẩm bán (khớp `ProductSaleID` của API lưu kết quả kiểm kê).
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

  /// Mã sản phẩm mới (`ProductNewCode`) — mã dùng để hiển thị và quét.
  @override
  @JsonKey(name: 'ProductNewCode')
  final String? productNewCode;

  /// Mã QR của sản phẩm.
  @override
  @JsonKey(name: 'QCode')
  final String? qCode;

  /// Nhà sản xuất.
  @override
  @JsonKey(name: 'Maker')
  final String? maker;

  /// Đơn vị tính.
  @override
  @JsonKey(name: 'Unit')
  final String? unitName;

  /// Địa chỉ kho (ô lưu trữ).
  @override
  @JsonKey(name: 'AddressBox')
  final String? addressBox;

  /// Vị trí lưu kho.
  @override
  @JsonKey(name: 'LocationName')
  final String? locationName;

  /// Id nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupID')
  final int? productGroupRtcId;

  /// Tên nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupName')
  final String? productGroupName;

  /// Id vị trí của dòng phiếu (mỗi dòng thuộc đúng 1 vị trí).
  @override
  @JsonKey(name: 'LocationID')
  final int? locationId;

  /// Mã vị trí của dòng phiếu (vd. `HN.6.D2.T4.G4.1`).
  @override
  @JsonKey(name: 'LocationCode')
  final String? locationCode;

  /// Đường dẫn đầy đủ của vị trí (vd. `KHO DỰ ÁN > ... > G4.1`).
  @override
  @JsonKey(name: 'FullPathText')
  final String? fullPathText;

  /// Đã có sổ cái tồn theo vị trí hay chưa (`HasLocationLedger`).
  ///
  /// Khi `true`, `InventoryQuantity` của dòng bằng `LocationQty`; khi
  /// `false`, `InventoryQuantity` bằng tồn thực tế của cả sản phẩm.
  @override
  @JsonKey(name: 'HasLocationLedger')
  final bool? hasLocationLedger;

  /// Đã xác nhận hoàn thành kiểm kê tại vị trí của dòng này hay chưa.
  ///
  /// Hoàn thành / mở lại quản lý độc lập theo từng cặp
  /// `(ProductSaleID, LocationID)` — hoàn thành vị trí này không ảnh
  /// hưởng trạng thái của sản phẩm ở vị trí khác.
  @override
  @JsonKey(name: 'IsComplete')
  final bool isComplete;

  /// Serial của sản phẩm tại dòng này.
  @override
  @JsonKey(name: 'Serial')
  final String? serial;

  /// Tồn thực tế của sản phẩm (`InventoryQuantity`).
  ///
  /// Có thể nhận số nguyên hoặc số thập phân (`.xx`) từ API nên lưu `double`
  /// để không mất phần lẻ khi parse — đây là tổng tồn dùng để tính chênh lệch
  /// kiểm kê và là tổng phải khớp khi phân bổ số lượng theo nhiều vị trí.
  @override
  @JsonKey(name: 'InventoryQuantity')
  final double numberInStore;

  /// Tổng tồn đã chốt của lần kiểm trước (`TotalQuantityLastActual`).
  ///
  /// Chỉ để tham chiếu, không dùng làm số kỳ vọng hay tổng phân bổ.
  @override
  @JsonKey(name: 'TotalQuantityLastActual')
  final double? totalQuantityLastActual;

  /// Tồn tại vị trí của dòng này theo sổ vị trí (`LocationQty`).
  ///
  /// Chỉ là số tồn nằm ở ô của dòng phiếu, không phải tổng tồn của sản
  /// phẩm — xem `locationStockQuantity`.
  @override
  @JsonKey(name: 'LocationQty')
  final double? locationQty;

  /// Số vị trí sản phẩm đang có (`LocationCount`).
  @override
  @JsonKey(name: 'LocationCount')
  final int? locationCount;

  /// Tổng số lượng thực tế đã kiểm của sản phẩm (`TotalActualByProduct`).
  @override
  @JsonKey(name: 'TotalActualByProduct')
  final double? totalActualByProduct;

  /// Số lượng thực tế kiểm kê (null = chưa kiểm kê).
  @override
  @JsonKey(name: 'QuantityActual')
  final double? quantityActual;

  /// Chênh lệch giữa thực tế và tồn kho (null = chưa kiểm kê).
  @override
  @JsonKey(name: 'Difference')
  final double? difference;

  /// Ghi chú của dòng kiểm kê.
  @override
  @JsonKey(name: 'Note')
  final String? note;

  /// Đã kiểm kê dòng này hay chưa.
  @override
  @JsonKey(name: 'HasCounted')
  final bool hasCounted;

  /// Mã dự án còn nhập chưa xuất của sản phẩm tại kho của đợt kiểm kê
  /// (MD mục 3.1.1).
  ///
  /// Nhiều mã nối bằng `", "`. Phạm vi theo sản phẩm + kho, không theo
  /// vị trí — các dòng cùng `ProductSaleID` có cùng giá trị. Chỉ để hiển
  /// thị / tìm kiếm cục bộ trên mobile, không gửi lại trong
  /// `save-count-details`. Có thể `null`/rỗng/không có khi backend chưa
  /// triển khai.
  @override
  @JsonKey(name: 'ProjectCodeUnexported')
  final String? projectCodeUnexported;

  @override
  String toString() {
    return 'InventoryCountSaleSheetItem(id: $id, warehouseInventoryCountSaleId: $warehouseInventoryCountSaleId, productSaleId: $productSaleId, productCode: $productCode, productName: $productName, productNewCode: $productNewCode, qCode: $qCode, maker: $maker, unitName: $unitName, addressBox: $addressBox, locationName: $locationName, productGroupRtcId: $productGroupRtcId, productGroupName: $productGroupName, locationId: $locationId, locationCode: $locationCode, fullPathText: $fullPathText, hasLocationLedger: $hasLocationLedger, isComplete: $isComplete, serial: $serial, numberInStore: $numberInStore, totalQuantityLastActual: $totalQuantityLastActual, locationQty: $locationQty, locationCount: $locationCount, totalActualByProduct: $totalActualByProduct, quantityActual: $quantityActual, difference: $difference, note: $note, hasCounted: $hasCounted, projectCodeUnexported: $projectCodeUnexported)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryCountSaleSheetItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.warehouseInventoryCountSaleId,
                    warehouseInventoryCountSaleId) ||
                other.warehouseInventoryCountSaleId ==
                    warehouseInventoryCountSaleId) &&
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
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.addressBox, addressBox) ||
                other.addressBox == addressBox) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.productGroupRtcId, productGroupRtcId) ||
                other.productGroupRtcId == productGroupRtcId) &&
            (identical(other.productGroupName, productGroupName) ||
                other.productGroupName == productGroupName) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.locationCode, locationCode) ||
                other.locationCode == locationCode) &&
            (identical(other.fullPathText, fullPathText) ||
                other.fullPathText == fullPathText) &&
            (identical(other.hasLocationLedger, hasLocationLedger) ||
                other.hasLocationLedger == hasLocationLedger) &&
            (identical(other.isComplete, isComplete) ||
                other.isComplete == isComplete) &&
            (identical(other.serial, serial) || other.serial == serial) &&
            (identical(other.numberInStore, numberInStore) ||
                other.numberInStore == numberInStore) &&
            (identical(
                    other.totalQuantityLastActual, totalQuantityLastActual) ||
                other.totalQuantityLastActual == totalQuantityLastActual) &&
            (identical(other.locationQty, locationQty) ||
                other.locationQty == locationQty) &&
            (identical(other.locationCount, locationCount) ||
                other.locationCount == locationCount) &&
            (identical(other.totalActualByProduct, totalActualByProduct) ||
                other.totalActualByProduct == totalActualByProduct) &&
            (identical(other.quantityActual, quantityActual) ||
                other.quantityActual == quantityActual) &&
            (identical(other.difference, difference) ||
                other.difference == difference) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.hasCounted, hasCounted) ||
                other.hasCounted == hasCounted) &&
            (identical(other.projectCodeUnexported, projectCodeUnexported) ||
                other.projectCodeUnexported == projectCodeUnexported));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        warehouseInventoryCountSaleId,
        productSaleId,
        productCode,
        productName,
        productNewCode,
        qCode,
        maker,
        unitName,
        addressBox,
        locationName,
        productGroupRtcId,
        productGroupName,
        locationId,
        locationCode,
        fullPathText,
        hasLocationLedger,
        isComplete,
        serial,
        numberInStore,
        totalQuantityLastActual,
        locationQty,
        locationCount,
        totalActualByProduct,
        quantityActual,
        difference,
        note,
        hasCounted,
        projectCodeUnexported
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryCountSaleSheetItemImplCopyWith<_$InventoryCountSaleSheetItemImpl>
      get copyWith => __$$InventoryCountSaleSheetItemImplCopyWithImpl<
          _$InventoryCountSaleSheetItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryCountSaleSheetItemImplToJson(
      this,
    );
  }
}

abstract class _InventoryCountSaleSheetItem
    implements InventoryCountSaleSheetItem {
  const factory _InventoryCountSaleSheetItem(
      {@JsonKey(name: 'ID') final int? id,
      @JsonKey(name: 'WarehouseInventoryCountSaleID')
      final int? warehouseInventoryCountSaleId,
      @JsonKey(name: 'ProductSaleID') final int? productSaleId,
      @JsonKey(name: 'ProductCode') final String? productCode,
      @JsonKey(name: 'ProductName') final String? productName,
      @JsonKey(name: 'ProductNewCode') final String? productNewCode,
      @JsonKey(name: 'QCode') final String? qCode,
      @JsonKey(name: 'Maker') final String? maker,
      @JsonKey(name: 'Unit') final String? unitName,
      @JsonKey(name: 'AddressBox') final String? addressBox,
      @JsonKey(name: 'LocationName') final String? locationName,
      @JsonKey(name: 'ProductGroupID') final int? productGroupRtcId,
      @JsonKey(name: 'ProductGroupName') final String? productGroupName,
      @JsonKey(name: 'LocationID') final int? locationId,
      @JsonKey(name: 'LocationCode') final String? locationCode,
      @JsonKey(name: 'FullPathText') final String? fullPathText,
      @JsonKey(name: 'HasLocationLedger') final bool? hasLocationLedger,
      @JsonKey(name: 'IsComplete') final bool isComplete,
      @JsonKey(name: 'Serial') final String? serial,
      @JsonKey(name: 'InventoryQuantity') final double numberInStore,
      @JsonKey(name: 'TotalQuantityLastActual')
      final double? totalQuantityLastActual,
      @JsonKey(name: 'LocationQty') final double? locationQty,
      @JsonKey(name: 'LocationCount') final int? locationCount,
      @JsonKey(name: 'TotalActualByProduct') final double? totalActualByProduct,
      @JsonKey(name: 'QuantityActual') final double? quantityActual,
      @JsonKey(name: 'Difference') final double? difference,
      @JsonKey(name: 'Note') final String? note,
      @JsonKey(name: 'HasCounted') final bool hasCounted,
      @JsonKey(name: 'ProjectCodeUnexported')
      final String? projectCodeUnexported}) = _$InventoryCountSaleSheetItemImpl;

  factory _InventoryCountSaleSheetItem.fromJson(Map<String, dynamic> json) =
      _$InventoryCountSaleSheetItemImpl.fromJson;

  @override
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Id đợt kiểm kê cha.
  @JsonKey(name: 'WarehouseInventoryCountSaleID')
  int? get warehouseInventoryCountSaleId;
  @override

  /// Id sản phẩm bán (khớp `ProductSaleID` của API lưu kết quả kiểm kê).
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

  /// Mã sản phẩm mới (`ProductNewCode`) — mã dùng để hiển thị và quét.
  @JsonKey(name: 'ProductNewCode')
  String? get productNewCode;
  @override

  /// Mã QR của sản phẩm.
  @JsonKey(name: 'QCode')
  String? get qCode;
  @override

  /// Nhà sản xuất.
  @JsonKey(name: 'Maker')
  String? get maker;
  @override

  /// Đơn vị tính.
  @JsonKey(name: 'Unit')
  String? get unitName;
  @override

  /// Địa chỉ kho (ô lưu trữ).
  @JsonKey(name: 'AddressBox')
  String? get addressBox;
  @override

  /// Vị trí lưu kho.
  @JsonKey(name: 'LocationName')
  String? get locationName;
  @override

  /// Id nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupID')
  int? get productGroupRtcId;
  @override

  /// Tên nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName;
  @override

  /// Id vị trí của dòng phiếu (mỗi dòng thuộc đúng 1 vị trí).
  @JsonKey(name: 'LocationID')
  int? get locationId;
  @override

  /// Mã vị trí của dòng phiếu (vd. `HN.6.D2.T4.G4.1`).
  @JsonKey(name: 'LocationCode')
  String? get locationCode;
  @override

  /// Đường dẫn đầy đủ của vị trí (vd. `KHO DỰ ÁN > ... > G4.1`).
  @JsonKey(name: 'FullPathText')
  String? get fullPathText;
  @override

  /// Đã có sổ cái tồn theo vị trí hay chưa (`HasLocationLedger`).
  ///
  /// Khi `true`, `InventoryQuantity` của dòng bằng `LocationQty`; khi
  /// `false`, `InventoryQuantity` bằng tồn thực tế của cả sản phẩm.
  @JsonKey(name: 'HasLocationLedger')
  bool? get hasLocationLedger;
  @override

  /// Đã xác nhận hoàn thành kiểm kê tại vị trí của dòng này hay chưa.
  ///
  /// Hoàn thành / mở lại quản lý độc lập theo từng cặp
  /// `(ProductSaleID, LocationID)` — hoàn thành vị trí này không ảnh
  /// hưởng trạng thái của sản phẩm ở vị trí khác.
  @JsonKey(name: 'IsComplete')
  bool get isComplete;
  @override

  /// Serial của sản phẩm tại dòng này.
  @JsonKey(name: 'Serial')
  String? get serial;
  @override

  /// Tồn thực tế của sản phẩm (`InventoryQuantity`).
  ///
  /// Có thể nhận số nguyên hoặc số thập phân (`.xx`) từ API nên lưu `double`
  /// để không mất phần lẻ khi parse — đây là tổng tồn dùng để tính chênh lệch
  /// kiểm kê và là tổng phải khớp khi phân bổ số lượng theo nhiều vị trí.
  @JsonKey(name: 'InventoryQuantity')
  double get numberInStore;
  @override

  /// Tổng tồn đã chốt của lần kiểm trước (`TotalQuantityLastActual`).
  ///
  /// Chỉ để tham chiếu, không dùng làm số kỳ vọng hay tổng phân bổ.
  @JsonKey(name: 'TotalQuantityLastActual')
  double? get totalQuantityLastActual;
  @override

  /// Tồn tại vị trí của dòng này theo sổ vị trí (`LocationQty`).
  ///
  /// Chỉ là số tồn nằm ở ô của dòng phiếu, không phải tổng tồn của sản
  /// phẩm — xem `locationStockQuantity`.
  @JsonKey(name: 'LocationQty')
  double? get locationQty;
  @override

  /// Số vị trí sản phẩm đang có (`LocationCount`).
  @JsonKey(name: 'LocationCount')
  int? get locationCount;
  @override

  /// Tổng số lượng thực tế đã kiểm của sản phẩm (`TotalActualByProduct`).
  @JsonKey(name: 'TotalActualByProduct')
  double? get totalActualByProduct;
  @override

  /// Số lượng thực tế kiểm kê (null = chưa kiểm kê).
  @JsonKey(name: 'QuantityActual')
  double? get quantityActual;
  @override

  /// Chênh lệch giữa thực tế và tồn kho (null = chưa kiểm kê).
  @JsonKey(name: 'Difference')
  double? get difference;
  @override

  /// Ghi chú của dòng kiểm kê.
  @JsonKey(name: 'Note')
  String? get note;
  @override

  /// Đã kiểm kê dòng này hay chưa.
  @JsonKey(name: 'HasCounted')
  bool get hasCounted;
  @override

  /// Mã dự án còn nhập chưa xuất của sản phẩm tại kho của đợt kiểm kê
  /// (MD mục 3.1.1).
  ///
  /// Nhiều mã nối bằng `", "`. Phạm vi theo sản phẩm + kho, không theo
  /// vị trí — các dòng cùng `ProductSaleID` có cùng giá trị. Chỉ để hiển
  /// thị / tìm kiếm cục bộ trên mobile, không gửi lại trong
  /// `save-count-details`. Có thể `null`/rỗng/không có khi backend chưa
  /// triển khai.
  @JsonKey(name: 'ProjectCodeUnexported')
  String? get projectCodeUnexported;
  @override
  @JsonKey(ignore: true)
  _$$InventoryCountSaleSheetItemImplCopyWith<_$InventoryCountSaleSheetItemImpl>
      get copyWith => throw _privateConstructorUsedError;
}
