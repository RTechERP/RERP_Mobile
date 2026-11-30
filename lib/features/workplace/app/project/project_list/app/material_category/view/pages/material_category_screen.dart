import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/di/injection.dart';

import '../bloc/material_category_bloc.dart';
import '../bloc/solution_bloc.dart';
import '../bloc/version_bloc.dart';
import '../widgets/material_category_design.dart';
import 'material_category_tab.dart';
import 'solution_tab.dart';
import 'version_tab.dart';

/// Màn hình chi tiết dự án với 3 tab:
/// - Tab 1: Giải pháp (SolutionTab)
/// - Tab 2: Phiên bản (VersionTab) - lấy solutionId từ solution đầu tiên
/// - Tab 3: Danh mục vật tư (MaterialCategoryTab) - lấy data khi user tap version item
class MaterialCategoryScreen extends StatefulWidget {
  const MaterialCategoryScreen({
    super.key,
    this.projectRequestId,
    this.versionId,
  });

  final int? projectRequestId;

  /// ID phiên bản được chọn từ tab Phiên bản - dùng để load danh sách vật tư.
  final int? versionId;

  @override
  State<MaterialCategoryScreen> createState() => _MaterialCategoryScreenState();
}

class _MaterialCategoryScreenState extends State<MaterialCategoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  /// Tránh dispatch trùng VersionEvent.init cho cùng solutionId.
  int? _lastDispatchedSolutionId;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onVersionSelected(
    int projectId,
    int versionId,
    int projectTypeId,
    bool isPo,
  ) {
    // Chuyển sang tab Vật tư và load data.
    context.read<MaterialCategoryBloc>().add(
      MaterialCategoryEvent.init(
        projectId: projectId,
        projectPartListVersionId: versionId,
        projectTypeId: projectTypeId,
        isPo: isPo,
      ),
    );
    _tabController.animateTo(2);
  }

  /// Auto-trigger VersionEvent.init khi có solutionId đầu tiên từ SolutionBloc.
  void _onSolutionStateChanged(BuildContext context, SolutionState state) {
    final solutionId = state.solutions.isNotEmpty
        ? state.solutions.first.id
        : null;
    if (solutionId == null || solutionId == _lastDispatchedSolutionId) return;
    _lastDispatchedSolutionId = solutionId;
    context.read<VersionBloc>().add(
      VersionEvent.init(projectSolutionId: solutionId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      backgroundColor: McSurface.page,
      appBar: AppBarCommon(
        title: Text(
          'Danh mục vật tư',
          style: AppStyles.headingTitle2.copyWith(
            fontWeight: FontWeight.w700,
            color: McSurface.textMain,
          ),
        ),
        onBackTap: () => context.pop(),
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider<SolutionBloc>(
            create: (_) => getIt<SolutionBloc>()
              ..add(
                SolutionEvent.init(projectRequestId: widget.projectRequestId),
              ),
          ),
          BlocProvider<VersionBloc>(create: (_) => getIt<VersionBloc>()),
        ],
        child: MultiBlocListener(
          listeners: [
            BlocListener<SolutionBloc, SolutionState>(
              listener: _onSolutionStateChanged,
            ),
          ],
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(bottom: BorderSide(color: McSurface.border)),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(
                    color: McSurface.accent,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: McSurface.accent.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  indicatorPadding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 8,
                  ),
                  dividerColor: Colors.transparent,
                  labelColor: Colors.white,
                  unselectedLabelColor: McSurface.textSub,
                  overlayColor: WidgetStateProperty.all(
                    McSurface.accent.withValues(alpha: 0.06),
                  ),
                  splashBorderRadius: BorderRadius.circular(20),
                  labelStyle: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  tabs: const [
                    Tab(
                      icon: Icon(Icons.lightbulb_outline, size: 17),
                      text: 'Giải pháp',
                      iconMargin: EdgeInsets.only(bottom: 3),
                    ),
                    Tab(
                      icon: Icon(Icons.layers_outlined, size: 17),
                      text: 'Phiên bản',
                      iconMargin: EdgeInsets.only(bottom: 3),
                    ),
                    Tab(
                      icon: Icon(Icons.category_outlined, size: 17),
                      text: 'Vật tư',
                      iconMargin: EdgeInsets.only(bottom: 3),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    const SolutionTab(),
                    VersionTab(
                      onVersionSelected: _onVersionSelected,
                      projectId: widget.projectRequestId,
                    ),
                    const MaterialCategoryTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
