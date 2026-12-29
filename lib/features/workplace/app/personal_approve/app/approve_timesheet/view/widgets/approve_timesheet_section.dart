import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../../../common/app_theme/app_colors.dart';
import '../../data/datasource/models/approve_timesheet_model.dart';
import 'approve_timesheet_content_parser.dart';
import 'approve_timesheet_pipeline_status.dart';

/// 1 section = 1 nhóm phiếu (theo `TType`), gồm các card xếp dọc cách nhau.
/// Tiêu đề nhóm và số phiếu đã có ở `ListHeader`, nên section không vẽ header.
class ApproveTimesheetSection extends StatelessWidget {
  const ApproveTimesheetSection({
    super.key,
    required this.items,
    required this.selectedIds,
    required this.onItemTap,
    required this.onItemCheckboxTap,
    this.showSeniorStage = true,
  });

  final List<ApproveTimesheetItem> items;
  final Set<int> selectedIds;
  final bool showSeniorStage;

  /// Tap vào phần thân card (trừ checkbox) — thường dùng để mở chi tiết.
  final void Function(ApproveTimesheetItem item) onItemTap;

  /// Tap vào checkbox của card — thường dùng để toggle chọn.
  final void Function(ApproveTimesheetItem item) onItemCheckboxTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          ApproveTimesheetCard(
            item: items[i],
            isSelected: items[i].id != null &&
                selectedIds.contains(items[i].id),
            showSeniorStage: showSeniorStage,
            onTap: () => onItemTap(items[i]),
            onCheckboxTap: () => onItemCheckboxTap(items[i]),
          ),
        ],
      ],
    );
  }
}

// ====================================================================
// Card
// ====================================================================

/// Card phân khu rõ ràng: statusChip ở đầu, hàng nhân sự (checkbox + mã/tên NV),
/// body (nội dung), footer (lý do).
///
/// Tap vào **checkbox** → gọi [onCheckboxTap] (dùng để toggle chọn).
/// Tap vào phần còn lại của card → gọi [onTap] (mặc định mở chi tiết).
class ApproveTimesheetCard extends StatelessWidget {
  const ApproveTimesheetCard({
    super.key,
    required this.item,
    required this.isSelected,
    required this.onTap,
    required this.onCheckboxTap,
    this.showSeniorStage = true,
  });

  final ApproveTimesheetItem item;
  final bool isSelected;
  final bool showSeniorStage;
  final VoidCallback onTap;
  final VoidCallback onCheckboxTap;

  @override
  Widget build(BuildContext context) {
    final detailLines = ApproveTimesheetContentParser.parse(item.noiDung);
    final reasonTrim = (item.reason ?? '').trim();
    final hasContent = detailLines.isNotEmpty;
    final hasReason = reasonTrim.isNotEmpty;
    final registerDate = item.ngayDangKy;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primaryERP.withValues(alpha: 0.05)
                : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected
                  ? AppColors.primaryERP
                  : AppColors.borderColor,
              width: isSelected ? 1.4 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.heading.withValues(alpha: 0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _StatusHeader(
                item: item,
                showSeniorStage: showSeniorStage,
              ),
              _EmployeeRow(
                item: item,
                isSelected: isSelected,
                onCheckboxTap: onCheckboxTap,
              ),
              if (hasContent) ...[
                const Padding(
                  padding: EdgeInsets.fromLTRB(12, 4, 12, 4),
                  child: Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.borderColor,
                  ),
                ),
                _ContentBlock(
                  lines: detailLines,
                  isInvalid: item.isNotValid == 1,
                ),
              ],
              if (hasReason) ...[
                const Padding(
                  padding: EdgeInsets.fromLTRB(12, 4, 12, 4),
                  child: Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.borderColor,
                  ),
                ),
                _ReasonBlock(reason: reasonTrim),
              ],
              if (registerDate != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 2, 12, 10),
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      'Ngày đăng ký: ${DateFormat('dd/MM/yyyy').format(registerDate)}',
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textTertiaryColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== Status header (statusChip đầu card) =====

/// Dòng đầu card: status pipeline.
class _StatusHeader extends StatelessWidget {
  const _StatusHeader({
    required this.item,
    required this.showSeniorStage,
  });

  final ApproveTimesheetItem item;
  final bool showSeniorStage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
      child: _Pipeline(item: item, showSeniorStage: showSeniorStage),
    );
  }
}

// ===== Hàng nhân sự (checkbox + mã/tên NV) =====

/// Hàng nhân sự: checkbox chọn phiếu + `Mã NV - Tên NV`.
class _EmployeeRow extends StatelessWidget {
  const _EmployeeRow({
    required this.item,
    required this.isSelected,
    required this.onCheckboxTap,
  });

  final ApproveTimesheetItem item;
  final bool isSelected;
  final VoidCallback onCheckboxTap;

  String get _employeeLine {
    final code = (item.code ?? '').trim();
    final name = (item.fullName ?? '').trim();
    if (code.isNotEmpty && name.isNotEmpty) return '$code - $name';
    if (name.isNotEmpty) return name;
    if (code.isNotEmpty) return code;
    if (item.employeeId != null) return 'NV #${item.employeeId}';
    return '—';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 2, 12, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _CheckBox(checked: isSelected, onTap: onCheckboxTap),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _employeeLine,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.heading,
                height: 1.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckBox extends StatelessWidget {
  const _CheckBox({required this.checked, required this.onTap});

  final bool checked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        color: Colors.transparent,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: checked ? AppColors.primaryERP : Colors.transparent,
              borderRadius: BorderRadius.circular(7),
              border: Border.all(
                color: checked
                    ? AppColors.primaryERP
                    : AppColors.gray.withValues(alpha: 0.6),
                width: 2,
              ),
            ),
            child: checked
                ? const Icon(Icons.check, size: 20, color: Colors.white)
                : const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}

// ===== Pipeline =====

class _Pipeline extends StatelessWidget {
  const _Pipeline({
    required this.item,
    this.showSeniorStage = true,
  });

  final ApproveTimesheetItem item;
  final bool showSeniorStage;

  @override
  Widget build(BuildContext context) {
    final stages = ApproveTimesheetStages.fromItem(item);

    // Thứ tự sắp xếp stage khác nhau giữa 2 màn duyệt:
    // - Senior duyệt: Senior - TBP - HR - BGĐ (xem full pipeline).
    // - TBP duyệt:    TBP - HR - BGĐ (bỏ Senior — TBP chỉ quan tâm stage
    //   còn lại trong quy trình duyệt của mình).
    final stageConfigs = <_StageConfig>[
      if (showSeniorStage && stages.hasSenior)
        _StageConfig(
          label: 'Senior',
          state: stages.senior,
          statusText: item.isSeniorApprovedText,
        ),
      _StageConfig(label: 'TBP', state: stages.tbp, statusText: item.statusText),
      _StageConfig(label: 'HR', state: stages.hr, statusText: item.statusHRText),
      _StageConfig(label: 'BGĐ', state: stages.bgd, statusText: item.statusBGDText),
    ];
    return Wrap(
      spacing: 6,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (var i = 0; i < stageConfigs.length; i++) ...[
          if (i > 0)
            Container(
              width: 12,
              height: 1.5,
              color: AppColors.gray.withValues(alpha: 0.4),
            ),
          _PipelineStage(config: stageConfigs[i]),
        ],
      ],
    );
  }
}

class _StageConfig {
  const _StageConfig({
    required this.label,
    required this.state,
    this.statusText,
  });

  final String label;
  final ApproveTimesheetStageState state;
  final String? statusText;
}

class _PipelineStage extends StatelessWidget {
  const _PipelineStage({required this.config});

  final _StageConfig config;

  Color get _color {
    switch (config.state) {
      case ApproveTimesheetStageState.approved:
        return AppColors.stateSuccessColor;
      case ApproveTimesheetStageState.declined:
        return AppColors.stateErrorColor;
      case ApproveTimesheetStageState.pending:
        return AppColors.stateWarningColor;
    }
  }

  String get _statusText => config.statusText?.trim().isNotEmpty == true
      ? config.statusText!
      : config.state == ApproveTimesheetStageState.approved
          ? "Đã duyệt"
          : config.state == ApproveTimesheetStageState.declined
              ? "Không duyệt"
              : "Chờ duyệt";

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: '${config.label} - $_statusText',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: _color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: _color.withValues(alpha: 0.45), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: _color,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(width: 5),
            Text(
              config.label,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: _color,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== Body blocks =====

class _ContentBlock extends StatelessWidget {
  const _ContentBlock({required this.lines, required this.isInvalid});

  final List<ApproveContentLine> lines;
  final bool isInvalid;

  @override
  Widget build(BuildContext context) {
    final bg = isInvalid
        ? const Color(0xFFFFF8E1)
        : Colors.transparent;
    final border = isInvalid
        ? const Color(0xFFE6B800)
        : Colors.transparent;
    final labelColor = isInvalid
        ? const Color(0xFFB7860B)
        : AppColors.primaryERP;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: border, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isInvalid ? Icons.warning_amber_rounded : Icons.description_outlined,
                  size: 13,
                  color: labelColor,
                ),
                const SizedBox(width: 5),
                Text(
                  'Nội dung',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                    color: labelColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            for (var i = 0; i < lines.length; i++) ...[
              if (i > 0) const SizedBox(height: 4),
              _ContentLineText(line: lines[i]),
            ],
          ],
        ),
      ),
    );
  }
}

class _ReasonBlock extends StatelessWidget {
  const _ReasonBlock({required this.reason});

  final String reason;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionLabel(icon: Icons.info_outline, text: 'Lý do'),
          const SizedBox(height: 6),
          Text(
            reason,
            style: const TextStyle(
              fontSize: 12.5,
              color: AppColors.heading,
              height: 1.4,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 13, color: AppColors.primaryERP),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
            color: AppColors.primaryERP,
          ),
        ),
      ],
    );
  }
}

class _ContentLineText extends StatelessWidget {
  const _ContentLineText({required this.line});

  final ApproveContentLine line;

  @override
  Widget build(BuildContext context) {
    final text =
        line.label.isEmpty ? line.value : '${line.label}: ${line.value}';
    return Text(
      text,
      style: TextStyle(
        fontSize: 12.5,
        height: 1.4,
        color: line.isHighlighted
            ? ApproveTimesheetContentParser.highlightColor
            : AppColors.heading,
        fontWeight: line.isHighlighted ? FontWeight.w700 : FontWeight.w500,
      ),
    );
  }
}
