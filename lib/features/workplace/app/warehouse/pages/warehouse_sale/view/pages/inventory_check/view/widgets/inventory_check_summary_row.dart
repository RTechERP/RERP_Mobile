import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Dòng tổng quan "Tổng SP - Tổng tồn" của phiếu kiểm kê kho Sale.
///
/// Dùng chung cho tab "Nhóm SP" và tab "Vị trí" (khi phiếu chỉ có 1 nhóm sản
/// phẩm nên không cần bước chọn nhóm). Hai số liệu nằm cạnh nhau, ngăn bằng
/// đường kẻ dọc mảnh để dễ đọc trên màn hình nhỏ.
class InventoryCheckSaleSummaryRow extends StatelessWidget {
  const InventoryCheckSaleSummaryRow({
    super.key,
    required this.totalItems,
    required this.stockTotal,
    this.margin = EdgeInsets.zero,
  });

  /// Tổng số sản phẩm.
  final int totalItems;

  /// Tổng tồn kho của các sản phẩm (`TotalQuantityLastActual`).
  final double stockTotal;

  /// Khoảng cách ngoài (mỗi nơi dùng cần lề khác nhau).
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.secondaryERP.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.secondaryERP.withValues(alpha: 0.18),
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: _SummaryCell(label: 'Tổng SP', value: '$totalItems'),
            ),
            VerticalDivider(
              width: 17,
              thickness: 1,
              color: AppColors.secondaryERP.withValues(alpha: 0.18),
            ),
            Expanded(
              child: _SummaryCell(
                label: 'Tổng tồn',
                value: _groupThousands(stockTotal),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Nhóm hàng nghìn bằng dấu phẩy: 30335 -> 30,335.
///
/// Ép locale `en` để không phụ thuộc locale đang chạy của app (vi_VN sẽ ra dấu chấm).
/// Phần thập phân (nếu có từ `TotalQuantityLastActual`) hiển thị tối đa 2 chữ số.
String _groupThousands(double value) =>
    NumberFormat('#,###.##', 'en').format(value);

/// Một ô số liệu trong dòng tổng quan: nhãn nhỏ trên, giá trị lớn đậm dưới.
class _SummaryCell extends StatelessWidget {
  const _SummaryCell({required this.label, required this.value});

  /// Nhãn số liệu.
  final String label;

  /// Giá trị hiển thị (đã format sẵn).
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.gray,
            letterSpacing: 0.2,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 3),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: AppColors.secondaryERP,
            height: 1.1,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
