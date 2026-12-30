import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/widgets/inventory_check_project_chips.dart';

/// Bottom sheet hiển thị đầy đủ thông tin của một dòng sản phẩm trong phiếu
/// kiểm kê.
///
/// Bố cục chia thành các nhóm: thông tin sản phẩm, vị trí & serial, số lượng
/// và ghi chú — mỗi nhóm là một khối riêng để dễ quét, không dồn tất cả vào
/// một danh sách label/value dài.
class InventoryCheckSaleSheetItemDetailSheet extends StatelessWidget {
  const InventoryCheckSaleSheetItemDetailSheet({
    super.key,
    required this.item,
    this.warehouseName,
  });

  /// Dòng sản phẩm cần xem chi tiết.
  final InventoryCountSaleSheetItem item;

  /// Tên kho của đợt kiểm kê (từ `Master.WarehouseName` của phiếu).
  ///
  /// Dòng phiếu không mang tên kho nên màn hình truyền xuống để hiển thị ở
  /// ô “Vị trí kho”; `null`/rỗng thì ô này hiện `--`.
  final String? warehouseName;

  /// Mở bottom sheet chi tiết dòng kiểm kê.
  static Future<void> show(
    BuildContext context,
    InventoryCountSaleSheetItem item, {
    String? warehouseName,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => InventoryCheckSaleSheetItemDetailSheet(
        item: item,
        warehouseName: warehouseName,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(context),
          Flexible(
            // `shrinkWrap` để sheet co theo nội dung thật thay vì luôn kéo
            // tới maxHeight 0.85 màn hình khi nội dung đã thu gọn; vượt quá
            // mức đó (tên dài, nhiều chip dự án, ghi chú) list vẫn cuộn được.
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
              children: [
                _buildSection(
                  icon: Icons.inventory_2_outlined,
                  title: 'Thông tin sản phẩm',
                  children: [
                    _gridRow(
                      _gridCell('Mã sản phẩm', _orDash(item.productCode)),
                      _gridCell('Mã mới', _orDash(item.productNewCode)),
                    ),
                    _gridRow(
                      _gridCell('Nhà sản xuất', _orDash(item.maker)),
                      _gridCell('Đơn vị tính', _orDash(item.unitName)),
                    ),
                    _gridRow(
                      _gridCell(
                        'Nhóm sản phẩm',
                        _orDash(item.productGroupName),
                      ),
                      _gridCell('Qcode', _orDash(item.qCode)),
                    ),
                    // Mã dự án còn nhập chưa xuất (MD mục 3.1.1): phạm vi theo
                    // sản phẩm + kho. Một sản phẩm có thể có nhiều mã dự án
                    // nên hiển thị dạng chip, tự xuống dòng chiếm cả hàng,
                    // kèm nhãn như các ô khác trong nhóm. Backend chưa triển
                    // khai thì null/rỗng → hiển thị `--`.
                    _gridRow(_buildProjectCell()),
                    // Serial có thể rất nhiều: hiển thị dạng chip, mặc định
                    // thu gọn và mở rộng khi cần (xem `_ExpandableSerialCell`).
                    _gridRow(_buildSerialCell()),
                  ],
                ),
                const SizedBox(height: 12),
                _buildSection(
                  icon: Icons.place_outlined,
                  title: 'Vị trí',
                  children: [
                    _gridRow(
                      _gridCell('Vị trí kho', _orDash(warehouseName)),
                    ),
                    // Đường dẫn vị trí đầy đủ (vd. Dãy 2 › Tầng 4 › Kệ E4 ›
                    // E4.3) chiếm cả hàng để không bị bẻ chữ trong ô nửa màn.
                    _gridRow(_buildLocationCell()),
                  ],
                ),
                const SizedBox(height: 12),
                _buildSection(
                  icon: Icons.bar_chart_rounded,
                  title: 'Số lượng',
                  children: [_buildQuantityRow()],
                ),
                if ((item.note ?? '').trim().isNotEmpty) ...[
                  const SizedBox(height: 12),
                  _buildSection(
                    icon: Icons.notes_outlined,
                    title: 'Ghi chú',
                    children: [
                      _gridRow(_gridCell('Ghi chú', item.note!.trim())),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Header: icon + tên sản phẩm + mã + chip trạng thái kiểm kê.
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 12, 14),
      decoration: const BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.line,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: AppColors.secondaryERP.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.inventory_2_outlined,
                  color: AppColors.secondaryERP,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// Tên sản phẩm — hiển thị đầy đủ, tự giãn nhiều dòng.
                    Text(
                      _orDash(item.productName),
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.enableText,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 3),

                    /// Mã sản phẩm gốc + mã nội bộ (mã mới).
                    Text(
                      [
                        _orDash(item.productCode),
                        if ((item.productNewCode ?? '').trim().isNotEmpty)
                          item.productNewCode!.trim(),
                      ].join(' · '),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.gray,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _buildCountedChip(),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, size: 20, color: AppColors.gray),
                tooltip: 'Đóng',
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Chip đánh dấu dòng đã kiểm kê hay chưa.
  Widget _buildCountedChip() {
    final hasCounted = item.hasCounted;
    final color = hasCounted
        ? AppColors.stateSuccessColor
        : AppColors.stateWarningColor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            hasCounted ? Icons.check_circle : Icons.pending_outlined,
            size: 12,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            hasCounted ? 'Đã kiểm' : 'Chưa kiểm',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  /// Một nhóm thông tin có tiêu đề.
  Widget _buildSection({
    required IconData icon,
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: const BoxDecoration(
              color: AppColors.backgroundLight,
              borderRadius: BorderRadius.vertical(top: Radius.circular(13)),
            ),
            child: Row(
              children: [
                Icon(icon, size: 15, color: AppColors.secondaryERP),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.enableText,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 2),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  /// Hàng lưới thông tin — tối đa 2 ô trên một hàng.
  ///
  /// Khi chỉ có 1 ô thì ô đó chiếm toàn bộ chiều rộng, tránh giá trị dài bị
  /// wrap vô ích.
  Widget _gridRow(Widget first, [Widget? second]) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: first),
          if (second != null) ...[
            const SizedBox(width: 12),
            Expanded(child: second),
          ],
        ],
      ),
    );
  }

  /// Ô “Dự án chưa xuất”: nhãn giống các ô khác, giá trị là chips mã dự án.
  ///
  /// Rỗng (backend chưa có dữ liệu) thì hiện `--` dưới nhãn để người dùng
  /// biết trường này đã được xét, không phải thiếu sót bố cục.
  Widget _buildProjectCell() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Dự án chưa xuất',
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
            color: AppColors.gray,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 2),
        if (item.projectCodesUnexported.isEmpty)
          const Text(
            '--',
            style: TextStyle(
              fontSize: 12.5,
              color: AppColors.disableText,
              height: 1.35,
            ),
          )
        else
          InventoryCheckSaleProjectChips(codes: item.projectCodesUnexported),
      ],
    );
  }

  /// Ô “Serial”: nhãn giống các ô khác, giá trị là danh sách serial dạng chip.
  ///
  /// Một dòng có thể có rất nhiều serial nên mặc định chỉ hiện một phần đầu
  /// và cho phép mở rộng/thu gọn tại chỗ (xem [_ExpandableSerialCell]) để
  /// sheet không bị đội cao khi mở. Rỗng thì hiện `--` để người dùng biết
  /// trường đã được xét.
  Widget _buildSerialCell() {
    return _ExpandableSerialCell(serials: _serials());
  }

  /// Danh sách serial tách từ chuỗi `Serial` của API.
  ///
  /// Server nối nhiều serial bằng dấu phẩy/chấm phẩy/xuống dòng tùy nguồn
  /// dữ liệu nên tách theo cả ba dấu, bỏ phần tử rỗng và trùng lặp, giữ thứ
  /// tự xuất hiện đầu tiên.
  List<String> _serials() {
    final seen = <String>{};
    return [
      for (final part in (item.serial ?? '').split(RegExp(r'[,;\n]+')))
        if (part.trim().isNotEmpty && seen.add(part.trim())) part.trim(),
    ];
  }

  /// Hàng số lượng 4 cột: Tổng tồn | Tồn vị trí | SL kiểm | Chênh lệch.
  ///
  /// Cả 4 số cùng một hàng để đối chiếu nhanh, giống dải số liệu trên card
  /// sản phẩm. Chưa kiểm thì SL kiểm/chênh lệch hiện `--`, không lấy số của
  /// server (chỉ lưu theo ProductSaleID, sẽ rò sang ô chưa kiểm).
  Widget _buildQuantityRow() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _quantityCell(
              'Tổng tồn',
              _formatQty(item.displayTotalStockQuantity),
              highlighted: true,
            ),
          ),
          const _QuantityDivider(),
          Expanded(
            child: _quantityCell(
              'Tồn vị trí',
              _formatQty(item.locationStockQuantity),
            ),
          ),
          const _QuantityDivider(),
          Expanded(
            child: _quantityCell(
              'SL kiểm',
              _formatQty(item.hasCounted ? item.quantityActual : null),
            ),
          ),
          const _QuantityDivider(),
          Expanded(
            child: _quantityCell(
              'Chênh lệch',
              _formatQty(item.hasCounted ? item.difference : null),
              valueColor: _differenceColor(
                item.hasCounted ? item.difference : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Một ô trong hàng [_buildQuantityRow]: nhãn nhỏ ở trên, giá trị ở dưới.
  Widget _quantityCell(
    String label,
    String value, {
    Color? valueColor,
    bool highlighted = false,
  }) {
    final isEmpty = value == '--';

    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
            color: AppColors.gray,
            height: 1.3,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isEmpty ? FontWeight.w400 : FontWeight.w800,
            color:
                valueColor ??
                (highlighted
                    ? AppColors.secondaryERP
                    : (isEmpty
                          ? AppColors.disableText
                          : AppColors.enableText)),
            height: 1.35,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  /// Ô “Vị trí”: đường dẫn đầy đủ của ô kho dạng breadcrumb
  /// (vd. `Dãy 2 › Tầng 4 › Kệ E4 › E4.3`), các cấp cách nhau bằng icon
  /// chevron thay vì dấu phân cách trong text.
  ///
  /// Ưu tiên [InventoryCountSaleSheetItem.fullPathText] do API trả sẵn, bỏ
  /// cấp đầu nếu trùng tên kho/khu vực (cấp đó đã có ô “Vị trí kho” ở trên);
  /// không có đường dẫn thì ghép từ `AddressBox`/`LocationName`.
  Widget _buildLocationCell() {
    final parts = _locationPathParts();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Vị trí',
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
            color: AppColors.gray,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 2),
        if (parts.isEmpty)
          const Text(
            '--',
            style: TextStyle(
              fontSize: 12.5,
              color: AppColors.disableText,
              height: 1.35,
            ),
          )
        else
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 2,
            children: [
              for (var i = 0; i < parts.length; i++) ...[
                if (i > 0)
                  const Icon(
                    Icons.chevron_right,
                    size: 14,
                    color: AppColors.gray,
                  ),
                Text(
                  parts[i],
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: i == parts.length - 1
                        ? FontWeight.w800
                        : FontWeight.w600,
                    color: i == parts.length - 1
                        ? AppColors.enableText
                        : AppColors.gray,
                    height: 1.35,
                  ),
                ),
              ],
            ],
          ),
      ],
    );
  }

  /// Các cấp đường dẫn vị trí để hiển thị breadcrumb ở [_buildLocationCell].
  ///
  /// [InventoryCountSaleSheetItem.fullPathText] của API có dạng
  /// `KHO HN > Dãy 2 > Tầng 4 > Kệ E4 > E4.3`: bỏ cấp đầu chỉ khi nó trùng
  /// tên kho ở trên (đã hiển thị riêng ở ô “Vị trí kho”); nếu API trả sẵn
  /// `Dãy 2 > ...` thì giữ nguyên để không mất cấp đầu.
  List<String> _locationPathParts() {
    final fullPathParts = [
      for (final part in (item.fullPathText ?? '').split('>'))
        if (part.trim().isNotEmpty) part.trim(),
    ];
    if (fullPathParts.isNotEmpty) {
      final warehouse = (warehouseName ?? '').trim().toLowerCase();
      if (fullPathParts.length > 1 &&
          warehouse.isNotEmpty &&
          fullPathParts.first.toLowerCase() == warehouse) {
        return fullPathParts.sublist(1);
      }
      return fullPathParts;
    }

    final addressBox = (item.addressBox ?? '').trim();
    if (addressBox.isNotEmpty) return [addressBox];

    final locationName = (item.locationName ?? '').trim();
    return locationName.isEmpty ? const [] : [locationName];
  }

  /// Một ô trong lưới thông tin: nhãn nhỏ ở trên, giá trị ở dưới.
  ///
  /// [highlighted] (Tổng tồn): chỉ đổi màu giá trị, nhãn giữ nguyên.
  Widget _gridCell(
    String label,
    String value, {
    Color? valueColor,
    bool highlighted = false,
  }) {
    final isEmpty = value == '-';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
            color: AppColors.gray,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: isEmpty ? FontWeight.w400 : FontWeight.w800,
            color:
                valueColor ??
                (highlighted
                    ? AppColors.secondaryERP
                    : (isEmpty
                          ? AppColors.disableText
                          : AppColors.enableText)),
            height: 1.35,
          ),
        ),
      ],
    );
  }

  /// Màu chênh lệch: xanh khi khớp, đỏ khi lệch.
  static Color? _differenceColor(double? difference) {
    if (difference == null) return null;
    if (difference == 0) return AppColors.stateSuccessColor;
    return AppColors.stateErrorColor;
  }

  /// Text hiển thị, `--` nếu rỗng.
  static String _orDash(String? value) {
    final trimmed = (value ?? '').trim();
    return trimmed.isEmpty ? '--' : trimmed;
  }

  /// Format số lượng — bỏ phần thập phân `,00` nếu là số nguyên.
  static String _formatQty(num? value) {
    if (value == null) return '--';
    if (value == value.roundToDouble()) return value.toStringAsFixed(0);
    return value.toStringAsFixed(2);
  }
}

/// Ô “Serial” có thu gọn/mở rộng: mặc định chỉ hiện [initialVisibleCount]
/// chip đầu tiên, bấm "Xem thêm" mới hiện toàn bộ (và ngược lại thu lại).
///
/// Số serial có thể lên tới hàng trăm nên không trải hết ngay khi mở
/// detail sheet — cách này giữ sheet gọn mà vẫn xem đủ được khi cần đối
/// chiếu từng serial.
class _ExpandableSerialCell extends StatefulWidget {
  const _ExpandableSerialCell({required this.serials});

  /// Danh sách serial đã tách, bỏ rỗng/trùng lặp (xem `_serials`).
  final List<String> serials;

  /// Số chip hiện khi thu gọn.
  static const int initialVisibleCount = 8;

  @override
  State<_ExpandableSerialCell> createState() => _ExpandableSerialCellState();
}

class _ExpandableSerialCellState extends State<_ExpandableSerialCell> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final serials = widget.serials;
    final isExpandable =
        serials.length > _ExpandableSerialCell.initialVisibleCount;
    final visible = (_expanded || !isExpandable)
        ? serials
        : serials.sublist(0, _ExpandableSerialCell.initialVisibleCount);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          serials.isEmpty
              ? 'Serial'
              : 'Serial (${serials.length})',
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
            color: AppColors.gray,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 2),
        if (serials.isEmpty)
          const Text(
            '--',
            style: TextStyle(
              fontSize: 12.5,
              color: AppColors.disableText,
              height: 1.35,
            ),
          )
        else
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final serial in visible) _SerialChip(serial: serial),
            ],
          ),
        if (isExpandable) ...[
          const SizedBox(height: 2),
          InkWell(
            borderRadius: BorderRadius.circular(6),
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _expanded
                        ? Icons.expand_less
                        : Icons.expand_more,
                    size: 16,
                    color: AppColors.secondaryERP,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    _expanded
                        ? 'Thu gọn'
                        : 'Xem thêm ${serials.length - visible.length} serial',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.secondaryERP,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Một chip serial: nền xám nhạt, chữ đậm vừa, tự xuống dòng bằng [Wrap]
/// ở widget cha nên không bị tràn chiều ngang.
class _SerialChip extends StatelessWidget {
  const _SerialChip({required this.serial});

  /// Serial hiển thị trong chip.
  final String serial;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Text(
        serial,
        style: const TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
          color: AppColors.enableText,
          height: 1.25,
        ),
      ),
    );
  }
}

/// Đường kẻ dọc giữa các cột số lượng trong hàng 4 cột.
class _QuantityDivider extends StatelessWidget {
  const _QuantityDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 32,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      color: AppColors.borderColor,
    );
  }
}
