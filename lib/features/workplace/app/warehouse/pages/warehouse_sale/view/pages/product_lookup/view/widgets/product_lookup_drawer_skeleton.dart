import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_shimmer.dart';

/// Khung xương (skeleton) của cây vị trí trong drawer.
///
/// Hiển thị khi đang tải dữ liệu kệ / giá / vị trí, giúp người dùng biết
/// màn đang tải thay vì thấy danh sách trống.
class ProductLookupSaleDrawerSkeleton extends StatelessWidget {
  const ProductLookupSaleDrawerSkeleton({super.key, this.itemCount = 7});

  /// Số dòng khung xương hiển thị.
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return AnimatedShimmer(
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
        itemCount: itemCount,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) => _SkeletonRow(depth: index % 3),
      ),
    );
  }
}

/// Một dòng khung xương của node cây vị trí.
class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow({required this.depth});

  /// Cấp hiển thị (quyết định độ thụt lề).
  final int depth;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: depth * 20.0),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: AppColors.placeholder,
              borderRadius: BorderRadius.circular(9),
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                FractionallySizedBox(
                  widthFactor: 0.55,
                  child: Container(
                    height: 11,
                    decoration: BoxDecoration(
                      color: AppColors.placeholder,
                      borderRadius: BorderRadius.circular(5.5),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                FractionallySizedBox(
                  widthFactor: 0.3,
                  child: Container(
                    height: 9,
                    decoration: BoxDecoration(
                      color: AppColors.placeholder,
                      borderRadius: BorderRadius.circular(4.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 30,
            height: 18,
            decoration: BoxDecoration(
              color: AppColors.placeholder,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ],
      ),
    );
  }
}
