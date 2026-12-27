import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:go_router/go_router.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/common/widgets/form/form_choice_group.dart';
import 'package:rtc_erp/features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';

/// Bottom sheet bộ lọc danh sách sản phẩm của phiếu kiểm kê.
///
/// Choice group chọn trạng thái kiểm kê (Tất cả / Đã kiểm / Chưa kiểm / Chưa
/// kiểm - có tồn / Chưa kiểm - không tồn / Chênh lệch). Nhóm sản phẩm đã tách
/// thành tab riêng ("Nhóm SP") và tìm kiếm nằm trên icon AppBar nên không có ở
/// đây.
class InventoryCheckSaleSheetFilterSheet extends StatefulWidget {
  const InventoryCheckSaleSheetFilterSheet({
    super.key,
    required this.initialFilter,
    required this.filterCounts,
    required this.onApply,
  });

  /// Bộ lọc trạng thái đang được áp dụng.
  final InventoryCheckSaleSheetFilter initialFilter;

  /// Số lượng sản phẩm ứng với từng trạng thái kiểm kê trong phạm vi đang xem.
  ///
  /// Hiển thị cạnh nhãn trạng thái để người dùng biết mỗi bộ lọc có bao nhiêu
  /// sản phẩm.
  final Map<InventoryCheckSaleSheetFilter, int> filterCounts;

  /// Áp dụng bộ lọc. [filter] null = không lọc trạng thái (hiển thị tất cả).
  final ValueChanged<InventoryCheckSaleSheetFilter?> onApply;

  /// Mở sheet bộ lọc.
  static Future<void> show(
    BuildContext context, {
    required InventoryCheckSaleSheetFilter initialFilter,
    required Map<InventoryCheckSaleSheetFilter, int> filterCounts,
    required ValueChanged<InventoryCheckSaleSheetFilter?> onApply,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => InventoryCheckSaleSheetFilterSheet(
        initialFilter: initialFilter,
        filterCounts: filterCounts,
        onApply: onApply,
      ),
    );
  }

  @override
  State<InventoryCheckSaleSheetFilterSheet> createState() =>
      _InventoryCheckSaleSheetFilterSheetState();
}

class _InventoryCheckSaleSheetFilterSheetState
    extends State<InventoryCheckSaleSheetFilterSheet> {
  final GlobalKey<FormBuilderState> _formKey = GlobalKey<FormBuilderState>();

  late InventoryCheckSaleSheetFilter _filter;

  @override
  void initState() {
    super.initState();
    _filter = widget.initialFilter;
  }

  /// Áp dụng bộ lọc và đóng sheet.
  void _apply() {
    // Giữ đúng 4 trạng thái để tiêu đề danh sách hiển thị tương ứng
    // (kể cả "Tất cả" cũng được lưu lại).
    widget.onApply(_filter);
    context.pop();
  }

  /// Nhãn trạng thái kèm số lượng sản phẩm tương ứng (vd "Chưa kiểm (12)").
  ///
  /// Trạng thái không có số liệu thì chỉ hiện nhãn.
  String _countLabel(InventoryCheckSaleSheetFilter filter, String label) {
    final count = widget.filterCounts[filter];
    if (count == null) return label;
    return '$label ($count)';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 10),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.line,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Bộ lọc sản phẩm kiểm kê',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.heading,
              ),
            ),
            Flexible(
              child: FormBuilder(
                key: _formKey,
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  children: [
                    /// ===== TRẠNG THÁI KIỂM KÊ =====
                    FormChoiceGroup<InventoryCheckSaleSheetFilter>(
                      name: 'inventory_check_sheet_filter',
                      label: 'Trạng thái kiểm kê',
                      icon: Icons.filter_alt_outlined,
                      initialValue: _filter,
                      columns: 2,
                      options: [
                        FormChoiceOption(
                          value: InventoryCheckSaleSheetFilter.all,
                          label: _countLabel(
                            InventoryCheckSaleSheetFilter.all,
                            'Tất cả',
                          ),
                          selectedColor: AppColors.primaryERP,
                        ),
                        FormChoiceOption(
                          value: InventoryCheckSaleSheetFilter.counted,
                          label: _countLabel(
                            InventoryCheckSaleSheetFilter.counted,
                            'Đã kiểm',
                          ),
                          selectedColor: AppColors.primaryERP,
                        ),
                        FormChoiceOption(
                          value: InventoryCheckSaleSheetFilter.notCounted,
                          label: _countLabel(
                            InventoryCheckSaleSheetFilter.notCounted,
                            'Chưa kiểm',
                          ),
                          selectedColor: AppColors.primaryERP,
                        ),
                        FormChoiceOption(
                          value:
                              InventoryCheckSaleSheetFilter.notCountedInStock,
                          label: _countLabel(
                            InventoryCheckSaleSheetFilter.notCountedInStock,
                            'Chưa kiểm - có tồn',
                          ),
                          selectedColor: AppColors.primaryERP,
                        ),
                        FormChoiceOption(
                          value:
                              InventoryCheckSaleSheetFilter.notCountedOutStock,
                          label: _countLabel(
                            InventoryCheckSaleSheetFilter.notCountedOutStock,
                            'Chưa kiểm - không tồn',
                          ),
                          selectedColor: AppColors.primaryERP,
                        ),
                        FormChoiceOption(
                          value: InventoryCheckSaleSheetFilter.difference,
                          label: _countLabel(
                            InventoryCheckSaleSheetFilter.difference,
                            'Chênh lệch',
                          ),
                          selectedColor: AppColors.primaryERP,
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _filter = value);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        // Xóa lọc → trạng thái trở về "Tất cả".
                        widget.onApply(InventoryCheckSaleSheetFilter.all);
                        context.pop();
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primaryERP,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: AppColors.primaryERP),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Xóa lọc',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _apply,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryERP,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Áp dụng',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
