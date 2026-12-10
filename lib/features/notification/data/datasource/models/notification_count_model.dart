import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_count_model.freezed.dart';
part 'notification_count_model.g.dart';

/// Số lượng biên bản tài sản cá nhân chưa xác nhận.
///
/// Response của `/Assets/get-quantity-unapprove`:
/// `{"data":[{"TotalUnapproved":0}]}`.
@freezed
class AssetUnapproveQuantity with _$AssetUnapproveQuantity {
  const factory AssetUnapproveQuantity({
    @JsonKey(name: 'TotalUnapproved') int? totalUnapproved,
  }) = _AssetUnapproveQuantity;

  factory AssetUnapproveQuantity.fromJson(Map<String, dynamic> json) =>
      _$AssetUnapproveQuantityFromJson(json);
}
