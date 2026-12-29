import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:rtc_erp/base/network/errors/extension.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:rtc_erp/base/widgets/base_widget.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/enums/index.dart';
import 'package:rtc_erp/common/utils/navigation/navigation_utils.dart';
import 'package:rtc_erp/common/utils/snack_bar_helper.dart';
import 'package:rtc_erp/common/widgets/form/index.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/models/product_lookup_model.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/bloc/product_lookup_bloc.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/location_transfer_location_card.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/location_transfer_qr_card.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/widgets/location_transfer_target_tree.dart';

/// Màn "Chuyển vị trí": chuyển sản phẩm của kệ đang lọc sang vị trí mới.
///
/// Dùng chung [ProductLookupBloc] với màn tra cứu nên không cần truyền sản
/// phẩm qua constructor — phạm vi vị trí lấy từ bộ lọc đang chọn.
///
/// Bố cục theo luồng thao tác từ trên xuống:
/// 1. Thẻ "Vị trí hiện tại" — nơi sản phẩm đang nằm.
/// 2. Thẻ "Sản phẩm cần chuyển" — danh sách mã QR thuộc đúng phạm vi vị trí
///    đó (đã map với API `get-product-and-qrcode`), bấm để chọn sản phẩm.
/// 3. Mũi tên xuống.
/// 4. Thẻ "Vị trí mới" — cây kệ › giá › vị trí có ô tìm kiếm, chọn nhiều vị
///    trí được. Các vị trí đã chọn gom lên đầu dạng chip để dễ bỏ chọn nhanh.
/// 5. Thanh thao tác [FormActions].
class LocationTransferScreen extends StatefulWidget {
  const LocationTransferScreen({super.key});

  @override
  State<LocationTransferScreen> createState() => _LocationTransferScreenState();
}

class _LocationTransferScreenState extends BaseShareState<
  LocationTransferScreen,
  ProductLookupEvent,
  ProductLookupState,
  ProductLookupBloc
> {
  @override
  void initState() {
    super.initState();
    bloc.add(const ProductLookupEvent.loadTransferQr());
  }

  @override
  Widget renderUI(BuildContext context) {
    return Stack(
      children: [
        BaseScaffold(
          appBar: AppBarCommon(
            title: const Text('Chuyển vị trí'),
            onBackTap: () => onBack(context),
          ),
          body: BlocListener<ProductLookupBloc, ProductLookupState>(
            bloc: bloc,
            listenWhen: (prev, curr) =>
                prev.transferMessage != curr.transferMessage &&
                curr.transferMessage != null,
            listener: (context, state) {
              final message = state.transferMessage;
              if (message == null || message.isEmpty) return;

              context.showMessage(
                message,
                type: state.isTransferSuccess
                    ? SnackBarType.success
                    : SnackBarType.error,
              );

              /// Chuyển thành công → đóng màn, quay lại màn tra cứu (đã được
              /// bloc tải lại dữ liệu kho nên vị trí mới hiển thị ngay).
              if (!state.isTransferSuccess) return;

              onBack(context);
            },
            child: _buildContent(),
          ),
        ),

        /// ===== LOADING OVERLAY KHI ĐANG SUBMIT =====
        BlocBuilder<ProductLookupBloc, ProductLookupState>(
          buildWhen: (p, c) => p.isSubmittingTransfer != c.isSubmittingTransfer,
          builder: (context, state) {
            if (!state.isSubmittingTransfer) return const SizedBox.shrink();
            return Positioned.fill(
              child: AbsorbPointer(
                child: Container(
                  color: Colors.black.withValues(alpha: 0.45),
                  alignment: Alignment.center,
                  child: Lottie.asset(
                    'assets/lotties/Loading.json',
                    width: 240,
                    height: 240,
                    repeat: true,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  /// Nội dung màn: loading / lỗi / form 4 khối + thanh thao tác.
  Widget _buildContent() {
    return blocBuilder((context, state) {
      return Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// ===== 1. VỊ TRÍ HIỆN TẠI =====
                  LocationTransferLocationCard(
                    locationLabel: state.transferCurrentLocationLabel,
                    productCount: state.transferProductCount,
                    qrCount: state.transferQrItems.length,
                  ),

                  const SizedBox(height: 14),

                  /// ===== 2. SẢN PHẨM CẦN CHUYỂN =====
                  _buildProductSection(state),

                  const LocationTransferArrow(),

                  /// ===== 3. VỊ TRÍ MỚI =====
                  _buildTargetSection(state),
                ],
              ),
            ),
          ),

          /// ===== 4. THANH THAO TÁC =====
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppColors.borderColor)),
            ),
            child: FormActions(
              mode: FormActionMode.edit,
              cancelText: 'Huỷ',
              saveText: 'Lưu',
              saveEnabled:
                  !state.isSubmittingTransfer &&
                  state.hasSelectedTransferQr &&
                  state.hasSelectedTransferLocation,
              onCancel: () => onBack(context),
              onSave: () => bloc.add(const ProductLookupEvent.confirmTransfer()),
            ),
          ),
        ],
      );
    });
  }

  /// Số mã QR hiển thị mặc định khi danh sách dài — phần còn lại ẩn sau
  /// nút "Xem thêm".
  static const int _previewQrCount = 5;

  /// Khối "Sản phẩm cần chuyển" đang mở rộng hay đang thu gọn hoàn toàn.
  bool _isProductExpanded = true;

  /// Đang hiển thị toàn bộ danh sách mã QR hay chỉ phần xem trước.
  bool _showAllQr = false;

  /// Thẻ "Sản phẩm cần chuyển" — danh sách mã QR của phạm vi vị trí.
  Widget _buildProductSection(ProductLookupState state) {
    final items = state.transferQrItems;
    final selectedCount = state.selectedTransferQrLabels.length;
    final isAllSelected = selectedCount == items.length && items.isNotEmpty;

    /// Danh sách rút gọn: chỉ hiện vài thẻ đầu khi danh sách quá dài.
    final visibleItems = _showAllQr
        ? items
        : items.take(_previewQrCount).toList(growable: false);
    final hiddenCount = items.length - visibleItems.length;

    return _SectionCard(
      title: 'Sản phẩm cần chuyển (${items.length})',
      icon: Icons.qr_code_2_rounded,
      isExpanded: _isProductExpanded,
      onToggleExpanded: () =>
          setState(() => _isProductExpanded = !_isProductExpanded),
      trailing: _SelectionCounter(
        selectedCount: selectedCount,
        totalCount: items.length,
        isAllSelected: isAllSelected,
        onTap: () => bloc.add(
          isAllSelected
              ? const ProductLookupEvent.clearAllTransferQr()
              : const ProductLookupEvent.selectAllTransferQr(),
        ),
      ),
      child: items.isEmpty
          ? const Padding(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 4),
              child: Text(
                'Vị trí này chưa có mã QR nào',
                style: TextStyle(fontSize: 12.5, color: AppColors.gray),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final item in visibleItems)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: LocationTransferQrCard(
                      item: item,
                      isSelected: state.selectedTransferQrLabels.contains(
                        item.qrLabel,
                      ),
                      onTap: () => bloc.add(
                        ProductLookupEvent.toggleTransferQr(item.qrLabel),
                      ),
                    ),
                  ),

                /// ===== NÚT MỞ RỘNG / THU GỌN DANH SÁCH =====
                if (hiddenCount > 0 || _showAllQr)
                  _ExpandButton(
                    label: _showAllQr
                        ? 'Thu gọn danh sách'
                        : 'Xem thêm $hiddenCount sản phẩm',
                    isExpanded: _showAllQr,
                    onTap: () => setState(() => _showAllQr = !_showAllQr),
                  ),
              ],
            ),
    );
  }

  /// Thẻ "Vị trí mới" — cây chọn vị trí đích kèm chip các vị trí đã chọn.
  Widget _buildTargetSection(ProductLookupState state) {
    final selectedCount = state.selectedTransferLocationIds.length;

    return _SectionCard(
      title: 'Vị trí mới',
      icon: Icons.place_outlined,
      trailing: Text(
        selectedCount > 0 ? 'Đã chọn $selectedCount vị trí' : 'Chưa chọn vị trí',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: selectedCount > 0 ? AppColors.primaryERP : AppColors.gray,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          /// ===== Chip các vị trí đã chọn =====
          if (selectedCount > 0) ...[
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final location in state.allLocations)
                  if (state.selectedTransferLocationIds.contains(location.id))
                    _SelectedLocationChip(
                      label: location.nameLabel,
                      onRemove: () => bloc.add(
                        ProductLookupEvent.toggleTransferLocation(
                          location.id!,
                        ),
                      ),
                    ),
              ],
            ),
            const SizedBox(height: 10),
            const Divider(height: 1, color: AppColors.borderColor),
            const SizedBox(height: 10),
          ],

          /// ===== Cây chọn vị trí đích =====
          LocationTransferTargetTree(
            racks: state.racks,
            shelvesByRack: state.shelvesByRack,
            locationsByShelf: state.locationsByShelf,
            selectedLocationIds: state.selectedTransferLocationIds,
            excludedLocationIds: state.transferCurrentLocationIds,
            otherLocations: state.unassignedLocations,
            onToggleLocation: (id) =>
                bloc.add(ProductLookupEvent.toggleTransferLocation(id)),
          ),
        ],
      ),
    );
  }
}

/// Thẻ bao 1 khối giao diện có tiêu đề + icon + số lượng.
class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
    this.trailing,
    this.isExpanded = true,
    this.onToggleExpanded,
  });

  /// Tiêu đề khối.
  final String title;

  /// Icon đi kèm tiêu đề.
  final IconData icon;

  /// Nội dung khối.
  final Widget child;

  /// Nội dung hiển thị ở cuối dòng tiêu đề (null = không hiện).
  final Widget? trailing;

  /// Khối đang mở rộng hay đang thu gọn.
  final bool isExpanded;

  /// Bấm mũi tên để mở rộng / thu gọn (null = không có nút).
  final VoidCallback? onToggleExpanded;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: AppColors.gray),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.enableText,
                    height: 1.2,
                  ),
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 8),
                trailing!,
              ],
              if (onToggleExpanded != null) ...[
                const SizedBox(width: 2),
                InkWell(
                  onTap: onToggleExpanded,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Icon(
                      isExpanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      size: 18,
                      color: AppColors.gray,
                    ),
                  ),
                ),
              ],
            ],
          ),
          if (isExpanded) ...[
            const SizedBox(height: 10),
            child,
          ],
        ],
      ),
    );
  }
}

/// Nút mở rộng / thu gọn danh sách sản phẩm.
class _ExpandButton extends StatelessWidget {
  const _ExpandButton({
    required this.label,
    required this.isExpanded,
    required this.onTap,
  });

  /// Nhãn hiển thị trên nút.
  final String label;

  /// Danh sách đang mở rộng hay không.
  final bool isExpanded;

  /// Bấm nút.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 7),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isExpanded
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.expand_more_rounded,
                size: 15,
                color: AppColors.primaryERP,
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryERP,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Đếm số sản phẩm đã chọn — bấm để chọn / bỏ chọn tất cả.
class _SelectionCounter extends StatelessWidget {
  const _SelectionCounter({
    required this.selectedCount,
    required this.totalCount,
    required this.isAllSelected,
    required this.onTap,
  });

  /// Số sản phẩm đang chọn.
  final int selectedCount;

  /// Tổng số sản phẩm trong danh sách.
  final int totalCount;

  /// Đang chọn hết danh sách hay không.
  final bool isAllSelected;

  /// Bấm để chọn / bỏ chọn tất cả.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    /// Chưa chọn gì → gợi ý chọn tất cả; đã chọn hết → gợi ý bỏ chọn tất cả.
    final label = selectedCount == 0
        ? 'Chọn tất cả'
        : isAllSelected
        ? 'Bỏ chọn tất cả'
        : '$selectedCount/$totalCount đã chọn';

    return InkWell(
      onTap: totalCount == 0 ? null : onTap,
      borderRadius: BorderRadius.circular(8),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: AppColors.primaryERP,
        ),
      ),
    );
  }
}

/// Chip 1 vị trí đã chọn — bấm để bỏ chọn.
class _SelectedLocationChip extends StatelessWidget {
  const _SelectedLocationChip({required this.label, required this.onRemove});

  /// Tên vị trí.
  final String label;

  /// Bấm chip để bỏ chọn vị trí.
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onRemove,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.primaryERP.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.primaryERP.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                size: 12,
                color: AppColors.primaryERP,
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryERP,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.close_rounded,
                size: 12,
                color: AppColors.primaryERP,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
