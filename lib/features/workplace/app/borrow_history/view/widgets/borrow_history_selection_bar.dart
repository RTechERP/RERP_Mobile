import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Thanh hành động nổi ở đáy màn lịch sử mượn.
///
/// Hiển thị khi đang có ít nhất 1 phiếu được chọn: cho phép chọn / bỏ chọn
/// tất cả và 2 nút đăng ký trả (`Trả - QR` / `Trả - Không QR`).
class BorrowHistorySelectionBar extends StatelessWidget {
  const BorrowHistorySelectionBar({
    super.key,
    required this.selectedCount,
    required this.totalCount,
    required this.isAllSelected,
    required this.onSelectAll,
    required this.onClearSelection,
    required this.onReturnWithQr,
    required this.onReturnWithoutQr,
    required this.isReturning,
    this.returnTotal = 0,
    this.returnedCount = 0,
  });

  /// Số phiếu đang chọn.
  final int selectedCount;

  /// Tổng số phiếu đang hiển thị.
  final int totalCount;

  /// Đã chọn đủ tất cả phiếu hay chưa.
  final bool isAllSelected;

  /// Chọn tất cả phiếu đang hiển thị.
  final VoidCallback onSelectAll;

  /// Bỏ chọn tất cả.
  final VoidCallback onClearSelection;

  /// Đăng ký trả có quét mã QR xác nhận vị trí trả.
  final VoidCallback onReturnWithQr;

  /// Đăng ký trả không cần quét mã QR.
  final VoidCallback onReturnWithoutQr;

  /// Đang trong quá trình đăng ký trả → disable nút.
  final bool isReturning;

  /// Tổng số phiếu đang đăng ký trả trong lượt hiện tại.
  final int returnTotal;

  /// Số phiếu đã đăng ký trả thành công trong lượt hiện tại.
  final int returnedCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.heading.withValues(alpha: 0.1),
            blurRadius: 14,
            offset: const Offset(0, -3),
          ),
        ],
        border: const Border(
          top: BorderSide(color: AppColors.borderColor, width: 1),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: isReturning
                      ? null
                      : (isAllSelected ? onClearSelection : onSelectAll),
                  child: Icon(
                    isAllSelected
                        ? Icons.check_box
                        : Icons.check_box_outline_blank,
                    size: 22,
                    color: AppColors.primaryERP,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: GestureDetector(
                    onTap: isReturning
                        ? null
                        : (isAllSelected ? onClearSelection : onSelectAll),
                    child: Text(
                      isAllSelected
                          ? 'Bỏ chọn ($selectedCount)'
                          : 'Chọn tất cả ($selectedCount/$totalCount)',
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.heading,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            /// ===== TIẾN TRÌNH ĐĂNG KÝ TRẢ =====
            if (isReturning && returnTotal > 0) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: returnedCount / returnTotal,
                        minHeight: 6,
                        backgroundColor: AppColors.borderColor,
                        valueColor: const AlwaysStoppedAnimation(
                          AppColors.stateSuccessColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '$returnedCount/$returnTotal',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.stateSuccessColor,
                    ),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _ReturnButton(
                    label: 'Trả - QR',
                    icon: Icons.qr_code_scanner_outlined,
                    color: const Color(0xFFFB8C00),
                    isBusy: isReturning,
                    onTap: onReturnWithQr,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ReturnButton(
                    label: 'Trả - Không QR',
                    icon: Icons.inventory_2_outlined,
                    color: AppColors.stateSuccessColor,
                    isBusy: isReturning,
                    onTap: onReturnWithoutQr,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Nút đăng ký trả trong thanh hành động.
class _ReturnButton extends StatelessWidget {
  const _ReturnButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.isBusy,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final bool isBusy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final opacity = isBusy ? 0.4 : 1.0;

    return Material(
      color: color.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: isBusy ? null : onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            border: Border.all(
              color: color.withValues(alpha: isBusy ? 0.2 : 0.4),
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isBusy)
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: color,
                  ),
                )
              else
                Icon(icon, size: 18, color: color),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  isBusy ? 'Đang xử lý...' : label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: color.withValues(alpha: opacity),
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
