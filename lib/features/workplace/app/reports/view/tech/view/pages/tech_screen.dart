import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:go_router/go_router.dart';
import 'package:rtc_erp/base/widgets/base_scaffold.dart';
import 'package:share_plus/share_plus.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../../../../base/bloc/index.dart';
import '../../../../../../../../base/widgets/base_widget.dart';
import '../../../../../../../../common/app_theme/index.dart';
import '../../../../../../../../common/constants/index.dart';
import '../../../../../../../../common/utils/dialog/index.dart';
import '../../../../../../../../common/utils/navigation/navigation_utils.dart';
import '../../../../../../../../common/utils/snack_bar_helper.dart';
import '../../../../../../../../routes/route_names.dart';
import '../../../../data/datasource/models/report_model.dart';
import '../bloc/tech_bloc.dart';
import '../widgets/tech_report_card.dart';

class TechScreen extends StatefulWidget {
  const TechScreen({super.key});

  @override
  State<TechScreen> createState() => _TechScreenState();
}

class _TechScreenState
    extends BaseState<TechScreen, TechEvent, TechState, TechBloc> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  List<ReportResponse> _filteredReports = [];

  void _filterReports(String keyword, List<ReportResponse> reports) {
    final lower = keyword.toLowerCase().trim();

    if (lower.isEmpty) {
      _filteredReports = reports;
      return;
    }

    _filteredReports = reports.where((r) {
      final code = (r.projectCode ?? '').toLowerCase();
      final name = (r.projectName ?? '').toLowerCase();
      return code.contains(lower) || name.contains(lower);
    }).toList();
  }

  List<ReportResponse> _sortByDateDesc(List<ReportResponse> reports) {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);

    final sorted = List<ReportResponse>.from(reports);
    sorted.sort((a, b) {
      final da = DateTime.tryParse(a.dateReport);
      final db = DateTime.tryParse(b.dateReport);

      // Cùng ngày → so sánh giờ tạo mới nhất lên đầu
      if (da != null && db != null && _sameDay(da, db)) {
        final ha = a.createdDate;
        final hb = b.createdDate;
        if (ha != null && hb != null) return hb.compareTo(ha);
        if (ha != null) return -1;
        if (hb != null) return 1;
        return 0;
      }

      // Ưu tiên ngày hiện tại và tương lai (chronological ASC)
      final aIsPast = da == null || da.isBefore(todayStart);
      final bIsPast = db == null || db.isBefore(todayStart);

      if (aIsPast && !bIsPast) return 1; // a là quá khứ → xuống dưới
      if (!aIsPast && bIsPast) return -1; // b là quá khứ → a lên trên

      if (!aIsPast && !bIsPast) {
        // Hôm nay → ngày mai → ngày kia (ASC)
        return da.compareTo(db);
      }

      // Quá khứ: mới nhất lên đầu (DESC)
      if (da != null && db != null) return db.compareTo(da);
      if (da != null) return -1;
      if (db != null) return 1;
      return 0;
    });
    return sorted;
  }

  bool _sameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  void initState() {
    super.initState();
    bloc.add(const TechEvent.init());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Ghép nội dung copy báo cáo theo format chuẩn.
  ///
  /// API trả về mỗi hạng mục công việc là một phần tử (kèm lại mã/tên dự án),
  /// nên phải gom theo dự án trước khi in: mỗi dự án chỉ in một lần các phân mục
  /// "Mã dự án - Tên dự án", "Nội dung công việc", "Kết quả công việc";
  /// các phân mục còn lại (tồn đọng, ghi chú, ...) chỉ in một lần duy nhất.
  String _buildCopyContent(List<CopyNullResponse> reports) {
    if (reports.isEmpty) return '';

    final buffer = StringBuffer();
    final date = DateTime.tryParse(reports.first.dateReport ?? '');
    final formattedDate = date != null ? _formatDate(date) : '';

    buffer.writeln('Báo cáo công việc ngày $formattedDate');

    // Gom hạng mục theo dự án để tránh lặp lại header của từng phân mục.
    final grouped = <String, List<CopyNullResponse>>{};
    for (final r in reports) {
      final key = '${r.projectCode ?? ''} - ${r.projectName ?? ''}'.trim();
      grouped.putIfAbsent(key, () => []).add(r);
    }

    for (final project in grouped.entries) {
      buffer.writeln('* Mã dự án - Tên dự án:');
      buffer.writeln(project.key);
      buffer.writeln('');

      buffer.writeln('* Nội dung công việc:');
      buffer.writeln(_joinLines(project.value.map((r) => r.mission)));
      buffer.writeln('');

      buffer.writeln('* Kết quả công việc:');
      buffer.writeln(_joinLines(project.value.map((r) => r.results)));
      buffer.writeln('');
    }

    buffer.writeln('* Tồn đọng:');
    buffer.writeln(_joinLines(reports.map((r) => r.backlog)));
    buffer.writeln('');

    buffer.writeln('* Ghi chú:');
    buffer.writeln(_joinLines(reports.map((r) => r.note)));
    buffer.writeln('');

    buffer.writeln('* Vấn đề phát sinh:');
    buffer.writeln(_joinLines(reports.map((r) => r.problem)));
    buffer.writeln('');

    buffer.writeln('* Giải pháp cho vấn đề phát sinh:');
    buffer.writeln(_joinLines(reports.map((r) => r.problemSolve)));
    buffer.writeln('');

    buffer.writeln('* Kế hoạch ngày tiếp theo:');
    buffer.writeln(_joinPlanLines(reports));

    return buffer.toString().trim();
  }

  /// Gộp nội dung của nhiều hạng mục: bỏ dòng trống và giá trị trùng lặp
  /// (các hạng mục trong cùng ngày thường trả về tồn đọng/ghi chú giống nhau).
  String _joinLines(Iterable<String?> values) {
    final unique = <String>[];
    for (final value in values) {
      final text = (value ?? '').trim();
      if (text.isNotEmpty && !unique.contains(text)) unique.add(text);
    }
    return unique.isEmpty ? '- Không có' : unique.join('\n');
  }

  /// Gộp kế hoạch ngày tiếp theo.
  ///
  /// API trả về `planNextDay` kèm tiền tố mã hạng mục ("RTC1.26.002_64:") cho
  /// từng hạng mục, nên bỏ các dòng tiền tố đó rồi mới gộp và loại trùng để
  /// mỗi nội dung kế hoạch chỉ hiện một lần.
  String _joinPlanLines(List<CopyNullResponse> reports) {
    final codeLine = RegExp(r'^[A-Za-z0-9._\-]+:\s*$');
    final codePrefix = RegExp(r'^[A-Za-z0-9._\-]*\d[A-Za-z0-9._\-]*:\s+');

    final unique = <String>[];
    for (final r in reports) {
      for (final raw in r.planNextDay.split('\n')) {
        var line = raw.trim();
        if (line.isEmpty || codeLine.hasMatch(line)) continue;
        line = line.replaceFirst(codePrefix, '').trim();
        if (line.isNotEmpty && !unique.contains(line)) unique.add(line);
      }
    }
    return unique.isEmpty ? '- Không có' : unique.join('\n');
  }

  Widget _buildDateHeader(TechState state) {
    String text;

    final hasFilter = state.dateStart != null && state.dateEnd != null;

    if (hasFilter) {
      final start = state.dateStart!;
      final end = state.dateEnd!;

      final isSameDay =
          start.year == end.year &&
          start.month == end.month &&
          start.day == end.day;

      if (isSameDay) {
        text = 'Hiện tại: ${_formatDate(start)}';
      } else {
        text = 'Từ: ${_formatDate(start)} - Đến: ${_formatDate(end)}';
      }
    } else {
      final now = DateTime.now();
      text = 'Hiện tại: ${_formatDate(now)}';
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      alignment: Alignment.center,
      decoration: const BoxDecoration(color: Colors.white),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
    );
  }

  String _formatDate(DateTime d) {
    return '${d.day.toString().padLeft(2, '0')}/'
        '${d.month.toString().padLeft(2, '0')}/'
        '${d.year}';
  }

  @override
  Widget renderUI(BuildContext context) {
    return BlocListener<TechBloc, TechState>(
      listenWhen: (p, c) =>
          p.deleteSuccess != c.deleteSuccess ||
          p.copyReports != c.copyReports ||
          p.copyError != c.copyError ||
          p.sendMailSuccess != c.sendMailSuccess,
      listener: (context, state) async {
        if (state.deleteSuccess) {
          showMessage(
            context,
            'Xóa báo cáo thành công',
            type: SnackBarType.success,
          );
        }

        if (state.status == BaseStateStatus.failed && state.message != null) {
          showMessage(context, state.message!, type: SnackBarType.error);
        }

        // Send mail hoàn tất → snackbar "Tạo báo cáo thành công" đã show trong tech_add_screen
        // Flags được reset TRONG BLOC sau khi copy + share

        /// COPY ERROR
        if (state.copyError != null) {
          showMessage(context, state.copyError!, type: SnackBarType.error);
          return;
        }

        /// COPY SUCCESS → copy + share, KHÔNG navigate sang Add
        if (state.copyReports.isNotEmpty) {
          final content = _buildCopyContent(state.copyReports);

          // Copy vào clipboard
          await Clipboard.setData(ClipboardData(text: content));

          showMessage(
            context,
            'Đã copy thành công',
            type: SnackBarType.success,
          );

          // Xóa trạng thái copy
          bloc.add(const TechEvent.resetCopyReport());

          // Share nội dung ra ứng dụng khác

          await SharePlus.instance.share(
            ShareParams(
              subject: 'Báo cáo công việc',
              text: content,
              sharePositionOrigin: Rect.fromLTWH(
                0,
                0,
                MediaQuery.of(context).size.width,
                MediaQuery.of(context).size.height / 2,
              ),
            ),
          );
        }
      },
      child: BaseScaffold(
        appBar: AppBarCommon(
          title: _isSearching
              ? TextField(
                  controller: _searchController,
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'Tìm theo mã hoặc tên dự án',
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _filterReports(value, bloc.state.reports);
                    });
                  },
                )
              : Text('report.tech'.tr()),
          onBackTap: () => onBack(context),
          actions: [
            IconButton(
              icon: Icon(_isSearching ? Icons.close : Icons.search, size: 22),
              onPressed: () {
                setState(() {
                  _isSearching = !_isSearching;
                  _searchController.clear();
                  _filteredReports = [];
                });
              },
            ),
            IconButton(
              icon: const Icon(Icons.date_range, size: 22),
              onPressed: () {
                TechDateRangePicker.open(context, bloc);
              },
            ),
          ],
        ),

        body: BlocBuilder<TechBloc, TechState>(
          builder: (context, state) {
            if (state.status == BaseStateStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.isDeleting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.status == BaseStateStatus.failed) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(AppImages.error, width: 320),
                    const SizedBox(height: 12),
                    const Text('Load dữ liệu thất bại'),
                  ],
                ),
              );
            }

            if (state.reports.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(AppImages.missing, width: 320),
                    const SizedBox(height: 12),
                    const Text('Không có báo cáo'),
                  ],
                ),
              );
            }

            if (!_isSearching) {
              _filteredReports = _sortByDateDesc(state.reports);
            }

            final displayList = _isSearching
                ? _filteredReports
                : _sortByDateDesc(state.reports);
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: _buildDateHeader(state),
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      bloc.add(const TechEvent.init());
                      await bloc.stream.firstWhere(
                        (s) => s.status != BaseStateStatus.loading,
                      );
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),

                      itemCount: displayList.length,
                      itemBuilder: (context, index) {
                        final r = displayList[index];

                        return TechReportCard(
                          report: r,
                          onTap: () async {
                            final result = await context.push(
                              RouteNames.reportITdepartEdit,
                              extra: r.id,
                            );

                            if (result != null) {
                              showMessage(
                                context,
                                'Cập nhật báo cáo thành công',
                                type: SnackBarType.success,
                              );

                              final extra = result as Map<String, dynamic>?;
                              final pendingDate = extra?['date'] as DateTime?;
                              final shareText = extra?['shareText'] as String?;

                              bloc.add(const TechEvent.init());

                              if (pendingDate != null) {
                                bloc.add(
                                  TechEvent.sendMailReport(
                                    pickedDate: pendingDate,
                                    context: context,
                                    shareText: shareText,
                                  ),
                                );
                              }

                              if (shareText != null && shareText.isNotEmpty) {
                                await Clipboard.setData(
                                  ClipboardData(text: shareText),
                                );

                                await SharePlus.instance.share(
                                  ShareParams(
                                    subject: 'Báo cáo công việc',
                                    text: shareText,
                                    sharePositionOrigin: Rect.fromLTWH(
                                      0,
                                      0,
                                      MediaQuery.of(context).size.width,
                                      MediaQuery.of(context).size.height / 2,
                                    ),
                                  ),
                                );
                              }
                            }
                          },
                          onDelete: () async {
                            final confirmed =
                                await DialogService.showConfirmDelete(
                                  context: context,
                                );
                            if (!confirmed) return;

                            bloc.add(TechEvent.deleteReport(r.id));
                          },
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        floatingActionButton: SpeedDial(
          icon: Icons.menu,
          activeIcon: Icons.close,
          backgroundColor: AppColors.primaryERP,
          foregroundColor: Colors.white,
          spacing: 8,
          spaceBetweenChildren: 8,
          overlayOpacity: 0.3,

          children: [
            /// ===== THÊM =====
            SpeedDialChild(
              child: const Icon(Icons.add),
              label: 'Thêm',
              onTap: () async {
                final reload = await context.push(
                  RouteNames.reportITdepartAdd,
                  extra: {'projects': bloc.state.rtcProject},
                );

                if (reload != null) {
                  showMessage(
                    context,
                    'Tạo báo cáo thành công',
                    type: SnackBarType.success,
                  );

                  final extra = reload as Map<String, dynamic>?;
                  final pendingDate = extra?['date'] as DateTime?;
                  final shareText = extra?['shareText'] as String?;

                  bloc.add(const TechEvent.init());

                  if (pendingDate != null) {
                    bloc.add(
                      TechEvent.sendMailReport(
                        pickedDate: pendingDate,
                        context: context,
                        shareText: shareText,
                      ),
                    );
                  }

                  // Bật share ngay lập tức sau khi tạo thành công
                  if (shareText != null && shareText.isNotEmpty) {
                    await Clipboard.setData(ClipboardData(text: shareText));

                    await SharePlus.instance.share(
                      ShareParams(
                        subject: 'Báo cáo công việc',
                        text: shareText,
                        sharePositionOrigin: Rect.fromLTWH(
                          0,
                          0,
                          MediaQuery.of(context).size.width,
                          MediaQuery.of(context).size.height / 2,
                        ),
                      ),
                    );
                  }
                }
              },
            ),

            /// ===== COPY =====
            SpeedDialChild(
              child: const Icon(Icons.copy),
              label: 'Sao chép',
              onTap: () {
                final state = bloc.state;

                if (state.reports.isEmpty) {
                  showMessage(context, 'Không có dữ liệu để copy!');
                  return;
                }

                final uniqueDates = state.reports
                    .map((e) => e.dateReport)
                    .toSet()
                    .toList();

                if (uniqueDates.length != 1) {
                  showMessage(
                    context,
                    'Bạn không thể copy nội dung của ${uniqueDates.length} ngày!',
                    type: SnackBarType.error,
                  );
                  return;
                }

                bloc.add(
                  TechEvent.copyReport(
                    dateStart: state.dateStart ?? DateTime.now(),
                    dateEnd: state.dateEnd ?? DateTime.now(),
                    keyword: state.keyword ?? '',
                    teamId: state.teamId ?? 0,
                    userId: state.employeeID ?? 0,
                    departmentId: state.departmentId ?? 0,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class TechDateRangePicker {
  static DateTime _safeAddMonth(DateTime d, int offset) {
    final target = DateTime(d.year, d.month + offset, 1);
    final lastDay = DateTime(target.year, target.month + 1, 0).day;
    final day = d.day.clamp(1, lastDay);
    return DateTime(target.year, target.month, day);
  }

  static void open(BuildContext context, TechBloc bloc) {
    final now = DateTime.now();
    final minDate = _safeAddMonth(now, -1);
    final maxDate = _safeAddMonth(now, 1);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        DateTime? start;
        DateTime? end;

        return SafeArea(
          child: SizedBox(
            height: 420,
            child: Column(
              children: [
                const SizedBox(height: 12),
                const Text(
                  'Chọn ngày / khoảng ngày',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                Expanded(
                  child: SfDateRangePicker(
                    selectionMode: DateRangePickerSelectionMode.range,
                    minDate: minDate,
                    maxDate: maxDate,
                    initialSelectedRange:
                        (bloc.state.dateStart != null &&
                            bloc.state.dateEnd != null)
                        ? PickerDateRange(
                            bloc.state.dateStart,
                            bloc.state.dateEnd,
                          )
                        : null,
                    onSelectionChanged: (args) {
                      final range = args.value as PickerDateRange?;
                      start = range?.startDate;
                      end = range?.endDate ?? range?.startDate;
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => onBack(context),
                          child: const Text('Huỷ'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            if (start != null && end != null) {
                              onBack(context);

                              bloc.add(
                                TechEvent.changeDateRange(
                                  dateStart: start!,
                                  dateEnd: end!,
                                ),
                              );
                            }
                          },
                          child: const Text('Áp dụng'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
