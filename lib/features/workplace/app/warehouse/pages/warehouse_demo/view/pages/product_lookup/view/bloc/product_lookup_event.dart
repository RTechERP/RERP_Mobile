part of 'product_lookup_bloc.dart';

@freezed
class ProductLookupEvent with _$ProductLookupEvent {
  /// Tải (hoặc tải lại) cây kệ / giá / vị trí cùng toàn bộ sản phẩm kho.
  const factory ProductLookupEvent.fetch() = _Fetch;

  /// Lọc theo từ khoá (mã / tên SP, serial, mã QR, mã vị trí).
  const factory ProductLookupEvent.search(String keyword) = _Search;

  /// Áp dụng bộ lọc vị trí đã chọn trong drawer (Kệ → Giá → Vị trí).
  ///
  /// Giá trị `null` ở mỗi cấp nghĩa là "không lọc ở cấp đó".
  /// [onlyUnassigned] = true → chỉ lấy sản phẩm chưa gán ô vị trí nào.
  const factory ProductLookupEvent.applyLocationFilter({
    required int? rackId,
    required int? shelfId,
    required int? locationId,
    @Default(false) bool onlyUnassigned,
  }) = _ApplyLocationFilter;

  /// Áp dụng bộ lọc từ bottom sheet (Kệ / Giá / Vị trí / từ khoá).
  ///
  /// Giá trị `null` ở mỗi cấp nghĩa là "không lọc ở cấp đó".
  const factory ProductLookupEvent.applyFilter({
    required int? rackId,
    required int? shelfId,
    required int? locationId,
    required String keyword,
  }) = _ApplyFilter;
}
