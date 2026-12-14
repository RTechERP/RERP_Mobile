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
    return 'InventoryCountSaleItem(id: $id, code: $code, name: $name, warehouseId: $warehouseId, warehouseName: $warehouseName, employeeId: $employeeId, employeeName: $employeeName, employeeCode: $employeeCode, dateCount: $dateCount, note: $note, createdDate: $createdDate, createdBy: $createdBy, updatedDate: $updatedDate, updatedBy: $updatedBy, isDeleted: $isDeleted, isComplete: $isComplete, totalItems: $totalItems)';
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
  int get hashCode => Object.hash(
      runtimeType,
      id,
      code,
      name,
      warehouseId,
      warehouseName,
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
      totalItems);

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
    return 'InventoryCountSaleSavePayload(id: $id, code: $code, name: $name, warehouseId: $warehouseId, employeeId: $employeeId, dateCount: $dateCount, note: $note, isComplete: $isComplete)';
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
            (identical(other.dateCount, dateCount) ||
                other.dateCount == dateCount) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.isComplete, isComplete) ||
                other.isComplete == isComplete));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, code, name, warehouseId,
      employeeId, dateCount, note, isComplete);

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
    return 'InventoryCountSaleDetail(id: $id, code: $code, name: $name, warehouseId: $warehouseId, employeeId: $employeeId, dateCount: $dateCount, note: $note, createdDate: $createdDate, createdBy: $createdBy, updatedDate: $updatedDate, updatedBy: $updatedBy, isDeleted: $isDeleted, isComplete: $isComplete)';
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
    return 'InventoryCountSaleSheetMaster(id: $id, code: $code, name: $name, warehouseId: $warehouseId, warehouseName: $warehouseName, employeeId: $employeeId, employeeName: $employeeName, employeeCode: $employeeCode, dateCount: $dateCount, note: $note, createdDate: $createdDate, createdBy: $createdBy, updatedDate: $updatedDate, updatedBy: $updatedBy, isDeleted: $isDeleted, isComplete: $isComplete)';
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
  @JsonKey(name: 'WarehouseInventoryCountID')
  int? get warehouseInventoryCountSaleId => throw _privateConstructorUsedError;

  /// Id sản phẩm (theo hệ thống RTC).
  @JsonKey(name: 'ProductRTCID')
  int? get productRtcId => throw _privateConstructorUsedError;

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode => throw _privateConstructorUsedError;

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName => throw _privateConstructorUsedError;

  /// Mã nội bộ sản phẩm.
  @JsonKey(name: 'ProductCodeRTC')
  String? get productCodeRtc => throw _privateConstructorUsedError;

  /// Nhà sản xuất.
  @JsonKey(name: 'Maker')
  String? get maker => throw _privateConstructorUsedError;

  /// Đơn vị tính.
  @JsonKey(name: 'UnitName')
  String? get unitName => throw _privateConstructorUsedError;

  /// Địa chỉ kho (ô lưu trữ).
  @JsonKey(name: 'AddressBox')
  String? get addressBox => throw _privateConstructorUsedError;

  /// Vị trí lưu kho.
  @JsonKey(name: 'LocationName')
  String? get locationName => throw _privateConstructorUsedError;

  /// Số serial.
  @JsonKey(name: 'SerialNumber')
  String? get serialNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'Serial')
  String? get serial => throw _privateConstructorUsedError;
  @JsonKey(name: 'PartNumber')
  String? get partNumber => throw _privateConstructorUsedError;

  /// Id nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupRTCID')
  int? get productGroupRtcId => throw _privateConstructorUsedError;

  /// Tên nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName => throw _privateConstructorUsedError;

  /// Vị trí kho Modula.
  @JsonKey(name: 'ModulaLocationName')
  String? get modulaLocationName => throw _privateConstructorUsedError;

  /// Số lượng tồn trong kho.
  @JsonKey(name: 'NumberInStore')
  int get numberInStore => throw _privateConstructorUsedError;

  /// Tồn kho thực tế (hệ thống).
  @JsonKey(name: 'InventoryReal')
  int get inventoryReal => throw _privateConstructorUsedError;

  /// Số lượng nhập.
  @JsonKey(name: 'NumberImport')
  double get numberImport => throw _privateConstructorUsedError;

  /// Số lượng xuất.
  @JsonKey(name: 'NumberExport')
  double get numberExport => throw _privateConstructorUsedError;

  /// Số lượng đang mượn.
  @JsonKey(name: 'NumberBorrowing')
  int get numberBorrowing => throw _privateConstructorUsedError;

  /// Số lượng xuất mượn.
  @JsonKey(name: 'QuantityExportMuon')
  int get quantityExportMuon => throw _privateConstructorUsedError;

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

  /// Số lượng đang mượn (chi tiết).
  @JsonKey(name: 'BorrowedQuantity')
  double? get borrowedQuantity => throw _privateConstructorUsedError;

  /// Số lượng khách hàng đang mượn.
  @JsonKey(name: 'CustomerBorrowedQuantity')
  double? get customerBorrowedQuantity => throw _privateConstructorUsedError;

  /// Tồn kho tổng.
  @JsonKey(name: 'InventoryQuantity')
  double? get inventoryQuantity => throw _privateConstructorUsedError;

  /// Id vị trí kho của sản phẩm (0 = chưa có vị trí).
  ///
  /// Dùng để gọi API `get-inventory-sheet-mobile` lọc theo vị trí.
  @JsonKey(name: 'ProductLocationID')
  int? get productLocationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedDate')
  String? get updatedDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy => throw _privateConstructorUsedError;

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
      @JsonKey(name: 'WarehouseInventoryCountID')
      int? warehouseInventoryCountSaleId,
      @JsonKey(name: 'ProductRTCID') int? productRtcId,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,
      @JsonKey(name: 'Maker') String? maker,
      @JsonKey(name: 'UnitName') String? unitName,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'SerialNumber') String? serialNumber,
      @JsonKey(name: 'Serial') String? serial,
      @JsonKey(name: 'PartNumber') String? partNumber,
      @JsonKey(name: 'ProductGroupRTCID') int? productGroupRtcId,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'ModulaLocationName') String? modulaLocationName,
      @JsonKey(name: 'NumberInStore') int numberInStore,
      @JsonKey(name: 'InventoryReal') int inventoryReal,
      @JsonKey(name: 'NumberImport') double numberImport,
      @JsonKey(name: 'NumberExport') double numberExport,
      @JsonKey(name: 'NumberBorrowing') int numberBorrowing,
      @JsonKey(name: 'QuantityExportMuon') int quantityExportMuon,
      @JsonKey(name: 'QuantityActual') double? quantityActual,
      @JsonKey(name: 'Difference') double? difference,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'HasCounted') bool hasCounted,
      @JsonKey(name: 'BorrowedQuantity') double? borrowedQuantity,
      @JsonKey(name: 'CustomerBorrowedQuantity')
      double? customerBorrowedQuantity,
      @JsonKey(name: 'InventoryQuantity') double? inventoryQuantity,
      @JsonKey(name: 'ProductLocationID') int? productLocationId,
      @JsonKey(name: 'UpdatedDate') String? updatedDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy});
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
    Object? productRtcId = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productCodeRtc = freezed,
    Object? maker = freezed,
    Object? unitName = freezed,
    Object? addressBox = freezed,
    Object? locationName = freezed,
    Object? serialNumber = freezed,
    Object? serial = freezed,
    Object? partNumber = freezed,
    Object? productGroupRtcId = freezed,
    Object? productGroupName = freezed,
    Object? modulaLocationName = freezed,
    Object? numberInStore = null,
    Object? inventoryReal = null,
    Object? numberImport = null,
    Object? numberExport = null,
    Object? numberBorrowing = null,
    Object? quantityExportMuon = null,
    Object? quantityActual = freezed,
    Object? difference = freezed,
    Object? note = freezed,
    Object? hasCounted = null,
    Object? borrowedQuantity = freezed,
    Object? customerBorrowedQuantity = freezed,
    Object? inventoryQuantity = freezed,
    Object? productLocationId = freezed,
    Object? updatedDate = freezed,
    Object? updatedBy = freezed,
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
      productRtcId: freezed == productRtcId
          ? _value.productRtcId
          : productRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productCode: freezed == productCode
          ? _value.productCode
          : productCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      productCodeRtc: freezed == productCodeRtc
          ? _value.productCodeRtc
          : productCodeRtc // ignore: cast_nullable_to_non_nullable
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
      serialNumber: freezed == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      serial: freezed == serial
          ? _value.serial
          : serial // ignore: cast_nullable_to_non_nullable
              as String?,
      partNumber: freezed == partNumber
          ? _value.partNumber
          : partNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupRtcId: freezed == productGroupRtcId
          ? _value.productGroupRtcId
          : productGroupRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      modulaLocationName: freezed == modulaLocationName
          ? _value.modulaLocationName
          : modulaLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      numberInStore: null == numberInStore
          ? _value.numberInStore
          : numberInStore // ignore: cast_nullable_to_non_nullable
              as int,
      inventoryReal: null == inventoryReal
          ? _value.inventoryReal
          : inventoryReal // ignore: cast_nullable_to_non_nullable
              as int,
      numberImport: null == numberImport
          ? _value.numberImport
          : numberImport // ignore: cast_nullable_to_non_nullable
              as double,
      numberExport: null == numberExport
          ? _value.numberExport
          : numberExport // ignore: cast_nullable_to_non_nullable
              as double,
      numberBorrowing: null == numberBorrowing
          ? _value.numberBorrowing
          : numberBorrowing // ignore: cast_nullable_to_non_nullable
              as int,
      quantityExportMuon: null == quantityExportMuon
          ? _value.quantityExportMuon
          : quantityExportMuon // ignore: cast_nullable_to_non_nullable
              as int,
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
      borrowedQuantity: freezed == borrowedQuantity
          ? _value.borrowedQuantity
          : borrowedQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      customerBorrowedQuantity: freezed == customerBorrowedQuantity
          ? _value.customerBorrowedQuantity
          : customerBorrowedQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      inventoryQuantity: freezed == inventoryQuantity
          ? _value.inventoryQuantity
          : inventoryQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      productLocationId: freezed == productLocationId
          ? _value.productLocationId
          : productLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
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
      @JsonKey(name: 'WarehouseInventoryCountID')
      int? warehouseInventoryCountSaleId,
      @JsonKey(name: 'ProductRTCID') int? productRtcId,
      @JsonKey(name: 'ProductCode') String? productCode,
      @JsonKey(name: 'ProductName') String? productName,
      @JsonKey(name: 'ProductCodeRTC') String? productCodeRtc,
      @JsonKey(name: 'Maker') String? maker,
      @JsonKey(name: 'UnitName') String? unitName,
      @JsonKey(name: 'AddressBox') String? addressBox,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'SerialNumber') String? serialNumber,
      @JsonKey(name: 'Serial') String? serial,
      @JsonKey(name: 'PartNumber') String? partNumber,
      @JsonKey(name: 'ProductGroupRTCID') int? productGroupRtcId,
      @JsonKey(name: 'ProductGroupName') String? productGroupName,
      @JsonKey(name: 'ModulaLocationName') String? modulaLocationName,
      @JsonKey(name: 'NumberInStore') int numberInStore,
      @JsonKey(name: 'InventoryReal') int inventoryReal,
      @JsonKey(name: 'NumberImport') double numberImport,
      @JsonKey(name: 'NumberExport') double numberExport,
      @JsonKey(name: 'NumberBorrowing') int numberBorrowing,
      @JsonKey(name: 'QuantityExportMuon') int quantityExportMuon,
      @JsonKey(name: 'QuantityActual') double? quantityActual,
      @JsonKey(name: 'Difference') double? difference,
      @JsonKey(name: 'Note') String? note,
      @JsonKey(name: 'HasCounted') bool hasCounted,
      @JsonKey(name: 'BorrowedQuantity') double? borrowedQuantity,
      @JsonKey(name: 'CustomerBorrowedQuantity')
      double? customerBorrowedQuantity,
      @JsonKey(name: 'InventoryQuantity') double? inventoryQuantity,
      @JsonKey(name: 'ProductLocationID') int? productLocationId,
      @JsonKey(name: 'UpdatedDate') String? updatedDate,
      @JsonKey(name: 'UpdatedBy') String? updatedBy});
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
    Object? productRtcId = freezed,
    Object? productCode = freezed,
    Object? productName = freezed,
    Object? productCodeRtc = freezed,
    Object? maker = freezed,
    Object? unitName = freezed,
    Object? addressBox = freezed,
    Object? locationName = freezed,
    Object? serialNumber = freezed,
    Object? serial = freezed,
    Object? partNumber = freezed,
    Object? productGroupRtcId = freezed,
    Object? productGroupName = freezed,
    Object? modulaLocationName = freezed,
    Object? numberInStore = null,
    Object? inventoryReal = null,
    Object? numberImport = null,
    Object? numberExport = null,
    Object? numberBorrowing = null,
    Object? quantityExportMuon = null,
    Object? quantityActual = freezed,
    Object? difference = freezed,
    Object? note = freezed,
    Object? hasCounted = null,
    Object? borrowedQuantity = freezed,
    Object? customerBorrowedQuantity = freezed,
    Object? inventoryQuantity = freezed,
    Object? productLocationId = freezed,
    Object? updatedDate = freezed,
    Object? updatedBy = freezed,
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
      productRtcId: freezed == productRtcId
          ? _value.productRtcId
          : productRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productCode: freezed == productCode
          ? _value.productCode
          : productCode // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      productCodeRtc: freezed == productCodeRtc
          ? _value.productCodeRtc
          : productCodeRtc // ignore: cast_nullable_to_non_nullable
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
      serialNumber: freezed == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      serial: freezed == serial
          ? _value.serial
          : serial // ignore: cast_nullable_to_non_nullable
              as String?,
      partNumber: freezed == partNumber
          ? _value.partNumber
          : partNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      productGroupRtcId: freezed == productGroupRtcId
          ? _value.productGroupRtcId
          : productGroupRtcId // ignore: cast_nullable_to_non_nullable
              as int?,
      productGroupName: freezed == productGroupName
          ? _value.productGroupName
          : productGroupName // ignore: cast_nullable_to_non_nullable
              as String?,
      modulaLocationName: freezed == modulaLocationName
          ? _value.modulaLocationName
          : modulaLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      numberInStore: null == numberInStore
          ? _value.numberInStore
          : numberInStore // ignore: cast_nullable_to_non_nullable
              as int,
      inventoryReal: null == inventoryReal
          ? _value.inventoryReal
          : inventoryReal // ignore: cast_nullable_to_non_nullable
              as int,
      numberImport: null == numberImport
          ? _value.numberImport
          : numberImport // ignore: cast_nullable_to_non_nullable
              as double,
      numberExport: null == numberExport
          ? _value.numberExport
          : numberExport // ignore: cast_nullable_to_non_nullable
              as double,
      numberBorrowing: null == numberBorrowing
          ? _value.numberBorrowing
          : numberBorrowing // ignore: cast_nullable_to_non_nullable
              as int,
      quantityExportMuon: null == quantityExportMuon
          ? _value.quantityExportMuon
          : quantityExportMuon // ignore: cast_nullable_to_non_nullable
              as int,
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
      borrowedQuantity: freezed == borrowedQuantity
          ? _value.borrowedQuantity
          : borrowedQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      customerBorrowedQuantity: freezed == customerBorrowedQuantity
          ? _value.customerBorrowedQuantity
          : customerBorrowedQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      inventoryQuantity: freezed == inventoryQuantity
          ? _value.inventoryQuantity
          : inventoryQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      productLocationId: freezed == productLocationId
          ? _value.productLocationId
          : productLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedDate: freezed == updatedDate
          ? _value.updatedDate
          : updatedDate // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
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
      @JsonKey(name: 'WarehouseInventoryCountID')
      this.warehouseInventoryCountSaleId,
      @JsonKey(name: 'ProductRTCID') this.productRtcId,
      @JsonKey(name: 'ProductCode') this.productCode,
      @JsonKey(name: 'ProductName') this.productName,
      @JsonKey(name: 'ProductCodeRTC') this.productCodeRtc,
      @JsonKey(name: 'Maker') this.maker,
      @JsonKey(name: 'UnitName') this.unitName,
      @JsonKey(name: 'AddressBox') this.addressBox,
      @JsonKey(name: 'LocationName') this.locationName,
      @JsonKey(name: 'SerialNumber') this.serialNumber,
      @JsonKey(name: 'Serial') this.serial,
      @JsonKey(name: 'PartNumber') this.partNumber,
      @JsonKey(name: 'ProductGroupRTCID') this.productGroupRtcId,
      @JsonKey(name: 'ProductGroupName') this.productGroupName,
      @JsonKey(name: 'ModulaLocationName') this.modulaLocationName,
      @JsonKey(name: 'NumberInStore') this.numberInStore = 0,
      @JsonKey(name: 'InventoryReal') this.inventoryReal = 0,
      @JsonKey(name: 'NumberImport') this.numberImport = 0,
      @JsonKey(name: 'NumberExport') this.numberExport = 0,
      @JsonKey(name: 'NumberBorrowing') this.numberBorrowing = 0,
      @JsonKey(name: 'QuantityExportMuon') this.quantityExportMuon = 0,
      @JsonKey(name: 'QuantityActual') this.quantityActual,
      @JsonKey(name: 'Difference') this.difference,
      @JsonKey(name: 'Note') this.note,
      @JsonKey(name: 'HasCounted') this.hasCounted = false,
      @JsonKey(name: 'BorrowedQuantity') this.borrowedQuantity,
      @JsonKey(name: 'CustomerBorrowedQuantity') this.customerBorrowedQuantity,
      @JsonKey(name: 'InventoryQuantity') this.inventoryQuantity,
      @JsonKey(name: 'ProductLocationID') this.productLocationId,
      @JsonKey(name: 'UpdatedDate') this.updatedDate,
      @JsonKey(name: 'UpdatedBy') this.updatedBy});

  factory _$InventoryCountSaleSheetItemImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryCountSaleSheetItemImplFromJson(json);

  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Id đợt kiểm kê cha.
  @override
  @JsonKey(name: 'WarehouseInventoryCountID')
  final int? warehouseInventoryCountSaleId;

  /// Id sản phẩm (theo hệ thống RTC).
  @override
  @JsonKey(name: 'ProductRTCID')
  final int? productRtcId;

  /// Mã sản phẩm.
  @override
  @JsonKey(name: 'ProductCode')
  final String? productCode;

  /// Tên sản phẩm.
  @override
  @JsonKey(name: 'ProductName')
  final String? productName;

  /// Mã nội bộ sản phẩm.
  @override
  @JsonKey(name: 'ProductCodeRTC')
  final String? productCodeRtc;

  /// Nhà sản xuất.
  @override
  @JsonKey(name: 'Maker')
  final String? maker;

  /// Đơn vị tính.
  @override
  @JsonKey(name: 'UnitName')
  final String? unitName;

  /// Địa chỉ kho (ô lưu trữ).
  @override
  @JsonKey(name: 'AddressBox')
  final String? addressBox;

  /// Vị trí lưu kho.
  @override
  @JsonKey(name: 'LocationName')
  final String? locationName;

  /// Số serial.
  @override
  @JsonKey(name: 'SerialNumber')
  final String? serialNumber;
  @override
  @JsonKey(name: 'Serial')
  final String? serial;
  @override
  @JsonKey(name: 'PartNumber')
  final String? partNumber;

  /// Id nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupRTCID')
  final int? productGroupRtcId;

  /// Tên nhóm sản phẩm.
  @override
  @JsonKey(name: 'ProductGroupName')
  final String? productGroupName;

  /// Vị trí kho Modula.
  @override
  @JsonKey(name: 'ModulaLocationName')
  final String? modulaLocationName;

  /// Số lượng tồn trong kho.
  @override
  @JsonKey(name: 'NumberInStore')
  final int numberInStore;

  /// Tồn kho thực tế (hệ thống).
  @override
  @JsonKey(name: 'InventoryReal')
  final int inventoryReal;

  /// Số lượng nhập.
  @override
  @JsonKey(name: 'NumberImport')
  final double numberImport;

  /// Số lượng xuất.
  @override
  @JsonKey(name: 'NumberExport')
  final double numberExport;

  /// Số lượng đang mượn.
  @override
  @JsonKey(name: 'NumberBorrowing')
  final int numberBorrowing;

  /// Số lượng xuất mượn.
  @override
  @JsonKey(name: 'QuantityExportMuon')
  final int quantityExportMuon;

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

  /// Số lượng đang mượn (chi tiết).
  @override
  @JsonKey(name: 'BorrowedQuantity')
  final double? borrowedQuantity;

  /// Số lượng khách hàng đang mượn.
  @override
  @JsonKey(name: 'CustomerBorrowedQuantity')
  final double? customerBorrowedQuantity;

  /// Tồn kho tổng.
  @override
  @JsonKey(name: 'InventoryQuantity')
  final double? inventoryQuantity;

  /// Id vị trí kho của sản phẩm (0 = chưa có vị trí).
  ///
  /// Dùng để gọi API `get-inventory-sheet-mobile` lọc theo vị trí.
  @override
  @JsonKey(name: 'ProductLocationID')
  final int? productLocationId;
  @override
  @JsonKey(name: 'UpdatedDate')
  final String? updatedDate;
  @override
  @JsonKey(name: 'UpdatedBy')
  final String? updatedBy;

  @override
  String toString() {
    return 'InventoryCountSaleSheetItem(id: $id, warehouseInventoryCountSaleId: $warehouseInventoryCountSaleId, productRtcId: $productRtcId, productCode: $productCode, productName: $productName, productCodeRtc: $productCodeRtc, maker: $maker, unitName: $unitName, addressBox: $addressBox, locationName: $locationName, serialNumber: $serialNumber, serial: $serial, partNumber: $partNumber, productGroupRtcId: $productGroupRtcId, productGroupName: $productGroupName, modulaLocationName: $modulaLocationName, numberInStore: $numberInStore, inventoryReal: $inventoryReal, numberImport: $numberImport, numberExport: $numberExport, numberBorrowing: $numberBorrowing, quantityExportMuon: $quantityExportMuon, quantityActual: $quantityActual, difference: $difference, note: $note, hasCounted: $hasCounted, borrowedQuantity: $borrowedQuantity, customerBorrowedQuantity: $customerBorrowedQuantity, inventoryQuantity: $inventoryQuantity, productLocationId: $productLocationId, updatedDate: $updatedDate, updatedBy: $updatedBy)';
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
            (identical(other.productRtcId, productRtcId) ||
                other.productRtcId == productRtcId) &&
            (identical(other.productCode, productCode) ||
                other.productCode == productCode) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productCodeRtc, productCodeRtc) ||
                other.productCodeRtc == productCodeRtc) &&
            (identical(other.maker, maker) || other.maker == maker) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.addressBox, addressBox) ||
                other.addressBox == addressBox) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.serialNumber, serialNumber) ||
                other.serialNumber == serialNumber) &&
            (identical(other.serial, serial) || other.serial == serial) &&
            (identical(other.partNumber, partNumber) ||
                other.partNumber == partNumber) &&
            (identical(other.productGroupRtcId, productGroupRtcId) ||
                other.productGroupRtcId == productGroupRtcId) &&
            (identical(other.productGroupName, productGroupName) ||
                other.productGroupName == productGroupName) &&
            (identical(other.modulaLocationName, modulaLocationName) ||
                other.modulaLocationName == modulaLocationName) &&
            (identical(other.numberInStore, numberInStore) ||
                other.numberInStore == numberInStore) &&
            (identical(other.inventoryReal, inventoryReal) ||
                other.inventoryReal == inventoryReal) &&
            (identical(other.numberImport, numberImport) ||
                other.numberImport == numberImport) &&
            (identical(other.numberExport, numberExport) ||
                other.numberExport == numberExport) &&
            (identical(other.numberBorrowing, numberBorrowing) ||
                other.numberBorrowing == numberBorrowing) &&
            (identical(other.quantityExportMuon, quantityExportMuon) ||
                other.quantityExportMuon == quantityExportMuon) &&
            (identical(other.quantityActual, quantityActual) ||
                other.quantityActual == quantityActual) &&
            (identical(other.difference, difference) ||
                other.difference == difference) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.hasCounted, hasCounted) ||
                other.hasCounted == hasCounted) &&
            (identical(other.borrowedQuantity, borrowedQuantity) ||
                other.borrowedQuantity == borrowedQuantity) &&
            (identical(
                    other.customerBorrowedQuantity, customerBorrowedQuantity) ||
                other.customerBorrowedQuantity == customerBorrowedQuantity) &&
            (identical(other.inventoryQuantity, inventoryQuantity) ||
                other.inventoryQuantity == inventoryQuantity) &&
            (identical(other.productLocationId, productLocationId) ||
                other.productLocationId == productLocationId) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        warehouseInventoryCountSaleId,
        productRtcId,
        productCode,
        productName,
        productCodeRtc,
        maker,
        unitName,
        addressBox,
        locationName,
        serialNumber,
        serial,
        partNumber,
        productGroupRtcId,
        productGroupName,
        modulaLocationName,
        numberInStore,
        inventoryReal,
        numberImport,
        numberExport,
        numberBorrowing,
        quantityExportMuon,
        quantityActual,
        difference,
        note,
        hasCounted,
        borrowedQuantity,
        customerBorrowedQuantity,
        inventoryQuantity,
        productLocationId,
        updatedDate,
        updatedBy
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
          @JsonKey(name: 'WarehouseInventoryCountID')
          final int? warehouseInventoryCountSaleId,
          @JsonKey(name: 'ProductRTCID') final int? productRtcId,
          @JsonKey(name: 'ProductCode') final String? productCode,
          @JsonKey(name: 'ProductName') final String? productName,
          @JsonKey(name: 'ProductCodeRTC') final String? productCodeRtc,
          @JsonKey(name: 'Maker') final String? maker,
          @JsonKey(name: 'UnitName') final String? unitName,
          @JsonKey(name: 'AddressBox') final String? addressBox,
          @JsonKey(name: 'LocationName') final String? locationName,
          @JsonKey(name: 'SerialNumber') final String? serialNumber,
          @JsonKey(name: 'Serial') final String? serial,
          @JsonKey(name: 'PartNumber') final String? partNumber,
          @JsonKey(name: 'ProductGroupRTCID') final int? productGroupRtcId,
          @JsonKey(name: 'ProductGroupName') final String? productGroupName,
          @JsonKey(name: 'ModulaLocationName') final String? modulaLocationName,
          @JsonKey(name: 'NumberInStore') final int numberInStore,
          @JsonKey(name: 'InventoryReal') final int inventoryReal,
          @JsonKey(name: 'NumberImport') final double numberImport,
          @JsonKey(name: 'NumberExport') final double numberExport,
          @JsonKey(name: 'NumberBorrowing') final int numberBorrowing,
          @JsonKey(name: 'QuantityExportMuon') final int quantityExportMuon,
          @JsonKey(name: 'QuantityActual') final double? quantityActual,
          @JsonKey(name: 'Difference') final double? difference,
          @JsonKey(name: 'Note') final String? note,
          @JsonKey(name: 'HasCounted') final bool hasCounted,
          @JsonKey(name: 'BorrowedQuantity') final double? borrowedQuantity,
          @JsonKey(name: 'CustomerBorrowedQuantity')
          final double? customerBorrowedQuantity,
          @JsonKey(name: 'InventoryQuantity') final double? inventoryQuantity,
          @JsonKey(name: 'ProductLocationID') final int? productLocationId,
          @JsonKey(name: 'UpdatedDate') final String? updatedDate,
          @JsonKey(name: 'UpdatedBy') final String? updatedBy}) =
      _$InventoryCountSaleSheetItemImpl;

  factory _InventoryCountSaleSheetItem.fromJson(Map<String, dynamic> json) =
      _$InventoryCountSaleSheetItemImpl.fromJson;

  @override
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Id đợt kiểm kê cha.
  @JsonKey(name: 'WarehouseInventoryCountID')
  int? get warehouseInventoryCountSaleId;
  @override

  /// Id sản phẩm (theo hệ thống RTC).
  @JsonKey(name: 'ProductRTCID')
  int? get productRtcId;
  @override

  /// Mã sản phẩm.
  @JsonKey(name: 'ProductCode')
  String? get productCode;
  @override

  /// Tên sản phẩm.
  @JsonKey(name: 'ProductName')
  String? get productName;
  @override

  /// Mã nội bộ sản phẩm.
  @JsonKey(name: 'ProductCodeRTC')
  String? get productCodeRtc;
  @override

  /// Nhà sản xuất.
  @JsonKey(name: 'Maker')
  String? get maker;
  @override

  /// Đơn vị tính.
  @JsonKey(name: 'UnitName')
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

  /// Số serial.
  @JsonKey(name: 'SerialNumber')
  String? get serialNumber;
  @override
  @JsonKey(name: 'Serial')
  String? get serial;
  @override
  @JsonKey(name: 'PartNumber')
  String? get partNumber;
  @override

  /// Id nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupRTCID')
  int? get productGroupRtcId;
  @override

  /// Tên nhóm sản phẩm.
  @JsonKey(name: 'ProductGroupName')
  String? get productGroupName;
  @override

  /// Vị trí kho Modula.
  @JsonKey(name: 'ModulaLocationName')
  String? get modulaLocationName;
  @override

  /// Số lượng tồn trong kho.
  @JsonKey(name: 'NumberInStore')
  int get numberInStore;
  @override

  /// Tồn kho thực tế (hệ thống).
  @JsonKey(name: 'InventoryReal')
  int get inventoryReal;
  @override

  /// Số lượng nhập.
  @JsonKey(name: 'NumberImport')
  double get numberImport;
  @override

  /// Số lượng xuất.
  @JsonKey(name: 'NumberExport')
  double get numberExport;
  @override

  /// Số lượng đang mượn.
  @JsonKey(name: 'NumberBorrowing')
  int get numberBorrowing;
  @override

  /// Số lượng xuất mượn.
  @JsonKey(name: 'QuantityExportMuon')
  int get quantityExportMuon;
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

  /// Số lượng đang mượn (chi tiết).
  @JsonKey(name: 'BorrowedQuantity')
  double? get borrowedQuantity;
  @override

  /// Số lượng khách hàng đang mượn.
  @JsonKey(name: 'CustomerBorrowedQuantity')
  double? get customerBorrowedQuantity;
  @override

  /// Tồn kho tổng.
  @JsonKey(name: 'InventoryQuantity')
  double? get inventoryQuantity;
  @override

  /// Id vị trí kho của sản phẩm (0 = chưa có vị trí).
  ///
  /// Dùng để gọi API `get-inventory-sheet-mobile` lọc theo vị trí.
  @JsonKey(name: 'ProductLocationID')
  int? get productLocationId;
  @override
  @JsonKey(name: 'UpdatedDate')
  String? get updatedDate;
  @override
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy;
  @override
  @JsonKey(ignore: true)
  _$$InventoryCountSaleSheetItemImplCopyWith<_$InventoryCountSaleSheetItemImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryProductLocationSale _$InventoryProductLocationSaleFromJson(
    Map<String, dynamic> json) {
  return _InventoryProductLocationSale.fromJson(json);
}

/// @nodoc
mixin _$InventoryProductLocationSale {
  /// Id vị trí kho (0 = chưa có vị trí).
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;

  /// Mã vị trí (vd. `K1-T3.1`).
  @JsonKey(name: 'LocationCode')
  String? get locationCode => throw _privateConstructorUsedError;

  /// Tên vị trí.
  @JsonKey(name: 'LocationName')
  String? get locationName => throw _privateConstructorUsedError;

  /// Tên vị trí cũ (dùng khi vị trí đã được đổi tên).
  @JsonKey(name: 'OldLocationName')
  String? get oldLocationName => throw _privateConstructorUsedError;

  /// Id kho chứa vị trí.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId => throw _privateConstructorUsedError;

  /// Loại vị trí (0 = thường, 1 = kệ...).
  @JsonKey(name: 'LocationType')
  int? get locationType => throw _privateConstructorUsedError;

  /// Thứ tự hiển thị.
  @JsonKey(name: 'STT')
  int? get stt => throw _privateConstructorUsedError;

  /// Tổng số mã sản phẩm thuộc vị trí này trong đợt kiểm kê.
  @JsonKey(name: 'TotalCount')
  int get totalCount => throw _privateConstructorUsedError;

  /// Số mã đã kiểm (`QuantityActual` khác null).
  @JsonKey(name: 'CountedCount')
  int get countedCount => throw _privateConstructorUsedError;

  /// Số mã chưa kiểm.
  @JsonKey(name: 'UncountedCount')
  int get uncountedCount => throw _privateConstructorUsedError;

  /// Vị trí đã kiểm xong hay chưa.
  @JsonKey(name: 'IsCompleted')
  bool get isCompleted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryProductLocationSaleCopyWith<InventoryProductLocationSale>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryProductLocationSaleCopyWith<$Res> {
  factory $InventoryProductLocationSaleCopyWith(
          InventoryProductLocationSale value,
          $Res Function(InventoryProductLocationSale) then) =
      _$InventoryProductLocationSaleCopyWithImpl<$Res,
          InventoryProductLocationSale>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'OldLocationName') String? oldLocationName,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'LocationType') int? locationType,
      @JsonKey(name: 'STT') int? stt,
      @JsonKey(name: 'TotalCount') int totalCount,
      @JsonKey(name: 'CountedCount') int countedCount,
      @JsonKey(name: 'UncountedCount') int uncountedCount,
      @JsonKey(name: 'IsCompleted') bool isCompleted});
}

/// @nodoc
class _$InventoryProductLocationSaleCopyWithImpl<$Res,
        $Val extends InventoryProductLocationSale>
    implements $InventoryProductLocationSaleCopyWith<$Res> {
  _$InventoryProductLocationSaleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? locationCode = freezed,
    Object? locationName = freezed,
    Object? oldLocationName = freezed,
    Object? warehouseId = freezed,
    Object? locationType = freezed,
    Object? stt = freezed,
    Object? totalCount = null,
    Object? countedCount = null,
    Object? uncountedCount = null,
    Object? isCompleted = null,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      oldLocationName: freezed == oldLocationName
          ? _value.oldLocationName
          : oldLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationType: freezed == locationType
          ? _value.locationType
          : locationType // ignore: cast_nullable_to_non_nullable
              as int?,
      stt: freezed == stt
          ? _value.stt
          : stt // ignore: cast_nullable_to_non_nullable
              as int?,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      countedCount: null == countedCount
          ? _value.countedCount
          : countedCount // ignore: cast_nullable_to_non_nullable
              as int,
      uncountedCount: null == uncountedCount
          ? _value.uncountedCount
          : uncountedCount // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryProductLocationSaleImplCopyWith<$Res>
    implements $InventoryProductLocationSaleCopyWith<$Res> {
  factory _$$InventoryProductLocationSaleImplCopyWith(
          _$InventoryProductLocationSaleImpl value,
          $Res Function(_$InventoryProductLocationSaleImpl) then) =
      __$$InventoryProductLocationSaleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int? id,
      @JsonKey(name: 'LocationCode') String? locationCode,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'OldLocationName') String? oldLocationName,
      @JsonKey(name: 'WarehouseID') int? warehouseId,
      @JsonKey(name: 'LocationType') int? locationType,
      @JsonKey(name: 'STT') int? stt,
      @JsonKey(name: 'TotalCount') int totalCount,
      @JsonKey(name: 'CountedCount') int countedCount,
      @JsonKey(name: 'UncountedCount') int uncountedCount,
      @JsonKey(name: 'IsCompleted') bool isCompleted});
}

/// @nodoc
class __$$InventoryProductLocationSaleImplCopyWithImpl<$Res>
    extends _$InventoryProductLocationSaleCopyWithImpl<$Res,
        _$InventoryProductLocationSaleImpl>
    implements _$$InventoryProductLocationSaleImplCopyWith<$Res> {
  __$$InventoryProductLocationSaleImplCopyWithImpl(
      _$InventoryProductLocationSaleImpl _value,
      $Res Function(_$InventoryProductLocationSaleImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? locationCode = freezed,
    Object? locationName = freezed,
    Object? oldLocationName = freezed,
    Object? warehouseId = freezed,
    Object? locationType = freezed,
    Object? stt = freezed,
    Object? totalCount = null,
    Object? countedCount = null,
    Object? uncountedCount = null,
    Object? isCompleted = null,
  }) {
    return _then(_$InventoryProductLocationSaleImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      locationCode: freezed == locationCode
          ? _value.locationCode
          : locationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      oldLocationName: freezed == oldLocationName
          ? _value.oldLocationName
          : oldLocationName // ignore: cast_nullable_to_non_nullable
              as String?,
      warehouseId: freezed == warehouseId
          ? _value.warehouseId
          : warehouseId // ignore: cast_nullable_to_non_nullable
              as int?,
      locationType: freezed == locationType
          ? _value.locationType
          : locationType // ignore: cast_nullable_to_non_nullable
              as int?,
      stt: freezed == stt
          ? _value.stt
          : stt // ignore: cast_nullable_to_non_nullable
              as int?,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      countedCount: null == countedCount
          ? _value.countedCount
          : countedCount // ignore: cast_nullable_to_non_nullable
              as int,
      uncountedCount: null == uncountedCount
          ? _value.uncountedCount
          : uncountedCount // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryProductLocationSaleImpl
    implements _InventoryProductLocationSale {
  const _$InventoryProductLocationSaleImpl(
      {@JsonKey(name: 'ID') this.id,
      @JsonKey(name: 'LocationCode') this.locationCode,
      @JsonKey(name: 'LocationName') this.locationName,
      @JsonKey(name: 'OldLocationName') this.oldLocationName,
      @JsonKey(name: 'WarehouseID') this.warehouseId,
      @JsonKey(name: 'LocationType') this.locationType,
      @JsonKey(name: 'STT') this.stt,
      @JsonKey(name: 'TotalCount') this.totalCount = 0,
      @JsonKey(name: 'CountedCount') this.countedCount = 0,
      @JsonKey(name: 'UncountedCount') this.uncountedCount = 0,
      @JsonKey(name: 'IsCompleted') this.isCompleted = false});

  factory _$InventoryProductLocationSaleImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryProductLocationSaleImplFromJson(json);

  /// Id vị trí kho (0 = chưa có vị trí).
  @override
  @JsonKey(name: 'ID')
  final int? id;

  /// Mã vị trí (vd. `K1-T3.1`).
  @override
  @JsonKey(name: 'LocationCode')
  final String? locationCode;

  /// Tên vị trí.
  @override
  @JsonKey(name: 'LocationName')
  final String? locationName;

  /// Tên vị trí cũ (dùng khi vị trí đã được đổi tên).
  @override
  @JsonKey(name: 'OldLocationName')
  final String? oldLocationName;

  /// Id kho chứa vị trí.
  @override
  @JsonKey(name: 'WarehouseID')
  final int? warehouseId;

  /// Loại vị trí (0 = thường, 1 = kệ...).
  @override
  @JsonKey(name: 'LocationType')
  final int? locationType;

  /// Thứ tự hiển thị.
  @override
  @JsonKey(name: 'STT')
  final int? stt;

  /// Tổng số mã sản phẩm thuộc vị trí này trong đợt kiểm kê.
  @override
  @JsonKey(name: 'TotalCount')
  final int totalCount;

  /// Số mã đã kiểm (`QuantityActual` khác null).
  @override
  @JsonKey(name: 'CountedCount')
  final int countedCount;

  /// Số mã chưa kiểm.
  @override
  @JsonKey(name: 'UncountedCount')
  final int uncountedCount;

  /// Vị trí đã kiểm xong hay chưa.
  @override
  @JsonKey(name: 'IsCompleted')
  final bool isCompleted;

  @override
  String toString() {
    return 'InventoryProductLocationSale(id: $id, locationCode: $locationCode, locationName: $locationName, oldLocationName: $oldLocationName, warehouseId: $warehouseId, locationType: $locationType, stt: $stt, totalCount: $totalCount, countedCount: $countedCount, uncountedCount: $uncountedCount, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryProductLocationSaleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.locationCode, locationCode) ||
                other.locationCode == locationCode) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.oldLocationName, oldLocationName) ||
                other.oldLocationName == oldLocationName) &&
            (identical(other.warehouseId, warehouseId) ||
                other.warehouseId == warehouseId) &&
            (identical(other.locationType, locationType) ||
                other.locationType == locationType) &&
            (identical(other.stt, stt) || other.stt == stt) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.countedCount, countedCount) ||
                other.countedCount == countedCount) &&
            (identical(other.uncountedCount, uncountedCount) ||
                other.uncountedCount == uncountedCount) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      locationCode,
      locationName,
      oldLocationName,
      warehouseId,
      locationType,
      stt,
      totalCount,
      countedCount,
      uncountedCount,
      isCompleted);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryProductLocationSaleImplCopyWith<
          _$InventoryProductLocationSaleImpl>
      get copyWith => __$$InventoryProductLocationSaleImplCopyWithImpl<
          _$InventoryProductLocationSaleImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryProductLocationSaleImplToJson(
      this,
    );
  }
}

abstract class _InventoryProductLocationSale
    implements InventoryProductLocationSale {
  const factory _InventoryProductLocationSale(
          {@JsonKey(name: 'ID') final int? id,
          @JsonKey(name: 'LocationCode') final String? locationCode,
          @JsonKey(name: 'LocationName') final String? locationName,
          @JsonKey(name: 'OldLocationName') final String? oldLocationName,
          @JsonKey(name: 'WarehouseID') final int? warehouseId,
          @JsonKey(name: 'LocationType') final int? locationType,
          @JsonKey(name: 'STT') final int? stt,
          @JsonKey(name: 'TotalCount') final int totalCount,
          @JsonKey(name: 'CountedCount') final int countedCount,
          @JsonKey(name: 'UncountedCount') final int uncountedCount,
          @JsonKey(name: 'IsCompleted') final bool isCompleted}) =
      _$InventoryProductLocationSaleImpl;

  factory _InventoryProductLocationSale.fromJson(Map<String, dynamic> json) =
      _$InventoryProductLocationSaleImpl.fromJson;

  @override

  /// Id vị trí kho (0 = chưa có vị trí).
  @JsonKey(name: 'ID')
  int? get id;
  @override

  /// Mã vị trí (vd. `K1-T3.1`).
  @JsonKey(name: 'LocationCode')
  String? get locationCode;
  @override

  /// Tên vị trí.
  @JsonKey(name: 'LocationName')
  String? get locationName;
  @override

  /// Tên vị trí cũ (dùng khi vị trí đã được đổi tên).
  @JsonKey(name: 'OldLocationName')
  String? get oldLocationName;
  @override

  /// Id kho chứa vị trí.
  @JsonKey(name: 'WarehouseID')
  int? get warehouseId;
  @override

  /// Loại vị trí (0 = thường, 1 = kệ...).
  @JsonKey(name: 'LocationType')
  int? get locationType;
  @override

  /// Thứ tự hiển thị.
  @JsonKey(name: 'STT')
  int? get stt;
  @override

  /// Tổng số mã sản phẩm thuộc vị trí này trong đợt kiểm kê.
  @JsonKey(name: 'TotalCount')
  int get totalCount;
  @override

  /// Số mã đã kiểm (`QuantityActual` khác null).
  @JsonKey(name: 'CountedCount')
  int get countedCount;
  @override

  /// Số mã chưa kiểm.
  @JsonKey(name: 'UncountedCount')
  int get uncountedCount;
  @override

  /// Vị trí đã kiểm xong hay chưa.
  @JsonKey(name: 'IsCompleted')
  bool get isCompleted;
  @override
  @JsonKey(ignore: true)
  _$$InventoryProductLocationSaleImplCopyWith<
          _$InventoryProductLocationSaleImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryModulaLocationSaleGroup _$InventoryModulaLocationSaleGroupFromJson(
    Map<String, dynamic> json) {
  return _InventoryModulaLocationSaleGroup.fromJson(json);
}

/// @nodoc
mixin _$InventoryModulaLocationSaleGroup {
  /// Id tủ Modula (0 = chưa có vị trí).
  @JsonKey(name: 'ModulaLocationID')
  int? get id => throw _privateConstructorUsedError;

  /// Thứ tự hiển thị.
  @JsonKey(name: 'STT')
  int? get stt => throw _privateConstructorUsedError;

  /// Mã tủ (vd. `TRAY1`).
  @JsonKey(name: 'Code')
  String? get code => throw _privateConstructorUsedError;

  /// Tên tủ (vd. `Tray 1`).
  @JsonKey(name: 'Name')
  String? get name => throw _privateConstructorUsedError;

  /// Tổng số mã sản phẩm thuộc tủ này.
  @JsonKey(name: 'TotalCount')
  int get totalCount => throw _privateConstructorUsedError;

  /// Số mã đã kiểm.
  @JsonKey(name: 'CountedCount')
  int get countedCount => throw _privateConstructorUsedError;

  /// Số mã chưa kiểm.
  @JsonKey(name: 'UncountedCount')
  int get uncountedCount => throw _privateConstructorUsedError;

  /// Tủ đã kiểm xong hay chưa.
  @JsonKey(name: 'IsCompleted')
  bool get isCompleted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryModulaLocationSaleGroupCopyWith<InventoryModulaLocationSaleGroup>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryModulaLocationSaleGroupCopyWith<$Res> {
  factory $InventoryModulaLocationSaleGroupCopyWith(
          InventoryModulaLocationSaleGroup value,
          $Res Function(InventoryModulaLocationSaleGroup) then) =
      _$InventoryModulaLocationSaleGroupCopyWithImpl<$Res,
          InventoryModulaLocationSaleGroup>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ModulaLocationID') int? id,
      @JsonKey(name: 'STT') int? stt,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'TotalCount') int totalCount,
      @JsonKey(name: 'CountedCount') int countedCount,
      @JsonKey(name: 'UncountedCount') int uncountedCount,
      @JsonKey(name: 'IsCompleted') bool isCompleted});
}

/// @nodoc
class _$InventoryModulaLocationSaleGroupCopyWithImpl<$Res,
        $Val extends InventoryModulaLocationSaleGroup>
    implements $InventoryModulaLocationSaleGroupCopyWith<$Res> {
  _$InventoryModulaLocationSaleGroupCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? stt = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? totalCount = null,
    Object? countedCount = null,
    Object? uncountedCount = null,
    Object? isCompleted = null,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      stt: freezed == stt
          ? _value.stt
          : stt // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      countedCount: null == countedCount
          ? _value.countedCount
          : countedCount // ignore: cast_nullable_to_non_nullable
              as int,
      uncountedCount: null == uncountedCount
          ? _value.uncountedCount
          : uncountedCount // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryModulaLocationSaleGroupImplCopyWith<$Res>
    implements $InventoryModulaLocationSaleGroupCopyWith<$Res> {
  factory _$$InventoryModulaLocationSaleGroupImplCopyWith(
          _$InventoryModulaLocationSaleGroupImpl value,
          $Res Function(_$InventoryModulaLocationSaleGroupImpl) then) =
      __$$InventoryModulaLocationSaleGroupImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ModulaLocationID') int? id,
      @JsonKey(name: 'STT') int? stt,
      @JsonKey(name: 'Code') String? code,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'TotalCount') int totalCount,
      @JsonKey(name: 'CountedCount') int countedCount,
      @JsonKey(name: 'UncountedCount') int uncountedCount,
      @JsonKey(name: 'IsCompleted') bool isCompleted});
}

/// @nodoc
class __$$InventoryModulaLocationSaleGroupImplCopyWithImpl<$Res>
    extends _$InventoryModulaLocationSaleGroupCopyWithImpl<$Res,
        _$InventoryModulaLocationSaleGroupImpl>
    implements _$$InventoryModulaLocationSaleGroupImplCopyWith<$Res> {
  __$$InventoryModulaLocationSaleGroupImplCopyWithImpl(
      _$InventoryModulaLocationSaleGroupImpl _value,
      $Res Function(_$InventoryModulaLocationSaleGroupImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? stt = freezed,
    Object? code = freezed,
    Object? name = freezed,
    Object? totalCount = null,
    Object? countedCount = null,
    Object? uncountedCount = null,
    Object? isCompleted = null,
  }) {
    return _then(_$InventoryModulaLocationSaleGroupImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      stt: freezed == stt
          ? _value.stt
          : stt // ignore: cast_nullable_to_non_nullable
              as int?,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      countedCount: null == countedCount
          ? _value.countedCount
          : countedCount // ignore: cast_nullable_to_non_nullable
              as int,
      uncountedCount: null == uncountedCount
          ? _value.uncountedCount
          : uncountedCount // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryModulaLocationSaleGroupImpl
    implements _InventoryModulaLocationSaleGroup {
  const _$InventoryModulaLocationSaleGroupImpl(
      {@JsonKey(name: 'ModulaLocationID') this.id,
      @JsonKey(name: 'STT') this.stt,
      @JsonKey(name: 'Code') this.code,
      @JsonKey(name: 'Name') this.name,
      @JsonKey(name: 'TotalCount') this.totalCount = 0,
      @JsonKey(name: 'CountedCount') this.countedCount = 0,
      @JsonKey(name: 'UncountedCount') this.uncountedCount = 0,
      @JsonKey(name: 'IsCompleted') this.isCompleted = false});

  factory _$InventoryModulaLocationSaleGroupImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryModulaLocationSaleGroupImplFromJson(json);

  /// Id tủ Modula (0 = chưa có vị trí).
  @override
  @JsonKey(name: 'ModulaLocationID')
  final int? id;

  /// Thứ tự hiển thị.
  @override
  @JsonKey(name: 'STT')
  final int? stt;

  /// Mã tủ (vd. `TRAY1`).
  @override
  @JsonKey(name: 'Code')
  final String? code;

  /// Tên tủ (vd. `Tray 1`).
  @override
  @JsonKey(name: 'Name')
  final String? name;

  /// Tổng số mã sản phẩm thuộc tủ này.
  @override
  @JsonKey(name: 'TotalCount')
  final int totalCount;

  /// Số mã đã kiểm.
  @override
  @JsonKey(name: 'CountedCount')
  final int countedCount;

  /// Số mã chưa kiểm.
  @override
  @JsonKey(name: 'UncountedCount')
  final int uncountedCount;

  /// Tủ đã kiểm xong hay chưa.
  @override
  @JsonKey(name: 'IsCompleted')
  final bool isCompleted;

  @override
  String toString() {
    return 'InventoryModulaLocationSaleGroup(id: $id, stt: $stt, code: $code, name: $name, totalCount: $totalCount, countedCount: $countedCount, uncountedCount: $uncountedCount, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryModulaLocationSaleGroupImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.stt, stt) || other.stt == stt) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.countedCount, countedCount) ||
                other.countedCount == countedCount) &&
            (identical(other.uncountedCount, uncountedCount) ||
                other.uncountedCount == uncountedCount) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, stt, code, name, totalCount,
      countedCount, uncountedCount, isCompleted);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryModulaLocationSaleGroupImplCopyWith<
          _$InventoryModulaLocationSaleGroupImpl>
      get copyWith => __$$InventoryModulaLocationSaleGroupImplCopyWithImpl<
          _$InventoryModulaLocationSaleGroupImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryModulaLocationSaleGroupImplToJson(
      this,
    );
  }
}

abstract class _InventoryModulaLocationSaleGroup
    implements InventoryModulaLocationSaleGroup {
  const factory _InventoryModulaLocationSaleGroup(
          {@JsonKey(name: 'ModulaLocationID') final int? id,
          @JsonKey(name: 'STT') final int? stt,
          @JsonKey(name: 'Code') final String? code,
          @JsonKey(name: 'Name') final String? name,
          @JsonKey(name: 'TotalCount') final int totalCount,
          @JsonKey(name: 'CountedCount') final int countedCount,
          @JsonKey(name: 'UncountedCount') final int uncountedCount,
          @JsonKey(name: 'IsCompleted') final bool isCompleted}) =
      _$InventoryModulaLocationSaleGroupImpl;

  factory _InventoryModulaLocationSaleGroup.fromJson(
          Map<String, dynamic> json) =
      _$InventoryModulaLocationSaleGroupImpl.fromJson;

  @override

  /// Id tủ Modula (0 = chưa có vị trí).
  @JsonKey(name: 'ModulaLocationID')
  int? get id;
  @override

  /// Thứ tự hiển thị.
  @JsonKey(name: 'STT')
  int? get stt;
  @override

  /// Mã tủ (vd. `TRAY1`).
  @JsonKey(name: 'Code')
  String? get code;
  @override

  /// Tên tủ (vd. `Tray 1`).
  @JsonKey(name: 'Name')
  String? get name;
  @override

  /// Tổng số mã sản phẩm thuộc tủ này.
  @JsonKey(name: 'TotalCount')
  int get totalCount;
  @override

  /// Số mã đã kiểm.
  @JsonKey(name: 'CountedCount')
  int get countedCount;
  @override

  /// Số mã chưa kiểm.
  @JsonKey(name: 'UncountedCount')
  int get uncountedCount;
  @override

  /// Tủ đã kiểm xong hay chưa.
  @JsonKey(name: 'IsCompleted')
  bool get isCompleted;
  @override
  @JsonKey(ignore: true)
  _$$InventoryModulaLocationSaleGroupImplCopyWith<
          _$InventoryModulaLocationSaleGroupImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryModulaLocationSaleDetail _$InventoryModulaLocationSaleDetailFromJson(
    Map<String, dynamic> json) {
  return _InventoryModulaLocationSaleDetail.fromJson(json);
}

/// @nodoc
mixin _$InventoryModulaLocationSaleDetail {
  /// Id tủ Modula cha.
  @JsonKey(name: 'ModulaLocationID')
  int? get modulaLocationId => throw _privateConstructorUsedError;

  /// Thứ tự hiển thị của tủ.
  @JsonKey(name: 'ModulaSTT')
  int? get modulaStt => throw _privateConstructorUsedError;

  /// Mã tủ Modula.
  @JsonKey(name: 'ModulaLocationCode')
  String? get modulaLocationCode => throw _privateConstructorUsedError;

  /// Tên tủ Modula.
  @JsonKey(name: 'Name')
  String? get name => throw _privateConstructorUsedError;

  /// Id ô Modula chi tiết (0 = chưa có vị trí).
  @JsonKey(name: 'ModulaLocationDetailID')
  int? get detailId => throw _privateConstructorUsedError;

  /// Thứ tự hiển thị của ô.
  @JsonKey(name: 'DetailSTT')
  int? get detailStt => throw _privateConstructorUsedError;

  /// Mã ô Modula (vd. `VT1`).
  @JsonKey(name: 'ModulaLocationDetailCode')
  String? get detailCode => throw _privateConstructorUsedError;

  /// Tên ô Modula (vd. `Vị trí 1`).
  @JsonKey(name: 'ModulaLocationDetailName')
  String? get detailName => throw _privateConstructorUsedError;

  /// Tên đầy đủ để hiển thị (vd. `Tray 1 - Vị trí 1`).
  @JsonKey(name: 'LocationName')
  String? get locationName => throw _privateConstructorUsedError;

  /// Tổng số mã sản phẩm thuộc ô này.
  @JsonKey(name: 'TotalCount')
  int get totalCount => throw _privateConstructorUsedError;

  /// Số mã đã kiểm.
  @JsonKey(name: 'CountedCount')
  int get countedCount => throw _privateConstructorUsedError;

  /// Số mã chưa kiểm.
  @JsonKey(name: 'UncountedCount')
  int get uncountedCount => throw _privateConstructorUsedError;

  /// Ô đã kiểm xong hay chưa.
  @JsonKey(name: 'IsCompleted')
  bool get isCompleted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryModulaLocationSaleDetailCopyWith<InventoryModulaLocationSaleDetail>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryModulaLocationSaleDetailCopyWith<$Res> {
  factory $InventoryModulaLocationSaleDetailCopyWith(
          InventoryModulaLocationSaleDetail value,
          $Res Function(InventoryModulaLocationSaleDetail) then) =
      _$InventoryModulaLocationSaleDetailCopyWithImpl<$Res,
          InventoryModulaLocationSaleDetail>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ModulaLocationID') int? modulaLocationId,
      @JsonKey(name: 'ModulaSTT') int? modulaStt,
      @JsonKey(name: 'ModulaLocationCode') String? modulaLocationCode,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'ModulaLocationDetailID') int? detailId,
      @JsonKey(name: 'DetailSTT') int? detailStt,
      @JsonKey(name: 'ModulaLocationDetailCode') String? detailCode,
      @JsonKey(name: 'ModulaLocationDetailName') String? detailName,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'TotalCount') int totalCount,
      @JsonKey(name: 'CountedCount') int countedCount,
      @JsonKey(name: 'UncountedCount') int uncountedCount,
      @JsonKey(name: 'IsCompleted') bool isCompleted});
}

/// @nodoc
class _$InventoryModulaLocationSaleDetailCopyWithImpl<$Res,
        $Val extends InventoryModulaLocationSaleDetail>
    implements $InventoryModulaLocationSaleDetailCopyWith<$Res> {
  _$InventoryModulaLocationSaleDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? modulaLocationId = freezed,
    Object? modulaStt = freezed,
    Object? modulaLocationCode = freezed,
    Object? name = freezed,
    Object? detailId = freezed,
    Object? detailStt = freezed,
    Object? detailCode = freezed,
    Object? detailName = freezed,
    Object? locationName = freezed,
    Object? totalCount = null,
    Object? countedCount = null,
    Object? uncountedCount = null,
    Object? isCompleted = null,
  }) {
    return _then(_value.copyWith(
      modulaLocationId: freezed == modulaLocationId
          ? _value.modulaLocationId
          : modulaLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      modulaStt: freezed == modulaStt
          ? _value.modulaStt
          : modulaStt // ignore: cast_nullable_to_non_nullable
              as int?,
      modulaLocationCode: freezed == modulaLocationCode
          ? _value.modulaLocationCode
          : modulaLocationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      detailId: freezed == detailId
          ? _value.detailId
          : detailId // ignore: cast_nullable_to_non_nullable
              as int?,
      detailStt: freezed == detailStt
          ? _value.detailStt
          : detailStt // ignore: cast_nullable_to_non_nullable
              as int?,
      detailCode: freezed == detailCode
          ? _value.detailCode
          : detailCode // ignore: cast_nullable_to_non_nullable
              as String?,
      detailName: freezed == detailName
          ? _value.detailName
          : detailName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      countedCount: null == countedCount
          ? _value.countedCount
          : countedCount // ignore: cast_nullable_to_non_nullable
              as int,
      uncountedCount: null == uncountedCount
          ? _value.uncountedCount
          : uncountedCount // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryModulaLocationSaleDetailImplCopyWith<$Res>
    implements $InventoryModulaLocationSaleDetailCopyWith<$Res> {
  factory _$$InventoryModulaLocationSaleDetailImplCopyWith(
          _$InventoryModulaLocationSaleDetailImpl value,
          $Res Function(_$InventoryModulaLocationSaleDetailImpl) then) =
      __$$InventoryModulaLocationSaleDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ModulaLocationID') int? modulaLocationId,
      @JsonKey(name: 'ModulaSTT') int? modulaStt,
      @JsonKey(name: 'ModulaLocationCode') String? modulaLocationCode,
      @JsonKey(name: 'Name') String? name,
      @JsonKey(name: 'ModulaLocationDetailID') int? detailId,
      @JsonKey(name: 'DetailSTT') int? detailStt,
      @JsonKey(name: 'ModulaLocationDetailCode') String? detailCode,
      @JsonKey(name: 'ModulaLocationDetailName') String? detailName,
      @JsonKey(name: 'LocationName') String? locationName,
      @JsonKey(name: 'TotalCount') int totalCount,
      @JsonKey(name: 'CountedCount') int countedCount,
      @JsonKey(name: 'UncountedCount') int uncountedCount,
      @JsonKey(name: 'IsCompleted') bool isCompleted});
}

/// @nodoc
class __$$InventoryModulaLocationSaleDetailImplCopyWithImpl<$Res>
    extends _$InventoryModulaLocationSaleDetailCopyWithImpl<$Res,
        _$InventoryModulaLocationSaleDetailImpl>
    implements _$$InventoryModulaLocationSaleDetailImplCopyWith<$Res> {
  __$$InventoryModulaLocationSaleDetailImplCopyWithImpl(
      _$InventoryModulaLocationSaleDetailImpl _value,
      $Res Function(_$InventoryModulaLocationSaleDetailImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? modulaLocationId = freezed,
    Object? modulaStt = freezed,
    Object? modulaLocationCode = freezed,
    Object? name = freezed,
    Object? detailId = freezed,
    Object? detailStt = freezed,
    Object? detailCode = freezed,
    Object? detailName = freezed,
    Object? locationName = freezed,
    Object? totalCount = null,
    Object? countedCount = null,
    Object? uncountedCount = null,
    Object? isCompleted = null,
  }) {
    return _then(_$InventoryModulaLocationSaleDetailImpl(
      modulaLocationId: freezed == modulaLocationId
          ? _value.modulaLocationId
          : modulaLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      modulaStt: freezed == modulaStt
          ? _value.modulaStt
          : modulaStt // ignore: cast_nullable_to_non_nullable
              as int?,
      modulaLocationCode: freezed == modulaLocationCode
          ? _value.modulaLocationCode
          : modulaLocationCode // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      detailId: freezed == detailId
          ? _value.detailId
          : detailId // ignore: cast_nullable_to_non_nullable
              as int?,
      detailStt: freezed == detailStt
          ? _value.detailStt
          : detailStt // ignore: cast_nullable_to_non_nullable
              as int?,
      detailCode: freezed == detailCode
          ? _value.detailCode
          : detailCode // ignore: cast_nullable_to_non_nullable
              as String?,
      detailName: freezed == detailName
          ? _value.detailName
          : detailName // ignore: cast_nullable_to_non_nullable
              as String?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      countedCount: null == countedCount
          ? _value.countedCount
          : countedCount // ignore: cast_nullable_to_non_nullable
              as int,
      uncountedCount: null == uncountedCount
          ? _value.uncountedCount
          : uncountedCount // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryModulaLocationSaleDetailImpl
    implements _InventoryModulaLocationSaleDetail {
  const _$InventoryModulaLocationSaleDetailImpl(
      {@JsonKey(name: 'ModulaLocationID') this.modulaLocationId,
      @JsonKey(name: 'ModulaSTT') this.modulaStt,
      @JsonKey(name: 'ModulaLocationCode') this.modulaLocationCode,
      @JsonKey(name: 'Name') this.name,
      @JsonKey(name: 'ModulaLocationDetailID') this.detailId,
      @JsonKey(name: 'DetailSTT') this.detailStt,
      @JsonKey(name: 'ModulaLocationDetailCode') this.detailCode,
      @JsonKey(name: 'ModulaLocationDetailName') this.detailName,
      @JsonKey(name: 'LocationName') this.locationName,
      @JsonKey(name: 'TotalCount') this.totalCount = 0,
      @JsonKey(name: 'CountedCount') this.countedCount = 0,
      @JsonKey(name: 'UncountedCount') this.uncountedCount = 0,
      @JsonKey(name: 'IsCompleted') this.isCompleted = false});

  factory _$InventoryModulaLocationSaleDetailImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryModulaLocationSaleDetailImplFromJson(json);

  /// Id tủ Modula cha.
  @override
  @JsonKey(name: 'ModulaLocationID')
  final int? modulaLocationId;

  /// Thứ tự hiển thị của tủ.
  @override
  @JsonKey(name: 'ModulaSTT')
  final int? modulaStt;

  /// Mã tủ Modula.
  @override
  @JsonKey(name: 'ModulaLocationCode')
  final String? modulaLocationCode;

  /// Tên tủ Modula.
  @override
  @JsonKey(name: 'Name')
  final String? name;

  /// Id ô Modula chi tiết (0 = chưa có vị trí).
  @override
  @JsonKey(name: 'ModulaLocationDetailID')
  final int? detailId;

  /// Thứ tự hiển thị của ô.
  @override
  @JsonKey(name: 'DetailSTT')
  final int? detailStt;

  /// Mã ô Modula (vd. `VT1`).
  @override
  @JsonKey(name: 'ModulaLocationDetailCode')
  final String? detailCode;

  /// Tên ô Modula (vd. `Vị trí 1`).
  @override
  @JsonKey(name: 'ModulaLocationDetailName')
  final String? detailName;

  /// Tên đầy đủ để hiển thị (vd. `Tray 1 - Vị trí 1`).
  @override
  @JsonKey(name: 'LocationName')
  final String? locationName;

  /// Tổng số mã sản phẩm thuộc ô này.
  @override
  @JsonKey(name: 'TotalCount')
  final int totalCount;

  /// Số mã đã kiểm.
  @override
  @JsonKey(name: 'CountedCount')
  final int countedCount;

  /// Số mã chưa kiểm.
  @override
  @JsonKey(name: 'UncountedCount')
  final int uncountedCount;

  /// Ô đã kiểm xong hay chưa.
  @override
  @JsonKey(name: 'IsCompleted')
  final bool isCompleted;

  @override
  String toString() {
    return 'InventoryModulaLocationSaleDetail(modulaLocationId: $modulaLocationId, modulaStt: $modulaStt, modulaLocationCode: $modulaLocationCode, name: $name, detailId: $detailId, detailStt: $detailStt, detailCode: $detailCode, detailName: $detailName, locationName: $locationName, totalCount: $totalCount, countedCount: $countedCount, uncountedCount: $uncountedCount, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryModulaLocationSaleDetailImpl &&
            (identical(other.modulaLocationId, modulaLocationId) ||
                other.modulaLocationId == modulaLocationId) &&
            (identical(other.modulaStt, modulaStt) ||
                other.modulaStt == modulaStt) &&
            (identical(other.modulaLocationCode, modulaLocationCode) ||
                other.modulaLocationCode == modulaLocationCode) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.detailId, detailId) ||
                other.detailId == detailId) &&
            (identical(other.detailStt, detailStt) ||
                other.detailStt == detailStt) &&
            (identical(other.detailCode, detailCode) ||
                other.detailCode == detailCode) &&
            (identical(other.detailName, detailName) ||
                other.detailName == detailName) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.countedCount, countedCount) ||
                other.countedCount == countedCount) &&
            (identical(other.uncountedCount, uncountedCount) ||
                other.uncountedCount == uncountedCount) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      modulaLocationId,
      modulaStt,
      modulaLocationCode,
      name,
      detailId,
      detailStt,
      detailCode,
      detailName,
      locationName,
      totalCount,
      countedCount,
      uncountedCount,
      isCompleted);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryModulaLocationSaleDetailImplCopyWith<
          _$InventoryModulaLocationSaleDetailImpl>
      get copyWith => __$$InventoryModulaLocationSaleDetailImplCopyWithImpl<
          _$InventoryModulaLocationSaleDetailImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryModulaLocationSaleDetailImplToJson(
      this,
    );
  }
}

abstract class _InventoryModulaLocationSaleDetail
    implements InventoryModulaLocationSaleDetail {
  const factory _InventoryModulaLocationSaleDetail(
          {@JsonKey(name: 'ModulaLocationID') final int? modulaLocationId,
          @JsonKey(name: 'ModulaSTT') final int? modulaStt,
          @JsonKey(name: 'ModulaLocationCode') final String? modulaLocationCode,
          @JsonKey(name: 'Name') final String? name,
          @JsonKey(name: 'ModulaLocationDetailID') final int? detailId,
          @JsonKey(name: 'DetailSTT') final int? detailStt,
          @JsonKey(name: 'ModulaLocationDetailCode') final String? detailCode,
          @JsonKey(name: 'ModulaLocationDetailName') final String? detailName,
          @JsonKey(name: 'LocationName') final String? locationName,
          @JsonKey(name: 'TotalCount') final int totalCount,
          @JsonKey(name: 'CountedCount') final int countedCount,
          @JsonKey(name: 'UncountedCount') final int uncountedCount,
          @JsonKey(name: 'IsCompleted') final bool isCompleted}) =
      _$InventoryModulaLocationSaleDetailImpl;

  factory _InventoryModulaLocationSaleDetail.fromJson(
          Map<String, dynamic> json) =
      _$InventoryModulaLocationSaleDetailImpl.fromJson;

  @override

  /// Id tủ Modula cha.
  @JsonKey(name: 'ModulaLocationID')
  int? get modulaLocationId;
  @override

  /// Thứ tự hiển thị của tủ.
  @JsonKey(name: 'ModulaSTT')
  int? get modulaStt;
  @override

  /// Mã tủ Modula.
  @JsonKey(name: 'ModulaLocationCode')
  String? get modulaLocationCode;
  @override

  /// Tên tủ Modula.
  @JsonKey(name: 'Name')
  String? get name;
  @override

  /// Id ô Modula chi tiết (0 = chưa có vị trí).
  @JsonKey(name: 'ModulaLocationDetailID')
  int? get detailId;
  @override

  /// Thứ tự hiển thị của ô.
  @JsonKey(name: 'DetailSTT')
  int? get detailStt;
  @override

  /// Mã ô Modula (vd. `VT1`).
  @JsonKey(name: 'ModulaLocationDetailCode')
  String? get detailCode;
  @override

  /// Tên ô Modula (vd. `Vị trí 1`).
  @JsonKey(name: 'ModulaLocationDetailName')
  String? get detailName;
  @override

  /// Tên đầy đủ để hiển thị (vd. `Tray 1 - Vị trí 1`).
  @JsonKey(name: 'LocationName')
  String? get locationName;
  @override

  /// Tổng số mã sản phẩm thuộc ô này.
  @JsonKey(name: 'TotalCount')
  int get totalCount;
  @override

  /// Số mã đã kiểm.
  @JsonKey(name: 'CountedCount')
  int get countedCount;
  @override

  /// Số mã chưa kiểm.
  @JsonKey(name: 'UncountedCount')
  int get uncountedCount;
  @override

  /// Ô đã kiểm xong hay chưa.
  @JsonKey(name: 'IsCompleted')
  bool get isCompleted;
  @override
  @JsonKey(ignore: true)
  _$$InventoryModulaLocationSaleDetailImplCopyWith<
          _$InventoryModulaLocationSaleDetailImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InventoryLocationSaleProgress _$InventoryLocationSaleProgressFromJson(
    Map<String, dynamic> json) {
  return _InventoryLocationSaleProgress.fromJson(json);
}

/// @nodoc
mixin _$InventoryLocationSaleProgress {
  /// Danh sách vị trí kho / kệ (dòng đầu là ID = 0 "Chưa có vị trí").
  @JsonKey(name: 'ProductLocations')
  List<InventoryProductLocationSale> get productLocations =>
      throw _privateConstructorUsedError;

  /// Danh sách tủ / tray Modula cha (dòng đầu là ID = 0 "Chưa có vị trí").
  @JsonKey(name: 'ModulaLocationGroups')
  List<InventoryModulaLocationSaleGroup> get modulaLocationGroups =>
      throw _privateConstructorUsedError;

  /// Danh sách ô Modula chi tiết (dòng đầu là ID = 0 "Chưa có vị trí").
  @JsonKey(name: 'ModulaLocations')
  List<InventoryModulaLocationSaleDetail> get modulaLocations =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InventoryLocationSaleProgressCopyWith<InventoryLocationSaleProgress>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryLocationSaleProgressCopyWith<$Res> {
  factory $InventoryLocationSaleProgressCopyWith(
          InventoryLocationSaleProgress value,
          $Res Function(InventoryLocationSaleProgress) then) =
      _$InventoryLocationSaleProgressCopyWithImpl<$Res,
          InventoryLocationSaleProgress>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ProductLocations')
      List<InventoryProductLocationSale> productLocations,
      @JsonKey(name: 'ModulaLocationGroups')
      List<InventoryModulaLocationSaleGroup> modulaLocationGroups,
      @JsonKey(name: 'ModulaLocations')
      List<InventoryModulaLocationSaleDetail> modulaLocations});
}

/// @nodoc
class _$InventoryLocationSaleProgressCopyWithImpl<$Res,
        $Val extends InventoryLocationSaleProgress>
    implements $InventoryLocationSaleProgressCopyWith<$Res> {
  _$InventoryLocationSaleProgressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productLocations = null,
    Object? modulaLocationGroups = null,
    Object? modulaLocations = null,
  }) {
    return _then(_value.copyWith(
      productLocations: null == productLocations
          ? _value.productLocations
          : productLocations // ignore: cast_nullable_to_non_nullable
              as List<InventoryProductLocationSale>,
      modulaLocationGroups: null == modulaLocationGroups
          ? _value.modulaLocationGroups
          : modulaLocationGroups // ignore: cast_nullable_to_non_nullable
              as List<InventoryModulaLocationSaleGroup>,
      modulaLocations: null == modulaLocations
          ? _value.modulaLocations
          : modulaLocations // ignore: cast_nullable_to_non_nullable
              as List<InventoryModulaLocationSaleDetail>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InventoryLocationSaleProgressImplCopyWith<$Res>
    implements $InventoryLocationSaleProgressCopyWith<$Res> {
  factory _$$InventoryLocationSaleProgressImplCopyWith(
          _$InventoryLocationSaleProgressImpl value,
          $Res Function(_$InventoryLocationSaleProgressImpl) then) =
      __$$InventoryLocationSaleProgressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ProductLocations')
      List<InventoryProductLocationSale> productLocations,
      @JsonKey(name: 'ModulaLocationGroups')
      List<InventoryModulaLocationSaleGroup> modulaLocationGroups,
      @JsonKey(name: 'ModulaLocations')
      List<InventoryModulaLocationSaleDetail> modulaLocations});
}

/// @nodoc
class __$$InventoryLocationSaleProgressImplCopyWithImpl<$Res>
    extends _$InventoryLocationSaleProgressCopyWithImpl<$Res,
        _$InventoryLocationSaleProgressImpl>
    implements _$$InventoryLocationSaleProgressImplCopyWith<$Res> {
  __$$InventoryLocationSaleProgressImplCopyWithImpl(
      _$InventoryLocationSaleProgressImpl _value,
      $Res Function(_$InventoryLocationSaleProgressImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productLocations = null,
    Object? modulaLocationGroups = null,
    Object? modulaLocations = null,
  }) {
    return _then(_$InventoryLocationSaleProgressImpl(
      productLocations: null == productLocations
          ? _value._productLocations
          : productLocations // ignore: cast_nullable_to_non_nullable
              as List<InventoryProductLocationSale>,
      modulaLocationGroups: null == modulaLocationGroups
          ? _value._modulaLocationGroups
          : modulaLocationGroups // ignore: cast_nullable_to_non_nullable
              as List<InventoryModulaLocationSaleGroup>,
      modulaLocations: null == modulaLocations
          ? _value._modulaLocations
          : modulaLocations // ignore: cast_nullable_to_non_nullable
              as List<InventoryModulaLocationSaleDetail>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryLocationSaleProgressImpl
    implements _InventoryLocationSaleProgress {
  const _$InventoryLocationSaleProgressImpl(
      {@JsonKey(name: 'ProductLocations')
      final List<InventoryProductLocationSale> productLocations = const [],
      @JsonKey(name: 'ModulaLocationGroups')
      final List<InventoryModulaLocationSaleGroup> modulaLocationGroups =
          const [],
      @JsonKey(name: 'ModulaLocations')
      final List<InventoryModulaLocationSaleDetail> modulaLocations = const []})
      : _productLocations = productLocations,
        _modulaLocationGroups = modulaLocationGroups,
        _modulaLocations = modulaLocations;

  factory _$InventoryLocationSaleProgressImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InventoryLocationSaleProgressImplFromJson(json);

  /// Danh sách vị trí kho / kệ (dòng đầu là ID = 0 "Chưa có vị trí").
  final List<InventoryProductLocationSale> _productLocations;

  /// Danh sách vị trí kho / kệ (dòng đầu là ID = 0 "Chưa có vị trí").
  @override
  @JsonKey(name: 'ProductLocations')
  List<InventoryProductLocationSale> get productLocations {
    if (_productLocations is EqualUnmodifiableListView)
      return _productLocations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_productLocations);
  }

  /// Danh sách tủ / tray Modula cha (dòng đầu là ID = 0 "Chưa có vị trí").
  final List<InventoryModulaLocationSaleGroup> _modulaLocationGroups;

  /// Danh sách tủ / tray Modula cha (dòng đầu là ID = 0 "Chưa có vị trí").
  @override
  @JsonKey(name: 'ModulaLocationGroups')
  List<InventoryModulaLocationSaleGroup> get modulaLocationGroups {
    if (_modulaLocationGroups is EqualUnmodifiableListView)
      return _modulaLocationGroups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_modulaLocationGroups);
  }

  /// Danh sách ô Modula chi tiết (dòng đầu là ID = 0 "Chưa có vị trí").
  final List<InventoryModulaLocationSaleDetail> _modulaLocations;

  /// Danh sách ô Modula chi tiết (dòng đầu là ID = 0 "Chưa có vị trí").
  @override
  @JsonKey(name: 'ModulaLocations')
  List<InventoryModulaLocationSaleDetail> get modulaLocations {
    if (_modulaLocations is EqualUnmodifiableListView) return _modulaLocations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_modulaLocations);
  }

  @override
  String toString() {
    return 'InventoryLocationSaleProgress(productLocations: $productLocations, modulaLocationGroups: $modulaLocationGroups, modulaLocations: $modulaLocations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryLocationSaleProgressImpl &&
            const DeepCollectionEquality()
                .equals(other._productLocations, _productLocations) &&
            const DeepCollectionEquality()
                .equals(other._modulaLocationGroups, _modulaLocationGroups) &&
            const DeepCollectionEquality()
                .equals(other._modulaLocations, _modulaLocations));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_productLocations),
      const DeepCollectionEquality().hash(_modulaLocationGroups),
      const DeepCollectionEquality().hash(_modulaLocations));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryLocationSaleProgressImplCopyWith<
          _$InventoryLocationSaleProgressImpl>
      get copyWith => __$$InventoryLocationSaleProgressImplCopyWithImpl<
          _$InventoryLocationSaleProgressImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryLocationSaleProgressImplToJson(
      this,
    );
  }
}

abstract class _InventoryLocationSaleProgress
    implements InventoryLocationSaleProgress {
  const factory _InventoryLocationSaleProgress(
          {@JsonKey(name: 'ProductLocations')
          final List<InventoryProductLocationSale> productLocations,
          @JsonKey(name: 'ModulaLocationGroups')
          final List<InventoryModulaLocationSaleGroup> modulaLocationGroups,
          @JsonKey(name: 'ModulaLocations')
          final List<InventoryModulaLocationSaleDetail> modulaLocations}) =
      _$InventoryLocationSaleProgressImpl;

  factory _InventoryLocationSaleProgress.fromJson(Map<String, dynamic> json) =
      _$InventoryLocationSaleProgressImpl.fromJson;

  @override

  /// Danh sách vị trí kho / kệ (dòng đầu là ID = 0 "Chưa có vị trí").
  @JsonKey(name: 'ProductLocations')
  List<InventoryProductLocationSale> get productLocations;
  @override

  /// Danh sách tủ / tray Modula cha (dòng đầu là ID = 0 "Chưa có vị trí").
  @JsonKey(name: 'ModulaLocationGroups')
  List<InventoryModulaLocationSaleGroup> get modulaLocationGroups;
  @override

  /// Danh sách ô Modula chi tiết (dòng đầu là ID = 0 "Chưa có vị trí").
  @JsonKey(name: 'ModulaLocations')
  List<InventoryModulaLocationSaleDetail> get modulaLocations;
  @override
  @JsonKey(ignore: true)
  _$$InventoryLocationSaleProgressImplCopyWith<
          _$InventoryLocationSaleProgressImpl>
      get copyWith => throw _privateConstructorUsedError;
}
