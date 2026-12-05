import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/network/dio/dio_base_api_service.dart';
import 'package:rtc_erp/base/network/models/base_data.dart';
import 'package:rtc_erp/common/constants.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_history_model.dart';

/// Service gọi API lịch sử mượn sản phẩm của người dùng.
///
/// Chỉ giao tiếp mạng, không chứa business logic.
@injectable
class BorrowHistoryService extends DioBaseApiService {
  BorrowHistoryService(super.dio);

  /// Bóc mảng dữ liệu từ payload server có thể trả về.
  ///
  /// Server trả 1 trong 3 dạng: mảng trực tiếp, `{ "data": [...] }`, hoặc
  /// object phân trang `{ "TotalPage": n, "data": [...] }`.
  static List<dynamic> _extractList(dynamic json) {
    if (json is List) return json;
    if (json is Map<String, dynamic>) {
      final data = json['data'];
      if (data is List) return data;
      if (data is Map<String, dynamic>) {
        final inner = data['data'];
        if (inner is List) return inner;
      }
      /// Payload là 1 bản ghi đơn lẻ.
      if (json.containsKey('ProductCode') || json.containsKey('ProductRTCID')) {
        return [json];
      }
    }
    return const <dynamic>[];
  }

  /// Lấy danh sách phiếu mượn / trả sản phẩm.
  ///
  /// API: `GET /borrow/get-product-history`.
  ///
  /// - [userId] id người dùng đang đăng nhập (lọc lịch sử của chính mình).
  /// - [status] danh sách trạng thái phiếu cần lấy, phân cách bằng dấu phẩy
  ///   (`1,4` = đang mượn + đăng ký trả).
  /// - [dateStart] / [dateEnd] theo định dạng `yyyy-MM-dd HH:mm:ss`.
  Future<BaseData<List<BorrowHistoryItem>>> getBorrowHistory({
    required int userId,
    required String dateStart,
    required String dateEnd,
    String keyWords = '',
    int warehouseId = 0,
    String status = '1,4',
    int isDeleted = 0,
    int warehouseType = 0,
    int page = 1,
    int size = 9999999,
  }) async {
    return get<BaseData<List<BorrowHistoryItem>>>(
      ApiEndPoint.getBorrowProductHistory,
      query: {
        'keyWords': keyWords,
        'dateStart': dateStart,
        'dateEnd': dateEnd,
        'warehouseID': warehouseId,
        'userID': userId,
        'status': status,
        'isDeleted': isDeleted,
        'warehouseType': warehouseType,
        'page': page,
        'size': size,
      },
      parser: (json) => BaseData<List<BorrowHistoryItem>>()
        ..data = _extractList(json)
            .whereType<Map<String, dynamic>>()
            .map(BorrowHistoryItem.fromJson)
            .toList(),
    );
  }
}
