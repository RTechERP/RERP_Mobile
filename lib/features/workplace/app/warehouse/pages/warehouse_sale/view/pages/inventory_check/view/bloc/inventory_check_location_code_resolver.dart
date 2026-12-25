import 'package:rtc_erp/common/helpers/location_code_helper.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';

/// Đối chiếu mã tem vị trí với sơ đồ kho Sale.
///
/// Mã tem có dạng `HN.<ProductGroupCode>.<đường dẫn ô>` (vd `HN.D.D2.T4.E4.3`),
/// trong đó `HN` là mã kho, `D` là `ProductGroupCode` của nhóm "KHO DỰ ÁN"
/// (từ `GET /ProductGroup/product-group-new`), còn lại là đường dẫn dãy/tầng/kệ/ô.
/// Nhờ mã nhóm mà phân biệt được các khu vực có cùng tên ô (vd `A1.1` ở
/// `DỰ ÁN`, `KHO DỰ ÁN`, `VISION`).
class InventoryCheckLocationCodeResolver {
  const InventoryCheckLocationCodeResolver({
    required this.locations,
    required this.groups,
  });

  final List<SaleLocationNode> locations;
  final List<InventoryCheckSaleProductGroup> groups;

  /// Bỏ dấu tiếng Việt, khoảng trắng và tiền tố `KHO` để so tên khu vực / nhóm.
  static String normalizeName(String? raw) {
    var text = (raw ?? '').toUpperCase().trim();
    const accents = 'ÀÁẠẢÃĂẰẮẶẲẴÂẦẤẬẨẪÈÉẸẺẼÊỀẾỆỂỄÌÍỊỈĨÒÓỌỎÕÔỒỐỘỔỖƠỜỚỢỞỠÙÚỤỦŨƯỪỨỰỬỮỲÝỴỶỸĐ';
    const plain =
        'AAAAAAAAAAAAAAAAAEEEEEEEEEEEIIIIIOOOOOOOOOOOOOOOOOUUUUUUUUUUUYYYYYD';
    final buffer = StringBuffer();
    for (final char in text.split('')) {
      final index = accents.indexOf(char);
      buffer.write(index >= 0 ? plain[index] : char);
    }
    text = buffer.toString().replaceAll(RegExp(r'[^A-Z0-9]'), '');
    return text.startsWith('KHO') ? text.substring(3) : text;
  }

  /// Trả về các node BIN khớp [scanned].
  ///
  /// - `HN.D.D2.T4.E4.3` → tìm các zone ứng với `ProductGroupCode = D`, rồi
  ///   khớp đuôi `D2.T4.E4.3` với `LocationCode` của node trong các zone đó.
  /// - `HN.6.D2.T4.E4.3` / `HN.V.D5.T1.A1.1` (LocationCode đầy đủ / rút gọn)
  ///   → khớp trực tiếp mã duy nhất.
  /// - `E4.3` (tên ô) → trả các node có cùng `BinName` để bên gọi quyết định
  ///   khi trùng ở nhiều khu vực.
  List<SaleLocationNode> match(String scanned) {
    // MD mục 3: bỏ ký tự điều khiển (\r\n\t từ PDA wedge), cắt prefix
    // `LOC:` nếu có, rồi mới đối chiếu LocationCode — không để `LOC:` lọt
    // vào phần mã kho khiến khớp tuyệt đối trượt.
    final code = LocationCodeHelper.normalize(scanned);
    if (code.isEmpty) return const [];

    final bins = [
      for (final node in locations)
        if (!node.deleted && node.levelType?.toUpperCase() == 'BIN') node,
    ];
    final parts = code.split('.');

    // 1) Mã tem theo ProductGroupCode: HN.<groupCode>.<path> (vd HN.D.D2.T4.E4.3).
    if (parts.length >= 4 && parts[1].length <= 3) {
      final groupCode = parts[1];
      final zoneKeys = groups
          .where((g) =>
              (g.groupCode ?? '').trim().toUpperCase() == groupCode &&
              (g.groupName ?? '').trim().isNotEmpty)
          .map((g) => normalizeName(g.groupName))
          .toSet();

      if (zoneKeys.isNotEmpty) {
        final pathParts = parts.sublist(2);
        final pathTail = pathParts.join('.');
        final hits = <SaleLocationNode>[];
        for (final node in bins) {
          if (!zoneKeys.contains(normalizeName(node.zoneName))) continue;
          if (_matchesLocationTail(node, pathParts, pathTail)) hits.add(node);
        }
        if (hits.isNotEmpty) return hits;
      }

      // Fallback khi danh mục nhóm chưa tải được hoặc không map được mã nhóm:
      // vẫn khớp phần đường dẫn (`D2.T4.E4.3`) với đuôi LocationCode. Chỉ nhận
      // khi kết quả duy nhất để không nhảy nhầm giữa các khu vực trùng tên ô.
      if (parts.length >= 5) {
        final pathParts = parts.sublist(2);
        final pathTail = pathParts.join('.');
        final hits = [
          for (final node in bins)
            if (_matchesLocationTail(node, pathParts, pathTail)) node,
        ];
        if (hits.length == 1) return hits;
      }
    }

    // 2) LocationCode đầy đủ / rút gọn khớp trực tiếp (duy nhất).
    final byCode = <String, SaleLocationNode>{};
    for (final node in bins) {
      final nodeCode = (node.locationCode ?? '').trim().toUpperCase();
      if (nodeCode.isNotEmpty) byCode.putIfAbsent(nodeCode, () => node);
    }
    final exact = byCode[code];
    if (exact != null) return [exact];

    // 3) Tên ô / mã ô (`E4.3`, `A1.1`) — có thể trùng nhiều zone.
    return [
      for (final node in bins)
        if ((node.binName ?? '').trim().toUpperCase() == code) node,
    ];
  }

  /// So phần đường dẫn sau mã kho/khu vực của [node] với [pathParts].
  static bool _matchesLocationTail(
    SaleLocationNode node,
    List<String> pathParts,
    String pathTail,
  ) {
    final nodeParts = (node.locationCode ?? '').toUpperCase().split('.');
    if (nodeParts.length <= 2) return false;
    final nodeTail = nodeParts.sublist(2).join('.');
    return nodeTail == pathTail ||
        (pathParts.length <= nodeParts.length - 2 &&
            nodeParts.sublist(nodeParts.length - pathParts.length).join('.') ==
                pathTail);
  }
}
