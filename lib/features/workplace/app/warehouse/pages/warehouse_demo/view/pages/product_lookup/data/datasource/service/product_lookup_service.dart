import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/network/dio/dio_base_api_service.dart';
import 'package:rtc_erp/base/network/models/base_data.dart';
import 'package:rtc_erp/common/constants.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';

/// Service gọi API tra cứu sản phẩm theo kệ / giá / vị trí trong kho demo.
///
/// Chỉ giao tiếp mạng, không chứa business logic.
@injectable
class ProductLookupService extends DioBaseApiService {
  ProductLookupService(super.dio);

  /// Bóc mảng dữ liệu từ payload `{ "status": 1, "data": [...] }`.
  ///
  /// Server có thể trả mảng trực tiếp hoặc bọc trong `data`.
  static List<dynamic> _extractList(dynamic json) {
    if (json is List) return json;
    if (json is Map<String, dynamic>) {
      final data = json['data'];
      if (data is List) return data;
    }
    return const <dynamic>[];
  }

  /// Bóc `status` từ payload (nếu có).
  static int? _extractStatus(dynamic json) {
    if (json is Map<String, dynamic>) {
      final status = json['status'];
      if (status is num) return status.toInt();
      if (status is bool) return status ? 1 : 0;
    }
    return null;
  }

  /// Lấy danh sách kệ & giá để đồ.
  ///
  /// API: `GET /ProductLocationtechnical/get-rack-shelves`.
  ///
  /// - [warehouseId] id kho (kho demo dùng `1`).
  /// - [warehouseType] loại kho (`1` = kho demo, `2` = kho AGV, `0` = tất cả).
  Future<BaseData<List<ProductLookupRackShelf>>> getRackShelves({
    required int warehouseId,
    required int warehouseType,
  }) async {
    return get<BaseData<List<ProductLookupRackShelf>>>(
      ApiEndPoint.getProductLocationRackShelves,
      query: {'warehouseID': warehouseId, 'warehouseType': warehouseType},
      parser: (json) => BaseData<List<ProductLookupRackShelf>>()
        ..data = _extractList(json)
            .whereType<Map<String, dynamic>>()
            .map(ProductLookupRackShelf.fromJson)
            .toList()
        ..status = _extractStatus(json),
    );
  }

  /// Lấy danh sách toàn bộ vị trí / hộp trong kho.
  ///
  /// API: `GET /ProductLocationtechnical/get-all`.
  Future<BaseData<List<ProductLookupLocation>>> getAllLocations({
    required int warehouseId,
    required int warehouseType,
  }) async {
    return get<BaseData<List<ProductLookupLocation>>>(
      ApiEndPoint.getProductLocationAll,
      query: {'warehouseID': warehouseId, 'warehouseType': warehouseType},
      parser: (json) => BaseData<List<ProductLookupLocation>>()
        ..data = _extractList(json)
            .whereType<Map<String, dynamic>>()
            .map(ProductLookupLocation.fromJson)
            .toList()
        ..status = _extractStatus(json),
    );
  }

  /// Tra cứu sản phẩm theo kệ / giá / vị trí / từ khoá.
  ///
  /// API: `GET /ProductLocationtechnical/search-products-by-location`.
  ///
  /// - [rackId] lọc theo kệ (`0` = tất cả).
  /// - [shelfId] lọc theo giá (`0` = tất cả).
  /// - [productLocationId] lọc theo vị trí (`0` = tất cả).
  /// - [keyword] tìm theo mã / tên SP, serial, part number, mã QR, mã vị trí.
  Future<BaseData<List<ProductLookupItem>>> searchProductsByLocation({
    required int warehouseId,
    required int warehouseType,
    int rackId = 0,
    int shelfId = 0,
    int productLocationId = 0,
    String keyword = '',
  }) async {
    return get<BaseData<List<ProductLookupItem>>>(
      ApiEndPoint.searchProductsByLocation,
      query: {
        'warehouseID': warehouseId,
        'warehouseType': warehouseType,
        'rackID': rackId,
        'shelfID': shelfId,
        'productLocationID': productLocationId,
        'keyword': keyword,
      },
      parser: (json) => BaseData<List<ProductLookupItem>>()
        ..data = _extractList(json)
            .whereType<Map<String, dynamic>>()
            .map(ProductLookupItem.fromJson)
            .toList()
        ..status = _extractStatus(json),
    );
  }

  /// Lấy danh sách mã QR sản phẩm kèm vị trí hiện tại.
  ///
  /// API: `GET /AddQRCode/get-product-and-qrcode`.
  ///
  /// - [warehouseId] id kho (kho demo dùng `1`).
  /// - [filterText] từ khoá lọc (mã QR, mã sản phẩm, tên sản phẩm).
  ///
  /// Response có dạng `{ "data": { "dataList": [...] } }` — server có thể trả
  /// mảng trực tiếp hoặc bọc trong `data` nên cần bóc linh hoạt.
  Future<BaseData<List<ProductLocationQr>>> getProductAndQrCode({
    required int warehouseId,
    String filterText = '',
  }) async {
    return get<BaseData<List<ProductLocationQr>>>(
      ApiEndPoint.getProductAndQrCode,
      query: {'wareHouseID': warehouseId, 'filterText': filterText},
      parser: (json) => BaseData<List<ProductLocationQr>>()
        ..data = _extractQrList(json)
            .whereType<Map<String, dynamic>>()
            .map(ProductLocationQr.fromJson)
            .toList()
        ..status = _extractStatus(json),
    );
  }

  /// Bóc mảng mã QR từ các dạng payload server có thể trả về.
  ///
  /// - Mảng trực tiếp.
  /// - `{ "data": [...] }`.
  /// - `{ "data": { "dataList": [...] } }`.
  static List<dynamic> _extractQrList(dynamic json) {
    if (json is List) return json;
    if (json is Map<String, dynamic>) {
      final data = json['data'];
      if (data is List) return data;
      if (data is Map<String, dynamic>) {
        final list = data['dataList'];
        if (list is List) return list;
      }
    }
    return const <dynamic>[];
  }
}
