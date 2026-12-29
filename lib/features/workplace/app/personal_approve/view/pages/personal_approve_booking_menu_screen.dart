import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../base/widgets/base_scaffold.dart';
import '../../../../../../common/app_theme/index.dart';
import '../../../../../../common/constants/index.dart';
import '../../../../../../common/utils/navigation/navigation_utils.dart';
import '../../../../../../common/widgets/icon_grid.dart';
import '../../../../../../routes/route_names.dart';

class PersonalApproveBookingGnMenuScreen extends StatefulWidget {
  const PersonalApproveBookingGnMenuScreen({super.key});

  @override
  State<PersonalApproveBookingGnMenuScreen> createState() =>
      _PersonalApproveBookingGnMenuScreenState();
}

class _PersonalApproveBookingGnMenuScreenState
    extends State<PersonalApproveBookingGnMenuScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      appBar: AppBarCommon(
        title: Text('Duyệt ĐX/NN', style: AppStyles.headingTitle2),
        onBackTap: () => onBack(context),
      ),
      body: _buildMenuContent(context),
    );
  }

  Widget _buildMenuContent(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: IconGrid(
          items: _kBookingGnSubMenus,
          countOf: (_) => 0,
          onSelected: (index) => _onSubMenuTap(context, _kBookingGnSubMenus[index]),
        ),
      ),
    );
  }

  /// Tap 1 mục con → navigate sang màn duyệt tương ứng.
  ///
  /// Logic đơn giản: mở thẳng `ApproveBookingGuestHousePage` với
  /// query `?type=` để phân biệt 3 luồng. Nếu cần phân quyền Senior/TBP
  /// riêng cho ĐX/NN, bổ sung check permission giống `_PersonalApproveTimesheetMenuScreenState`.
  void _onSubMenuTap(
    BuildContext context,
    _PersonalApproveBookingGnSubMenu menu,
  ) {
    // Duyệt ĐNTT có màn riêng; các mục còn lại dùng chung màn Duyệt file.
    if (menu.queryType == 'payment') {
      context.push(RouteNames.personalApproveBookingPayment);
      return;
    }
    context.push(
      '${RouteNames.personalApproveBookingGuestHouse}?type=${menu.queryType}',
    );
  }
}

/// 3 mục con của menu Duyệt ĐX/NN.
///
/// Thứ tự hiển thị: Duyệt file → Duyệt ĐNTT → Duyệt tạm ứng.
const _kBookingGnSubMenus = <_PersonalApproveBookingGnSubMenu>[
  _PersonalApproveBookingGnSubMenu(
    queryType: 'file',
    label: 'Duyệt file',
    imageUrl: AppImages.reg_general_contract,
  ),
  _PersonalApproveBookingGnSubMenu(
    queryType: 'payment',
    label: 'Duyệt ĐNTT',
    imageUrl: AppImages.reg_general_contract,
  ),
];

/// Mô tả 1 mục con của menu Duyệt ĐX/NN.
class _PersonalApproveBookingGnSubMenu extends IconGridItem {
  const _PersonalApproveBookingGnSubMenu({
    required this.queryType,
    required super.label,
    required super.imageUrl,
  });

  /// Query `?type=` gửi kèm khi navigate.
  final String queryType;
}
