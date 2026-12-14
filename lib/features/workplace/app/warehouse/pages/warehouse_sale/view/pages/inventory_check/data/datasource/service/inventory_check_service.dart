import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/network/dio/dio_base_api_service.dart';
import 'package:rtc_erp/base/network/models/base_data.dart';
import 'package:rtc_erp/common/constants.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/models/inventory_check_model.dart';

/// Service gọi API kiểm kê kho (WarehouseInventoryCountSale).
/// Chỉ giao tiếp mạng, không chứa business logic.
@injectable
class InventoryCheckSaleService extends DioBaseApiService {
  InventoryCheckSaleService(super.dio);

  /// Bọc payload đã parse vào [BaseData].
  ///
  /// API kiểm kê trả 2 kiểu: payload trực tiếp (mảng / object) hoặc bọc
  /// trong `{ "data": ..., "message": ... }` → hàm này nhận cả 2.
  static BaseData<T> _wrap<T>(dynamic json, T Function(dynamic data) parse) {
    if (json is Map<String, dynamic>) {
      final raw = json['data'];
      final payload = raw ?? json;
      final status = json['status'];
      return BaseData<T>()
        ..data = parse(payload)
        ..status = status is num ? status.toInt() : null
        ..message = json['message'] as String?;
    }
    return BaseData<T>()..data = parse(json);
  }

  /// Bóc mảng dữ liệu — server có thể trả mảng trực tiếp hoặc bọc trong
  /// `{ "data": [...] }`.
  static List<dynamic> _extractList(dynamic json) {
    if (json is List) return json;
    if (json is Map<String, dynamic>) {
      final data = json['data'];
      if (data is List) return data;
    }
    return const <dynamic>[];
  }

  /// Lấy danh sách nhân viên được giao kiểm kê —
  /// `GET /WarehouseInventoryCountSale/get-employees`.
  Future<BaseData<List<InventoryCheckSaleEmployee>>> getEmployees() async {
    return get<BaseData<List<InventoryCheckSaleEmployee>>>(
      ApiEndPoint.getInventoryCountSaleEmployees,
      parser: (json) => _wrap(
        json,
        (data) => _extractList(data)
            .map(
              (e) => InventoryCheckSaleEmployee.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
    );
  }

  /// Lấy danh sách kho dùng cho đợt kiểm kê —
  /// `GET /WarehouseInventoryCountSale/get-warehouses`.
  Future<BaseData<List<InventoryCheckSaleWarehouse>>> getWarehouses() async {
    return get<BaseData<List<InventoryCheckSaleWarehouse>>>(
      ApiEndPoint.getInventoryCountSaleWarehouses,
      parser: (json) => _wrap(
        json,
        (data) => _extractList(data)
            .map(
              (e) => InventoryCheckSaleWarehouse.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
    );
  }

  /// Lấy danh sách đợt kiểm kê theo khoảng ngày —
  /// `GET /WarehouseInventoryCountSale/get-all?dateStart=&dateEnd=`.
  ///
  /// [dateStart] / [dateEnd] theo định dạng `yyyy-MM-dd`.
  Future<BaseData<List<InventoryCountSaleItem>>> getInventoryCountSales({
    required String dateStart,
    required String dateEnd,
  }) async {
    return get<BaseData<List<InventoryCountSaleItem>>>(
      ApiEndPoint.getInventoryCountSales,
      query: {'dateStart': dateStart, 'dateEnd': dateEnd},
      parser: (json) => _wrap(
        json,
        (data) => _extractList(data)
            .map(
              (e) => InventoryCountSaleItem.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
    );
  }

  /// Sinh mã đợt kiểm kê theo ngày —
  /// `GET /WarehouseInventoryCountSale/generate-code?date=yyyy-MM-dd`.
  ///
  /// Server trả `data` là mã đợt (vd. `KiemKe_20261106_01`).
  Future<BaseData<String>> generateCode({required String date}) async {
    return get<BaseData<String>>(
      ApiEndPoint.generateInventoryCountSaleCode,
      query: {'date': date},
      parser: (json) => _wrap(json, (data) => (data as String?) ?? ''),
    );
  }

  /// Tạo mới đợt kiểm kê — `POST /WarehouseInventoryCountSale/save-data`.
  ///
  /// Server trả `data` là thông tin đợt kiểm kê vừa tạo.
  Future<BaseData<InventoryCountSaleSaveResult>> saveInventoryCountSale({
    required InventoryCountSaleSavePayload payload,
  }) async {
    return post<BaseData<InventoryCountSaleSaveResult>>(
      ApiEndPoint.saveInventoryCountSale,
      body: payload.toJson(),
      parser: (json) => _wrap(
        json,
        (data) =>
            InventoryCountSaleSaveResult.fromJson(data as Map<String, dynamic>),
      ),
    );
  }

  /// Lấy chi tiết một đợt kiểm kê —
  /// `GET /WarehouseInventoryCountSale/get-by-id?id=X`.
  ///
  /// Dùng để fill sẵn form ở màn chỉnh sửa đợt kiểm kê.
  Future<BaseData<InventoryCountSaleDetail>> getInventoryCountSaleById({
    required int id,
  }) async {
    return get<BaseData<InventoryCountSaleDetail>>(
      ApiEndPoint.getInventoryCountSaleById,
      query: {'id': id},
      parser: (json) => _wrap(
        json,
        (data) =>
            InventoryCountSaleDetail.fromJson(data as Map<String, dynamic>),
      ),
    );
  }

  /// Xoá một đợt kiểm kê — `POST /WarehouseInventoryCountSale/delete?id=X`.
  ///
  /// Server trả `data` là `true` khi xoá thành công.
  Future<BaseData<bool>> deleteInventoryCountSale({required int id}) async {
    return post<BaseData<bool>>(
      ApiEndPoint.deleteInventoryCountSale,
      query: {'id': id},
      parser: (json) => _wrap(json, (data) => data == true),
    );
  }

  /// Lấy phiếu kiểm kê kèm danh sách sản phẩm đã kiểm kê —
  /// `GET /WarehouseInventoryCountSale/get-inventory-sheet?countId=X`.
  Future<BaseData<InventoryCountSaleSheet>> getInventoryCountSaleSheet({
    required int countId,
  }) async {
    return get<BaseData<InventoryCountSaleSheet>>(
      ApiEndPoint.getInventoryCountSaleSheet,
      query: {'countId': countId},
      parser: (json) => _wrap(
        json,
        (data) =>
            InventoryCountSaleSheet.fromJson(data as Map<String, dynamic>),
      ),
    );
  }

  /// Lấy tiến độ kiểm kê theo vị trí kho & vị trí Modula —
  /// `GET /WarehouseInventoryCountSale/get-location-progress-mobile`.
  ///
  /// - [countId] bắt buộc (> 0).
  /// - [warehouseId] = 0 → server tự lấy theo đợt kiểm kê.
  /// - [modulaLocationId] = -1 → lấy tất cả tủ Modula + dòng "Chưa có vị trí";
  ///   0 → chỉ dòng "Chưa có vị trí"; > 0 → lọc 1 tủ.
  /// - [keyword] tìm theo tên/mã trên danh sách Modula và "Chưa có vị trí".
  Future<BaseData<InventoryLocationSaleProgress>> getLocationProgressMobile({
    required int countId,
    int warehouseId = 0,
    int modulaLocationId = -1,
    String? keyword,
  }) async {
    return get<BaseData<InventoryLocationSaleProgress>>(
      ApiEndPoint.getInventoryLocationSaleProgressMobile,
      query: {
        'countId': countId,
        'warehouseId': warehouseId,
        'modulaLocationId': modulaLocationId,
        if (keyword != null && keyword.isNotEmpty) 'keyword': keyword,
      },
      parser: (json) => _wrap(
        json,
        (data) => InventoryLocationSaleProgress.fromJson(
          data as Map<String, dynamic>,
        ),
      ),
    );
  }

  /// Lấy bảng sản phẩm kiểm kê cho mobile —
  /// `GET /WarehouseInventoryCountSale/get-inventory-sheet-mobile`.
  ///
  /// Bộ lọc vị trí dùng chung quy ước:
  /// - `-1` (hoặc không truyền) → lấy tất cả.
  /// - `0` → chỉ lấy sản phẩm chưa có vị trí tương ứng.
  /// - `> 0` → chỉ lấy sản phẩm thuộc đúng vị trí đó.
  ///
  /// Các tham số lọc ghép theo AND.
  Future<BaseData<InventoryCountSaleSheet>> getInventorySheetMobile({
    required int countId,
    String? keyword,
    int? productGroupId,
    int productLocationId = -1,
    int modulaLocationId = -1,
    int modulaLocationDetailId = -1,
  }) async {
    return get<BaseData<InventoryCountSaleSheet>>(
      ApiEndPoint.getInventorySheetSaleMobile,
      query: {
        'countId': countId,
        if (keyword != null && keyword.isNotEmpty) 'keyword': keyword,
        if (productGroupId != null && productGroupId > 0)
          'productGroupId': productGroupId,
        'productLocationId': productLocationId,
        'modulaLocationId': modulaLocationId,
        'modulaLocationDetailId': modulaLocationDetailId,
      },
      parser: (json) => _wrap(
        json,
        (data) =>
            InventoryCountSaleSheet.fromJson(data as Map<String, dynamic>),
      ),
    );
  }

  /// Lấy nhóm sản phẩm RTC trong kho —
  /// `GET /ProductRTC/product-group-rtc-new?warehouseId=&isDeleted=&isVisible=&warehouseType=`.
  ///
  /// Server bọc payload 2 tầng: `{ "data": { "data": [...] } }`.
  Future<BaseData<List<InventoryProductGroupRtcSale>>> getProductGroupRtcNew({
    required int warehouseId,
    required int warehouseType,
    bool isDeleted = false,
    bool isVisible = false,
  }) async {
    return get<BaseData<List<InventoryProductGroupRtcSale>>>(
      ApiEndPoint.getProductGroupRtcNew,
      query: {
        'warehouseId': warehouseId,
        'isDeleted': isDeleted,
        'isVisible': isVisible,
        'warehouseType': warehouseType,
      },
      parser: (json) => _wrap(
        json,
        (data) => _extractList(data)
            .map(
              (e) => InventoryProductGroupRtcSale.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
    );
  }

  /// Lưu kết quả kiểm kê thực tế cho các dòng sản phẩm —
  /// `POST /WarehouseInventoryCountSale/save-count-details`.
  ///
  /// [changedItems] là danh sách dòng chi tiết cần cập nhật, mỗi dòng gồm
  /// `ID`, `ProductRTCID`, `QuantityActual`, `Note`.
  ///
  /// Server trả `data` là danh sách dòng chi tiết vừa được cập nhật.
  Future<BaseData<bool>> saveCountDetails({
    required int countId,
    required List<Map<String, dynamic>> changedItems,
  }) async {
    return post<BaseData<bool>>(
      ApiEndPoint.saveInventoryCountSaleDetails,
      body: {
        'WarehouseInventoryCountID': countId,
        'ChangedItems': changedItems,
      },
      parser: (json) => _wrap(json, (data) => data != null),
    );
  }

  /// Xác nhận hoàn thành / mở lại một đợt kiểm kê —
  /// `POST /WarehouseInventoryCountSale/confirm-complete?id=X&isComplete=true`.
  ///
  /// [isComplete] = `true` → hoàn thành (cache số lượng tồn kho & mượn),
  /// `false` → mở lại (tính động theo dữ liệu kho hiện thời).
  ///
  /// Server trả `data` là thông tin đợt kiểm kê sau khi cập nhật.
  Future<BaseData<InventoryCountSaleDetail>> confirmComplete({
    required int id,
    required bool isComplete,
  }) async {
    return post<BaseData<InventoryCountSaleDetail>>(
      ApiEndPoint.confirmCompleteInventoryCountSale,
      query: {'id': id, 'isComplete': isComplete},
      body: const <String, dynamic>{},
      parser: (json) => _wrap(
        json,
        (data) =>
            InventoryCountSaleDetail.fromJson(data as Map<String, dynamic>),
      ),
    );
  }
}
