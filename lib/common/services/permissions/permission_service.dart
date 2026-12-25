import '../../../features/auth/data/repository/auth_repository.dart';
import '../../../features/workplace/data/datasource/models/index.dart';
import '../../enums/permission_enum.dart';
import '../../enums/role_enum.dart';
import 'role_permission_map.dart';
import 'role_resolver.dart';

class PermissionService {
  PermissionService._();

  static final Map<String, AppPermission> _menuPermissionMap = {
    'report:sale': AppPermission.viewSaleReport,
    'report:tech': AppPermission.viewTechReport,
    'report:hr': AppPermission.viewHrReport,
    'report:marketing': AppPermission.viewMarketingReport,
    'report:agv': AppPermission.viewAgvReport,
    'report:ad': AppPermission.viewAdReport,
    'report:accountant': AppPermission.viewAccountingReport,
    'personal_approve:senior': AppPermission.viewSeniorApprove,
    'personal_approve:menu': AppPermission.viewPersonalApproveMenu,
  };

  static Set<AppPermission> _cachedPermissions = {};
  static bool _initialized = false;

  /// Mã quyền thô của user hiện tại (vd. `N1`, `N144`) để kiểm tra quyền
  /// nghiệp vụ theo API (MD mục 2.1), tách khỏi [AppPermission] của menu.
  static Set<String> _cachedPermissionCodes = {};
  static bool _cachedIsAdmin = false;

  /// Init permission theo user hiện tại
  static Future<void> init() async {
    final user = await AuthRepository.getCurrentUser();

    if (user == null) {
      reset();
      return;
    }

    final roles = RoleResolver.resolve(user);

    _cachedPermissions = _collectPermissions(roles);
    _cachedPermissionCodes = user.permissions
        .split(',')
        .map((e) => e.trim().toUpperCase())
        .where((e) => e.isNotEmpty)
        .toSet();
    _cachedIsAdmin = user.isAdmin;
    _initialized = true;
  }

  /// Reset hoàn toàn (dùng khi logout)
  static void reset() {
    _cachedPermissions = {};
    _cachedPermissionCodes = {};
    _cachedIsAdmin = false;
    _initialized = false;
  }

  /// Được quyền ghi vị trí Kho Sale hay không (MD mục 2.1: `N1`/`N144`).
  ///
  /// Không có quyền thì ẩn nút gán/chuyển vị trí; các API GET tra cứu vẫn
  /// dùng bình thường. Server trả 403 cho POST ghi nếu thiếu quyền.
  static bool get canAssignSaleLocation =>
      _initialized &&
      (_cachedIsAdmin ||
          _cachedPermissionCodes.intersection(const {'N1', 'N144'}).isNotEmpty);

  static bool hasAccess(String itemId) {
    if (!_initialized) {
      return false;
    }

    final requiredPermission = _menuPermissionMap[itemId];
    if (requiredPermission == null) return false;

    return _cachedPermissions.contains(requiredPermission);
  }

  static List<AppItemModel> mapItems(List<AppItemModel> items) {
    return items.map((item) {
      final enabled = hasAccess(item.id);

      return item.copyWith(enabled: enabled, opacity: enabled ? 1.0 : 0.4);
    }).toList();
  }

  static Set<AppPermission> _collectPermissions(Set<AppRole> roles) {
    final result = <AppPermission>{};

    for (final role in roles) {
      final perms = RolePermissionMap.map[role];
      if (perms != null) {
        result.addAll(perms);
      }
    }

    return result;
  }
}