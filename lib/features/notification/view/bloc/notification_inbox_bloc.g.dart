// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_inbox_bloc.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$NotificationInboxStateCWProxy {
  NotificationInboxState status(BaseStateStatus status);

  NotificationInboxState message(String? message);

  NotificationInboxState items(List<NotificationInboxItem> items);

  NotificationInboxState isLoading(bool isLoading);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `NotificationInboxState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// NotificationInboxState(...).copyWith(id: 12, name: "My name")
  /// ````
  NotificationInboxState call({
    BaseStateStatus? status,
    String? message,
    List<NotificationInboxItem>? items,
    bool? isLoading,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfNotificationInboxState.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfNotificationInboxState.copyWith.fieldName(...)`
class _$NotificationInboxStateCWProxyImpl
    implements _$NotificationInboxStateCWProxy {
  const _$NotificationInboxStateCWProxyImpl(this._value);

  final NotificationInboxState _value;

  @override
  NotificationInboxState status(BaseStateStatus status) => this(status: status);

  @override
  NotificationInboxState message(String? message) => this(message: message);

  @override
  NotificationInboxState items(List<NotificationInboxItem> items) =>
      this(items: items);

  @override
  NotificationInboxState isLoading(bool isLoading) =>
      this(isLoading: isLoading);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `NotificationInboxState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// NotificationInboxState(...).copyWith(id: 12, name: "My name")
  /// ````
  NotificationInboxState call({
    Object? status = const $CopyWithPlaceholder(),
    Object? message = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
    Object? isLoading = const $CopyWithPlaceholder(),
  }) {
    return NotificationInboxState(
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as BaseStateStatus,
      message: message == const $CopyWithPlaceholder()
          ? _value.message
          // ignore: cast_nullable_to_non_nullable
          : message as String?,
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<NotificationInboxItem>,
      isLoading: isLoading == const $CopyWithPlaceholder() || isLoading == null
          ? _value.isLoading
          // ignore: cast_nullable_to_non_nullable
          : isLoading as bool,
    );
  }
}

extension $NotificationInboxStateCopyWith on NotificationInboxState {
  /// Returns a callable class that can be used as follows: `instanceOfNotificationInboxState.copyWith(...)` or like so:`instanceOfNotificationInboxState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$NotificationInboxStateCWProxy get copyWith =>
      _$NotificationInboxStateCWProxyImpl(this);
}
