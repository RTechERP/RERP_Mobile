import 'package:dartz/dartz.dart';

import '../../../../../../../../../../base/network/errors/error.dart';
import '../datasource/model/part_list_model.dart';

abstract class MaterialCategoryRepo {
  Future<Either<BaseError, List<PartListModel>>> getPartList({
    required int projectId,
    required int projectPartListVersionId,
    required int projectTypeId,
    String keyword = '',
  });

  /// Huỷ duyệt mới (TBP) cho 1 vật tư.
  /// Trả về [Unit] khi thành công, [BaseError] khi thất bại.
  Future<Either<BaseError, Unit>> cancelApproveNew(PartListModel item);

  /// Duyệt mới (TBP) cho 1 vật tư — flow 2 bước:
  /// 1. Gọi API check để xác thực điều kiện nghiệp vụ.
  /// 2. Nếu message trả về == "Đã xử lý thành công!" thì gọi tiếp API duyệt.
  /// Trả về [Unit] khi thành công, [BaseError] khi thất bại (kèm message backend).
  Future<Either<BaseError, Unit>> approveNew(PartListModel item);

  /// Duyệt / huỷ duyệt tích xanh cho 1 vật tư.
  /// isFix=true  → duyệt tích xanh.
  /// isFix=false → huỷ duỷ duyệt tích xanh.
  Future<Either<BaseError, Unit>> approveFix(
    PartListModel item, {
    required bool isFix,
  });

  /// Duyệt / huỷ duyệt TBP cho nhiều vật tư cùng lúc.
  ///
  /// [approved] = true → duyệt, false → huỷ duyệt. Backend nhận mảng id nên
  /// gọi 1 lần cho cả lô.
  Future<Either<BaseError, Unit>> approveTBP({
    required List<int> partListIds,
    required bool approved,
  });

  /// Yêu cầu chuyển kho cho nhiều vật tư sang kho [warehouseCode].
  /// Trả về [Unit] khi thành công, [BaseError] khi thất bại.
  Future<Either<BaseError, Unit>> requestExportTransfer({
    required String warehouseCode,
    required List<PartListModel> items,
  });
}
