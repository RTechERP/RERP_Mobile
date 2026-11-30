import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rtc_erp/base/bloc/index.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/helpers/select_bottom_sheet_helper.dart';
import 'package:rtc_erp/di/injection.dart';
import 'package:rtc_erp/features/workplace/app/project/project_list/app/material_category/view/bloc/material_category_bloc.dart';
import 'package:rtc_erp/features/workplace/app/project/project_list/app/material_category/view/bloc/solution_bloc.dart';
import 'package:rtc_erp/features/workplace/app/project/project_list/app/material_category/view/bloc/version_bloc.dart';
import 'package:rtc_erp/features/workplace/app/project/project_list/app/material_category/view/pages/material_category_tab.dart';
import 'package:rtc_erp/features/workplace/app/project/project_list/app/material_category/view/pages/solution_tab.dart';
import 'package:rtc_erp/features/workplace/app/project/project_list/app/material_category/view/pages/version_tab.dart';
import 'package:rtc_erp/features/workplace/app/project/project_list/app/material_category/view/widgets/material_category_design.dart';
import 'package:rtc_erp/features/workplace/app/project/project_list/data/datasource/model/project_list_model.dart';

import '../bloc/approve_partlist_project_bloc.dart';

/// Màn "Duyệt partlist" - duyệt danh mục vật tư của dự án.
///
/// Mở từ menu Phê duyệt → "Duyệt partlist". Giao diện giống màn Danh mục
/// vật tư (3 tab Giải pháp / Phiên bản / Vật tư) nhưng thêm nút chọn dự án
/// ở góc phải AppBar. Chưa chọn dự án thì hiện trạng thái trống.
///
/// Các bloc lấy từ getIt nên dùng lại logic và card có sẵn của màn Danh mục
/// vật tư, không viết lại UI.
class ApprovePartListScreen extends StatefulWidget {
  const ApprovePartListScreen({super.key});

  @override
  State<ApprovePartListScreen> createState() => _ApprovePartListScreenState();
}

class _ApprovePartListScreenState extends State<ApprovePartListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  /// Danh sách dự án - nguồn cho sheet chọn dự án.
  ///
  /// Gọi API `/project/get-project-modal` qua [ApprovePartListProjectBloc].
  late final ApprovePartListProjectBloc _projectBloc;

  /// Bloc của 3 tab. Được tạo lại mỗi khi đổi dự án để không giữ dữ liệu
  /// của dự án trước.
  SolutionBloc? _solutionBloc;
  VersionBloc? _versionBloc;
  MaterialCategoryBloc? _materialCategoryBloc;

  /// Dự án đang chọn. Null khi chưa chọn.
  ProjectItem? _project;

  /// Tránh dispatch trùng `VersionEvent.init` cho cùng solutionId.
  int? _lastDispatchedSolutionId;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _projectBloc = getIt<ApprovePartListProjectBloc>()
      ..add(const ApprovePartListProjectEvent.init());
  }

  @override
  void dispose() {
    _solutionBloc?.close();
    _versionBloc?.close();
    _materialCategoryBloc?.close();
    _projectBloc.close();
    _tabController.dispose();
    super.dispose();
  }

  /// Mở sheet chọn dự án. Khi chọn dự án khác, tại lại bloc của 3 tab.
  ///
  /// Sheet mở ngay: danh sách dự án được bloc tải sẵn từ [initState] và đẩy
  /// vào sheet qua stream, nên không phải chờ dữ liệu mới hiện.
  Future<void> _openProjectSheet() async {
    await openSelectBottomSheet<ProjectItem>(
      context: context,
      title: 'Chọn dự án',
      itemsStream: _projectsStream(),
      displayText: (p) =>
          '${p.projectCode ?? ''} - ${p.projectName ?? ''}'.trim(),
      hintText: 'Tìm dự án...',
      initialSelectedItem: _project,
      onSelected: (picked) {
        _disposeTabBlocs();

        // Tạo bloc mới cho dự án vừa chọn trước khi rebuild, để UI hiển thị
        // ngay tab thay vì trạng thái trống.
        _solutionBloc = getIt<SolutionBloc>()
          ..add(SolutionEvent.init(projectRequestId: picked.id));
        _versionBloc = getIt<VersionBloc>();
        _materialCategoryBloc = getIt<MaterialCategoryBloc>();

        setState(() {
          _project = picked;
          _lastDispatchedSolutionId = null;
          _tabController.index = 0;
        });
      },
    );
  }

  /// Stream danh sách dự án cho sheet chọn dự án.
  ///
  /// Phát cả dữ liệu đã tải sẵn trong bloc lẫn các lần tải sau, để sheet luôn
  /// nhận được danh sách dù mở trước hay sau khi API trả về.
  Stream<List<ProjectItem>> _projectsStream() async* {
    final bloc = _projectBloc;

    final current = bloc.state;
    if (current.status == BaseStateStatus.success) {
      yield current.projects;
    }

    yield* bloc.stream
        .where((state) => state.status == BaseStateStatus.success)
        .map((state) => state.projects);
  }

  /// Đóng các bloc của 3 tab trước khi tạo lại theo dự án mới.
  void _disposeTabBlocs() {
    _solutionBloc?.close();
    _versionBloc?.close();
    _materialCategoryBloc?.close();
    _solutionBloc = null;
    _versionBloc = null;
    _materialCategoryBloc = null;
  }

  /// User tap 1 phiên bản ở tab Phiên bản - load danh mục vật tư và chuyển tab.
  ///
  /// [isPo] = true khi phiên bản thuộc nhóm PO - vật tư từ PO sẽ có thêm
  /// cặp chức năng TBP duyệt / TBP huỷ duyệt.
  void _onVersionSelected(
    int projectId,
    int versionId,
    int projectTypeId,
    bool isPo,
  ) {
    _materialCategoryBloc?.add(
      MaterialCategoryEvent.init(
        projectId: projectId,
        projectPartListVersionId: versionId,
        projectTypeId: projectTypeId,
        isPo: isPo,
      ),
    );
    _tabController.animateTo(2);
  }

  /// Tự gọi `VersionEvent.init` khi có solutionId đầu tiên từ SolutionBloc.
  void _onSolutionStateChanged(BuildContext context, SolutionState state) {
    final solutionId = state.solutions.isNotEmpty
        ? state.solutions.first.id
        : null;
    if (solutionId == null || solutionId == _lastDispatchedSolutionId) return;
    _lastDispatchedSolutionId = solutionId;
    _versionBloc?.add(VersionEvent.init(projectSolutionId: solutionId));
  }

  @override
  Widget build(BuildContext context) {
    final project = _project;

    return BaseScaffold(
      backgroundColor: McSurface.page,
      appBar: AppBarCommon(
        title: Text(
          'Duyệt partlist',
          style: AppStyles.headingTitle2.copyWith(
            fontWeight: FontWeight.w700,
            color: McSurface.textMain,
          ),
        ),
        centerTitle: false,
        actions: [_buildProjectButton()],
        onBackTap: () => context.pop(),
      ),
      body: project == null ? _buildEmptyState() : _buildProjectBody(project),
    );
  }

  /// Nội dung 3 tab của dự án đang chọn.
  Widget _buildProjectBody(ProjectItem project) {
    final solutionBloc = _solutionBloc;
    final versionBloc = _versionBloc;
    final materialCategoryBloc = _materialCategoryBloc;
    if (solutionBloc == null ||
        versionBloc == null ||
        materialCategoryBloc == null) {
      return _buildEmptyState();
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider<SolutionBloc>.value(value: solutionBloc),
        BlocProvider<VersionBloc>.value(value: versionBloc),
        BlocProvider<MaterialCategoryBloc>.value(value: materialCategoryBloc),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<SolutionBloc, SolutionState>(
            listener: _onSolutionStateChanged,
          ),
        ],
        // Key theo dự án để tab bên trong được dựng lại, không giữ trạng thái
        // chọn / mở rộng của dự án trước.
        child: KeyedSubtree(
          key: ValueKey(project.id),
          child: Column(
            children: [
              _buildTabBar(),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    const SolutionTab(),
                    VersionTab(
                      onVersionSelected: _onVersionSelected,
                      projectId: project.id,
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

  /// Trạng thái khi chưa chọn dự án.
  Widget _buildEmptyState() {
    return const Center(
      child: Text(
        'Chọn dự án ở góc phải để xem danh mục vật tư',
        style: TextStyle(fontSize: 13, color: McSurface.textSub),
        textAlign: TextAlign.center,
      ),
    );
  }

  /// Nút chọn dự án ở góc phải AppBar - hiện mã dự án đang chọn.
  Widget _buildProjectButton() {
    final code = (_project?.projectCode ?? '').trim();
    final label = code.isEmpty ? 'Chọn dự án' : code.toUpperCase();

    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: _openProjectSheet,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.primaryERP.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.folder_outlined,
                  size: 16,
                  color: AppColors.primaryERP,
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryERP,
                    height: 1.2,
                  ),
                ),
                const Icon(
                  Icons.arrow_drop_down_rounded,
                  size: 18,
                  color: AppColors.primaryERP,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// TabBar 3 tab: Giải pháp / Phiên bản / Vật tư.
  Widget _buildTabBar() {
    return Container(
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
        labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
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
    );
  }
}
