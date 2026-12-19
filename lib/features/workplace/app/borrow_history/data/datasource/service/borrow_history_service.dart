import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/network/dio/dio_base_api_service.dart';
import 'package:rtc_erp/base/network/models/base_data.dart';
import 'package:rtc_erp/common/constants.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_history_model.dart';
import 'package:rtc_erp/features/workplace/app/borrow_history/data/datasource/models/borrow_return_qr_model.dart';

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
  ///   (`1` = đang mượn, `1,4` = đang mượn + đăng ký trả).
  /// - [dateStart] / [dateEnd] theo định dạng `yyyy-MM-dd HH:mm:ss`.
  Future<BaseData<List<BorrowHistoryItem>>> getBorrowHistory({
    required int userId,
    required String dateStart,
    required String dateEnd,
    String keyWords = '',
    int warehouseId = 0,
    String status = '1',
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

  /// Lấy danh sách sản phẩm trả theo các id phiếu mượn đã chọn.
  ///
  /// API: `POST /HistoryProductRTC/get-return-items-by-history-ids`.
  ///
  /// - [historyIds] danh sách id phiếu mượn (`HistoryProductRTCID`).
  /// - [warehouseId] id kho (1 = kho HN).
  Future<BaseData<List<BorrowReturnItem>>> getReturnItemsByHistoryIds({
    required List<int> historyIds,
    required int warehouseId,
  }) async {
    return post<BaseData<List<BorrowReturnItem>>>(
      ApiEndPoint.getReturnItemsByHistoryIds,
      body: historyIds,
      query: {'warehouseId': warehouseId},
      parser: (json) => BaseData<List<BorrowReturnItem>>()
        ..data = _extractList(json)
            .whereType<Map<String, dynamic>>()
            .map(BorrowReturnItem.fromJson)
            .toList()
        ..status = _extractStatus(json),
    );
  }

  /// Đối chiếu mã vị trí quét với vị trí quy định của phiếu.
  ///
  /// API: `GET /HistoryProductRTC/verify-return-location`.
  ///
  /// - [historyId] id lịch sử mượn (phiếu).
  /// - [productRtcQrCodeId] id mã QR sản phẩm.
  /// - [productRtcId] id sản phẩm RTC.
  /// - [scannedLocationCode] mã vị trí đã quét (mã trong DB, không có prefix
  ///   `LOC:`).
  /// - [warehouseId] id kho (1 = kho HN).
  Future<BaseData<BorrowReturnLocationVerify>> verifyReturnLocation({
    required int historyId,
    required int productRtcQrCodeId,
    required int productRtcId,
    required String scannedLocationCode,
    required int warehouseId,
  }) async {
    return get<BaseData<BorrowReturnLocationVerify>>(
      ApiEndPoint.verifyReturnLocation,
      query: {
        'historyId': historyId,
        'productRTCQRCodeId': productRtcQrCodeId,
        'productRTCId': productRtcId,
        'scannedLocationCode': scannedLocationCode,
        'warehouseId': warehouseId,
      },
      parser: (json) {
        final data = json is Map<String, dynamic> ? json['data'] : null;
        return BaseData<BorrowReturnLocationVerify>()
          ..data = data is Map<String, dynamic>
              ? BorrowReturnLocationVerify.fromJson(data)
              : const BorrowReturnLocationVerify()
          ..status = _extractStatus(json);
      },
    );
  }

  /// Đăng ký trả sản phẩm có QR — `POST /HistoryProductRTC/save-data-product-qr`.
  ///
  /// Gửi 1 mảng payload, mỗi phần tử là 1 sản phẩm đã quét đủ mã QR sản
  /// phẩm + mã QR vị trí.
  Future<BaseData<void>> saveDataProductQr({
    required List<BorrowReturnQrPayload> payload,
  }) async {
    return post<BaseData<void>>(
      ApiEndPoint.saveDataProductQr,
      body: payload.map((item) => item.toJson()).toList(),
      parser: (json) {
        final status = json is Map<String, dynamic> ? json['status'] : null;
        final message = json is Map<String, dynamic> ? json['message'] : null;
        return BaseData<void>()
          ..status = status is num ? status.toInt() : null
          ..message = message?.toString();
      },
    );
  }

  /// Lấy danh sách toàn bộ vị trí trong kho.
  ///
  /// API: `GET /ProductLocationtechnical/get-all`.
  ///
  /// - [warehouseId] id kho (1 = kho HN).
  Future<BaseData<List<BorrowReturnLocation>>> getReturnLocations({
    required int warehouseId,
  }) async {
    return get<BaseData<List<BorrowReturnLocation>>>(
      ApiEndPoint.getProductLocationAll,
      query: {'warehouseID': warehouseId},
      parser: (json) => BaseData<List<BorrowReturnLocation>>()
        ..data = _extractList(json)
            .whereType<Map<String, dynamic>>()
            .map(BorrowReturnLocation.fromJson)
            .toList()
        ..status = _extractStatus(json),
    );
  }

  /// Đăng ký trả sản phẩm — `POST /borrow/return-productrtc`.
  ///
  /// - [historyId] id lịch sử mượn cần đăng ký trả.
  /// - [isAdmin] quyền quản lý (cá nhân = false).
  /// - [modulaLocationDetailId] id ô Modula đã xác nhận (0 = không có).
  /// - [forceReturnWithoutLocation] trả không cần quét QR vị trí.
  Future<BaseData<int>> returnProduct({
    required int historyId,
    bool isAdmin = false,
    int modulaLocationDetailId = 0,
    bool forceReturnWithoutLocation = false,
  }) async {
    return post<BaseData<int>>(
      ApiEndPoint.returnBorrowProductRtc,
      body: {
        'HistoryId': historyId,
        'IsAdmin': isAdmin,
        'ModulaLocationDetailID': modulaLocationDetailId,
        'ForceReturnWithoutLocation': forceReturnWithoutLocation,
      },
      parser: (json) {
        final data = json is Map<String, dynamic> ? json['data'] : null;
        final id = data is Map<String, dynamic>
            ? (data['id'] as num?)?.toInt()
            : (data as num?)?.toInt();
        return BaseData<int>()
          ..data = id
          ..status = _extractStatus(json);
      },
    );
  }

  /// Lấy `status` từ payload nếu có.
  static int? _extractStatus(dynamic json) {
    if (json is Map<String, dynamic>) {
      final status = json['status'];
      if (status is num) return status.toInt();
      if (status is bool) return status ? 1 : 0;
    }
    return null;
  }
}
