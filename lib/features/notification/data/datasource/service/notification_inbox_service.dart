import 'package:injectable/injectable.dart';

import '../../../../../../base/network/dio/dio_base_api_service.dart';
import '../../../../../../base/network/models/base_data.dart';
import '../../../../../../common/constants.dart';
import '../models/notification_count_model.dart';

/// Gọi các API đếm số việc cần xử lý cho chuông thông báo.
///
/// Chỉ lo phần giao tiếp mạng và bóc JSON; không chứa logic nghiệp vụ.
/// Mọi API thông báo mới nên được thêm vào đây để cả feature dùng chung
/// một service.
@injectable
class NotificationInboxService extends DioBaseApiService {
  NotificationInboxService(super.dio);

  /// Số biên bản tài sản cá nhân chưa xác nhận.
  ///
  /// GET `/Assets/get-quantity-unapprove?dateStart=&dateEnd=&receiverID=&assetCategory=`
  /// - [dateStart], [dateEnd]: khoảng ngày lọc biên bản (`yyyy-MM-dd`).
  /// - [receiverId]: 0 = tất cả người nhận.
  /// - [assetCategory]: -1 = tất cả loại biên bản.
  Future<BaseData<List<AssetUnapproveQuantity>>> getAssetUnapproveQuantity({
    required String dateStart,
    required String dateEnd,
    required int receiverId,
    required int assetCategory,
  }) {
    return get<BaseData<List<AssetUnapproveQuantity>>>(
      ApiEndPoint.getAssetUnapproveQuantity,
      query: {
        'dateStart': dateStart,
        'dateEnd': dateEnd,
        'receiverID': receiverId,
        'assetCategory': assetCategory,
      },
      parser: (json) => BaseData<List<AssetUnapproveQuantity>>.fromJson(
        json as Map<String, dynamic>,
        _parseQuantities,
      ),
    );
  }

  /// Bóc danh sách số lượng từ `data`.
  ///
  /// API có thể trả mảng phẳng `[{"TotalUnapproved":4}]` hoặc lồng thêm một
  /// lớp `[[{"TotalUnapproved":4}]]` như các endpoint `/Assets` khác, nên
  /// nhận cả hai dạng.
  static List<AssetUnapproveQuantity> _parseQuantities(Object? data) {
    if (data is! List) return const [];
    final rows = data.isNotEmpty && data.first is List
        ? data.first as List
        : data;
    return rows
        .whereType<Map<String, dynamic>>()
        .map(AssetUnapproveQuantity.fromJson)
        .toList();
  }
}
