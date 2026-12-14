import 'package:flutter/material.dart';

import 'package:easy_localization/easy_localization.dart';

import '../../../../../common/constants/index.dart';
import '../../../../../routes/route_names.dart';
import '../models/index.dart';

class AppItemRegistry {
  static final List<AppItemModel> regwork = [
    /// ================= REG WORK =================
    AppItemModel(
      id: 'reg_work:lunch',
      name: 'reg_work.lunch'.tr(),
      iconCodePoint: Icons.restaurant_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_work',
      route: RouteNames.regworkLunch,
      imageUrl: AppImages.app_lunch,
    ),

    AppItemModel(
      id: 'reg_work:leaving',
      name: 'reg_work.leave'.tr(),
      iconCodePoint: Icons.event_busy_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_work',
      route: '/regwork/leave',
      imageUrl: AppImages.app_leave,
    ),

    AppItemModel(
      id: 'reg_work:in_out',
      name: 'reg_work.in_out'.tr(),
      iconCodePoint: Icons.swap_horiz_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_work',
      route: '/regwork/in_out',
      imageUrl: AppImages.app_in_out,
    ),

    AppItemModel(
      id: 'reg_work:overtime',
      name: 'reg_work.overtime'.tr(),
      iconCodePoint: Icons.schedule_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_work',
      route: '/regwork/overtime',
      imageUrl: AppImages.app_overtime,
    ),

    AppItemModel(
      id: 'reg_work:overnight',
      name: 'reg_work.overnight'.tr(),
      iconCodePoint: Icons.nightlight_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_work',
      route: '/regwork/overnight',
      imageUrl: AppImages.app_overnight,
    ),

    AppItemModel(
      id: 'reg_work:work_trip',
      name: 'reg_work.work_trip'.tr(),
      iconCodePoint: Icons.airport_shuttle_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_work',
      route: '/regwork/work_trip',
      imageUrl: AppImages.app_work_trip,
    ),

    AppItemModel(
      id: 'reg_work:wfh',
      name: 'reg_work.wfh'.tr(),
      iconCodePoint: Icons.home_work_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_work',
      route: '/regwork/wfh',
      imageUrl: AppImages.app_wfh,
    ),

    AppItemModel(
      id: 'reg_work:missed',
      name: 'reg_work.missed'.tr(),
      iconCodePoint: Icons.error_outline.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_work',
      route: '/regwork/missed',
      imageUrl: AppImages.app_missed,
    ),

    AppItemModel(
      id: 'reg_work:sum_personal',
      name: 'reg_work.sum_personal'.tr(),
      iconCodePoint: Icons.person_outline.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_work',
      route: RouteNames.regworkPersonalSummary,
      imageUrl: AppImages.app_sum_personal,
    ),
    AppItemModel(
      id: 'reg_work:sum_salary',
      name: 'reg_work.sum_salary'.tr(),
      iconCodePoint: Icons.person_outline.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_work',
      route: RouteNames.salaryMenu,
      imageUrl: AppImages.app_sum_personal,
    ),
  ];

  static final List<AppItemModel> reggeneral = [
    /// ================= REG GENERAL =================
    AppItemModel(
      id: 'reg_general:meeting_room',
      name: 'reg_general.meeting_room'.tr(),
      iconCodePoint: Icons.meeting_room_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_general',
      route: RouteNames.meetingRoom,
      imageUrl: AppImages.reg_regneral_meeting,
    ),

    AppItemModel(
      id: 'reg_general:booking_guest_house',
      name: 'reg_general.booking_guest_house'.tr(),
      iconCodePoint: Icons.hotel_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_general',
      route: RouteNames.bookingGuestHouse,
      imageUrl: AppImages.reg_regneral_booking,
    ),

    AppItemModel(
      id: 'reg_general:booking_car',
      name: 'reg_general.booking_car'.tr(),
      iconCodePoint: Icons.directions_car_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_general',
      route: RouteNames.bookingVehicle,
      imageUrl: AppImages.reg_regneral_booking,
    ),

    AppItemModel(
      id: 'reg_general:rental_vehicle',
      name: 'reg_general.rental_vehicle'.tr(),
      iconCodePoint: Icons.local_shipping_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_general',
      route: RouteNames.rentalVehicle,
      imageUrl: AppImages.reg_regneral_booking,
    ),

    // AppItemModel(
    //   id: 'reg_general:purchase',
    //   name: 'reg_general.purchase'.tr(),
    //   iconCodePoint: Icons.request_quote_outlined.codePoint,
    //   iconFontFamily: 'MaterialIcons',
    //   tab: 'reg_general',
    //   route: '/reg-general/purchase',
    //   imageUrl: AppImages.reg_general_purchase,
    // ),
    //
    // AppItemModel(
    //   id: 'reg_general:special_purchase',
    //   name: 'reg_general.special_purchase'.tr(),
    //   iconCodePoint: Icons.price_check_outlined.codePoint,
    //   iconFontFamily: 'MaterialIcons',
    //   tab: 'reg_general',
    //   route: '/reg-general/special-purchase',
    //   imageUrl: AppImages.reg_general_special_purchase,
    // ),
    AppItemModel(
      id: 'reg_general:work_request',
      name: 'reg_general.work_request'.tr(),
      iconCodePoint: Icons.assignment_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_general',
      route: RouteNames.workRequirement,
      imageUrl: AppImages.reg_general_work_request,
    ),

    AppItemModel(
      id: 'reg_general:idea',
      name: 'reg_general.idea'.tr(),
      iconCodePoint: Icons.lightbulb_outline.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_general',
      route: RouteNames.ideaRegistration,
      imageUrl: AppImages.reg_general_idea,
    ),

    AppItemModel(
      id: 'reg_general:contract',
      name: 'reg_general.contract'.tr(),
      iconCodePoint: Icons.description_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_general',
      route: RouteNames.contractRegistration,
      imageUrl: AppImages.reg_general_contract,
    ),

    AppItemModel(
      id: 'reg_general:stationery',
      name: 'reg_general.stationery'.tr(),
      iconCodePoint: Icons.edit_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_general',
      route: RouteNames.stationery,
      imageUrl: AppImages.reg_general_stationery,
    ),

    // AppItemModel(
    //   id: 'reg_general:work_category',
    //   name: 'reg_general.work_category'.tr(),
    //   iconCodePoint: Icons.category_outlined.codePoint,
    //   iconFontFamily: 'MaterialIcons',
    //   tab: 'reg_general',
    //   route: RouteNames.workCategory,
    //   imageUrl: AppImages.reg_general_work,
    // ),
    AppItemModel(
      id: 'reg_general:personal_asset',
      name: 'reg_general.personal_asset'.tr(),
      iconCodePoint: Icons.inventory_2_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_general',
      route: RouteNames.personalAsset,
      imageUrl: AppImages.reg_general_personal_asset,
    ),

    AppItemModel(
      id: 'reg_general:stamp',
      name: 'reg_general.stamp'.tr(),
      iconCodePoint: Icons.approval_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_general',
      route: RouteNames.stamp,
      imageUrl: AppImages.reg_general_stamp,
    ),

    AppItemModel(
      id: 'reg_general:test_table',
      name: 'reg_general.test_table'.tr(),
      iconCodePoint: Icons.desktop_windows_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_general',
      route: RouteNames.testTable,
      imageUrl: AppImages.test_table,
    ),

    AppItemModel(
      id: 'reg_general:poll',
      name: 'reg_general.poll'.tr(),
      iconCodePoint: Icons.poll_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'reg_general',
      route: RouteNames.poll,
      imageUrl: AppImages.reg_general_poll_form,
    ),
  ];

  static final List<AppItemModel> summarywork = [
    /// ================= SUMMARY WORK =================
    AppItemModel(
      id: 'summary_work:leaving',
      name: 'summary_work.leaving'.tr(),
      iconCodePoint: Icons.event_busy_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'summary_work',
      route: RouteNames.summaryWorkLeaving,
      imageUrl: AppImages.app_leave,
    ),

    AppItemModel(
      id: 'summary_work:in_out',
      name: 'summary_work.in_out'.tr(),
      iconCodePoint: Icons.swap_horiz_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'summary_work',
      route: RouteNames.summaryWorkInOut,
      imageUrl: AppImages.app_in_out,
    ),

    AppItemModel(
      id: 'summary_work:wfh',
      name: 'summary_work.wfh'.tr(),
      iconCodePoint: Icons.home_work_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'summary_work',
      route: RouteNames.summaryWorkWfh,
      imageUrl: AppImages.app_wfh,
    ),

    AppItemModel(
      id: 'summary_work:fingerprint',
      name: 'summary_work.fingerprint'.tr(),
      iconCodePoint: Icons.fingerprint_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'summary_work',
      route: RouteNames.summaryWorkFingerprint,
      imageUrl: AppImages.app_missed,
    ),

    AppItemModel(
      id: 'summary_work:overtime',
      name: 'summary_work.overtime'.tr(),
      iconCodePoint: Icons.schedule_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'summary_work',
      route: RouteNames.summaryWorkOvertime,
      imageUrl: AppImages.app_overtime,
    ),

    AppItemModel(
      id: 'summary_work:overnight',
      name: 'summary_work.overnight'.tr(),
      iconCodePoint: Icons.nightlight_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'summary_work',
      route: RouteNames.summaryWorkOvernight,
      imageUrl: AppImages.app_overnight,
    ),
  ];

  static final List<AppItemModel> generalforms = [];

  static final List<AppItemModel> reports = [
    /// ================= REPORT =================
    AppItemModel(
      id: 'report:sale',
      name: 'report.sale'.tr(),
      iconCodePoint: Icons.attach_money_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'report',
      type: 'sale',
      route: null,
      imageUrl: AppImages.report_sale,
    ),
    AppItemModel(
      id: 'report:ad',
      name: 'report.ad'.tr(),
      iconCodePoint: Icons.campaign_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'report',
      route: RouteNames.reportADdepart,
      imageUrl: AppImages.report_sale_admin,
    ),
    AppItemModel(
      id: 'report:tech',
      name: 'report.tech'.tr(),
      iconCodePoint: Icons.engineering_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'report',
      route: '/report/tech',
      imageUrl: AppImages.report_tech,
    ),
    AppItemModel(
      id: 'report:hr',
      name: 'report.hr'.tr(),
      iconCodePoint: Icons.people_alt_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'report',
      type: 'hr',
      route: null,
      imageUrl: AppImages.report_hr,
    ),
    AppItemModel(
      id: 'report:marketing',
      name: 'report.marketing'.tr(),
      iconCodePoint: Icons.trending_up_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'report',
      route: RouteNames.reportMarketingdepart,
      imageUrl: AppImages.report_marketing,
    ),
    AppItemModel(
      id: 'report:agv',
      name: 'report.agv'.tr(),
      iconCodePoint: Icons.precision_manufacturing_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'report',
      route: RouteNames.reportAGVdepart,
      imageUrl: AppImages.report_agv,
    ),

    AppItemModel(
      id: 'report:accountant',
      name: 'report.accountant'.tr(),
      iconCodePoint: Icons.precision_manufacturing_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'report',
      route: RouteNames.reportAccountant,
      imageUrl: AppImages.report_agv,
    ),
  ];

  static final List<AppItemModel> weekplan = [
    /// ================= WEEK PLAN =================
    AppItemModel(
      id: 'week_plan:personal',
      name: 'week_plan.personal'.tr(),
      iconCodePoint: Icons.person_outline.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'week_plan',
      route: '/week-plan/personal',
    ),

    AppItemModel(
      id: 'week_plan:summary',
      name: 'week_plan.summary'.tr(),
      iconCodePoint: Icons.view_list_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'week_plan',
      route: '/week-plan/summary',
    ),
  ];

  static final List<AppItemModel> warehouse = [
    /// ================= WAREHOUSE =================
    AppItemModel(
      id: 'warehouse:sale',
      name: 'warehouse.sale'.tr(),
      iconCodePoint: Icons.warehouse_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'warehouse',
      imageUrl: AppImages.warehouse_sale,
      route: RouteNames.warehouseSaleArea,
    ),
    AppItemModel(
      id: 'warehouse:demo',
      name: 'warehouse.demo'.tr(),
      iconCodePoint: Icons.warehouse_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'warehouse',
      imageUrl: AppImages.warehouse_demo,
      route: RouteNames.warehouseDemoArea,
    ),
    // AppItemModel(
    //   id: 'warehouse:agv',
    //   name: 'warehouse.agv'.tr(),
    //   iconCodePoint: Icons.warehouse_outlined.codePoint,
    //   iconFontFamily: 'MaterialIcons',
    //   tab: 'warehouse',
    //   route: RouteNames.warehouseAgvArea,
    // ),
    // AppItemModel(
    //   id: 'warehouse:project',
    //   name: 'warehouse.project'.tr(),
    //   iconCodePoint: Icons.warehouse_outlined.codePoint,
    //   iconFontFamily: 'MaterialIcons',
    //   tab: 'warehouse',
    //   imageUrl: AppImages.warehouse_project,
    //   route: RouteNames.warehouseProjectArea,
    // ),
    // AppItemModel(
    //   id: 'warehouse:test',
    //   name: 'warehouse.test'.tr(),
    //   iconCodePoint: Icons.warehouse_outlined.codePoint,
    //   iconFontFamily: 'MaterialIcons',
    //   tab: 'warehouse',
    //   route: RouteNames.warehouseTestArea,
    // ),
  ];

  static final List<AppItemModel> warehouse_area = [
    /// ================= WAREHOUSE AREA =================
    AppItemModel(
      id: 'warehouse_area:ha_noi',
      name: 'warehouse.ha_noi'.tr(),
      iconCodePoint: Icons.warehouse_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'warehouse',
      imageUrl: AppImages.warehouse_HN,
      route: RouteNames.warehouseSale,
    ),
    AppItemModel(
      id: 'warehouse_area:ho_chi_minh',
      name: 'warehouse.ho_chi_minh'.tr(),
      iconCodePoint: Icons.warehouse_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'warehouse',
      imageUrl: AppImages.warehouse_HCM,
      route: RouteNames.warehouseDemo,
    ),
    AppItemModel(
      id: 'warehouse_area:bac_ninh',
      name: 'warehouse.bac_ninh'.tr(),
      iconCodePoint: Icons.warehouse_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'warehouse',
      imageUrl: AppImages.warehouse_BN,
      route: RouteNames.warehouseAgv,
    ),
    // AppItemModel(
    //   id: 'warehouse_area:dan_phuong',
    //   name: 'warehouse.dan_phuong'.tr(),
    //   iconCodePoint: Icons.warehouse_outlined.codePoint,
    //   iconFontFamily: 'MaterialIcons',
    //   tab: 'warehouse',
    //   imageUrl: AppImages.warehouse_DP,
    //   route: RouteNames.warehouseProject,
    // ),
  ];

  static final List<AppItemModel> warehouse_sale = [
    /// ================= WAREHOUSE SALE =================
    // AppItemModel(
    //   id: 'warehouse_sale:grn',
    //   name: 'warehouse_sale.grn'.tr(),
    //   iconCodePoint: Icons.warehouse_outlined.codePoint,
    //   iconFontFamily: 'MaterialIcons',
    //   tab: 'warehouse',
    //   route: RouteNames.warehouseDemo,
    // ),
    AppItemModel(
      id: 'warehouse_sale:gdn',
      name: 'warehouse_sale.gdn'.tr(),
      iconCodePoint: Icons.warehouse_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'warehouse',
      imageUrl: AppImages.warehouse_gdn,
      route: RouteNames.warehouseSaleGdn,
    ),
    AppItemModel(
      id: 'warehouse_sale:history_import_export',
      name: 'warehouse_sale.history_import_export'.tr(),
      iconCodePoint: Icons.history_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'warehouse',
      imageUrl: AppImages.warehouse_history,
      route: RouteNames.warehouseSaleHistoryImportExport,
    ),
    AppItemModel(
      id: 'warehouse_sale:product_lookup',
      name: 'warehouse_sale.product_lookup'.tr(),
      iconCodePoint: Icons.place_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'warehouse',
      imageUrl: AppImages.warehouse_location,
      route: RouteNames.warehouseSaleProductLookup,
    ),
    AppItemModel(
      id: 'warehouse_sale:inventory_check',
      name: 'warehouse_sale.inventory_check'.tr(),
      iconCodePoint: Icons.fact_check_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'warehouse',
      imageUrl: AppImages.warehouse_inventory_check,
      route: RouteNames.warehouseSaleInventoryCheck,
    ),
  ];
  static final List<AppItemModel> warehouse_demo = [
    /// ================= WAREHOUSE DEMO =================
    AppItemModel(
      id: 'warehouse_demo:inventory_check',
      name: 'warehouse_demo.inventory_check'.tr(),
      iconCodePoint: Icons.fact_check_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'warehouse',
      imageUrl: AppImages.warehouse_inventory_check,
      route: RouteNames.warehouseDemoInventoryCheck,
    ),
    AppItemModel(
      id: 'warehouse_demo:product_return_approval',
      name: 'warehouse_demo.product_return_approval'.tr(),
      iconCodePoint: Icons.assignment_turned_in_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'warehouse',
      imageUrl: AppImages.warehouse_approval,
      route: RouteNames.warehouseDemoProductReturnApproval,
    ),
    AppItemModel(
      id: 'warehouse_demo:product_lookup',
      name: 'warehouse_demo.product_lookup'.tr(),
      iconCodePoint: Icons.place_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'warehouse',
      imageUrl: AppImages.warehouse_location,
      route: RouteNames.warehouseDemoProductLookup,
    ),
  ];

  static final List<AppItemModel> all = [
    ...regwork,
    ...reggeneral,
    // Signature - standalone feature
    AppItemModel(
      id: 'signature',
      name: 'Chữ ký',
      iconCodePoint: Icons.draw_outlined.codePoint,
      iconFontFamily: 'MaterialIcons',
      tab: 'signature',
      route: RouteNames.signature,
    ),
    // ...weekplan,
    // ...summaryword,
    // ...generalforms,
    // ...reports,
  ];

  /// 🔍 Lookup theo id (quan trọng cho favorites)
  static AppItemModel? byId(String id) {
    try {
      return all.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  /// 📂 Lấy theo tab
  static List<AppItemModel> byTab(String tab) {
    return all.where((e) => e.tab == tab).toList();
  }
}
