import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_badges.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/widgets/product_lookup_path_text.dart';

/// Thẻ hiển thị 1 sản phẩm tra cứu theo vị trí kho sale.
///
/// Bố cục đọc từ trên xuống theo thứ tự ưu tiên của người quản lý kho:
/// 1. **Khu vực** — chip `ZoneName` ở trên cùng.
/// 2. **Định danh** — tên sản phẩm in đậm, mã sản phẩm nhỏ màu xám bên dưới.
/// 3. **Vị trí** — đường dẫn phân cấp `Dãy 2 › Tầng 5 › Kệ F5 › F5.3`
///    (đã bỏ cấp khu vực vì đã hiện ở chip trên).
/// 4. **Chi tiết** — mở rộng khi bấm: Tồn vị trí / Tồn CK, Đơn vị tính / Kho.
///
/// Thẻ chỉ dùng 1 lớp viền mảnh, các khối bên trong phân biệt bằng nền nhạt
/// thay vì thêm viền — tránh cảm giác "hộp lồng hộp".
class ProductLookupSaleCard extends StatefulWidget {
  const ProductLookupSaleCard({super.key, required this.item});

  /// Dòng sản phẩm tra cứu được.
  final SaleProduct item;

  @override
  State<ProductLookupSaleCard> createState() => _ProductLookupSaleCardState();
}

class _ProductLookupSaleCardState extends State<ProductLookupSaleCard> {
  /// Thẻ đang mở rộng chi tiết hay không.
  bool _expanded = false;

  /// Màu nhấn của thẻ: xanh dương khi đã gán vị trí, cam khi chưa gán.
  Color get _accent =>
      widget.item.hasLocation ? AppColors.secondaryERP : AppColors.warning;

  /// Mở / đóng phần chi tiết.
  void _toggleExpanded() => setState(() => _expanded = !_expanded);

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 12,
            offset: Offset(0, 3),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _toggleExpanded,
          splashColor: _accent.withValues(alpha: 0.05),
          highlightColor: _accent.withValues(alpha: 0.03),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// Chip khu vực — bọc [Align] để không bị kéo dãn hết
                    /// chiều ngang bởi `crossAxisAlignment: stretch`.
                    Align(
                      alignment: Alignment.centerLeft,
                      child: ProductLookupSaleZoneChip(item: item),
                    ),
                    const SizedBox(height: 8),
                    _buildProductSection(item),
                    const SizedBox(height: 10),
                    _buildLocationSection(item),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: _expanded
                          ? _buildDetails(item)
                          : const SizedBox(width: double.infinity),
                    ),
                    const SizedBox(height: 8),
                    _buildToggleRow(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Khối định danh sản phẩm: mã (phụ) trên, tên (chính) dưới.
  ///
  /// Hai dòng tách biệt giúp mắt bắt ngay tên sản phẩm, mã chỉ là thông tin
  /// tra cứu đi kèm. Mỗi dòng tự cắt "..." khi quá dài.
  Widget _buildProductSection(SaleProduct item) {
    final code = (item.productCode ?? '').trim();
    final name = (item.productName ?? '').trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name.isEmpty ? '--' : name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            color: AppColors.enableText,
            height: 1.28,
          ),
        ),
        if (code.isNotEmpty) ...[
          const SizedBox(height: 3),
          Text(
            code,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: AppColors.gray,
              height: 1.2,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ],
    );
  }

  /// Khối vị trí: đường dẫn phân cấp (đã bỏ cấp khu vực).
  ///
  /// Là thông tin tra cứu chính nên được phóng to: chữ đậm hơn, icon và
  /// padding lớn hơn, nền nhạt để tách khỏi phần định danh sản phẩm.
  Widget _buildLocationSection(SaleProduct item) {
    final parts = item.locationPathPartsWithoutZone;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 11, 12, 11),
      decoration: BoxDecoration(
        color: _accent.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(Icons.place_rounded, size: 18, color: _accent),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ProductLookupSalePathText(
              parts: parts,
              color: _accent,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  /// Khối chi tiết mở rộng.
  ///
  /// Hàng đầu là 2 thông số quan trọng nhất khi tra cứu: Tồn vị trí - Tồn CK.
  /// Sau đó là lưới 2 cột các thông tin còn lại (mã, hãng, quy cách, ĐVT, kho),
  /// rồi tới trường dài (tất cả vị trí) và ghi chú hiển thị toàn chiều rộng.
  Widget _buildDetails(SaleProduct item) {
    /// Lưới 2 cột các thông số ngắn.
    final gridEntries = <_Detail>[
      _Detail(
        icon: Icons.place_outlined,
        label: 'Tồn vị trí',
        value: item.quantityLabel,
      ),
      _Detail(
        icon: Icons.inventory_2_outlined,
        label: 'Tồn CK',
        value: item.totalQuantityLabel,
      ),
      _Detail(
        icon: Icons.straighten_outlined,
        label: 'Đơn vị tính',
        value: item.unitLabel,
      ),
      _Detail(
        icon: Icons.home_work_outlined,
        label: 'Kho',
        value: [
          (item.warehouseCode ?? '').trim(),
          (item.warehouseName ?? '').trim(),
        ].where((e) => e.isNotEmpty).join(' - '),
      ),
      _Detail(
        icon: Icons.qr_code_2_outlined,
        label: 'Mã nội bộ',
        value: (item.productNewCode ?? '').trim(),
      ),
      _Detail(
        icon: Icons.qr_code_outlined,
        label: 'Mã Q',
        value: (item.qCode ?? '').trim(),
      ),
      _Detail(
        icon: Icons.factory_outlined,
        label: 'Hãng',
        value: item.manufacturerName,
      ),
      _Detail(
        icon: Icons.description_outlined,
        label: 'Quy cách',
        value: (item.specifications ?? '').trim(),
      ),
    ].where((e) => e.value.trim().isNotEmpty).toList(growable: false);

    /// Trường dài hiển thị riêng 1 dòng dưới lưới.
    final addressBox = (item.addressBox ?? '').trim();

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 2),
        decoration: BoxDecoration(
          color: AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < gridEntries.length; i += 2)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _DetailCell(detail: gridEntries[i])),
                    const SizedBox(width: 10),
                    Expanded(
                      child: i + 1 < gridEntries.length
                          ? _DetailCell(detail: gridEntries[i + 1])
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            if (addressBox.isNotEmpty) ...[
              const Divider(height: 1, color: AppColors.borderColor),
              const SizedBox(height: 10),
              _DetailCell(
                detail: _Detail(
                  icon: Icons.markunread_mailbox_outlined,
                  label: 'Tất cả vị trí',
                  value: addressBox,
                ),
              ),
              const SizedBox(height: 10),
            ],
            if (item.noteText.isNotEmpty) ...[
              const Divider(height: 1, color: AppColors.borderColor),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 1),
                    child: Icon(
                      Icons.notes_outlined,
                      size: 13,
                      color: AppColors.warning,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      item.noteText,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.enableText,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }

  /// Chân thẻ: nhãn + mũi tên mở / đóng chi tiết.
  Widget _buildToggleRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          _expanded ? 'Thu gọn' : 'Xem chi tiết',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: _accent,
            height: 1.2,
          ),
        ),
        const SizedBox(width: 3),
        AnimatedRotation(
          turns: _expanded ? 0.5 : 0,
          duration: const Duration(milliseconds: 200),
          child: Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 18,
            color: _accent,
          ),
        ),
      ],
    );
  }
}

/// Một thông số hiển thị trong phần chi tiết.
class _Detail {
  const _Detail({
    required this.icon,
    required this.label,
    required this.value,
  });

  /// Icon đại diện cho trường.
  final IconData icon;

  /// Nhãn của trường.
  final String label;

  /// Giá trị hiển thị.
  final String value;
}

/// Ô thông số: icon + nhãn nhỏ phía trên, giá trị in đậm phía dưới.
///
/// Bố cục dọc giúp 2 cột cạnh nhau vẫn thẳng hàng và dễ quét mắt hơn bố cục
/// ngang kiểu "nhãn : giá trị".
class _DetailCell extends StatelessWidget {
  const _DetailCell({required this.detail});

  /// Thông số cần hiển thị.
  final _Detail detail;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Icon(detail.icon, size: 11, color: AppColors.gray),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                detail.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 10.5,
                  color: AppColors.gray,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          detail.value,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: AppColors.enableText,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}
