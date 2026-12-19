import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Bottom sheet chọn 1 giá trị từ danh sách, mỗi item hiển thị trên 1 dòng.
///
/// Sheet có ô tìm kiếm lọc theo [searchText] của từng item.
class ProductLookupSelectSheet<T> extends StatefulWidget {
  const ProductLookupSelectSheet({
    super.key,
    required this.title,
    required this.items,
    required this.labelOf,
    required this.searchTextOf,
    required this.onSelected,
    this.hintText,
    this.initialSelectedItem,
    this.clearLabel,
    this.onClear,
  });

  /// Tiêu đề sheet.
  final String title;

  /// Danh sách item.
  final List<T> items;

  /// Lấy dòng chính của item.
  final String Function(T item) labelOf;

  /// Chuỗi dùng để tìm kiếm.
  final String Function(T item) searchTextOf;

  /// Callback khi chọn 1 item.
  final void Function(T item) onSelected;

  /// Gợi ý ô tìm kiếm.
  final String? hintText;

  /// Item đang được chọn (để đánh dấu).
  final T? initialSelectedItem;

  /// Nhãn của mục bỏ chọn (vd. "Tất cả kệ").
  final String? clearLabel;

  /// Callback khi bỏ chọn.
  final VoidCallback? onClear;

  /// Mở sheet chọn.
  static Future<void> show<T>(
    BuildContext context, {
    required String title,
    required List<T> items,
    required String Function(T item) labelOf,
    required String Function(T item) searchTextOf,
    required void Function(T item) onSelected,
    String? hintText,
    T? initialSelectedItem,
    String? clearLabel,
    VoidCallback? onClear,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ProductLookupSelectSheet<T>(
        title: title,
        items: items,
        labelOf: labelOf,
        searchTextOf: searchTextOf,
        onSelected: onSelected,
        hintText: hintText,
        initialSelectedItem: initialSelectedItem,
        clearLabel: clearLabel,
        onClear: onClear,
      ),
    );
  }

  @override
  State<ProductLookupSelectSheet<T>> createState() =>
      _ProductLookupSelectSheetState<T>();
}

class _ProductLookupSelectSheetState<T>
    extends State<ProductLookupSelectSheet<T>> {
  late List<T> _filtered;
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _filtered = List.of(widget.items);
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Lọc danh sách theo từ khoá.
  void _onSearch(String value) {
    final keyword = value.trim().toLowerCase();
    setState(() {
      if (keyword.isEmpty) {
        _filtered = List.of(widget.items);
        return;
      }
      _filtered = widget.items
          .where((e) => widget.searchTextOf(e).toLowerCase().contains(keyword))
          .toList();
    });
  }

  /// Đóng sheet.
  void _close() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.75,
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
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.heading,
              ),
            ),
            if (widget.items.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  controller: _searchController,
                  autofocus: false,
                  style: const TextStyle(fontSize: 13.5),
                  decoration: InputDecoration(
                    hintText: widget.hintText ?? 'Tìm kiếm...',
                    hintStyle: const TextStyle(
                      color: AppColors.hintText,
                      fontSize: 13.5,
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      size: 18,
                      color: AppColors.gray,
                    ),
                    prefixIconConstraints: const BoxConstraints(
                      minWidth: 34,
                      minHeight: 34,
                    ),
                    isDense: true,
                    filled: true,
                    fillColor: AppColors.backgroundLight,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.borderColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.primaryERP,
                        width: 1.5,
                      ),
                    ),
                  ),
                  onChanged: _onSearch,
                ),
              ),
            const Divider(height: 1),
            Flexible(
              child: _filtered.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 32),
                        child: Text(
                          'Không có dữ liệu',
                          style: TextStyle(color: AppColors.gray),
                        ),
                      ),
                    )
                  : ListView.separated(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      itemCount:
                          _filtered.length + (widget.onClear == null ? 0 : 1),
                      separatorBuilder: (_, _) => const Divider(
                        height: 1,
                        indent: 16,
                        endIndent: 16,
                      ),
                      itemBuilder: (context, index) {
                        if (widget.onClear != null && index == 0) {
                          return ListTile(
                            leading: const Icon(
                              Icons.close,
                              size: 18,
                              color: AppColors.gray,
                            ),
                            title: Text(
                              widget.clearLabel ?? 'Bỏ chọn',
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.gray,
                              ),
                            ),
                            onTap: () {
                              _close();
                              widget.onClear?.call();
                            },
                          );
                        }

                        final offset = widget.onClear == null ? 0 : 1;
                        final item = _filtered[index - offset];
                        final isSelected = item == widget.initialSelectedItem;

                        return ListTile(
                          title: Text(
                            widget.labelOf(item),
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                              color: isSelected
                                  ? AppColors.primaryERP
                                  : AppColors.enableText,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: isSelected
                              ? const Icon(
                                  Icons.check_circle,
                                  size: 18,
                                  color: AppColors.primaryERP,
                                )
                              : null,
                          onTap: () {
                            _close();
                            widget.onSelected(item);
                          },
                        );
                      },
                    ),
            ),
            SizedBox(height: bottomInset),
          ],
        ),
      ),
    );
  }
}
