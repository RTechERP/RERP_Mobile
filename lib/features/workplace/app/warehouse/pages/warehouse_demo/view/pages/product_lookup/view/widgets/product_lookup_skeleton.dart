import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_shimmer.dart';

/// Khung xương (skeleton) hiển thị trong lúc đang tải dữ liệu.
///
/// Dùng hiệu ứng shimmer — vệt sáng chạy ngang — để giao diện không bị "chết".
class ProductLookupSkeletonList extends StatelessWidget {
  const ProductLookupSkeletonList({super.key, this.itemCount = 6});

  /// Số khung xương hiển thị.
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return AnimatedShimmer(
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
        itemCount: itemCount,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) => const _ProductLookupSkeletonCard(),
      ),
    );
  }
}

/// Khung xương của một card sản phẩm.
class _ProductLookupSkeletonCard extends StatelessWidget {
  const _ProductLookupSkeletonCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _bar(widthFactor: 0.7, height: 14),
          const SizedBox(height: 8),
          _bar(widthFactor: 0.4, height: 10),
          const SizedBox(height: 16),
          _bar(widthFactor: 0.3, height: 18),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _bar(widthFactor: 1, height: 11)),
              const SizedBox(width: 12),
              Expanded(child: _bar(widthFactor: 1, height: 11)),
            ],
          ),
          const SizedBox(height: 16),
          _bar(widthFactor: 1, height: 34),
        ],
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
