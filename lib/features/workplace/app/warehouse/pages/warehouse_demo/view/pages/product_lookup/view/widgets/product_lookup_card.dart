import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';

/// Card hiển thị một sản phẩm tra cứu theo vị trí.
///
/// Bố cục: tên sản phẩm + mã → chip nhóm SP → dòng thông tin gọn →
/// vị trí kệ / giá / vị trí.
class ProductLookupCard extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final isUnassigned = _isUnassigned;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          /// ===== HEADER: TÊN SẢN PHẨM + MÃ =====
          Text(
            _text(item.productName),
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
              color: AppColors.enableText,
              height: 1.25,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Flexible(
                child: Text(
                  _text(item.productCode),
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.secondaryERP,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if ((item.productCodeRtc ?? '').trim().isNotEmpty) ...[
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    '· ${item.productCodeRtc!.trim()}',
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppColors.gray,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 10),

          /// ===== CHIP NHÓM SP =====
          if ((item.productGroupName ?? '').trim().isNotEmpty)
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.colorMainSecondary,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  item.productGroupName!.trim(),
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.secondaryERP,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          const SizedBox(height: 10),

          /// ===== THÔNG TIN: MÃ QR / SERIAL / NSX =====
          _InfoGrid(item: item),
          const SizedBox(height: 12),

          /// ===== VỊ TRÍ =====
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            decoration: BoxDecoration(
              color: AppColors.backgroundLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryERP.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: const Icon(
                    Icons.place_outlined,
                    size: 13,
                    color: AppColors.secondaryERP,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _locationText,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.enableText,
                      height: 1.3,
                    ),
                  ),
                ),
                if (isUnassigned)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.stateWarningColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Chưa gán',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppColors.warning,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Chuỗi vị trí hiển thị: `Kệ 9 › Tầng 3 › K9.T3.VT3`.
  String get _locationText {
    if (_isUnassigned) return 'Chưa được gán vị trí';

    final parts = <String>[
      if ((item.rackName ?? '').trim().isNotEmpty) item.rackName!.trim(),
      if ((item.shelfName ?? '').trim().isNotEmpty) item.shelfName!.trim(),
    ];
    final locationCode = (item.locationCode ?? '').trim();
    if (parts.isEmpty) {
      return locationCode.isEmpty ? '--' : locationCode;
    }
    if (locationCode.isNotEmpty) parts.add(locationCode);
    return parts.join(' › ');
  }

  /// Sản phẩm này chưa được gán vị trí hay chưa.
  bool get _isUnassigned => isProductUnassigned(item, unassignedLocationIds);

  /// Text hiển thị, `--` nếu rỗng.
  static String _text(String? value) {
    final trimmed = (value ?? '').trim();
    return trimmed.isEmpty ? '--' : trimmed;
  }
}

/// Lưới thông tin 2 cột: Mã QR / Serial / NSX / Part number.
class _InfoGrid extends StatelessWidget {
  const _InfoGrid({required this.item});

  /// Dòng sản phẩm.
  final ProductLookupItem item;

  @override
  Widget build(BuildContext context) {
    final cells = <_InfoCellData>[
      _InfoCellData(
        icon: Icons.qr_code_2_outlined,
        label: 'Mã QR',
        value: ProductLookupCard._text(item.productQrCode),
      ),
      _InfoCellData(
        icon: Icons.tag_outlined,
        label: 'Serial',
        value: ProductLookupCard._text(item.serialNumber),
      ),
      _InfoCellData(
        icon: Icons.factory_outlined,
        label: 'NSX',
        value: ProductLookupCard._text(item.maker),
      ),
      _InfoCellData(
        icon: Icons.numbers_outlined,
        label: 'Part No.',
        value: ProductLookupCard._text(item.partNumber),
      ),
    ];

    return Column(
      children: [
        for (var row = 0; row < cells.length; row += 2)
          Padding(
            padding: EdgeInsets.only(top: row == 0 ? 0 : 7),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _InfoCell(data: cells[row])),
                const SizedBox(width: 12),
                Expanded(
                  child: _InfoCell(
                    data: cells[row + 1],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Dữ liệu một ô thông tin.
class _InfoCellData {
  const _InfoCellData({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}

/// Một ô thông tin: icon + nhãn + giá trị.
class _InfoCell extends StatelessWidget {
  const _InfoCell({required this.data});

  final _InfoCellData data;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(data.icon, size: 13, color: AppColors.gray),
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                data.label,
                style: const TextStyle(
                  fontSize: 10,
                  color: AppColors.gray,
                  height: 1.2,
                ),
              ),
              Text(
                data.value,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.enableText,
                  height: 1.3,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
