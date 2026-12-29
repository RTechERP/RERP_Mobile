import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_shimmer.dart';

/// Khung xương (skeleton) hiển thị trong lúc đang tải dữ liệu.
///
/// Dùng hiệu ứng shimmer — vệt sáng chạy ngang — để giao diện không bị "chết".
/// Bố cục khung xương bám theo thẻ sản phẩm thật để khi dữ liệu về không bị
/// nhảy layout.
class ProductLookupSaleSkeletonList extends StatelessWidget {
  const ProductLookupSaleSkeletonList({super.key, this.itemCount = 6});

  /// Số khung xương hiển thị.
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return AnimatedShimmer(
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
        itemCount: itemCount,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) => const _ProductLookupSaleSkeletonCard(),
      ),
    );
  }
}

/// Lớp phủ hiển thị khi đang tải lại danh sách sản phẩm theo bộ lọc mới.
///
/// Giữ nguyên danh sách cũ phía dưới (làm mờ) để người dùng thấy màn đang tải
/// thay vì dữ liệu tự dưng nhảy sang kết quả mới. Chặn luôn thao tác chạm vào
/// danh sách cũ trong lúc chờ.
class ProductLookupSaleLoadingOverlay extends StatelessWidget {
  const ProductLookupSaleLoadingOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      child: ColoredBox(
        color: AppColors.white.withValues(alpha: 0.72),
        child: const Center(
          child: SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(strokeWidth: 2.5),
          ),
        ),
      ),
    );
  }
}

/// Khung xương của một card sản phẩm.
class _ProductLookupSaleSkeletonCard extends StatelessWidget {
  const _ProductLookupSaleSkeletonCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Chip khu vực.
            _bar(widthFactor: 0.22, height: 16),
            const SizedBox(height: 10),

            /// Tên sản phẩm (2 dòng) + mã sản phẩm.
            _bar(widthFactor: 0.75, height: 14),
            const SizedBox(height: 6),
            _bar(widthFactor: 0.45, height: 10),
            const SizedBox(height: 12),

            /// Khối vị trí.
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(9),
              ),
              child: _bar(widthFactor: 0.85, height: 11),
            ),
            const SizedBox(height: 10),
            Center(child: _bar(widthFactor: 0.3, height: 10)),
          ],
        ),
      ),
    );
  }

  /// Một thanh xương với bo góc.
  Widget _bar({required double widthFactor, required double height}) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColors.placeholder,
          borderRadius: BorderRadius.circular(height / 2),
        ),
      ),
    );
  }
}
