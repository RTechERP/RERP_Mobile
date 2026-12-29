import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_return_qr_model.dart';

/// Card 1 phiếu (sản phẩm) cần quét QR để đăng ký trả.
///
/// Mỗi phiếu cần quét 2 loại mã:
/// - Mã QR sản phẩm (`ProductQRCode`).
/// - Mã QR vị trí trả (quét riêng cho từng phiếu).
///
/// Trạng thái 2 loại mã hiển thị bằng 2 status chip. Bấm vào card để chọn phiếu
/// đó — phần quét / nhập tay bên dưới sẽ thao tác trên đúng phiếu này.
class BorrowReturnQrItemCard extends StatelessWidget {
  const BorrowReturnQrItemCard({
    super.key,
    required this.item,
    required this.index,
    required this.isProductScanned,
    required this.isLocationScanned,
    required this.scannedProductText,
    required this.scannedLocationText,
    required this.isSelected,
    required this.onTap,
  });

  /// Sản phẩm cần đăng ký trả.
  final BorrowReturnItem item;

  /// Thứ tự hiển thị (1-based).
  final int index;

  /// Đã quét mã QR sản phẩm hay chưa.
  final bool isProductScanned;

  /// Đã quét mã QR vị trí cho phiếu này hay chưa.
  final bool isLocationScanned;

  /// Mã sản phẩm đã quét (rỗng = chưa quét).
  final String scannedProductText;

  /// Vị trí đã quét trả (rỗng = chưa quét).
  final String scannedLocationText;

  /// Phiếu này đang được chọn để quét hay chưa.
  final bool isSelected;

  /// Bấm vào phiếu để chọn.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isReady = isProductScanned && isLocationScanned;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected
              ? AppColors.primaryERP
              : (isReady ? AppColors.stateSuccessColor : AppColors.borderColor),
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Header(
                  item: item,
                  index: index,
                  isReady: isReady,
                  isSelected: isSelected,
                ),
                const SizedBox(height: 8),
                _Chips(
                  item: item,
                  isProductScanned: isProductScanned,
                  isLocationScanned: isLocationScanned,
                  scannedProductText: scannedProductText,
                  scannedLocationText: scannedLocationText,
                ),
                const SizedBox(height: 8),
                const Divider(height: 1, color: AppColors.borderColor),
                const SizedBox(height: 6),
                _Detail(item: item),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Header: số thứ tự + tên sản phẩm + SL trả.
class _Header extends StatelessWidget {
  const _Header({
    required this.item,
    required this.index,
    required this.isReady,
    required this.isSelected,
  });

  final BorrowReturnItem item;
  final int index;
  final bool isReady;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _IndexBadge(index: index, isReady: isReady),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.productName?.trim().isNotEmpty == true
                    ? item.productName!.trim()
                    : 'Sản phẩm ${item.productCode ?? '--'}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.heading,
                  height: 1.25,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                'SL trả: ${_number(item.numberBorrow)}',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.gray,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static String _number(double? value) {
    if (value == null) return '--';
    return value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toString();
  }
}

/// Số thứ tự phiếu — tick xanh khi đã quét đủ 2 loại mã.
class _IndexBadge extends StatelessWidget {
  const _IndexBadge({required this.index, required this.isReady});

  final int index;
  final bool isReady;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isReady ? AppColors.stateSuccessColor : AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isReady ? AppColors.stateSuccessColor : AppColors.borderColor,
        ),
      ),
      child: isReady
          ? const Icon(Icons.check, size: 15, color: Colors.white)
          : Text(
              '$index',
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppColors.gray,
              ),
            ),
    );
  }
}

/// 2 status chip: mã QR sản phẩm + mã QR vị trí.
class _Chips extends StatelessWidget {
  const _Chips({
    required this.item,
    required this.isProductScanned,
    required this.isLocationScanned,
    required this.scannedProductText,
    required this.scannedLocationText,
  });

  final BorrowReturnItem item;
  final bool isProductScanned;
  final bool isLocationScanned;

  /// Mã sản phẩm đã quét (rỗng = chưa quét).
  final String scannedProductText;
  final String scannedLocationText;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatusChip(
            icon: Icons.qr_code_2_rounded,
            label: 'Mã SP',
            value: isProductScanned && scannedProductText.isNotEmpty
                ? scannedProductText
                : null,
            placeholder: item.qrCode.isEmpty ? 'Chờ' : item.qrCode,
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: _StatusChip(
            icon: Icons.place_rounded,
            label: 'Vị trí',
            value: isLocationScanned && scannedLocationText.isNotEmpty
                ? scannedLocationText
                : null,
            placeholder: item.expectedLocationText == '--'
                ? 'Chờ'
                : item.expectedLocationText,
          ),
        ),
      ],
    );
  }
}

/// Status chip 1 loại mã — xanh + tick khi đã quét khớp.
class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.icon,
    required this.label,
    required this.value,
    this.placeholder = 'Chờ',
  });

  final IconData icon;
  final String label;

  /// Giá trị đã quét (null = chưa quét).
  final String? value;

  /// Gợi ý các mã có thể quét (hiển thị khi chưa quét).
  final String placeholder;

  @override
  Widget build(BuildContext context) {
    final isDone = value != null;
    final color = isDone ? AppColors.stateSuccessColor : AppColors.gray;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: isDone
            ? AppColors.stateSuccessColor.withValues(alpha: 0.08)
            : AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: isDone
              ? AppColors.stateSuccessColor.withValues(alpha: 0.3)
              : AppColors.borderColor,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isDone ? Icons.check_circle : icon,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              isDone ? value! : placeholder,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isDone ? AppColors.enableText : AppColors.disableText,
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

/// Chi tiết bổ sung: mã nội bộ, mã sản phẩm, vị trí quy định.
///
/// Bố trí dạng lưới 2 cột x 2 hàng cho gọn chiều cao.
class _Detail extends StatelessWidget {
  const _Detail({required this.item});

  final BorrowReturnItem item;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Row(
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   children: [
        //     Expanded(
        //       child: _Line(label: 'Mã QR', value: item.qrCode),
        //     ),
        //     const SizedBox(width: 8),
        //     Expanded(
        //       child: _Line(
        //         label: 'Vị trí quy định',
        //         value: item.expectedLocationText,
        //       ),
        //     ),
        //   ],
        // ),
        // const SizedBox(height: 3),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _Line(label: 'Mã nội bộ', value: item.productCodeRtc),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _Line(label: 'Mã sản phẩm', value: item.productCode),
            ),
          ],
        ),
      ],
    );
  }
}

/// Ô chi tiết "nhãn" + "giá trị", xếp dọc để vừa lưới 2 cột.
class _Line extends StatelessWidget {
  const _Line({required this.label, required this.value});

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final text = (value ?? '').trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10.5,
            color: AppColors.gray,
            height: 1.3,
          ),
        ),
        Text(
          text.isEmpty ? '--' : text,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.enableText,
            height: 1.3,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
