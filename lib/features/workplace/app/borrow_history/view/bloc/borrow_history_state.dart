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

  const BorrowHistoryState({
    required super.status,
    super.message,
    this.items = const [],
    this.searchKeyword = '',
    this.statuses = const [1, 4],
    this.dateStart,
    this.dateEnd,
    this.isRefreshing = false,
  });

  /// Mặc định lọc 1 năm gần nhất (tính từ hôm nay).
  factory BorrowHistoryState.init() {
    final now = DateTime.now();
    return BorrowHistoryState(
      status: BaseStateStatus.init,
      dateStart: DateTime(now.year - 1, now.month, now.day),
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

  /// Đang có ít nhất một bộ lọc đang áp dụng hay không.
  bool get hasFilter => searchKeyword.trim().isNotEmpty || !_isDefaultStatus;

  /// Trạng thái đang lọc có khác mặc định (đang mượn + đăng ký trả) hay không.
  bool get _isDefaultStatus {
    if (statuses.length != 2) return true;
    return !statuses.contains(1) || !statuses.contains(4);
  }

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
  ];
}
