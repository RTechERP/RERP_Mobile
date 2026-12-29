import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../base/bloc/index.dart';

/// Tạo stream danh sách dự án cho sheet chọn dự án, lấy từ state của bloc.
///
/// Mục đích: sheet mở ngay và hiện loading, sau đó tự hiển thị danh sách khi
/// bloc có dữ liệu — không cần chặn ở nơi gọi bằng snackbar.
///
/// Stream phát cả dữ liệu đã có sẵn trong bloc lẫn các lần tải sau, nên sheet
/// luôn nhận được danh sách dù mở trước hay sau khi API trả về.
///
/// Dùng [Stream.multi] nên stream có thể subscribe nhiều lần — mỗi lần mở
/// sheet đều tự đăng ký nghe bloc riêng và tự huỷ khi sheet đóng.
///
/// Cách nhận biết "đã tải xong":
/// - Nếu truyền [isLoaded], dùng điều kiện đó — dành cho bloc có sẵn cờ riêng
///   (ví dụ `lookupFetched`) hoặc bloc gán danh sách cùng lúc với `status`.
/// - Nếu không truyền, so sánh *identity* của list trong state: bloc gán list
///   mới mỗi khi API trả về, nên instance đổi ⇒ đã tải xong (kể cả khi API
///   trả về danh sách rỗng) và sheet tắt loading.
///
/// Tham số:
/// - [bloc]: bloc đang quản lý danh sách dự án.
/// - [selectItems]: lấy danh sách dự án từ state của bloc.
/// - [isLoaded]: điều kiện xác định state đã tải xong danh sách.
Stream<List<T>> projectItemsStream<T, S extends BaseBlocState>(
  BlocBase<S> bloc, {
  required List<T> Function(S state) selectItems,
  bool Function(S state)? isLoaded,
}) {
  return Stream.multi((controller) {
    final current = bloc.state;
    final currentItems = selectItems(current);

    void emitItems(S state) {
      if (isLoaded != null) {
        if (isLoaded(state)) controller.add(selectItems(state));
        return;
      }

      final items = selectItems(state);

      // Chưa có dữ liệu mới nào (vẫn là list ban đầu) → chưa tải xong.
      if (identical(items, currentItems)) return;

      controller.add(items);
    }

    final subscription = bloc.stream.listen(
      emitItems,
      onError: controller.addError,
    );

    controller.onCancel = subscription.cancel;

    // Đã có sẵn dữ liệu từ lần tải trước → phát ngay, không hiện loading.
    if (isLoaded != null) {
      if (isLoaded(current)) controller.add(currentItems);
      return;
    }

    if (currentItems.isNotEmpty) controller.add(currentItems);
  });
}
