part of 'personal_asset_bloc.dart';

@CopyWith()
class PersonalAssetState extends BaseBlocState {
  final List<PersonalAssetItem> personalAsset;
  final List<PersonalPropertyItem> personalProperty;
  final List<DetailPersonalPropertyItem> propertyDetailItems;
  final bool isApproving;
  final bool isDetailLoading;
  final int propertyCategoryFilter;
  final String assetSearchQuery;

  /// Phòng ban của user đang đăng nhập (dùng để xác định ai được duyệt HR/Kế toán).
  final int? departmentId;

  /// Mã nhân viên của user đang đăng nhập (dùng để xác định ai được duyệt bản thân).
  final int? employeeId;

  const PersonalAssetState({
    required super.status,
    super.message,
    this.personalAsset = const [],
    this.personalProperty = const [],
    this.propertyDetailItems = const [],
    this.isApproving = false,
    this.isDetailLoading = false,
    this.propertyCategoryFilter = -1,
    this.assetSearchQuery = '',
    this.departmentId,
    this.employeeId,
  });

  factory PersonalAssetState.init() => const PersonalAssetState(
        status: BaseStateStatus.init,
        personalAsset: [],
        personalProperty: [],
        propertyDetailItems: [],
        isApproving: false,
        isDetailLoading: false,
        propertyCategoryFilter: -1,
        assetSearchQuery: '',
        departmentId: null,
        employeeId: null,
      );

  @override
  List get props => [
        status,
        message,
        personalAsset,
        personalProperty,
        propertyDetailItems,
        isApproving,
        isDetailLoading,
        propertyCategoryFilter,
        assetSearchQuery,
        departmentId,
        employeeId,
      ];
}
