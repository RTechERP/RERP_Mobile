import 'package:bloc/bloc.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rtc_erp/base/bloc/index.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/common/helpers/location_code_helper.dart';
import 'package:rtc_erp/common/logger/index.dart';

import '../../data/datasource/models/product_lookup_model.dart';
import '../../data/repository/product_lookup_repo.dart';

part 'product_lookup_event.dart';
part 'product_lookup_state.dart';
part 'product_lookup_bloc.freezed.dart';
part 'product_lookup_bloc.g.dart';

/// Bloc quản lý màn tra cứu sản phẩm theo vị trí kho demo.
///
/// Tải cây kệ / giá / vị trí cùng toàn bộ sản phẩm trong kho, rồi lọc cục
/// bộ theo bộ lọc đang chọn (vị trí + từ khoá) để cây vị trí luôn hiển thị
/// đúng số lượng sản phẩm ở từng cấp.
@injectable
class ProductLookupBloc
    extends BaseBloc<ProductLookupEvent, ProductLookupState> {
  final ProductLookupRepo _repo;
  final LogUtils _log;

  ProductLookupBloc(this._repo, this._log) : super(ProductLookupState.init()) {
    on<ProductLookupEvent>((event, emit) async {
      await event.when(
        fetch: (resetFilter) async => _onFetch(emit, resetFilter: resetFilter),
        search: (keyword) async => _onSearch(emit, keyword: keyword),
        applyLocationFilter:
            (rackId, shelfId, locationId, onlyUnassigned) async =>
                _onApplyLocationFilter(
                  emit,
                  rackId: rackId,
                  shelfId: shelfId,
                  locationId: locationId,
                  onlyUnassigned: onlyUnassigned,
                ),
        applyFilter: (rackId, shelfId, locationId, keyword) async =>
            _onApplyFilter(
              emit,
              rackId: rackId,
              shelfId: shelfId,
              locationId: locationId,
              keyword: keyword,
            ),
        scanQr: (code) async => _onScanQr(emit, code: code),
        clearScanMessage: () async => _onClearScanMessage(emit),
        clearDrawerSearch: () async => _onClearDrawerSearch(emit),
        loadTransferQr: () async => _onLoadTransferQr(emit),
        toggleTransferQr: (qrLabel) async =>
            _onToggleTransferQr(emit, qrLabel: qrLabel),
        selectAllTransferQr: () async => _onSelectAllTransferQr(emit),
        clearAllTransferQr: () async => _onClearAllTransferQr(emit),
        toggleTransferLocation: (locationId) async =>
            _onToggleTransferLocation(emit, locationId: locationId),
        confirmTransfer: () async => _onConfirmTransfer(emit),
      );
    });
  }

  /// Tải cây vị trí + toàn bộ sản phẩm trong kho.
  ///
  /// 3 API được gọi song song để không cộng dồn độ trễ mạng.
  ///
  /// [resetFilter] = true → bỏ bộ lọc vị trí cũ, quay về mặc định "vị trí
  /// chưa gán" (dùng khi vào lại màn từ menu chức năng).
  Future<void> _onFetch(
    Emitter<ProductLookupState> emit, {
    bool resetFilter = false,
  }) async {
    if (resetFilter) {
      emit(
        state.copyWith(
          selectedRackId: null,
          selectedShelfId: null,
          selectedLocationId: null,
          onlyUnassigned: false,
          keyword: '',

          /// Xoá trạng thái quét QR còn sót lại từ lần trước — nếu không icon
          /// quét vẫn sáng và màn vẫn hiện overlay loading.
          scannedLocationId: null,
          isScanning: false,
          scanMessage: null,

          /// Xoá lựa chọn chuyển vị trí còn sót từ lần trước.
          selectedTransferQrLabels: const {},
          selectedTransferLocationIds: const {},
          transferCurrentLocationIds: const {},
        ),
      );
    }

    emit(state.copyWith(status: BaseStateStatus.loading));

    const warehouseId = ProductLookupState.warehouseId;
    const warehouseType = ProductLookupState.warehouseType;

    final (rackRes, locationRes, productRes) = await (
      _repo.getRackShelves(
        warehouseId: warehouseId,
        warehouseType: warehouseType,
      ),
      _repo.getAllLocations(
        warehouseId: warehouseId,
        warehouseType: warehouseType,
      ),
      _repo.searchProductsByLocation(
        warehouseId: warehouseId,
        warehouseType: warehouseType,
      ),
    ).wait;

    final rackError = rackRes.fold((err) => err, (_) => null);
    final locationError = locationRes.fold((err) => err, (_) => null);
    final productError = productRes.fold((err) => err, (_) => null);

    if (rackError != null || locationError != null || productError != null) {
      final err = rackError ?? locationError ?? productError!;
      _log.logE('❌ getProductLocation data failed: $err');
      emit(
        state.copyWith(
          status: BaseStateStatus.failed,
          message: err.getErrorMessage,
        ),
      );
      return;
    }

    final racks = rackRes.fold(
      (_) => const <ProductLookupRackShelf>[],
      (v) => v,
    );
    final locations = locationRes.fold(
      (_) => const <ProductLookupLocation>[],
      (v) => v,
    );
    final products = productRes.fold(
      (_) => const <ProductLookupItem>[],
      (v) => v,
    );

    _log.logI(
      '✅ getProductLocation success - racks: ${racks.length}, '
      'locations: ${locations.length}, products: ${products.length}',
    );

    final index = _LookupIndex.build(racks, locations, products);

    /// Mặc định vào màn sẽ lọc "vị trí chưa gán" — nhóm cần xử lý gấp nhất.
    final hasFilter =
        state.selectedRackId != null ||
        state.selectedShelfId != null ||
        state.selectedLocationId != null ||
        state.onlyUnassigned;
    final onlyUnassigned = hasFilter ? state.onlyUnassigned : true;

    final visible = _filterItems(
      products: products,
      searchIndex: index.searchIndex,
      keyword: state.keyword,
      unassignedLocationIds: index.unassignedLocationIds,
      selectedRackId: state.selectedRackId,
      selectedShelfId: state.selectedShelfId,
      selectedLocationId: state.selectedLocationId,
      onlyUnassigned: onlyUnassigned,
    );

    emit(
      state.copyWith(
        status: BaseStateStatus.success,
        rackShelves: racks,
        locations: locations,
        allProducts: products,
        totalProductCount: products.length,
        rackList: index.rackList,
        shelfList: index.shelfList,
        locationList: index.locationList,
        unassignedLocationList: index.unassignedLocations,
        unassignedLocationIdSet: index.unassignedLocationIds,
        shelvesByRack: index.shelvesByRack,
        locationsByShelf: index.locationsByShelf,
        rackById: index.rackById,
        shelfById: index.shelfById,
        locationById: index.locationById,
        productSearchIndex: index.searchIndex,
        locationCounts: index.locationCounts,
        rackCounts: index.rackCounts,
        shelfCounts: index.shelfCounts,
        unassignedProductCount: index.unassignedProductCount,
        unassignedLocationCount: index.unassignedLocations.length,
        onlyUnassigned: onlyUnassigned,
        visibleItems: visible,
        visibleQrCount: _countDistinctQr(visible),
      ),
    );
  }

  /// Lưu từ khoá rồi lọc lại danh sách hiển thị.
  void _onSearch(Emitter<ProductLookupState> emit, {required String keyword}) {
    final trimmed = keyword.trim();
    final visible = _filterItems(
      products: state.allProducts,
      searchIndex: state.productSearchIndex,
      keyword: trimmed,
      unassignedLocationIds: state.unassignedLocationIdSet,
      selectedRackId: state.selectedRackId,
      selectedShelfId: state.selectedShelfId,
      selectedLocationId: state.selectedLocationId,
      onlyUnassigned: state.onlyUnassigned,
    );

    emit(
      state.copyWith(
        keyword: trimmed,
        visibleItems: visible,
        visibleQrCount: _countDistinctQr(visible),
      ),
    );
  }

  /// Áp dụng bộ lọc vị trí đã chọn trong drawer (Kệ → Giá → Vị trí).
  ///
  /// Giá trì `null` ở mỗi cấp nghĩa là "không lọc ở cấp đó".
  void _onApplyLocationFilter(
    Emitter<ProductLookupState> emit, {
    required int? rackId,
    required int? shelfId,
    required int? locationId,
    required bool onlyUnassigned,
  }) {
    final visible = _filterItems(
      products: state.allProducts,
      searchIndex: state.productSearchIndex,
      keyword: state.keyword,
      unassignedLocationIds: state.unassignedLocationIdSet,
      selectedRackId: rackId,
      selectedShelfId: shelfId,
      selectedLocationId: locationId,
      onlyUnassigned: onlyUnassigned,
    );

    emit(
      state.copyWith(
        selectedRackId: rackId,
        selectedShelfId: shelfId,
        selectedLocationId: locationId,
        onlyUnassigned: onlyUnassigned,
        visibleItems: visible,
        visibleQrCount: _countDistinctQr(visible),
      ),
    );
  }

  /// Áp dụng bộ lọc từ bottom sheet (Kệ / Giá / Vị trí / từ khoá).
  ///
  /// Từ khoá được áp dụng độc lập với sơ đồ vị trí.
  void _onApplyFilter(
    Emitter<ProductLookupState> emit, {
    required int? rackId,
    required int? shelfId,
    required int? locationId,
    required String keyword,
  }) {
    final trimmed = keyword.trim();
    final visible = _filterItems(
      products: state.allProducts,
      searchIndex: state.productSearchIndex,
      keyword: trimmed,
      unassignedLocationIds: state.unassignedLocationIdSet,
      selectedRackId: rackId,
      selectedShelfId: shelfId,
      selectedLocationId: locationId,
      onlyUnassigned: false,
    );

    emit(
      state.copyWith(
        selectedRackId: rackId,
        selectedShelfId: shelfId,
        selectedLocationId: locationId,
        onlyUnassigned: false,
        keyword: trimmed,
        visibleItems: visible,
        visibleQrCount: _countDistinctQr(visible),
      ),
    );
  }

  /// Xoá thông báo kết quả quét sau khi UI đã hiển thị.
  void _onClearScanMessage(Emitter<ProductLookupState> emit) {
    emit(state.copyWith(scanMessage: null));
  }

  /// Xoá mã đã điền vào ô tìm kiếm của drawer sau khi drawer áp dụng xong.
  void _onClearDrawerSearch(Emitter<ProductLookupState> emit) {
    emit(state.copyWith(drawerSearchKeyword: null));
  }

  /// Quét mã QR / mã vị trí rồi tải danh sách sản phẩm của vị trí đó.
  ///
  /// Luồng xử lý:
  /// 1. Tìm vị trí trong kho theo mã (mã vị trí, mã hiển thị, mã gốc, tên).
  /// 2. Nếu không có vị trí → tìm sản phẩm theo mã QR / mã sản phẩm đã tải về
  ///    để biết mã đó đang ở vị trí nào.
  /// 3. Nếu sản phẩm tìm được nhưng chưa gán vị trí → báo rõ cho người dùng.
  /// 4. Gọi API lấy sản phẩm của vị trí đó và hiển thị.
  Future<void> _onScanQr(
    Emitter<ProductLookupState> emit, {
    required String code,
  }) async {
    final scanned = code.trim();
    if (scanned.isEmpty) return;

    /// Chưa tải xong dữ liệu kho → không cho quét để tránh tìm nhầm.
    if (state.status != BaseStateStatus.success || state.allProducts.isEmpty) {
      emit(
        state.copyWith(
          scanMessage: 'Dữ liệu kho đang tải, vui lòng thử lại sau',
        ),
      );
      return;
    }

    emit(state.copyWith(isScanning: true, scanMessage: null));

    /// ===== Tìm vị trí theo mã quét được =====
    ///
    /// Mã quét dạng `LOC:...` là tem QR vị trí chính thức → đi theo luồng
    /// quét chuẩn (tìm vị trí rồi mở danh sách sản phẩm).
    ///
    /// Mã quét dạng text thô (vd. `K2-T6.2`) là mã in trên tem / nhãn vị trí
    /// → có thể trùng ở nhiều ô. Nếu khớp từ 2 vị trí trở lên thì không tự
    /// chọn, mở drawer sơ đồ vị trí và điền thẳng mã đã quét vào ô tìm kiếm
    /// để người dùng tự chọn.
    if (!LocationCodeHelper.isLocationPrefix(scanned)) {
      final matched = findLocationsByKeyword(state.locationList, scanned);
      if (matched.length >= 2) {
        emit(
          state.copyWith(
            isScanning: false,
            drawerSearchKeyword: scanned,
            drawerSearchRequestId: state.drawerSearchRequestId + 1,
          ),
        );
        return;
      }
    }

    final location = _findLocationByCode(scanned);

    if (location == null) {
      /// Tem QR chỉ có mã kho (vd. `LOC:HN`) — không có ô cụ thể nên không
      /// tra cứu được vị trí, báo rõ cho người dùng.
      if (LocationCodeHelper.isWarehouseOnly(scanned)) {
        emit(
          state.copyWith(
            isScanning: false,
            scanMessage:
                'Tem QR "$scanned" chỉ có mã kho, không có mã vị trí cụ thể',
          ),
        );
        return;
      }

      /// Không có vị trí → tìm sản phẩm theo mã QR / mã sản phẩm.
      final product = _findProductByCode(scanned);
      if (product == null) {
        emit(
          state.copyWith(
            isScanning: false,
            scanMessage:
                'Không tìm thấy vị trí hoặc sản phẩm với mã "$scanned"',
          ),
        );
        return;
      }

      if (isProductUnassigned(product, state.unassignedLocationIdSet)) {
        final unassignedLocationId = product.locationId;
        if (unassignedLocationId == null) {
          emit(
            state.copyWith(
              isScanning: false,
              scanMessage: 'Mã "$scanned" chưa được gán vị trí',
            ),
          );
          return;
        }

        /// Sản phẩm nằm ở vị trí thuộc nhóm "chưa gán" — vẫn tải được danh
        /// sách sản phẩm đang nằm tại vị trí đó.
        await _loadProductsOfLocation(emit, unassignedLocationId);
        return;
      }

      final productLocationId = product.locationId;
      if (productLocationId == null) {
        emit(
          state.copyWith(
            isScanning: false,
            scanMessage: 'Mã "$scanned" chưa được gán vị trí',
          ),
        );
        return;
      }

      await _loadProductsOfLocation(emit, productLocationId);
      return;
    }

    final locationId = location.id;
    if (locationId == null) {
      emit(
        state.copyWith(
          isScanning: false,
          scanMessage: 'Vị trí "$scanned" không hợp lệ',
        ),
      );
      return;
    }

    await _loadProductsOfLocation(emit, locationId);
  }

  /// Tải sản sản phẩm của 1 vị trí rồi áp dụng làm bộ lọc đang xem.
  Future<void> _loadProductsOfLocation(
    Emitter<ProductLookupState> emit,
    int locationId,
  ) async {
    final res = await _repo.searchProductsByLocation(
      warehouseId: ProductLookupState.warehouseId,
      warehouseType: ProductLookupState.warehouseType,
      productLocationId: locationId,
    );

    final error = res.fold((err) => err, (_) => null);
    if (error != null) {
      _log.logE('❌ searchProductsByLocation by location failed: $error');
      emit(
        state.copyWith(isScanning: false, scanMessage: error.getErrorMessage),
      );
      return;
    }

    final items = res.fold((_) => const <ProductLookupItem>[], (v) => v);
    final location = state.locationById[locationId];

    emit(
      state.copyWith(
        isScanning: false,
        selectedRackId: location?.rackId,
        selectedShelfId: location?.shelfId,
        selectedLocationId: locationId,
        onlyUnassigned: false,
        keyword: '',
        scannedLocationId: locationId,
        visibleItems: items,
        visibleQrCount: _countDistinctQr(items),
      ),
    );
  }

  /// Tìm vị trí trong kho theo mã quét được.
  ///
  /// Mã quét có thể là tem QR vị trí (có prefix `LOC:`) hoặc mã E-Ink —
  /// dùng [LocationCodeHelper] để chuẩn hoá rồi đối chiếu với mã vị trí,
  /// mã hiển thị, mã gốc và tên vị trí trong kho.
  ProductLookupLocation? _findLocationByCode(String code) {
    final candidates = <MapEntry<String, ProductLookupLocation>>[];
    for (final location in state.locationList) {
      for (final value in [
        location.locationCode,
        location.locationCodeDisplay,
        location.rawLocationCode,
        location.eInkCode,
      ]) {
        final text = (value ?? '').trim();
        if (text.isNotEmpty) candidates.add(MapEntry(text, location));
      }
    }

    return LocationCodeHelper.findBest(code, candidates);
  }

  /// Tìm sản phẩm theo mã QR / mã sản phẩm / serial.
  ProductLookupItem? _findProductByCode(String code) {
    final key = code.toLowerCase();
    for (final product in state.allProducts) {
      final candidates = <String>[
        (product.productQrCode ?? '').trim(),
        (product.productCode ?? '').trim(),
        (product.productCodeRtc ?? '').trim(),
        (product.serialNumber ?? '').trim(),
        (product.serial ?? '').trim(),
      ];
      if (candidates.any((e) => e.toLowerCase() == key)) return product;
    }
    return null;
  }

  /// Tải danh sách mã QR của phạm vi vị trí đang chọn.
  ///
  /// Danh sách dựng trực tiếp từ sản phẩm đã truyền vào từ màn tra cứu
  /// (1 sản phẩm = 1 mã QR) — không cần gọi API `get-product-and-qrcode`.
  void _onLoadTransferQr(Emitter<ProductLookupState> emit) {
    final products = state.productsInSelectedScope;

    emit(
      state.copyWith(
        transferQrItems: _buildQrItems(products),
        selectedTransferQrLabels: const {},
        selectedTransferLocationIds: const {},
        transferMessage: null,
        isTransferSuccess: false,
      ),
    );
  }

  /// Dựng danh sách mã QR từ sản phẩm trong phạm vi vị trí đang chuyển.
  ///
  /// 1 sản phẩm = 1 thẻ, khử trùng theo `ProductRTCQRCodeID`.
  ///
  /// [ProductLocationQr.id] lấy từ `ProductRTCQRCodeID` của sản phẩm — đây
  /// mới là giá trị API `assign-qrcode-locations` cần.
  List<ProductLocationQr> _buildQrItems(List<ProductLookupItem> products) {
    final result = <ProductLocationQr>[];
    final seenIds = <int>{};
    final seenQrCodes = <String>{};

    for (final product in products) {
      final qrId = product.productRtcQrCodeId;
      final qrKey = (product.productQrCode ?? '').trim();

      if (qrId != null && qrId > 0) {
        if (!seenIds.add(qrId)) continue;
      } else {
        if (qrKey.isEmpty || !seenQrCodes.add(qrKey)) continue;
      }

      result.add(locationQrFromLookupItem(product));
    }

    return result;
  }

  /// Chọn / bỏ chọn 1 mã QR sản phẩm cần chuyển vị trí.
  ///
  /// Sau khi chọn sản phẩm sẽ gọi API `get-qrcode-locations/{qrCodeId}` để lấy
  /// id vị trí hiện tại của mã QR đó — dùng loại trừ khỏi cây chọn vị trí
  /// đích (không cho chuyển vào chính ô đang đứng).
  ///
  /// Đổi sản phẩm thì xoá luôn các vị trí đích đang chọn.
  Future<void> _onToggleTransferQr(
    Emitter<ProductLookupState> emit, {
    required String qrLabel,
  }) async {
    final selected = Set<String>.from(state.selectedTransferQrLabels);
    final isRemoving = selected.remove(qrLabel);

    /// Bỏ chọn → chỉ cần cập nhật danh sách chọn.
    if (isRemoving) {
      emit(
        state.copyWith(
          selectedTransferQrLabels: selected,
          selectedTransferLocationIds: const {},
          transferMessage: null,
        ),
      );
      return;
    }

    selected.add(qrLabel);

    emit(
      state.copyWith(
        selectedTransferQrLabels: selected,
        selectedTransferLocationIds: const {},
        transferMessage: null,
      ),
    );

    await _loadCurrentLocations(emit, [qrLabel]);
  }

  /// Chọn tất cả mã QR sản phẩm của phạm vi vị trí đang chuyển.
  Future<void> _onSelectAllTransferQr(Emitter<ProductLookupState> emit) async {
    final items = state.transferQrItems;
    if (items.isEmpty) return;

    emit(
      state.copyWith(
        selectedTransferQrLabels: {for (final item in items) item.qrLabel},
        selectedTransferLocationIds: const {},
        transferMessage: null,
      ),
    );

    await _loadCurrentLocations(
      emit,
      [for (final item in items) item.qrLabel],
    );
  }

  /// Gọi API `get-qrcode-locations` cho các mã QR được chọn để lấy id vị
  /// trí hiện tại.
  ///
  /// Gọi song song để không cộng dồn độ trễ mạng.
  Future<void> _loadCurrentLocations(
    Emitter<ProductLookupState> emit,
    List<String> qrLabels,
  ) async {
    final qrIds = <int>[];
    for (final item in state.transferQrItems) {
      if (!qrLabels.contains(item.qrLabel)) continue;
      final id = item.id;
      if (id != null && id > 0) qrIds.add(id);
    }
    if (qrIds.isEmpty) return;

    emit(state.copyWith(isLoadingTransferLocations: true));

    final results = await Future.wait(
      qrIds.map((id) => _repo.getQrcodeLocations(qrCodeId: id)),
    );

    final resolved = <int>{};
    var hasError = false;
    String? errorMessage;

    for (final result in results) {
      final error = result.fold((err) => err, (_) => null);
      if (error != null) {
        hasError = true;
        errorMessage ??= error.getErrorMessage;
        continue;
      }
      resolved.addAll(result.fold((_) => const <int>[], (v) => v));
    }

    emit(
      state.copyWith(
        isLoadingTransferLocations: false,
        transferCurrentLocationIds: resolved,
        transferMessage: hasError ? errorMessage : null,
        isTransferSuccess: !hasError,
      ),
    );
  }

  /// Bỏ chọn tất cả mã QR sản phẩm.
  void _onClearAllTransferQr(Emitter<ProductLookupState> emit) {
    emit(
      state.copyWith(
        selectedTransferQrLabels: const {},
        selectedTransferLocationIds: const {},
        transferCurrentLocationIds: const {},
        transferMessage: null,
      ),
    );
  }

  /// Chọn / bỏ chọn 1 vị trí đích.
  void _onToggleTransferLocation(
    Emitter<ProductLookupState> emit, {
    required int locationId,
  }) {
    final selected = Set<int>.from(state.selectedTransferLocationIds);
    if (!selected.remove(locationId)) {
      selected.add(locationId);
    }

    emit(state.copyWith(selectedTransferLocationIds: selected));
  }

  /// Xác nhận chuyển sản phẩm sang vị trí đã chọn.
  ///
  /// Gọi API `assign-qrcode-locations` với:
  /// - `productRTCQRCodeIDs`: id mã QR của các sản phẩm đang chọn.
  /// - `locationIDs`: id các vị trí đích đã chọn ở cây "Vị trí mới".
  Future<void> _onConfirmTransfer(Emitter<ProductLookupState> emit) async {
    if (!state.hasSelectedTransferQr) {
      emit(
        state.copyWith(
          transferMessage: 'Vui lòng chọn mã QR sản phẩm',
          isTransferSuccess: false,
        ),
      );
      return;
    }

    if (!state.hasSelectedTransferLocation) {
      emit(
        state.copyWith(
          transferMessage: 'Vui lòng chọn ít nhất một vị trí đích',
          isTransferSuccess: false,
        ),
      );
      return;
    }

    final qrIds = state.selectedTransferQrIds;
    if (qrIds.isEmpty) {
      emit(
        state.copyWith(
          transferMessage: 'Không tìm thấy id mã QR của sản phẩm đã chọn',
          isTransferSuccess: false,
        ),
      );
      return;
    }

    emit(state.copyWith(isSubmittingTransfer: true, transferMessage: null));

    final res = await _repo.assignQrcodeLocations(
      warehouseId: ProductLookupState.warehouseId,
      productQrCodeIds: qrIds,
      locationIds: state.selectedTransferLocationIdList,
      replaceExisting: true,
    );

    final error = res.fold((err) => err, (_) => null);
    if (error != null) {
      _log.logE('❌ assignQrcodeLocations failed: $error');
      emit(
        state.copyWith(
          isSubmittingTransfer: false,
          transferMessage: error.getErrorMessage,
          isTransferSuccess: false,
        ),
      );
      return;
    }

    final isSuccess = res.fold((_) => false, (v) => v);

    emit(
      state.copyWith(
        isSubmittingTransfer: false,
        transferMessage: isSuccess
            ? 'Đã chuyển sản phẩm sang vị trí mới thành công'
            : 'Chuyển vị trí thất bại',
        isTransferSuccess: isSuccess,
      ),
    );

    /// Chuyển thành công → xoá lựa chọn và tải lại dữ liệu kho để màn tra
    /// cứu hiển thị vị trí mới ngay khi quay lại.
    if (!isSuccess) return;

    emit(
      state.copyWith(
        selectedTransferQrLabels: const {},
        selectedTransferLocationIds: const {},
        transferCurrentLocationIds: const {},
      ),
    );

    await _onFetch(emit);
  }

  /// Đếm số mã QR khác nhau trong 1 danh sách sản phẩm.
  ///
  /// Dùng cho list header để biết tổng số mã QR đang hiển thị.
  static int _countDistinctQr(List<ProductLookupItem> items) {    final ids = <int>{};
    for (final item in items) {
      final qrCodeId = item.productRtcQrCodeId;
      if (qrCodeId != null) ids.add(qrCodeId);
    }
    return ids.length;
  }

  /// Lọc danh sách sản phẩm theo bộ lọc vị trí + từ khoá.
  ///
  /// Từ khoá khớp theo index đã dựng sẵn nên chỉ cần 1 lần duyệt, không
  /// gọi `toLowerCase` lặp lại trên từng sản phẩm mỗi lần gõ.
  List<ProductLookupItem> _filterItems({
    required List<ProductLookupItem> products,
    required List<String> searchIndex,
    required String keyword,
    required Set<int> unassignedLocationIds,
    required int? selectedRackId,
    required int? selectedShelfId,
    required int? selectedLocationId,
    required bool onlyUnassigned,
  }) {
    final searchKeyword = keyword.toLowerCase().trim();
    final result = <ProductLookupItem>[];

    for (var i = 0; i < products.length; i++) {
      final product = products[i];

      if (onlyUnassigned) {
        if (!isProductUnassigned(product, unassignedLocationIds)) continue;
      } else if (selectedLocationId != null) {
        if (product.locationId != selectedLocationId) continue;
      } else if (selectedShelfId != null) {
        if (product.assignedShelfId != selectedShelfId) continue;
      } else if (selectedRackId != null) {
        if (product.assignedRackId != selectedRackId) continue;
      }

      if (searchKeyword.isNotEmpty && !searchIndex[i].contains(searchKeyword)) {
        continue;
      }

      result.add(product);
    }

    return result;
  }
}

/// Toàn bộ cấu trúc dẫn xuất tính sẵn từ dữ liệu gốc.
///
/// Gom danh sách đã lọc, map tra cứu, index tìm kiếm và bộ đếm badge vào
/// 1 lần duy nhất để widget không phải tính lại ở mỗi lần rebuild.
class _LookupIndex {
  const _LookupIndex({
    required this.rackList,
    required this.shelfList,
    required this.locationList,
    required this.unassignedLocations,
    required this.unassignedLocationIds,
    required this.shelvesByRack,
    required this.locationsByShelf,
    required this.rackById,
    required this.shelfById,
    required this.locationById,
    required this.searchIndex,
    required this.locationCounts,
    required this.rackCounts,
    required this.shelfCounts,
    required this.unassignedProductCount,
  });

  /// Danh sách kệ (cấp 1).
  final List<ProductLookupRackShelf> rackList;

  /// Toàn bộ giá để đồ (cấp 2).
  final List<ProductLookupRackShelf> shelfList;

  /// Toàn bộ vị trí (cấp 3).
  final List<ProductLookupLocation> locationList;

  /// Các vị trí chưa được gán giá để đồ nào.
  final List<ProductLookupLocation> unassignedLocations;

  /// Tập id vị trí chưa gán giá.
  final Set<int> unassignedLocationIds;

  /// Map `rackId` → danh sách giá con.
  final Map<int, List<ProductLookupRackShelf>> shelvesByRack;

  /// Map `shelfId` → danh sách vị trí.
  final Map<int, List<ProductLookupLocation>> locationsByShelf;

  /// Map `rackId` → bản ghi kệ.
  final Map<int, ProductLookupRackShelf> rackById;

  /// Map `shelfId` → bản ghi giá.
  final Map<int, ProductLookupRackShelf> shelfById;

  /// Map `locationId` → bản ghi vị trí.
  final Map<int, ProductLookupLocation> locationById;

  /// Index tìm kiếm đã lowercase, căn theo vị trí với danh sách sản phẩm.
  final List<String> searchIndex;

  /// Map `locationId` → số sản phẩm.
  final Map<int, int> locationCounts;

  /// Map `rackId` → số sản phẩm.
  final Map<int, int> rackCounts;

  /// Map `shelfId` → số sản phẩm.
  final Map<int, int> shelfCounts;

  /// Số sản phẩm chưa được gán vị trí.
  final int unassignedProductCount;

  /// Dựng toàn bộ index từ dữ liệu gốc.
  factory _LookupIndex.build(
    List<ProductLookupRackShelf> racks,
    List<ProductLookupLocation> locations,
    List<ProductLookupItem> products,
  ) {
    /// ===== Lọc bản ghi bị xoá =====
    final rackList = racks.where((e) => e.isRack && !e.deleted).toList();
    final shelfList = racks.where((e) => e.isShelf && !e.deleted).toList();
    final locationList = locations.where((e) => !e.deleted).toList();
    final unassignedLocations = locationList
        .where((e) => e.isShelfUnassigned)
        .toList();

    /// ===== Map tra cứu O(1) =====
    final rackById = <int, ProductLookupRackShelf>{};
    for (final rack in rackList) {
      final id = rack.id;
      if (id != null) rackById[id] = rack;
    }

    final shelfById = <int, ProductLookupRackShelf>{};
    for (final shelf in shelfList) {
      final id = shelf.id;
      if (id != null) shelfById[id] = shelf;
    }

    final locationById = <int, ProductLookupLocation>{};
    for (final location in locationList) {
      final id = location.id;
      if (id != null) locationById[id] = location;
    }

    /// ===== Index phân cấp: kệ → giá, giá → vị trí =====
    final shelvesByRack = <int, List<ProductLookupRackShelf>>{};
    for (final shelf in shelfList) {
      final parentId = shelf.parentId;
      if (parentId == null || parentId <= 0) continue;
      shelvesByRack.putIfAbsent(parentId, () => []).add(shelf);
    }

    final locationsByShelf = <int, List<ProductLookupLocation>>{};
    for (final location in locationList) {
      final shelfId = location.shelfId;
      if (shelfId == null || shelfId <= 0) continue;
      locationsByShelf.putIfAbsent(shelfId, () => []).add(location);
    }

    /// ===== Tập id vị trí chưa gán giá =====
    final unassignedLocationIds = <int>{};
    for (final location in unassignedLocations) {
      final id = location.id;
      if (id != null) unassignedLocationIds.add(id);
    }

    /// ===== Bộ đếm badge =====
    final locationCounts = <int, int>{};
    final rackCounts = <int, int>{};
    final shelfCounts = <int, int>{};
    var unassignedProductCount = 0;

    for (final product in products) {
      final locationId = product.locationId;
      if (locationId != null) {
        locationCounts[locationId] = (locationCounts[locationId] ?? 0) + 1;
      }

      final rackId = product.assignedRackId;
      if (rackId != null) {
        rackCounts[rackId] = (rackCounts[rackId] ?? 0) + 1;
      }

      final shelfId = product.assignedShelfId;
      if (shelfId != null) {
        shelfCounts[shelfId] = (shelfCounts[shelfId] ?? 0) + 1;
      }

      if (isProductUnassigned(product, unassignedLocationIds)) {
        unassignedProductCount++;
      }
    }

    /// ===== Index tìm kiếm =====
    final searchIndex = List<String>.generate(
      products.length,
      (i) => _buildSearchKey(products[i]),
      growable: false,
    );

    return _LookupIndex(
      rackList: rackList,
      shelfList: shelfList,
      locationList: locationList,
      unassignedLocations: unassignedLocations,
      unassignedLocationIds: unassignedLocationIds,
      shelvesByRack: shelvesByRack,
      locationsByShelf: locationsByShelf,
      rackById: rackById,
      shelfById: shelfById,
      locationById: locationById,
      searchIndex: searchIndex,
      locationCounts: locationCounts,
      rackCounts: rackCounts,
      shelfCounts: shelfCounts,
      unassignedProductCount: unassignedProductCount,
    );
  }

  /// Ghép các trường có thể tìm của 1 sản phẩm thành 1 chuỗi lowercase.
  ///
  /// Các trường nối bằng ký tự phân cách `\u0000` để không khớp chéo giữa
  /// 2 trường (vd. tìm "A1" không được ra "XA12").
  static String _buildSearchKey(ProductLookupItem product) {
    final buffer = StringBuffer();
    void add(String? value) {
      final text = (value ?? '').trim().toLowerCase();
      if (text.isEmpty) return;
      buffer.write(text);
      buffer.write('\u0000');
    }

    add(product.productCode);
    add(product.productCodeRtc);
    add(product.productName);
    add(product.productQrCode);
    add(product.serialNumber);
    add(product.partNumber);
    add(product.locationCode);
    add(product.locationName);
    return buffer.toString();
  }
}
