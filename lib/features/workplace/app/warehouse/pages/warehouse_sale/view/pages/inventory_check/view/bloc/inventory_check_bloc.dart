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

  /// Mã lần tải bảng sản phẩm gần nhất.
  ///
  /// Dùng để loại bỏ kết quả của request cũ: khi người dùng đổi vị trí lúc
  /// đang tải, request mới (lọc theo vị trí) và request cũ (không lọc) có thể
  /// hoàn tất sai thứ tự → chỉ giữ kết quả của request mới nhất, nếu không
  /// danh sách sẽ bị ghi đè bằng dữ liệu của vị trí cũ.
  int _sheetRequestId = 0;

  /// Mã lần đếm số liệu 3 nhóm vị trí gần nhất (xem [_sheetRequestId]).
  int _locationCountsRequestId = 0;

  InventoryCheckSaleBloc(this._repo, this._log)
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
        changeDateRange: (dateStart, dateEnd) =>
            _onChangeDateRange(emit, dateStart: dateStart, dateEnd: dateEnd),
        generateCode: (date) => _onGenerateCode(emit, date: date),
        save: (payload) => _onSave(emit, payload: payload),
        getById: (id) => _onGetById(emit, id: id),
        delete: (id) => _onDelete(emit, id: id),
        fetchSheet: (countId) => _onFetchSheet(emit, countId: countId),
        fetchLocationProgress:
            (countId, warehouseId, modulaLocationId, keyword) =>
                _onFetchLocationProgress(
                  emit,
                  countId: countId,
                  warehouseId: warehouseId,
                  modulaLocationId: modulaLocationId,
                  keyword: keyword,
                ),
        selectLocationScope: (group) => _onSelectLocationScope(emit, group),
        selectProductLocation: (productLocationId) => _onSelectProductLocation(
          emit,
          productLocationId: productLocationId,
        ),
        selectModulaLocation: (modulaLocationId) =>
            _onSelectModulaLocation(emit, modulaLocationId: modulaLocationId),
        selectModulaLocationDetail: (detailId) =>
            _onSelectModulaLocationDetail(emit, detailId: detailId),
        clearLocationFilter: () => _onClearLocationFilter(emit),
        searchSheet: (keyword) async => _onSearchSheet(emit, keyword: keyword),
        filterSheet: (filter) async => _onFilterSheet(emit, filter: filter),
        fetchProductGroupsRtc: (warehouseId, warehouseType) =>
            _onFetchProductGroupsRtc(
              emit,
              warehouseId: warehouseId,
              warehouseType: warehouseType,
            ),
        filterSheetProductGroup: (groupId) async =>
            _onFilterSheetProductGroup(emit, groupId: groupId),
        saveCountDetails: (countId, changedItems) => _onSaveCountDetails(
          emit,
          countId: countId,
          changedItems: changedItems,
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
  void _onChangeWarehouseFilter(
    Emitter<InventoryCheckSaleState> emit, {
    required int? warehouseId,
  }) {
    emit(state.copyWith(warehouseId: warehouseId));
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
  /// Dùng API `get-inventory-sheet-mobile` để hỗ trợ lọc theo vị trí kho &
  /// vị trí Modula (mặc định -1 = lấy tất cả).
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
      ),
    );

    // Tải bảng sản phẩm + đếm số theo 3 nhóm vị trí song song để 3 ô
    // "Tiến độ theo vị trí" có số liệu ngay khi vào màn.
    await Future.wait([
      _fetchSheetMobile(emit, countId: countId),
      _fetchLocationCounts(emit, countId: countId),
    ]);
  }

  /// Lấy tiến độ kiểm kê theo vị trí kho & vị trí Modula.
  ///
  /// Trả về 3 danh sách: vị trí kho, tủ Modula cha, ô Modula chi tiết —
  /// mỗi danh sách kèm số tổng / đã kiểm / chưa kiểm.
  Future<void> _onFetchLocationProgress(
    Emitter<InventoryCheckSaleState> emit, {
    required int countId,
    int warehouseId = 0,
    int modulaLocationId = -1,
    String? keyword,
  }) async {
    emit(state.copyWith(isLoadingLocationProgress: true));

    final res = await _repo.getLocationProgressMobile(
      countId: countId,
      warehouseId: warehouseId,
      modulaLocationId: modulaLocationId,
      keyword: keyword,
    );

    res.fold(
      (err) {
        _log.logE('❌ getLocationProgressMobile failed: $err');
        emit(state.copyWith(isLoadingLocationProgress: false));
      },
      (progress) {
        _log.logI(
          '✅ getLocationProgressMobile success - '
          'locations: ${progress.productLocations.length}, '
          'modulaGroups: ${progress.modulaLocationGroups.length}, '
          'modulaDetails: ${progress.modulaLocations.length}',
        );
        emit(
          state.copyWith(
            isLoadingLocationProgress: false,
            locationProgress: progress,
          ),
        );
      },
    );
  }

  /// Đồng bộ lại dữ liệu đã kiểm kê sau khi lưu: bảng sản phẩm + tiến độ theo
  /// vị trí + số sản phẩm 3 nhóm vị trí.
  ///
  /// Chỉ gọi khi dữ liệu thực sự thay đổi (lưu kết quả kiểm kê) — không gọi
  /// mỗi lần chuyển tab để tránh dội request vô ích.
  Future<void> _reloadAfterSave(
    Emitter<InventoryCheckSaleState> emit, {
    required int countId,
  }) async {
    await _fetchSheetMobile(emit);
    await _onFetchLocationProgress(emit, countId: countId);
    await _fetchLocationCounts(emit, countId: countId);
  }

  /// Chọn nhóm vị trí (1 trong 3 ô của card "Tiến độ theo vị trí") để lọc
  /// danh sách sản phẩm.
  ///
  /// - [InventoryLocationSaleGroup.noLocation] → sản phẩm chưa có vị trí kho lẫn
  ///   vị trí Modula (API: `productLocationId = 0` + `modulaLocationId = 0`).
  /// - [InventoryLocationSaleGroup.productLocation] → toàn bộ sản phẩm của đợt.
  /// - [InventoryLocationSaleGroup.modula] → sản phẩm đang có vị trí Modula.
  ///
  /// Nhóm [InventoryLocationSaleGroup.modula] không có tham số API tương ứng
  /// ("có vị trí Modula"), nên bloc tải toàn bộ sản phẩm rồi lọc ở client
  /// theo `ModulaLocationName`.
  Future<void> _onSelectLocationScope(
    Emitter<InventoryCheckSaleState> emit,
    InventoryLocationSaleGroup group,
  ) async {
    switch (group) {
      case InventoryLocationSaleGroup.noLocation:
        emit(
          state.copyWith(
            locationScope: group,
            productLocationId: 0,
            modulaLocationId: 0,
            modulaLocationDetailId: null,
          ),
        );
      case InventoryLocationSaleGroup.productLocation:
        emit(
          state.copyWith(
            locationScope: group,
            productLocationId: null,
            modulaLocationId: null,
            modulaLocationDetailId: null,
          ),
        );
      case InventoryLocationSaleGroup.modula:
        emit(
          state.copyWith(
            locationScope: group,
            productLocationId: null,
            modulaLocationId: null,
            modulaLocationDetailId: null,
          ),
        );
    }
    await _fetchSheetMobile(emit);
  }

  /// Chọn vị trí kho → tải lại bảng sản phẩm đã lọc theo vị trí đó.
  ///
  /// [productLocationId] = `null` → bỏ lọc vị trí kho.
  Future<void> _onSelectProductLocation(
    Emitter<InventoryCheckSaleState> emit, {
    required int? productLocationId,
  }) async {
    emit(
      state.copyWith(
        productLocationId: productLocationId,
        // Chọn vị trí kho thì bỏ lọc Modula (tránh lọc AND quá chặt).
        modulaLocationId: null,
        modulaLocationDetailId: null,
      ),
    );
    await _fetchSheetMobile(emit);
  }

  /// Chọn tủ Modula → tải lại bảng sản phẩm đã lọc theo tủ đó.
  Future<void> _onSelectModulaLocation(
    Emitter<InventoryCheckSaleState> emit, {
    required int? modulaLocationId,
  }) async {
    emit(
      state.copyWith(
        modulaLocationId: modulaLocationId,
        // Chọn tủ cha thì bỏ lọc ô chi tiết.
        modulaLocationDetailId: null,
        productLocationId: null,
      ),
    );
    await _fetchSheetMobile(emit);
  }

  /// Chọn ô Modula chi tiết → tải lại bảng sản phẩm đã lọc theo ô đó.
  ///
  /// Theo quy ước của API `get-inventory-sheet-mobile`, khi chọn ô chi tiết thì
  /// chỉ truyền `modulaLocationDetailId`, còn `modulaLocationId` giữ ở -1
  /// (bỏ lọc). Truyền cả 2 tham số sẽ khiến API ghép điều kiện AND và lọc
  /// quá chặt.
  ///
  /// [detailId] là id ô chi tiết. `null` → bỏ lọc.
  Future<void> _onSelectModulaLocationDetail(
    Emitter<InventoryCheckSaleState> emit, {
    required int? detailId,
  }) async {
    emit(
      state.copyWith(
        modulaLocationDetailId: detailId,
        // Chọn ô chi tiết thì bỏ lọc tủ cha và vị trí kho.
        modulaLocationId: null,
        productLocationId: null,
      ),
    );
    await _fetchSheetMobile(emit);
  }

  /// Bỏ lọc theo vị trí → tải lại toàn bộ sản phẩm của đợt.
  Future<void> _onClearLocationFilter(
    Emitter<InventoryCheckSaleState> emit,
  ) async {
    emit(
      state.copyWith(
        productLocationId: null,
        modulaLocationId: null,
        modulaLocationDetailId: null,
      ),
    );
    await _fetchSheetMobile(emit);
  }

  /// Tải bảng sản phẩm kiểm kê theo bộ lọc vị trí hiện tại.
  ///
  /// Dùng API `get-inventory-sheet-mobile` với quy ước:
  /// - `null` → -1 (bỏ lọc), `0` → chưa có vị trí, `> 0` → vị trí cụ thể.
  Future<void> _fetchSheetMobile(
    Emitter<InventoryCheckSaleState> emit, {
    int? countId,
  }) async {
    final targetCountId =
        countId ?? state.sheetCountId ?? state.sheet?.master?.id;
    if (targetCountId == null || targetCountId <= 0) return;

    // Đánh dấu lần tải này → bỏ qua kết quả nếu đã có request mới hơn.
    final requestId = ++_sheetRequestId;

    emit(state.copyWith(isLoadingSheet: true));

    final res = await _repo.getInventorySheetMobile(
      countId: targetCountId,
      keyword: state.sheetKeyword.isEmpty ? null : state.sheetKeyword,
      productGroupId: state.sheetProductGroupId,
      productLocationId: state.productLocationId ?? -1,
      modulaLocationId: state.modulaLocationId ?? -1,
      modulaLocationDetailId: state.modulaLocationDetailId ?? -1,
    );

    // Request mới hơn đã được gửi → kết quả này không còn đúng với bộ lọc
    // hiện tại, bỏ qua để không ghi đè danh sách đúng bằng dữ liệu cũ.
    if (requestId != _sheetRequestId) return;

    res.fold(
      (err) {
        _log.logE('❌ getInventorySheetMobile failed: $err');
        emit(state.copyWith(isLoadingSheet: false));
      },
      (sheet) {
        _log.logI(
          '✅ getInventorySheetMobile success - items: ${sheet.items.length}',
        );
        emit(state.copyWith(isLoadingSheet: false, sheet: sheet));
      },
    );
  }

  /// Tải danh sách sản phẩm dùng làm nguồn đếm cho 3 ô "Tiến độ theo vị trí".
  ///
  /// Gọi API `get-inventory-sheet-mobile` với từng bộ lọc để số hiển thị khớp
  /// chính xác với danh sách sản phẩm mà người dùng sẽ thấy khi bấm vào ô.
  ///
  /// - Chưa có → `productLocationId=0` + `modulaLocationId=0`.
  /// - Kho → không lọc (toàn bộ đợt).
  /// - Modula → lọc ở client theo `ModulaLocationName` (API không có tham số
  ///   "có vị trí Modula").
  ///
  /// Chỉ gọi khi dữ liệu thực sự thay đổi (mở màn / lưu kết quả kiểm kê) —
  /// không gọi mỗi lần chuyển tab để tránh dội request vô ích.
  Future<void> _fetchLocationCounts(
    Emitter<InventoryCheckSaleState> emit, {
    required int countId,
  }) async {
    // Đánh dấu lần đếm này → bỏ qua kết quả nếu đã có lần đếm mới hơn.
    final requestId = ++_locationCountsRequestId;

    emit(state.copyWith(isLoadingLocationCounts: true));

    // 2 request chạy song song: sản phẩm "chưa có vị trí" + toàn bộ đợt.
    final results = await Future.wait([
      _repo.getInventorySheetMobile(
        countId: countId,
        productLocationId: 0,
        modulaLocationId: 0,
      ),
      _repo.getInventorySheetMobile(countId: countId),
    ]);

    // Đã có lần đếm mới hơn → bỏ qua kết quả cũ.
    if (requestId != _locationCountsRequestId) return;

    final noLocationItems = results[0]
        .getOrElse(() => const InventoryCountSaleSheet())
        .items;
    final allItems = results[1]
        .getOrElse(() => const InventoryCountSaleSheet())
        .items;

    emit(
      state.copyWith(
        isLoadingLocationCounts: false,
        allSheetItems: allItems,
        noLocationSheetItems: noLocationItems,
      ),
    );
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

  /// Lọc danh sách sản phẩm của phiếu theo nhóm sản phẩm (hãng).
  ///
  /// [groupId] null = không lọc theo nhóm sản phẩm.
  void _onFilterSheetProductGroup(
    Emitter<InventoryCheckSaleState> emit, {
    required int? groupId,
  }) {
    emit(state.copyWith(sheetProductGroupId: groupId));
  }

  /// Tải nhóm sản phẩm RTC để bổ sung sản phẩm vào phiếu kiểm kê.
  Future<void> _onFetchProductGroupsRtc(
    Emitter<InventoryCheckSaleState> emit, {
    required int warehouseId,
    required int warehouseType,
  }) async {
    emit(state.copyWith(isLoadingProductGroupsRtc: true));

    final res = await _repo.getProductGroupRtcNew(
      warehouseId: warehouseId,
      warehouseType: warehouseType,
    );

    res.fold(
      (err) {
        _log.logE('❌ getProductGroupRtcNew failed: $err');
        emit(
          state.copyWith(
            isLoadingProductGroupsRtc: false,
            productGroupsRtcWarehouseId: warehouseId,
            message: err.getErrorMessage,
          ),
        );
      },
      (groups) {
        _log.logI('✅ getProductGroupRtcNew success - total: ${groups.length}');
        emit(
          state.copyWith(
            isLoadingProductGroupsRtc: false,
            productGroupsRtc: groups,
            productGroupsRtcWarehouseId: warehouseId,
          ),
        );
      },
    );
  }

  /// Lưu kết quả kiểm kê thực tế cho các dòng sản phẩm trong phiếu.
  Future<void> _onSaveCountDetails(
    Emitter<InventoryCheckSaleState> emit, {
    required int countId,
    required List<Map<String, dynamic>> changedItems,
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

    // Đã lưu lên server → xoá nháp để không gửi trùng.
    emit(state.copyWith(stagedCountEdits: const {}, scannedItemKeys: const {}));

    // Đồng bộ lại dữ liệu đã kiểm kê: bảng sản phẩm + tiến độ theo vị trí +
    // số sản phẩm 3 nhóm vị trí (chỉ gọi lúc này vì dữ liệu vừa thay đổi).
    await _reloadAfterSave(emit, countId: countId);

    // Báo thành công → UI chuyển sang tab "Vị trí" (xem `_switchTab`).
    emit(
      state.copyWith(
        saveCountDetailsSuccess: true,
        status: BaseStateStatus.success,
        message: null,
      ),
    );
  }

  /// Cập nhật nháp kết quả kiểm kê của 1 dòng sản phẩm.
  ///
  /// Chỉ lưu trong state, chưa gửi lên server — server chỉ nhận dữ liệu khi
  /// người dùng bấm "Xác nhận đã kiểm vị trí".
  void _onStageCountDetail(
    Emitter<InventoryCheckSaleState> emit, {
    required InventoryCountSaleStagedEdit edit,
  }) {
    emit(
      state.copyWith(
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

  /// Cộng 1 vào số lượng thực tế của sản phẩm vừa quét (ghi vào nháp) và đánh
  /// dấu đã quét để card được đưa lên đầu danh sách.
  ///
  /// - Chưa có nháp → bắt đầu từ số lượng thực tế đang hiển thị trên phiếu.
  /// - Đã có nháp → cộng tiếp trên nháp để quét lại cùng mã vẫn tăng đúng.
  /// - Ghi chú sẵn có trong nháp được giữ nguyên.
  void _onCountScannedItem(
    Emitter<InventoryCheckSaleState> emit, {
    required InventoryCountSaleSheetItem item,
  }) {
    final productRtcId = item.productRtcId;
    final rowKey = item.stagedKey;

    // Đưa khoá vừa quét xuống cuối Set (Set giữ thứ tự chèn) để UI hiển thị
    // card mới quét nhất lên đầu danh sách, kể cả khi quét lại cùng sản phẩm.
    final scanned = <String>{
      ...state.scannedItemKeys.where((key) => key != rowKey),
      rowKey,
    };

    if (productRtcId == null) {
      emit(state.copyWith(scannedItemKeys: scanned));
      return;
    }

    final current = state.stagedCountEdits[rowKey];
    final nextQuantity =
        (current?.quantityActual ?? item.quantityActual ?? 0) + 1;

    final edits = Map<String, InventoryCountSaleStagedEdit>.of(
      state.stagedCountEdits,
    );
    edits[rowKey] = InventoryCountSaleStagedEdit(
      rowKey: rowKey,
      itemId: item.id ?? current?.itemId ?? 0,
      productRtcId: productRtcId,
      quantityActual: nextQuantity,
      note: current?.note ?? '',
    );

    emit(state.copyWith(scannedItemKeys: scanned, stagedCountEdits: edits));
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
