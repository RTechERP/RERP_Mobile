// Date: 13/04/2026 - Dev: NQHung
// Nội dung/Chức năng: Card báo cáo tech - thiết kế dạng "thẻ công việc" có
// header dải đỏ nhận diện, chip ngày, ô tiến độ tròn, khối hạng mục nổi bật
// và footer 2 chỉ số giờ làm / giờ OT. Swipe để xóa.

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:rtc_erp/common/app_theme/index.dart';
import 'package:rtc_erp/features/workplace/app/reports/data/datasource/models/report_model.dart';

/// Card hiển thị một phiếu báo cáo công việc kỹ thuật.
///
/// Bố cục:
/// 1. Header nền đỏ: chip ngày + vòng tiến độ phần trăm.
/// 2. Thân thẻ: tên/mã dự án và khối hạng mục công việc (mã + tên).
/// 3. Footer nền xám nhạt: tổng giờ làm và tổng giờ OT.
class TechReportCard extends StatelessWidget {
  const TechReportCard({
    super.key,
    required this.report,
    required this.onTap,
    required this.onDelete,
  });

  final ReportResponse report;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  /// Định dạng ngày báo cáo: "T5, 19/12/2026".
  String _formatDateFull(String? iso) {
    final dt = DateTime.tryParse(iso ?? '');
    if (dt == null) return '';
    final weekdays = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];
    return '${weekdays[dt.weekday - 1]}, '
        '${dt.day.toString().padLeft(2, '0')}/'
        '${dt.month.toString().padLeft(2, '0')}/${dt.year}';
  }

  /// Tách tên hạng mục khỏi `ProjectItemName`.
  ///
  /// API trả về dạng "RTC1.26.002_64: \nTest" (mã + dấu hai chấm + tên), nên bỏ
  /// phần mã ở đầu để chỉ còn tên hiển thị.
  String _itemName() {
    final raw = (report.projectItemName ?? '').trim();
    if (raw.isEmpty) return '';

    final colonIndex = raw.indexOf(':');
    var name = colonIndex >= 0 ? raw.substring(colonIndex + 1) : raw;
    name = name.replaceAll('\n', ' ').trim();

    // Trường hợp API không có dấu ":" nhưng vẫn lặp lại mã hạng mục.
    if (name.startsWith(report.projectItemCode)) {
      name = name.substring(report.projectItemCode.length).trim();
    }
    return name;
  }

  @override
  Widget build(BuildContext context) {
    final progress = (report.percentComplete / 100).clamp(0.0, 1.0);
    final percent = (progress * 100).round();
    final statusColor = _progressColor(percent);
    final hasProject =
        report.projectCode?.isNotEmpty == true &&
        report.projectName?.isNotEmpty == true;

    final itemName = _itemName();
    final totalOT = report.totalHourOT ?? 0;
    final hasItem = report.projectItemCode.isNotEmpty || itemName.isNotEmpty;

    final card = Opacity(
      opacity: hasProject ? 1.0 : 0.55,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: statusColor.withValues(alpha: 0.16),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: hasProject ? onTap : null,
            borderRadius: BorderRadius.circular(16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== Header dải đỏ =====
                  Container(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                    decoration: BoxDecoration(
                      color: statusColor,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 15,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                _formatDateFull(report.dateReport),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: 42,
                          height: 42,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 42,
                                height: 42,
                                child: CircularProgressIndicator(
                                  value: progress,
                                  strokeWidth: 4,
                                  backgroundColor:
                                      Colors.white.withValues(alpha: 0.3),
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              ),
                              Text(
                                '$percent%',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ===== Thân thẻ =====
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Mã dự án cố định bề rộng, tên dự án chiếm phần còn lại
                            // và tự xuống dòng khi dài nên mã không bị đẩy khỏi card.
                            if (report.projectCode?.isNotEmpty == true) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryERP.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  report.projectCode!,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primaryERP,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                            ],
                            Expanded(
                              child: Text(
                                report.projectName ?? '—',
                                style: const TextStyle(
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A1C1E),
                                  height: 1.3,
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),

                        // Hạng mục công việc
                        if (hasItem) ...[
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(11),
                            decoration: BoxDecoration(
                              color: AppColors.grey_bg.withValues(alpha: 0.6),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.work_outline_rounded,
                                  size: 16,
                                  color: statusColor,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (report.projectItemCode.isNotEmpty)
                                        Text(
                                          report.projectItemCode,
                                          style: const TextStyle(
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.primaryERP,
                                            height: 1.3,
                                          ),
                                        ),
                                      if (itemName.isNotEmpty)
                                        Text(
                                          itemName,
                                          style: const TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF1A1C1E),
                                            height: 1.3,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  // ===== Footer giờ làm / OT =====
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.grey_bg.withValues(alpha: 0.5),
                      border: Border(
                        top: BorderSide(color: AppColors.borderColor),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _Metric(
                            icon: Icons.access_time_rounded,
                            label: 'Tổng giờ làm',
                            value: _formatHours(report.totalHours),
                            color: AppColors.secondaryERP,
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 28,
                          color: AppColors.borderColor,
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 14),
                            child: _Metric(
                              icon: Icons.more_time_rounded,
                              label: 'Tổng giờ OT',
                              value: _formatHours(totalOT),
                              color: totalOT > 0
                                  ? AppColors.warning
                                  : AppColors.gray,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    // Swipe to delete — chỉ active khi có dữ liệu dự án
    if (!hasProject) return card;

    return Slidable(
      key: ValueKey(report.id),
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        extentRatio: 0.2,
        children: [
          SlidableAction(
            onPressed: (_) => onDelete(),
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Xóa',
            borderRadius: BorderRadius.circular(16),
          ),
        ],
      ),
      child: card,
    );
  }

  /// Màu theo mức độ hoàn thành: xám (0%), đỏ (<50%), cam (50-79%), xanh (>=80%).
  Color _progressColor(int percent) {
    if (percent >= 80) return AppColors.success;
    if (percent >= 50) return AppColors.warning;
    if (percent > 0) return AppColors.alert;
    return AppColors.gray;
  }

  /// Định dạng số giờ: bỏ ".0" khi là số nguyên, giữ 1 chữ số thập phân nếu lẻ.
  String _formatHours(double hours) {
    final text = hours == hours.roundToDouble()
        ? hours.toStringAsFixed(0)
        : hours.toStringAsFixed(1);
    return '${text}h';
  }
}

/// Chỉ số trong footer: icon tròn + nhãn nhỏ + giá trị đậm bên phải.
class _Metric extends StatelessWidget {
  const _Metric({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 15, color: color),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: color,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
