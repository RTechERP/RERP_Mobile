// Date: 10/12/2026
// Nội dung/Chức năng: Quy tắc duyệt biên bản bàn giao / thu hồi tài sản -
// gom về một chỗ để card danh sách và màn hình chi tiết không hiển thị lệch nhau.

import 'package:flutter/material.dart';

import '../../../../../../../../../common/app_theme/index.dart';
import '../../data/datasource/models/personal_asset_model.dart';

/// Nhãn + màu trạng thái duyệt của một biên bản.
class PropertyApprovalStatus {
  const PropertyApprovalStatus(this.label, this.color);

  final String label;
  final Color color;
}

/// Quy tắc xác định ai được duyệt biên bản ở từng bước.
///
/// Cả card danh sách và màn hình chi tiết đều dùng extension này, nên chỉ cần
/// sửa một chỗ khi nghiệp vụ duyệt thay đổi.
extension PersonalPropertyApprovalX on PersonalPropertyItem {
  /// Phòng HR - được duyệt bước HR.
  static const int hrDepartmentId = 6;

  /// Phòng Kế toán - được duyệt bước Kế toán.
  static const int accountantDepartmentId = 5;

  /// Mã loại biên bản thu hồi tài sản (`AssetCategory`).
  static const int recallCategory = 3;

  /// [employeeId] có phải người nhận của biên bản này không.
  ///
  /// `ReceiverID` của API chính là mã nhân viên (cùng đơn vị với
  /// `User.employeeId`, cũng là tham số `receiverID` của API đếm số chưa duyệt).
  bool isReceiver(int? employeeId) =>
      employeeId != null && receiverId != null && receiverId == employeeId;

  /// Có phải biên bản thu hồi tài sản không.
  ///
  /// Nhận diện bằng mã loại của filter trong màn hình, và dự phòng bằng tên
  /// loại vì API có thể trả mã khác nhau giữa các môi trường.
  bool get isRecall =>
      assetCategory == recallCategory ||
      (assetCategoryText?.toLowerCase().contains('thu hồi') ?? false);

  /// HR đã duyệt chưa.
  bool get isHrApproved => isApproved ?? false;

  /// Có hiện nút xác nhận / huỷ xác nhận ở bước "Bản thân" không.
  ///
  /// Chỉ ẩn khi HR đã duyệt (kết quả đã chốt). Khi còn chờ HR thì luôn hiện
  /// cả 2 nút, kể cả sau khi đã xác nhận, để người dùng còn huỷ được.
  bool get canConfirmPersonal => !isHrApproved;

  /// Nút "Duyệt" ở bước Bản thân có bấm được không (chưa xác nhận).
  bool get canApprovePersonalStep =>
      canConfirmPersonal && !(isApprovedPersonalProperty ?? false);

  /// Nút "Huỷ duyệt" ở bước Bản thân có bấm được không (đã xác nhận).
  bool get canCancelPersonalStep =>
      canConfirmPersonal && (isApprovedPersonalProperty ?? false);

  /// Còn được duyệt bước HR không.
  bool canApproveHr(int? departmentId) =>
      departmentId == hrDepartmentId && !(isApproved ?? false);

  /// Còn được duyệt bước Kế toán không.
  bool canApproveAccountant(int? departmentId) =>
      departmentId == accountantDepartmentId && !(isApproveAccountant ?? false);

  /// Trạng thái duyệt hiển thị trên card và header chi tiết.
  ///
  /// Null-safe: các cờ từ API có thể null (biên bản chưa duyệt bước nào).
  PropertyApprovalStatus get approvalStatus {
    final personal = isApprovedPersonalProperty ?? false;
    final accountant = isApproveAccountant ?? false;

    if (personal && accountant) {
      return const PropertyApprovalStatus(
        'Đã duyệt',
        AppColors.stateSuccessColor,
      );
    }
    if (personal) {
      return const PropertyApprovalStatus(
        'Chờ Kế toán',
        AppColors.stateWarningColor,
      );
    }
    return const PropertyApprovalStatus('Chờ duyệt', AppColors.stateInfoColor);
  }
}
