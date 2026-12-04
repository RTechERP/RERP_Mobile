import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';

/// Thẻ 1 mã QR sản phẩm trong danh sách chọn sản phẩm cần chuyển vị trí.
///
/// Mỗi thẻ tương ứng 1 bản ghi từ API `get-product-and-qrcode` — hiển thị
/// mã QR, tên sản phẩm và trạng thái (trong kho / đã xuất kho / chưa gán vị
/// trí). Bấm vào thẻ để chọn / bỏ chọn.
class LocationTransferQrCard extends StatelessWidget {
  const LocationTransferQrCard({
    super.key,
    required this.item,
    required this.isSelected,
    this.onTap,
  });

  /// Mã QR sản phẩm.
  final ProductLocationQr item;

  /// Thẻ đang được chọn hay không.
  final bool isSelected;

  /// Bấm vào thẻ để chọn.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (statusText, statusColor) = _statusStyle;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.fromLTRB(10, 9, 10, 9),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primaryERP.withValues(alpha: 0.08)
                : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.primaryERP : AppColors.borderColor,
              width: isSelected ? 1.4 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ===== Icon mã QR =====
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryERP.withValues(alpha: 0.12)
                      : AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(
                  Icons.qr_code_2_rounded,
                  size: 18,
                  color: isSelected ? AppColors.primaryERP : AppColors.gray,
                ),
              ),
              const SizedBox(width: 10),

              /// ===== Mã QR + tên sản phẩm =====
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.qrLabel,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: isSelected
                            ? AppColors.primaryERP
                            : AppColors.enableText,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.productNameLabel,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.gray,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),

              /// ===== Trạng thái mã QR =====
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusText,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: statusColor,
                  ),
                ),
              ),
              const SizedBox(width: 6),

              /// ===== Dấu chọn =====
              Icon(
                isSelected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                size: 19,
                color: isSelected ? AppColors.primaryERP : AppColors.gray,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Màu + nhãn trạng thái theo `Status` của API.
  ///
  /// `1` = trong kho, `2` = đã xuất kho, khác = chưa gán vị trí.
  (String, Color) get _statusStyle {
    final text = (item.statusText ?? '').trim();
    final color = switch (item.status) {
      1 => AppColors.stateSuccessColor,
      2 => AppColors.warning,
      _ => AppColors.stateWarningColor,
    };

    final label = text.isNotEmpty
        ? text
        : switch (item.status) {
            1 => 'Trong kho',
            2 => 'Đã xuất kho',
            _ => 'Chưa gán vị trí',
          };

    return (label, color);
  }
}
