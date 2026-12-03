import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_badges.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_info_row.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/product_lookup_path_text.dart';

/// Thẻ hiển thị 1 sản phẩm tra cứu theo vị trí kho.
///
/// Bố cục 2 tầng, đọc từ trên xuống theo thứ tự ưu tiên của người quản lý:
/// 1. **Vị trí** — chip trạng thái + đường dẫn `Kệ 9 › Tầng 3 › Vị trí 3`
///    trong một "location chip" nổi bật (là thông tin cần nắm trước tiên).
/// 2. **Sản phẩm** — tên sản phẩm + 2 mã định danh dạng icon row.
/// 3. **Chi tiết** — mở rộng khi bấm "Chi tiết".
class ProductLookupCard extends StatefulWidget {
  const ProductLookupCard({
    super.key,
    required this.item,
    required this.unassignedLocationIds,
  });

  /// Dòng sản phẩm tra cứu được.
  final ProductLookupItem item;

  /// Tập id vị trí chưa được gán giá để đồ nào — dùng để xác định sản phẩm
  /// chưa gán vị trí (khớp với logic lọc của bloc).
  final Set<int> unassignedLocationIds;

  @override
  State<ProductLookupCard> createState() => _ProductLookupCardState();
}

class _ProductLookupCardState extends State<ProductLookupCard> {
  /// Thẻ đang mở rộng chi tiết hay không.
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryERP.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          borderRadius: BorderRadius.circular(12),
          splashColor: AppColors.primaryERP.withValues(alpha: 0.06),
          highlightColor: AppColors.primaryERP.withValues(alpha: 0.03),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLocationSection(context, item),
              const SizedBox(height: 12),
              _buildProductSection(context, item),
              AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: _expanded
                    ? _buildDetails(context, item)
                    : const SizedBox(width: double.infinity),
              ),
              _buildFooter(context),
            ],
          ),
        ),
      ),
    );
  }

  /// Tầng 1 — Vị trí.
  ///
  /// Góc trên: chip trạng thái bên trái, chip mã QR bên phải. Bên dưới là
  /// "location chip" bo tròn chứa đường dẫn `Kệ 9 › Tầng 3 › Vị trí 3`.
  Widget _buildLocationSection(BuildContext context, ProductLookupItem item) {
    final isUnassigned = _isUnassigned;
    final accent = isUnassigned ? AppColors.warning : AppColors.secondaryERP;
    final qrCode = (item.productQrCode ?? '').trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            ProductLookupStatusChip(item: item, isUnassigned: isUnassigned),
            const Spacer(),
            if (qrCode.isNotEmpty) ProductLookupQrChip(qrCode: qrCode),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(10, 9, 12, 9),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: accent.withValues(alpha: 0.18)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.place_rounded, size: 16, color: accent),
              const SizedBox(width: 7),
              Expanded(
                child: ProductLookupPathText(
                  parts: _fullPathParts(item),
                  color: accent,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Các cấp của đường dẫn vị trí, tách sẵn để có thể xuống dòng.
  ///
  /// Mỗi cấp là 1 phần tử riêng — khi đường dẫn dài, phần bị tràn sẽ xuống
  /// dòng mà không cắt chữ.
  ///
  /// Chỉ hiển thị 3 cấp: kệ, giá, mã vị trí — mã vị trí giữ nguyên văn
  /// từ API, không cắt bớt ký tự nào.
  static List<String> _fullPathParts(ProductLookupItem item) {
    final parts = <String>[
      if ((item.rackName ?? '').trim().isNotEmpty) (item.rackName ?? '').trim(),
      if ((item.shelfName ?? '').trim().isNotEmpty) (item.shelfName ?? '').trim(),
    ];

    final locationCode = (item.locationCode ?? '').trim();
    if (locationCode.isNotEmpty) parts.add(locationCode);

    if (parts.isEmpty) return const ['Chưa gán vị trí'];
    return parts;
  }

  /// Tầng 2 — Sản phẩm.
  ///
  /// Mã sản phẩm và tên sản phẩm nối liền 1 khối chữ: mã SP in đậm màu xanh
  /// dương (định danh) rồi tới tên sản phẩm in đậm màu đen. Tên sản phẩm dài
  /// sẽ xuống dòng tiếp, không bị cắt.
  Widget _buildProductSection(BuildContext context, ProductLookupItem item) {
    return Text(
      _text(item.productName),
      style: const TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w700,
        color: AppColors.enableText,
        height: 1.32,
      ),
    );
  }

  /// Tầng 3 — Chi tiết mở rộng.
  ///
  /// Chỉ hiển thị những thông tin còn lại, không lặp lại các mã đã ở tầng 2.
  Widget _buildDetails(BuildContext context, ProductLookupItem item) {
    final entries = <({IconData icon, String label, String value})>[
      (
      icon: Icons.tag_outlined,
      label: 'Mã sản phẩm',
      value: (item.productCode ?? '').trim()
      ),
      (
      icon: Icons.account_balance_outlined,
      label: 'Mã kế toán',
      value: (item.productCodeRtc ?? '').trim()
      ),
      (
      icon: Icons.groups_outlined,
      label: 'Mã nhóm',
      value: (item.productGroupNo ?? '').trim()
      ),
      (
        icon: Icons.category_outlined,
        label: 'Nhóm sản phẩm',
        value: (item.productGroupName ?? '').trim()
      ),
      (
        icon: Icons.factory_outlined,
        label: 'Hãng',
        value: item.manufacturerName.trim()
      ),
      (
        icon: Icons.straighten_outlined,
        label: 'Đơn vị tính',
        value: (item.unitCountName ?? '').trim()
      ),
      (
        icon: Icons.numbers_outlined,
        label: 'Part Number',
        value: (item.partNumber ?? '').trim()
      ),
      (
        icon: Icons.confirmation_number_outlined,
        label: 'Serial Number',
        value: (item.serialNumber ?? '').trim()
      ),
      (
        icon: Icons.tag_outlined,
        label: 'Code',
        value: (item.serial ?? '').trim()
      ),
    ];

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.fromLTRB(12, 11, 12, 12),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final entry in entries)
            if (entry.value.isNotEmpty)
              ProductLookupInfoRow(
                icon: entry.icon,
                label: entry.label,
                value: entry.value,
                labelWidth: 104,
              ),
          if (item.noteText.isNotEmpty) ...[
            const SizedBox(height: 4),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.stateWarningColor.withValues(alpha: 0.35),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.notes_outlined,
                        size: 13,
                        color: AppColors.warning,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Ghi chú',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.warning,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item.noteLines,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.enableText,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Chân thẻ: nút mở rộng chi tiết.
  Widget _buildFooter(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: AnimatedRotation(
        turns: _expanded ? 0.5 : 0,
        duration: const Duration(milliseconds: 200),
        child: const Icon(
          Icons.keyboard_arrow_down,
          size: 24,
          color: AppColors.secondaryERP,
        ),
      ),
    );
  }

  /// Sản phẩm này chưa được gán vị trí hay chưa.
  bool get _isUnassigned =>
      isProductUnassigned(widget.item, widget.unassignedLocationIds);

  /// Text hiển thị, `--` nếu rỗng.
  static String _text(String? value) {
    final trimmed = (value ?? '').trim();
    return trimmed.isEmpty ? '--' : trimmed;
  }
}
