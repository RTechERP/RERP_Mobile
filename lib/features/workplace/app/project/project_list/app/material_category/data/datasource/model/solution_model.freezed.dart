// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'solution_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SolutionModel _$SolutionModelFromJson(Map<String, dynamic> json) {
  return _SolutionModel.fromJson(json);
}

/// @nodoc
mixin _$SolutionModel {
  @JsonKey(name: 'ID')
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'ProjectID')
  int? get projectId => throw _privateConstructorUsedError;
  @JsonKey(name: 'ProjectRequestID')
  int? get projectRequestId => throw _privateConstructorUsedError;
  @JsonKey(name: 'STT')
  int? get stt => throw _privateConstructorUsedError;
  @JsonKey(name: 'DateSolution')
  String? get dateSolution => throw _privateConstructorUsedError;
  @JsonKey(name: 'DeadlineSolution')
  String? get deadlineSolution => throw _privateConstructorUsedError;
  @JsonKey(name: 'CodeSolution')
  String? get codeSolution => throw _privateConstructorUsedError;
  @JsonKey(name: 'SolutionName')
  String? get solutionName => throw _privateConstructorUsedError;
  @JsonKey(name: 'ContentSolution')
  String? get contentSolution => throw _privateConstructorUsedError;
  @JsonKey(name: 'CustomerDemand')
  String? get customerDemand => throw _privateConstructorUsedError;
  @JsonKey(name: 'ScopeIncluded')
  String? get scopeIncluded => throw _privateConstructorUsedError;
  @JsonKey(name: 'ScopeExcluded')
  String? get scopeExcluded => throw _privateConstructorUsedError;
  @JsonKey(name: 'Note')
  String? get note => throw _privateConstructorUsedError;
  @JsonKey(name: 'CreatedBy')
  String? get createdBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'CreatedDate')
  String? get createdDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedDate')
  String? get updatedDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'StatusSolution')
  int? get statusSolution => throw _privateConstructorUsedError;
  @JsonKey(name: 'IsApprovedPrice')
  bool? get isApprovedPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'IsApprovedPO')
  bool? get isApprovedPO => throw _privateConstructorUsedError;
  @JsonKey(name: 'EmployeeApprovedPriceID')
  int? get employeeApprovedPriceId => throw _privateConstructorUsedError;
  @JsonKey(name: 'EmployeeApprovedPOID')
  int? get employeeApprovedPOId => throw _privateConstructorUsedError;
  @JsonKey(name: 'PriceReportDeadline')
  String? get priceReportDeadline => throw _privateConstructorUsedError;
  @JsonKey(name: 'IsDeleted')
  bool? get isDeleted => throw _privateConstructorUsedError;
  @JsonKey(name: 'CodeRequest')
  String? get codeRequest => throw _privateConstructorUsedError;
  @JsonKey(name: 'STTRequest')
  int? get sttRequest => throw _privateConstructorUsedError;
  @JsonKey(name: 'ListCodeRequest')
  String? get listCodeRequest => throw _privateConstructorUsedError;
  @JsonKey(name: 'ListDepartmentName')
  String? get listDepartmentName => throw _privateConstructorUsedError;
  @JsonKey(name: 'ListDetailIDs')
  String? get listDetailIds => throw _privateConstructorUsedError;
  @JsonKey(name: 'ListRequestIDs')
  String? get listRequestIds => throw _privateConstructorUsedError;
  @JsonKey(name: 'ProjectCode')
  String? get projectCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'ProjectName')
  String? get projectName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SolutionModelCopyWith<SolutionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SolutionModelCopyWith<$Res> {
  factory $SolutionModelCopyWith(
    SolutionModel value,
    $Res Function(SolutionModel) then,
  ) = _$SolutionModelCopyWithImpl<$Res, SolutionModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'ID') int? id,
    @JsonKey(name: 'ProjectID') int? projectId,
    @JsonKey(name: 'ProjectRequestID') int? projectRequestId,
    @JsonKey(name: 'STT') int? stt,
    @JsonKey(name: 'DateSolution') String? dateSolution,
    @JsonKey(name: 'DeadlineSolution') String? deadlineSolution,
    @JsonKey(name: 'CodeSolution') String? codeSolution,
    @JsonKey(name: 'SolutionName') String? solutionName,
    @JsonKey(name: 'ContentSolution') String? contentSolution,
    @JsonKey(name: 'CustomerDemand') String? customerDemand,
    @JsonKey(name: 'ScopeIncluded') String? scopeIncluded,
    @JsonKey(name: 'ScopeExcluded') String? scopeExcluded,
    @JsonKey(name: 'Note') String? note,
    @JsonKey(name: 'CreatedBy') String? createdBy,
    @JsonKey(name: 'CreatedDate') String? createdDate,
    @JsonKey(name: 'UpdatedBy') String? updatedBy,
    @JsonKey(name: 'UpdatedDate') String? updatedDate,
    @JsonKey(name: 'StatusSolution') int? statusSolution,
    @JsonKey(name: 'IsApprovedPrice') bool? isApprovedPrice,
    @JsonKey(name: 'IsApprovedPO') bool? isApprovedPO,
    @JsonKey(name: 'EmployeeApprovedPriceID') int? employeeApprovedPriceId,
    @JsonKey(name: 'EmployeeApprovedPOID') int? employeeApprovedPOId,
    @JsonKey(name: 'PriceReportDeadline') String? priceReportDeadline,
    @JsonKey(name: 'IsDeleted') bool? isDeleted,
    @JsonKey(name: 'CodeRequest') String? codeRequest,
    @JsonKey(name: 'STTRequest') int? sttRequest,
    @JsonKey(name: 'ListCodeRequest') String? listCodeRequest,
    @JsonKey(name: 'ListDepartmentName') String? listDepartmentName,
    @JsonKey(name: 'ListDetailIDs') String? listDetailIds,
    @JsonKey(name: 'ListRequestIDs') String? listRequestIds,
    @JsonKey(name: 'ProjectCode') String? projectCode,
    @JsonKey(name: 'ProjectName') String? projectName,
  });
}

/// @nodoc
class _$SolutionModelCopyWithImpl<$Res, $Val extends SolutionModel>
    implements $SolutionModelCopyWith<$Res> {
  _$SolutionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? projectId = freezed,
    Object? projectRequestId = freezed,
    Object? stt = freezed,
    Object? dateSolution = freezed,
    Object? deadlineSolution = freezed,
    Object? codeSolution = freezed,
    Object? solutionName = freezed,
    Object? contentSolution = freezed,
    Object? customerDemand = freezed,
    Object? scopeIncluded = freezed,
    Object? scopeExcluded = freezed,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? createdDate = freezed,
    Object? updatedBy = freezed,
    Object? updatedDate = freezed,
    Object? statusSolution = freezed,
    Object? isApprovedPrice = freezed,
    Object? isApprovedPO = freezed,
    Object? employeeApprovedPriceId = freezed,
    Object? employeeApprovedPOId = freezed,
    Object? priceReportDeadline = freezed,
    Object? isDeleted = freezed,
    Object? codeRequest = freezed,
    Object? sttRequest = freezed,
    Object? listCodeRequest = freezed,
    Object? listDepartmentName = freezed,
    Object? listDetailIds = freezed,
    Object? listRequestIds = freezed,
    Object? projectCode = freezed,
    Object? projectName = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            projectId: freezed == projectId
                ? _value.projectId
                : projectId // ignore: cast_nullable_to_non_nullable
                      as int?,
            projectRequestId: freezed == projectRequestId
                ? _value.projectRequestId
                : projectRequestId // ignore: cast_nullable_to_non_nullable
                      as int?,
            stt: freezed == stt
                ? _value.stt
                : stt // ignore: cast_nullable_to_non_nullable
                      as int?,
            dateSolution: freezed == dateSolution
                ? _value.dateSolution
                : dateSolution // ignore: cast_nullable_to_non_nullable
                      as String?,
            deadlineSolution: freezed == deadlineSolution
                ? _value.deadlineSolution
                : deadlineSolution // ignore: cast_nullable_to_non_nullable
                      as String?,
            codeSolution: freezed == codeSolution
                ? _value.codeSolution
                : codeSolution // ignore: cast_nullable_to_non_nullable
                      as String?,
            solutionName: freezed == solutionName
                ? _value.solutionName
                : solutionName // ignore: cast_nullable_to_non_nullable
                      as String?,
            contentSolution: freezed == contentSolution
                ? _value.contentSolution
                : contentSolution // ignore: cast_nullable_to_non_nullable
                      as String?,
            customerDemand: freezed == customerDemand
                ? _value.customerDemand
                : customerDemand // ignore: cast_nullable_to_non_nullable
                      as String?,
            scopeIncluded: freezed == scopeIncluded
                ? _value.scopeIncluded
                : scopeIncluded // ignore: cast_nullable_to_non_nullable
                      as String?,
            scopeExcluded: freezed == scopeExcluded
                ? _value.scopeExcluded
                : scopeExcluded // ignore: cast_nullable_to_non_nullable
                      as String?,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdBy: freezed == createdBy
                ? _value.createdBy
                : createdBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdDate: freezed == createdDate
                ? _value.createdDate
                : createdDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedBy: freezed == updatedBy
                ? _value.updatedBy
                : updatedBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedDate: freezed == updatedDate
                ? _value.updatedDate
                : updatedDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            statusSolution: freezed == statusSolution
                ? _value.statusSolution
                : statusSolution // ignore: cast_nullable_to_non_nullable
                      as int?,
            isApprovedPrice: freezed == isApprovedPrice
                ? _value.isApprovedPrice
                : isApprovedPrice // ignore: cast_nullable_to_non_nullable
                      as bool?,
            isApprovedPO: freezed == isApprovedPO
                ? _value.isApprovedPO
                : isApprovedPO // ignore: cast_nullable_to_non_nullable
                      as bool?,
            employeeApprovedPriceId: freezed == employeeApprovedPriceId
                ? _value.employeeApprovedPriceId
                : employeeApprovedPriceId // ignore: cast_nullable_to_non_nullable
                      as int?,
            employeeApprovedPOId: freezed == employeeApprovedPOId
                ? _value.employeeApprovedPOId
                : employeeApprovedPOId // ignore: cast_nullable_to_non_nullable
                      as int?,
            priceReportDeadline: freezed == priceReportDeadline
                ? _value.priceReportDeadline
                : priceReportDeadline // ignore: cast_nullable_to_non_nullable
                      as String?,
            isDeleted: freezed == isDeleted
                ? _value.isDeleted
                : isDeleted // ignore: cast_nullable_to_non_nullable
                      as bool?,
            codeRequest: freezed == codeRequest
                ? _value.codeRequest
                : codeRequest // ignore: cast_nullable_to_non_nullable
                      as String?,
            sttRequest: freezed == sttRequest
                ? _value.sttRequest
                : sttRequest // ignore: cast_nullable_to_non_nullable
                      as int?,
            listCodeRequest: freezed == listCodeRequest
                ? _value.listCodeRequest
                : listCodeRequest // ignore: cast_nullable_to_non_nullable
                      as String?,
            listDepartmentName: freezed == listDepartmentName
                ? _value.listDepartmentName
                : listDepartmentName // ignore: cast_nullable_to_non_nullable
                      as String?,
            listDetailIds: freezed == listDetailIds
                ? _value.listDetailIds
                : listDetailIds // ignore: cast_nullable_to_non_nullable
                      as String?,
            listRequestIds: freezed == listRequestIds
                ? _value.listRequestIds
                : listRequestIds // ignore: cast_nullable_to_non_nullable
                      as String?,
            projectCode: freezed == projectCode
                ? _value.projectCode
                : projectCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            projectName: freezed == projectName
                ? _value.projectName
                : projectName // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SolutionModelImplCopyWith<$Res>
    implements $SolutionModelCopyWith<$Res> {
  factory _$$SolutionModelImplCopyWith(
    _$SolutionModelImpl value,
    $Res Function(_$SolutionModelImpl) then,
  ) = __$$SolutionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'ID') int? id,
    @JsonKey(name: 'ProjectID') int? projectId,
    @JsonKey(name: 'ProjectRequestID') int? projectRequestId,
    @JsonKey(name: 'STT') int? stt,
    @JsonKey(name: 'DateSolution') String? dateSolution,
    @JsonKey(name: 'DeadlineSolution') String? deadlineSolution,
    @JsonKey(name: 'CodeSolution') String? codeSolution,
    @JsonKey(name: 'SolutionName') String? solutionName,
    @JsonKey(name: 'ContentSolution') String? contentSolution,
    @JsonKey(name: 'CustomerDemand') String? customerDemand,
    @JsonKey(name: 'ScopeIncluded') String? scopeIncluded,
    @JsonKey(name: 'ScopeExcluded') String? scopeExcluded,
    @JsonKey(name: 'Note') String? note,
    @JsonKey(name: 'CreatedBy') String? createdBy,
    @JsonKey(name: 'CreatedDate') String? createdDate,
    @JsonKey(name: 'UpdatedBy') String? updatedBy,
    @JsonKey(name: 'UpdatedDate') String? updatedDate,
    @JsonKey(name: 'StatusSolution') int? statusSolution,
    @JsonKey(name: 'IsApprovedPrice') bool? isApprovedPrice,
    @JsonKey(name: 'IsApprovedPO') bool? isApprovedPO,
    @JsonKey(name: 'EmployeeApprovedPriceID') int? employeeApprovedPriceId,
    @JsonKey(name: 'EmployeeApprovedPOID') int? employeeApprovedPOId,
    @JsonKey(name: 'PriceReportDeadline') String? priceReportDeadline,
    @JsonKey(name: 'IsDeleted') bool? isDeleted,
    @JsonKey(name: 'CodeRequest') String? codeRequest,
    @JsonKey(name: 'STTRequest') int? sttRequest,
    @JsonKey(name: 'ListCodeRequest') String? listCodeRequest,
    @JsonKey(name: 'ListDepartmentName') String? listDepartmentName,
    @JsonKey(name: 'ListDetailIDs') String? listDetailIds,
    @JsonKey(name: 'ListRequestIDs') String? listRequestIds,
    @JsonKey(name: 'ProjectCode') String? projectCode,
    @JsonKey(name: 'ProjectName') String? projectName,
  });
}

/// @nodoc
class __$$SolutionModelImplCopyWithImpl<$Res>
    extends _$SolutionModelCopyWithImpl<$Res, _$SolutionModelImpl>
    implements _$$SolutionModelImplCopyWith<$Res> {
  __$$SolutionModelImplCopyWithImpl(
    _$SolutionModelImpl _value,
    $Res Function(_$SolutionModelImpl) _then,
  ) : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? projectId = freezed,
    Object? projectRequestId = freezed,
    Object? stt = freezed,
    Object? dateSolution = freezed,
    Object? deadlineSolution = freezed,
    Object? codeSolution = freezed,
    Object? solutionName = freezed,
    Object? contentSolution = freezed,
    Object? customerDemand = freezed,
    Object? scopeIncluded = freezed,
    Object? scopeExcluded = freezed,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? createdDate = freezed,
    Object? updatedBy = freezed,
    Object? updatedDate = freezed,
    Object? statusSolution = freezed,
    Object? isApprovedPrice = freezed,
    Object? isApprovedPO = freezed,
    Object? employeeApprovedPriceId = freezed,
    Object? employeeApprovedPOId = freezed,
    Object? priceReportDeadline = freezed,
    Object? isDeleted = freezed,
    Object? codeRequest = freezed,
    Object? sttRequest = freezed,
    Object? listCodeRequest = freezed,
    Object? listDepartmentName = freezed,
    Object? listDetailIds = freezed,
    Object? listRequestIds = freezed,
    Object? projectCode = freezed,
    Object? projectName = freezed,
  }) {
    return _then(
      _$SolutionModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        projectId: freezed == projectId
            ? _value.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as int?,
        projectRequestId: freezed == projectRequestId
            ? _value.projectRequestId
            : projectRequestId // ignore: cast_nullable_to_non_nullable
                  as int?,
        stt: freezed == stt
            ? _value.stt
            : stt // ignore: cast_nullable_to_non_nullable
                  as int?,
        dateSolution: freezed == dateSolution
            ? _value.dateSolution
            : dateSolution // ignore: cast_nullable_to_non_nullable
                  as String?,
        deadlineSolution: freezed == deadlineSolution
            ? _value.deadlineSolution
            : deadlineSolution // ignore: cast_nullable_to_non_nullable
                  as String?,
        codeSolution: freezed == codeSolution
            ? _value.codeSolution
            : codeSolution // ignore: cast_nullable_to_non_nullable
                  as String?,
        solutionName: freezed == solutionName
            ? _value.solutionName
            : solutionName // ignore: cast_nullable_to_non_nullable
                  as String?,
        contentSolution: freezed == contentSolution
            ? _value.contentSolution
            : contentSolution // ignore: cast_nullable_to_non_nullable
                  as String?,
        customerDemand: freezed == customerDemand
            ? _value.customerDemand
            : customerDemand // ignore: cast_nullable_to_non_nullable
                  as String?,
        scopeIncluded: freezed == scopeIncluded
            ? _value.scopeIncluded
            : scopeIncluded // ignore: cast_nullable_to_non_nullable
                  as String?,
        scopeExcluded: freezed == scopeExcluded
            ? _value.scopeExcluded
            : scopeExcluded // ignore: cast_nullable_to_non_nullable
                  as String?,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdBy: freezed == createdBy
            ? _value.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdDate: freezed == createdDate
            ? _value.createdDate
            : createdDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedBy: freezed == updatedBy
            ? _value.updatedBy
            : updatedBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedDate: freezed == updatedDate
            ? _value.updatedDate
            : updatedDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        statusSolution: freezed == statusSolution
            ? _value.statusSolution
            : statusSolution // ignore: cast_nullable_to_non_nullable
                  as int?,
        isApprovedPrice: freezed == isApprovedPrice
            ? _value.isApprovedPrice
            : isApprovedPrice // ignore: cast_nullable_to_non_nullable
                  as bool?,
        isApprovedPO: freezed == isApprovedPO
            ? _value.isApprovedPO
            : isApprovedPO // ignore: cast_nullable_to_non_nullable
                  as bool?,
        employeeApprovedPriceId: freezed == employeeApprovedPriceId
            ? _value.employeeApprovedPriceId
            : employeeApprovedPriceId // ignore: cast_nullable_to_non_nullable
                  as int?,
        employeeApprovedPOId: freezed == employeeApprovedPOId
            ? _value.employeeApprovedPOId
            : employeeApprovedPOId // ignore: cast_nullable_to_non_nullable
                  as int?,
        priceReportDeadline: freezed == priceReportDeadline
            ? _value.priceReportDeadline
            : priceReportDeadline // ignore: cast_nullable_to_non_nullable
                  as String?,
        isDeleted: freezed == isDeleted
            ? _value.isDeleted
            : isDeleted // ignore: cast_nullable_to_non_nullable
                  as bool?,
        codeRequest: freezed == codeRequest
            ? _value.codeRequest
            : codeRequest // ignore: cast_nullable_to_non_nullable
                  as String?,
        sttRequest: freezed == sttRequest
            ? _value.sttRequest
            : sttRequest // ignore: cast_nullable_to_non_nullable
                  as int?,
        listCodeRequest: freezed == listCodeRequest
            ? _value.listCodeRequest
            : listCodeRequest // ignore: cast_nullable_to_non_nullable
                  as String?,
        listDepartmentName: freezed == listDepartmentName
            ? _value.listDepartmentName
            : listDepartmentName // ignore: cast_nullable_to_non_nullable
                  as String?,
        listDetailIds: freezed == listDetailIds
            ? _value.listDetailIds
            : listDetailIds // ignore: cast_nullable_to_non_nullable
                  as String?,
        listRequestIds: freezed == listRequestIds
            ? _value.listRequestIds
            : listRequestIds // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectCode: freezed == projectCode
            ? _value.projectCode
            : projectCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectName: freezed == projectName
            ? _value.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SolutionModelImpl implements _SolutionModel {
  const _$SolutionModelImpl({
    @JsonKey(name: 'ID') this.id,
    @JsonKey(name: 'ProjectID') this.projectId,
    @JsonKey(name: 'ProjectRequestID') this.projectRequestId,
    @JsonKey(name: 'STT') this.stt,
    @JsonKey(name: 'DateSolution') this.dateSolution,
    @JsonKey(name: 'DeadlineSolution') this.deadlineSolution,
    @JsonKey(name: 'CodeSolution') this.codeSolution,
    @JsonKey(name: 'SolutionName') this.solutionName,
    @JsonKey(name: 'ContentSolution') this.contentSolution,
    @JsonKey(name: 'CustomerDemand') this.customerDemand,
    @JsonKey(name: 'ScopeIncluded') this.scopeIncluded,
    @JsonKey(name: 'ScopeExcluded') this.scopeExcluded,
    @JsonKey(name: 'Note') this.note,
    @JsonKey(name: 'CreatedBy') this.createdBy,
    @JsonKey(name: 'CreatedDate') this.createdDate,
    @JsonKey(name: 'UpdatedBy') this.updatedBy,
    @JsonKey(name: 'UpdatedDate') this.updatedDate,
    @JsonKey(name: 'StatusSolution') this.statusSolution,
    @JsonKey(name: 'IsApprovedPrice') this.isApprovedPrice,
    @JsonKey(name: 'IsApprovedPO') this.isApprovedPO,
    @JsonKey(name: 'EmployeeApprovedPriceID') this.employeeApprovedPriceId,
    @JsonKey(name: 'EmployeeApprovedPOID') this.employeeApprovedPOId,
    @JsonKey(name: 'PriceReportDeadline') this.priceReportDeadline,
    @JsonKey(name: 'IsDeleted') this.isDeleted,
    @JsonKey(name: 'CodeRequest') this.codeRequest,
    @JsonKey(name: 'STTRequest') this.sttRequest,
    @JsonKey(name: 'ListCodeRequest') this.listCodeRequest,
    @JsonKey(name: 'ListDepartmentName') this.listDepartmentName,
    @JsonKey(name: 'ListDetailIDs') this.listDetailIds,
    @JsonKey(name: 'ListRequestIDs') this.listRequestIds,
    @JsonKey(name: 'ProjectCode') this.projectCode,
    @JsonKey(name: 'ProjectName') this.projectName,
  });

  factory _$SolutionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SolutionModelImplFromJson(json);

  @override
  @JsonKey(name: 'ID')
  final int? id;
  @override
  @JsonKey(name: 'ProjectID')
  final int? projectId;
  @override
  @JsonKey(name: 'ProjectRequestID')
  final int? projectRequestId;
  @override
  @JsonKey(name: 'STT')
  final int? stt;
  @override
  @JsonKey(name: 'DateSolution')
  final String? dateSolution;
  @override
  @JsonKey(name: 'DeadlineSolution')
  final String? deadlineSolution;
  @override
  @JsonKey(name: 'CodeSolution')
  final String? codeSolution;
  @override
  @JsonKey(name: 'SolutionName')
  final String? solutionName;
  @override
  @JsonKey(name: 'ContentSolution')
  final String? contentSolution;
  @override
  @JsonKey(name: 'CustomerDemand')
  final String? customerDemand;
  @override
  @JsonKey(name: 'ScopeIncluded')
  final String? scopeIncluded;
  @override
  @JsonKey(name: 'ScopeExcluded')
  final String? scopeExcluded;
  @override
  @JsonKey(name: 'Note')
  final String? note;
  @override
  @JsonKey(name: 'CreatedBy')
  final String? createdBy;
  @override
  @JsonKey(name: 'CreatedDate')
  final String? createdDate;
  @override
  @JsonKey(name: 'UpdatedBy')
  final String? updatedBy;
  @override
  @JsonKey(name: 'UpdatedDate')
  final String? updatedDate;
  @override
  @JsonKey(name: 'StatusSolution')
  final int? statusSolution;
  @override
  @JsonKey(name: 'IsApprovedPrice')
  final bool? isApprovedPrice;
  @override
  @JsonKey(name: 'IsApprovedPO')
  final bool? isApprovedPO;
  @override
  @JsonKey(name: 'EmployeeApprovedPriceID')
  final int? employeeApprovedPriceId;
  @override
  @JsonKey(name: 'EmployeeApprovedPOID')
  final int? employeeApprovedPOId;
  @override
  @JsonKey(name: 'PriceReportDeadline')
  final String? priceReportDeadline;
  @override
  @JsonKey(name: 'IsDeleted')
  final bool? isDeleted;
  @override
  @JsonKey(name: 'CodeRequest')
  final String? codeRequest;
  @override
  @JsonKey(name: 'STTRequest')
  final int? sttRequest;
  @override
  @JsonKey(name: 'ListCodeRequest')
  final String? listCodeRequest;
  @override
  @JsonKey(name: 'ListDepartmentName')
  final String? listDepartmentName;
  @override
  @JsonKey(name: 'ListDetailIDs')
  final String? listDetailIds;
  @override
  @JsonKey(name: 'ListRequestIDs')
  final String? listRequestIds;
  @override
  @JsonKey(name: 'ProjectCode')
  final String? projectCode;
  @override
  @JsonKey(name: 'ProjectName')
  final String? projectName;

  @override
  String toString() {
    return 'SolutionModel(id: $id, projectId: $projectId, projectRequestId: $projectRequestId, stt: $stt, dateSolution: $dateSolution, deadlineSolution: $deadlineSolution, codeSolution: $codeSolution, solutionName: $solutionName, contentSolution: $contentSolution, customerDemand: $customerDemand, scopeIncluded: $scopeIncluded, scopeExcluded: $scopeExcluded, note: $note, createdBy: $createdBy, createdDate: $createdDate, updatedBy: $updatedBy, updatedDate: $updatedDate, statusSolution: $statusSolution, isApprovedPrice: $isApprovedPrice, isApprovedPO: $isApprovedPO, employeeApprovedPriceId: $employeeApprovedPriceId, employeeApprovedPOId: $employeeApprovedPOId, priceReportDeadline: $priceReportDeadline, isDeleted: $isDeleted, codeRequest: $codeRequest, sttRequest: $sttRequest, listCodeRequest: $listCodeRequest, listDepartmentName: $listDepartmentName, listDetailIds: $listDetailIds, listRequestIds: $listRequestIds, projectCode: $projectCode, projectName: $projectName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SolutionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectRequestId, projectRequestId) ||
                other.projectRequestId == projectRequestId) &&
            (identical(other.stt, stt) || other.stt == stt) &&
            (identical(other.dateSolution, dateSolution) ||
                other.dateSolution == dateSolution) &&
            (identical(other.deadlineSolution, deadlineSolution) ||
                other.deadlineSolution == deadlineSolution) &&
            (identical(other.codeSolution, codeSolution) ||
                other.codeSolution == codeSolution) &&
            (identical(other.solutionName, solutionName) ||
                other.solutionName == solutionName) &&
            (identical(other.contentSolution, contentSolution) ||
                other.contentSolution == contentSolution) &&
            (identical(other.customerDemand, customerDemand) ||
                other.customerDemand == customerDemand) &&
            (identical(other.scopeIncluded, scopeIncluded) ||
                other.scopeIncluded == scopeIncluded) &&
            (identical(other.scopeExcluded, scopeExcluded) ||
                other.scopeExcluded == scopeExcluded) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.updatedDate, updatedDate) ||
                other.updatedDate == updatedDate) &&
            (identical(other.statusSolution, statusSolution) ||
                other.statusSolution == statusSolution) &&
            (identical(other.isApprovedPrice, isApprovedPrice) ||
                other.isApprovedPrice == isApprovedPrice) &&
            (identical(other.isApprovedPO, isApprovedPO) ||
                other.isApprovedPO == isApprovedPO) &&
            (identical(
                  other.employeeApprovedPriceId,
                  employeeApprovedPriceId,
                ) ||
                other.employeeApprovedPriceId == employeeApprovedPriceId) &&
            (identical(other.employeeApprovedPOId, employeeApprovedPOId) ||
                other.employeeApprovedPOId == employeeApprovedPOId) &&
            (identical(other.priceReportDeadline, priceReportDeadline) ||
                other.priceReportDeadline == priceReportDeadline) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.codeRequest, codeRequest) ||
                other.codeRequest == codeRequest) &&
            (identical(other.sttRequest, sttRequest) ||
                other.sttRequest == sttRequest) &&
            (identical(other.listCodeRequest, listCodeRequest) ||
                other.listCodeRequest == listCodeRequest) &&
            (identical(other.listDepartmentName, listDepartmentName) ||
                other.listDepartmentName == listDepartmentName) &&
            (identical(other.listDetailIds, listDetailIds) ||
                other.listDetailIds == listDetailIds) &&
            (identical(other.listRequestIds, listRequestIds) ||
                other.listRequestIds == listRequestIds) &&
            (identical(other.projectCode, projectCode) ||
                other.projectCode == projectCode) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    projectId,
    projectRequestId,
    stt,
    dateSolution,
    deadlineSolution,
    codeSolution,
    solutionName,
    contentSolution,
    customerDemand,
    scopeIncluded,
    scopeExcluded,
    note,
    createdBy,
    createdDate,
    updatedBy,
    updatedDate,
    statusSolution,
    isApprovedPrice,
    isApprovedPO,
    employeeApprovedPriceId,
    employeeApprovedPOId,
    priceReportDeadline,
    isDeleted,
    codeRequest,
    sttRequest,
    listCodeRequest,
    listDepartmentName,
    listDetailIds,
    listRequestIds,
    projectCode,
    projectName,
  ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SolutionModelImplCopyWith<_$SolutionModelImpl> get copyWith =>
      __$$SolutionModelImplCopyWithImpl<_$SolutionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SolutionModelImplToJson(this);
  }
}

abstract class _SolutionModel implements SolutionModel {
  const factory _SolutionModel({
    @JsonKey(name: 'ID') final int? id,
    @JsonKey(name: 'ProjectID') final int? projectId,
    @JsonKey(name: 'ProjectRequestID') final int? projectRequestId,
    @JsonKey(name: 'STT') final int? stt,
    @JsonKey(name: 'DateSolution') final String? dateSolution,
    @JsonKey(name: 'DeadlineSolution') final String? deadlineSolution,
    @JsonKey(name: 'CodeSolution') final String? codeSolution,
    @JsonKey(name: 'SolutionName') final String? solutionName,
    @JsonKey(name: 'ContentSolution') final String? contentSolution,
    @JsonKey(name: 'CustomerDemand') final String? customerDemand,
    @JsonKey(name: 'ScopeIncluded') final String? scopeIncluded,
    @JsonKey(name: 'ScopeExcluded') final String? scopeExcluded,
    @JsonKey(name: 'Note') final String? note,
    @JsonKey(name: 'CreatedBy') final String? createdBy,
    @JsonKey(name: 'CreatedDate') final String? createdDate,
    @JsonKey(name: 'UpdatedBy') final String? updatedBy,
    @JsonKey(name: 'UpdatedDate') final String? updatedDate,
    @JsonKey(name: 'StatusSolution') final int? statusSolution,
    @JsonKey(name: 'IsApprovedPrice') final bool? isApprovedPrice,
    @JsonKey(name: 'IsApprovedPO') final bool? isApprovedPO,
    @JsonKey(name: 'EmployeeApprovedPriceID')
    final int? employeeApprovedPriceId,
    @JsonKey(name: 'EmployeeApprovedPOID') final int? employeeApprovedPOId,
    @JsonKey(name: 'PriceReportDeadline') final String? priceReportDeadline,
    @JsonKey(name: 'IsDeleted') final bool? isDeleted,
    @JsonKey(name: 'CodeRequest') final String? codeRequest,
    @JsonKey(name: 'STTRequest') final int? sttRequest,
    @JsonKey(name: 'ListCodeRequest') final String? listCodeRequest,
    @JsonKey(name: 'ListDepartmentName') final String? listDepartmentName,
    @JsonKey(name: 'ListDetailIDs') final String? listDetailIds,
    @JsonKey(name: 'ListRequestIDs') final String? listRequestIds,
    @JsonKey(name: 'ProjectCode') final String? projectCode,
    @JsonKey(name: 'ProjectName') final String? projectName,
  }) = _$SolutionModelImpl;

  factory _SolutionModel.fromJson(Map<String, dynamic> json) =
      _$SolutionModelImpl.fromJson;

  @override
  @JsonKey(name: 'ID')
  int? get id;
  @override
  @JsonKey(name: 'ProjectID')
  int? get projectId;
  @override
  @JsonKey(name: 'ProjectRequestID')
  int? get projectRequestId;
  @override
  @JsonKey(name: 'STT')
  int? get stt;
  @override
  @JsonKey(name: 'DateSolution')
  String? get dateSolution;
  @override
  @JsonKey(name: 'DeadlineSolution')
  String? get deadlineSolution;
  @override
  @JsonKey(name: 'CodeSolution')
  String? get codeSolution;
  @override
  @JsonKey(name: 'SolutionName')
  String? get solutionName;
  @override
  @JsonKey(name: 'ContentSolution')
  String? get contentSolution;
  @override
  @JsonKey(name: 'CustomerDemand')
  String? get customerDemand;
  @override
  @JsonKey(name: 'ScopeIncluded')
  String? get scopeIncluded;
  @override
  @JsonKey(name: 'ScopeExcluded')
  String? get scopeExcluded;
  @override
  @JsonKey(name: 'Note')
  String? get note;
  @override
  @JsonKey(name: 'CreatedBy')
  String? get createdBy;
  @override
  @JsonKey(name: 'CreatedDate')
  String? get createdDate;
  @override
  @JsonKey(name: 'UpdatedBy')
  String? get updatedBy;
  @override
  @JsonKey(name: 'UpdatedDate')
  String? get updatedDate;
  @override
  @JsonKey(name: 'StatusSolution')
  int? get statusSolution;
  @override
  @JsonKey(name: 'IsApprovedPrice')
  bool? get isApprovedPrice;
  @override
  @JsonKey(name: 'IsApprovedPO')
  bool? get isApprovedPO;
  @override
  @JsonKey(name: 'EmployeeApprovedPriceID')
  int? get employeeApprovedPriceId;
  @override
  @JsonKey(name: 'EmployeeApprovedPOID')
  int? get employeeApprovedPOId;
  @override
  @JsonKey(name: 'PriceReportDeadline')
  String? get priceReportDeadline;
  @override
  @JsonKey(name: 'IsDeleted')
  bool? get isDeleted;
  @override
  @JsonKey(name: 'CodeRequest')
  String? get codeRequest;
  @override
  @JsonKey(name: 'STTRequest')
  int? get sttRequest;
  @override
  @JsonKey(name: 'ListCodeRequest')
  String? get listCodeRequest;
  @override
  @JsonKey(name: 'ListDepartmentName')
  String? get listDepartmentName;
  @override
  @JsonKey(name: 'ListDetailIDs')
  String? get listDetailIds;
  @override
  @JsonKey(name: 'ListRequestIDs')
  String? get listRequestIds;
  @override
  @JsonKey(name: 'ProjectCode')
  String? get projectCode;
  @override
  @JsonKey(name: 'ProjectName')
  String? get projectName;
  @override
  @JsonKey(ignore: true)
  _$$SolutionModelImplCopyWith<_$SolutionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
