// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_count_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AssetUnapproveQuantity _$AssetUnapproveQuantityFromJson(
    Map<String, dynamic> json) {
  return _AssetUnapproveQuantity.fromJson(json);
}

/// @nodoc
mixin _$AssetUnapproveQuantity {
  @JsonKey(name: 'TotalUnapproved')
  int? get totalUnapproved => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AssetUnapproveQuantityCopyWith<AssetUnapproveQuantity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssetUnapproveQuantityCopyWith<$Res> {
  factory $AssetUnapproveQuantityCopyWith(AssetUnapproveQuantity value,
          $Res Function(AssetUnapproveQuantity) then) =
      _$AssetUnapproveQuantityCopyWithImpl<$Res, AssetUnapproveQuantity>;
  @useResult
  $Res call({@JsonKey(name: 'TotalUnapproved') int? totalUnapproved});
}

/// @nodoc
class _$AssetUnapproveQuantityCopyWithImpl<$Res,
        $Val extends AssetUnapproveQuantity>
    implements $AssetUnapproveQuantityCopyWith<$Res> {
  _$AssetUnapproveQuantityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalUnapproved = freezed,
  }) {
    return _then(_value.copyWith(
      totalUnapproved: freezed == totalUnapproved
          ? _value.totalUnapproved
          : totalUnapproved // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AssetUnapproveQuantityImplCopyWith<$Res>
    implements $AssetUnapproveQuantityCopyWith<$Res> {
  factory _$$AssetUnapproveQuantityImplCopyWith(
          _$AssetUnapproveQuantityImpl value,
          $Res Function(_$AssetUnapproveQuantityImpl) then) =
      __$$AssetUnapproveQuantityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'TotalUnapproved') int? totalUnapproved});
}

/// @nodoc
class __$$AssetUnapproveQuantityImplCopyWithImpl<$Res>
    extends _$AssetUnapproveQuantityCopyWithImpl<$Res,
        _$AssetUnapproveQuantityImpl>
    implements _$$AssetUnapproveQuantityImplCopyWith<$Res> {
  __$$AssetUnapproveQuantityImplCopyWithImpl(
      _$AssetUnapproveQuantityImpl _value,
      $Res Function(_$AssetUnapproveQuantityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalUnapproved = freezed,
  }) {
    return _then(_$AssetUnapproveQuantityImpl(
      totalUnapproved: freezed == totalUnapproved
          ? _value.totalUnapproved
          : totalUnapproved // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AssetUnapproveQuantityImpl implements _AssetUnapproveQuantity {
  const _$AssetUnapproveQuantityImpl(
      {@JsonKey(name: 'TotalUnapproved') this.totalUnapproved});

  factory _$AssetUnapproveQuantityImpl.fromJson(Map<String, dynamic> json) =>
      _$$AssetUnapproveQuantityImplFromJson(json);

  @override
  @JsonKey(name: 'TotalUnapproved')
  final int? totalUnapproved;

  @override
  String toString() {
    return 'AssetUnapproveQuantity(totalUnapproved: $totalUnapproved)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssetUnapproveQuantityImpl &&
            (identical(other.totalUnapproved, totalUnapproved) ||
                other.totalUnapproved == totalUnapproved));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, totalUnapproved);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AssetUnapproveQuantityImplCopyWith<_$AssetUnapproveQuantityImpl>
      get copyWith => __$$AssetUnapproveQuantityImplCopyWithImpl<
          _$AssetUnapproveQuantityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AssetUnapproveQuantityImplToJson(
      this,
    );
  }
}

abstract class _AssetUnapproveQuantity implements AssetUnapproveQuantity {
  const factory _AssetUnapproveQuantity(
          {@JsonKey(name: 'TotalUnapproved') final int? totalUnapproved}) =
      _$AssetUnapproveQuantityImpl;

  factory _AssetUnapproveQuantity.fromJson(Map<String, dynamic> json) =
      _$AssetUnapproveQuantityImpl.fromJson;

  @override
  @JsonKey(name: 'TotalUnapproved')
  int? get totalUnapproved;
  @override
  @JsonKey(ignore: true)
  _$$AssetUnapproveQuantityImplCopyWith<_$AssetUnapproveQuantityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
