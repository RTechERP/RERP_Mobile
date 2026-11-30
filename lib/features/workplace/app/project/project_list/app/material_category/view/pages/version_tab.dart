import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rtc_erp/base/bloc/index.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

import '../bloc/version_bloc.dart';
import '../models/version_item.dart';
import '../widgets/material_category_design.dart';
import '../widgets/material_category_info_card.dart';

/// Tab "Phiên bản" hiển thị danh sách phiên bản (GP + PO) của giải pháp.
///
/// Chia 2 mục con bằng segmented control: "Giải pháp" và "PO",
/// mỗi mục có badge số lượng. Tự đọc SolutionBloc đang hoạt động để lấy
/// solutionId (solution đầu tiên), tránh truyền qua prop vì TabBarView swap
/// widget dẫn tới prop lỗi thời khi remount.
class VersionTab extends StatefulWidget {
  const VersionTab({
    super.key,
    required this.onVersionSelected,
    this.projectId,
  });

  /// Callback khi user tap vào một phiên bản - truyền projectId + versionId.
  ///
  /// [isPo] = true khi phiên bản thuộc nhóm PO, false khi thuộc nhóm GP.
  /// Vật tư lấy từ phiên bản PO có thêm 2 chức năng duyệt của TBP.
  final void Function(
    int projectId,
    int versionId,
    int projectTypeId,
    bool isPo,
  )
  onVersionSelected;

  /// ID dự án (projectRequestId) - ưu tiên dùng làm projectId khi gọi API
  /// thay vì ProjectID trong response version (là id giải pháp).
  final int? projectId;

  @override
  State<VersionTab> createState() => _VersionTabState();
}

class _VersionTabState
    extends
        BaseShareState<VersionTab, VersionEvent, VersionState, VersionBloc> {
  /// Mục con đang chọn: 0 = Phiên bản Giải pháp, 1 = Phiên bản PO.
  int _segmentIndex = 0;

  /// Tập id danh mục (ProjectTypeID) đang được mở rộng.
  /// Tất cả danh mục mặc định mở sẵn để user thấy đủ danh sách phiên bản.
  final Set<int> _expandedCategories = <int>{};

  /// Tập id danh mục của lần dựng gần nhất — dùng phát hiện danh sách
  /// danh mục thay đổi để mở lại toàn bộ.
  Set<int> _lastGroupIds = const <int>{};

  @override
  VersionBloc provideBloc(BuildContext context) =>
      BlocProvider.of<VersionBloc>(context);

  @override
  Widget renderUI(BuildContext context) {
    return BlocBuilder<VersionBloc, VersionState>(
      bloc: bloc,
      builder: (context, state) {
        if (state.status == BaseStateStatus.loading && state.versions.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == BaseStateStatus.failed && state.versions.isEmpty) {
          return McEmptyState(
            icon: Icons.error_outline_rounded,
            title: 'Không tải được danh sách phiên bản',
            subtitle: state.message ?? 'Có lỗi xảy ra, vui lòng thử lại',
            color: AppColors.red,
          );
        }

        final versions = state.versions;
        final solutionVersions = versions
            .where((v) => v.type == VersionType.solutionVersion)
            .toList();
        final poVersions = versions
            .where((v) => v.type == VersionType.poVersion)
            .toList();

        if (versions.isEmpty) {
          return const McEmptyState(
            icon: Icons.layers_outlined,
            title: 'Chưa có phiên bản nào',
            subtitle: 'Chọn một giải pháp để xem các phiên bản tương ứng',
          );
        }

        final current = _segmentIndex == 0 ? solutionVersions : poVersions;

        if (current.isEmpty) {
          return Column(
            children: [
              _buildSegmentTabs(solutionVersions, poVersions),
              Expanded(
                child: McEmptyState(
                  icon: _segmentIndex == 0
                      ? Icons.lightbulb_outline
                      : Icons.receipt_long_outlined,
                  title: _segmentIndex == 0
                      ? 'Chưa có phiên bản GP'
                      : 'Chưa có phiên bản PO',
                  subtitle: 'Nhóm này hiện chưa có dữ liệu',
                ),
              ),
            ],
          );
        }

        // Gom phiên bản theo danh mục (ProjectTypeID) để phân loại.
        final groups = _groupByCategory(current);
        // Mở sẵn toàn bộ danh mục. Khi danh sách danh mục thay đổi (đổi
        // nhóm GP/PO hoặc reload dữ liệu) thì mở lại tất cả.
        final groupIds = groups.keys.toSet();
        if (!_sameIds(groupIds, _lastGroupIds)) {
          _lastGroupIds = groupIds;
          _expandedCategories
            ..clear()
            ..addAll(groupIds);
        }

        return Column(
          children: [
            _buildSegmentTabs(solutionVersions, poVersions),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.02),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                ),
                child: ListView.builder(
                  key: ValueKey(_segmentIndex),
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
                  itemCount: groups.length,
                  itemBuilder: (context, index) {
                    final entry = groups.entries.elementAt(index);
                    final category = entry.value;
                    final versions = category.versions;
                    final expanded = _expandedCategories.contains(category.id);
                    final accent = _segmentIndex == 0
                        ? McSurface.accent
                        : const Color(0xFF16A34A);

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _CategoryHeader(
                            title: category.name,
                            count: versions.length,
                            color: accent,
                            expanded: expanded,
                            onToggle: () => setState(() {
                              if (expanded) {
                                _expandedCategories.remove(category.id);
                              } else {
                                _expandedCategories.add(category.id);
                              }
                            }),
                          ),
                          // Danh sách trong nhóm: mở ra mượt bằng AnimatedSize.
                          AnimatedSize(
                            duration: const Duration(milliseconds: 260),
                            curve: Curves.easeOutCubic,
                            alignment: Alignment.topCenter,
                            child: expanded
                                ? Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: Column(
                                      children: [
                                        for (
                                          int i = 0;
                                          i < versions.length;
                                          i++
                                        )
                                          Padding(
                                            padding: EdgeInsets.only(
                                              bottom: i == versions.length - 1
                                                  ? 0
                                                  : 10,
                                            ),
                                            child: VersionCard(
                                              index: i + 1,
                                              item: versions[i],
                                              accentColor: accent,
                                              onTap: () {
                                                final version = versions[i];
                                                if (version.projectId != null) {
                                                  widget.onVersionSelected(
                                                    widget.projectId ??
                                                        version.projectId!,
                                                    version.id,
                                                    version.projectTypeId ?? 0,
                                                    version.type ==
                                                        VersionType.poVersion,
                                                  );
                                                }
                                              },
                                            ),
                                          ),
                                      ],
                                    ),
                                  )
                                : const SizedBox(width: double.infinity),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  /// So sánh 2 tập id có giống nhau không (không quan tâm thứ tự).
  bool _sameIds(Set<int> a, Set<int> b) {
    if (a.length != b.length) return false;
    return a.containsAll(b);
  }

  /// Segmented control chia 2 mục con kèm badge số lượng.
  Widget _buildSegmentTabs(
    List<VersionItem> solutionVersions,
    List<VersionItem> poVersions,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: McSegmentedTabs(
        selectedIndex: _segmentIndex,
        onChanged: (i) => setState(() {
          _segmentIndex = i;
          // Đổi nhóm phiên bản: danh mục của nhóm mới sẽ được mở toàn bộ.
          _expandedCategories.clear();
          _lastGroupIds = const <int>{};
        }),
        items: [
          McSegmentItem(
            label: 'Giải pháp',
            count: solutionVersions.length,
            color: McSurface.accent,
            icon: Icons.lightbulb_outline,
          ),
          McSegmentItem(
            label: 'PO',
            count: poVersions.length,
            color: const Color(0xFF16A34A),
            icon: Icons.receipt_long_outlined,
          ),
        ],
      ),
    );
  }

  /// Gom danh sách phiên bản theo danh mục (ProjectTypeID).
  ///
  /// Dùng [ProjectTypeID] làm khoá vì một dự án có thể có nhiều loại
  /// danh mục vật tư khác nhau. Tên danh mục lấy từ `ProjectTypeName`.
  Map<int, _VersionCategory> _groupByCategory(List<VersionItem> versions) {
    final groups = <int, _VersionCategory>{};
    for (final v in versions) {
      final id = v.projectTypeId ?? 0;
      final name = v.projectTypeName.trim();
      groups
          .putIfAbsent(
            id,
            () => _VersionCategory(
              id: id,
              name: name.isEmpty ? 'Danh mục $id' : name,
            ),
          )
          .versions
          .add(v);
    }
    return groups;
  }
}

/// Nhóm phiên bản theo danh mục (ProjectTypeID).
class _VersionCategory {
  _VersionCategory({required this.id, required this.name});

  /// Khoá nhóm = `ProjectTypeID`.
  final int id;

  /// Tên danh mục = `ProjectTypeName`.
  final String name;

  final List<VersionItem> versions = [];
}

/// Header nhóm danh mục — bấm để mở / thu gọn danh sách phiên bản.
class _CategoryHeader extends StatelessWidget {
  const _CategoryHeader({
    required this.title,
    required this.count,
    required this.color,
    required this.expanded,
    required this.onToggle,
  });

  final String title;
  final int count;
  final Color color;
  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onToggle,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            color: color.withValues(alpha: expanded ? 0.14 : 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: color.withValues(alpha: expanded ? 0.38 : 0.22),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: expanded ? 0.22 : 0.16),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(Icons.category_rounded, size: 16, color: color),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: color,
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$count phiên bản',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: McSurface.textSub,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedRotation(
                turns: expanded ? 0.5 : 0,
                duration: const Duration(milliseconds: 240),
                curve: Curves.easeOutCubic,
                child: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 22,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Card hiển thị thông tin một phiên bản.
///
/// Dùng chung khung [McInfoCard] với card Giải pháp.
/// - Tầng 1: pill trạng thái (đang dùng / TBP / duyệt / chốt DMVT / phát sinh).
/// - Tầng 2: mã phiên bản + tên phiên bản.
/// - Tầng 3: khối nội dung (mô tả, nhu cầu khách, scope, phát sinh).
class VersionCard extends StatelessWidget {
  const VersionCard({
    super.key,
    required this.index,
    required this.item,
    this.onTap,
    this.accentColor = McSurface.accent,
  });

  final int index;

  final VersionItem item;
  final VoidCallback? onTap;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final usageColor = VersionStatusColors.colorForUsage(item.usage);
    final approvalColor = VersionStatusColors.colorForApproval(item.approval);
    final tbpColor = VersionStatusColors.colorForTbp(item.tbpStatus);

    final versionName = (item.versionName ?? '').trim();
    final description = item.description.trim();
    final demand = (item.customerDemand ?? '').trim();
    final included = (item.scopeIncluded ?? '').trim();
    final excluded = (item.scopeExcluded ?? '').trim();
    final contentError = (item.contentError ?? '').trim();

    return McInfoCard(
      accentColor: accentColor,
      onTap: onTap,
      statusPills: [
        // Các pill có nguồn boolean chỉ hiển thị khi giá trị đó là true.
        if (item.usage == VersionUsageStatus.inUse)
          McStatusPill(
            label: item.usage.label,
            color: usageColor,
            icon: Icons.toggle_on_rounded,
          ),
        if (item.tbpStatus == VersionTbpStatus.approved)
          McStatusPill(
            label: item.tbpStatus.label,
            color: tbpColor,
            icon: Icons.verified_user_outlined,
          ),
        if (item.approval == VersionApprovalStatus.approved)
          McStatusPill(
            label: item.approval.label,
            color: approvalColor,
            icon: Icons.check_circle_outline_rounded,
          ),
        if (item.isConsumable)
          McStatusPill(
            label: 'Đã chốt DMVT',
            color: const Color(0xFF16A34A),
            icon: Icons.inventory_2_outlined,
          ),
        if (item.isProblem)
          McStatusPill(
            label: 'Phát sinh',
            color: const Color(0xFFDC2626),
            icon: Icons.report_problem_outlined,
          ),
      ],
      code: item.codeNew?.isNotEmpty == true ? item.codeNew! : item.code,
      // Mã phiên bản highlight theo nhóm GP / PO.
      highlightCode: true,
      subtitle: versionName,
      contentBlocks: [
        if (description.isNotEmpty && description != '--')
          McContentBlock(
            icon: Icons.description_outlined,
            label: 'Mô tả phiên bản',
            content: description,
            color: McSurface.textMain,
          ),
        if (demand.isNotEmpty)
          McContentBlock(
            icon: Icons.groups_2_outlined,
            label: 'Nhu cầu khách hàng',
            content: demand,
            color: const Color(0xFF1D4ED8),
          ),
        if (included.isNotEmpty || excluded.isNotEmpty)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (included.isNotEmpty)
                Expanded(
                  child: McContentBlock(
                    icon: Icons.check_circle_outline_rounded,
                    label: 'Scope bao gồm',
                    content: included,
                    color: const Color(0xFF15803D),
                  ),
                ),
              if (included.isNotEmpty && excluded.isNotEmpty)
                const SizedBox(width: 8),
              if (excluded.isNotEmpty)
                Expanded(
                  child: McContentBlock(
                    icon: Icons.cancel_outlined,
                    label: 'Scope loại trừ',
                    content: excluded,
                    color: const Color(0xFFB91C1C),
                  ),
                ),
            ],
          ),
        if (contentError.isNotEmpty)
          McContentBlock(
            icon: Icons.report_problem_outlined,
            label: 'Nội dung phát sinh',
            content: contentError,
            color: const Color(0xFFDC2626),
            bordered: true,
          ),
      ],
    );
  }
}
