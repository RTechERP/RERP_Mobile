import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';

/// Một nút trong cây vị trí kho.
///
/// Cây vị trí kho được dựng từ danh sách phẳng [InventoryProductLocation] mà
/// API `get-location-progress-mobile` trả về, theo cấu trúc:
///
/// - Cấp 1 (cha) — kệ / tủ / dãy / khu vực: `Kệ 2`, `Tủ sắt`, `P3`...
/// - Cấp 2 (con) — tầng / ô: `Kệ 2 - Tầng 3`, `Tủ sắt - Tầng 1`...
/// - Cấp 3 (lá) — vị trí cụ thể: `K2-T3.3 VST LIGHT (Bar light)`.
///
/// Cấu trúc này tương ứng cây tủ → ô của Modula: cấp cha gom các vị trí
/// giống nhau vào 1 mục để người kiểm kê đi lần theo từng kệ.
class InventoryLocationNode {
  const InventoryLocationNode({
    required this.key,
    required this.title,
    this.subtitle,
    this.totalCount = 0,
    this.countedCount = 0,
    this.uncountedCount = 0,
    this.children = const [],
    this.locations = const [],
  });

  /// Khoá duy nhất của nút (dùng ghi nhớ trạng thái mở / đóng).
  final String key;

  /// Tên hiển thị (vd. `Kệ 2 - Tầng 3`).
  final String title;

  /// Mô tả phụ (vd. `12 vị trí`).
  final String? subtitle;

  /// Tổng số mã sản phẩm thuộc node.
  final int totalCount;

  /// Số mã đã kiểm.
  final int countedCount;

  /// Số mã chưa kiểm.
  final int uncountedCount;

  /// Các node con.
  final List<InventoryLocationNode> children;

  /// Các vị trí lá thuộc node (ở cấp tầng trở xuống).
  final List<InventoryProductLocation> locations;

  /// Node có nhánh con hay không.
  bool get hasChildren => children.isNotEmpty;

  /// Node có vị trí lá bên trong hay không.
  bool get hasLocations => locations.isNotEmpty;
}

/// Bộ phân tích vị trí kho — tách mã / tên vị trí thành các cấp cha – con.
///
/// Mã vị trí trong kho không thống nhất (`K2-T3.3`, `K9.T3.VT5`, `K? 3 T?NG 1`,
/// `Tủ sắt-Tầng 1`, `P3.1`) và ký tự tiếng Việt trong mã bị quy về `?` nên
/// phải đoán theo mẫu chung. Ưu tiên đọc mã vị trí trước, sau đó mới đọc tên
/// vị trí (tên có dạng đầy đủ hơn).
class InventoryLocationTree {
  const InventoryLocationTree._();

  /// Mã kệ – tầng — `K2-T3.3`, `K2.T3.VT5`, `K1T5.3`.
  static final RegExp _rackShelfCode = RegExp(r'^(K\d+)[.\-]?(T\d+)');

  /// Mã kệ – tầng bằng chữ — `K? 3 T?NG 1`, `KE 1 TANG 2`.
  static final RegExp _rackShelfWord = RegExp(
    r'^K[?ỆE]?\s*(\d+)\s*(?:[-–]\s*)?T[?ÀA]NG\s*(\d+)',
  );

  /// Mã kệ không có tầng — `K12`, `K? 5`.
  static final RegExp _rackOnly = RegExp(r'^K[?ỆE]?\s*(\d+)\s*$');

  /// Mã kệ kèm mô tả phía sau — `K? 1 KHU TEST`, `KE 3-KHU TEST`.
  static final RegExp _rackWithSuffix = RegExp(r'^K[?ỆE]?\s*(\d+)(?![A-ZÀ-Ỹ])');

  /// Tủ sắt có tầng — `Tủ sắt-Tầng 1`.
  static final RegExp _steelCabinetShelf = RegExp(
    r'^TỦ SẮT\s*(?:[-–]\s*)?TẦNG\s*(\d+)',
  );

  /// Tủ sắt — `Tủ sắt`.
  static final RegExp _steelCabinet = RegExp(r'^TỦ SẮT');

  /// Tủ có tầng — `T4.11`, `T3.5`.
  static final RegExp _cabinetShelf = RegExp(r'^T(\d+)[.\-](\d+)');

  /// Tủ không có tầng — `T2`, `T4 NGĂN TRÊN CÙNG TỦ`.
  static final RegExp _cabinetOnly = RegExp(r'^T(\d+)(?![A-ZÀ-Ỹ\d])');

  /// Dãy kệ — `P3`, `P3.1`.
  static final RegExp _row = RegExp(r'^P(\d+)(?:[.\-](\d+))?');

  /// Nóc kệ — `NÓC KỆ SỐ 3`.
  static final RegExp _shelfTop = RegExp(r'^N[ÓO]C');

  /// Khu vực — `KHU VỰC TEST`.
  static final RegExp _area = RegExp(r'^KHU');

  /// Ký tự kết thúc phần chữ của tên — dùng để tách nhóm fallback.
  static final RegExp _textCut = RegExp(r'[\d\-–]');

  /// Dựng cây vị trí kho từ danh sách phẳng.
  ///
  /// Trả về node gốc (không hiển thị) chứa các node cấp 1.
  static InventoryLocationNode build(List<InventoryProductLocation> locations) {
    final parents = <String, _ParentBucket>{};

    for (final location in locations) {
      if ((location.id ?? 0) <= 0) continue;

      final segments = _parse(location);
      final parent = parents.putIfAbsent(
        segments.parentKey,
        () =>
            _ParentBucket(key: segments.parentKey, title: segments.parentTitle),
      );
      parent.add(segments.shelfKey, segments.shelfTitle, location);
    }

    final children = parents.values.map((parent) => parent.toNode()).toList()
      ..sort((a, b) {
        if (a.uncountedCount != b.uncountedCount) {
          return b.uncountedCount.compareTo(a.uncountedCount);
        }
        return naturalCompare(a.title, b.title);
      });

    return InventoryLocationNode(
      key: 'root',
      title: '',
      totalCount: _sum(children.map((e) => e.totalCount)),
      countedCount: _sum(children.map((e) => e.countedCount)),
      uncountedCount: _sum(children.map((e) => e.uncountedCount)),
      children: children,
    );
  }

  /// Tách vị trí thành cấp cha (kệ / tủ / dãy) và cấp con (tầng / ô).
  static _LocationSegments _parse(InventoryProductLocation location) {
    final code = (location.locationCode ?? '').trim().toUpperCase();
    final name = (location.locationName ?? '').trim().toUpperCase();

    for (final source in [code, name]) {
      final match = _rackShelfCode.firstMatch(source);
      if (match != null) {
        return _rackSegments(match.group(1)!, match.group(2)!);
      }
    }

    for (final source in [code, name]) {
      final match = _rackShelfWord.firstMatch(source);
      if (match != null) {
        return _rackSegments('K${match.group(1)}', 'T${match.group(2)}');
      }
    }

    for (final source in [code, name]) {
      final match = _rackOnly.firstMatch(source);
      if (match != null) {
        return _rackSegments('K${match.group(1)}', null);
      }
    }

    for (final source in [code, name]) {
      final match = _rackWithSuffix.firstMatch(source);
      if (match != null) {
        return _rackSegments('K${match.group(1)}', null);
      }
    }

    final steelWithShelf = _steelCabinetShelf.firstMatch(name);
    if (steelWithShelf != null) {
      return _LocationSegments(
        parentKey: 'tu-sat',
        parentTitle: 'Tủ sắt',
        shelfKey: 'tu-sat:T${steelWithShelf.group(1)}',
        shelfTitle: 'Tầng ${steelWithShelf.group(1)}',
      );
    }

    if (_steelCabinet.hasMatch(name)) {
      return const _LocationSegments(
        parentKey: 'tu-sat',
        parentTitle: 'Tủ sắt',
        shelfKey: null,
        shelfTitle: null,
      );
    }

    for (final source in [name, code]) {
      final match = _cabinetShelf.firstMatch(source);
      if (match != null) {
        return _LocationSegments(
          parentKey: 'T${match.group(1)}',
          parentTitle: 'Tủ ${match.group(1)}',
          shelfKey: 'T${match.group(1)}:${match.group(2)}',
          shelfTitle: 'Tầng ${match.group(2)}',
        );
      }
    }

    for (final source in [name, code]) {
      final match = _cabinetOnly.firstMatch(source);
      if (match != null) {
        return _LocationSegments(
          parentKey: 'T${match.group(1)}',
          parentTitle: 'Tủ ${match.group(1)}',
          shelfKey: null,
          shelfTitle: null,
        );
      }
    }

    for (final source in [name, code]) {
      final match = _row.firstMatch(source);
      if (match != null) {
        final slot = match.group(2);
        return _LocationSegments(
          parentKey: 'P${match.group(1)}',
          parentTitle: 'P${match.group(1)}',
          shelfKey: slot == null ? null : 'P${match.group(1)}:$slot',
          shelfTitle: slot == null ? null : 'Vị trí $slot',
        );
      }
    }

    if (_shelfTop.hasMatch(name) || _shelfTop.hasMatch(code)) {
      return const _LocationSegments(
        parentKey: 'noc',
        parentTitle: 'Nóc kệ',
        shelfKey: null,
        shelfTitle: null,
      );
    }

    if (_area.hasMatch(name)) {
      return const _LocationSegments(
        parentKey: 'khu-vuc',
        parentTitle: 'Khu vực',
        shelfKey: null,
        shelfTitle: null,
      );
    }

    // Không theo mẫu nào → gom theo phần chữ đầu tên, ví dụ `Bàn Test Vision
    // - 01` và `Bàn Test Vision - 02` gom chung 1 nhóm `Bàn Test Vision`.
    final fallback = _textGroup(name.isNotEmpty ? name : code);
    return _LocationSegments(
      parentKey: 'raw:${fallback.toUpperCase()}',
      parentTitle: fallback,
      shelfKey: null,
      shelfTitle: null,
    );
  }

  /// Tách phần chữ đầu tên vị trí để gom nhóm khi không theo mẫu chuẩn.
  ///
  /// Cắt tại ký tự số hoặc gạch nối đầu tiên, ví dụ:
  /// `BÀN TEST VISION - 01` → `Bàn Test Vision`, `G1.3 CONTROL` → `G`.
  static String _textGroup(String source) {
    final cut = _textCut.firstMatch(source);
    final head = (cut == null ? source : source.substring(0, cut.start))
        .trim()
        .replaceAll(RegExp(r'[\s.,]+$'), '');

    if (head.isEmpty) {
      final fallback = source.trim();
      return fallback.isEmpty ? 'Khác' : fallback;
    }

    return _titleCase(head);
  }

  /// Viết hoa chữ cái đầu mỗi từ, giữ nguyên phần còn lại.
  static String _titleCase(String value) {
    final words = value.split(RegExp(r'\s+'));
    return words
        .map(
          (word) => word.isEmpty
              ? word
              : word[0].toUpperCase() + word.substring(1).toLowerCase(),
        )
        .join(' ');
  }

  /// Tạo cặp kệ – tầng từ mã kệ và mã tầng.
  static _LocationSegments _rackSegments(String rack, String? shelf) {
    final rackNumber = rack.substring(1);
    return _LocationSegments(
      parentKey: rack,
      parentTitle: 'Kệ $rackNumber',
      shelfKey: shelf == null ? null : '$rack:$shelf',
      shelfTitle: shelf == null ? null : 'Tầng ${shelf.substring(1)}',
    );
  }
}

/// Một nút trong cây vị trí Modula dựng từ danh sách sản phẩm của đợt kiểm kê.
///
/// Cây gồm 2 cấp theo id do API trả: tray (`ModulaLocationID`) → vị trí
/// (`ModulaLocationDetailID`). Mỗi nút đều chọn được để lọc sản phẩm.
class InventoryModulaNode {
  const InventoryModulaNode({
    required this.id,
    required this.title,
    this.isDetail = false,
    this.totalCount = 0,
    this.countedCount = 0,
    this.uncountedCount = 0,
    this.children = const [],
  });

  /// Id tray (cấp 1) hoặc id vị trí chi tiết (cấp 2).
  final int id;

  /// Tên hiển thị của nút ở cấp của nó (vd. `Tray 8` hoặc `Vị trí 4`).
  final String title;

  /// Nút là vị trí chi tiết (cấp 2) hay tray (cấp 1).
  final bool isDetail;

  /// Tổng số mã sản phẩm thuộc nút.
  final int totalCount;

  /// Số mã đã kiểm.
  final int countedCount;

  /// Số mã chưa kiểm.
  final int uncountedCount;

  /// Các nút con (các vị trí chi tiết thuộc tray).
  final List<InventoryModulaNode> children;

  /// Nút có nhánh con hay không.
  bool get hasChildren => children.isNotEmpty;
}

/// Dựng cây vị trí Modula từ danh sách sản phẩm có `isModulaLocation = true`.
///
/// Nhóm theo id do API trả (`ModulaLocationID` → `ModulaLocationDetailID`)
/// thay vì tách chuỗi tên, nên không phụ thuộc định dạng tên hiển thị.
/// Tên tray / vị trí lấy từ `ModulaLocationName` đã chuẩn hoá.
///
/// Sắp xếp theo thứ tự tự nhiên của số tray / số vị trí (`Tray 2` trước
/// `Tray 10`, `Vị trí 4` trước `Vị trí 7`) để thứ tự luôn ổn định giữa các lần
/// tải; tên thiếu thì xếp theo id.
List<InventoryModulaNode> buildModulaLocationTree(
  List<InventoryCountSheetItem> items,
) {
  final trays = <int, _ModulaBucket>{};

  for (final item in items) {
    final trayId = item.modulaLocationId ?? 0;
    if (trayId <= 0) continue;

    final tray = trays.putIfAbsent(
      trayId,
      () => _ModulaBucket(
        id: trayId,
        title: item.modulaTrayLabel ?? '',
        fallbackTitle: 'Tray #$trayId',
      ),
    );
    tray.updateTitle(item.modulaTrayLabel);
    tray.add(item);

    final detailId = item.modulaLocationDetailId ?? 0;
    if (detailId <= 0) continue;

    final detail = tray.children.putIfAbsent(
      detailId,
      () => _ModulaBucket(
        id: detailId,
        isDetail: true,
        title: item.modulaDetailLabel ?? '',
        fallbackTitle: 'Ô #$detailId',
      ),
    );
    detail.updateTitle(item.modulaDetailLabel);
    detail.add(item);
  }

  final nodes = trays.values.map((tray) => tray.toNode()).toList()
    ..sort(_compareModulaNodes);
  return nodes;
}

/// So sánh 2 nút Modula: theo thứ tự tự nhiên của tên, trùng tên thì theo id.
int _compareModulaNodes(InventoryModulaNode a, InventoryModulaNode b) {
  final compare = naturalCompare(a.title, b.title);
  if (compare != 0) return compare;
  return a.id.compareTo(b.id);
}

/// Gom sản phẩm theo 1 cấp của cây Modula trước khi dựng nút.
class _ModulaBucket {
  _ModulaBucket({
    required this.id,
    required String title,
    required this.fallbackTitle,
    this.isDetail = false,
  }) : _title = title;

  /// Id của cấp này (tray hoặc vị trí chi tiết).
  final int id;

  /// Tên hiển thị lấy từ API (cập nhật dần khi gom sản phẩm).
  String _title;

  /// Tên hiển thị hiện tại.
  String get title => _title;

  /// Tên dự phòng khi API không trả tên.
  final String fallbackTitle;

  /// Cấp này là vị trí chi tiết hay tray.
  final bool isDetail;

  /// Các vị trí con (chỉ tray mới có).
  final Map<int, _ModulaBucket> children = {};

  /// Tổng số mã sản phẩm thuộc nhánh này.
  int totalCount = 0;

  /// Số mã đã kiểm.
  int countedCount = 0;

  /// Cập nhật tên hiển thị khi dòng sau có tên đầy đủ hơn dòng đầu.
  void updateTitle(String? label) {
    if (label == null || label.isEmpty) return;
    if (_title.isEmpty) _title = label;
  }

  /// Thêm 1 sản phẩm vào nhánh.
  void add(InventoryCountSheetItem item) {
    totalCount++;
    if (item.hasCounted) countedCount++;
  }

  /// Dựng nút từ nhánh đã gom.
  InventoryModulaNode toNode() {
    final childNodes = children.values.map((child) => child.toNode()).toList()
      ..sort(_compareModulaNodes);

    return InventoryModulaNode(
      id: id,
      title: title.isEmpty ? fallbackTitle : title,
      isDetail: isDetail,
      totalCount: totalCount,
      countedCount: countedCount,
      uncountedCount: totalCount - countedCount,
      children: childNodes,
    );
  }
}

/// So sánh 2 chuỗi theo thứ tự tự nhiên (số so sánh bằng giá trị).
///
/// Cần thiết để `Tầng 2` đứng trước `Tầng 10` thay vì ngược lại.
int naturalCompare(String a, String b) {
  final aParts = _splitDigits(a);
  final bParts = _splitDigits(b);

  final length = aParts.length < bParts.length ? aParts.length : bParts.length;
  for (var i = 0; i < length; i++) {
    final aPart = aParts[i];
    final bPart = bParts[i];

    if (aPart is int && bPart is int) {
      if (aPart != bPart) return aPart.compareTo(bPart);
      continue;
    }

    final compare = aPart.toString().compareTo(bPart.toString());
    if (compare != 0) return compare;
  }

  return aParts.length.compareTo(bParts.length);
}

/// Tách chuỗi thành các đoạn: số thành `int`, chữ thành `String`.
List<Object> _splitDigits(String value) {
  final parts = <Object>[];
  final buffer = StringBuffer();
  final digits = StringBuffer();

  void flush() {
    if (buffer.isNotEmpty) {
      parts.add(buffer.toString());
      buffer.clear();
    }
    if (digits.isNotEmpty) {
      parts.add(int.parse(digits.toString()));
      digits.clear();
    }
  }

  for (final rune in value.runes) {
    if (rune >= 48 && rune <= 57) {
      digits.writeCharCode(rune);
      continue;
    }
    flush();
    buffer.writeCharCode(rune);
  }
  flush();

  return parts;
}

/// Kết quả tách vị trí thành cấp cha và cấp con.
class _LocationSegments {
  const _LocationSegments({
    required this.parentKey,
    required this.parentTitle,
    required this.shelfKey,
    required this.shelfTitle,
  });

  /// Khoá cấp cha (kệ / tủ / dãy / khu vực).
  final String parentKey;

  /// Tên cấp cha.
  final String parentTitle;

  /// Khoá cấp con (tầng / ô), null = vị trí nằm trực tiếp dưới cấp cha.
  final String? shelfKey;

  /// Tên cấp con.
  final String? shelfTitle;
}

/// Gom các vị trí theo cấp cha – cấp con trước khi dựng node.
class _ParentBucket {
  _ParentBucket({required this.key, required this.title});

  /// Khoá cấp cha.
  final String key;

  /// Tên cấp cha.
  final String title;

  /// Các nhóm con (tầng / ô) theo khoá.
  final Map<String, _ShelfBucket> _shelves = {};

  /// Các vị trí nằm trực tiếp dưới cấp cha (vị trí không chia tầng).
  final List<InventoryProductLocation> _leafLocations = [];

  /// Thêm 1 vị trí vào nhóm con tương ứng.
  void add(
    String? shelfKey,
    String? shelfTitle,
    InventoryProductLocation location,
  ) {
    if (shelfKey == null) {
      _leafLocations.add(location);
      return;
    }

    final bucket = _shelves.putIfAbsent(
      shelfKey,
      () => _ShelfBucket(key: shelfKey, title: shelfTitle),
    );
    bucket.locations.add(location);
  }

  /// Dựng node cấp 1 từ nhóm cha.
  InventoryLocationNode toNode() {
    final children = _shelves.values.map((shelf) => shelf.toNode()).toList()
      ..sort((a, b) => naturalCompare(a.title, b.title));

    final leafLocations = _leafLocations.toList()
      ..sort((a, b) => b.uncountedCount.compareTo(a.uncountedCount));

    return InventoryLocationNode(
      key: key,
      title: title,
      subtitle: children.isEmpty
          ? '${leafLocations.length} vị trí'
          : '${children.length} mục con',
      totalCount:
          _sum(children.map((e) => e.totalCount)) +
          _sum(leafLocations.map((e) => e.totalCount)),
      countedCount:
          _sum(children.map((e) => e.countedCount)) +
          _sum(leafLocations.map((e) => e.countedCount)),
      uncountedCount:
          _sum(children.map((e) => e.uncountedCount)) +
          _sum(leafLocations.map((e) => e.uncountedCount)),
      children: children,
      locations: leafLocations,
    );
  }
}

/// Gom các vị trí của 1 nhóm con (tầng / ô).
class _ShelfBucket {
  _ShelfBucket({required this.key, required this.title});

  /// Khoá nhóm con.
  final String key;

  /// Tên nhóm con.
  final String? title;

  /// Các vị trí thuộc nhóm con.
  final List<InventoryProductLocation> locations = [];

  /// Dựng node cấp 2 từ nhóm con.
  InventoryLocationNode toNode() {
    final sorted = locations.toList()
      ..sort((a, b) => b.uncountedCount.compareTo(a.uncountedCount));

    return InventoryLocationNode(
      key: key,
      title: title ?? 'Vị trí',
      subtitle: '${sorted.length} vị trí',
      totalCount: _sum(sorted.map((e) => e.totalCount)),
      countedCount: _sum(sorted.map((e) => e.countedCount)),
      uncountedCount: _sum(sorted.map((e) => e.uncountedCount)),
      locations: sorted,
    );
  }
}

/// Cộng tổng một danh sách số.
int _sum(Iterable<int> values) => values.fold(0, (sum, value) => sum + value);
