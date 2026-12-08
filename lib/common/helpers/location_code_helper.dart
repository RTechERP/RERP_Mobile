/// Tiện ích nhận diện mã vị trí kho từ chuỗi đọc được từ máy quét QR.
///
/// Theo quy ước tem QR vị trí trong hệ thống:
///
/// - Kho Sale: `<WarehouseCode>.<ProductGroupCode>[.<Aisle>][.<Rack>][.<Floor>].<Bin>`
///   (vd. `HN.6.D1.T1.A1.1`).
/// - Kho Demo / AGV: `<WarehouseCode>.<DEMO|AGV>.K<Ke>.T<Tang>.VT<ViTri>`
///   (vd. `LOC:HN.DEMO.K2.T6.VT2`).
/// - Tem mới có thể thêm prefix tường minh `LOC:`.
///
/// Tuy nhiên dữ liệu trong DB vẫn còn nhiều mã legacy chưa chuẩn hoá
/// (vd. `K2-T6.2`, `K10.T4.VT5`) nên không thể so khớp tuyệt đối.
///
/// Cách dùng:
/// - [matches] đối chiếu chuỗi quét được với danh sách mã ứng viên của 1
///   vị trí (`LocationCode`, `LocationCodeDisplay`, `RawLocationCode`,
///   `EInkCode`, `LocationName`).
class LocationCodeHelper {
  const LocationCodeHelper._();

  /// Tiền tố tường minh của tem QR vị trí.
  static const String locationPrefix = 'LOC:';

  /// Các token đầu mã vị trí có thể bỏ đi khi so khớp (mã kho, kho demo /
  /// AGV, tên kho viết tắt).
  static const Set<String> _warehouseTokens = {
    'HN',
    'HCM',
    'BN',
    'BH',
    'HP',
    'DP',
    'HANOI',
    'KOHN',
    'KOHCM',
    'KOBN',
    'KOHP',
    'KODP',
    'DEMO',
    'AGV',
  };

  /// Kiểm tra chuỗi có bắt đầu bằng tiền tố tường minh `LOC:` hay không.
  ///
  /// Tem QR vị trí chính thức có tiền tố này; mã in tay / mã legacy
  /// (vd. `K2-T6.2`) thì không có.
  static bool isLocationPrefix(String raw) {
    return raw.trim().toUpperCase().startsWith(locationPrefix);
  }

  static String searchKey(String raw) {
    final text = normalize(raw);
    return text.replaceAll(RegExp(r'[^A-Z0-9]'), '');
  }

  /// Chuẩn hoá chuỗi đọc được từ máy quét: bỏ ký tự điều khiển, khoảng
  /// trắng thừa, bỏ prefix `LOC:` và chuyển chữ hoa không dấu.
  ///
  /// Máy quét cầm tay hay gửi kèm `\r` / `\n` cuối chuỗi, bộ gõ tiếng Việt
  /// (Telex) có thể làm mã bị dính dấu — vì vậy chuẩn hoá ở đây cũng loại
  /// bỏ dấu tiếng Việt.
  static String normalize(String raw) {
    var text = raw.replaceAll(RegExp(r'[\r\n\t]+'), '').trim();
    if (text.toUpperCase().startsWith(locationPrefix)) {
      text = text.substring(locationPrefix.length).trim();
    }
    return _removeVietnameseDiacritics(text).toUpperCase();
  }

  /// Tách mã vị trí thành danh sách phần để so sánh.
  ///
  /// `LOC:HN.DEMO.K2.T6.VT2` → `[K2, T6, 2]`
  /// `K2-T6.2` → `[K2, T6, 2]`
  /// `K10.T4.VT5` → `[K10, T4, 5]`
  ///
  /// - Bỏ token kho ở đầu mã (`HN`, `HCM`, `DEMO`, `AGV`...).
  /// - `VT<n>` → `<n>` để `K2.T6.VT2` và `K2-T6.2` cho ra cùng kết quả.
  /// - Bỏ hậu tố `NEW` (mã vị trí tạm: `K2-T6.2 (New)`).
  static List<String> segments(String raw) {
    final text = normalize(raw);
    if (text.isEmpty) return const [];

    final rawSegments = text
        .split(RegExp(r'[.\-_/\s]+'))
        .where((segment) => segment.isNotEmpty);

    final result = <String>[];
    for (final segment in rawSegments) {
      /// Chỉ bỏ token kho ở đầu mã, các token ở giữa giữ nguyên.
      if (result.isEmpty && _isWarehouseToken(segment)) continue;

      final clean = segment.replaceAll(RegExp(r'[^A-Z0-9]'), '');
      if (clean.isEmpty || clean == 'NEW') continue;

      result.add(
        RegExp(r'^VT\d+$').hasMatch(clean) ? clean.substring(2) : clean,
      );
    }

    return result;
  }

  /// Đưa mã vị trí về khoá so sánh duy nhất.
  static String canonical(String raw) => segments(raw).join();

  /// Mã kho có trong mã vị trí (vd. `LOC:HN.DEMO.K2.T6.VT2` → `HN`).
  ///
  /// Trả về `null` nếu mã không bắt đầu bằng token kho.
  static String? warehouseCode(String raw) {
    final text = normalize(raw);
    if (text.isEmpty) return null;

    final first = text
        .split(RegExp(r'[.\-_/\s]+'))
        .firstWhere((segment) => segment.isNotEmpty, orElse: () => '');
    if (first.isEmpty) return null;

    final clean = first.replaceAll(RegExp(r'[^A-Z0-9]'), '');
    if (clean.isEmpty) return null;

    return _isWarehouseToken(clean) ? clean : null;
  }

  /// Mã chỉ chứa thông tin kho, không có vị trí cụ thể (vd. `LOC:HN`).
  ///
  /// Tem in ở cấp kho (không gắn vị trí / kệ / giá cụ thể) sẽ ra mã dạng này —
  /// app không xác định được ô cụ thể, chỉ xác định được kho.
  static bool isWarehouseOnly(String raw) {
    final text = normalize(raw);
    if (text.isEmpty) return false;

    return segments(raw).isEmpty;
  }

  /// Chuẩn hoá mã kho về dạng so sánh được (vd. `LOC:Hanoi` → `HN`).
  ///
  /// Mã kho có thể được in dạng mã (`HN`, `HCM`...) hoặc tên đầy đủ
  /// (`Hanoi`, `Hồ Chí Minh`...) — cần về cùng một dạng để so khớp.
  static String? normalizeWarehouse(String raw) {
    final token = warehouseCode(raw);
    if (token == null) return null;

    return _warehouseAliases[token] ?? token;
  }

  /// Các tên kho viết tắt và tên đầy đủ tương ứng.
  static const Map<String, String> _warehouseAliases = {
    'HANOI': 'HN',
    'KOHN': 'HN',
    'HCM': 'HCM',
    'HOCHIMINH': 'HCM',
    'KOHCM': 'HCM',
    'BN': 'BN',
    'BAOBANG': 'BN',
    'KOBN': 'BN',
    'HP': 'HP',
    'HAIPHONG': 'HP',
    'KOHP': 'HP',
    'DP': 'DP',
    'DANANG': 'DP',
    'KODP': 'DP',
  };

  /// Kho mà mã quét đang trỏ tới có khớp kho đang thao tác hay không.
  ///
  /// Dùng cho trường hợp tem QR chỉ có mã kho (`LOC:HN`) — không xác định
  /// được ô cụ thể nhưng vẫn kiểm tra được tem có đúng thuộc kho này không.
  static bool matchesWarehouse(String scanned, String? currentWarehouseCode) {
    final target = normalizeWarehouse(scanned);
    if (target == null) return false;

    final current = normalizeWarehouse(currentWarehouseCode ?? '');
    if (current == null) return false;

    return target == current;
  }

  /// So khớp chuỗi quét được với danh sách mã ứng viên của các vị trí.
  ///
  /// Thứ tự ưu tiên:
  /// 1. Khớp tuyệt đối (sau khi chuẩn hoá).
  /// 2. Khớp theo danh sách phần giống hệt nhau.
  /// 3. Khớp theo hậu tố — mã quét có thêm tiền tố kho chưa bỏ hết
  ///    (vd. mã quét `HN.DEMO.K2.T6.VT2` vs mã DB `K2.T6.VT2`).
  ///
  /// So khớp theo từng phần giúp phân biệt được `K12` với `K2` (không nên
  /// khớp bằng hậu tố chuỗi thô).
  static bool matches(String scanned, Iterable<String?> candidates) {
    final target = normalize(scanned);
    if (target.isEmpty) return false;

    final targetSegments = segments(scanned);
    if (targetSegments.isEmpty) return false;

    for (final candidate in candidates) {
      final text = (candidate ?? '').trim();
      if (text.isEmpty) continue;

      if (normalize(text) == target) return true;

      final candidateSegments = segments(text);
      if (candidateSegments.isEmpty) continue;

      if (_sameSegments(candidateSegments, targetSegments)) return true;

      /// Khớp theo hậu tố: mã quét dài hơn mã DB do còn tiền tố kho.
      if (targetSegments.length > candidateSegments.length &&
          _sameSegments(
            candidateSegments,
            targetSegments.sublist(
              targetSegments.length - candidateSegments.length,
            ),
          )) {
        return true;
      }
    }

    return false;
  }

  /// Tìm vị trí khớp tốt nhất trong danh sách vị trí theo mã quét.
  ///
  /// Trả về mã vị trí ứng viên tốt nhất — ưu tiên bản khớp tuyệt đối / đủ
  /// số phần, tránh chọn nhầm mã legacy thiếu cấp (vd. `T3.5` khi có
  /// `K10.T3.VT5`).
  ///
  /// [candidates] là cặp `(mã vị trí, dữ liệu vị trí)` — trả về dữ liệu của
  /// ứng viên tốt nhất, `null` nếu không có ứng viên nào khớp.
  static T? findBest<T>(
    String scanned,
    Iterable<MapEntry<String, T>> candidates,
  ) {
    final target = normalize(scanned);
    if (target.isEmpty) return null;

    final targetSegments = segments(scanned);
    if (targetSegments.isEmpty) return null;

    T? best;
    var bestScore = -1;

    for (final entry in candidates) {
      final text = entry.key.trim();
      if (text.isEmpty) continue;

      var score = 0;
      if (normalize(text) == target) {
        score = 100;
      } else {
        final candidateSegments = segments(text);
        if (candidateSegments.isEmpty) continue;

        if (_sameSegments(candidateSegments, targetSegments)) {
          score = 80 - (targetSegments.length - candidateSegments.length).abs();
        } else if (targetSegments.length > candidateSegments.length &&
            _sameSegments(
              candidateSegments,
              targetSegments.sublist(
                targetSegments.length - candidateSegments.length,
              ),
            )) {
          /// Khớp hậu tố — độ chính xác thấp hơn, đặc biệt khi mã DB thiếu
          /// cấp đầu (vd. `T3.5` thay vì `K10.T3.VT5`).
          score = 50 - (targetSegments.length - candidateSegments.length);
        }
      }

      if (score > bestScore && score > 0) {
        bestScore = score;
        best = entry.value;
      }
    }

    return best;
  }

  /// So khớp 2 danh sách phần có cùng độ dài.
  static bool _sameSegments(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Kiểm tra 1 segment có phải token kho / kho demo / AGV hay không.
  static bool _isWarehouseToken(String segment) {
    final token = segment.replaceAll(RegExp(r'[^A-Z0-9]'), '');
    if (token.isEmpty) return false;
    if (_warehouseTokens.contains(token)) return true;
    return RegExp(r'^W\d+$').hasMatch(token);
  }

  /// Bỏ dấu tiếng Việt trong chuỗi (trường hợp bộ gõ Telex làm hỏng mã).
  ///
  /// Dùng bảng tra cặp ký tự có dấu → ký tự không dấu để không phụ thuộc
  /// độ dài 2 chuỗi song song.
  static String _removeVietnameseDiacritics(String input) {
    const pairs =
        'àa,áa,ảa,ãa,ạa,ằa,ắa,ẳa,ẵa,ặa,ầa,ấa,ẩa,ẫa,ậa,'
        'èe,ée,ẻe,ẽe,ẹe,ềe,ếe,ểe,ễe,ệe,'
        'ìi,íi,ỉi,ĩi,ịi,'
        'òo,óo,ỏo,õo,ọo,ồo,ếo,ổo,ỗo,ộo,ờo,ớo,ởo,ỡo,ợo,'
        'ùu,úu,ủu,ũu,ụu,ừu,ứu,ửu,ữu,ựu,'
        'ỳy,ýy,ỷy,ỹy,ỵy,đd,'
        'ÀA,ÁA,ẢA,ÃA,ẠA,ẰA,ẮA,ẲA,ẴA,ẶA,ẦA,ẤA,ẨA,ẪA,ẬA,'
        'ÈE,ÉE,ẺE,ẼE,ẸE,ỀE,ẾE,ỂE,ỄE,ỆE,'
        'ÌI,ÍI,ỈI,ĨI,ỊI,'
        'ÒO,ÓO,ỎO,ÕO,ỌO,ỒO,ỐO,ỔO,ỖO,ỘO,ỜO,ỚO,ỞO,ỠO,ỢO,'
        'ÙU,ÚU,ỦU,ŨU,ỤU,ỪU,ỨU,ỬU,ỮU,ỰU,'
        'ỲY,ÝY,ỶY,ỸY,ỴY,ĐD';

    final map = <String, String>{};
    for (final pair in pairs.split(',')) {
      map[pair[0]] = pair[1];
    }

    final buffer = StringBuffer();
    for (final rune in input.runes) {
      final char = String.fromCharCode(rune);
      buffer.write(map[char] ?? char);
    }
    return buffer.toString();
  }
}
