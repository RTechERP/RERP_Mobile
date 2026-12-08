class DepartmentGroups {
  /// ===== DEPARTMENT =====
  static const tech = [2, 11, 12, 13, 24, 25, 26, 27];
  static const agv = [9, 10];
  static const lrtk = [23];
  static const sale = [3, 12, 28, 29, 30];
  static const hr = [6, 22];
  static const marketing = [8];
  static const accountant = [5];

  /// ===== DEPARTMENT OVERTIME =====
  static const overtimeDepartmentID = [2, 24, 25, 26, 27, 32];

  /// Phòng ban bắt buộc phải chọn Hạng mục công việc khi đăng ký làm thêm.
  ///
  /// Áp dụng khi người dùng đã chọn Dự án (hạng mục được lấy theo dự án).
  /// User có mã quyền `N80` được miễn validate này.
  static const departmentRequireProjectItem = [
    2, 9, 10, 23, 24, 25, 26, 27, 32,
  ];

  /// Phòng ban bắt buộc phải chọn Dự án + Hạng mục công việc khi báo cáo kỹ thuật.
  /// (BE cũng chặn khi `ProjectID <= 0` hoặc `ProjectItemID <= 0`.)
  static const techReportRequireProjectItem = [
    2, 9, 10, 23, 24, 25, 26, 27,
  ];
}

class EmployeeIdGroups {
  static const employeeHrs = [586, 5];
  static const employeeSaleHCM = [29, 42, 341, 641, 222];
  static const employeeBOD = [54];
}

class UserIdGroups {
  static const userAdminReportTech = [
    1,
    2,
    11,
    15,
    17,
    23,
    1132,
    1177,
    1185,
    1293,
    1313,
    1380,
    1431,
    1463,
    1604,
  ];
  static const userAllReportTechs = [
    1,
    23,
    24,
    51,
    53,
    78,
    88,
    1221,
    1313,
    1431,
    1434,
    1534,
  ];
}

class PositionGroups {
  static const positionLxs = [6];
  static const positionCps = [7, 72];
}

class PermissionGroups {
  static const saleAdminReports = ['N1', 'N27'];
  static const accountantAdminReports = ['N1', 'N52'];
  static const senior = ['N85'];
  static const headOfDepartment = ['N32'];
  static const boardOfDirector = ['N1'];

  /// Quyền được thấy menu CRM "Lead Marketing".
  static const crmLeadMarketing = ['N124', 'N131'];

  /// Quyền được thấy menu CRM "Lead Sale".
  static const crmLeadSale = ['N125', 'N126', 'N127'];

  /// Quyền được thấy menu CRM "Nguồn Lead".
  static const crmLeadSource = ['N124', 'N131', 'N127'];

  /// Mã quyền miễn validate Hạng mục công việc khi đăng ký làm thêm.
  static const skipProjectItemValidate = ['N80'];

  /// Mã quyền bị loại trừ khỏi nhóm quyền dùng để quyết định hiển thị
  /// ô "Người duyệt" + "Lý do phát sinh" ở chức năng Đặt xe
  /// (đăng ký sau 20:00 cần duyệt bổ sung).
  static const bookingVehicleExtraApproveExcluded = ['N2', 'N34'];
}
