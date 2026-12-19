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
        ..data = _extractList(
          json,
        ).whereType<Map<String, dynamic>>().map(SaleProduct.fromJson).toList()
        ..status = _extractStatus(json),
    );
  }

  /// Lấy danh sách sản phẩm tồn của kho để chọn khi chuyển đổi vị trí.
  ///
  /// API: `GET /SaleWarehouseLocation/get-inventories-for-assign`.
  ///
  /// - [warehouseId] id kho (lấy theo khu vực đã chọn từ menu).
  Future<BaseData<List<SaleAssignInventory>>> getInventoriesForAssign({
    required int warehouseId,
  }) async {
    return get<BaseData<List<SaleAssignInventory>>>(
      ApiEndPoint.saleWarehouseLocationGetInventoriesForAssign,
      query: {'warehouseID': warehouseId},
      parser: (json) => BaseData<List<SaleAssignInventory>>()
        ..data = _extractList(json)
            .whereType<Map<String, dynamic>>()
            .map(SaleAssignInventory.fromJson)
            .toList()
        ..status = _extractStatus(json),
    );
  }

  /// Gán sản phẩm tồn sang vị trí mới.
  ///
  /// API: `POST /SaleWarehouseLocation/assign-product-locations`.
  ///
  /// - [warehouseId] id kho.
  /// - [inventoryIds] id các bản ghi tồn cần chuyển.
  /// - [locationIds] id các vị trí đích.
  /// - [productSaleIds] id sản phẩm sale tương ứng các dòng tồn đang chọn.
  /// - [replaceExisting] thay thế vị trí hiện tại hay chỉ thêm vào (mặc định
  ///   thay thế).
  Future<BaseData<SaleAssignResult>> assignProductLocations({
    required int warehouseId,
    required List<int> inventoryIds,
    required List<int> locationIds,
    List<int> productSaleIds = const [],
    bool replaceExisting = true,
  }) async {
    final body = SaleAssignProductLocationsRequest(
      warehouseId: warehouseId,
      inventoryIds: inventoryIds,
      productSaleIds: productSaleIds,
      locationIds: locationIds,
      replaceExisting: replaceExisting,
    );

    return post<BaseData<SaleAssignResult>>(
      ApiEndPoint.saleWarehouseLocationAssignProductLocations,
      body: body.toJson(),
      parser: (json) {
        final data = json is Map<String, dynamic> ? json['data'] : null;
        final result = BaseData<SaleAssignResult>()
          ..status = _extractStatus(json);
        if (json is Map<String, dynamic>) {
          result.message = (json['message'] ?? json['msg']) as String?;
        }
        if (data is Map<String, dynamic>) {
          result.data = SaleAssignResult.fromJson(data);
        }
        return result;
      },
    );
  }
}
