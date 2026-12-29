import 'package:flutter/material.dart';
import 'package:rtc_erp/common/app_theme/index.dart';

/// Kích thước icon node trong cây vị trí.
const double kLocationTreeIconSize = 30;

/// Khoảng cách ngang giữa tâm icon của node cha và mép trái icon node con.
const double kLocationTreeDepthIndent = 34;

/// Lề trái của mép trang trí (viền / nền) của node ở cấp gốc.
const double kLocationTreeRootIconLeft = 12;

/// Khoảng cách từ tâm icon node cha tới mép trái icon node con.
///
/// Nhánh ngang nối từ đường dọc (đi qua tâm icon cha) tới gần mép icon con.
const double kLocationTreeBranchLen = 12;

/// Khoảng hở giữa đầu nhánh ngang và mép trái icon node con.
///
/// Giữ cho nhánh không dính sát vào viền icon.
const double kLocationTreeIconGap = 7;

/// Khoảng hở bên trong giữa viền / nền của node và mép trái icon.
///
/// Áp dụng cho node cấp gốc (các cấp con đã có nhánh ngang ngăn cách).
const double kLocationTreeRowPad = 8;

/// Khoảng cách từ mép dưới của icon node cha tới đỉnh nhóm node con.
///
/// Dùng để kéo đường kết nối dọc lên chạm đáy icon cha.
const double kLocationTreeConnectorRise = 9;

/// Cấp sâu nhất còn được thụt lề.
///
/// Cây đường dẫn kho có thể sâu 5-6 cấp; thụt lề theo mọi cấp sẽ ăn hết bề
/// ngang khiến tên vị trí (`A1.1`, `Pallet 1`...) bị cắt. Từ cấp này trở xuống
/// các node dùng chung một mức thụt lề.
const int kLocationTreeMaxIndentDepth = 3;

/// Cấp dùng để tính thụt lề (đã giới hạn ở [kLocationTreeMaxIndentDepth]).
int _visualDepth(int depth) =>
    depth > kLocationTreeMaxIndentDepth ? kLocationTreeMaxIndentDepth : depth;

/// Mép trái icon node theo cấp (toạ độ ngang tuyệt đối trong cây).
double locationTreeIconLeft(int depth) =>
    kLocationTreeRootIconLeft +
    kLocationTreeRowPad +
    _visualDepth(depth) * kLocationTreeDepthIndent;

/// Toạ độ đường kết nối dọc của các node con thuộc node cha ở cấp [depth].
///
/// Chạy qua tâm icon của node cha.
double locationTreeConnectorX(int depth) =>
    locationTreeIconLeft(depth) + kLocationTreeIconSize / 2;

/// Mép trái nội dung của 1 dòng node theo cấp.
///
/// Cấp gốc bắt đầu từ lề trang trí, cấp con bắt đầu từ đường kết nối dọc.
double locationTreeContentLeft(int depth) =>
    depth == 0 ? kLocationTreeRootIconLeft : locationTreeConnectorX(depth - 1);

/// Nhóm node con — hiện / ẩn trực tiếp (không animation để tránh lag).
///
/// Vẽ thêm đường dọc nối từ node cha xuống các node con để cây rõ ràng.
class ProductLocationTreeGroup extends StatelessWidget {
  const ProductLocationTreeGroup({
    super.key,
    required this.isExpanded,
    required this.child,
    this.childDepth = 1,
  });

  /// Đang mở hay không.
  final bool isExpanded;

  /// Nội dung nhóm con.
  final Widget child;

  /// Cấp của các node con (dùng để canh đường kết nối).
  final int childDepth;

  @override
  Widget build(BuildContext context) {
    if (!isExpanded) return const SizedBox.shrink();

    // Trục dọc nối cha → con, chạy qua tâm icon của node cha.
    final connectorX = locationTreeConnectorX(childDepth - 1);

    return Stack(
      children: [
        /// Đường dọc nối node cha xuống các node con.
        Positioned(
          left: connectorX - 0.75,
          top: -kLocationTreeConnectorRise,
          bottom: 0,
          child: Container(width: 1.5, color: AppColors.borderColor),
        ),
        child,
      ],
    );
  }
}

/// Một dòng trong cây vị trí.
///
/// Dùng chung cho drawer tra cứu và màn chuyển vị trí.
class ProductLocationTreeRow extends StatelessWidget {
  const ProductLocationTreeRow({
    super.key,
    required this.label,
    required this.depth,
    required this.onTap,
    this.icon = Icons.place_outlined,
    this.hasChildren = false,
    this.isExpanded = false,
    this.isSelected = false,
    this.isBold = false,
    this.count,
    this.showCheckbox = false,
  });

  /// Tên node.
  final String label;

  /// Cấp thụt lề (0 = gốc, 1 = kệ, 2 = giá, 3 = vị trí).
  final int depth;

  /// Icon đại diện.
  final IconData icon;

  /// Node có nhánh con hay không (hiển thị mũi tên).
  final bool hasChildren;

  /// Nhánh con đang mở hay không.
  final bool isExpanded;

  /// Node đang được chọn hay không.
  final bool isSelected;

  /// Node gốc (in đậm).
  final bool isBold;

  /// Số lượng sản phẩm (badge). Null = không hiện badge.
  final int? count;

  /// Hiện checkbox ở cuối dòng (dùng cho chọn nhiều vị trí).
  final bool showCheckbox;

  /// Bấm vào node.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Thụt lề theo cấp nằm ngoài decoration để viền / nền của node được chọn
    // không tràn ra đè lên đường kết nối của node cha.
    final indent = locationTreeContentLeft(depth);

    return Padding(
      padding: EdgeInsets.only(left: indent),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          splashColor: AppColors.primaryERP.withValues(alpha: 0.08),
          highlightColor: AppColors.primaryERP.withValues(alpha: 0.04),
          child: Container(
            padding: EdgeInsets.fromLTRB(
              depth == 0 ? kLocationTreeRowPad : 0,
              9,
              10,
              9,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primaryERP.withValues(alpha: 0.09)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: isSelected
                  ? Border.all(
                      color: AppColors.primaryERP.withValues(alpha: 0.28),
                    )
                  : null,
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.primaryERP.withValues(alpha: 0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              children: [
                /// Nhánh ngang nối từ đường dọc của node cha vào icon.
                if (depth > 0) ...[
                  Container(
                    width: kLocationTreeBranchLen,
                    height: 1.5,
                    color: AppColors.borderColor,
                  ),
                  const SizedBox(width: kLocationTreeIconGap),
                ],

                /// Icon node — bo tròn, đổi màu khi được chọn.
                Container(
                  width: kLocationTreeIconSize,
                  height: kLocationTreeIconSize,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? LinearGradient(
                            colors: [
                              AppColors.primaryERP,
                              AppColors.primaryERP.withValues(alpha: 0.78),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: isSelected ? null : AppColors.backgroundLight,
                    borderRadius: BorderRadius.circular(9),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.primaryERP.withValues(
                                alpha: 0.3,
                              ),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Icon(
                    icon,
                    size: 15,
                    color: isSelected ? Colors.white : AppColors.gray,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: isBold ? 13.5 : 13,
                      fontWeight: isBold
                          ? FontWeight.w700
                          : (isSelected ? FontWeight.w700 : FontWeight.w500),
                      color: isSelected
                          ? AppColors.primaryERP
                          : AppColors.enableText,
                      height: 1.2,
                    ),

                    /// Cho phép tối đa 2 dòng: tên vị trí dài (`A1.1`,
                    /// `Pallet 1`...) vẫn đọc được đầy đủ thay vì bị cắt ngay
                    /// dòng đầu.
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                if (count != null)
                  ProductLocationCountBadge(
                    count: count!,
                    isSelected: isSelected,
                  ),
                if (showCheckbox) ...[
                  const SizedBox(width: 6),
                  Icon(
                    isSelected
                        ? Icons.check_box_rounded
                        : Icons.check_box_outline_blank_rounded,
                    size: 19,
                    color: isSelected ? AppColors.primaryERP : AppColors.gray,
                  ),
                ],
                if (hasChildren) ...[
                  const SizedBox(width: 4),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                    color: isSelected ? AppColors.primaryERP : AppColors.gray,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Badge số lượng sản phẩm.
class ProductLocationCountBadge extends StatelessWidget {
  const ProductLocationCountBadge({
    super.key,
    required this.count,
    this.isSelected = false,
  });

  /// Số lượng sản phẩm.
  final int count;

  /// Node đang được chọn hay không (đổi màu badge).
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final hasItems = count > 0;

    return Container(
      constraints: const BoxConstraints(minWidth: 28),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: isSelected && hasItems
            ? LinearGradient(
                colors: [
                  AppColors.primaryERP,
                  AppColors.primaryERP.withValues(alpha: 0.85),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: isSelected && hasItems
            ? null
            : (hasItems
                  ? AppColors.primaryERP.withValues(alpha: 0.1)
                  : AppColors.backgroundLight),
        borderRadius: BorderRadius.circular(20),
        border: isSelected && hasItems
            ? null
            : Border.all(
                color: hasItems
                    ? AppColors.primaryERP.withValues(alpha: 0.28)
                    : AppColors.borderColor,
              ),
      ),
      child: Text(
        '$count',
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: isSelected && hasItems
              ? Colors.white
              : (hasItems ? AppColors.primaryERP : AppColors.gray),
        ),
      ),
    );
  }
}
