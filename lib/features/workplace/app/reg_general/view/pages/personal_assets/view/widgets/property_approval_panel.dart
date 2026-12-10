// Date: 10/12/2026
// Nội dung/Chức năng: Khối trạng thái duyệt biên bản tài sản - một chỗ duy nhất
// hiển thị cả tổng trạng thái lẫn tiến trình 3 bước duyệt.

import 'package:flutter/material.dart';

import '../../../../../../../../../common/app_theme/index.dart';
import '../../data/datasource/models/personal_asset_model.dart';
import '../helpers/personal_property_approval.dart';

/// Một bước trong quy trình duyệt biên bản.
class _ApproveStep {
  const _ApproveStep({
    required this.label,
    required this.isApproved,
    required this.canApprove,
    required this.canCancel,
    required this.showActions,
    required this.approveType,
  });

  final String label;
  final bool isApproved;

  /// Nút "Duyệt" bấm được (chưa duyệt + là bước của mình).
  final bool canApprove;

  /// Nút "Huỷ duyệt" bấm được (đã duyệt + là bước của mình).
  final bool canCancel;

  /// Hiện cả 2 nút để người dùng tự chọn, thay vì 1 nút đổi nhãn.
  final bool showActions;

  final int approveType;

  /// Còn chờ xử lý (chưa duyệt và chưa tới lượt mình).
  bool get isWaiting => !isApproved && !canApprove;
}

/// Khối duyệt gộp: tổng trạng thái + tiến trình từng bước.
///
/// Dùng chung cho card danh sách và màn chi tiết để hai nơi không bao giờ
/// hiển thị khác nhau. Thay cho việc trước đây mỗi màn hình tự vẽ một chip
/// trạng thái và một danh sách bước riêng (trùng lặp, 2 chỗ cùng nói 1 việc).
class PropertyApprovalPanel extends StatelessWidget {
  const PropertyApprovalPanel({
    super.key,
    required this.item,
    this.isApproving = false,
    this.departmentId,
    this.employeeId,
    this.onApprove,
    this.onChangeApproveStatus,
    this.compact = false,
  });

  final PersonalPropertyItem item;

  /// Đang gửi yêu cầu duyệt (disable toàn bộ nút).
  final bool isApproving;

  /// Phòng ban của user đang đăng nhập.
  final int? departmentId;

  /// Mã nhân viên của user đang đăng nhập.
  final int? employeeId;

  /// Callback duyệt bước HR/Kế toán ([approveType]: 2 = Kế toán, 3 = HR).
  final void Function(int approveType)? onApprove;

  /// Callback bật/tắt duyệt của bước "Bản thân".
  ///
  /// `true` = duyệt, `false` = huỷ duyệt (bấm lại nút đã duyệt).
  final void Function(bool isApprove)? onChangeApproveStatus;

  /// Bản gọn dùng trong card danh sách (ít padding hơn).
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final status = item.approvalStatus;
    final personalApproved = item.isApprovedPersonalProperty ?? false;
    final isHrApproved = item.isHrApproved;

    // Hiện 2 nút khi HR chưa duyệt; bấm được chiều nào thì theo trạng thái
    // của chính bước Bản thân.
    final showConfirm = item.canConfirmPersonal;

    final steps = <_ApproveStep>[
      _ApproveStep(
        label: 'Bản thân',
        isApproved: personalApproved,
        canApprove:
            onChangeApproveStatus != null && item.canApprovePersonalStep,
        canCancel: onChangeApproveStatus != null && item.canCancelPersonalStep,
        showActions: onChangeApproveStatus != null && showConfirm,
        approveType: 1,
      ),
      _ApproveStep(
        label: 'HR',
        isApproved: isHrApproved,
        canApprove: onApprove != null && item.canApproveHr(departmentId),
        canCancel: false,
        showActions: departmentId == PersonalPropertyApprovalX.hrDepartmentId,
        approveType: 3,
      ),
      _ApproveStep(
        label: 'Kế toán',
        isApproved: item.isApproveAccountant ?? false,
        canApprove:
            onApprove != null && item.canApproveAccountant(departmentId),
        canCancel: false,
        showActions:
            departmentId == PersonalPropertyApprovalX.accountantDepartmentId,
        approveType: 2,
      ),
    ];

    final approvedCount = steps.where((s) => s.isApproved).length;

    return Container(
      padding: EdgeInsets.all(compact ? 10 : 14),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Tổng trạng thái: nơi duy nhất hiển thị nhãn "Chờ duyệt"...
          Row(
            children: [
              Icon(Icons.verified_outlined, size: 16, color: status.color),
              const SizedBox(width: 6),
              const Expanded(
                child: Text(
                  'Trạng thái duyệt',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.heading,
                  ),
                ),
              ),
              _StatusPill(label: status.label, color: status.color),
            ],
          ),
          const SizedBox(height: 6),
          // --- Thanh tiến trình tổng (đã duyệt / tổng số bước) ---
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: approvedCount / steps.length,
                    minHeight: 5,
                    backgroundColor: AppColors.borderColor,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(status.color),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '$approvedCount/${steps.length}',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.gray,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // --- Tiến trình từng bước, nối bằng đường dọc ---
          for (var i = 0; i < steps.length; i++)
            _StepRow(
              step: steps[i],
              index: i + 1,
              isLast: i == steps.length - 1,
              isApproving: isApproving,
              onApprove: onApprove,
              onChangeApproveStatus: onChangeApproveStatus,
              compact: compact,
            ),
        ],
      ),
    );
  }
}

/// Nhãn trạng thái tổng, ví dụ "Chờ duyệt" / "Chờ Kế toán" / "Đã duyệt".
class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.35), width: 0.8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

/// Một bước duyệt: chấm tròn + đường nối + nhãn + hành động.
class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.step,
    required this.index,
    required this.isLast,
    required this.isApproving,
    required this.onApprove,
    required this.onChangeApproveStatus,
    required this.compact,
  });

  final _ApproveStep step;
  final int index;
  final bool isLast;
  final bool isApproving;
  final void Function(int approveType)? onApprove;
  final void Function(bool isApprove)? onChangeApproveStatus;
  final bool compact;

  /// Màu nhận diện của bước: xong = xanh, tới lượt mình = cam, chờ = xám.
  Color get _color {
    if (step.isApproved) return AppColors.stateSuccessColor;
    if (step.canApprove) return AppColors.primaryERP;
    return AppColors.gray;
  }

  @override
  Widget build(BuildContext context) {
    final color = _color;
    final circleSize = compact ? 20.0 : 24.0;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Cột mốc + đường nối ---
          Column(
            children: [
              Container(
                width: circleSize,
                height: circleSize,
                decoration: BoxDecoration(
                  color: step.isApproved
                      ? color
                      : color.withValues(alpha: step.canApprove ? 0.14 : 0.1),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: color.withValues(alpha: step.isApproved ? 1 : 0.5),
                    width: 1.4,
                  ),
                ),
                child: Center(
                  child: step.isApproved
                      ? Icon(
                          Icons.check,
                          size: circleSize * 0.6,
                          color: Colors.white,
                        )
                      : Text(
                          '$index',
                          style: TextStyle(
                            fontSize: circleSize * 0.48,
                            fontWeight: FontWeight.w700,
                            color: color,
                          ),
                        ),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 1.4,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    color: step.isApproved
                        ? AppColors.stateSuccessColor.withValues(alpha: 0.35)
                        : AppColors.borderColor,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 10),
          // --- Nhãn + hành động ---
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      step.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: compact ? 12.5 : 13.5,
                        fontWeight:
                            step.isApproved || step.canApprove
                                ? FontWeight.w700
                                : FontWeight.w500,
                        color: step.isWaiting ? AppColors.gray : AppColors.heading,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (step.showActions)
                    // Hiện cả 2 nút để người dùng tự chọn xác nhận hay huỷ.
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _ApproveButton(
                          isApproving: isApproving,
                          isApprove: true,
                          onPressed: step.canApprove
                              ? (step.approveType == 1
                                  ? () => onChangeApproveStatus?.call(true)
                                  : () => onApprove?.call(step.approveType))
                              : null,
                        ),
                        const SizedBox(width: 6),
                        _ApproveButton(
                          isApproving: isApproving,
                          isApprove: false,
                          onPressed: step.canCancel
                              ? () => onChangeApproveStatus?.call(false)
                              : null,
                        ),
                      ],
                    )
                  else if (step.isApproved)
                    Icon(
                      Icons.check_circle,
                      size: 16,
                      color: AppColors.stateSuccessColor,
                    )
                  else
                    Text(
                      'Chờ',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray.withValues(alpha: 0.9),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Nút duyệt / huỷ duyệt nhỏ gọn cho từng bước.
class _ApproveButton extends StatelessWidget {
  const _ApproveButton({
    required this.isApproving,
    required this.isApprove,
    required this.onPressed,
  });

  final bool isApproving;

  /// true = nút "Duyệt" (đặc), false = nút "Huỷ duyệt" (viền).
  final bool isApprove;

  /// null = disable (ví dụ bước đã duyệt thì nút "Duyệt" không bấm được).
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isApproving;
    final child = isApproving
        ? SizedBox(
            width: 12,
            height: 12,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: isApprove ? Colors.white : AppColors.primaryERP,
            ),
          )
        : Text(
            isApprove ? 'Duyệt' : 'Huỷ duyệt',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: isApprove
                  ? (enabled ? Colors.white : Colors.white.withValues(alpha: 0.6))
                  : (enabled
                      ? AppColors.primaryERP
                      : AppColors.primaryERP.withValues(alpha: 0.4)),
            ),
          );

    return SizedBox(
      height: 26,
      child: isApprove
          ? FilledButton(
              onPressed: enabled ? onPressed : null,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primaryERP,
                disabledBackgroundColor:
                    AppColors.primaryERP.withValues(alpha: 0.35),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              child: child,
            )
          : OutlinedButton(
              onPressed: enabled ? onPressed : null,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                side: BorderSide(
                  color: enabled
                      ? AppColors.primaryERP
                      : AppColors.primaryERP.withValues(alpha: 0.4),
                  width: 1.2,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              child: child,
            ),
    );
  }
}
