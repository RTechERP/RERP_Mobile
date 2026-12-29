// Date: 15/04/2026 - Dev: NQHung
// Nội dung/Chức năng: Card widget cho biên bản bàn giao / thu hồi tài sản - có nút duyệt

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../../../../../../common/app_theme/index.dart';
import '../../../../../../../../../routes/route_names.dart';
import '../../data/datasource/models/personal_asset_model.dart';
import '../helpers/personal_property_approval.dart';
import 'property_approval_panel.dart';

class PersonalPropertyCard extends StatelessWidget {
  const PersonalPropertyCard({
    super.key,
    required this.item,
    this.onTap,
    this.isApproving = false,
    this.departmentId,
    this.employeeId,
    this.onApprove,
    this.onChangeApproveStatus,
  });

  final PersonalPropertyItem item;
  final VoidCallback? onTap;
  final bool isApproving;
  final int? departmentId;
  final int? employeeId;
  final void Function(int approveType)? onApprove;

  /// Callback bật/tắt duyệt bước "Bản thân" (`true` = duyệt, `false` = huỷ).
  final void Function(bool isApprove)? onChangeApproveStatus;

  static final _dateFmt = DateFormat('dd/MM/yyyy');

  String _formatDate(DateTime? d) {
    if (d == null) return '--/--/----';
    return _dateFmt.format(d.toLocal());
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () {
          context.push(RouteNames.personalPropertyDetail, extra: item);
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderColor, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Header: Mã biên bản + Loại biên bản ---
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.primaryERP.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      item.isRecall
                          ? Icons.assignment_return_outlined
                          : Icons.assignment_turned_in_outlined,
                      size: 20,
                      color: AppColors.primaryERP,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.assetCode ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: AppColors.heading,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.assetCategoryText ?? '—',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.gray,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              const Divider(height: 1, color: AppColors.borderColor),
              const SizedBox(height: 12),

              // --- Ngày bàn giao ---
              _InfoRow(
                icon: Icons.calendar_today_outlined,
                label: 'Ngày bàn giao',
                value: _formatDate(item.implementationDate),
              ),

              const SizedBox(height: 8),

              // --- Người giao ---
              _InfoRow(
                icon: Icons.person_outline,
                label: 'Người giao',
                value: item.deliverName ?? '—',
              ),

              const SizedBox(height: 8),

              // --- Phòng ban giao / nhận ---
              _DepartmentRow(
                departmentDeliver: item.departmentDeliver,
                departmentReceiver: item.departmentReceiver,
              ),

              // --- Lý do ---
              if (item.assetNote != null && item.assetNote!.isNotEmpty) ...[
                const SizedBox(height: 8),
                _InfoRow(
                  icon: Icons.note_outlined,
                  label: 'Lý do',
                  value: item.assetNote!,
                ),
              ],

              const SizedBox(height: 14),

              // --- Trạng thái duyệt (một khối duy nhất) ---
              PropertyApprovalPanel(
                item: item,
                isApproving: isApproving,
                departmentId: departmentId,
                employeeId: employeeId,
                onApprove: onApprove,
                onChangeApproveStatus: onChangeApproveStatus,
                compact: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

class _DepartmentRow extends StatelessWidget {
  const _DepartmentRow({
    required this.departmentDeliver,
    required this.departmentReceiver,
  });

  final String? departmentDeliver;
  final String? departmentReceiver;

  @override
  Widget build(BuildContext context) {
    if (departmentDeliver == null && departmentReceiver == null) {
      return const SizedBox.shrink();
    }

    return Row(
      children: [
        const Icon(Icons.business_outlined, size: 16, color: AppColors.gray),
        const SizedBox(width: 6),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 12.5, color: AppColors.gray),
              children: [
                if (departmentDeliver != null) ...[
                  const TextSpan(text: 'Giao: '),
                  TextSpan(
                    text: departmentDeliver ?? '—',
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
                if (departmentDeliver != null && departmentReceiver != null)
                  const TextSpan(text: '  →  '),
                if (departmentReceiver != null) ...[
                  const TextSpan(text: 'Nhận: '),
                  TextSpan(
                    text: departmentReceiver ?? '—',
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.gray),
        const SizedBox(width: 6),
        Text(
          '$label: ',
          style: const TextStyle(fontSize: 12.5, color: AppColors.gray),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: AppColors.heading,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
