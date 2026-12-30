import 'package:bloc/bloc.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:rtc_erp/base/bloc/index.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/common/logger/index.dart';

import '../../data/datasource/models/inventory_check_model.dart';
import '../../data/repository/inventory_check_repo.dart';
import '../../../product_lookup/data/datasource/models/product_lookup_model.dart';
import '../../../product_lookup/data/repository/product_lookup_repo.dart';
part 'inventory_check_event.dart';
part 'inventory_check_state.dart';
part 'inventory_check_bloc.freezed.dart';
part 'inventory_check_bloc.g.dart';

/// Bloc quản lý danh sách đợt kiểm kê kho: tải dữ liệu theo khoảng ngày,
/// lọc cục bộ theo từ khoá, nhân viên kiểm kê, kho; đồng thời xử lý form tạo
/// mới đợt kiểm kê (sinh mã đợt + lưu đợt kiểm kê).
@injectable
class InventoryCheckSaleBloc
    extends BaseBloc<InventoryCheckSaleEvent, InventoryCheckSaleState> {
  final InventoryCheckSaleRepo _repo;

  /// Repo tra cứu sản phẩm theo sơ đồ vị trí kho Sale.
  ///
  /// Dùng để lấy id bản ghi tồn và gán vị trí mới cho sản phẩm khi người dùng
  /// chọn vị trí trong bottom sheet nhập số lượng.
  final ProductLookupSaleRepo _productLookupRepo;

  final LogUtils _log;

  /// Request tải danh sách kho đang chạy (null = chưa có request nào).
  ///
  /// Dùng để nhiều chỗ cùng xin danh sách kho (màn tạo / sửa lúc vừa mở và
  /// lúc người dùng bấm vào ô "Kho kiểm kê") chỉ gọi API một lần và cùng
  /// chờ một kết quả, thay vì mỗi chỗ tự gọi rồi đọc state lúc còn rỗng.
  Future<List<InventoryCheckSaleWarehouse>>? _warehousesRequest;

  /// Danh sách kho đã tải thành công.
  ///
  /// Giữ lại để các lần chạm sau không gọi lại API khi state chưa kịp cập nhật
  /// (UI có thể lấy danh sách trực tiếp qua [loadWarehouses]).
  List<InventoryCheckSaleWarehouse> _warehousesCache = const [];

  /// Cache nhóm sản phẩm theo id kho (mỗi kho có danh sách nhóm riêng).
  ///
  /// Key `null` = danh sách toàn bộ nhóm (khi bộ lọc chưa chọn kho).
  final Map<int?, List<InventoryCheckSaleProductGroup>> _productGroupsCache =
      {};

  /// Request tải nhóm sản phẩm đang chạy theo id kho.
  final Map<int?, Future<List<InventoryCheckSaleProductGroup>>>
  _productGroupsRequests = {};

  /// Mã lần tải bảng sản phẩm gần nhất.
  ///
  /// Dùng để loại bỏ kết quả của request cũ: khi người dùng đổi vị trí lúc
  /// đang tải, request mới (lọc theo vị trí) và request cũ (không lọc) có thể
  /// hoàn tất sai thứ tự → chỉ giữ kết quả của request mới nhất, nếu không
  /// danh sách sẽ bị ghi đè bằng dữ liệu của vị trí cũ.
  int _sheetRequestId = 0;

  /// Lần gán vị trí đang chạy (null = không có).
  ///
  /// Các event handler của bloc chạy song song, nên "Xác nhận đã kiểm vị trí"
  /// có thể tới trong lúc `assign-product-locations` của dòng vừa sửa chưa
  /// xong. Nếu reload phiếu ngay lúc đó, server còn trả vị trí cũ → vị trí cũ
  /// hiện "Xong" sai cho tới lần tải sau. Vì vậy lưu lại future để handler lưu
  /// kết quả chờ nó xong trước khi reload.
  Future<void>? _pendingAssignLocation;

  InventoryCheckSaleBloc(this._repo, this._productLookupRepo, this._log)
    : super(InventoryCheckSaleState.init()) {
    on<InventoryCheckSaleEvent>((event, emit) async {
      await event.when(
        fetch: () => _onFetch(emit),
        fetchEmployees: () => _onFetchEmployees(emit),
        fetchWarehouses: () => _onFetchWarehouses(emit),
        search: (keyword) async => _onSearch(emit, keyword: keyword),
        selectEmployee: (employeeId) async =>
            _onSelectEmployee(emit, employeeId: employeeId),
        changeWarehouseFilter: (warehouseId) async =>
            _onChangeWarehouseFilter(emit, warehouseId: warehouseId),
        changeProductGroupFilter: (productGroupId) async =>
            _onChangeProductGroupFilter(emit, productGroupId: productGroupId),
        changeDateRange: (dateStart, dateEnd) =>
            _onChangeDateRange(emit, dateStart: dateStart, dateEnd: dateEnd),
        generateCode: (date) => _onGenerateCode(emit, date: date),
        save: (payload) => _onSave(emit, payload: payload),
        getById: (id) => _onGetById(emit, id: id),
        delete: (id) => _onDelete(emit, id: id),
        fetchSheet: (countId) => _onFetchSheet(emit, countId: countId),
        reloadSheet: () => _onReloadSheet(emit),
        selectLocation: (name) => _onSelectLocation(emit, name: name),
        clearLocationFilter: () => _onClearLocationFilter(emit),
        searchSheet: (keyword) async => _onSearchSheet(emit, keyword: keyword),
        filterSheet: (filter) async => _onFilterSheet(emit, filter: filter),
        filterSheetProductGroup: (groupId) async =>
            _onFilterSheetProductGroup(emit, groupId: groupId),
        saveCountDetails:
            (countId, changedItems, submittedRowKeys) => _onSaveCountDetails(
              emit,
              countId: countId,
              changedItems: changedItems,
              submittedRowKeys: submittedRowKeys,
            ),
        stageCountDetail: (edit) async => _onStageCountDetail(emit, edit: edit),
        unstageCountDetail: (rowKey) async =>
            _onUnstageCountDetail(emit, rowKey: rowKey),
        clearStagedCountDetails: () async => _onClearStagedCountDetails(emit),
        countScannedItem: (item) async => _onCountScannedItem(emit, item: item),
        findCountByCode: (code) => _onFindCountByCode(emit, code: code),
        clearScanCountResult: () => _onClearScanCountResult(emit),
        confirmComplete: (id, isComplete) =>
            _onConfirmComplete(emit, id: id, isComplete: isComplete),
      );
    });
  }

  /// Tải danh sách đợt kiểm kê theo khoảng ngày hiện tại.
  Future<void> _onFetch(Emitter<InventoryCheckSaleState> emit) async {
    emit(state.copyWith(status: BaseStateStatus.loading));

    final res = await _repo.getInventoryCountSales(
      dateStart: _formatApiDate(state.dateStart ?? DateTime.now()),
      dateEnd: _formatApiDate(state.dateEnd ?? DateTime.now()),
    );

    res.fold(
      (err) {
        _log.logE('❌ getInventoryCountSales failed: $err');
        emit(
          state.copyWith(
            status: BaseStateStatus.failed,
            message: err.getErrorMessage,
          ),
        );
      },
      (items) {
        _log.logI('✅ getInventoryCountSales success - total: ${items.length}');
        emit(state.copyWith(status: BaseStateStatus.success, items: items));
      },
    );
  }

  /// Tải danh sách nhân viên được giao kiểm kê (dùng cho sheet chọn NV).
  /// Lỗi tải NV không chặn danh sách đợt kiểm kê.
  Future<void> _onFetchEmployees(Emitter<InventoryCheckSaleState> emit) async {
    final res = await _repo.getEmployees();

    res.fold(
      (err) {
        _log.logE('❌ getInventoryCountSaleEmployees failed: $err');
        emit(state.copyWith(employees: const []));
      },
      (employees) {
        _log.logI(
          '✅ getInventoryCountSaleEmployees success - total: ${employees.length}',
        );
        emit(state.copyWith(employees: employees));
      },
    );
  }

  /// Tải danh sách kho dùng cho đợt kiểm kê (`get-warehouses`).
  /// Lỗi tải kho không chặn các chức năng khác.
  Future<void> _onFetchWarehouses(Emitter<InventoryCheckSaleState> emit) async {
    final warehouses = await loadWarehouses();

    emit(state.copyWith(warehouses: warehouses));
  }

  /// Trả về danh sách kho kiểm kê, gọi API khi chưa có dữ liệu.
  ///
  /// UI dùng hàm này thay vì đọc thẳng `state.warehouses` để không hiển thị
  /// lỗi "chưa có danh sách kho" khi API còn đang chạy. Nhiều lời gọi song
  /// song dùng chung một request, và lần gọi sau khi lỗi sẽ thử lại.
  Future<List<InventoryCheckSaleWarehouse>> loadWarehouses() {
    final cached = state.warehouses.isNotEmpty
        ? state.warehouses
        : _warehousesCache;
    if (cached.isNotEmpty) return Future.value(cached);

    final pending = _warehousesRequest;
    if (pending != null) return pending;

    final request = _fetchWarehouses();
    _warehousesRequest = request;
    return request;
  }

  Future<List<InventoryCheckSaleWarehouse>> _fetchWarehouses() async {
    try {
      final res = await _repo.getWarehouses();

      return res.fold(
        (err) {
          _log.logE('❌ getInventoryCountSaleWarehouses failed: $err');
          return const <InventoryCheckSaleWarehouse>[];
        },
        (warehouses) {
          _log.logI(
            '✅ getInventoryCountSaleWarehouses success - total: ${warehouses.length}',
          );
          _warehousesCache = warehouses;
          return warehouses;
        },
      );
    } catch (e) {
      _log.logE('❌ getInventoryCountSaleWarehouses exception: $e');
      return const <InventoryCheckSaleWarehouse>[];
    } finally {
      _warehousesRequest = null;
    }
  }

  /// Trả về danh sách nhóm sản phẩm của kho [warehouseId], gọi API khi chưa có.
  ///
  /// [warehouseId] null → lấy toàn bộ nhóm sản phẩm (bộ lọc chưa chọn kho).
  ///
  /// Giống [loadWarehouses]: nhiều lời gọi song song dùng chung một request, và
  /// lần gọi sau khi lỗi sẽ thử lại. Kết quả cũng được emit vào state để UI
  /// khác (nếu cần) đọc được.
  Future<List<InventoryCheckSaleProductGroup>> loadProductGroups(
    int? warehouseId,
  ) {
    final cached = _productGroupsCache[warehouseId];
    if (cached != null && cached.isNotEmpty) return Future.value(cached);

    final pending = _productGroupsRequests[warehouseId];
    if (pending != null) return pending;

    final request = _fetchProductGroups(warehouseId);
    _productGroupsRequests[warehouseId] = request;
    return request;
  }

  Future<List<InventoryCheckSaleProductGroup>> _fetchProductGroups(
    int? warehouseId,
  ) async {
    try {
      final res = await _repo.getProductGroups(warehouseId: warehouseId);

      return res.fold(
        (err) {
          _log.logE('❌ getProductGroupNew failed: $err');
          return const <InventoryCheckSaleProductGroup>[];
        },
        (groups) {
          _log.logI('✅ getProductGroupNew success - total: ${groups.length}');
          _productGroupsCache[warehouseId] = groups;
          return groups;
        },
      );
    } catch (e) {
      _log.logE('❌ getProductGroupNew exception: $e');
      return const <InventoryCheckSaleProductGroup>[];
    } finally {
      _productGroupsRequests.remove(warehouseId);
    }
  }

  /// Lưu từ khoá rồi lọc lại danh sách (lọc cục bộ, không gọi API).
  void _onSearch(
    Emitter<InventoryCheckSaleState> emit, {
    required String keyword,
  }) {
    emit(state.copyWith(searchKeyword: keyword.trim()));
  }

  /// Chọn nhân viên kiểm kê để lọc. `null` = không lọc theo nhân viên.
  void _onSelectEmployee(
    Emitter<InventoryCheckSaleState> emit, {
    required int? employeeId,
  }) {
    emit(state.copyWith(employeeId: employeeId));
  }

  /// Lọc theo kho. `null` = tất cả kho.
  ///
  /// Nhóm sản phẩm gắn với từng kho nên đổi kho sẽ bỏ chọn nhóm đang lọc.
  void _onChangeWarehouseFilter(
    Emitter<InventoryCheckSaleState> emit, {
    required int? warehouseId,
  }) {
    emit(state.copyWith(warehouseId: warehouseId, productGroupId: null));
  }

  /// Lọc danh sách đợt kiểm kê theo nhóm sản phẩm. `null` = tất cả nhóm.
  void _onChangeProductGroupFilter(
    Emitter<InventoryCheckSaleState> emit, {
    required int? productGroupId,
  }) {
    emit(state.copyWith(productGroupId: productGroupId));
  }

  /// Đổi khoảng ngày lọc rồi tải lại danh sách.
  Future<void> _onChangeDateRange(
    Emitter<InventoryCheckSaleState> emit, {
    required DateTime dateStart,
    required DateTime dateEnd,
  }) async {
    emit(
      state.copyWith(
        dateStart: DateTime(dateStart.year, dateStart.month, dateStart.day),
        dateEnd: DateTime(dateEnd.year, dateEnd.month, dateEnd.day),
      ),
    );
    await _onFetch(emit);
  }

  /// Sinh mã đợt kiểm kê theo ngày đã chọn.
  Future<void> _onGenerateCode(
    Emitter<InventoryCheckSaleState> emit, {
    required DateTime date,
  }) async {
    emit(state.copyWith(isGeneratingCode: true, message: null));

    final res = await _repo.generateCode(date: _formatApiDate(date));

    res.fold(
      (err) {
        _log.logE('❌ generateInventoryCountSaleCode failed: $err');
        emit(
          state.copyWith(
            isGeneratingCode: false,
            status: BaseStateStatus.failed,
            message: err.getErrorMessage,
          ),
        );
      },
      (code) {
        _log.logI('✅ generateInventoryCountSaleCode success - code: $code');
        emit(
          state.copyWith(
            isGeneratingCode: false,
            status: BaseStateStatus.success,
            message: null,
            generatedCode: code,
          ),
        );
      },
    );
  }

  /// Lưu đợt kiểm kê mới.
  Future<void> _onSave(
    Emitter<InventoryCheckSaleState> emit, {
    required InventoryCountSaleSavePayload payload,
  }) async {
    emit(
      state.copyWith(
        isSaving: true,
        saveSuccess: false,
        message: null,
        status: BaseStateStatus.loading,
      ),
    );

    final res = await _repo.saveInventoryCountSale(payload: payload);

    res.fold(
      (err) {
        _log.logE('❌ saveInventoryCountSale failed: $err');
        emit(
          state.copyWith(
            isSaving: false,
            saveSuccess: false,
            status: BaseStateStatus.failed,
            message: err.getErrorMessage,
          ),
        );
      },
      (result) {
        _log.logI('✅ saveInventoryCountSale success - id: ${result.id}');
        emit(
          state.copyWith(
            isSaving: false,
            saveSuccess: true,
            status: BaseStateStatus.success,
            message: null,
            savedResult: result,
          ),
        );
      },
    );
  }

  /// Lấy chi tiết một đợt kiểm kê (dùng để fill màn chỉnh sửa).
  Future<void> _onGetById(
    Emitter<InventoryCheckSaleState> emit, {
    required int id,
  }) async {
    emit(
      state.copyWith(
        isLoadingDetail: true,
        message: null,
        detail: null,
        status: BaseStateStatus.loading,
      ),
    );

    final res = await _repo.getInventoryCountSaleById(id: id);

    res.fold(
      (err) {
        _log.logE('❌ getInventoryCountSaleById failed: $err');
        emit(
          state.copyWith(
            isLoadingDetail: false,
            status: BaseStateStatus.failed,
            message: err.getErrorMessage,
          ),
        );
      },
      (detail) {
        _log.logI('✅ getInventoryCountSaleById success - id: ${detail.id}');
        emit(
          state.copyWith(
            isLoadingDetail: false,
            status: BaseStateStatus.success,
            message: null,
            detail: detail,
          ),
        );
      },
    );
  }

  /// Xoá một đợt kiểm kê (kèm toàn bộ chi tiết kiểm kê liên quan).
  Future<void> _onDelete(
    Emitter<InventoryCheckSaleState> emit, {
    required int id,
  }) async {
    emit(
      state.copyWith(isDeleting: true, deleteSuccess: false, deleteError: null),
    );

    final res = await _repo.deleteInventoryCountSale(id: id);

    res.fold(
      (err) {
        _log.logE('❌ deleteInventoryCountSale failed: $err');
        emit(
          state.copyWith(
            isDeleting: false,
            deleteSuccess: false,
            deleteError: err.getErrorMessage,
          ),
        );
      },
      (success) {
        _log.logI('✅ deleteInventoryCountSale success - id: $id');
        emit(
          state.copyWith(
            isDeleting: false,
            deleteSuccess: success,
            deleteError: null,
          ),
        );
      },
    );

    // Cờ thành công chỉ dùng để báo 1 lần → reset sau khi đã gán.
    emit(state.copyWith(deleteSuccess: false));
  }

  /// Lấy phiếu kiểm kê kèm danh sách sản phẩm đã kiểm kê.
  ///
  /// Dùng API `get-inventory-sheet?countId=X` — API duy nhất của kho Sale
  /// trả về Master + toàn bộ Items của đợt. Bộ lọc vị trí / nhóm sản phẩm /
  /// trạng thái đều lọc cục bộ trên danh sách này.
  Future<void> _onFetchSheet(
    Emitter<InventoryCheckSaleState> emit, {
    required int countId,
  }) async {
    emit(
      state.copyWith(
        isLoadingSheet: true,
        sheet: null,
        sheetCountId: countId,
        sheetKeyword: '',
        sheetFilter: InventoryCheckSaleSheetFilter.defaultFilter,
        scannedItemKeys: const {},
        locationFilter: null,
        // Nhóm sản phẩm chọn từ phiếu trước không còn đúng với phiếu mới.
        sheetProductGroupId: null,
      ),
    );

    await _fetchSheet(emit, countId: countId);
  }

  /// Tải lại phiếu kiểm kê y như bấm tải lại từ đầu: hiện loading và init lại
  /// toàn bộ trạng thái màn.
  ///
  /// Dùng chung handler với [InventoryCheckSaleEvent.fetchSheet] nên từ khoá, bộ
  /// lọc, vị trí đang chọn, dòng đã quét và nháp đã nhập đều bị xoá, phiếu được
  /// dựng lại từ server.
  ///
  /// Nháp bị xoá là có chủ đích: khoá nháp gắn với `AddressBox` của dòng trên
  /// server, nên sau khi gán vị trí mới (hoặc reload) nháp cũ trỏ tới dòng
  /// không còn tồn tại — giữ lại chỉ tạo ra số liệu "mồ côi" hiển thị sai.
  Future<void> _onReloadSheet(Emitter<InventoryCheckSaleState> emit) async {
    final countId = state.sheetCountId ?? state.sheet?.master?.id;
    if (countId == null || countId <= 0) return;

    /// Nhóm sản phẩm đang xem thuộc phạm vi màn (2 tab hay 3 tab), không phải
    /// trạng thái phiên làm việc → giữ lại và gán lại sau khi phiếu về, vì
    /// `_onFetchSheet` xoá nó.
    final productGroupId = state.sheetProductGroupId;
    await _onFetchSheet(emit, countId: countId);
    if (productGroupId != null) {
      emit(state.copyWith(sheetProductGroupId: productGroupId));
    }
  }

  /// Chọn một vị trí cụ thể (hoặc "Chưa có vị trí") để lọc sản phẩm.
  ///
  /// [name] = `null` → bỏ lọc. Chọn vị trí cũng đặt lại bộ lọc trạng thái
  /// cho tab sản phẩm theo tình trạng của vị trí đó: vị trí đã xong mở với
  /// "Đã kiểm", chưa xong mở với mặc định "Chưa kiểm" (xem
  /// [InventoryCheckSaleState.sheetFilterForLocation]) — người dùng vẫn đổi
  /// được bằng sheet bộ lọc sau khi vào tab sản phẩm.
  Future<void> _onSelectLocation(
    Emitter<InventoryCheckSaleState> emit, {
    required String? name,
  }) async {
    emit(
      state.copyWith(
        locationFilter: name,
        sheetFilter: state.sheetFilterForLocation(name),
      ),
    );
  }

  /// Bỏ lọc theo vị trí → xem toàn bộ sản phẩm của đợt.
  Future<void> _onClearLocationFilter(
    Emitter<InventoryCheckSaleState> emit,
  ) async {
    emit(state.copyWith(locationFilter: null));
  }

  /// Tải bảng sản phẩm kiểm kê của đợt đang xem.
  Future<void> _fetchSheet(
    Emitter<InventoryCheckSaleState> emit, {
    int? countId,
    bool silent = false,
  }) async {
    final targetCountId =
        countId ?? state.sheetCountId ?? state.sheet?.master?.id;
    if (targetCountId == null || targetCountId <= 0) return;

    // Đánh dấu lần tải này → bỏ qua kết quả nếu đã có request mới hơn.
    final requestId = ++_sheetRequestId;

    // Silent reload (vd. sau khi lưu vị trí) giữ nguyên danh sách, chỉ đánh
    // dấu cờ riêng để tab Sản phẩm hiện indicator; tab Vị trí bỏ qua cờ này.
    emit(
      state.copyWith(
        isLoadingSheet: !silent && state.isLoadingSheet == false
            ? true
            : state.isLoadingSheet,
        isSilentReloadingSheet: silent,
      ),
    );

    final res = await _repo.getInventoryCountSaleSheet(countId: targetCountId);

    // Request mới hơn đã được gửi → kết quả này không còn đúng, bỏ qua để
    // không ghi đè danh sách đúng bằng dữ liệu cũ.
    if (requestId != _sheetRequestId) return;

    await res.fold(
      (err) async {
        _log.logE('❌ getInventoryCountSaleSheet failed: $err');
        if (emit.isDone) return;
        emit(
          state.copyWith(isLoadingSheet: false, isSilentReloadingSheet: false),
        );
      },
      (sheet) async {
        _log.logI(
          '✅ getInventoryCountSaleSheet success - items: ${sheet.items.length}',
        );
        final warehouseId = sheet.master?.warehouseId ?? state.warehouseId;
        // Silent-reload sau khi lưu vị trí chỉ cần phiếu mới; cây vị trí
        // không đổi nên giữ nguyên bản đã tải thay vì gọi lại API.
        final locations = silent || warehouseId == null
            ? state.warehouseLocations
            : await _loadWarehouseLocations(warehouseId);
        if (requestId != _sheetRequestId || emit.isDone) return;
        emit(
          state.copyWith(
            isLoadingSheet: false,
            isSilentReloadingSheet: false,
            sheet: sheet,
            allSheetItems: sheet.items,
            warehouseLocations: locations,
            productLocations: _productLocationsFromSheet(sheet.items),
          ),
        );
      },
    );
  }

  /// Gom các dòng phiếu thành bản đồ `ProductSaleID → vị trí` (không gọi API).
  ///
  /// Phiếu đã trả một dòng cho mỗi cặp `(ProductSaleID, LocationID)`, nên
  /// "Vị trí khác" và picker chỉ cần đọc từ đây thay vì gọi
  /// `get-product-locations` cho từng sản phẩm khi vào màn hình.
  Map<int, List<SaleProductLocation>> _productLocationsFromSheet(
    List<InventoryCountSaleSheetItem> items,
  ) {
    final result = <int, List<SaleProductLocation>>{};
    for (final item in items) {
      final productId = item.productSaleId;
      final locationId = item.locationId;
      if (productId == null || productId <= 0 || locationId == null || locationId <= 0) {
        continue;
      }
      result.putIfAbsent(productId, () => []).add(
        SaleProductLocation(
          locationId: locationId,
          locationName: item.locationName ?? item.addressBox,
          locationQty: item.locationQty,
        ),
      );
    }
    return result;
  }

  /// Tải sơ đồ vị trí kho để khớp mã tem quét (dãy/tầng/kệ/ô) với ô trong phiếu.
  Future<List<SaleLocationNode>> _loadWarehouseLocations(
    int warehouseId,
  ) async {
    final res = await _productLookupRepo.getLocations(warehouseId: warehouseId);
    return res.fold((err) {
      _log.logE('❌ getLocations failed: $err');
      return state.warehouseLocations;
    }, (locations) => locations);
  }

  /// Tìm kiếm trong danh sách sản phẩm của phiếu (lọc cục bộ).
  void _onSearchSheet(
    Emitter<InventoryCheckSaleState> emit, {
    required String keyword,
  }) {
    emit(state.copyWith(sheetKeyword: keyword.trim()));
  }

  /// Đổi bộ lọc sắp xếp danh sách sản phẩm của phiếu (lọc cục bộ).
  ///
  /// [filter] null = không lọc (hiển thị tất cả).
  void _onFilterSheet(
    Emitter<InventoryCheckSaleState> emit, {
    required InventoryCheckSaleSheetFilter? filter,
  }) {
    emit(state.copyWith(sheetFilter: filter));
  }

  /// Format ngày theo `yyyy-MM-dd` đúng format API `get-all` yêu cầu.
  String _formatApiDate(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

  /// Lọc danh sách sản phẩm của phiếu theo nhóm sản phẩm.
  ///
  /// [groupId] null = không lọc theo nhóm sản phẩm.
  void _onFilterSheetProductGroup(
    Emitter<InventoryCheckSaleState> emit, {
    required int? groupId,
  }) {
    emit(state.copyWith(sheetProductGroupId: groupId));
  }

  /// Lưu kết quả kiểm kê thực tế cho các dòng sản phẩm trong phiếu.
  Future<void> _onSaveCountDetails(
    Emitter<InventoryCheckSaleState> emit, {
    required int countId,
    required List<Map<String, dynamic>> changedItems,
    List<String> submittedRowKeys = const [],
  }) async {
    // Reset trạng thái lần trước để listener luôn nhận thông báo mới.
    emit(
      state.copyWith(
        saveCountDetailsSuccess: false,
        status: BaseStateStatus.success,
        message: null,
      ),
    );

    final res = await _repo.saveCountDetails(
      countId: countId,
      changedItems: changedItems,
    );

    var succeeded = false;

    res.fold(
      (err) {
        _log.logE('❌ saveCountDetails failed: $err');
        emit(
          state.copyWith(
            status: BaseStateStatus.failed,
            message: err.getErrorMessage,
          ),
        );
      },
      (success) {
        _log.logI('✅ saveCountDetails success - count: ${changedItems.length}');
        succeeded = success;
      },
    );

    if (!succeeded) return;

    // Đã lưu lên server → xoá đúng các dòng nháp vừa gửi để không gửi trùng,
    // giữ lại nháp của vị trí khác chưa xác nhận.
    final remainingEdits = Map<String, InventoryCountSaleStagedEdit>.from(
      state.stagedCountEdits,
    );
    if (submittedRowKeys.isNotEmpty) {
      remainingEdits.removeWhere((key, _) => submittedRowKeys.contains(key));
    } else {
      remainingEdits.clear();
    }
    final remainingScans = submittedRowKeys.isEmpty
        ? const <String>{}
        : state.scannedItemKeys
              .where((key) => !submittedRowKeys.contains(key))
              .toSet();
    emit(
      state.copyWith(
        stagedCountEdits: remainingEdits,
        scannedItemKeys: remainingScans,
      ),
    );

    // Báo thành công trước để UI thoát về tab "Vị trí" (xem `_switchTab`),
    // rồi mới tải lại phiếu: cây danh sách vị trí vì thế được reload ngay khi
    // người dùng đã ở trong tab đó, không phải reload "chìm" lúc còn ở tab
    // sản phẩm.
    emit(
      state.copyWith(
        saveCountDetailsSuccess: true,
        status: BaseStateStatus.success,
        message: null,
      ),
    );
    // Cờ thành công chỉ dùng để báo 1 lần → hạ xuống trước khi tải lại để
    // thông báo không bị lặp khi phiếu mới về.
    emit(state.copyWith(saveCountDetailsSuccess: false));

    /// Chờ lần gán vị trí đang chạy xong (nếu có) rồi mới tải lại phiếu: gán vị
    /// trí và lưu kết quả kiểm kê là 2 request song song, reload sớm sẽ đọc
    /// phải dữ liệu vị trí cũ và hiển thị vị trí cũ là "Xong".
    final pendingAssign = _pendingAssignLocation;
    if (pendingAssign != null) await pendingAssign;

    // Đồng bộ lại dữ liệu đã kiểm kê rồi đưa màn về trạng thái init: bảng sản
    // phẩm, tiến độ theo vị trí và 3 nhóm vị trí đều được dựng lại từ server.
    // Gọi sau khi UI đã nhận cờ thành công để reload chạy khi người dùng đã ở
    // tab vị trí (xem `_switchTab`).
    await _onReloadSheet(emit);
  }

  /// Cập nhật nháp kết quả kiểm kê của 1 dòng sản phẩm.
  ///
  /// Chỉ lưu trong state, chưa gửi lên server — server chỉ nhận dữ liệu khi
  /// người dùng bấm "Xác nhận đã kiểm vị trí".
  ///
  /// Nếu người dùng đã xác nhận picker ([InventoryCountSaleStagedEdit.hasPickedLocations])
  /// thì gán đúng danh sách vị trí đã tick cho sản phẩm ngay: API
  /// `assign-product-locations` với `replaceExisting: true` và `locationIds`
  /// chính là danh sách đó (cộng thêm các ô cũ nằm ngoài sơ đồ không tick được),
  /// nên bỏ tick ô nào là ô đó được loại bỏ. Nháp được emit trước khi gọi API
  /// để danh sách hiển thị vị trí mới ngay, và phiếu **không** được tải lại sau
  /// khi gán — tải lại sẽ làm `AddressBox` đổi, khoá nháp đổi theo và dòng biến
  /// mất khỏi bộ lọc vị trí đang xem.
  Future<void> _onStageCountDetail(
    Emitter<InventoryCheckSaleState> emit, {
    required InventoryCountSaleStagedEdit edit,
  }) async {
    /// Lần xác nhận trước → không gọi lại API nếu không đổi.
    final previous = state.stagedCountEdits[edit.rowKey];

    emit(
      state.copyWith(
        stagedCountEdits: {...state.stagedCountEdits, edit.rowKey: edit},
      ),
    );

    if (!edit.hasPickedLocations ||
        (_sameIds(
              previous?.hasPickedLocations == true
                  ? previous!.pickedLocationIds
                  : null,
              edit.pickedLocationIds,
            ) &&
            _sameQuantities(
              previous?.hasPickedLocations == true
                  ? previous!.pickedLocationQuantities
                  : null,
              edit.pickedLocationQuantities,
            ))) {
      return;
    }

    // Bật indicator ngay khi bắt đầu lưu vị trí: tab Sản phẩm hiện loading
    // trong lúc chờ API gán vị trí + reload phiếu, thay vì đứng yên tới khi
    // reload bắt đầu mới thấy indicator. Tab Vị trí bỏ qua cờ này (silent).
    emit(state.copyWith(isSilentReloadingSheet: true));

    final pickedIds = edit.pickedLocationIds;
    final assign = _assignLocation(emit, edit: edit, pickedIds: pickedIds);
    _pendingAssignLocation = assign;
    try {
      await assign;
    } finally {
      if (identical(_pendingAssignLocation, assign)) {
        _pendingAssignLocation = null;
      }
    }
  }

  static bool _sameIds(List<int>? a, List<int>? b) {
    if (a == null || b == null) return false;
    return a.length == b.length && a.every(b.contains);
  }

  /// So sánh 2 map phân bổ thủ công theo vị trí.
  static bool _sameQuantities(Map<int, double>? a, Map<int, double>? b) {
    if (a == null || b == null) return false;
    if (a.length != b.length) return false;
    for (final entry in a.entries) {
      if (((b[entry.key] ?? 0) - entry.value).abs() > 0.000001) return false;
    }
    return true;
  }

  /// Gán danh sách vị trí (cũ + mới) cho sản phẩm của dòng nháp [edit].
  ///
  /// API cần `inventoryIDs` nên phải tra bản ghi tồn tương ứng `ProductSaleID`
  /// từ danh sách tồn của kho; `LocationIDs` trên bản ghi tồn chính là các vị
  /// trí cũ cần giữ lại. Lỗi ở bước này chỉ báo cho người dùng và bỏ vị trí vừa
  /// chọn khỏi nháp (giữ số lượng / ghi chú) để không hiển thị vị trí chưa
  /// thực sự được gán.
  Future<void> _assignLocation(
    Emitter<InventoryCheckSaleState> emit, {
    required InventoryCountSaleStagedEdit edit,
    required List<int> pickedIds,
  }) async {
    final warehouseId = state.sheet?.master?.warehouseId ?? state.warehouseId;
    if (warehouseId == null) {
      _failAssignLocation(
        emit,
        edit: edit,
        message: 'Chưa xác định được kho của đợt kiểm kê',
      );
      return;
    }

    final inventoriesRes = await _productLookupRepo.getInventoriesForAssign(
      warehouseId: warehouseId,
    );

    final inventories = inventoriesRes.fold((err) {
      _log.logE('❌ get-inventories-for-assign failed: $err');
      return const <SaleAssignInventory>[];
    }, (data) => data);

    /// Các bản ghi tồn khớp sản phẩm này — giống hệt cách màn chuyển đổi vị
    /// trí lấy dòng tồn đã chọn: mỗi bản ghi tồn là một dòng trong payload,
    /// `inventoryIDs`/`productSaleIDs` suy ra từ đúng các dòng đó.
    final matchedInventories = <SaleAssignInventory>[];
    final seenInventoryIds = <int>{};
    for (final inventory in inventories) {
      final inventoryId = inventory.inventoryId;
      if (inventory.productSaleId != edit.productSaleId ||
          inventoryId == null ||
          inventoryId <= 0 ||
          !seenInventoryIds.add(inventoryId)) {
        continue;
      }
      matchedInventories.add(inventory);
    }

    if (matchedInventories.isEmpty) {
      _log.logW(
        '⚠️ Không tìm thấy bản ghi tồn cho ProductSaleID ${edit.productSaleId}',
      );
      _failAssignLocation(
        emit,
        edit: edit,
        message: 'Không tìm thấy bản ghi tồn của sản phẩm để gán vị trí mới',
      );
      return;
    }

    /// Đúng danh sách vị trí người dùng xác nhận trong picker (khử trùng id
    /// để payload không gửi cùng `LocationID` nhiều lần), không gộp thêm vị
    /// trí cũ nào — trùng khớp `effectiveLocationIds` ở `_onConfirmAssign` bên
    /// chuyển đổi vị trí. Với `replaceExisting: true`, bỏ tick ô nào là ô đó
    /// bị gỡ trên server.
    final locationIds = {...pickedIds}.toList();

    /// Dựng `locationQuantities` y hệt `_buildAssignLocationQuantities` bên
    /// chuyển đổi vị trí:
    /// - đã nhập đủ phân bổ thủ kho cho mọi vị trí: gửi đúng số đã nhập,
    ///   không phụ thuộc `TotalQuantityLast` của bản ghi tồn (sheet phân
    ///   bổ chốt tổng theo `InventoryQuantity` của phiếu — hai nguồn tồn
    ///   lệch nhau mà vẫn dùng `hasStock` để quyết định đường đi thì số
    ///   phân bổ bị bỏ qua, API nhận toàn `quantity = 0` và vẫn báo thành
    ///   công nên `LocationQty` trên server không lên);
    /// - còn tồn + từ 2 vị trí mà chưa nhập đủ: chặn, không gọi API
    ///   (như `hasIncompleteAllocations`);
    /// - còn lại: gọi `get-product-locations` cho từng bản ghi tồn để lấy
    ///   `LocationQty` ô cũ rồi suy phân bổ bằng
    ///   [buildSaleAssignLocationQuantities] với tồn của đúng bản ghi đó.
    /// Lỗi dựng phân bổ thì gửi `locationQuantities: null` để vẫn gán được
    /// vị trí theo payload cũ.
    List<SaleAssignLocationQuantity>? locationQuantities;
    try {
      final quantities = <SaleAssignLocationQuantity>[];
      final manualQuantities = edit.pickedLocationQuantities;
      for (final item in matchedInventories) {
        final hasManualQuantities =
            locationIds.isNotEmpty &&
            locationIds.every(manualQuantities.containsKey);
        if (hasManualQuantities) {
          for (final locationId in locationIds) {
            quantities.add(
              SaleAssignLocationQuantity(
                inventoryId: item.inventoryId,
                productSaleId: item.productSaleId,
                locationId: locationId,
                quantity: manualQuantities[locationId] ?? 0,
              ),
            );
          }
          continue;
        }

        final sheetTotalQuantity = edit.totalQuantityLastActual > 0
            ? edit.totalQuantityLastActual
            : edit.inventoryQuantity.toDouble();
        final requiresManualAllocation =
            locationIds.length >= 2 && sheetTotalQuantity > 0;
        if (requiresManualAllocation) {
          _failAssignLocation(
            emit,
            edit: edit,
            message:
                'Cần nhập phân bổ số lượng tại ${locationIds.length} vị trí: '
                'tổng phải đúng bằng số tồn $sheetTotalQuantity',
          );
          return;
        }

        final existingQuantities = <int, double>{};
        final linksRes = await _productLookupRepo.getProductLocations(
          warehouseId: warehouseId,
          productSaleId: item.productSaleId,
          inventoryId: item.inventoryId,
        );
        linksRes.fold((_) {}, (links) {
          for (final link in links) {
            final id = link.locationId;
            final qty = link.locationQty;
            if (id != null && id > 0 && qty != null) {
              existingQuantities[id] = qty;
            }
          }
        });
        quantities.addAll(
          buildSaleAssignLocationQuantities(
            inventoryId: item.inventoryId,
            productSaleId: item.productSaleId,
            // Tổng phân bổ lấy từ phiếu (`TotalQuantityLastActual` lưu trong
            // nháp): bản ghi tồn có thể lệch với phiếu (vd phiếu 40 nhưng
            // `TotalQuantityLast` chỉ 20) — dùng bản ghi tồn sẽ gán thiếu
            // một nửa vào vị trí đích duy nhất.
            totalQuantity: sheetTotalQuantity,
            effectiveLocationIds: locationIds,
            existingQuantities: existingQuantities,
          ),
        );
      }
      locationQuantities = quantities.isEmpty ? null : quantities;
    } catch (_) {
      locationQuantities = null;
    }

    final res = await _productLookupRepo.assignProductLocations(
      warehouseId: warehouseId,
      inventoryIds: [for (final item in matchedInventories) item.inventoryId!],
      // Giống màn chuyển đổi vị trí: suy từ chính các dòng tồn đã khớp
      // (đã lọc ProductSaleID == edit.productSaleId) thay vì chỉ tin vào
      // edit.productSaleId — payload chụp thực tế cho thấy danh sách này
      // bị rỗng trong khi locationQuantities vẫn có productSaleID, khiến
      // server không khớp được dòng đầu kỳ nên LocationQty không lên.
      // Fallback sang locationQuantities rồi mới tới edit.productSaleId.
      productSaleIds: () {
        final ids = <int>{
          for (final item in matchedInventories)
            if (item.productSaleId != null && item.productSaleId! > 0)
              item.productSaleId!,
          ...saleAssignProductSaleIdsFromQuantities(locationQuantities),
        };
        if (ids.isEmpty && edit.productSaleId > 0) ids.add(edit.productSaleId);
        return ids.toList(growable: false);
      }(),
      locationIds: locationIds,

      /// Luôn thay thế vị trí cũ bằng danh sách đã xác nhận.
      replaceExisting: true,

      /// Phân bổ tồn đầu kỳ theo từng vị trí (MD mục 4.6).
      locationQuantities: locationQuantities,
    );

    var succeeded = false;
    res.fold(
      (err) {
        _log.logE('❌ assign-product-locations failed: $err');
        _failAssignLocation(emit, edit: edit, message: err.getErrorMessage);
      },
      (_) {
        succeeded = true;
        _log.logI(
          '✅ assign-product-locations success - productSaleId: '
          '${edit.productSaleId}, locationIds: $locationIds',
        );
      },
    );

    if (!succeeded || emit.isDone) return;

    // Gán vị trí xong → silent-reload phiếu (không hiện loading) để tab sản
    // phẩm và tab vị trí đều đồng bộ vị trí mới từ server. Vẫn giữ nguyên bộ
    // lọc đang xem (`locationFilter`, nhóm sản phẩm, từ khoá).
    await _fetchSheet(emit, silent: true);

    // `AddressBox` đổi trên server → khoá nháp cũ (`rowKey`) không còn khớp
    // dòng mới. Bỏ nháp cũ của dòng vừa đổi vị trí; nếu nháp đó có nhập số
    // lượng thì ánh xạ sang khoá mới để không mất số lượng chưa lưu.
    final current = state.stagedCountEdits[edit.rowKey];
    if (current == null) return;

    final remaining = Map<String, InventoryCountSaleStagedEdit>.from(
      state.stagedCountEdits,
    )..remove(edit.rowKey);

    InventoryCountSaleSheetItem? movedItem;
    for (final item in state.allSheetItems) {
      if (item.productSaleId == edit.productSaleId) {
        movedItem = item;
        break;
      }
    }

    if (movedItem != null && current.hasQuantity) {
      final newKey = movedItem.stagedKey;
      remaining[newKey] = InventoryCountSaleStagedEdit(
        rowKey: newKey,
        itemId: movedItem.id ?? current.itemId,
        productSaleId: current.productSaleId,
        quantityActual: current.quantityActual,
        hasQuantity: current.hasQuantity,
        note: current.note,
        locationId: movedItem.locationId ?? current.locationId,
        inventoryQuantity: movedItem.numberInStore,
        totalQuantityLastActual:
            movedItem.totalQuantityLastActual ?? current.totalQuantityLastActual,
        isComplete: current.isComplete,
        pickedLocationIds: current.pickedLocationIds,
        pickedLocationLabels: current.pickedLocationLabels,
        pickedLocationQuantities: current.pickedLocationQuantities,
        hasPickedLocations: current.hasPickedLocations,
      );
    }

    emit(state.copyWith(stagedCountEdits: remaining));
  }

  /// Báo lỗi gán vị trí cho người dùng, giữ nguyên nháp để có thể thử lại.
  void _failAssignLocation(
    Emitter<InventoryCheckSaleState> emit, {
    required InventoryCountSaleStagedEdit edit,
    required String message,
  }) {
    emit(
      state.copyWith(
        status: BaseStateStatus.failed,
        message: message,
        isSilentReloadingSheet: false,
        stagedCountEdits: {...state.stagedCountEdits, edit.rowKey: edit},
      ),
    );
  }

  /// Xoá nháp của 1 dòng sản phẩm.
  void _onUnstageCountDetail(
    Emitter<InventoryCheckSaleState> emit, {
    required String rowKey,
  }) {
    if (!state.stagedCountEdits.containsKey(rowKey)) return;

    final edits = Map<String, InventoryCountSaleStagedEdit>.from(
      state.stagedCountEdits,
    )..remove(rowKey);
    emit(state.copyWith(stagedCountEdits: edits));
  }

  /// Xoá toàn bộ nháp kết quả kiểm kê.
  void _onClearStagedCountDetails(Emitter<InventoryCheckSaleState> emit) {
    if (state.stagedCountEdits.isEmpty) return;
    emit(state.copyWith(stagedCountEdits: const {}));
  }

  /// Đánh dấu sản phẩm vừa quét là đã quét và đưa card lên đầu danh sách.
  ///
  /// Không cộng số lượng: số lượng thực tế chỉ được nhập qua bottom sheet khi
  /// bấm vào card, tránh việc quét nhầm làm sai tồn đã kiểm.
  void _onCountScannedItem(
    Emitter<InventoryCheckSaleState> emit, {
    required InventoryCountSaleSheetItem item,
  }) {
    final rowKey = item.stagedKey;

    // Đưa khoá vừa quét xuống cuối Set (Set giữ thứ tự chèn) để UI hiển thị
    // card mới quét nhất lên đầu danh sách, kể cả khi quét lại cùng sản phẩm.
    final scanned = <String>{
      ...state.scannedItemKeys.where((key) => key != rowKey),
      rowKey,
    };

    emit(state.copyWith(scannedItemKeys: scanned));
  }

  /// Tìm đợt kiểm kê theo mã đợt vừa quét (barcode/QR in trên phiếu).
  ///
  /// Ưu tiên tìm trong danh sách đợt đang hiển thị; nếu không có (đợt nằm
  /// ngoài khoảng ngày đang lọc) thì tải danh sách rộng hơn để tìm lại.
  Future<void> _onFindCountByCode(
    Emitter<InventoryCheckSaleState> emit, {
    required String code,
  }) async {
    final scannedCode = code.trim();
    if (scannedCode.isEmpty) return;

    final matched = _matchCountByCode(state.items, scannedCode);
    if (matched != null) {
      _log.logI('✅ findCountByCode success - code: $scannedCode');
      emit(
        state.copyWith(openedCountFromScan: matched, scanCountMessage: null),
      );
      return;
    }

    // Đợt kiểm kê có thể nằm ngoài khoảng ngày đang lọc → tải rộng hơn.
    final res = await _repo.getInventoryCountSales(
      dateStart: _formatApiDate(
        DateTime.now().subtract(const Duration(days: 365)),
      ),
      dateEnd: _formatApiDate(DateTime.now().add(const Duration(days: 365))),
    );

    res.fold(
      (err) {
        _log.logE('❌ findCountByCode failed: $err');
        emit(
          state.copyWith(
            openedCountFromScan: null,
            scanCountMessage:
                'Không tìm thấy đợt kiểm kê với mã "$scannedCode"',
          ),
        );
      },
      (items) {
        final found = _matchCountByCode(items, scannedCode);
        if (found == null) {
          _log.logW('⚠️ findCountByCode not found - code: $scannedCode');
          emit(
            state.copyWith(
              openedCountFromScan: null,
              scanCountMessage:
                  'Không tìm thấy đợt kiểm kê với mã "$scannedCode"',
            ),
          );
          return;
        }
        _log.logI('✅ findCountByCode success - code: $scannedCode');
        emit(
          state.copyWith(openedCountFromScan: found, scanCountMessage: null),
        );
      },
    );
  }

  /// Tìm đợt kiểm kê có mã đợt khớp chính xác [code] (không phân biệt hoa
  /// thường).
  InventoryCountSaleItem? _matchCountByCode(
    List<InventoryCountSaleItem> items,
    String code,
  ) {
    final target = code.toLowerCase();
    for (final item in items) {
      if ((item.code ?? '').trim().toLowerCase() == target) return item;
    }
    return null;
  }

  /// Xoá cờ đợt kiểm kê đã mở từ quét + thông báo quét.
  Future<void> _onClearScanCountResult(
    Emitter<InventoryCheckSaleState> emit,
  ) async {
    emit(state.copyWith(openedCountFromScan: null, scanCountMessage: null));
  }

  /// Xác nhận hoàn thành / mở lại một đợt kiểm kê.
  ///
  /// [isComplete] = `true` → hoàn thành (cache số lượng tồn kho & mượn),
  /// `false` → mở lại (số lượng tính động theo dữ liệu kho hiện thời).
  Future<void> _onConfirmComplete(
    Emitter<InventoryCheckSaleState> emit, {
    required int id,
    required bool isComplete,
  }) async {
    // Reset trạng thái lần trước để listener luôn nhận thông báo mới.
    emit(
      state.copyWith(
        confirmCompleteSuccess: false,
        confirmCompleteMessage: null,
        confirmCompleteError: null,
      ),
    );

    final res = await _repo.confirmComplete(id: id, isComplete: isComplete);

    var succeeded = false;

    res.fold(
      (err) {
        _log.logE('❌ confirmComplete failed: $err');
        emit(
          state.copyWith(
            confirmCompleteSuccess: false,
            confirmCompleteError: err.getErrorMessage,
          ),
        );
      },
      (detail) {
        _log.logI(
          '✅ confirmComplete success - id: $id, isComplete: $isComplete',
        );
        succeeded = true;
        emit(
          state.copyWith(
            confirmCompleteSuccess: true,
            confirmCompleteMessage: isComplete
                ? 'Xác nhận hoàn thành đợt kiểm kê thành công!'
                : 'Mở lại đợt kiểm kê thành công!',
            confirmCompleteError: null,
          ),
        );
      },
    );

    if (!succeeded) return;

    // Cờ thành công chỉ dùng để báo 1 lần → reset sau khi đã gán.
    emit(state.copyWith(confirmCompleteSuccess: false));
  }
}
