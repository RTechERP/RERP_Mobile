import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_difference_chip.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_project_chips.dart';

/// Card hiển thị một dòng sản phẩm trong phiếu kiểm kê.
///
/// Bố cục: chip chênh lệch + chip đã kiểm kê → STT + tên/mã sản phẩm →
/// dải số liệu (tồn thực tế / SL kiểm / chênh lệch) dạng hàng ngang.
///
/// Kho Sale chỉ có số liệu tồn thực tế của sản phẩm nên dải số liệu không
/// chia thêm tồn - mượn - khách mượn như kho Demo.
///
/// Khi dòng đã có số lượng thực tế nhập trong nháp ([stagedQuantity]) thì chip
/// "Đã kiểm" và chip chênh lệch được tính theo số lượng vừa nhập — chưa cần
/// bấm "Xác nhận đã kiểm vị trí" để gửi lên server.
class InventoryCountSaleSheetItemCard extends StatelessWidget {
  const InventoryCountSaleSheetItemCard({
    super.key,
    required this.item,
    required this.index,
    this.stagedQuantity,
    this.locationLabel,
    this.otherLocationLabels = const [],
    this.note,
    this.isScanned = false,
    this.onTap,
  });

  final InventoryCountSaleSheetItem item;

  /// STT hiển thị trên card.
  final int index;

  /// Số lượng thực tế đã nhập nhưng chưa lưu lên server (null = chưa nhập).
  final double? stagedQuantity;

  /// Vị trí hiện tại của dòng (ô đầu tiên của `AddressBox`).
  final String? locationLabel;

  /// Các vị trí khác đang có của sản phẩm (ô còn lại + ô vừa chọn trong nháp).
  final List<String> otherLocationLabels;

  /// Ghi chú của dòng: ghi chú nháp vừa nhập ở bottom sheet, hoặc ghi chú
  /// server trả về trong phiếu (null/rỗng = không hiển thị).
  final String? note;

  /// Dòng này đã được quét mã (chưa lưu kết quả lên server).
  final bool isScanned;

  /// Bấm vào card → mở sheet chi tiết dòng kiểm kê.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final staged = stagedQuantity;
    final hasStaged = staged != null;

    // "Đã kiểm" chỉ lấy theo kết quả server trả về. Nháp (vừa quét / vừa nhập
    // tay) không tính là đã kiểm — phải bấm "Xác nhận đã kiểm vị trí" để lưu.
    final hasCounted = item.hasCounted;
    // Chênh lệch vẫn tính live theo số lượng trong nháp để người dùng thấy
    // ngay kết quả vừa quét.
    // Chưa kiểm ở ô hiện tại và không có nháp: SL kiểm/chênh lệch phải rỗng,
    // không lấy số server (chỉ lưu theo ProductSaleID) của ô đã kiểm khác.
    final difference = hasStaged
        ? staged - item.expectedQuantity
        : (hasCounted ? item.difference : null);
    final effectiveQuantityActual = hasStaged
        ? staged
        : (hasCounted ? item.quantityActual : null);

    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /// ===== HÀNG CHIP TRẠNG THÁI (trên cùng của card) =====
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  if (difference != null)
                    InventoryCheckSaleDifferenceChip(difference: difference),
                  if (isScanned) const _ScannedChip(),
                  _CountedChip(
                    hasCounted: hasCounted,
                    isScanned: isScanned,
                    isCompleted: item.isComplete,
                  ),
                ],
              ),
              const SizedBox(height: 8),

              /// ===== HEADER: STT + MÃ SẢN PHẨM + TÊN + MÃ NỘI BỘ =====
              /// Thứ tự cố định: mã sản phẩm (mã gốc) → tên sản phẩm → mã nội
              /// bộ (mã mới). Tên sản phẩm không giới hạn số dòng để không bị
              /// cắt mất thông tin.
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.primaryERP.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Text(
                      '$index',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryERP,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Mã sản phẩm gốc (đối chiếu với hàng thực tế).
                        Text(
                          _text(item.productCode),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.secondaryERP,
                            height: 1.25,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),

                        /// Tên sản phẩm — hiển thị đầy đủ, tự giãn nhiều dòng.
                        Text(
                          _text(item.productName),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.enableText,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 2),

                        /// Mã nội bộ (mã mới) dùng để quét.
                        Text(
                          _text(item.productNewCode),
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.gray,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              /// ===== VỊ TRÍ KHO =====
              /// Hiển thị vị trí hiện tại và các vị trí khác đang có của sản
              /// phẩm (gồm cả ô vừa chọn trong nháp dù phiếu chưa tải lại).
              if ((locationLabel ?? '').trim().isNotEmpty ||
                  otherLocationLabels.isNotEmpty) ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.place_outlined,
                      size: 13,
                      color: AppColors.gray,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if ((locationLabel ?? '').trim().isNotEmpty)
                            Text(
                              'Vị trí hiện tại: ${locationLabel!.trim()}',
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: AppColors.gray,
                              ),
                            ),
                          if (otherLocationLabels.isNotEmpty)
                            Text(
                              'Vị trí khác: ${otherLocationLabels.join(', ')}',
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: AppColors.gray,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],

              /// ===== MÃ DỰ ÁN CHƯA XUẤT =====
              /// `ProjectCodeUnexported` (MD mục 3.1.1): mã dự án còn nhập
              /// chưa xuất của sản phẩm tại kho của đợt. Một sản phẩm có thể
              /// có nhiều mã nên hiển thị dạng chip, tự xuống dòng theo bề
              /// rộng card. Chỉ hiển thị — không gửi lại khi lưu.
              if (item.projectCodesUnexported.isNotEmpty) ...[
                InventoryCheckSaleProjectChips(
                  codes: item.projectCodesUnexported,
                  compact: true,
                ),
                const SizedBox(height: 8),
              ],

              /// ===== GHI CHÚ =====
              /// Ghi chú từ phiếu (API) hoặc vừa nhập ở bottom sheet nhập
              /// số lượng. Chỉ hiển thị khi có nội dung.
              if ((note ?? '').trim().isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.stateWarningColor.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.stateWarningColor.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 1),
                        child: Icon(
                          Icons.notes_outlined,
                          size: 13,
                          color: AppColors.stateWarningColor,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          note!.trim(),
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.enableText,
                            height: 1.3,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],

              /// ===== DẢI SỐ LIỆU =====
              Container(
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(
                  color: AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _MetricCell(
                        label: 'Tổng tồn',
                        value: _formatQty(item.displayTotalStockQuantity),
                        highlighted: true,
                      ),
                    ),
                    const _MetricDivider(),
                    Expanded(
                      child: _MetricCell(
                        label: 'Tồn vị trí',
                        value: _formatQty(item.locationStockQuantity),
                      ),
                    ),
                    const _MetricDivider(),
                    Expanded(
                      child: _MetricCell(
                        label: 'SL kiểm',
                        value: _formatQty(effectiveQuantityActual),
                        color: hasStaged
                            ? AppColors.primaryERP
                            : hasCounted
                            ? AppColors.secondaryERP
                            : null,
                      ),
                    ),
                    const _MetricDivider(),
                    Expanded(
                      child: _MetricCell(
                        label: 'Chênh lệch',
                        value: _formatQty(difference),
                        color: _differenceColor(difference),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Màu hiển thị chênh lệch: xanh khi khớp, đỏ khi lệch, xám khi chưa kiểm.
  static Color? _differenceColor(double? difference) {
    if (difference == null) return null;
    if (difference == 0) return AppColors.stateSuccessColor;
    return AppColors.stateErrorColor;
  }

  /// Text hiển thị, `--` nếu rỗng.
  static String _text(String? value) {
    final trimmed = (value ?? '').trim();
    return trimmed.isEmpty ? '--' : trimmed;
  }

  /// Format số lượng — bỏ phần thập phân `,00` nếu là số nguyên.
  static String _formatQty(num? value) {
    if (value == null) return '--';
    if (value == value.roundToDouble()) return value.toStringAsFixed(0);
    return value.toStringAsFixed(2);
  }
}

/// Chip đánh dấu dòng đã quét mã (kết quả còn trong nháp, chưa lưu server).
class _ScannedChip extends StatelessWidget {
  const _ScannedChip();

  @override
  Widget build(BuildContext context) {
    const color = AppColors.secondaryERP;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.qr_code_scanner, size: 12, color: color),
          SizedBox(width: 4),
          Text(
            'Đã quét',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Chip trạng thái xác nhận của dòng kiểm kê.
///
/// - Đã kiểm (server đã lưu) → "Đã kiểm" (xanh).
/// - Chưa lưu → vàng, cùng nhóm "Chưa kiểm" trong bộ lọc; nếu đã quét thì nhãn
///   là "Chưa xác nhận" để phân biệt với dòng chưa quét gì.
class _CountedChip extends StatelessWidget {
  const _CountedChip({
    required this.hasCounted,
    required this.isScanned,
    this.isCompleted = false,
  });

  /// Server đã lưu kết quả kiểm kê cho dòng này.
  final bool hasCounted;

  /// Dòng này đã được quét mã (còn nằm trong nháp).
  final bool isScanned;

  /// Dòng đã chốt hoàn thành tại vị trí này (`IsComplete`, MD mục 7.1).
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    // Đã chốt hoàn thành → ưu tiên nhãn "Đã hoàn thành" hơn "Đã kiểm".
    // Chưa lưu kết quả → vẫn thuộc nhóm "Chưa kiểm" nên dùng màu vàng; chỉ
    // khác nhãn khi đã quét ("Chưa xác nhận").
    final color = isCompleted || hasCounted
        ? AppColors.stateSuccessColor
        : AppColors.stateWarningColor;

    final label = isCompleted
        ? 'Đã hoàn thành'
        : hasCounted
        ? 'Đã kiểm'
        : isScanned
        ? 'Chưa xác nhận'
        : 'Chưa kiểm';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isCompleted || hasCounted
                ? Icons.check_circle
                : isScanned
                ? Icons.help_outline
                : Icons.pending_outlined,
            size: 12,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Ô số liệu trong dải: nhãn nhỏ ở trên, giá trị đậm ở dưới.
///
/// [highlighted] (Tổng tồn): chỉ đổi màu giá trị, nhãn giữ nguyên.
class _MetricCell extends StatelessWidget {
  const _MetricCell({
    required this.label,
    required this.value,
    this.color,
    this.highlighted = false,
  });

  final String label;
  final String value;
  final Color? color;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10.5,
            color: AppColors.gray,
            height: 1.1,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: highlighted
                ? AppColors.secondaryERP
                : (color ?? AppColors.enableText),
            height: 1.15,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

/// Đường kẻ dọc giữa các ô số liệu.
class _MetricDivider extends StatelessWidget {
  const _MetricDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 26, color: AppColors.borderColor);
  }
}
