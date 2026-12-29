import 'package:bloc/bloc.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../base/bloc/index.dart';
import '../../../../../base/network/errors/extension.dart';
import '../../../../../common/logger/index.dart';
import '../../data/datasource/models/notification_inbox_item.dart';
import '../../data/repository/notification_inbox_repo.dart';

part 'notification_inbox_event.dart';
part 'notification_inbox_state.dart';
part 'notification_inbox_bloc.g.dart';
part 'notification_inbox_bloc.freezed.dart';

/// Bloc gom số việc cần xử lý của mọi nguồn thông báo vào một chỗ.
///
/// UI (chuông trên Bảng tin, sheet nhóm thông báo) chỉ cần đọc state này,
/// không cần biết có bao nhiêu API phía sau. Thêm API thông báo mới chỉ cần
/// sửa repo, bloc này giữ nguyên.
@injectable
class NotificationInboxBloc
    extends BaseBloc<NotificationInboxEvent, NotificationInboxState> {
  NotificationInboxBloc(this._repo, this._log)
    : super(NotificationInboxState.init()) {
    on<NotificationInboxEvent>((event, emit) async {
      await event.when(
        load: () => _onLoad(emit),
        refresh: () => _onLoad(emit, showLoading: false),
      );
    });
  }

  final NotificationInboxRepo _repo;
  final LogUtils _log;

  /// Lấy số việc cần xử lý của tất cả nguồn.
  ///
  /// [showLoading] = false khi refresh ngầm (app resume, sau khi duyệt xong)
  /// để chuông giữ số cũ thay vì nháy về 0.
  Future<void> _onLoad(
    Emitter<NotificationInboxState> emit, {
    bool showLoading = true,
  }) async {
    if (state.isLoading) return;
    emit(
      state.copyWith(
        status: showLoading ? BaseStateStatus.loading : state.status,
        isLoading: true,
        message: null,
      ),
    );

    final res = await _repo.getUnreadItems();

    res.fold(
      (err) => emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          isLoading: false,
          message: err.getErrorMessage,
        ),
      ),
      (items) {
        final summary = items
            .map((item) => '${item.id}=${item.count}')
            .join(', ');
        _log.logI('✅ Notification counts: $summary');
        emit(
          state.copyWith(
            status: BaseStateStatus.success,
            isLoading: false,
            items: items,
          ),
        );
      },
    );
  }
}
