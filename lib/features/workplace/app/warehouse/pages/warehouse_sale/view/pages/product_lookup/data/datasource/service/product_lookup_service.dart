import 'package:dio/dio.dart';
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
    // API trả toàn bộ tồn của kho nên nới timeout riêng cho request này.
    return get<BaseData<List<SaleAssignInventory>>>(
      ApiEndPoint.saleWarehouseLocationGetInventoriesForAssign,
      query: {'warehouseID': warehouseId},
      options: Options(
        receiveTimeout: const Duration(seconds: 120),
        sendTimeout: const Duration(seconds: 120),
      ),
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
    List<SaleAssignLocationQuantity>? locationQuantities,
  }) async {
    // Phòng thủ cuối: caller (đặc biệt luồng kiểm kê) có thể truyền
    // productSaleIds rỗng trong khi locationQuantities vẫn mang
    // productSaleID đúng. Server khớp dòng đầu kỳ theo cặp này nên
    // productSaleIDs rỗng khiến LocationQty không lên dù phân bổ đúng.
    // Suy từ locationQuantities khi danh sách truyền vào trống.
    final effectiveProductSaleIds = productSaleIds.isNotEmpty
        ? productSaleIds
        : saleAssignProductSaleIdsFromQuantities(locationQuantities);
    final body = SaleAssignProductLocationsRequest(
      warehouseId: warehouseId,
      inventoryIds: inventoryIds,
      productSaleIds: effectiveProductSaleIds,
      locationIds: locationIds,
      replaceExisting: replaceExisting,
      // Chỉ gửi khi có phân bổ (MD mục 4.6) để tương thích ngược server cũ.
      locationQuantities:
          (locationQuantities != null && locationQuantities.isNotEmpty)
              ? locationQuantities
              : null,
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

  /// Danh sách vị trí hiện tại của 1 sản phẩm (kèm `LocationQty`).
  ///
  /// API: `GET /SaleWarehouseLocation/get-product-locations` (MD mục 4.5).
  ///
  /// Ưu tiên [inventoryId] nếu đã có; chưa có thì truyền
  /// [productSaleId] + [warehouseId] (cả hai đều được gửi khi có giá trị).
  Future<BaseData<List<SaleProductLocation>>> getProductLocations({
    required int warehouseId,
    int? productSaleId,
    int? inventoryId,
  }) async {
    return get<BaseData<List<SaleProductLocation>>>(
      ApiEndPoint.saleWarehouseLocationGetProductLocations,
      query: {
        'warehouseID': warehouseId,
        if (productSaleId != null && productSaleId > 0)
          'productSaleID': productSaleId,
        if (inventoryId != null && inventoryId > 0) 'inventoryID': inventoryId,
      },
      parser: (json) => BaseData<List<SaleProductLocation>>()
        ..data = _extractList(json)
            .whereType<Map<String, dynamic>>()
            .map(SaleProductLocation.fromJson)
            .toList()
        ..status = _extractStatus(json),
    );
  }

  /// Gỡ 1 vị trí khỏi sản phẩm (MD mục 4.7).
  ///
  /// API: `POST /SaleWarehouseLocation/remove-product-location`.
  /// Có `linkID > 0` thì gỡ trực tiếp theo link, không thì theo
  /// `inventoryID`/`productSaleID` + `locationID`.
  Future<BaseData<bool>> removeProductLocation(
    SaleRemoveProductLocationRequest request,
  ) async {
    return post<BaseData<bool>>(
      ApiEndPoint.saleWarehouseLocationRemoveProductLocation,
      body: request.toJson(),
      parser: (json) {
        final result = BaseData<bool>()..status = _extractStatus(json);
        if (json is Map<String, dynamic>) {
          result.message = (json['message'] ?? json['msg']) as String?;
          // `status == 1` = thành công; một số bản cũ trả `data: true`.
          result.data = result.status == 1 || json['data'] == true;
        }
        return result;
      },
    );
  }
}
