part of 'borrow_return_qr_bloc.dart';

/// State của màn đăng ký trả có quét QR.
///
/// Mỗi phiếu (sản phẩm) có state quét riêng biệt — người dùng bấm vào phiếu nào
/// thì phần quét / nhập tay sẽ thao tác trên đúng phiếu đó.
@CopyWith()
class BorrowReturnQrState extends BaseBlocState {
  /// Danh sách sản phẩm cần quét QR để đăng ký trả.
  final List<BorrowReturnItem> items;

  /// Danh sách vị trí trong kho — dùng để đối chiếu mã QR vị trí.
  final List<BorrowReturnLocation> locations;

  /// Mã QR sản phẩm đã quét của từng phiếu (key = khoá phiếu).
  ///
  /// Vắng mặt = phiếu đó chưa quét mã QR sản phẩm.
  final Map<int, String> scannedProductCodes;

  /// Id vị trí đã quét của từng phiếu (key = khoá phiếu).
  final Map<int, int> scannedLocationIds;

  /// Mã vị trí đã quét của từng phiếu (key = khoá phiếu) — để hiển thị.
  final Map<int, String> scannedLocationTexts;

  /// Thông báo kết quả quét gần nhất — hiển thị bằng snackbar.
  final String? scanMessage;

  /// Thông báo quét gần nhất là lỗi hay thông tin.
  final bool isScanMessageError;

  /// Số lần phát sinh thông báo quét — tăng mỗi lần có thông báo mới.
  ///
  /// Dùng để UI nhận biết có thông báo mới cần hiển thị.
  final int scanMessageRound;

  /// Khoá phiếu đang được chọn để quét.
  final int? selectedItemId;

  /// Lỗi khi bấm đăng ký trả.
  final String? submitError;

  /// Đang gọi API đăng ký trả.
  final bool isReturning;

  /// Tổng số sản phẩm đang đăng ký trả trong lượt hiện tại.
  final int returnTotal;

  /// Số sản phẩm đã đăng ký trả thành công trong lượt hiện tại.
  final int returnedCount;

  /// Số sản phẩm đăng ký trả thất bại trong lượt hiện tại.
  final int returnFailedCount;

  /// Thông báo lỗi của lượt đăng ký trả gần nhất.
  final String? returnMessage;

  /// Số lần đăng ký trả đã hoàn tất — dùng để UI chờ kết quả.
  final int returnRound;

  const BorrowReturnQrState({
    required super.status,
    super.message,
    this.items = const [],
    this.locations = const [],
    this.scannedProductCodes = const {},
    this.scannedLocationIds = const {},
    this.scannedLocationTexts = const {},
    this.scanMessage,
    this.isScanMessageError = false,
    this.scanMessageRound = 0,
    this.selectedItemId,
    this.submitError,
    this.isReturning = false,
    this.returnTotal = 0,
    this.returnedCount = 0,
    this.returnFailedCount = 0,
    this.returnMessage,
    this.returnRound = 0,
  });

  /// Sản phẩm đang được chọn (null = chưa chọn).
  BorrowReturnItem? get selectedItem {
    final id = selectedItemId;
    if (id == null) return null;

    for (final item in items) {
      if (item.key == id) return item;
    }
    return null;
  }

  /// Phiếu chưa quét đủ cả mã QR sản phẩm và mã QR vị trí.
  List<BorrowReturnItem> get pendingItems => items
      .where((item) => !isItemReady(item.key))
      .toList();

  /// Số sản phẩm đã quét đủ cả 2 loại mã.
  int get readyCount => items.where((item) => isItemReady(item.key)).length;

  /// Phiếu này đã quét đủ mã QR sản phẩm + mã QR vị trí hay chưa.
  bool isItemReady(int itemKey) =>
      scannedProductCodes.containsKey(itemKey) &&
      scannedLocationIds.containsKey(itemKey);

  /// Đã quét đủ mã QR sản phẩm cho tất cả sản phẩm hay chưa.
  bool get isAllProductScanned =>
      items.isNotEmpty &&
      items.every((item) => scannedProductCodes.containsKey(item.key));

  /// Đã quét đủ mã QR vị trí cho tất cả sản phẩm hay chưa.
  bool get isAllLocationScanned =>
      items.isNotEmpty &&
      items.every((item) => scannedLocationIds.containsKey(item.key));

  /// Có thể bấm đăng ký trả hay chưa.
  bool get canSubmit => items.isNotEmpty && pendingItems.isEmpty;

  @override
  List get props => [
    status,
    message,
    items,
    locations,
    scannedProductCodes,
    scannedLocationIds,
    scannedLocationTexts,
    scanMessage,
    isScanMessageError,
    scanMessageRound,
    selectedItemId,
    submitError,
    isReturning,
    returnTotal,
    returnedCount,
    returnFailedCount,
    returnMessage,
    returnRound,
  ];
}
