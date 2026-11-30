// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approve_partlist_project_bloc.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ApprovePartListProjectStateCWProxy {
  ApprovePartListProjectState status(BaseStateStatus status);

  ApprovePartListProjectState message(String? message);

  ApprovePartListProjectState projects(List<ProjectItem> projects);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ApprovePartListProjectState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ApprovePartListProjectState(...).copyWith(id: 12, name: "My name")
  /// ````
  ApprovePartListProjectState call({
    BaseStateStatus? status,
    String? message,
    List<ProjectItem>? projects,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfApprovePartListProjectState.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfApprovePartListProjectState.copyWith.fieldName(...)`
class _$ApprovePartListProjectStateCWProxyImpl
    implements _$ApprovePartListProjectStateCWProxy {
  const _$ApprovePartListProjectStateCWProxyImpl(this._value);

  final ApprovePartListProjectState _value;

  @override
  ApprovePartListProjectState status(BaseStateStatus status) =>
      this(status: status);

  @override
  ApprovePartListProjectState message(String? message) =>
      this(message: message);

  @override
  ApprovePartListProjectState projects(List<ProjectItem> projects) =>
      this(projects: projects);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ApprovePartListProjectState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ApprovePartListProjectState(...).copyWith(id: 12, name: "My name")
  /// ````
  ApprovePartListProjectState call({
    Object? status = const $CopyWithPlaceholder(),
    Object? message = const $CopyWithPlaceholder(),
    Object? projects = const $CopyWithPlaceholder(),
  }) {
    return ApprovePartListProjectState(
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as BaseStateStatus,
      message: message == const $CopyWithPlaceholder()
          ? _value.message
          // ignore: cast_nullable_to_non_nullable
          : message as String?,
      projects: projects == const $CopyWithPlaceholder() || projects == null
          ? _value.projects
          // ignore: cast_nullable_to_non_nullable
          : projects as List<ProjectItem>,
    );
  }
}

extension $ApprovePartListProjectStateCopyWith on ApprovePartListProjectState {
  /// Returns a callable class that can be used as follows: `instanceOfApprovePartListProjectState.copyWith(...)` or like so:`instanceOfApprovePartListProjectState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ApprovePartListProjectStateCWProxy get copyWith =>
      _$ApprovePartListProjectStateCWProxyImpl(this);
}
