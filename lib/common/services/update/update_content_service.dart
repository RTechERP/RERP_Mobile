import '../../../di/injection.dart';
import '../../config/app_version_config.dart';
import '../../local_data/shared_pref.dart';

/// Quản lý việc hiển thị dialog "nội dung cập nhật" đúng 1 lần cho mỗi phiên bản.
///
/// Chỉ hiện khi app vừa được update: version đang chạy khác version đã lưu ở lần
/// mở trước. Lần cài đặt đầu tiên (chưa có version nào được lưu) sẽ KHÔNG hiện.
class UpdateContentService {
  static const String _lastVersionKey = 'updateContentShownVersion';

  /// Nội dung cập nhật cần hiển thị, `null` nếu không có.
  static String? get pendingContent {
    final content = AppVersionConfig.updateContent?.trim();
    if (content == null || content.isEmpty) return null;
    return content;
  }

  /// `true` nếu version đang chạy khác version đã lưu (tức là vừa được update).
  /// Lần đầu cài app sẽ lưu version hiện tại và trả về `false`.
  static Future<bool> shouldShow() async {
    if (pendingContent == null) return false;

    final currentVersion = AppVersionConfig.currentAppVersion;
    final storedVersion =
        await getIt<LocalStorage>().get<String>(_lastVersionKey);

    // Chưa có version lưu trước đó → lần cài đầu tiên, không hiện nội dung update.
    if (storedVersion == null) {
      await _saveCurrentVersion();
      return false;
    }

    return storedVersion != currentVersion;
  }

  /// Đánh dấu đã hiển thị nội dung cập nhật cho version đang chạy.
  static Future<void> markAsShown() => _saveCurrentVersion();

  static Future<void> _saveCurrentVersion() async {
    await getIt<LocalStorage>().save(
      _lastVersionKey,
      AppVersionConfig.currentAppVersion,
    );
  }
}
