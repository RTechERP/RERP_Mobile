import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../base/widgets/base_scaffold.dart';
import '../../../../../../base/widgets/base_widget.dart';
import '../../../../../../common/app_theme/index.dart';
import '../../../../../../common/constants/app_image.dart';
import '../../../../../../common/services/permissions/permission_service.dart';
import '../../../../../../common/utils/dialog/dialog_service.dart';
import '../../../../../../common/utils/navigation/navigation_utils.dart';
import '../../../../../../common/widgets/icon_grid.dart';
import '../../../../../../features/auth/data/repository/auth_repository.dart';
import '../../../../../../routes/route_names.dart';

import '../bloc/personal_approve_menu_bloc.dart';

/// Menu "Duyệt công" - chọn loại phiếu cần duyệt.
///
/// Đây là lớp menu thứ 2 trong flow Phê duyệt:
///   workspace → "Phê duyệt" (menu nhóm) → "Duyệt công" (màn này) → từng phiếu.
///
/// Khi user bấm 1 mục con, route được resolve theo permission hiện tại:
/// - Có quyền Senior (`N85` hoặc `personal_approve:senior`) → màn Senior.
/// - Có quyền TBP (`N1`/`N32`) → màn TBP với query `?tType=` (filter API).
/// - Không có quyền nào → báo lỗi.
///
/// Thứ tự ưu tiên: Senior > TBP.
///
/// Mỗi ô loại phiếu hiển thị badge số phiếu đang chờ TBP duyệt. Số được
/// gọi trực tiếp từ API khi vào màn (không cache) → luôn là số mới nhất.
class PersonalApproveTimesheetMenuScreen extends StatefulWidget {
  const PersonalApproveTimesheetMenuScreen({super.key});

  @override
  State<PersonalApproveTimesheetMenuScreen> createState() =>
      _PersonalApproveTimesheetMenuScreenState();
}

class _PersonalApproveTimesheetMenuScreenState
    extends
        BaseState<
          PersonalApproveTimesheetMenuScreen,
          PersonalApproveMenuEvent,
          PersonalApproveMenuState,
          PersonalApproveMenuBloc
        > {
  @override
  void initState() {
    super.initState();
    // Màn này chỉ cần số badge → gọi API đếm phiếu chờ duyệt.
    bloc.add(const PersonalApproveMenuEvent.loadPendingCounts());
  }

  @override
  Widget renderUI(BuildContext context) {
    return BaseScaffold(
      appBar: AppBarCommon(
        title: Text('Duyệt công', style: AppStyles.headingTitle2),
        onBackTap: () => onBack(context),
      ),
      body: _buildMenuContent(context),
    );
  }

  Widget _buildMenuContent(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: BlocBuilder<PersonalApproveMenuBloc, PersonalApproveMenuState>(
          buildWhen: (prev, curr) => prev.pendingCounts != curr.pendingCounts,
          builder: (context, state) => IconGrid(
            items: _kPersonalApproveSubMenus,
            countOf: (index) => state.countOf(_kPersonalApproveSubMenus[index].tType),
            onSelected: (index) =>
                _resolveAndNavigate(context, _kPersonalApproveSubMenus[index].tType),
          ),
        ),
      ),
    );
  }

  /// Resolve route theo permission của user hiện tại và navigate.
  ///
  /// Thứ tự ưu tiên:
  /// 1. Có quyền Senior (`N85` hoặc `personal_approve:senior`) → màn Senior.
  ///    (Admin mặc định có `personal_approve:senior` do `AppRole.admin` có
  ///    mọi permission — trừ khi admin cũng có `N1`/`N32` thì ưu tiên TBP.)
  /// 2. Có quyền TBP (`N1`/`N32`) → màn TBP với query `?tType=` để
  ///    API `getApproveTimesheet` filter theo loại phiếu.
  /// 3. Không có quyền nào → báo lỗi.
  Future<void> _resolveAndNavigate(BuildContext context, int tType) async {
    // Capture router trước khi await để tránh `use_build_context_synchronously`
    // sau khi gọi `AuthRepository.getCurrentUser()`.
    final router = GoRouter.of(context);
    final user = await AuthRepository.getCurrentUser();
    if (!mounted) return;

    final codes = (user?.permissions ?? '')
        .split(',')
        .map((e) => e.trim())
        .toSet();
    final hasTbp = codes.any(_tbpPermissionCodes.contains);
    final hasSenior =
        codes.contains('N85') ||
        PermissionService.hasAccess('personal_approve:senior');

    if (hasTbp) {
      // Có quyền TBP (N1/N32) → ưu tiên màn TBP với query `?tType=` để
      // API `getApproveTimesheet` filter theo loại phiếu.
      await router.push(RouteNames.personalApproveTimesheetByType(tType));
      // Quay lại từ màn duyệt → số badge có thể đã thay đổi → gọi lại API.
      _reloadCounts();
      return;
    }

    if (hasSenior) {
      // Senior duyệt: vào thẳng màn Senior (xem tất cả phiếu,
      // không filter theo tType).
      await router.push(RouteNames.personalApproveSeniorTimesheet);
      _reloadCounts();
      return;
    }

    if (context.mounted) {
      DialogService.showToastFailed(
        context: context,
        mess: 'Bạn không có quyền duyệt công. Vui lòng liên hệ quản trị.',
      );
    }
  }

  /// Mã permission cho phép user duyệt ở màn TBP.
  static const _tbpPermissionCodes = {'N1', 'N32'};

  /// Gọi lại API lấy số badge mới sau khi user duyệt xong quay lại menu.
  void _reloadCounts() {
    if (!mounted) return;
    bloc.add(const PersonalApproveMenuEvent.loadPendingCounts());
  }
}

/// Danh sách các mục con của menu Duyệt công.
///
/// Mỗi mục map sang 1 `tType` của API `getApproveTimesheet` (1..11).
/// Khi user bấm, route được mở với query `?tType=<value>` → màn TBP
/// filter API theo `TType` trong payload.
///
/// Thứ tự hiển thị lấy theo yêu cầu nghiệp vụ (không trùng với thứ tự
/// số `tType`).

const _kPersonalApproveSubMenus = <_PersonalApproveSubMenu>[
  _PersonalApproveSubMenu(
    tType: 1,
    imageUrl: AppImages.app_leave,
    label: 'Đăng ký nghỉ',
  ),
  _PersonalApproveSubMenu(
    tType: 2,
    imageUrl: AppImages.app_in_out,
    label: 'Đ.muộn - v.sớm',
  ),
  _PersonalApproveSubMenu(
    tType: 3,
    imageUrl: AppImages.app_overtime,
    label: 'Làm thêm',
  ),
  _PersonalApproveSubMenu(
    tType: 8,
    imageUrl: AppImages.app_overnight,
    label: 'Làm đêm',
  ),
  _PersonalApproveSubMenu(
    tType: 4,
    imageUrl: AppImages.app_work_trip,
    label: 'Công tác',
  ),
  _PersonalApproveSubMenu(
    tType: 9,
    imageUrl: AppImages.app_vehicle,
    label: 'Đặt xe',
  ),
  _PersonalApproveSubMenu(
    tType: 5,
    imageUrl: AppImages.app_wfh,
    label: 'WFH',
  ),
  _PersonalApproveSubMenu(
    tType: 6,
    imageUrl: AppImages.app_missed,
    label: 'Quên chấm công',
  ),
  _PersonalApproveSubMenu(
    tType: 7,
    imageUrl: AppImages.app_salary_advance,
    label: 'Tạm ứng lương',
  ),
  _PersonalApproveSubMenu(
    tType: 11,
    imageUrl: AppImages.app_vehicle,
    label: 'Đăng ký nhà nghỉ',
  ),
];

/// Nhãn mục menu Duyệt công theo `tType` — dùng để hiển thị tiêu đề
/// màn duyệt khớp với mục người dùng vừa chọn.
String? personalApproveTimesheetLabelOf(int tType) {
  for (final menu in _kPersonalApproveSubMenus) {
    if (menu.tType == tType) return menu.label;
  }
  return null;
}

/// Mô tả 1 mục con của menu Duyệt công.
///
/// Kế thừa từ [IconGridItem] để dùng chung widget `IconGrid` với màn
/// "Tổng hợp cá nhân".
class _PersonalApproveSubMenu extends IconGridItem {
  const _PersonalApproveSubMenu({
    required this.tType,
    required super.label,
    required super.imageUrl,
  });

  /// `TType` của API `getApproveTimesheet` tương ứng với loại phiếu.
  final int tType;
}

