class NotificationConfig {
  static const highImportance = "High Importance channel";
  static const highChannelId = "flutter_channel_id_0";
  static const highChannelDescription = "Floating notification with sound";
  static const notificationIconPath = '@mipmap/ic_launcher';
}

class Config {
  static const memCacheHeight = 150;
  static const memCacheWidth = 150;
  static const minCacheHeight = 100;
  static const minCacheWidth = 100;
}

class SharedKeys {
  static const accessToken = 'accessToken';
  static const userId = 'userId';

  static const isAppOpened = 'isAppOpened';

  static const rememberMe = 'rememberMe';
  static const savedUsername = 'savedUsername';
  static const savedPassword = 'savedPassword';

  /// FCM token đã refresh nhưng chưa gửi lên server (user đang logged-in).
  static const savedFcmToken = 'savedFcmToken';
}

class BlocMessages {
  static const appNotOpened = 'appNotOpened';
  static const notLoggedIn = 'notLoggedIn';
  static const loggedIn = 'loggedIn';
  static const loginSuccess = 'loginSuccess';
}

class FireBaseLog {
  static const String loginPage = 'login_page';
}

class ApiEndPoint {
  static const String version = '/appmobileversion';

  static const String login = '/home/login';

  static const String loginMobile = '/homemobile/login-mobile';
  static const String currentUser = '/home/current-user';
  static const String getDailyReportTech =
      '/DailyReportTech/get-daily-report-tech';

  static const String getDepart = '/Department/get-all';

  static const String getStaff = '/Course/get-employees?departmentid=2';

  static const String getTeam = '/Team/department/2';

  static const String getProject = '/project/get-project-modal';
  static const String getProjects = '/project/get-projects';
  static const String getProjectItemByUser =
      '/DailyReportTech/get-project-item-by-user';

  static const String saveReportTech = '/DailyReportTech/save-report-tech';

  /// Lưu ca làm thêm kèm liên kết hạng mục công việc (ProjectItemID).
  static const String saveOvertimeTech = '/DailyReportTech/save-overtime-tech';

  /// Lấy ca làm thêm đã đăng ký trong ngày (kèm ProjectItemID).
  static const String getOvertimeByDate =
      '/DailyReportTech/get-overtime-by-date';

  /// Lấy các phát sinh của một hạng mục công việc.
  static const String getProjectHistoryProblemByProjectItem =
      '/DailyReportTech/get-project-history-problem-by-project-item';

  /// Kiểm tra hạng mục công việc có đủ thông tin để báo cáo hay chưa.
  static const String checkInformationReport =
      '/projecttask/check-information-report';

  static const String sendMailReport = '/DailyReportTech/send-email-report';

  static const String getById = '/DailyReportTech/get-by-id';

  static const String deleteReportById = '/DailyReportTech/delete-daily-report';

  static const String copyReport = '/DailyReportTech/get-for-copy';

  static const String marketing_upload = '/home/upload-multiple';

  static const String saveReportMarketing = '/DailyReportTech/save-report-mar';

  static const String getMarketingById = '/DailyReportTech/get-by-id-hr';

  static const String saveReportHr = '/DailyReportTech/save-report-hr';

  static const String getDailyLXCP = '/DailyReportHr/get-daily-report-hr';

  static const String saveReportLXCP = '/DailyReportHr/save-report-hr';

  static const String getFilmDetail = '/DailyReportHr/get-film-detail';

  static const String getLXCPById = '/DailyReportHr/get-data-by-id';

  static const String getSaleById = '/DailyReportSale/get-by-id';

  static const String getSaleProject = '/DailyReportSale/get-projects';

  static const String getTeamSale = '/DailyReportSale/get-employee-team-sale';

  static const String getCustomerPart = '/DailyReportSale/get-customerpart';

  static const String getTypeTeamSale = '/DailyReportSale/get-mainindex';

  static const String getCustomer = '/DailyReportSale/get-customers';

  static const String getFirmBase = '/DailyReportSale/get-firmbase';

  static const String getTypeProject = '/DailyReportSale/get-projecttypebase';

  static const String getStatusProject = '/DailyReportSale/get-projectstatus';

  static const String getLatestSaleReport =
      '/DailyReportSale/get-latest-daily-report-sale';

  static const String getLatestFollowProject =
      '/DailyReportSale/get-latest-follow-project-base';

  static const String getProjectIdByCustomer = '/Lead/project-id-by-customer';

  static const String getProjectDetail = '/project/get-project';

  static const String getActiveEmployees = '/Employee/employees';
  static const String getCustomerContact =
      '/DailyReportSale/get-customercontact';

  static const String deleteSaleReport = '/DailyReportSale/delete';

  static const String deleteSaleAdminReport = '/DailyReportSaleAdmin/delete';

  static const String saveSaleStaffReport = '/DailyReportSale/save-data';

  static const String getSaleDailyReport = '/DailyReportSale/get-data';

  static const String getAllUser = '/DailyReportSaleAdmin/get-user';

  static const String saveSaleAdminReport = '/DailyReportSaleAdmin/save-data';

  static const String saveReportAccounting = '/DailyReportAccounting/save-data';

  static const String getAdminTypeReport =
      '/DailyReportSaleAdmin/get-reporttypes';

  static const String getAdminProject = '/DailyReportSaleAdmin/get-projects';

  static const String getAdminCustomer = '/DailyReportSaleAdmin/get-customers';

  static const String getAdminReport = '/DailyReportSaleAdmin/load-data';

  static const String getSaleAdminById = '/DailyReportSaleAdmin/get-details';

  // Accountant
  static const String getAccountantReport = '/DailyReportAccounting/get-data';

  static const String deleteReportAccounting = '/DailyReportAccounting/delete';

  static const String getAccountantById = '/DailyReportAccounting/get-by-id';

  static const String getMeetingRoom = '/bookingroom/get-booking-room';

  static const String saveMeetingRoom = '/BookingRoom/save-data';

  static const String getDetailMeetingRoom = '/bookingroom/get-by-id';

  static const String getUserMeetingRoom = '/Employee';

  static const String getBookingVehicle =
      '/vehiclebookingmanagement/get-vehicle-booking-management';

  static const String getProvinceArrives =
      '/vehiclebookingmanagement/get-province-arrives';

  static const String getProvinceDeparture =
      '/vehiclebookingmanagement/get-province-departure';

  static const String getBookingVehicleProject =
      '/vehiclebookingmanagement/get-projects';

  static const String getBookingVehicleApprover =
      '/vehiclebookingmanagement/get-approved-list';

  static const String getBookingVehicleEmployee =
      '/vehiclebookingmanagement/get-employees';

  static const String getBookingVehicleEmployeeById =
      '/vehiclebookingmanagement/get-employee-by-id';

  static const String createBookingVehicle = '/vehiclebookingmanagement/create';

  static const String cancelBookingVehicle =
      '/vehiclebookingmanagement/vehicle-booking-cancel';

  static const String uploadBookingVehicleFile =
      '/vehiclebookingmanagement/upload-file';

  // Rental Vehicle
  static const String projectVehicleRental = '/project/get-project-modal';
  /// Tìm kiếm yêu cầu thuê xe tải.
  /// API: POST /VehicleRentalRequest/search
  static const String searchVehicleRental = '/VehicleRentalRequest/search';

  /// API: POST /VehicleRentalRequest/save-data
  static const String saveVehicleRental = '/VehicleRentalRequest/save-data';

  /// Xoá yêu cầu thuê xe tải theo danh sách id.
  /// API: POST /VehicleRentalRequest/delete
  static const String deleteVehicleRental = '/VehicleRentalRequest/delete';

  static const String getLunch = '/EmployeeFoodOrder/get-foodorder-personal';
  static const String saveLunch = '/EmployeeFoodOrder/save-data';

  static const String getEarlyLate = '/EmployeeEarlyLate/person';
  static const String saveEarlyLate = '/EmployeeEarlyLate/save-data';
  static const String getApprover = '/Employee/get-approve';

  static const String getWfh = '/EmployeeWFH/get-wfh';
  static const String saveWfh = '/EmployeeWFH/save-data';

  static const String getEmployeeNoFingerprintPerson =
      '/EmployeeNoFingerprint/get-employee-no-fingerprint-person';

  static const String getEmployeeNightShiftPerson =
      '/EmployeeNightShift/get-employee-night-shift-person';

  static const String getSummaryOverTimePersonByDept =
      '/EmployeeOverTime/get-summary-over-time-person-by-dept';

  static const String getMissed = '/EmployeeNoFingerprint/person';

  static const String saveMissed = '/EmployeeNoFingerprint/savedata';

  static const String checkDuplicateEnfMissed =
      '/EmployeeNoFingerprint/check-duplicate-enf';

  static const String getLeave = '/EmployeeOnLeave/get-onleave-person';
  static const String getLeaveSummaryWork =
      '/EmployeeOnLeave/get-employee-onleave-person';
  static const String getLeavePhaseMulti = '/EmployeeOnLeave/get-multi';
  static const String saveLeave = '/EmployeeOnLeave/save-data';
  static const String getEmployeeEarlyLatePerson =
      '/EmployeeEarlyLate/get-employee-early-late-person';

  static const String getEmployeeWFHPerson = '/EmployeeWFH/get-wfh-person';

  static const String getLeaveTime =
      '/employeeonleave/list-summary-employee-on-leave';

  static const String saveMultiLeave = '/EmployeeOnLeave/SaveMultiPhase';

  static const String getEmployeeLeave = '/Employee';

  static const String getOvertime =
      '/EmployeeOverTime/get-over-time-by-employee';

  static const String getOvertimeType = '/EmployeeTypeOverTime';

  static const String getOvertimeProject = '/project/get-project-modal';

  static const String saveOvertime = '/EmployeeOverTime/save-data-employee';

  static const String getOvertimeById = '/EmployeeOverTime/get-by-id';

  /// Danh sách departmentID bắt buộc chọn hạng mục công việc khi đăng ký
  /// làm thêm. Bổ sung cho danh sách hardcode phía app.
  static const String getDepartmentRequireProjectItem =
      '/EmployeeOverTime/get-department-require-project-item';

  static const String getApproverOvertime = '/EmployeeOverTime/get-approver';

  static const String getWorkTrip =
      '/EmployeeBussiness/get-employee-bussinesss-person';

  static const String getWorkTripProject = '/project/get-project-modal';

  static const String getWorkTripTypeBussiness = '/EmployeeTypeBussiness';

  static const String getWorkTripTypeVehicle = '/EmployeeVehicleBussiness';

  static const String saveWorkTrip = '/EmployeeBussiness/save-data-employee';

  static const String getWorkTripById = '/EmployeeBussiness/get-by-id';

  /// Đặt phòng nhà nghỉ — danh sách phiếu đặt.
  /// API: GET /AccommodationBooking/data-accommodation-booking
  /// Query: dateStart, dateEnd, projectId, employeeId, filterText.
  static const String getBookingGuestHouse =
      '/AccommodationBooking/data-accommodation-booking';

  /// Đặt phòng nhà nghỉ — lưu phiếu (thêm mới).
  /// API: POST /AccommodationBooking/save-data
  /// Body: `{ "accommodationBooking": {...}, "accommodationBookingDetails": [...], "idDeleteds": [] }`.
  static const String saveBookingGuestHouse = '/AccommodationBooking/save-data';

  /// Đặt phòng nhà nghỉ — xoá phiếu.
  /// API: POST /AccommodationBooking/delete
  /// Body: `[19]` — mảng ID cần xoá.
  static const String deleteBookingGuestHouse = '/AccommodationBooking/delete';

  /// Đặt phòng nhà nghỉ — lấy chi tiết 1 phiếu (kèm danh sách người ở).
  /// API: GET /AccommodationBooking/accommodation-booking-by-id?id=23
  /// Query: `id=23`.
  static const String getBookingGuestHouseById =
      '/AccommodationBooking/accommodation-booking-by-id';

  /// Lấy phiếu đặt xe theo ngày cho work_trip.
  static const String getVehicleBookingsForBussiness =
      '/EmployeeBussiness/get-vehicle-bookings-for-bussiness';

  /// Tổng hợp phiếu cá nhân (dashboard trang chủ):
  /// dataOnLeave | dataEarlyLate | dataOverTime | dataBussiness |
  /// dataWFH | dataENF | dataNightShift.
  static const String getSummaryEmployeePerson =
      '/home/get-summary-employee-person';

  /// Lấy dữ liệu chấm công vân tay theo khoảng ngày (query string).
  /// Params: departmentID, employeeID, keyword, dateStart, dateEnd.
  static const String getEmployeeAttendance =
      '/SummaryAttendance/get-employee-attendance';

  /// Lấy danh sách nhân viên theo phòng ban (dùng cho drawer chọn nhân sự
  /// ở tab Vân tay). GET /SummaryAttendance/get-employees?departmentID=...
  static const String getAttendanceEmployees =
      '/SummaryAttendance/get-employees';

  static const String getOvernight = '/EmployeeNightShift/person';

  static const String saveOvernight = '/EmployeeNightShift/save-data';

  static const String getWorkCategory =
      '/projectitemnew/get-project-item-person';

  static const String getWorkProjectType = '/WorkItem/get-type-project-item';

  static const String getWorkAssigner = '/projectitemnew/get-employee-request';

  static const String getWorkParent = '/projectitemnew/get-project-item-parent';

  static const String saveWorkCategory = '/projectitemnew/save-data-person';

  static const String getWorkCategoryDetail = '/projectitemnew/get-by-id';

  static const String getWorkCategoryProblem =
      '/ProjectItem/get-project-item-problem';

  static const String saveWorkCategoryProblem = '/ProjectItem/save-problem';

  static const String getFillAprrover = '/employeeonleave/get-approve-id';

  static const String getPersonalAsset = '/Assets/get-asset-person';

  static const String getPersonalProperty = '/Assets/get-personal-properties';

  static const String getPersonalPropertyDetail =
      '/Assets/get-personal-property-details';

  static const String savePersonalProperty = '/Assets/save-personal-property';

  /// Bật/tắt trạng thái duyệt của một biên bản tài sản.
  ///
  /// Payload: `{AssetID, AssetCategory, IsApprove}`. `IsApprove: true` là duyệt,
  /// `false` là huỷ duyệt (bấm lại cùng nút).
  static const String changeStatusAsset = '/Assets/change-status-asset';

  /// Số lượng biên bản tài sản cá nhân chưa xác nhận.
  static const String getAssetUnapproveQuantity =
      '/Assets/get-quantity-unapprove';

  static const String getTypeNotification =
      '/notificationtype/get-data-by-userid';

  static const String saveNotificationType = '/notificationtype/save-data';

  static const String getStationery =
      '/OfficeSupplyRequests/get-office-supply-request';
  static const String getStationerySupply = '/officesupply/get-office-supply';

  static const String getStationeryDetail =
      '/OfficeSupplyRequests/get-office-supply-request-detail';

  static const String saveStationery = '/OfficeSupplyRequests/save-data';

  // Week Plan
  static const String getProjectTask = '/ProjectTask';
  static const String getProjectTaskType = '/ProjectTask/project-task-type';
  static const String projectTaskAttendance = '/ProjectTask/attendance';
  static const String saveProjectTask = '/ProjectTask/SaveData';
  static const String projectTaskFiles = '/ProjectTask/Files';
  static const String projectTaskChecklists = '/ProjectTask/Checklists';
  static const String projectTaskChecklistsGet =
      '/ProjectTask/{taskId}/Checklists';
  static const String projectTaskChecklistsUpdate =
      '/ProjectTask/Checklists/{id}';
  static const String projectTaskLinks = '/ProjectTask/Links';
  static const String projectTaskChild = '/ProjectTask/project-task-child';
  static const String projectTaskAdditional = '/ProjectTask/Additional';

  static const String getAllProjectTask = '/ProjectTask/get-all-project';
  static const String listProjectTask = '/ProjectTask/list-project-task';
  static const String projectTaskDetail = '/ProjectTask';
  static const String projectTaskEmployee = '/ProjectTask/employee';

  static const String projectTaskTimelineByTeam =
      '/ProjectTask/project-task-timeline-by-team';

  static const String projectTaskDayOff = '/ProjectTask/day-off';

  static const String getEmployees = '/Employee';

  static const String getWeekPlanFilter = '/ProjectTask/project-task-status';

  // Approve/Reject ProjectTask
  static const String approveProjectTask = '/ProjectTask/Approve';
  static const String rejectProjectTask = '/ProjectTask/reject';

  // Salary
  static const String getPersonalSyntheticByMonth =
      '/Home/get-personal-synthetic-by-month';
  static const String confirmPayroll = '/Home/confirm-payroll';

  // PIN
  static const String checkPin = '/PinAuth/check-pin-status';
  static const String setPin = '/Account/set-pin';
  static const String verifyPin = '/PinAuth/verify-pin';
  static const String requestPin = '/Account/request-pin';
  static const String requestResetPin = '/PinAuth/request-reset-pin';
  static const String validateToken = '/PinAuth/validate-token';
  static const String resetPin = '/PinAuth/reset-pin';

  // Timekeeping
  static const String getTimekeeping = '/ChamCong';
  static const String getTimekeepingDays = '/ChamCong/get-days';

  // Contract
  static const String getContract = '/RegisterContract/get-all-data';
  static const String getDocumentType = '/RegisterContract/get-document-type';
  static const String getTaxCompany = '/RegisterContract/get-tax-company';
  static const String saveContract = '/registercontract/save-data';
  static const String getContractById = '/registercontract/get-data-by-id';
  static const String sendEmailNewContract =
      '/RegisterContract/send-email-new-contract';
  static const String approveOrCancel = '/RegisterContract/approve-or-cancel';

  // Job requirement
  static const String getWorkRequirement =
      '/jobrequirement/get-job-requirement-personal';
  static const String saveWorkRequirement = '/jobrequirement/save-data';
  static const String getWorkRequirementDepartment =
      '/handover/get-departments';
  static const String getWorkRequirementApprover =
      '/EmployeeWFH/get-employee-approver';
  static const String getWorkRequirementDetail = '/jobrequirement/details';
  static const String deleteWorkRequirement = '/jobrequirement/delete';

  // Idea Registration
  static const String getIdeaRegistration = '/RegisterIdea/get-ideas';
  static const String getCourseCatalog = '/RegisterIdea/get-course-catalog';
  static const String saveIdea = '/RegisterIdea/save-idea';
  static const String deleteIdea = '/RegisterIdea/delete-idea';
  static const String getIdeaDetail = '/RegisterIdea/get-idea-detail';

  // Stamp Registration
  static const String getStamp = '/TrackingMarks/get-all';
  static const String saveStamp = '/TrackingMarks/save';
  static const String getStampEmployees = '/TrackingMarks/get-employees';
  static const String getStampSealRegulations =
      '/TrackingMarks/seal-regulations';
  static const String getStampDocumentTypes = '/TrackingMarks/document-types';
  static const String getStampTaxCompanies = '/TrackingMarks/tax-companies';

  // Signature Registration
  static const String getSignature = '/TrackingSigns/get-all';
  static const String saveSignature = '/TrackingSigns/save';
  static const String getSignatureDetail = '/TrackingSigns';
  static const String deleteSignature = '/TrackingSigns/delete-tracking-signs';

  // Employee Signature
  static const String getEmployeeSignature = '/Employee/signature';
  static const String saveEmployeeSignature = '/Employee/upload-signature';
  static const String deleteEmployeeSignature = '/Employee/delete-signature';

  // Poll
  static const String getPolls = '/pollform/all';
  static const String getDetailPoll = '/pollform';
  static const String getPollMyResponse = '/pollform';
  static const String submitPoll = '/pollform/respond';
  static const String submitPollBulk = '/pollform';

  // Newsfeed
  static const String getNewsletter = '/newsletter/get-limit-newsletter';
  static const String getNewsletterById = '/newsletter/get-newsletter-by-id';
  static const String getNewsletterFileByNewsletterId =
      '/newsletter/get-newsletter-file-by-newsletterid';
  static const String getCalendar = '/Holiday';

  // Avatar
  static const String uploadAvatar = '/home/upload-avatar';

  // Personal Approve
  // Approve Timesheet
  static const String getApproveTimesheet = '/home/get-approve-by-approve-tp';
  static const String getApproveUserTeam = '/home/get-user-team';
  static const String getApproveSeniorInfo =
      '/home/get-user-team-link-by-leader-id';
  /// Số lượng phiếu chờ duyệt theo từng loại (TType) — dùng cho badge.
  static const String getApproveQuantityByType =
      '/home/get-approve-quantity-by-type';
  // Senior approve/reject
  static const String approveSeniorNew = '/Approve/approve-senior-new';
  // TBP approve/reject
  static const String approveTBPNew = '/Approve/approve-tbp-new';

  // Approve Purchasing (ProjectPartlistPurchaseRequest)
  /// Lấy danh sách phiếu yêu cầu mua hàng theo bộ lọc (date, status,
  /// project, keyword, employee, page/size...).
  /// API: POST /ProjectPartlistPurchaseRequest/get-all
  static const String getApprovePurchasing =
      '/ProjectPartlistPurchaseRequest/get-all';

  /// Lấy danh sách loại phiếu mua (dùng để tạo tab UI; ID 1/7/8 là 3 tab).
  /// API: GET /ProjectPartlistPurchaseRequest/request-types
  static const String getApprovePurchasingRequestTypes =
      '/ProjectPartlistPurchaseRequest/request-types';

  /// Lấy danh sách loại tiền tệ (dùng cho dropdown đơn vị tiền trong
  /// phiếu mua). API: GET /currency/get-all
  static const String getCurrencyAll = '/currency/get-all';

  /// Lấy danh sách nhóm sản phẩm (dùng cho dropdown nhóm SP khi lọc/tạo
  /// phiếu mua). API: GET /ProductGroup/get-productgroup-purchase
  static const String getProductGroupPurchase =
      '/ProductGroup/get-productgroup-purchase';

  /// Lấy danh sách nhà cung cấp (dùng cho dropdown NCC khi lọc/tạo
  /// phiếu mua). API: GET /suppliersale/list-supplier-sale
  static const String getSupplierSaleList = '/suppliersale/list-supplier-sale';

  /// Lấy danh sách dự án (dùng cho dropdown dự án khi lọc/tạo
  /// phiếu mua). API: GET /ProjectPartlistPurchaseRequest/get-all-project
  static const String getApprovePurchasingAllProject =
      '/ProjectPartlistPurchaseRequest/get-all-project';

  /// Duyệt / huỷ duyệt nhiều phiếu mua.
  /// API: POST /ProjectPartlistPurchaseRequest/approved
  /// Query: `status=true` (duyệt) | `status=false` (huỷ duyệt)
  /// Body: `List<Map>` các phiếu cần cập nhật.
  static const String getApprovePurchasingApproved =
      '/ProjectPartlistPurchaseRequest/approved';

  /// Lấy lịch sử giá sản phẩm theo từ khoá (thường là mã sản phẩm).
  /// API: GET /ProjectPartlistPurchaseRequest/history-product-partlist
  /// Query: `keyword=<mã SP>`
  static const String getProductPriceHistory =
      '/ProjectPartlistPurchaseRequest/history-product-partlist';

  // General Form
  static const String departForm = '/document/get-departments';
  static const String getGeneralForm = '/document/get-document-admin-sale';
  static const String getDocumentFile = '/document/get-document-file';
  static const String downloadByKey = '/home/download-by-key';

  // Contact
  static const String getContact = '/Home/get-all-contact';

  // Business Card
  static const String getBusinessCard = '/Home/get-business-card';
  static const String scanBusinessCard = '/rio/scan-business-card';

  // BusinessConfig
  static const String getDepartmentIds = '/BusinessConfig/get-department-ids';

  // Warehouse
  static const String getBillExport = '/BillExport';
  static const String getBillExportById = '/billexport/{id}';
  static const String getBillExportDetail = '/billexport/get-bill-detail/{id}';
  static const String getSuppliers = '/billexport/get-suppliers';
  static const String getSenders = '/billexport/get-senders';
  static const String getCustomers = '/billexport/get-customers';
  static const String getAllProjects = '/billexport/get-all-project';
  static const String getWarehouses = '/billexport/get-warehouses';
  static const String getProductGroupNew = '/ProductGroup/product-group-new';
  static const String getProductGroup = '/BillExport/get-product-group';
  static const String getViewExportDetail =
      '/BillExport/get-view-export-detail';
  static const String getBillExportFiles = '/BillExport/files';
  static const String uploadBillExportFiles = '/BillExport/upload-files';
  static const String deleteBillExportFile = '/BillExport/delete-file/{fileId}';
  static const String saveBillExportData = '/BillExport/save-data';

  /// Danh sách người dùng (Employee) cho dropdown người giao/người nhận.
  /// API: GET /billexport/get-users
  static const String getBillExportUsers = '/billexport/get-users';

  /// Lấy danh sách địa chỉ giao hàng theo customerID.
  /// API: GET /AddressStock/get-by-customerID/?customerID={customerId}
  static const String getAddressStockByCustomerId =
      '/AddressStock/get-by-customerID';

  /// Cập nhật / huỷ trạng thái "đã chuẩn bị hàng" cho danh sách phiếu xuất.
  /// Body: `[{ "ID": <billId>, "IsOrderPrepared": true|false }, ...]`
  static const String updateStatusPreparing = '/billexport/status-preparing';

  /// Cập nhật / huỷ trạng thái "đã nhận hàng" cho danh sách phiếu xuất.
  /// Body: `[{ "ID": <billId>, "IsOrderReceived": true|false }, ...]`
  static const String updateStatusReceive = '/billexport/status-receive';

  /// Lịch sử nhập/xuất kho.
  /// API: POST /HistoryImportExport
  static const String getHistoryImportExport = '/HistoryImportExport';

  /// Kiểm kê kho — danh sách nhân viên được giao kiểm kê.
  /// API: GET /WarehouseInventoryCount/get-employees
  static const String getInventoryCountEmployees =
      '/WarehouseInventoryCount/get-employees';

  /// Kiểm kê kho — danh sách đợt kiểm kê trong khoảng ngày.
  /// API: GET /WarehouseInventoryCount/get-all?dateStart=yyyy-MM-dd&dateEnd=yyyy-MM-dd
  static const String getInventoryCounts = '/WarehouseInventoryCount/get-all';

  /// Kiểm kê kho — sinh mã đợt kiểm kê theo ngày.
  /// API: GET /WarehouseInventoryCount/generate-code?date=yyyy-MM-dd
  static const String generateInventoryCountCode =
      '/WarehouseInventoryCount/generate-code';

  /// Kiểm kê kho — tạo mới đợt kiểm kê.
  /// API: POST /WarehouseInventoryCount/save-data
  static const String saveInventoryCount = '/WarehouseInventoryCount/save-data';

  /// Kiểm kê kho — chi tiết một đợt kiểm kê theo id (dùng để fill màn sửa).
  /// API: GET /WarehouseInventoryCount/get-by-id?id=X
  static const String getInventoryCountById =
      '/WarehouseInventoryCount/get-by-id';

  /// Kiểm kê kho — xoá một đợt kiểm kê (kèm toàn bộ chi tiết liên quan).
  /// API: POST /WarehouseInventoryCount/delete?id=X
  static const String deleteInventoryCount = '/WarehouseInventoryCount/delete';

  /// Kiểm kê kho — phiếu kiểm kê kèm danh sách sản phẩm đã kiểm kê.
  /// API: GET /WarehouseInventoryCount/get-inventory-sheet?countId=X
  static const String getInventoryCountSheet =
      '/WarehouseInventoryCount/get-inventory-sheet';

  /// Kiểm kê kho (mobile) — lấy tiến độ kiểm kê theo vị trí kho & Modula.
  /// API: GET /WarehouseInventoryCount/get-location-progress-mobile?countId=X
  static const String getInventoryLocationProgressMobile =
      '/WarehouseInventoryCount/get-location-progress-mobile';

  /// Kiểm kê kho (mobile) — bảng sản phẩm kiểm kê, lọc theo vị trí.
  /// API: GET /WarehouseInventoryCount/get-inventory-sheet-mobile?countId=X
  static const String getInventorySheetMobile =
      '/WarehouseInventoryCount/get-inventory-sheet-mobile';

  /// Kiểm kê kho — lưu kết quả kiểm kê thực tế của các dòng sản phẩm.
  /// API: POST /WarehouseInventoryCount/save-count-details
  static const String saveInventoryCountDetails =
      '/WarehouseInventoryCount/save-count-details';

  /// Kiểm kê kho — xác nhận hoàn thành / mở lại một đợt kiểm kê.
  /// API: POST /WarehouseInventoryCount/confirm-complete?id=X&isComplete=true
  static const String confirmCompleteInventoryCount =
      '/WarehouseInventoryCount/confirm-complete';

  /// Kiểm kê kho Sale — danh sách nhân viên được giao kiểm kê.
  /// API: GET /WarehouseInventoryCountSale/get-employees
  static const String getInventoryCountSaleEmployees =
      '/WarehouseInventoryCountSale/get-employees';

  /// Kiểm kê kho Sale — danh sách đợt kiểm kê trong khoảng ngày.
  /// API: GET /WarehouseInventoryCountSale/get-all?dateStart=yyyy-MM-dd&dateEnd=yyyy-MM-dd
  static const String getInventoryCountSales =
      '/WarehouseInventoryCountSale/get-all';

  /// Kiểm kê kho Sale — sinh mã đợt kiểm kê theo ngày.
  /// API: GET /WarehouseInventoryCountSale/generate-code?date=yyyy-MM-dd
  static const String generateInventoryCountSaleCode =
      '/WarehouseInventoryCountSale/generate-code';

  /// Kiểm kê kho Sale — tạo mới đợt kiểm kê.
  /// API: POST /WarehouseInventoryCountSale/save-data
  static const String saveInventoryCountSale =
      '/WarehouseInventoryCountSale/save-data';

  /// Kiểm kê kho Sale — chi tiết một đợt kiểm kê theo id (fill màn sửa).
  /// API: GET /WarehouseInventoryCountSale/get-by-id?id=X
  static const String getInventoryCountSaleById =
      '/WarehouseInventoryCountSale/get-by-id';

  /// Kiểm kê kho Sale — xoá một đợt kiểm kê (kèm chi tiết liên quan).
  /// API: POST /WarehouseInventoryCountSale/delete?id=X
  static const String deleteInventoryCountSale =
      '/WarehouseInventoryCountSale/delete';

  /// Kiểm kê kho Sale — phiếu kiểm kê kèm danh sách sản phẩm đã kiểm kê.
  /// API: GET /WarehouseInventoryCountSale/get-inventory-sheet?countId=X
  static const String getInventoryCountSaleSheet =
      '/WarehouseInventoryCountSale/get-inventory-sheet';

  /// Kiểm kê kho Sale (mobile) — tiến độ kiểm kê theo vị trí kho & Modula.
  /// API: GET /WarehouseInventoryCountSale/get-location-progress-mobile?countId=X
  static const String getInventoryLocationSaleProgressMobile =
      '/WarehouseInventoryCountSale/get-location-progress-mobile';

  /// Kiểm kê kho Sale (mobile) — bảng sản phẩm kiểm kê, lọc theo vị trí.
  /// API: GET /WarehouseInventoryCountSale/get-inventory-sheet-mobile?countId=X
  static const String getInventorySheetSaleMobile =
      '/WarehouseInventoryCountSale/get-inventory-sheet-mobile';

  /// Kiểm kê kho Sale — lưu kết quả kiểm kê thực tế của các dòng sản phẩm.
  /// API: POST /WarehouseInventoryCountSale/save-count-details
  static const String saveInventoryCountSaleDetails =
      '/WarehouseInventoryCountSale/save-count-details';

  /// Kiểm kê kho Sale — xác nhận hoàn thành / mở lại một đợt kiểm kê.
  /// API: POST /WarehouseInventoryCountSale/confirm-complete?id=X&isComplete=true
  static const String confirmCompleteInventoryCountSale =
      '/WarehouseInventoryCountSale/confirm-complete';

  /// Kiểm kê kho Sale — danh sách kho dùng cho đợt kiểm kê.
  /// API: GET /WarehouseInventoryCountSale/get-warehouses
  static const String getInventoryCountSaleWarehouses =
      '/WarehouseInventoryCountSale/get-warehouses';

  /// Nhóm sản phẩm RTC trong kho — dùng để bổ sung sản phẩm vào phiếu kiểm kê.
  /// API: GET /ProductRTC/product-group-rtc-new?warehouseId=1&isDeleted=false&isVisible=false&warehouseType=1
  static const String getProductGroupRtcNew =
      '/ProductRTC/product-group-rtc-new';

  /// Duyệt trả sản phẩm — nhân viên (kèm phòng ban & nhóm) được giao duyệt.
  /// API: GET /borrow/get-employee-team-and-department
  static const String getBorrowEmployeeTeamAndDepartment =
      '/borrow/get-employee-team-and-department';

  /// Duyệt trả sản phẩm — lịch sử mượn / trả sản phẩm.
  /// API: GET /borrow/get-product-history?keyWords=&dateStart=&dateEnd=&warehouseID=&userID=&status=&isDeleted=&warehouseType=&page=&size=
  static const String getBorrowProductHistory = '/borrow/get-product-history';

  /// Duyệt trả sản phẩm — chi tiết 1 phiếu trả sản phẩm.
  /// API: GET /borrow/get-history-product-rtc-by-id?productHistoryID=X
  static const String getBorrowHistoryProductRtcById =
      '/borrow/get-history-product-rtc-by-id';

  /// Duyệt trả sản phẩm — duyệt phiếu trả sản phẩm.
  /// API: POST /borrow/return-productrtc
  static const String returnBorrowProductRtc = '/borrow/return-productrtc';

  /// Trả sản phẩm có QR — lấy danh sách sản phẩm trả theo các id phiếu.
  /// API: POST /HistoryProductRTC/get-return-items-by-history-ids
  static const String getReturnItemsByHistoryIds =
      '/HistoryProductRTC/get-return-items-by-history-ids';

  /// Trả sản phẩm có QR — đối chiếu mã vị trí quét với vị trí quy định.
  /// API: GET /HistoryProductRTC/verify-return-location
  static const String verifyReturnLocation =
      '/HistoryProductRTC/verify-return-location';

  /// Trả sản phẩm có QR — đăng ký trả kèm mã QR sản phẩm + vị trí đã quét.
  /// API: POST /HistoryProductRTC/save-data-product-qr
  static const String saveDataProductQr =
      '/HistoryProductRTC/save-data-product-qr';

  /// Tra cứu vị trí kho — danh sách kệ & giá để đồ.
  /// API: GET /ProductLocationtechnical/get-rack-shelves?warehouseID=&warehouseType=
  static const String getProductLocationRackShelves =
      '/ProductLocationtechnical/get-rack-shelves';

  /// Tra cứu vị trí kho — danh sách toàn bộ vị trí / hộp trong kho.
  /// API: GET /ProductLocationtechnical/get-all?warehouseID=&warehouseType=
  static const String getProductLocationAll =
      '/ProductLocationtechnical/get-all';

  /// Tra cứu vị trí kho — tìm sản phẩm theo kệ / giá / vị trí / từ khoá.
  /// API: GET /ProductLocationtechnical/search-products-by-location
  static const String searchProductsByLocation =
      '/ProductLocationtechnical/search-products-by-location';

  /// Chuyển vị trí — danh sách sản phẩm kèm mã QR và vị trí hiện tại.
  /// API: GET /AddQRCode/get-product-and-qrcode?wareHouseID=1&filterText=
  static const String getProductAndQrCode = '/AddQRCode/get-product-and-qrcode';

  /// Chuyển vị trí — lấy id vị trí hiện tại của 1 mã QR sản phẩm.
  /// API: GET /ProductLocationtechnical/get-qrcode-locations/{qrCodeId}
  static const String getQrcodeLocations =
      '/ProductLocationtechnical/get-qrcode-locations';

  /// Chuyển vị trí — gán mã QR sản phẩm sang vị trí mới.
  /// API: POST /ProductLocationtechnical/assign-qrcode-locations
  static const String assignQrcodeLocations =
      '/ProductLocationtechnical/assign-qrcode-locations';

  /// Kho sale — sơ đồ vị trí (cây Zone → Rack/Aisle → Floor → Row → Bin).
  /// API: GET /SaleWarehouseLocation/get-all
  /// ?warehouseID=&productGroupID=&zoneName=&keyword=
  static const String saleWarehouseLocationGetAll =
      '/SaleWarehouseLocation/get-all';

  /// Kho sale — danh sách sản phẩm theo vị trí / nhóm / từ khoá.
  /// API: GET /SaleWarehouseLocation/search-products
  /// ?warehouseID=&productGroupID=&zoneName=&rackName=&aisleName=&floorName=
  /// &rowName=&locationID=&keyword=&includeUnassigned=
  static const String saleWarehouseLocationSearchProducts =
      '/SaleWarehouseLocation/search-products';

  /// Kho sale — danh sách sản phẩm tồn dùng cho bước chuyển đổi vị trí.
  /// API: GET /SaleWarehouseLocation/get-inventories-for-assign?warehouseID=
  static const String saleWarehouseLocationGetInventoriesForAssign =
      '/SaleWarehouseLocation/get-inventories-for-assign';

  /// Kho sale — xác nhận gán sản phẩm tồn sang vị trí mới.
  /// API: POST /SaleWarehouseLocation/assign-product-locations
  static const String saleWarehouseLocationAssignProductLocations =
      '/SaleWarehouseLocation/assign-product-locations';

  /// Kho sale — danh sách vị trí hiện tại của 1 sản phẩm (kèm LocationQty).
  /// API: GET /SaleWarehouseLocation/get-product-locations
  /// ?productSaleID=&warehouseID=&inventoryID=
  static const String saleWarehouseLocationGetProductLocations =
      '/SaleWarehouseLocation/get-product-locations';

  /// Kho sale — gỡ 1 vị trí khỏi sản phẩm.
  /// API: POST /SaleWarehouseLocation/remove-product-location
  static const String saleWarehouseLocationRemoveProductLocation =
      '/SaleWarehouseLocation/remove-product-location';

  // Material Category
  static const String getMaterialCategories =
      '/MaterialCategory/get-material-categories';

  /// Lấy chi tiết phiếu card theo registrationId.
  /// API: GET /ESLRegistration/get-details?registrationId=X.
  static const String getTestCardDetails = '/ESLRegistration/get-details';

  static const String getTestTable = '/ESLRegistration/get-all-registration';

  /// Bàn test ESL: GET /ESLTestTable/getall.
  static const String getEslTestTable = '/ESLTestTable/getall';

  /// Máy test theo bàn: GET /ESLTestMachine/get-by-table?testTableId=X.
  static const String getTestMachineByTable = '/ESLTestMachine/get-by-table';

  /// Người duyệt: GET /ESLRegistration/get-all-user-approve.
  static const String getAllUserApprove =
      '/ESLRegistration/get-all-user-approve';

  /// Nhân viên: GET /Employee?status=&departmentid=&keyword=.
  static const String getEmployee = '/Employee';

  /// Dự án: GET /ProjectTask/get-all-project.
  static const String getAllProject = '/ProjectTask/get-all-project';

  /// Danh sách công ty phát hành hóa đơn — cho picker "Công ty" trong
  /// form Cập nhật TTQT + Đề nghị tạm ứng.
  /// API: GET /TaxCompany/get-tax-companies
  static const String getTaxCompanies = '/TaxCompany/get-tax-companies';

  /// Danh sách ngân hàng — cho picker "Ngân hàng" trong
  /// form Cập nhật TTQT + Đề nghị tạm ứng.
  /// API: GET /banklist
  static const String getBankList = '/banklist';

  /// Đặt phòng nhà nghỉ — lấy chi tiết TT Quyết toán (TTQT) theo
  /// `accommodationBookingId`. Dùng để pre-fill form Cập nhật TTQT
  /// với dữ liệu BE trả về (TTQT có thể đã được tạo trước đó với
  /// status 2/3/4/5 — status 0/null tức chưa có TTQT → giữ form
  /// rỗng). API:
  /// `GET /AccommodationBookingPaymentOrder/get-detail-by-booking-id?accommodationBookingId=<id>`
  /// Response: 1 object detail hoặc mảng (BE có thể trả cả 2 dạng).
  /// Field chính: `ID`, `AccommodationBookingID`, `DetailStatus`,
  /// `Reason`, `ProjectID`, `RecipientName`, `HotelName`, `HotelTaxCode`,
  /// `BankAccount`, `BankName`, `BankListID`, `TransferType`,
  /// `ApprovedTBPID`, `TotalAmount`, `TotalAmountWithInvoice`,
  /// `InvoiceNumber`, `CompanyID`, `CompanyName`, `DepartmentName`,
  /// `Note`, `Files`, ...
  static const String getPaymentOrderDetailByBookingId =
      '/AccommodationBookingPaymentOrder/get-detail-by-booking-id';

  /// Đặt phòng nhà nghỉ — tạo / tạo lại đề nghị tạm ứng (ĐNTU).
  /// API: POST /AccommodationBookingPaymentOrder/create-advance
  /// Body: AccommodationBookingAdvanceRequest — xem mục 4.6 spec.
  static const String createBookingGuestHouseAdvance =
      '/AccommodationBookingPaymentOrder/create-advance';

  /// Đặt phòng nhà nghỉ — lưu cập nhật TT Quyết toán (TTQT) standalone.
  /// API: POST /AccommodationBookingPaymentOrder/save-standalone-detail
  /// Body (mục 4.7 spec): { ID, TotalAmount, TotalAmountWithInvoice,
  /// InvoiceNumber, BankAccount, BankListID, BankName, TransferType,
  /// ApprovedTBPID, Reason, ProjectID, CompanyID, CompanyName,
  /// DepartmentName, Note, AccommodationBookingID, DetailStatus=2,
  /// HotelName, HotelTaxCode }.
  /// Response: `{ status, message, data: { ID, DetailStatus } }`.
  static const String saveBookingGuestHouseStandaloneDetail =
      '/AccommodationBookingPaymentOrder/save-standalone-detail';

  /// Đặt phòng nhà nghỉ — upload file đính kèm cho 1 detail TTQT.
  /// API: POST /AccommodationBookingPaymentOrder/upload-file
  /// Query: `detailId`, `fileType` (INVOICE | BILL_CK).
  /// Body: multipart form-data `{ key, subPath, files }`.
  /// Response `data` có thể là 1 object hoặc mảng các object file đã upload.
  static const String uploadBookingGuestHouseFile =
      '/AccommodationBookingPaymentOrder/upload-file';

  /// Đặt phòng nhà nghỉ — xoá 1 file đính kèm của detail TTQT.
  /// API: POST `/AccommodationBookingPaymentOrder/remove-file`
  /// Body: int (ID của `BookingGuestHouseFileItem`).
  /// Response: `BaseData` chuẩn.
  /// Permission: chỉ `currentUser` (so khớp `CreatedBy`) mới được xoá.
  static const String removeBookingGuestHouseFile =
      '/AccommodationBookingPaymentOrder/remove-file';

  /// API: GET /AccommodationBookingPaymentOrder/get-pending-for-tbp
  /// Lấy danh sách phiếu thanh toán đặt phòng nhà nghỉ chờ duyệt TBP.
  static const String accommodationBookingPaymentOrderGetPendingForTbp =
      '/AccommodationBookingPaymentOrder/get-pending-for-tbp';

  /// API: POST /AccommodationBookingPaymentOrder/update-detail-status
  /// Cập nhật trạng thái duyệt của phiếu (DetailID).
  static const String accommodationBookingPaymentOrderUpdateDetailStatus =
      '/AccommodationBookingPaymentOrder/update-detail-status';

  /// API: GET /VehicleBookingPaymentOrder/get-approve-steps
  /// Danh sách các bước duyệt ĐNTT đặt xe / nhà nghỉ.
  static const String vehicleBookingPaymentOrderGetApproveSteps =
      '/VehicleBookingPaymentOrder/get-approve-steps';

  /// API: POST /VehicleBookingPaymentOrder/get-unified-list
  /// Danh sách ĐNTT (xe + nhà nghỉ) theo bộ lọc, có phân trang.
  static const String vehicleBookingPaymentOrderGetUnifiedList =
      '/VehicleBookingPaymentOrder/get-unified-list';

  /// API: GET /VehicleBookingPaymentOrder/get-by-id?id=<id>&includeDeleted=<bool>
  /// Chi tiết một phiếu ĐNTT (kèm các dòng chi tiết và file đính kèm).
  static const String vehicleBookingPaymentOrderGetById =
      '/VehicleBookingPaymentOrder/get-by-id';

  /// API: GET /VehicleBookingPaymentOrder/get-logs?paymentOrderId=<id>
  /// Lịch sử duyệt của một phiếu ĐNTT.
  static const String vehicleBookingPaymentOrderGetLogs =
      '/VehicleBookingPaymentOrder/get-logs';

  /// API: GET /AccommodationBookingPaymentOrder/get-by-id?id=<id>&includeDeleted=<bool>
  /// Chi tiết một phiếu ĐNTT Công tác phí (nhà nghỉ).
  static const String accommodationBookingPaymentOrderGetById =
      '/AccommodationBookingPaymentOrder/get-by-id';

  /// API: GET /AccommodationBookingPaymentOrder/get-logs?paymentOrderId=<id>
  /// Lịch sử duyệt của phiếu ĐNTT Công tác phí (nhà nghỉ).
  static const String accommodationBookingPaymentOrderGetLogs =
      '/AccommodationBookingPaymentOrder/get-logs';

  /// API: POST /AccommodationBookingPaymentOrder/appoved-tbp
  /// TBP duyệt (`IsApproved` = 1) / từ chối (`IsApproved` = 2) một ĐNTT
  /// Công tác phí. Tên endpoint (`appoved`) đúng theo BE.
  static const String accommodationBookingPaymentOrderApprovedTbp =
      '/AccommodationBookingPaymentOrder/appoved-tbp';

  /// Check xung đột trước khi lưu phiếu đăng ký bàn test.
  /// API: POST /ESLRegistration/check-conflict (form-data).
  static const String checkConflictRegistration =
      '/ESLRegistration/check-conflict';

  /// Lưu phiếu đăng ký bàn test (thêm mới / cập nhật).
  /// API: POST /ESLRegistration/save (form-data).
  static const String saveRegistration = '/ESLRegistration/save';

  /// Xóa phiếu đăng ký bàn test.
  /// API: POST /ESLRegistration/delete-master?masterID={masterID}.
  /// Body: `{ "masterID": <int> }`.
  static const String deleteRegistration = '/ESLRegistration/delete-master';

  /// Trả bàn test (chỉ áp dụng khi phiếu đã duyệt — status == 1).
  /// API: POST /ESLRegistration/return (form-data).
  /// Body: `{ "registrationID": <int>, "returnBy": <int> }`.
  static const String returnRegistration = '/ESLRegistration/return';

  /// Gia hạn / bàn giao bàn test (chỉ áp dụng với phiếu đã duyệt).
  /// API: POST /ESLRegistration/extend-handover (form-data).
  /// Body: `{ "registrationID", "startDate", "endDate", "ownerID",
  ///          "approverID", "type" (1 = gia hạn, 2 = bàn giao) }`.
  static const String extendHandoverRegistration =
      '/ESLRegistration/extend-handover';

  // Rio Chat
  /// Gửi tin nhắn tới Rio Chat. API: POST /Rio/chat, body `{ message }`.
  static const String rioChat = '/Rio/chat';

  /// Lấy lịch sử các session chat. API: GET /Rio/chat-history.
  static const String rioChatHistory = '/Rio/chat-history';

  /// Chi tiết 1 session chat kèm messages. API: GET /Rio/chat-history/{id}.
  static String rioChatHistoryDetail(int sessionId) =>
      '/Rio/chat-history/$sessionId';

  // Celebration (Birthday/Seniority)
  static const String checkBirthdaySeniority = '/home/check-birthday-seniority';

  // Project Worker - Solution
  static const String getSolution = '/projectworker/get-solution';

  /// Phiên bản danh mục vật tư.
  /// GET /ProjectPartListVersion/get-all?projectSolutionId={id}&isPO={bool}.
  static const String getVersions = '/ProjectPartListVersion/get-all';

  /// Danh sách vật tư theo phiên bản.
  /// POST /ProjectPartList/get-all.
  static const String getPartList = '/ProjectPartList/get-all';

  /// Duyệt mới / huỷ duyệt mới cho 1 vật tư trong danh sách vật tư.
  /// POST /ProjectPartList/approved-newcode?isApprovedNew={bool}.
  /// Body: `PartListModel` của vật tư cần cập nhật.
  static const String approvedNewCode = '/ProjectPartList/approved-newcode';

  /// Check trước khi duyệt mới — backend validate điều kiện nghiệp vụ và
  /// trả `{ status, message }`. Nếu `message == "Đã xử lý thành công!"`
  /// thì mới được phép gọi tiếp [approvedNewCode].
  /// POST /ProjectPartList/check-approve-newcode.
  static const String checkApproveNewCode =
      '/ProjectPartList/check-approve-newcode';

  /// Duyệt tích xanh / huỷ duyệt tích xanh cho 1 vật tư.
  /// POST /ProjectPartList/approved-fix?isFix={bool}.
  /// Body: danh sách rút gọn các field của vật tư cần cập nhật.
  static const String approvedFix = '/ProjectPartList/approved-fix';

  /// Yêu cầu chuyển kho cho vật tư.
  /// POST /ProjectPartList/request-export.
  /// Body: `{ "WarehouseCode": "HN|HCM|BN|HP|DP", "ListItem": [ ... ] }`.
  static const String requestExport = '/ProjectPartList/request-export';

  // CRM - Tổng hợp khách hàng
  /// Danh sách khách hàng + dự án tương ứng (dữ liệu tổng hợp CRM).
  /// API: GET /Customer/customer-synthetic.
  static const String getCustomerSynthetic = '/Customer/customer-synthetic';

  // CRM - Lead Marketing
  /// Danh sách nhân viên sale.
  /// API: GET /Lead/get-sale-employees?onlyAssignable=false.
  static const String getLeadSaleEmployees = '/Lead/get-sale-employees';

  /// Danh sách nhân viên marketing.
  /// API: GET /Lead/get-marketing-employees.
  static const String getLeadMarketingEmployees =
      '/Lead/get-marketing-employees';

  /// Danh sách nguồn lead.
  /// API: GET /LeadSource?sourceGroup=0.
  static const String getLeadSource = '/LeadSource';

  /// Tạo/sửa nguồn lead.
  /// API: POST /LeadSource.
  /// Payload: { "ID": 0, "Code": "...", "Name": "...", "SourceGroup": 1|2, "STT": ..., "Note": "..." }.
  static const String leadSource = '/LeadSource';

  /// Xoá nguồn lead.
  /// API: POST /LeadSource/delete.
  /// Payload: [12, 13, ...].
  static const String leadSourceDelete = '/LeadSource/delete';

  /// Quyền của người dùng hiện tại trong module Lead.
  /// API: GET /Lead/get-role-context.
  static const String getLeadRoleContext = '/Lead/get-role-context';

  /// Danh sách phiếu lead.
  /// API: GET /Lead/get-data?ViewMode=1&DateStart=...&DateEnd=...&...
  static const String getLeadData = '/Lead/get-data';

  /// Chi tiết phiếu lead (kèm hoạt động, lịch sử và quyền thao tác).
  /// API: GET /Lead/get-detail?id=11320.
  static const String getLeadDetail = '/Lead/get-detail';

  /// Danh sách file đính kèm của phiếu lead.
  /// API: GET /Lead/get-files?customerContactId=11294&fileType=1.
  static const String getLeadFiles = '/Lead/get-files';

  /// Lưu file đính kèm của phiếu lead.
  /// API: POST /Lead/customer-po?customerContactId=11342&fileType=1&note=
  ///
  /// Body multipart gồm `customerContactId`, `fileType`, `note` và `files`.
  static const String leadCustomerPo = '/Lead/customer-po';

  /// Xoá file đính kèm của phiếu lead.
  /// API: GET /Lead/deleted-files?customerContactFileId=10.
  static const String deleteLeadFile = '/Lead/deleted-files';

  /// Danh sách nhóm hàng (loại PO) dùng khi tạo phiếu lead.
  /// API: GET /Lead/po-types.
  static const String getLeadPoTypes = '/Lead/po-types';

  /// Kiểm tra trùng lặp phiếu lead theo SĐT / email / tên công ty.
  /// API: POST /Lead/check-duplicate.
  static const String checkLeadDuplicate = '/Lead/check-duplicate';

  /// Tạo / cập nhật phiếu lead.
  /// API: POST /Lead/save-data.
  static const String saveLeadData = '/Lead/save-data';

  /// Xoá phiếu lead.
  /// API: POST /Lead/delete — body là mảng ID phiếu cần xoá.
  static const String deleteLead = '/Lead/delete';

  /// Ghi hoạt động lên phiếu lead.
  /// API: POST /Lead/save-activity.
  static const String saveLeadActivity = '/Lead/save-activity';

  /// Xác nhận TT không phù hợp — loại bỏ lead khỏi danh sách theo dõi.
  /// API: POST /Lead/disqualify — body `{ "Ids": [11337], "Note": "..." }`.
  static const String disqualifyLead = '/Lead/disqualify';

  /// Huỷ xác nhận TT không phù hợp — mở lại lead.
  /// API: POST /Lead/reopen — body `{ "Ids": [11337], "Note": "..." }`.
  static const String reopenLead = '/Lead/reopen';

  /// Phân công lead cho nhân viên sale.
  /// API: POST /Lead/assign — body `{ "Ids": [11340], "SaleEmployeeID": 752,
  /// "Note": "..." }`.
  static const String assignLead = '/Lead/assign';

  /// Hoàn trả lead về cho Marketing.
  /// API: POST /Lead/return — body `{ "LeadID": 11340, "Reason": "..." }`.
  static const String returnLead = '/Lead/return';

  /// Xác nhận lead không thành công (chuyển sang Thất bại).
  /// API: POST /Lead/close — body `{ "LeadID": 11317, "IsConverted": false,
  /// "LostReason": "..." }`.
  static const String closeLead = '/Lead/close';

  /// Danh sách Leader Sale nhận bàn giao.
  /// API: GET /Lead/get-sale-leaders.
  static const String getLeadSaleLeaders = '/Lead/get-sale-leaders';

  /// Danh sách Admin Sale.
  /// API: GET /Lead/get-sale-admin.
  static const String getLeadSaleAdmin = '/Lead/get-sale-admin';

  /// Lấy Admin Sale tương ứng với Leader Sale đã chọn.
  /// API: GET /Lead/admin-sale-id?leaderSaleId=36.
  static const String getLeadAdminSaleId = '/Lead/admin-sale-id';

  /// Bàn giao lead cho Leader Sale.
  /// API: POST /Lead/handover — body `{ "Ids": [11340], "LeaderEmployeeID": 23,
  /// "AdminSaleID": 518, "Note": "..." }`.
  static const String handoverLead = '/Lead/handover';

  // CRM - Danh mục khách hàng (dùng khi tạo phiếu lead)
  /// Danh sách lĩnh vực của khách hàng.
  /// API: GET /Customer/get-customer-industry.
  static const String getCustomerIndustries = '/Customer/get-customer-industry';

  /// Danh sách ngành nghề của khách hàng.
  /// API: GET /Customer/get-customer-specialization.
  static const String getCustomerSpecializations =
      '/Customer/get-customer-specialization';

  /// Danh sách lĩnh vực kinh doanh (business field).
  /// API: GET /Customer/get-business-field.
  static const String getBusinessFields = '/Customer/get-business-field';

  /// Danh sách tỉnh/thành.
  /// API: GET /Customer/get-provinces.
  static const String getCustomerProvinces = '/Customer/get-provinces';

  /// Danh sách khách hàng.
  /// API: GET /Customer/get-customers.
  static const String getCustomerList = '/Customer/get-customers';

  /// Chi tiết khách hàng.
  /// API: GET /Customer/get-detail?id=3.
  static const String getCustomerDetail = '/Customer/get-detail';
}
