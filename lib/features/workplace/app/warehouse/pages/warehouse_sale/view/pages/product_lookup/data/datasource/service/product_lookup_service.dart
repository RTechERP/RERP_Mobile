import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/network/dio/dio_base_api_service.dart';
import 'package:rtc_erp/base/network/models/base_data.dart';
import 'package:rtc_erp/common/constants.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';

/// Service gọi API tra cứu sản phẩm theo sơ đồ vị trí kho sale.
///
/// Chỉ giao tiếp mạng, không chứa business logic.
@injectable
class ProductLookupSaleService extends DioBaseApiService {
  ProductLookupSaleService(super.dio);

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

  /// Lấy sơ đồ vị trí kho sale (danh sách node phẳng).
  ///
  /// API: `GET /SaleWarehouseLocation/get-all`.
  ///
  /// - [warehouseId] id kho.
  /// - [productGroupId] lọc theo nhóm sản phẩm (`0` = tất cả).
  /// - [zoneName] lọc theo khu vực (rỗng = tất cả).
  /// - [keyword] tìm theo mã / tên vị trí (rỗng = tất cả).
  Future<BaseData<List<SaleLocationNode>>> getLocations({
    required int warehouseId,
    int productGroupId = 0,
    String zoneName = '',
    String keyword = '',
  }) async {
    return get<BaseData<List<SaleLocationNode>>>(
      ApiEndPoint.saleWarehouseLocationGetAll,
      query: {
        'warehouseID': warehouseId,
        'productGroupID': productGroupId,
        'zoneName': zoneName,
        'keyword': keyword,
      },
      parser: (json) => BaseData<List<SaleLocationNode>>()
        ..data = _extractList(json)
            .whereType<Map<String, dynamic>>()
            .map(SaleLocationNode.fromJson)
            .toList()
        ..status = _extractStatus(json),
    );
  }

  /// Tra cứu sản phẩm theo vị trí / nhóm sản phẩm / từ khoá.
  ///
  /// API: `GET /SaleWarehouseLocation/search-products`.
  ///
  /// Các tham số [zoneName], [rackName], [aisleName], [floorName], [rowName]
  /// để trống nghĩa là không lọc ở cấp đó. [locationId] = `0` là tất cả vị trí.
  /// [includeUnassigned] = true → lấy cả sản phẩm chưa gán vị trí.
  Future<BaseData<List<SaleProduct>>> searchProducts({
    required int warehouseId,
    int productGroupId = 0,
    String zoneName = '',
    String rackName = '',
    String aisleName = '',
    String floorName = '',
    String rowName = '',
    int locationId = 0,
    String keyword = '',
    bool includeUnassigned = false,
  }) async {
    return get<BaseData<List<SaleProduct>>>(
      ApiEndPoint.saleWarehouseLocationSearchProducts,
      query: {
        'warehouseID': warehouseId,
        'productGroupID': productGroupId,
        'zoneName': zoneName,
        'rackName': rackName,
        'aisleName': aisleName,
        'floorName': floorName,
        'rowName': rowName,
        'locationID': locationId,
        'keyword': keyword,
        'includeUnassigned': includeUnassigned,
      },
      parser: (json) => BaseData<List<SaleProduct>>()
        ..data = _extractList(json)
            .whereType<Map<String, dynamic>>()
            .map(SaleProduct.fromJson)
            .toList()
        ..status = _extractStatus(json),
    );
  }
}
