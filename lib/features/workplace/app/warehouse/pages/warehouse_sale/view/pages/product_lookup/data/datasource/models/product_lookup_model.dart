import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_lookup_model.freezed.dart';
part 'product_lookup_model.g.dart';

/// Một node trong sơ đồ vị trí kho sale.
///
/// Trả về từ API `GET /SaleWarehouseLocation/get-all`.
///
/// Mỗi node là một cấp trong cây: khu vực → kệ / dãy → tầng → hàng / pallet
/// → vị trí (bin). Quan hệ cha - con xác định theo [parentId] (`0` = gốc).
/// Các trường tên cấp ([zoneName], [rackName], [aisleName], [floorName],
/// [rowName], [binName]) chỉ có giá trị ở những cấp mà node đó đi qua.
@freezed
class SaleLocationNode with _$SaleLocationNode {
  const factory SaleLocationNode({
    /// Id node vị trí.
    @JsonKey(name: 'ID') int? id,

    /// Id node cha (`0` = node gốc).
    @JsonKey(name: 'ParentID') int? parentId,

    /// Loại cấp của node (`"ROW"`, `"BIN"`...).
    @JsonKey(name: 'LevelType') String? levelType,

    /// Id kho.
    @JsonKey(name: 'WarehouseID') int? warehouseId,

    /// Id nhóm sản phẩm gắn với vị trí (`0` = không gắn nhóm).
    @JsonKey(name: 'ProductGroupID') int? productGroupId,

    /// Mã nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupCode') String? productGroupCode,

    /// Tên nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupName') String? productGroupName,

    /// Tên khu vực.
    @JsonKey(name: 'ZoneName') String? zoneName,

    /// Tên kệ.
    @JsonKey(name: 'RackName') String? rackName,

    /// Tên dãy.
    @JsonKey(name: 'AisleName') String? aisleName,

    /// Tên tầng.
    @JsonKey(name: 'FloorName') String? floorName,

    /// Tên hàng / pallet.
    @JsonKey(name: 'RowName') String? rowName,

    /// Tên vị trí (bin).
    @JsonKey(name: 'BinName') String? binName,

    /// Mã vị trí đầy đủ (vd. `HN.BQMS.PALLET-1`).
    @JsonKey(name: 'LocationCode') String? locationCode,

    /// Tên vị trí ngắn.
    @JsonKey(name: 'LocationName') String? locationName,

    /// Đường dẫn phân cấp dạng text (vd. `BQMS > Pallet 1`).
    @JsonKey(name: 'FullPathText') String? fullPathText,

    /// Thứ tự hiển thị.
    @JsonKey(name: 'STT') int? stt,

    /// Node này có gán được sản phẩm hay không.
    @JsonKey(name: 'IsAssignable') bool? isAssignable,

    /// Ghi chú.
    @JsonKey(name: 'Note') String? note,

    /// Người tạo.
    @JsonKey(name: 'CreatedBy') String? createdBy,

    /// Ngày tạo.
    @JsonKey(name: 'CreatedDate') DateTime? createdDate,

    /// Người cập nhật.
    @JsonKey(name: 'UpdatedBy') String? updatedBy,

    /// Ngày cập nhật.
    @JsonKey(name: 'UpdatedDate') DateTime? updatedDate,

    /// Đã bị xoá hay chưa (server có thể trả `true` hoặc `1`).
    @JsonKey(name: 'IsDeleted') Object? isDeleted,

    /// Số sản phẩm đang nằm tại node này.
    @JsonKey(name: 'ProductCount') int? productCount,
  }) = _SaleLocationNode;

  factory SaleLocationNode.fromJson(Map<String, dynamic> json) =>
      _$SaleLocationNodeFromJson(json);
}

/// Loại cấp vị trí kho sale tương ứng tham số lọc của API `search-products`.
enum SaleLocationLevelKind { zone, rack, aisle, floor, row, bin }

/// Bộ lọc tồn kho cho màn chuyển đổi vị trí (lọc cục bộ trên danh sách đã tải).
enum SaleAssignStockFilter {
  /// Mọi sản phẩm (có tồn và không tồn).
  all,

  /// Chỉ sản phẩm có tồn (`TotalQuantityLast > 0`).
  inStock,

  /// Chỉ sản phẩm không tồn (`TotalQuantityLast <= 0`).
  outOfStock,
}

/// Mã quét có khớp 1 dòng sản phẩm tồn để chuyển đổi vị trí hay không.
///
/// So khớp chính xác (không phân biệt hoa/thường) với `ProductNewCode`
/// trước — đây là mã in trên tem QR — sau đó mới tới `ProductCode` vì tem
/// thực tế có thể in một trong hai mã (cùng quy tắc với kiểm kê kho Sale).
bool saleAssignInventoryMatchesCode(SaleAssignInventory item, String code) {
  final target = code.trim().toLowerCase();
  if (target.isEmpty) return false;
  bool equals(String? value) => (value ?? '').trim().toLowerCase() == target;
  return equals(item.productNewCode) || equals(item.productCode);
}

/// Tổng phân bổ có khớp số tồn hay không (chịu sai số số thực).
bool saleAssignAllocationMatches(double allocated, double total) =>
    (allocated - total).abs() < 0.000001;

/// Một cấp của vị trí kho sale kèm loại tham số lọc tương ứng.
class SaleLocationLevel {
  const SaleLocationLevel({required this.kind, required this.value});

  /// Loại cấp (khu vực / kệ / dãy / tầng / hàng / vị trí).
  final SaleLocationLevelKind kind;

  /// Tên hiển thị của cấp.
  final String value;
}

/// Một cấp trong cây sơ đồ vị trí đã dựng sẵn.
///
/// Cây được dựng từ các cấp của [SaleLocationNode.pathParts]
/// (`DỰ ÁN > Dãy 1 > Tầng 1 > Kệ A1 > A1.1`), không dựa vào `ParentID` — vì
/// API trả danh sách phẳng và `ParentID` không phản ánh đúng cấu trúc cấp.
class SaleLocationTreeItem {
  const SaleLocationTreeItem({
    required this.key,
    required this.label,
    required this.depth,
    required this.pathParts,
    this.levels = const [],
    this.locationId,
    this.productCount,
    this.children = const [],
  });

  /// Khoá định danh duy nhất của cấp = đường dẫn đầy đủ của cấp đó.
  final String key;

  /// Tên hiển thị của cấp (`Kho DỰ ÁN`, `Dãy 1`, `A1.1`...).
  final String label;

  /// Cấp thụt lề (0 = gốc).
  final int depth;

  /// Các cấp đường dẫn từ gốc tới node này (`DỰ ÁN`, `Dãy 1`, ...).
  final List<String> pathParts;

  /// Các cấp kèm loại tham số lọc (`zoneName`, `rowName`...) của node này.
  final List<SaleLocationLevel> levels;

  /// Id vị trí của node lá (null với các cấp cha).
  final int? locationId;

  /// Số sản phẩm đang nằm tại vị trí này — giữ nguyên `ProductCount` do API
  /// trả về (null khi API không trả), cộng dồn nếu nhiều bản ghi trùng đường
  /// dẫn.
  final int? productCount;

  /// Các cấp con.
  final List<SaleLocationTreeItem> children;

  /// Node có nhánh con hay không.
  bool get hasChildren => children.isNotEmpty;

  /// Node có phải vị trí lá (chứa sản phẩm) hay không.
  bool get isLeaf => locationId != null;

  /// Giá trị tên của cấp loại [kind] trong đường dẫn của node ('' nếu không có).
  String levelValue(SaleLocationLevelKind kind) {
    for (final level in levels) {
      if (level.kind == kind) return level.value;
    }
    return '';
  }

  /// Tạo bản sao với giá trị mới.
  SaleLocationTreeItem copyWith({
    List<SaleLocationTreeItem>? children,
    int? locationId,
  }) {
    return SaleLocationTreeItem(
      key: key,
      label: label,
      depth: depth,
      pathParts: pathParts,
      levels: levels,
      locationId: locationId ?? this.locationId,
      productCount: productCount,
      children: children ?? this.children,
    );
  }
}

/// Bổ sung thông tin hiển thị cho node vị trí.
extension SaleLocationNodeX on SaleLocationNode {
  /// Node đã bị xoá hay chưa.
  bool get deleted => isDeleted == true || isDeleted == 1;

  /// Tên cấp sâu nhất mà node có dữ liệu.
  ///
  /// Ưu tiên từ chi tiết nhất tới tổng quát nhất:
  /// vị trí → hàng → tầng → dãy → kệ → khu vực → tên vị trí → mã vị trí.
  String get nodeName {
    for (final value in [
      binName,
      rowName,
      floorName,
      aisleName,
      rackName,
      zoneName,
    ]) {
      final text = (value ?? '').trim();
      if (text.isNotEmpty) return text;
    }

    final name = (locationName ?? '').trim();
    if (name.isNotEmpty) return name;

    final code = (locationCode ?? '').trim();
    return code.isEmpty ? '--' : code;
  }

  /// Nhãn cấp của node theo cấu trúc đường dẫn (Kho / Dãy / Tầng / Kệ / Vị trí).
  String get levelLabel {
    if ((binName ?? '').trim().isNotEmpty) return 'Vị trí';
    if ((rowName ?? '').trim().isNotEmpty) return 'Kệ';
    if ((floorName ?? '').trim().isNotEmpty) return 'Tầng';
    if ((aisleName ?? '').trim().isNotEmpty) return 'Dãy';
    if ((rackName ?? '').trim().isNotEmpty) return 'Kệ';
    if ((zoneName ?? '').trim().isNotEmpty) return 'Kho';

    final type = (levelType ?? '').trim();
    return type.isEmpty ? 'Vị trí' : type.toUpperCase();
  }

  /// Các cấp của đường dẫn vị trí (khu vực → ... → vị trí).
  ///
  /// Ưu tiên [fullPathText] do API trả sẵn; không có thì ghép từ các trường
  /// tên cấp.
  List<String> get pathParts {
    final path = (fullPathText ?? '').trim();
    if (path.isNotEmpty) {
      final parts = path
          .split('>')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList(growable: false);
      if (parts.isNotEmpty) return parts;
    }

    final parts = <String>[
      for (final value in [
        zoneName,
        rackName,
        aisleName,
        floorName,
        rowName,
        binName,
      ])
        if ((value ?? '').trim().isNotEmpty) (value ?? '').trim(),
    ];
    if (parts.isNotEmpty) return parts;

    final name = (locationName ?? '').trim();
    return [name.isEmpty ? nodeName : name];
  }

  /// Đường dẫn vị trí gộp 1 dòng: `BQMS › Pallet 1`.
  String get pathLabel => pathParts.join(' › ');

  /// Các cấp của vị trí kèm loại tham số lọc tương ứng.
  ///
  /// `pathParts` chỉ là chuỗi nên không biết cấp nào là kệ / dãy / tầng / hàng;
  /// danh sách này giữ đúng trường gốc của từng cấp để gửi đúng tham số lọc
  /// lên API (vd. `Pallet 1` là `RowName` chứ không phải `AisleName`).
  List<SaleLocationLevel> get levelEntries {
    final entries = <SaleLocationLevel>[];
    void add(SaleLocationLevelKind kind, String? value) {
      final text = (value ?? '').trim();
      if (text.isEmpty) return;
      entries.add(SaleLocationLevel(kind: kind, value: text));
    }

    add(SaleLocationLevelKind.zone, zoneName);
    add(SaleLocationLevelKind.rack, rackName);
    add(SaleLocationLevelKind.aisle, aisleName);
    add(SaleLocationLevelKind.floor, floorName);
    add(SaleLocationLevelKind.row, rowName);
    add(SaleLocationLevelKind.bin, binName);
    return entries;
  }

  /// Nhãn hiển thị trên cây: tên cấp kèm số sản phẩm đã có trong badge.
  String get displayLabel => nodeName;

  /// Chuỗi tìm kiếm gộp mọi trường có thể tìm của node.
  String get searchText =>
      [
            locationCode,
            locationName,
            fullPathText,
            zoneName,
            rackName,
            aisleName,
            floorName,
            rowName,
            binName,
            productGroupName,
          ]
          .map((e) => (e ?? '').trim().toLowerCase())
          .where((e) => e.isNotEmpty)
          .join(' ');
}

/// Một dòng sản phẩm tra cứu theo vị trí kho sale.
///
/// Trả về từ API `GET /SaleWarehouseLocation/search-products`.
@freezed
class SaleProduct with _$SaleProduct {
  const factory SaleProduct({
    /// Id bản ghi tồn kho.
    @JsonKey(name: 'InventoryID') int? inventoryId,

    /// Id kho.
    @JsonKey(name: 'WarehouseID') int? warehouseId,

    /// Mã kho (vd. `HN`).
    @JsonKey(name: 'WarehouseCode') String? warehouseCode,

    /// Tên kho (vd. `KHO HN`).
    @JsonKey(name: 'WarehouseName') String? warehouseName,

    /// Id sản phẩm kho sale.
    @JsonKey(name: 'ProductSaleID') int? productSaleId,

    /// Mã sản phẩm.
    @JsonKey(name: 'ProductCode') String? productCode,

    /// Tên sản phẩm.
    @JsonKey(name: 'ProductName') String? productName,

    /// Mã sản phẩm mới.
    @JsonKey(name: 'ProductNewCode') String? productNewCode,

    /// Mã Q (nếu có).
    @JsonKey(name: 'QCode') String? qCode,

    /// Nhà sản xuất.
    @JsonKey(name: 'Maker') String? maker,

    /// Tên hãng / đơn vị sản xuất (fallback cho [maker]).
    @JsonKey(name: 'FirmName') String? firmName,

    /// Đơn vị tính.
    @JsonKey(name: 'Unit') String? unit,

    /// Quy cách / thông số kỹ thuật.
    @JsonKey(name: 'Specifications') String? specifications,

    /// Địa chỉ lưu kho (ô lưu trữ).
    @JsonKey(name: 'AddressBox') String? addressBox,

    /// Ghi chú.
    @JsonKey(name: 'Note') String? note,

    /// Id nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupID') int? productGroupId,

    /// Mã nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupCode') String? productGroupCode,

    /// Tên nhóm sản phẩm.
    @JsonKey(name: 'ProductGroupName') String? productGroupName,

    /// Số lượng tại vị trí đang tra cứu.
    @JsonKey(name: 'LocationQty') double? locationQty,

    /// Số lượng tồn cuối.
    @JsonKey(name: 'TotalQuantityLast') double? totalQuantityLast,

    /// Id bản ghi liên kết sản phẩm ↔ vị trí.
    @JsonKey(name: 'LinkID') int? linkId,

    /// Id vị trí đang chứa sản phẩm (`0` / null = chưa gán vị trí).
    @JsonKey(name: 'LocationID') int? locationId,

    /// Tên khu vực.
    @JsonKey(name: 'ZoneName') String? zoneName,

    /// Tên kệ.
    @JsonKey(name: 'RackName') String? rackName,

    /// Tên dãy.
    @JsonKey(name: 'AisleName') String? aisleName,

    /// Tên tầng.
    @JsonKey(name: 'FloorName') String? floorName,

    /// Tên hàng / pallet.
    @JsonKey(name: 'RowName') String? rowName,

    /// Tên vị trí (bin).
    @JsonKey(name: 'BinName') String? binName,

    /// Mã vị trí.
    @JsonKey(name: 'LocationCode') String? locationCode,

    /// Tên vị trí.
    @JsonKey(name: 'LocationName') String? locationName,

    /// Đường dẫn phân cấp dạng text.
    @JsonKey(name: 'FullPathText') String? fullPathText,
  }) = _SaleProduct;

  factory SaleProduct.fromJson(Map<String, dynamic> json) =>
      _$SaleProductFromJson(json);
}

/// Một dòng sản phẩm tồn dùng cho bước chuyển đổi vị trí.
///
/// Trả về từ API `GET /SaleWarehouseLocation/get-inventories-for-assign`.
@freezed
class SaleAssignInventory with _$SaleAssignInventory {
  const factory SaleAssignInventory({
    /// Id bản ghi tồn kho.
    @JsonKey(name: 'InventoryID') int? inventoryId,

    /// Id sản phẩm kho sale.
    @JsonKey(name: 'ProductSaleID') int? productSaleId,

    /// Id kho.
    @JsonKey(name: 'WarehouseID') int? warehouseId,

    /// Mã kho (vd. `HN`).
    @JsonKey(name: 'WarehouseCode') String? warehouseCode,

    /// Tên kho (vd. `KHO HN`).
    @JsonKey(name: 'WarehouseName') String? warehouseName,

    /// Mã sản phẩm.
    @JsonKey(name: 'ProductCode') String? productCode,

    /// Tên sản phẩm.
    @JsonKey(name: 'ProductName') String? productName,

    /// Mã sản phẩm mới.
    @JsonKey(name: 'ProductNewCode') String? productNewCode,

    /// Số lượng tồn cuối.
    @JsonKey(name: 'TotalQuantityLast') double? totalQuantityLast,

    /// Địa chỉ lưu kho (ô lưu trữ).
    @JsonKey(name: 'AddressBox') String? addressBox,

    /// Danh sách id vị trí đang chứa sản phẩm.
    @JsonKey(name: 'LocationIDs') List<int>? locationIds,

    /// Id nhóm sản phẩm (vd. `13`).
    @JsonKey(name: 'ProductGroupID') int? productGroupId,

    /// Tên nhóm sản phẩm (vd. `KHO DỰ ÁN`).
    @JsonKey(name: 'ProductGroupName') String? productGroupName,
  }) = _SaleAssignInventory;

  factory SaleAssignInventory.fromJson(Map<String, dynamic> json) =>
      _$SaleAssignInventoryFromJson(json);
}

/// Bổ sung thông tin hiển thị cho dòng sản phẩm tồn cần chuyển đổi.
extension SaleAssignInventoryX on SaleAssignInventory {
  /// Số lượng tồn cuối dạng text gọn (`1` thay vì `1.00`).
  String get quantityLabel {
    final value = totalQuantityLast ?? 0;
    return value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toString();
  }

  /// Nhãn kho: `HN - KHO HN` (bỏ phần rỗng).
  String get warehouseLabel => [
    (warehouseCode ?? '').trim(),
    (warehouseName ?? '').trim(),
  ].where((e) => e.isNotEmpty).join(' - ');

  /// Các id vị trí đang chứa sản phẩm (bỏ id không hợp lệ).
  List<int> get validLocationIds =>
      (locationIds ?? const <int>[]).where((id) => id > 0).toList();

  /// Đã biết sản phẩm nằm ở vị trí nào chưa.
  bool get hasLocation => validLocationIds.isNotEmpty;

  /// Sản phẩm còn tồn hay không (`TotalQuantityLast > 0`).
  bool get hasStock => (totalQuantityLast ?? 0) > 0;

  /// Chuỗi tìm kiếm gộp các trường định danh của sản phẩm tồn.
  String get searchText =>
      [
            productCode,
            productNewCode,
            productName,
            addressBox,
            warehouseCode,
            warehouseName,
          ]
          .map((e) => (e ?? '').trim().toLowerCase())
          .where((e) => e.isNotEmpty)
          .join(' ');
}

/// Payload gửi lên API gán vị trí cho sản phẩm tồn.
///
/// Dùng cho `POST /SaleWarehouseLocation/assign-product-locations`.
@freezed
class SaleAssignProductLocationsRequest
    with _$SaleAssignProductLocationsRequest {
  const factory SaleAssignProductLocationsRequest({
    /// Id kho.
    @JsonKey(name: 'warehouseID') required int warehouseId,

    /// Danh sách id bản ghi tồn cần chuyển.
    @JsonKey(name: 'inventoryIDs') required List<int> inventoryIds,

    /// Danh sách id sản phẩm kho sale cần chuyển (nếu chuyển theo sản phẩm).
    @JsonKey(name: 'productSaleIDs') required List<int> productSaleIds,

    /// Danh sách id vị trí đích.
    @JsonKey(name: 'locationIDs') required List<int> locationIds,

    /// Thay thế các vị trí hiện tại của sản phẩm hay không.
    @JsonKey(name: 'replaceExisting') required bool replaceExisting,

    /// Tồn đầu kỳ phân bổ theo từng cặp (sản phẩm, vị trí) — MD mục 4.6.
    ///
    /// Chỉ gửi khi có dữ liệu (1 vị trí: toàn bộ tồn; nhiều vị trí: phân bổ
    /// chi tiết) để tương thích ngược khi server bản cũ chưa hỗ trợ.
    @JsonKey(name: 'locationQuantities', includeIfNull: false)
    List<SaleAssignLocationQuantity>? locationQuantities,
  }) = _SaleAssignProductLocationsRequest;

  factory SaleAssignProductLocationsRequest.fromJson(
    Map<String, dynamic> json,
  ) => _$SaleAssignProductLocationsRequestFromJson(json);
}

/// Tồn đầu kỳ (`BillType = 0`) phân bổ cho một cặp (sản phẩm, vị trí).
///
/// Gửi trong `locationQuantities` của
/// `POST /SaleWarehouseLocation/assign-product-locations` (MD mục 4.6).
/// `quantity = 0` nghĩa là xoá dòng đầu kỳ cũ nhưng vẫn giữ liên kết vị trí.
@freezed
class SaleAssignLocationQuantity with _$SaleAssignLocationQuantity {
  const factory SaleAssignLocationQuantity({
    /// Id bản ghi tồn kho (`Inventory.ID`).
    @JsonKey(name: 'inventoryID') int? inventoryId,

    /// Id sản phẩm (`ProductSale.ID`).
    @JsonKey(name: 'productSaleID') int? productSaleId,

    /// Id vị trí (`SaleWarehouseLocation.ID`).
    @JsonKey(name: 'locationID') required int locationId,

    /// Số lượng đầu kỳ tại vị trí (`>= 0`).
    @JsonKey(name: 'quantity') required double quantity,
  }) = _SaleAssignLocationQuantity;

  factory SaleAssignLocationQuantity.fromJson(Map<String, dynamic> json) =>
      _$SaleAssignLocationQuantityFromJson(json);
}

/// Một liên kết vị trí hiện tại của sản phẩm kho Sale.
///
/// Trả về từ API
/// `GET /SaleWarehouseLocation/get-product-locations` (MD mục 4.5):
/// kèm `locationQty` (tồn hiện tại tại vị trí đó) để prefill phân bổ
/// khi gắn thêm vị trí mới.
@freezed
class SaleProductLocation with _$SaleProductLocation {
  const factory SaleProductLocation({
    /// Id liên kết sản phẩm ↔ vị trí.
    @JsonKey(name: 'LinkID') int? linkId,

    /// Id vị trí.
    @JsonKey(name: 'LocationID') int? locationId,

    /// Mã vị trí đầy đủ (vd. `HN.D.D1.K1.T1.K1-T1.1`).
    @JsonKey(name: 'LocationCode') String? locationCode,

    /// Tên vị trí ngắn gọn.
    @JsonKey(name: 'LocationName') String? locationName,

    /// Đường dẫn đầy đủ.
    @JsonKey(name: 'FullPathText') String? fullPathText,

    /// Id kho.
    @JsonKey(name: 'WarehouseID') int? warehouseId,

    /// Id bản ghi tồn (nếu server trả).
    @JsonKey(name: 'InventoryID') int? inventoryId,

    /// Id sản phẩm (nếu server trả).
    @JsonKey(name: 'ProductSaleID') int? productSaleId,

    /// Vị trí chính của sản phẩm.
    @JsonKey(name: 'IsPrimary') bool? isPrimary,

    /// Tồn hiện tại tại vị trí này (sổ cái theo vị trí).
    @JsonKey(name: 'LocationQty') double? locationQty,
  }) = _SaleProductLocation;

  factory SaleProductLocation.fromJson(Map<String, dynamic> json) =>
      _$SaleProductLocationFromJson(json);
}

/// Payload gỡ 1 vị trí khỏi sản phẩm — MD mục 4.7.
///
/// Có `linkID > 0` thì gỡ theo link; không thì gỡ theo
/// `inventoryID`/`productSaleID` + `locationID`.
@freezed
class SaleRemoveProductLocationRequest with _$SaleRemoveProductLocationRequest {
  const factory SaleRemoveProductLocationRequest({
    /// Id liên kết cần gỡ (0/null = gỡ theo cặp bên dưới).
    @JsonKey(name: 'linkID') int? linkId,

    /// Id bản ghi tồn kho.
    @JsonKey(name: 'inventoryID') int? inventoryId,

    /// Id sản phẩm kho sale.
    @JsonKey(name: 'productSaleID') int? productSaleId,

    /// Id vị trí cần gỡ khỏi sản phẩm.
    @JsonKey(name: 'locationID') required int locationId,
  }) = _SaleRemoveProductLocationRequest;

  factory SaleRemoveProductLocationRequest.fromJson(
    Map<String, dynamic> json,
  ) => _$SaleRemoveProductLocationRequestFromJson(json);
}

/// Suy `productSaleIDs` từ `locationQuantities` (bỏ null/<=0, khử trùng,
/// giữ thứ tự xuất hiện).
///
/// Dùng làm fallback ở service khi caller truyền danh sách rỗng nhưng vẫn
/// có phân bổ: server khớp dòng đầu kỳ theo cặp `(productSaleID,
/// locationID)` nên `productSaleIDs` rỗng khiến `LocationQty` không lên dù
/// `locationQuantities` đúng.
List<int> saleAssignProductSaleIdsFromQuantities(
  List<SaleAssignLocationQuantity>? quantities,
) {
  final result = <int>{};
  for (final q in quantities ?? const <SaleAssignLocationQuantity>[]) {
    final id = q.productSaleId;
    if (id != null && id > 0) result.add(id);
  }
  return result.toList(growable: false);
}

/// Dựng `locationQuantities` cho một bản ghi tồn theo quy tắc MD mục 4.6:
///
/// - 1 vị trí hiệu lực: toàn bộ tồn (`max(0, TotalQuantityLast)`) vào ô đó.
/// - Nhiều vị trí: các ô cũ giữ `LocationQty` hiện tại (từ
///   `get-product-locations`, [existingQuantities]), phần còn lại
///   `max(0, tồn − Σ ô cũ)` vào ô mới đầu tiên theo thứ tự
///   [effectiveLocationIds], các ô mới còn lại nhận 0 (vẫn giữ liên kết).
///
/// Tổng phân bổ luôn `<= max(0, totalQuantity)`.
List<SaleAssignLocationQuantity> buildSaleAssignLocationQuantities({
  required int? inventoryId,
  required int? productSaleId,
  required double? totalQuantity,
  required List<int> effectiveLocationIds,
  Map<int, double> existingQuantities = const {},
}) {
  final total = totalQuantity != null && totalQuantity > 0
      ? totalQuantity
      : 0.0;
  if (effectiveLocationIds.isEmpty) return const [];

  if (effectiveLocationIds.length == 1) {
    return [
      SaleAssignLocationQuantity(
        inventoryId: inventoryId,
        productSaleId: productSaleId,
        locationId: effectiveLocationIds.first,
        quantity: total,
      ),
    ];
  }

  var existingSum = 0.0;
  final quantities = <int, double>{};
  for (final id in effectiveLocationIds) {
    final qty = existingQuantities[id];
    if (qty != null && qty > 0) {
      // Không để tổng ô cũ vượt quá tồn của sản phẩm.
      final remaining = total - existingSum;
      final clamped = qty < remaining ? qty : remaining;
      quantities[id] = clamped;
      existingSum += clamped;
    }
  }

  final remainder = total > existingSum ? total - existingSum : 0.0;
  var remainderAssigned = false;
  // Ô cũ giữ LocationQty; ô mới đầu tiên chưa có số nhận phần còn lại;
  // các ô mới còn lại nhận 0 nhưng vẫn giữ liên kết vị trí (MD mục 4.6).
  final result = <SaleAssignLocationQuantity>[];
  for (final id in effectiveLocationIds) {
    final existingQty = quantities[id];
    var qty = existingQty ?? 0.0;
    if (existingQty == null && !remainderAssigned && remainder > 0) {
      qty = remainder;
      remainderAssigned = true;
    }
    result.add(
      SaleAssignLocationQuantity(
        inventoryId: inventoryId,
        productSaleId: productSaleId,
        locationId: id,
        quantity: qty,
      ),
    );
  }
  return result;
}

/// Kết quả trả về sau khi gán vị trí cho sản phẩm tồn.
///
/// Nằm trong `data` của response `assign-product-locations`.
@freezed
class SaleAssignResult with _$SaleAssignResult {
  const factory SaleAssignResult({
    /// Số sản phẩm đã được cập nhật vị trí.
    @JsonKey(name: 'UpdatedProductCount') int? updatedProductCount,

    /// Số vị trí đích đã gán.
    @JsonKey(name: 'LocationCount') int? locationCount,
  }) = _SaleAssignResult;

  factory SaleAssignResult.fromJson(Map<String, dynamic> json) =>
      _$SaleAssignResultFromJson(json);
}

/// Bổ sung thông tin hiển thị cho dòng sản phẩm.
extension SaleProductX on SaleProduct {
  /// Id vị trí đang chứa sản phẩm (null = chưa được gán vị trí).
  int? get assignedLocationId {
    final id = locationId ?? 0;
    return id > 0 ? id : null;
  }

  /// Sản phẩm đã được gán vị trí hay chưa.
  bool get hasLocation => assignedLocationId != null;

  /// Hãng sản xuất — ưu tiên `Maker`, fallback `FirmName`.
  String get manufacturerName {
    final makerText = (maker ?? '').trim();
    if (makerText.isNotEmpty) return makerText;
    return (firmName ?? '').trim();
  }

  /// Đơn vị tính (fallback `--`).
  String get unitLabel {
    final text = (unit ?? '').trim();
    return text.isEmpty ? '--' : text;
  }

  /// Số lượng đang có tại vị trí tra cứu.
  double get quantity => locationQty ?? 0;

  /// Số lượng tại vị trí dạng text gọn (`1` thay vì `1.00`).
  String get quantityLabel {
    final value = quantity;
    return value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toString();
  }

  /// Số lượng tồn cuối dạng text gọn.
  String get totalQuantityLabel {
    final value = totalQuantityLast ?? 0;
    return value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toString();
  }

  /// Ghi chú đã cắt khoảng trắng thừa.
  String get noteText => (note ?? '').trim();

  /// Các cấp của đường dẫn vị trí, dùng để hiển thị dạng breadcrumb.
  ///
  /// Ưu tiên [fullPathText] (`DỰ ÁN > Dãy 2 > Tầng 5 > Kệ F5 > F5.3`);
  /// không có thì ghép từ các trường tên cấp.
  List<String> get locationPathParts {
    final path = (fullPathText ?? '').trim();
    if (path.isNotEmpty) {
      final parts = path
          .split('>')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList(growable: false);
      if (parts.isNotEmpty) return parts;
    }

    final address = (addressBox ?? '').trim();
    if (address.isNotEmpty) return [address];

    final parts = <String>[
      for (final value in [
        zoneName,
        rackName,
        aisleName,
        floorName,
        rowName,
        binName,
      ])
        if ((value ?? '').trim().isNotEmpty) (value ?? '').trim(),
    ];
    if (parts.isNotEmpty) return parts;

    final code = (locationCode ?? '').trim();
    return [code.isEmpty ? 'Chưa gán vị trí' : code];
  }

  /// Đường dẫn vị trí gộp 1 dòng.
  String get locationPath => locationPathParts.join(' › ');

  /// Đường dẫn vị trí đã bỏ cấp khu vực.
  ///
  /// Khu vực đã hiển thị riêng bằng chip ở đầu thẻ nên không lặp lại trong
  /// breadcrumb. Nếu sau khi bỏ chỉ còn 1 cấp thì giữ nguyên kết quả đó.
  List<String> get locationPathPartsWithoutZone {
    final parts = locationPathParts;
    final zone = (zoneName ?? '').trim().toLowerCase();

    if (parts.length > 1 &&
        zone.isNotEmpty &&
        parts.first.toLowerCase() == zone) {
      return parts.sublist(1);
    }
    return parts;
  }

  /// Chuỗi tìm kiếm gộp các trường định danh của sản phẩm.
  String get searchText =>
      [
            productCode,
            productNewCode,
            productName,
            qCode,
            manufacturerName,
            specifications,
            locationCode,
            locationName,
            fullPathText,
          ]
          .map((e) => (e ?? '').trim().toLowerCase())
          .where((e) => e.isNotEmpty)
          .join(' ');
}
