part of 'borrow_history_bloc.dart';

/// State của màn lịch sử mượn sản phẩm (cá nhân).
@CopyWith()
class BorrowHistoryState extends BaseBlocState {
  /// Danh sách phiếu mượn / trả sản phẩm từ API.
  final List<BorrowHistoryItem> items;

  /// Từ khoá đang tìm kiếm (rỗng = không lọc).
  final String searchKeyword;

  /// Các trạng thái phiếu đang lọc (`1` = đang mượn, `4` = đăng ký trả).
  final List<int> statuses;

  /// Khoảng ngày đang lọc.
  final DateTime? dateStart;
  final DateTime? dateEnd;

  /// Đang tải lại danh sách mà không thay thế list bằng màn loading.
  final bool isRefreshing;

  /// Đang gọi API đăng ký trả sản phẩm.
  final bool isReturning;

  /// Số lần đăng ký trả đã hoàn tất — dùng để UI chờ kết quả.
  final int returnRound;

  /// Thông báo lỗi của lần đăng ký trả gần nhất.
  final String? returnMessage;

  /// Id các phiếu đang được chọn để đăng ký trả.
  final Set<int> selectedIds;

  /// Tổng số phiếu đang đăng ký trả trong lượt hiện tại (dùng để hiện tiến trình).
  final int returnTotal;

  /// Số phiếu đã đăng ký trả thành công trong lượt hiện tại.
  final int returnedCount;

  /// Số phiếu đăng ký trả thất bại trong lượt hiện tại.
  final int returnFailedCount;

  const BorrowHistoryState({
    required super.status,
    super.message,
    this.items = const [],
    this.searchKeyword = '',
    this.statuses = const [1],
    this.dateStart,
    this.dateEnd,
    this.isRefreshing = false,
    this.isReturning = false,
    this.returnRound = 0,
    this.returnMessage,
    this.selectedIds = const {},
    this.returnTotal = 0,
    this.returnedCount = 0,
    this.returnFailedCount = 0,
  });

  /// Mặc định lọc từ ngày hiện tại của 6 năm trước đến hôm nay.
  factory BorrowHistoryState.init() {
    final now = DateTime.now();
    return BorrowHistoryState(
      status: BaseStateStatus.init,
      dateStart: DateTime(now.year - 6, now.month, now.day),
      dateEnd: now,
    );
  }

  /// Danh sách phiếu sau khi lọc cục bộ theo từ khoá.
  ///
  /// Lọc theo: mã sản phẩm, mã nội bộ, tên sản phẩm, nhà sản xuất, mã QR,
  /// serial và dự án.
  List<BorrowHistoryItem> get visibleItems {
    final keyword = searchKeyword.toLowerCase().trim();
    if (keyword.isEmpty) return items;

    return items
        .where(
          (item) =>
              (item.productCode ?? '').toLowerCase().contains(keyword) ||
              (item.productCodeRtc ?? '').toLowerCase().contains(keyword) ||
              (item.productName ?? '').toLowerCase().contains(keyword) ||
              (item.maker ?? '').toLowerCase().contains(keyword) ||
              (item.productQrCode ?? '').toLowerCase().contains(keyword) ||
              (item.serial ?? '').toLowerCase().contains(keyword) ||
              (item.serialNumber ?? '').toLowerCase().contains(keyword) ||
              (item.project ?? '').toLowerCase().contains(keyword),
        )
        .toList();
  }

  /// Các phiếu có thể chọn để đăng ký trả.
  ///
  /// Phiếu đã ở trạng thái `Đăng ký trả` thì không được chọn lần nữa.
  List<BorrowHistoryItem> get selectableVisibleItems => visibleItems
      .where((item) => !item.isReturnRegistered)
      .toList();

  /// Đang có ít nhất một bộ lọc đang áp dụng hay không.
  bool get hasFilter => searchKeyword.trim().isNotEmpty || !_isDefaultStatus;

  /// Trạng thái đang lọc có khác mặc định (chỉ đang mượn) hay không.
  bool get _isDefaultStatus {
    if (statuses.length != 1) return true;
    return !statuses.contains(1);
  }

  /// Đã chọn đủ tất cả phiếu có thể chọn đang hiển thị hay chưa.
  bool get isAllSelected {
    final selectable = selectableVisibleItems;
    if (selectable.isEmpty) return false;
    return selectable.every((item) => selectedIds.contains(item.id ?? 0));
  }

  /// Đang ở chế độ chọn nhiều phiếu hay chưa (có ít nhất 1 phiếu được chọn).
  bool get isSelectionMode => selectedIds.isNotEmpty;

  @override
  List get props => [
    status,
    message,
    items,
    searchKeyword,
    statuses,
    dateStart,
    dateEnd,
    isRefreshing,
    isReturning,
    returnRound,
    returnMessage,
    selectedIds,
    returnTotal,
    returnedCount,
    returnFailedCount,
  ];
}
