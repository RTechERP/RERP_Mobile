// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'borrow_history_bloc.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BorrowHistoryStateCWProxy {
  BorrowHistoryState status(BaseStateStatus status);

  BorrowHistoryState message(String? message);

  BorrowHistoryState items(List<BorrowHistoryItem> items);

  BorrowHistoryState searchKeyword(String searchKeyword);

  BorrowHistoryState statuses(List<int> statuses);

  BorrowHistoryState dateStart(DateTime? dateStart);

  BorrowHistoryState dateEnd(DateTime? dateEnd);

  BorrowHistoryState isRefreshing(bool isRefreshing);

  BorrowHistoryState isReturning(bool isReturning);

  BorrowHistoryState returnRound(int returnRound);

  BorrowHistoryState returnMessage(String? returnMessage);

  BorrowHistoryState selectedIds(Set<int> selectedIds);

  BorrowHistoryState returnTotal(int returnTotal);

  BorrowHistoryState returnedCount(int returnedCount);

  BorrowHistoryState returnFailedCount(int returnFailedCount);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `BorrowHistoryState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// BorrowHistoryState(...).copyWith(id: 12, name: "My name")
  /// ````
  BorrowHistoryState call({
    BaseStateStatus? status,
    String? message,
    List<BorrowHistoryItem>? items,
    String? searchKeyword,
    List<int>? statuses,
    DateTime? dateStart,
    DateTime? dateEnd,
    bool? isRefreshing,
    bool? isReturning,
    int? returnRound,
    String? returnMessage,
    Set<int>? selectedIds,
    int? returnTotal,
    int? returnedCount,
    int? returnFailedCount,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfBorrowHistoryState.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfBorrowHistoryState.copyWith.fieldName(...)`
class _$BorrowHistoryStateCWProxyImpl implements _$BorrowHistoryStateCWProxy {
  const _$BorrowHistoryStateCWProxyImpl(this._value);

  final BorrowHistoryState _value;

  @override
  BorrowHistoryState status(BaseStateStatus status) => this(status: status);

  @override
  BorrowHistoryState message(String? message) => this(message: message);

  @override
  BorrowHistoryState items(List<BorrowHistoryItem> items) => this(items: items);

  @override
  BorrowHistoryState searchKeyword(String searchKeyword) =>
      this(searchKeyword: searchKeyword);

  @override
  BorrowHistoryState statuses(List<int> statuses) => this(statuses: statuses);

  @override
  BorrowHistoryState dateStart(DateTime? dateStart) =>
      this(dateStart: dateStart);

  @override
  BorrowHistoryState dateEnd(DateTime? dateEnd) => this(dateEnd: dateEnd);

  @override
  BorrowHistoryState isRefreshing(bool isRefreshing) =>
      this(isRefreshing: isRefreshing);

  @override
  BorrowHistoryState isReturning(bool isReturning) =>
      this(isReturning: isReturning);

  @override
  BorrowHistoryState returnRound(int returnRound) =>
      this(returnRound: returnRound);

  @override
  BorrowHistoryState returnMessage(String? returnMessage) =>
      this(returnMessage: returnMessage);

  @override
  BorrowHistoryState selectedIds(Set<int> selectedIds) =>
      this(selectedIds: selectedIds);

  @override
  BorrowHistoryState returnTotal(int returnTotal) =>
      this(returnTotal: returnTotal);

  @override
  BorrowHistoryState returnedCount(int returnedCount) =>
      this(returnedCount: returnedCount);

  @override
  BorrowHistoryState returnFailedCount(int returnFailedCount) =>
      this(returnFailedCount: returnFailedCount);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `BorrowHistoryState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// BorrowHistoryState(...).copyWith(id: 12, name: "My name")
  /// ````
  BorrowHistoryState call({
    Object? status = const $CopyWithPlaceholder(),
    Object? message = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
    Object? searchKeyword = const $CopyWithPlaceholder(),
    Object? statuses = const $CopyWithPlaceholder(),
    Object? dateStart = const $CopyWithPlaceholder(),
    Object? dateEnd = const $CopyWithPlaceholder(),
    Object? isRefreshing = const $CopyWithPlaceholder(),
    Object? isReturning = const $CopyWithPlaceholder(),
    Object? returnRound = const $CopyWithPlaceholder(),
    Object? returnMessage = const $CopyWithPlaceholder(),
    Object? selectedIds = const $CopyWithPlaceholder(),
    Object? returnTotal = const $CopyWithPlaceholder(),
    Object? returnedCount = const $CopyWithPlaceholder(),
    Object? returnFailedCount = const $CopyWithPlaceholder(),
  }) {
    return BorrowHistoryState(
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
          : items as List<BorrowHistoryItem>,
      searchKeyword:
          searchKeyword == const $CopyWithPlaceholder() || searchKeyword == null
              ? _value.searchKeyword
              // ignore: cast_nullable_to_non_nullable
              : searchKeyword as String,
      statuses: statuses == const $CopyWithPlaceholder() || statuses == null
          ? _value.statuses
          // ignore: cast_nullable_to_non_nullable
          : statuses as List<int>,
      dateStart: dateStart == const $CopyWithPlaceholder()
          ? _value.dateStart
          // ignore: cast_nullable_to_non_nullable
          : dateStart as DateTime?,
      dateEnd: dateEnd == const $CopyWithPlaceholder()
          ? _value.dateEnd
          // ignore: cast_nullable_to_non_nullable
          : dateEnd as DateTime?,
      isRefreshing:
          isRefreshing == const $CopyWithPlaceholder() || isRefreshing == null
              ? _value.isRefreshing
              // ignore: cast_nullable_to_non_nullable
              : isRefreshing as bool,
      isReturning:
          isReturning == const $CopyWithPlaceholder() || isReturning == null
              ? _value.isReturning
              // ignore: cast_nullable_to_non_nullable
              : isReturning as bool,
      returnRound:
          returnRound == const $CopyWithPlaceholder() || returnRound == null
              ? _value.returnRound
              // ignore: cast_nullable_to_non_nullable
              : returnRound as int,
      returnMessage: returnMessage == const $CopyWithPlaceholder()
          ? _value.returnMessage
          // ignore: cast_nullable_to_non_nullable
          : returnMessage as String?,
      selectedIds:
          selectedIds == const $CopyWithPlaceholder() || selectedIds == null
              ? _value.selectedIds
              // ignore: cast_nullable_to_non_nullable
              : selectedIds as Set<int>,
      returnTotal:
          returnTotal == const $CopyWithPlaceholder() || returnTotal == null
              ? _value.returnTotal
              // ignore: cast_nullable_to_non_nullable
              : returnTotal as int,
      returnedCount:
          returnedCount == const $CopyWithPlaceholder() || returnedCount == null
              ? _value.returnedCount
              // ignore: cast_nullable_to_non_nullable
              : returnedCount as int,
      returnFailedCount: returnFailedCount == const $CopyWithPlaceholder() ||
              returnFailedCount == null
          ? _value.returnFailedCount
          // ignore: cast_nullable_to_non_nullable
          : returnFailedCount as int,
    );
  }
}

extension $BorrowHistoryStateCopyWith on BorrowHistoryState {
  /// Returns a callable class that can be used as follows: `instanceOfBorrowHistoryState.copyWith(...)` or like so:`instanceOfBorrowHistoryState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BorrowHistoryStateCWProxy get copyWith =>
      _$BorrowHistoryStateCWProxyImpl(this);
}
