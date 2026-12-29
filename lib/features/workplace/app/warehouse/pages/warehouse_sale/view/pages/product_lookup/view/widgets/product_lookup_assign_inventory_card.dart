import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';

/// Thẻ 1 sản phẩm tồn trong danh sách "Sản phẩm cần chuyển".
///
/// Hiển thị lần lượt `ProductCode`, tên sản phẩm và `ProductNewCode`, kèm
/// số lượng tồn, ô lưu và kho; bấm vào thẻ để chọn / bỏ chọn. Viền và icon
/// đổi màu theo trạng thái chọn.
class ProductLookupSaleAssignInventoryCard extends StatelessWidget {
  const ProductLookupSaleAssignInventoryCard({
    super.key,
    required this.item,
    required this.isSelected,
    this.index,
    this.onTap,
  });

  /// Dòng sản phẩm tồn.
  final SaleAssignInventory item;

  /// Số thứ tự (STT) của dòng trong danh sách đang hiển thị, bắt đầu từ 1.
  ///
  /// Null = không hiện số thứ tự.
  final int? index;

  /// Thẻ đang được chọn hay không.
  final bool isSelected;

  /// Bấm vào thẻ để chọn / bỏ chọn.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final name = (item.productName ?? '').trim();
    final code = (item.productCode ?? '').trim();
    final newCode = (item.productNewCode ?? '').trim();
    final address = (item.addressBox ?? '').trim();

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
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
              /// ===== ProductCode / Tên sản phẩm / ProductNewCode + tồn =====
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (index != null) ...[
                          _AssignSttBadge(index: index!),
                          const SizedBox(width: 6),
                        ],
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (code.isNotEmpty) ...[
                                Text(
                                  code,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.gray,
                                    height: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 2),
                              ],
                              Text(
                                name.isEmpty ? '--' : name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: isSelected
                                      ? AppColors.primaryERP
                                      : AppColors.enableText,
                                  height: 1.25,
                                ),
                              ),
                              if (newCode.isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  newCode,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.gray,
                                    height: 1.2,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),

                    /// Chip thông tin dùng [Wrap]: chip luôn rộng đủ nội dung,
                    /// chỉ xuống dòng khi hết chỗ — không bao giờ bị cắt "...".
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        _AssignPill(
                          icon: Icons.inventory_2_outlined,
                          text: 'Tồn ${item.quantityLabel}',
                        ),
                        if (address.isNotEmpty)
                          _AssignPill(
                            icon: Icons.markunread_mailbox_outlined,
                            text: address,
                          ),
                        if (item.warehouseLabel.isNotEmpty)
                          _AssignPill(
                            icon: Icons.home_work_outlined,
                            text: item.warehouseLabel,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),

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
}

/// Badge số thứ tự nhỏ đứng trước tên sản phẩm trong thẻ tồn.
class _AssignSttBadge extends StatelessWidget {
  const _AssignSttBadge({required this.index});

  /// Số thứ tự (bắt đầu từ 1).
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 20),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Text(
        '$index',
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          height: 1.3,
          color: AppColors.gray,
        ),
      ),
    );
  }
}

/// Chip thông tin nhỏ trong thẻ sản phẩm tồn.
class _AssignPill extends StatelessWidget {
  const _AssignPill({required this.icon, required this.text});

  /// Icon kèm nhãn.
  final IconData icon;

  /// Nội dung hiển thị.
  final String text;

  @override
  Widget build(BuildContext context) {
    /// Bề rộng do cha quyết định: chip ngắn thì ôm gọn nội dung, chip dài thì
    /// rộng tối đa bằng dòng chứa và cho [Text] xuống dòng để đọc đủ nội dung
    /// (chỉ cắt "..." khi dài quá 2 dòng).
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: AppColors.gray),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              text,
              maxLines: 2,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                height: 1.25,
                color: AppColors.enableText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
