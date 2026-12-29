import 'package:injectable/injectable.dart';

import '../../../../../../../../../../base/network/dio/dio_base_api_service.dart';
import '../../../../../../../../../../base/network/models/base_data.dart';
import '../../../../../../../../../../common/constants.dart';
import '../models/approve_timesheet_model.dart';

@injectable
class ApproveTimeSheetService extends DioBaseApiService {
  ApproveTimeSheetService(super.dio);

  // Service lấy dữ liệu danh sách duyệt
  Future<BaseData<List<ApproveTimesheetItem>>> getApproveTimesheet({
    required Map<String, dynamic> payload,
  }) async {
    final body = payload;
    return post<BaseData<List<ApproveTimesheetItem>>>(
      ApiEndPoint.getApproveTimesheet,
      body: body,
      parser: (json) => BaseData<List<ApproveTimesheetItem>>.fromJson(
        json,
        (data) => (data as List)
            .map(
              (e) => ApproveTimesheetItem.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
    );
  }

  // Service lấy dữ liệu team của người dùng
  Future<BaseData<List<UserTeamItem>>> getApproveUserTeam() async {
    return get<BaseData<List<UserTeamItem>>>(
      ApiEndPoint.getApproveUserTeam,
      parser: (json) => BaseData<List<UserTeamItem>>.fromJson(
        json,
        (data) => (data as List)
            .map((e) => UserTeamItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
  }

  // Service lấy dữ liệu của Senior
  Future<BaseData<List<SeniorInfoItem>>> getApproveSeniorInfo() async{
    return get<BaseData<List<SeniorInfoItem>>>(
      ApiEndPoint.getApproveSeniorInfo,
        parser: (json) => BaseData<List<SeniorInfoItem>>.fromJson(
        json,
            (data) => (data as List)
            .map((e) => SeniorInfoItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
  }

  // Service lấy số lượng phiếu chờ duyệt theo từng loại (badge menu "Duyệt công")
  //
  // Payload riêng cho API này (không dùng chung payload của API lấy danh sách
  // phiếu): `IsTBPKT = true` → lấy phiếu đang chờ TBP duyệt.
  Future<BaseData<List<ApproveTimesheetQuantity>>> getApproveQuantityByType({
    required int employeeId,
  }) async {
    return post<BaseData<List<ApproveTimesheetQuantity>>>(
      ApiEndPoint.getApproveQuantityByType,
      body: _buildQuantityPayload(employeeId: employeeId),
      parser: (json) => BaseData<List<ApproveTimesheetQuantity>>.fromJson(
        json,
        (data) => (data as List)
            .map(
              (e) => ApproveTimesheetQuantity.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
    );
  }

  /// Payload riêng cho `/home/get-approve-quantity-by-type`.
  ///
  /// Khoảng ngày lấy trọn tháng hiện tại (UTC), `TType = 0` → API trả số
  /// lượng của tất cả loại phiếu.
  Map<String, dynamic> _buildQuantityPayload({required int employeeId}) {
    final now = DateTime.now();
    final dateStart = DateTime.utc(now.year, now.month, 1);
    final dateEnd = DateTime.utc(now.year, now.month + 1, 0);
    return {
      "FilterText": "",
      "DateStart": dateStart.toIso8601String(),
      "DateEnd": dateEnd.toIso8601String(),
      "IDApprovedTP": employeeId,
      "Status": 0,
      "DeleteFlag": 0,
      "EmployeeID": 0,
      "TType": 0,
      "StatusSenior": -1,
      "StatusHR": -1,
      "StatusBGD": -1,
      "UserTeamID": 0,
      "SeniorID": 0,
      "IsTBPKT": true,
    };
  }

  // Service duyệt / từ chối hàng loạt (Senior)
  Future<BaseData<void>> approveSenior({
    required List<Map<String, dynamic>> items,
    required bool isApproved,
  }) async {
    return post<BaseData<void>>(
      ApiEndPoint.approveSeniorNew,
      body: {
        'Items': items,
        'IsApproved': isApproved,
      },
      parser: (json) => BaseData.fromJson(json, (_) {}),
    );
  }

  // Service duyệt / từ chối hàng loạt (TBP)
  Future<BaseData<void>> approveTBP({
    required List<Map<String, dynamic>> items,
    required bool isApproved,
  }) async {
    return post<BaseData<void>>(
      ApiEndPoint.approveTBPNew,
      body: {
        'Items': items,
        'IsApproved': isApproved,
      },
      parser: (json) => BaseData.fromJson(json, (_) {}),
    );
  }
}
