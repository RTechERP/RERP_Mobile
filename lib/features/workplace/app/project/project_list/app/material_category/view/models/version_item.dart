import 'package:flutter/material.dart';

/// Trạng thái Sử dụng của Phiên bản (dựa vào `IsActive`).
enum VersionUsageStatus {
  inUse,
  archived,
  unknown;

  String get label {
    switch (this) {
      case VersionUsageStatus.inUse:
        return 'Đang dùng';
      case VersionUsageStatus.archived:
        return 'Lưu trữ';
      case VersionUsageStatus.unknown:
        return '--';
    }
  }
}

/// Trạng thái Duyệt của Phiên bản (dựa vào `IsApproved`).
enum VersionApprovalStatus {
  pending,
  approved,
  rejected,
  unknown;

  String get label {
    switch (this) {
      case VersionApprovalStatus.approved:
        return 'Đã duyệt';
      case VersionApprovalStatus.pending:
        return 'Chờ duyệt';
      case VersionApprovalStatus.rejected:
        return 'Từ chối';
      case VersionApprovalStatus.unknown:
        return '--';
    }
  }
}

/// Trạng thái duyệt TBP của Phiên bản (dựa vào `IsApprovedTBP`).
enum VersionTbpStatus {
  pending,
  approved,
  rejected,
  unknown;

  String get label {
    switch (this) {
      case VersionTbpStatus.approved:
        return 'TBP đã duyệt';
      case VersionTbpStatus.pending:
        return 'Chờ duyệt TBP';
      case VersionTbpStatus.rejected:
        return 'Từ chối TBP';
      case VersionTbpStatus.unknown:
        return '--';
    }
  }
}

/// Loại phiên bản - xác định từ request isPO.
enum VersionType {
  solutionVersion,
  poVersion;

  String get label {
    switch (this) {
      case VersionType.solutionVersion:
        return 'GP';
      case VersionType.poVersion:
        return 'PO';
    }
  }
}

/// Model hiển thị một Phiên bản (Version).
class VersionItem {
  const VersionItem({
    required this.id,
    required this.code,
    required this.description,
    required this.usage,
    required this.approval,
    required this.type,
    required this.projectTypeName,
    required this.fullNameCreated,
    this.projectTypeId,
    this.statusVersionText,
    this.stt = 0,
    this.codeNew,
    this.createdDate,
    this.updatedDate,
    this.tbpApprover,
    this.tbpApprovedDate,
    this.projectSolutionId,
    this.projectId,
    this.tbpStatus = VersionTbpStatus.unknown,
    this.departmentName,
    this.versionName,
    this.customerDemand,
    this.scopeIncluded,
    this.scopeExcluded,
    this.contentError,
    this.isProblem = false,
    this.isConsumable = false,
    this.customerPriceCost = 0,
  });

  final int id;
  final String code;
  final String description;
  final VersionUsageStatus usage;
  final VersionApprovalStatus approval;
  final VersionType type;

  /// Tên danh mục (API: `ProjectTypeName`) — dùng để gom nhóm phiên bản.
  final String projectTypeName;
  final String fullNameCreated;

  /// Loại dự án (lấy từ `ProjectTypeID` API), dùng để gọi `PartlistTypeID`.
  final int? projectTypeId;

  /// Text mô tả trạng thái version từ API (VD: "Giải pháp").
  final String? statusVersionText;

  /// Số thứ tự.
  final int stt;

  /// Mã hiển thị mới (VD: "Điện - V1 - Giải pháp").
  final String? codeNew;

  final String? createdDate;
  final String? updatedDate;

  /// Người duyệt TBP (lấy từ API `ApprovedTBPID` + lookup tên).
  final String? tbpApprover;

  /// Ngày duyệt TBP.
  final String? tbpApprovedDate;

  final int? projectSolutionId;
  final int? projectId;

  /// Trạng thái duyệt TBP (API: `IsApprovedTBP`).
  final VersionTbpStatus tbpStatus;

  /// Tên phòng ban (API: `DepartmentName`).
  final String? departmentName;

  /// Tên phiên bản (API: `VersionName`).
  final String? versionName;

  /// Nhu cầu khách hàng (API: `CustomerDemand`).
  final String? customerDemand;

  /// Phạm vi bao gồm (API: `ScopeIncluded`).
  final String? scopeIncluded;

  /// Phạm vi loại trừ (API: `ScopeExcluded`).
  final String? scopeExcluded;

  /// Nội dung phát sinh (API: `ContentError`).
  final String? contentError;

  /// Có phát sinh hay không (API: `IsProblem`).
  final bool isProblem;

  /// Đã duyệt chốt danh mục vật tư hay không (API: `IsConsumable`).
  final bool isConsumable;

  /// Chi phí khách hàng (API: `CustomerPriceCost`).
  final double customerPriceCost;
}

/// Mapping màu cho status chip tab Phiên bản.
class VersionStatusColors {
  static Color colorForUsage(VersionUsageStatus s) {
    switch (s) {
      case VersionUsageStatus.inUse:
        return const Color(0xFF16A34A);
      case VersionUsageStatus.archived:
        return const Color(0xFF92400E);
      case VersionUsageStatus.unknown:
        return const Color(0xFF6B7280);
    }
  }

  static Color colorForApproval(VersionApprovalStatus s) {
    switch (s) {
      case VersionApprovalStatus.approved:
        return const Color(0xFF16A34A);
      case VersionApprovalStatus.pending:
        return const Color(0xFFF59E0B);
      case VersionApprovalStatus.rejected:
        return const Color(0xFFDC2626);
      case VersionApprovalStatus.unknown:
        return const Color(0xFF6B7280);
    }
  }

  static Color colorForTbp(VersionTbpStatus s) {
    switch (s) {
      case VersionTbpStatus.approved:
        return const Color(0xFF0D9488);
      case VersionTbpStatus.pending:
        return const Color(0xFFF59E0B);
      case VersionTbpStatus.rejected:
        return const Color(0xFFDC2626);
      case VersionTbpStatus.unknown:
        return const Color(0xFF6B7280);
    }
  }
}
