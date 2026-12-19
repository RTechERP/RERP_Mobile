import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';

/// Chip khu vực ở trong khối vị trí của thẻ sản phẩm.
///
/// Lấy trực tiếp `ZoneName` từ API (vd. `DỰ ÁN`, `BQMS`) để admin nhận ra ngay
/// sản phẩm nằm ở khu vực nào của kho. Không hiển thị gì khi API không trả
/// khu vực.
class ProductLookupSaleZoneChip extends StatelessWidget {
  const ProductLookupSaleZoneChip({super.key, required this.item});

  /// Dòng sản phẩm.
  final SaleProduct item;

  @override
  Widget build(BuildContext context) {
    final zone = (item.zoneName ?? '').trim();
    if (zone.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.grid_view_rounded,
            size: 10,
            color: AppColors.secondaryERP,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              zone,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppColors.secondaryERP,
                height: 1.2,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
