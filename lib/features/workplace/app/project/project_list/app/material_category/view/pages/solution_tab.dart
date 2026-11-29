import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rtc_erp/base/bloc/index.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

import '../bloc/solution_bloc.dart';
import '../models/solution_item.dart';
import '../widgets/material_category_design.dart';
import '../widgets/material_category_info_card.dart';

/// Tab "Giải pháp" hiển thị danh sách giải pháp của dự án dạng card.
///
/// Bloc do MaterialCategoryScreen cung cấp; tab này không close bloc
/// khi dispose để bloc sống xuyên suốt màn hình.
class SolutionTab extends StatefulWidget {
  const SolutionTab({super.key});

  @override
  State<SolutionTab> createState() => _SolutionTabState();
}

class _SolutionTabState
    extends
        BaseShareState<
          SolutionTab,
          SolutionEvent,
          SolutionState,
          SolutionBloc
        > {
  @override
  SolutionBloc provideBloc(BuildContext context) =>
      BlocProvider.of<SolutionBloc>(context);

  @override
  Widget renderUI(BuildContext context) {
    return BlocBuilder<SolutionBloc, SolutionState>(
      bloc: bloc,
      builder: (context, state) {
        if (state.status == BaseStateStatus.loading &&
            state.solutions.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == BaseStateStatus.failed && state.solutions.isEmpty) {
          return McEmptyState(
            icon: Icons.error_outline_rounded,
            title: 'Không tải được giải pháp',
            subtitle: state.message ?? 'Có lỗi xảy ra, vui lòng thử lại',
            color: AppColors.red,
          );
        }

        final solutions = state.solutions;

        if (solutions.isEmpty) {
          return const McEmptyState(
            icon: Icons.lightbulb_outline,
            title: 'Chưa có giải pháp nào',
            subtitle: 'Giải pháp sẽ hiển thị khi dự án được thiết lập',
          );
        }

        return ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
          itemCount: solutions.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) =>
              SolutionCard(index: index + 1, item: solutions[index]),
        );
      },
    );
  }
}

/// Card hiển thị thông tin một giải pháp.
///
/// Dùng chung khung [McInfoCard] với card Phiên bản.
/// - Tầng 1: pill trạng thái (GP / duyệt PO).
/// - Tầng 2: mã + tên giải pháp.
/// - Tầng 3: khối nội dung (nội dung, nhu cầu khách, scope, ghi chú).
/// - Tầng cuối: ngày GP ở góc dưới bên phải.
class SolutionCard extends StatelessWidget {
  const SolutionCard({super.key, required this.index, required this.item});

  final int index;
  final SolutionItem item;

  String _formatDate(DateTime? d) {
    if (d == null) return '--';
    return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = SolutionStatusColors.colorForStatus(item.status);
    final poColor = SolutionStatusColors.colorForPoApproval(item.poApproval);

    final solutionName = (item.solutionName ?? '').trim();
    final demand = (item.customerDemand ?? '').trim();
    final included = (item.scopeIncluded ?? '').trim();
    final excluded = (item.scopeExcluded ?? '').trim();

    return McInfoCard(
      accentColor: statusColor,
      statusPills: [
        McStatusPill(
          label: item.status.label,
          color: statusColor,
          icon: Icons.flag_rounded,
        ),
        // Chỉ hiển thị chip duyệt PO khi giá trị là true.
        if (item.poApproval == PoApproval.approved)
          McStatusPill(
            label: item.poApproval.label,
            color: poColor,
            icon: Icons.receipt_long_rounded,
          ),
      ],
      code: item.code,
      codeStyle: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w800,
        color: McSurface.textMain,
        height: 1.2,
      ),
      subtitle: solutionName,
      contentBlocks: [
        if (item.content.trim().isNotEmpty)
          McContentBlock(
            icon: Icons.description_outlined,
            label: 'Nội dung',
            content: item.content.trim(),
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
        if ((item.note ?? '').isNotEmpty)
          McContentBlock(
            icon: Icons.sticky_note_2_outlined,
            label: 'Ghi chú',
            content: item.note!.trim(),
            color: const Color(0xFFB45309),
          ),
      ],
      // Chân card: ngày GP ở góc dưới bên phải.
      footer: item.gpDate == null
          ? null
          : Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Icon(
                  Icons.event_outlined,
                  size: 13,
                  color: McSurface.textSub,
                ),
                const SizedBox(width: 4),
                Text(
                  _formatDate(item.gpDate),
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: McSurface.textSub,
                    height: 1.2,
                  ),
                ),
              ],
            ),
    );
  }
}
