// Date: 11/04/2026 - Dev: NQHung
// Nội dung/Chức năng: Cấu hình go_router - định nghĩa routes, ShellRoute, BlocProvider

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/contract_registration/view/bloc/contract_registration_bloc.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/contract_registration/view/pages/contract_registration_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/contract_registration/view/pages/contract_registration_add_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/contract_registration/view/pages/contract_registration_detail_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/stamp/data/datasource/models/stamp_model.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/stamp/view/bloc/stamp_bloc.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/stamp/view/pages/stamp_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/stamp/view/pages/stamp_add_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/stamp/view/pages/stamp_detail_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/test_table/view/bloc/test_table_bloc.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/test_table/view/pages/test_table_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/test_table/view/pages/test_table_add_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/test_table/view/pages/test_table_edit_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/test_table/view/pages/test_table_qr_scan_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/test_table/view/pages/test_table_extend_handover_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/test_table/data/datasource/models/test_table_model.dart';
import 'package:rtc_erp/features/workplace/app/signature/view/bloc/my_signature_bloc.dart';
import 'package:rtc_erp/features/workplace/app/signature/view/pages/signature_screen.dart';
import 'package:rtc_erp/features/workplace/app/signature/view/pages/signature_add_screen.dart';
import 'package:rtc_erp/features/chatbot/view/bloc/rio_chat_bloc.dart';
import 'package:rtc_erp/features/chatbot/view/pages/rio_chat_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/booking_vehicle/data/datasource/models/booking_vehicle_model.dart';
import 'package:rtc_erp/features/workplace/app/favorites/view/pages/favorites_adding_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/booking_vehicle/view/bloc/booking_vehicle_bloc.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/booking_vehicle/view/pages/booking_vehicle_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/booking_guest_house/view/bloc/booking_guest_house_bloc.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/booking_guest_house/view/pages/booking_guest_house_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/rental_vehicle/view/bloc/rental_vehicle_bloc.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/rental_vehicle/view/pages/rental_vehicle_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/meeting_room/view/pages/meeting_room_add_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/reg_general_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_general/view/pages/work_category/view/pages/work_category_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_work/view/pages/leave/view/pages/leave_add_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_work/view/pages/lunch/view/pages/lunch_add_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_work/view/pages/lunch/view/pages/lunch_detail_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_work/view/pages/reg_work_screen.dart';
import 'package:rtc_erp/features/workplace/app/reg_work/view/pages/work_trip/view/pages/work_trip_detail_screen.dart';
import 'package:rtc_erp/routes/route_names.dart';

import '../app_init_screen.dart';
import '../common/enums/index.dart';
import '../di/injection.dart';
import '../features/auth/view/bloc/auth_bloc.dart';
import '../features/auth/view/pages/login_screen.dart';
import '../features/dashboard/view/dashboard_screen.dart';
import '../features/more/view/settings/notification/bloc/notification_bloc.dart';
import '../features/more/view/settings/notification/page/notification_settings_screen.dart';
import '../features/workplace/app/personal_approve/app/approve_timesheet/view/bloc/approve_timesheet_bloc.dart';
import '../features/workplace/app/personal_approve/app/approve_timesheet/view/pages/approve_timesheet_detail_screen.dart';
import '../features/workplace/app/personal_approve/app/approve_timesheet/view/pages/approve_timesheet_senior_screen.dart';
import '../features/workplace/app/personal_approve/app/approve_booking_guest_house/view/bloc/approve_booking_guest_house_bloc.dart';
import '../features/workplace/app/personal_approve/app/approve_booking_guest_house/view/pages/approve_booking_guest_house_screen.dart';
import '../features/workplace/app/personal_approve/app/approve_booking_payment/view/pages/approve_booking_payment_screen.dart';
import '../features/workplace/app/personal_approve/app/approve_purchasing/view/bloc/approve_purchasing_bloc.dart';
import '../features/workplace/app/personal_approve/app/approve_purchasing/view/pages/approve_purchasing_screen.dart';
import '../features/workplace/app/personal_approve/app/approve_timesheet/view/pages/approve_timesheet_tbp_screen.dart';
import '../features/workplace/app/personal_approve/app/approve_timesheet/data/datasource/models/approve_timesheet_model.dart';
import '../features/workplace/app/personal_approve/view/bloc/personal_approve_menu_bloc.dart';
import '../features/workplace/app/personal_approve/view/pages/personal_approve_booking_menu_screen.dart';
import '../features/workplace/app/personal_approve/view/pages/personal_approve_menu_screen.dart';
import '../features/workplace/app/personal_approve/view/pages/personal_approve_timesheet_menu_screen.dart';
import '../features/more/view/pages/avatar_viewer_screen.dart';
import '../features/workplace/app/general_form/view/bloc/general_form_bloc.dart';
import '../features/workplace/app/borrow_history/view/pages/borrow_history_screen.dart';
import '../features/workplace/app/borrow_history/view/pages/borrow_return_qr_screen.dart';
import '../features/workplace/app/reg_general/view/pages/booking_guest_house/view/pages/booking_guest_house_add_screen.dart';
import '../features/workplace/app/reg_general/view/pages/booking_guest_house/view/pages/booking_guest_house_advance_request_screen.dart';
import '../features/workplace/app/reg_general/view/pages/booking_guest_house/view/pages/booking_guest_house_settlement_screen.dart';
import '../features/workplace/app/reg_general/view/pages/booking_vehicle/view/pages/booking_vehicle_add_screen.dart';
import '../features/workplace/app/reg_general/view/pages/booking_vehicle/view/pages/booking_vehicle_edit_screen.dart';
import '../features/workplace/app/reg_general/view/pages/booking_vehicle/view/pages/booking_vehicle_detail_screen.dart';
import '../features/workplace/app/reg_general/view/pages/contract_registration/data/datasource/models/contract_registration_model.dart';
import '../features/workplace/app/reg_general/view/pages/meeting_room/view/bloc/meeting_room_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/meeting_room/view/pages/meeting_room_screen.dart';
import '../features/workplace/app/reg_general/view/pages/meeting_room/view/pages/meeting_room_edit_screen.dart';
import '../features/workplace/app/reg_general/view/pages/personal_assets/data/datasource/models/personal_asset_model.dart';
import '../features/workplace/app/reg_general/view/pages/personal_assets/view/bloc/personal_asset_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/personal_assets/view/pages/personal_asset_detail_screen.dart';
import '../features/workplace/app/reg_general/view/pages/personal_assets/view/pages/personal_asset_screen.dart';
import '../features/workplace/app/reg_general/view/pages/personal_assets/view/pages/personal_property_detail_screen.dart';
import '../features/workplace/app/reg_general/view/pages/poll/data/datasource/models/poll_model.dart';
import '../features/workplace/app/reg_general/view/pages/poll/view/bloc/poll_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/poll/view/pages/poll_detail_screen.dart';
import '../features/workplace/app/reg_general/view/pages/poll/view/pages/poll_screen.dart';
import '../features/workplace/app/reg_general/view/pages/rental_vehicle/data/datasource/models/rental_vehicle_model.dart';
import '../features/workplace/app/reg_general/view/pages/rental_vehicle/view/pages/rental_vehicle_add_screen.dart';
import '../features/workplace/app/reg_general/view/pages/rental_vehicle/view/pages/rental_vehicle_update_screen.dart';
import '../features/workplace/app/reg_general/view/pages/stationery/data/datasource/models/stationery_model.dart';
import '../features/workplace/app/reg_general/view/pages/stationery/stationery_edit_route_args.dart';
import '../features/workplace/app/reg_general/view/pages/stationery/view/bloc/stationery_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/stationery/view/pages/stationery_add_screen.dart';
import '../features/workplace/app/reg_general/view/pages/stationery/view/pages/stationery_edit_screen.dart';
import '../features/workplace/app/reg_general/view/pages/stationery/view/pages/stationery_detail_screen.dart';
import '../features/workplace/app/reg_general/view/pages/stationery/view/pages/stationery_screen.dart';
import '../features/workplace/app/reg_general/view/pages/work_category/view/bloc/work_category_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/work_category/data/datasource/models/work_category_model.dart';
import '../features/workplace/app/reg_general/view/pages/work_category/view/pages/work_category_add_screen.dart';
import '../features/workplace/app/reg_general/view/pages/work_category/view/pages/work_category_detail_screen.dart';
import '../features/workplace/app/reg_general/view/pages/work_requirement/data/datasource/models/work_requirement_model.dart';
import '../features/workplace/app/reg_general/view/pages/work_requirement/view/bloc/work_requirement_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/work_requirement/view/pages/work_requirement_add_screen.dart';
import '../features/workplace/app/reg_general/view/pages/work_requirement/view/pages/work_requirement_detail_screen.dart';
import '../features/workplace/app/reg_general/view/pages/work_requirement/view/pages/work_requirement_edit_screen.dart';
import '../features/workplace/app/reg_general/view/pages/work_requirement/view/pages/work_requirement_screen.dart';
import '../features/workplace/app/reg_general/view/pages/idea_registration/view/bloc/idea_registration_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/idea_registration/view/pages/idea_registration_screen.dart';
import '../features/workplace/app/reg_general/view/pages/idea_registration/view/pages/idea_registration_add_screen.dart';
import '../features/workplace/app/reg_general/view/pages/idea_registration/view/pages/idea_registration_edit_screen.dart';
import '../features/workplace/app/reg_general/view/pages/idea_registration/data/datasource/models/idea_registration_model.dart';
import '../features/workplace/app/reg_work/view/pages/in_out/view/pages/in_out_add_screen.dart';
import '../features/workplace/app/reg_work/view/pages/in_out/view/pages/in_out_detail_screen.dart';
import '../features/workplace/app/reg_work/view/pages/in_out/view/pages/in_out_screen.dart';
import '../features/workplace/app/reg_work/view/pages/in_out/view/bloc/in_out_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/leave/view/bloc/leave_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/leave/data/datasource/models/leave_model.dart';
import '../features/workplace/app/reg_work/view/pages/leave/leave_detail_route_args.dart';
import '../features/workplace/app/reg_work/view/pages/leave/view/pages/leave_detail_screen.dart';
import '../features/workplace/app/reg_work/view/pages/leave/view/pages/leave_screen.dart';
import '../features/workplace/app/reg_work/view/pages/lunch/view/bloc/lunch_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/lunch/view/pages/lunch_screen.dart';
import '../features/workplace/app/reg_work/view/pages/missed/view/bloc/missed_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/missed/view/pages/missed_add_screen.dart';
import '../features/workplace/app/reg_work/view/pages/missed/view/pages/missed_detail_screen.dart';
import '../features/workplace/app/reg_work/view/pages/missed/view/pages/missed_screen.dart';
import '../features/workplace/app/reg_work/view/pages/overnight/data/datasource/models/overnight_model.dart';
import '../features/workplace/app/reg_work/view/pages/overnight/view/bloc/overnight_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/overnight/view/pages/overnight_add_screen.dart';
import '../features/workplace/app/reg_work/view/pages/overnight/view/pages/overnight_detail_screen.dart';
import '../features/workplace/app/reg_work/view/pages/overnight/view/pages/overnight_screen.dart';
import '../features/workplace/app/reg_work/view/pages/overtime/view/bloc/overtime_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/overtime/view/pages/overtime_add_screen.dart';
import '../features/workplace/app/reg_work/view/pages/overtime/view/pages/overtime_detail_screen.dart';
import '../features/workplace/app/reg_work/view/pages/overtime/view/pages/overtime_screen.dart';
import '../features/workplace/app/reg_work/view/pages/overtime/data/datasource/models/overtime_model.dart';
import '../features/workplace/app/reg_work/view/pages/personal_summary/view/bloc/personal_summary_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/personal_summary/view/pages/personal_summary_screen.dart';
import '../features/workplace/app/reg_work/view/pages/salary/view/pages/finger_print_screen.dart';
import '../features/workplace/app/reg_work/view/pages/salary/view/pages/overview_screen.dart';
import '../features/workplace/app/reg_work/view/pages/wfh/view/bloc/wfh_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/wfh/view/pages/wfh_add_screen.dart';
import '../features/workplace/app/reg_work/view/pages/wfh/view/pages/wfh_detail_screen.dart';
import '../features/workplace/app/reg_work/view/pages/wfh/view/pages/wfh_screen.dart';
import '../features/workplace/app/reg_work/view/pages/work_trip/data/datasource/models/work_trip_model.dart';
import '../features/workplace/app/reg_work/view/pages/work_trip/view/bloc/work_trip_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/work_trip/view/pages/work_trip_add_screen.dart';
import '../features/workplace/app/reg_work/view/pages/work_trip/view/pages/work_trip_screen.dart';
import '../features/workplace/app/reg_work/view/pages/salary/view/bloc/salary_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/salary/view/bloc/timekeeping_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/salary/view/pages/salary_screen.dart';
import '../features/workplace/app/reg_work/view/pages/salary/view/pages/salary_menu_screen.dart';
import '../features/workplace/app/reg_work/view/pages/salary/view/pages/timekeeping_screen.dart';
import '../features/workplace/app/reg_work/view/pages/salary/view/pages/forgot_pin_screen.dart';
import '../features/workplace/app/reg_work/view/pages/salary/view/pages/salary_card_detail_screen.dart';
import '../features/workplace/app/general_form/view/pages/general_form_screen.dart';
import '../features/workplace/app/general_form/view/pages/general_form_detail_screen.dart';
import '../features/workplace/app/reports/data/datasource/models/report_model.dart';
import '../features/workplace/app/reports/view/accountant/view/bloc/accountant_bloc.dart';
import '../features/workplace/app/reports/view/accountant/view/pages/accountant_add_screen.dart';
import '../features/workplace/app/reports/view/accountant/view/pages/accountant_edit_screen.dart';
import '../features/workplace/app/reports/view/accountant/view/pages/accountant_screen.dart';
import '../features/workplace/app/reports/view/ad/view/bloc/ad_bloc.dart';
import '../features/workplace/app/reports/view/ad/view/pages/ad_add_screen.dart';
import '../features/workplace/app/reports/view/ad/view/pages/ad_detail_screen.dart';
import '../features/workplace/app/reports/view/ad/view/pages/ad_edit_screen.dart';
import '../features/workplace/app/reports/view/ad/view/pages/ad_screen.dart';
import '../features/workplace/app/reports/view/agv/view/bloc/agv_bloc.dart';
import '../features/workplace/app/reports/view/agv/view/pages/agv_add_screen.dart';
import '../features/workplace/app/reports/view/agv/view/pages/agv_detail_screen.dart';
import '../features/workplace/app/reports/view/agv/view/pages/agv_edit_screen.dart';
import '../features/workplace/app/reports/view/agv/view/pages/agv_screen.dart';
import '../features/workplace/app/reports/view/hr/view/bloc/hr_bloc.dart';
import '../features/workplace/app/reports/view/hr/view/pages/hr_add_screen.dart';
import '../features/workplace/app/reports/view/hr/view/pages/hr_admin_detail_screen.dart';
import '../features/workplace/app/reports/view/hr/view/pages/hr_admin_screen.dart';
import '../features/workplace/app/reports/view/hr/view/pages/hr_edit_screen.dart';
import '../features/workplace/app/reports/view/hr/view/pages/hr_lcxp_detail_screen.dart';
import '../features/workplace/app/reports/view/hr/view/pages/hr_lxcp_edit_screen.dart';
import '../features/workplace/app/reports/view/hr/view/pages/hr_lxcp_screen.dart';
import '../features/workplace/app/reports/view/marketing/view/bloc/marketing_bloc.dart';
import '../features/workplace/app/reports/view/marketing/view/pages/marketing_add_screen.dart';
import '../features/workplace/app/reports/view/marketing/view/pages/marketing_detail_screen.dart';
import '../features/workplace/app/reports/view/marketing/view/pages/marketing_edit_screen.dart';
import '../features/workplace/app/reports/view/marketing/view/pages/marketing_screen.dart';
import '../features/workplace/app/reports/view/report_screen.dart';
import '../features/workplace/app/reports/view/sale/view/bloc/sale_bloc.dart';
import '../features/workplace/app/reports/view/sale/view/pages/sale_admin_add_screen.dart';
import '../features/workplace/app/reports/view/sale/view/pages/sale_admin_detail_screen.dart';

import '../features/workplace/app/reports/view/sale/view/pages/sale_admin_edit_screen.dart';
import '../features/workplace/app/reports/view/sale/view/pages/sale_screen.dart';
import '../features/workplace/app/reports/view/sale/view/pages/sale_staff_add_screen.dart';
import '../features/workplace/app/reports/view/sale/view/pages/sale_staff_detail_screen.dart';
import '../features/workplace/app/reports/view/sale/view/pages/sale_staff_edit_screen.dart';
import '../features/workplace/app/reports/view/tech/view/bloc/tech_bloc.dart';
import '../features/workplace/app/reports/view/tech/view/pages/tech_add_screen.dart';
import '../features/workplace/app/reports/view/tech/view/pages/tech_detail_screen.dart';
import '../features/workplace/app/reports/view/tech/view/pages/tech_edit_screen.dart';
import '../features/workplace/app/reports/view/tech/view/pages/tech_screen.dart';
import '../features/workplace/app/summary_work/leave/view/bloc/summary_leave_bloc.dart';
import '../features/workplace/app/summary_work/in_out/view/bloc/summary_in_out_bloc.dart';
import '../features/workplace/app/summary_work/summary_work_screen.dart';
import '../features/workplace/app/summary_work/leave/view/pages/summary_leave_screen.dart';
import '../features/workplace/app/summary_work/in_out/view/pages/summary_in_out_screen.dart';
import '../features/workplace/app/summary_work/wfh/view/bloc/summary_wfh_bloc.dart';
import '../features/workplace/app/summary_work/wfh/view/pages/summary_wfh_screen.dart';
import '../features/workplace/app/summary_work/missed/view/bloc/summary_missed_bloc.dart';
import '../features/workplace/app/summary_work/missed/view/pages/summary_missed_screen.dart';
import '../features/workplace/app/summary_work/overnight/view/bloc/summary_overnight_bloc.dart';
import '../features/workplace/app/summary_work/overnight/view/pages/summary_overnight_screen.dart';
import '../features/workplace/app/summary_work/overtime/view/bloc/summary_overtime_bloc.dart';
import '../features/workplace/app/summary_work/overtime/view/pages/summary_overtime_screen.dart';
import '../features/workplace/app/crm/summary_customer/view/bloc/summary_customer_bloc.dart';
import '../features/workplace/app/crm/summary_customer/view/pages/summary_customer_screen.dart';
import '../features/workplace/app/crm/lead_marketing/data/datasource/models/lead_marketing_model.dart';
import '../features/workplace/app/crm/lead_marketing/view/pages/lead_activity_add_screen.dart';
import '../features/workplace/app/crm/lead_marketing/view/pages/lead_marketing_add_screen.dart';
import '../features/workplace/app/crm/lead_marketing/view/pages/lead_marketing_edit_screen.dart';
import '../features/workplace/app/crm/lead_marketing/view/pages/lead_marketing_screen.dart';
import '../features/workplace/app/crm/lead_sale/data/datasource/models/lead_sale_model.dart';
import '../features/workplace/app/crm/lead_sale/view/pages/lead_sale_activity_add_screen.dart';
import '../features/workplace/app/crm/lead_sale/view/pages/lead_sale_add_screen.dart';
import '../features/workplace/app/crm/lead_sale/view/pages/lead_sale_edit_screen.dart';
import '../features/workplace/app/crm/lead_sale/view/pages/lead_sale_screen.dart';
import '../features/workplace/app/crm/lead_source/data/datasource/models/lead_source_model.dart';
import '../features/workplace/app/crm/lead_source/view/pages/lead_source_add_screen.dart';
import '../features/workplace/app/crm/lead_source/view/pages/lead_source_screen.dart';
import '../features/workplace/app/crm/dashboard/view/pages/crm_dashboard_screen.dart';
import '../features/workplace/app/crm/view/pages/crm_menu_screen.dart';
import '../features/workplace/app/warehouse/enums/warehouse_type.dart';
import '../features/workplace/app/warehouse/pages/warehouse_area_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/warehouse_demo_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/inventory_check/view/pages/inventory_check_add_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/inventory_check/view/pages/inventory_check_edit_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/inventory_check/view/pages/inventory_check_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/inventory_check/view/pages/inventory_check_sheet_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/pages/inventory_check_add_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/pages/inventory_check_edit_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/pages/inventory_check_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/pages/inventory_check_sheet_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_return_approval/view/pages/product_return_approval_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/bloc/product_lookup_bloc.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/pages/location_transfer_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/pages/product_lookup_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/history_import_export/view/pages/history_import_export_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/bloc/product_lookup_bloc.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/pages/product_lookup_assign_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/pages/product_lookup_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/data/datasource/models/sale_gdn_model.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/pages/sale_gdn_detail_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/bloc/sale_gdn_bloc.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/pages/sale_gdn_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/warehouse_sale_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_agv/view/pages/warehouse_agv_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_project/view/pages/warehouse_project_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_test/view/pages/warehouse_test_screen.dart';
import '../features/workplace/app/warehouse/pages/warehouse_screen.dart';
import '../features/workplace/app/project/project_menu_screen.dart';
import '../features/workplace/app/project/project_list/app/material_category/view/bloc/material_category_bloc.dart';
import '../features/workplace/app/project/project_list/app/material_category/view/bloc/solution_bloc.dart';
import '../features/workplace/app/project/project_list/app/material_category/view/bloc/version_bloc.dart';
import '../features/workplace/app/project/project_list/app/material_category/view/pages/material_category_screen.dart';
import '../features/workplace/app/project/project_list/view/bloc/project_list_bloc.dart';
import '../features/workplace/app/project/project_list/view/pages/project_list_screen.dart';
import '../features/workplace/app/week_plan/view/bloc/week_plan_bloc.dart';
import '../features/workplace/app/week_plan/view/pages/week_plan_add_screen.dart';
import '../features/workplace/app/week_plan/view/pages/week_plan_all_screen.dart';
import '../features/workplace/app/week_plan/view/pages/week_plan_assigned_screen.dart';
import '../features/workplace/app/week_plan/view/pages/week_plan_dashboard_screen.dart';
import '../features/workplace/app/week_plan/view/pages/week_plan_detail_screen.dart';
import '../features/workplace/app/week_plan/view/pages/week_plan_menu_screen.dart';
import '../features/workplace/app/week_plan/view/pages/week_plan_my_task_screen.dart';
import '../features/workplace/app/week_plan/view/pages/week_plan_related_screen.dart';
import '../features/workplace/app/week_plan/view/pages/week_plan_timeline_screen.dart';
import '../features/celebration/view/pages/celebration_popup_screen.dart';
import '../features/celebration/view/bloc/celebration_bloc.dart';
import '../features/celebration/data/repository/celebration_repo.dart';
import '../features/workplace/view/bloc/workspace_bloc.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',

    routes: [
      //---(Splash)---//
      GoRoute(
        path: RouteNames.splash,
        builder: (context, state) => const AppInitScreen(),
      ),

      //---(Auth)---//
      GoRoute(
        path: RouteNames.login,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<AuthBloc>()..add(const AuthEvent.init()),
            child: const LoginScreen(),
          );
        },
      ),

      //---(Dashboard)---//
      ShellRoute(
        builder: (context, state, child) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) => getIt<AuthBloc>()..add(const AuthEvent.init()),
              ),
              BlocProvider(
                create: (_) =>
                    getIt<WorkspaceBloc>()..add(const WorkspaceEvent.init()),
              ),
            ],
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.dashboard,
            builder: (context, state) => const DashboardScreen(),
          ),
        ],
      ),

      //---(RegWork)---//
      GoRoute(
        path: RouteNames.regwork,
        builder: (context, state) => const RegWorkScreen(),
      ),

      //---(Lunch)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<LunchBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.regworkLunch,
            builder: (context, state) => const LunchScreen(),
          ),
          GoRoute(
            path: RouteNames.regworkLunchDetail,
            builder: (context, state) => const LunchDetailScreen(),
          ),
          GoRoute(
            path: RouteNames.regworkLunchAdd,
            builder: (context, state) => const LunchAddScreen(),
          ),
        ],
      ),
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<LeaveBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.regworkLeave,
            builder: (context, state) => const LeaveScreenPage(),
          ),

          GoRoute(
            path: RouteNames.regworkLeaveDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is LeaveDetailRouteArgs) {
                return LeaveDetailScreenPage(
                  phaseId: extra.phaseId,
                  detailId: extra.detailId,
                  listStartDate: extra.listStartDate,
                  listTimeOnLeave: extra.listTimeOnLeave,
                );
              }
              if (extra is LeaveItem) {
                final phaseId = extra.employeeOnLeavePhaseId ?? 0;
                return LeaveDetailScreenPage(
                  phaseId: phaseId,
                  detailId: extra.id,
                  listStartDate: extra.startDate,
                  listTimeOnLeave: extra.timeOnLeave,
                );
              }
              return const LeaveDetailScreenPage(phaseId: 0, detailId: 0);
            },
          ),
          GoRoute(
            path: RouteNames.regworkLeaveAdd,
            builder: (context, state) => const LeaveAddScreenPage(),
          ),
        ],
      ),

      //---(InOut)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<InOutBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.regworkInOut,
            builder: (context, state) => const InOutScreenPage(),
          ),
          GoRoute(
            path: RouteNames.regworkInOutDetail,
            builder: (context, state) => const InOutDetailScreenPage(),
          ),
          GoRoute(
            path: RouteNames.regworkInOutAdd,
            builder: (context, state) => const InOutAddScreenPage(),
          ),
        ],
      ),

      //---(Overtime)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<OvertimeBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.regworkOvertime,
            builder: (context, state) => const OvertimeScreenPage(),
          ),
          GoRoute(
            path: RouteNames.regworkOvertimeDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is OvertimeItem) {
                return OvertimeDetailScreenPage(item: extra);
              }
              return const OvertimeDetailScreenPage();
            },
          ),
          GoRoute(
            path: RouteNames.regworkOvertimeAdd,
            builder: (context, state) => const OvertimeAddScreenPage(),
          ),
        ],
      ),

      //---(Wfh)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<WfhBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.regworkWfh,
            builder: (context, state) => const WfhScreen(),
          ),
          GoRoute(
            path: RouteNames.regworkWfhDetail,
            builder: (context, state) => const WfhDetailScreen(),
          ),
          GoRoute(
            path: RouteNames.regworkWfhAdd,
            builder: (context, state) => const WfhAddScreen(),
          ),
        ],
      ),

      //---(Missed)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<MissedBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.regworkMissed,
            builder: (context, state) => const MissedScreen(),
          ),
          GoRoute(
            path: RouteNames.regworkMissedDetail,
            builder: (context, state) => const MissedDetailScreen(),
          ),
          GoRoute(
            path: RouteNames.regworkMissedAdd,
            builder: (context, state) => const MissedAddScreen(),
          ),
        ],
      ),

      //---(WorkTrip)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<WorkTripBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.regworkWorkTrip,
            builder: (context, state) => const WorkTripScreenPage(),
          ),
          GoRoute(
            path: RouteNames.regworkWorkTripAdd,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is WorkTripDetailItem) {
                return WorkTripAddScreenPage(copyFrom: extra);
              }
              return const WorkTripAddScreenPage();
            },
          ),
          GoRoute(
            path: RouteNames.regworkWorkTripDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is WorkTripItem) {
                return WorkTripDetailScreen(item: extra);
              }
              return const WorkTripDetailScreen();
            },
          ),
        ],
      ),

      //---(Overnight)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<OvernightBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.regworkOvernight,
            builder: (context, state) => const OvernightScreenPage(),
          ),
          GoRoute(
            path: RouteNames.regworkOvernightDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is OvernightItem) {
                return OvernightDetailScreen(item: extra);
              }
              return const OvernightDetailScreen();
            },
          ),
          GoRoute(
            path: RouteNames.regworkOvernightAdd,
            builder: (context, state) => const OvernightAddScreen(),
          ),
        ],
      ),

      //---(Salary)---//
      ShellRoute(
        builder: (context, state, child) {
          return MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<SalaryBloc>()),
              BlocProvider.value(value: getIt<TimekeepingBloc>()),

              // BlocProvider.value(value: getIt<FingerPrintBloc>()),
            ],
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.salaryMenu,
            builder: (context, state) => const SalaryMenuScreen(),
          ),
          GoRoute(
            path: RouteNames.salaryPayslip,
            builder: (context, state) => const SalaryScreen(),
          ),
          GoRoute(
            path: RouteNames.salarySummary,
            builder: (context, state) => const SalaryOverviewScreen(),
          ),
          GoRoute(
            path: RouteNames.salaryFingerprint,
            builder: (context, state) => const FingerPrintScreen(),
          ),
          GoRoute(
            path: RouteNames.salaryAttendance,
            builder: (context, state) => const TimekeepingScreen(),
          ),
          GoRoute(
            path: RouteNames.salaryForgotPin,
            builder: (context, state) => const ForgotPinScreen(),
          ),
          GoRoute(
            path: RouteNames.salaryCardDetail,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;
              SalaryCardType? cardType;
              DateTime? month;
              if (extra != null) {
                cardType = extra['cardType'] as SalaryCardType?;
                month = extra['month'] as DateTime?;
              }
              return SalaryCardDetailScreen(cardType: cardType, month: month);
            },
          ),
        ],
      ),

      //---(Personal Summary)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<PersonalSummaryBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.regworkPersonalSummary,
            builder: (context, state) => const PersonalSummaryScreen(),
          ),
        ],
      ),

      //---(Report)---//
      GoRoute(
        path: RouteNames.report,
        builder: (context, state) => const ReportScreen(),
      ),

      //---(Tech)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<TechBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.reportITdepart,
            builder: (context, state) => const TechScreen(),
          ),
          GoRoute(
            path: RouteNames.reportITdepartAdd,
            builder: (context, state) {
              final payload = state.extra as Map<String, dynamic>?;
              final copyItems =
                  payload?['copyItems'] as List<CopyNullResponse>?;
              final projects = payload?['projects'] as List<ProjectResponse>?;
              return TechAddScreen(copyItems: copyItems, rtcProject: projects);
            },
          ),
          GoRoute(
            path: RouteNames.reportITdepartDetail,
            builder: (context, state) => const TechDetailScreen(),
          ),
          GoRoute(
            path: RouteNames.reportITdepartEdit,
            builder: (context, state) {
              final dailyId = state.extra as int;
              return TechEditScreen(dailyId: dailyId);
            },
          ),
        ],
      ),

      //---(Hr)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<HrBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.reportHRAdmin,
            builder: (context, state) => const HrAdminScreen(),
          ),
          GoRoute(
            path: RouteNames.reportHRLXCP,
            builder: (context, state) => const HrLxcpScreen(),
          ),
          GoRoute(
            path: RouteNames.reportHRAdd,
            builder: (context, state) {
              final type = state.extra as DepartmentType?;
              return HrAddScreen(type: type);
            },
          ),
          GoRoute(
            path: RouteNames.reportHRAdminDetail,
            builder: (context, state) => const HrAdminDetailScreen(),
          ),
          GoRoute(
            path: RouteNames.reportHRLXCPDetail,
            builder: (context, state) => const HrHclxDetailScreen(),
          ),

          GoRoute(
            path: RouteNames.reportHREdit,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>;

              return HrEditScreen(
                dailyId: extra['dailyId'] as int,
                type: extra['type'] as DepartmentType?,
              );
            },
          ),
          GoRoute(
            path: RouteNames.reportHRLxcpEdit,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>;

              return HrLxcpEditScreen(
                dailyId: extra['dailyId'] as int,
                positionId: extra['positionId'] as int,
              );
            },
          ),
        ],
      ),

      //---(Marketing)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<MarketingBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.reportMarketingdepart,
            builder: (context, state) => const MarketingScreen(),
          ),
          GoRoute(
            path: RouteNames.reportMarketingdepartAdd,
            builder: (context, state) => const MarketingAddScreen(),
          ),
          GoRoute(
            path: RouteNames.reportMarketingdepartDetail,
            builder: (context, state) => const MarketingDetailScreen(),
          ),
          GoRoute(
            path: RouteNames.reportMarketingdepartEdit,
            builder: (context, state) {
              final dailyId = state.extra as int;
              return MarketingEditScreen(dailyId: dailyId);
            },
          ),
        ],
      ),

      //---(Ad)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<AdBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.reportADdepart,
            builder: (context, state) => const AdScreen(),
          ),
          GoRoute(
            path: RouteNames.reportADdepartAdd,
            builder: (context, state) => const AdAddScreen(),
          ),
          GoRoute(
            path: RouteNames.reportADdepartDetail,
            builder: (context, state) => const AdDetailScreen(),
          ),
          GoRoute(
            path: RouteNames.reportADdepartEdit,
            builder: (context, state) {
              final dailyId = state.extra as int;
              return AdEditScreen(dailyId: dailyId);
            },
          ),
        ],
      ),

      //---(Agv)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<AgvBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.reportAGVdepart,
            builder: (context, state) => const AgvScreen(),
          ),
          GoRoute(
            path: RouteNames.reportAGVdepartAdd,
            builder: (context, state) => const AgvAddScreen(),
          ),
          GoRoute(
            path: RouteNames.reportAGVdepartDetail,
            builder: (context, state) => const AgvDetailScreen(),
          ),
          GoRoute(
            path: RouteNames.reportAGVdepartEdit,
            builder: (context, state) {
              final dailyId = state.extra as int;
              return AgvEditScreen(dailyId: dailyId);
            },
          ),
        ],
      ),

      //---(Sale)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<SaleBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.reportSaledepart,
            builder: (context, state) => const SaleScreen(),
          ),
          GoRoute(
            path: RouteNames.reportSaleStaffAdd,
            builder: (context, state) {
              final extra = state.extra;
              int? leadCustomerId;
              String? leadContactName;
              String? leadCode;
              String? needDescription;
              if (extra is Map) {
                leadCustomerId = extra['leadCustomerId'] as int?;
                leadContactName = extra['leadContactName'] as String?;
                leadCode = extra['leadCode'] as String?;
                needDescription = extra['needDescription'] as String?;
              }
              return SaleStaffAddScreen(
                leadCustomerId: leadCustomerId,
                leadContactName: leadContactName,
                leadCode: leadCode,
                needDescription: needDescription,
              );
            },
          ),
          GoRoute(
            path: RouteNames.reportSaleAdminAdd,
            builder: (context, state) => const SaleAdminAddScreen(),
          ),
          GoRoute(
            path: RouteNames.reportSaleStaffDetail,
            builder: (context, state) => const SaleStaffDetailScreen(),
          ),
          GoRoute(
            path: RouteNames.reportSaledAdminDetail,
            builder: (context, state) => const SaleAdminDetailScreen(),
          ),
          GoRoute(
            path: RouteNames.reportSaleStaffEdit,
            builder: (context, state) {
              final dailyId = state.extra as int;
              return SaleStaffEditScreen(dailyId: dailyId);
            },
          ),
          GoRoute(
            path: RouteNames.reportSaleAdminEdit,
            builder: (context, state) {
              final dailyId = state.extra as int;
              return SaleAdminEditScreen(dailyId: dailyId);
            },
          ),
        ],
      ),

      //---(Favorites)---//
      GoRoute(
        path: RouteNames.favorites,
        builder: (context, state) => const FavoritesAddingScreen(),
      ),

      //---(RegGeneral)---//
      GoRoute(
        path: RouteNames.reggeneral,
        builder: (context, state) => const RegGeneralScreen(),
      ),

      //---(MeetingRoom)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<MeetingRoomBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.meetingRoom,
            builder: (context, state) => const MeetingRoomScreen(),
          ),
          GoRoute(
            path: RouteNames.meetingRoomAdd,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>;
              final startTime = extra['startTime'] as DateTime?;
              return MeetingRoomAddScreen(
                startTime: startTime ?? DateTime.now(),
              );
            },
          ),
          GoRoute(
            path: RouteNames.meetingRoomEdit,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>;
              final roomId = extra['roomId'] as int;
              final startTime = extra['startTime'] as DateTime?;
              final endTime = extra['endTime'] as DateTime?;
              final safeStart = startTime ?? DateTime.now();
              final safeEnd =
                  endTime ?? safeStart.add(const Duration(hours: 2));
              return MeetingRoomEditScreen(
                roomId: roomId,
                startTime: safeStart,
                endTime: safeEnd,
              );
            },
          ),
        ],
      ),

      //---(BookingVehicle)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<BookingVehicleBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.bookingVehicle,
            builder: (context, state) => const BookingVehicleScreen(),
          ),
          GoRoute(
            path: RouteNames.bookingVehicleAdd,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;
              return BookingVehicleAddScreen(
                copiedItemId: extra?['_copied_item_id'] as int?,
                copiedBookingTypeGroup:
                    extra?['_copied_booking_type_group'] as int?,
                copiedData: extra,
              );
            },
          ),
          GoRoute(
            path: RouteNames.bookingVehicleEdit,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is BookingVehicleItem) {
                return BookingVehicleEditScreen(item: extra);
              }
              return Scaffold(
                appBar: AppBar(title: const Text('Sửa đặt xe')),
                body: const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Không có dữ liệu. Vui lòng mở từ chi tiết yêu cầu.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              );
            },
          ),
          GoRoute(
            path: RouteNames.bookingVehicleDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is BookingVehicleItem) {
                return BookingVehicleDetailScreen(item: extra);
              }
              return Scaffold(
                appBar: AppBar(title: const Text('Chi tiết yêu cầu')),
                body: const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Không có dữ liệu yêu cầu. Vui lòng mở từ danh sách đặt xe.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),

      //---(BookingGuestHouse)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<BookingGuestHouseBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.bookingGuestHouse,
            builder: (context, state) => const BookingGuestHousePage(),
          ),
          GoRoute(
            path: RouteNames.bookingGuestHouseAdd,
            builder: (context, state) => BlocProvider.value(
              // Share singleton với ShellRoute/list screen — projects/employees/
              // provinces đã load ở list tồn tại ở bloc state, add screen dùng
              // lại không cần gọi API.
              value: getIt<BookingGuestHouseBloc>(),
              child: const BookingGuestHouseAddScreen(),
            ),
          ),
          GoRoute(
            // Edit mode: mở lại add_screen với id để load detail + fill form.
            path: RouteNames.bookingGuestHouseEdit,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is! int) {
                return const BookingGuestHousePage();
              }
              return BlocProvider.value(
                // Share singleton với list (xem comment ở route
                // bookingGuestHouseAdd).
                value: getIt<BookingGuestHouseBloc>(),
                child: BookingGuestHouseAddScreen(id: extra),
              );
            },
          ),
          GoRoute(
            // Cập nhật TTQT: form đầy đủ field + file bill/hoá đơn.
            // `extra` là `int` (id phiếu đặt phòng) — screen tự gọi
            // 2 API song song khi mở:
            // 1. `getBookingGuestHouseById` → load thông tin phiếu
            // 2. `getPaymentOrderDetailByBookingId` → pre-fill form
            //    TTQT nếu BE đã có detail trước đó (status 2/3/4/5).
            //    Status 0/null = chưa có TTQT → giữ form rỗng.
            path: RouteNames.bookingGuestHouseSettlement,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is SettlementExtra) {
                return BookingGuestHouseSettlementScreen(extra: extra);
              }
              // Fallback: nếu extra là int (backward compat) — coi là
              // `isOwnBooking = true` (phiếu của chính user, cho sửa).
              if (extra is int) {
                return BookingGuestHouseSettlementScreen(
                  extra: SettlementExtra(bookingId: extra, isOwnBooking: true),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          GoRoute(
            // Đề nghị tạm ứng: form mới 10 field theo yêu cầu bổ sung.
            path: RouteNames.bookingGuestHouseAdvance,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is! int) {
                return const BookingGuestHousePage();
              }
              return BookingGuestHouseAdvanceRequestScreen(id: extra);
            },
          ),
        ],
      ),

      //---(RentalVehicle)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<RentalVehicleBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.rentalVehicle,
            builder: (context, state) => const RentalVehicleScreen(),
          ),
          GoRoute(
            path: RouteNames.rentalVehicleAdd,
            builder: (context, state) {
              // Lấy widget AddScreen truyền từ list (chứa employees, projects, nextStt).
              final extra = state.extra;
              if (extra is RentalVehicleAddScreen) {
                return extra;
              }
              return const RentalVehicleAddScreen();
            },
          ),
          GoRoute(
            path: RouteNames.rentalVehicleUpdate,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is RentalVehicleUpdateScreen) {
                return extra;
              }
              return const RentalVehicleUpdateScreen(item: RentalVehicleItem());
            },
          ),
        ],
      ),

      //---(WorkCategory)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<WorkCategoryBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.workCategory,
            builder: (context, state) => const WorkCategoryScreen(),
          ),
          GoRoute(
            path: RouteNames.workCategoryAdd,
            builder: (context, state) => const WorkCategoryAddScreen(),
          ),
          GoRoute(
            path: RouteNames.workCategoryDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is WorkCategoryItem) {
                return WorkCategoryDetailScreen(item: extra);
              }
              return Scaffold(
                appBar: AppBar(title: const Text('Chi tiết hạng mục')),
                body: const Center(
                  child: Text('Không có dữ liệu hạng mục. Vui lòng thử lại.'),
                ),
              );
            },
          ),
        ],
      ),

      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<WorkCategoryBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.workCategory,
            builder: (context, state) => const WorkCategoryScreen(),
          ),

          GoRoute(
            path: RouteNames.workCategoryAdd,
            builder: (context, state) => const WorkCategoryAddScreen(),
          ),

          GoRoute(
            path: RouteNames.workCategoryDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is WorkCategoryItem) {
                return WorkCategoryDetailScreen(item: extra);
              }
              return Scaffold(
                appBar: AppBar(title: const Text('Chi tiết hạng mục')),
                body: const Center(
                  child: Text('Không có dữ liệu hạng mục. Vui lòng thử lại.'),
                ),
              );
            },
          ),
        ],
      ),

      //---(Notification Settings)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<NotificationBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.notificationSettings,
            builder: (context, state) => const NotificationSettingsScreen(),
          ),
          GoRoute(
            path: RouteNames.avatarViewer,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;
              final avatarUrl = extra?['avatarUrl'] as String? ?? '';
              final userName = extra?['userName'] as String? ?? '';
              return AvatarViewerScreen(
                avatarUrl: avatarUrl,
                userName: userName,
              );
            },
          ),
        ],
      ),

      //---(Personal Asset)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<PersonalAssetBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.personalAsset,
            builder: (context, state) => const PersonalAssetScreen(),
          ),
          GoRoute(
            path: RouteNames.personalAssetDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is PersonalAssetItem) {
                return PersonalAssetDetailScreen(item: extra);
              }
              return Scaffold(
                appBar: AppBar(title: const Text('Chi tiết tài sản')),
                body: const Center(child: Text('Không có dữ liệu tài sản.')),
              );
            },
          ),
          GoRoute(
            path: RouteNames.personalPropertyDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is PersonalPropertyItem) {
                return PersonalPropertyDetailScreen(item: extra);
              }
              return Scaffold(
                appBar: AppBar(title: const Text('Chi tiết biên bản')),
                body: const Center(child: Text('Không có dữ liệu biên bản.')),
              );
            },
          ),
        ],
      ),

      //---(Borrow History - Cá nhân)---//
      GoRoute(
        path: RouteNames.borrowHistory,
        builder: (context, state) => const BorrowHistoryScreen(),
      ),

      //---(Đăng ký trả có quét QR)---//
      GoRoute(
        path: RouteNames.borrowReturnQr,
        builder: (context, state) {
          final extra = state.extra as List<int>?;
          return BorrowReturnQrScreen(historyIds: extra ?? const []);
        },
      ),

      //---(Stationery)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<StationeryBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.stationery,
            builder: (context, state) => const StationeryScreen(),
          ),
          GoRoute(
            path: RouteNames.stationeryDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is StationeryItem) {
                return StationeryDetailScreen(item: extra);
              }
              return Scaffold(
                appBar: AppBar(title: const Text('Chi tiết VPP')),
                body: const Center(child: Text('Không có dữ liệu VPP.')),
              );
            },
          ),
          GoRoute(
            path: RouteNames.stationeryAdd,
            builder: (context, state) => const StationeryAddScreen(),
          ),
          GoRoute(
            path: RouteNames.stationeryEdit,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is StationeryEditRouteArgs) {
                return StationeryEditScreen(
                  item: extra.item,
                  details: extra.details,
                );
              }
              return Scaffold(
                appBar: AppBar(title: const Text('Sửa đăng ký VPP')),
                body: const Center(child: Text('Không có dữ liệu VPP.')),
              );
            },
          ),
        ],
      ),

      //---(ContractRegistration)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<ContractRegistrationBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.contractRegistration,
            builder: (context, state) => const ContractRegistrationScreen(),
          ),
          GoRoute(
            path: RouteNames.contractRegistrationAdd,
            builder: (context, state) => const ContractRegistrationAddScreen(),
          ),
          GoRoute(
            path: RouteNames.contractRegistrationDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is ContractResponseItem) {
                return ContractRegistrationDetailScreen(item: extra);
              }
              return Scaffold(
                appBar: AppBar(title: const Text('Chi tiết hợp đồng')),
                body: const Center(
                  child: Text('Không có dữ liệu. Vui lòng mở từ danh sách.'),
                ),
              );
            },
          ),
        ],
      ),

      //---(WorkRequirement)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<WorkRequirementBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.workRequirement,
            builder: (context, state) => const WorkRequirementScreen(),
          ),
          GoRoute(
            path: RouteNames.workRequirementAdd,
            builder: (context, state) => const WorkRequirementAddScreen(),
          ),
          GoRoute(
            path: RouteNames.workRequirementDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is WorkRequirementItem) {
                return WorkRequirementDetailScreen(item: extra);
              }
              return const WorkRequirementDetailScreen(itemId: 0);
            },
          ),
          GoRoute(
            path: RouteNames.workRequirementEdit,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is WorkRequirementItem) {
                return WorkRequirementEditScreen(item: extra);
              }
              return const WorkRequirementEditScreen(itemId: 0);
            },
          ),
        ],
      ),

      //---(IdeaRegistration)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<IdeaRegistrationBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.ideaRegistration,
            builder: (context, state) => const IdeaRegistrationScreen(),
          ),
          GoRoute(
            path: RouteNames.ideaRegistrationAdd,
            builder: (context, state) => const IdeaRegistrationAddScreen(),
          ),
          GoRoute(
            path: RouteNames.ideaRegistrationEdit,
            builder: (context, state) {
              final item = state.extra as IdeaItem?;
              return IdeaRegistrationEditScreen(
                id: item?.id ?? 0,
                item: item ?? const IdeaItem(),
              );
            },
          ),
        ],
      ),

      //---(Signature)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<MySignatureBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.signature,
            builder: (context, state) => const SignatureScreen(),
          ),
          GoRoute(
            path: RouteNames.signatureAdd,
            builder: (context, state) => const SignatureAddScreen(),
          ),
        ],
      ),

      //---(Project)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<ProjectListBloc>(),
            child: BlocProvider.value(
              value: getIt<MaterialCategoryBloc>(),
              child: BlocProvider.value(
                value: getIt<SolutionBloc>(),
                child: BlocProvider.value(
                  value: getIt<VersionBloc>(),
                  child: child,
                ),
              ),
            ),
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.projectMenu,
            builder: (context, state) => const ProjectMenuScreen(),
            routes: [
              GoRoute(
                path: RouteNames.projectList,
                builder: (context, state) => const ProjectListScreen(),
                routes: [
                  GoRoute(
                    path: RouteNames.materialCategory,
                    builder: (context, state) {
                      final projectRequestId = int.tryParse(
                        state.uri.queryParameters['projectRequestId'] ?? '',
                      );
                      final versionId = int.tryParse(
                        state.uri.queryParameters['versionId'] ?? '',
                      );
                      return MaterialCategoryScreen(
                        projectRequestId: projectRequestId,
                        versionId: versionId,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),

      //---(Stamp)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<StampBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.stamp,
            builder: (context, state) => const StampScreen(),
          ),
          GoRoute(
            path: RouteNames.stampAdd,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is StampRoutePayload) {
                return StampAddScreen(payload: extra);
              }
              if (extra is StampItem) {
                return StampAddScreen(payload: StampRoutePayload(item: extra));
              }
              return const StampAddScreen();
            },
          ),
          GoRoute(
            path: RouteNames.stampDetail,
            builder: (context, state) {
              final extra = state.extra;
              if (extra is StampRoutePayload) {
                return StampDetailScreen(payload: extra);
              }
              if (extra is StampItem) {
                return StampDetailScreen(
                  payload: StampRoutePayload(item: extra),
                );
              }
              return const StampDetailScreen(payload: StampRoutePayload());
            },
          ),
        ],
      ),

      //---(Test Table)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<TestTableBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.testTable,
            builder: (context, state) => const TestTableScreen(),
          ),
          GoRoute(
            path: RouteNames.testTableAdd,
            builder: (context, state) {
              final raw = state.uri.queryParameters['testTableId'];
              final id = int.tryParse(raw ?? '');
              return TestTableAddScreen(prefilledTestTableId: id);
            },
          ),
          GoRoute(
            path: RouteNames.testTableQrScan,
            builder: (context, state) => const TestTableQrScanScreen(),
          ),
          GoRoute(
            path: RouteNames.testTableEdit,
            builder: (context, state) {
              final registrationId = int.tryParse(
                state.uri.queryParameters['registrationId'] ?? '',
              );
              final cardItem = state.extra as TestCardItem?;
              if (registrationId == null || registrationId == 0) {
                return Scaffold(
                  appBar: AppBar(
                    title: const Text('Chỉnh sửa đăng ký bàn test'),
                  ),
                  body: const Center(
                    child: Text('Không tìm thấy mã phiếu đăng ký.'),
                  ),
                );
              }
              return TestTableEditScreen(
                registrationId: registrationId,
                cardItem: cardItem,
              );
            },
          ),
          GoRoute(
            path: RouteNames.testTableExtendHandover,
            builder: (context, state) {
              final registrationId = int.tryParse(
                state.uri.queryParameters['registrationId'] ?? '',
              );
              final cardItem = state.extra as TestCardItem?;
              if (registrationId == null ||
                  registrationId == 0 ||
                  cardItem == null) {
                return Scaffold(
                  appBar: AppBar(title: const Text('Gia hạn / Bàn giao')),
                  body: const Center(
                    child: Text('Không tìm thấy phiếu đăng ký.'),
                  ),
                );
              }
              // Guard: nếu phiếu đã có 2 lần (entry trong DetailsJson)
              // thì không cho vào màn gia hạn / bàn giao nữa.
              final entryCount = countDetailsJsonEntries(cardItem.detailsJson);
              if (entryCount >= 2) {
                return Scaffold(
                  appBar: AppBar(title: const Text('Gia hạn / Bàn giao')),
                  body: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.block_outlined,
                            size: 48,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Phiếu đã có $entryCount lần đăng ký, '
                            'không thể gia hạn / bàn giao thêm.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 15),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () => context.pop(),
                            child: const Text('Quay lại'),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
              return TestTableExtendHandoverScreen(
                registrationId: registrationId,
                cardItem: cardItem,
              );
            },
          ),
        ],
      ),

      //---(Week Plan)---//
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<WeekPlanBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.weekplanMenu,
            builder: (context, state) => const WeekPlanMenuScreen(),
          ),
          GoRoute(
            path: RouteNames.weekplanMyTask,
            builder: (context, state) => const WeekPlanMyTaskScreen(),
          ),
          GoRoute(
            path: RouteNames.weekplanRelated,
            builder: (context, state) => const WeekPlanRelatedScreen(),
          ),
          GoRoute(
            path: RouteNames.weekplanAssigned,
            builder: (context, state) => const WeekPlanAssignedScreen(),
          ),
          GoRoute(
            path: RouteNames.weekplanAll,
            builder: (context, state) => const WeekPlanAllScreen(),
          ),
          GoRoute(
            path: RouteNames.weekplanDashboard,
            builder: (context, state) => const WeekPlanDashboardScreen(),
          ),
          GoRoute(
            path: RouteNames.weekplanTimeline,
            builder: (context, state) => const WeekPlanTimelineScreen(),
          ),
          GoRoute(
            path: RouteNames.weekplanAdd,
            builder: (context, state) => WeekPlanAddScreen(extra: state.extra),
          ),
          GoRoute(
            path: RouteNames.weekplanDetail,
            builder: (context, state) {
              final extra = state.extra;
              int taskId = 0;
              Object? addExtra;
              if (extra is Map) {
                taskId = extra['taskId'] as int? ?? 0;
                addExtra = extra['addExtra'];
              } else if (extra is int) {
                taskId = extra;
              }
              return WeekPlanDetailScreen(taskId: taskId, extra: addExtra);
            },
          ),
          // Legacy route - redirect to menu
          GoRoute(
            path: RouteNames.weekplan,
            builder: (context, state) => const WeekPlanMenuScreen(),
          ),
        ],
      ),

      // Poll
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<PollBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.poll,
            builder: (context, state) => const PollScreen(),
          ),
          GoRoute(
            path: RouteNames.pollDetail,
            builder: (context, state) {
              final item = state.extra;
              if (item is! PollItem) {
                return const PollScreen();
              }
              return PollDetailScreen(item: item);
            },
          ),
        ],
      ),

      // General Form
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<GeneralFormBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.generalforms,
            builder: (context, state) => const GeneralFormScreen(),
          ),
          GoRoute(
            path: RouteNames.generalFormDetail,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;
              final documentId = extra?['documentId'] as int? ?? 0;
              final documentName =
                  extra?['documentName'] as String? ?? 'Chi tiết biểu mẫu';
              return GeneralFormDetailScreen(
                documentId: documentId,
                documentName: documentName,
              );
            },
          ),
        ],
      ),

      // Accountant Report
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<AccountantBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.reportAccountant,
            builder: (context, state) => const AccountantScreen(),
          ),
          GoRoute(
            path: RouteNames.reportAccountantAdd,
            builder: (context, state) => const AccountantAddScreen(),
          ),
          GoRoute(
            path: RouteNames.reportAccountantEdit,
            builder: (context, state) {
              final id = state.extra as int? ?? 0;
              return AccountantEditScreen(reportId: id);
            },
          ),
        ],
      ),

      // Personal Approve
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(
            create: (_) => getIt<PersonalApproveMenuBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.personalApprove,
            builder: (context, state) => const PersonalApproveMenuScreen(),
          ),
          GoRoute(
            path: RouteNames.personalApproveTimesheetMenu,
            builder: (context, state) =>
                const PersonalApproveTimesheetMenuScreen(),
          ),
          GoRoute(
            path: RouteNames.personalApproveBookingGnMenu,
            builder: (context, state) =>
                const PersonalApproveBookingGnMenuScreen(),
          ),
          ShellRoute(
            builder: (context, state, child) {
              return BlocProvider.value(
                value: getIt<ApproveTimesheetBloc>(),
                child: child,
              );
            },
            routes: [
              GoRoute(
                path: RouteNames.personalApproveTimesheet,
                builder: (context, state) {
                  // Mở từ menu Phê duyệt → query `?tType=1..9` để
                  // bloc filter API theo 1 loại phiếu cụ thể.
                  // Mở trực tiếp (không qua menu) → không có tType,
                  // hiển thị tất cả.
                  final tTypeStr = state.uri.queryParameters['tType'];
                  final tType = int.tryParse(tTypeStr ?? '');
                  return ApproveTimesheetTbpScreen(initialTType: tType);
                },
              ),
              GoRoute(
                path: RouteNames.personalApproveSeniorTimesheet,
                builder: (context, state) =>
                    const ApproveTimesheetSeniorScreen(),
              ),
              GoRoute(
                path: RouteNames.personalApproveSeniorTimesheetDetail,
                builder: (context, state) {
                  final extra = state.extra;
                  if (extra is (ApproveTimesheetItem, ApproveTimesheetRole)) {
                    return ApproveTimesheetDetailScreen(
                      item: extra.$1,
                      showSeniorStage: extra.$2 == ApproveTimesheetRole.senior,
                    );
                  }
                  return Scaffold(
                    appBar: AppBar(title: const Text('Chi tiết phiếu')),
                    body: const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'Không có dữ liệu phiếu. Vui lòng mở từ danh sách.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  );
                },
              ),
              GoRoute(
                path: RouteNames.personalApproveTimesheetDetail,
                builder: (context, state) {
                  final extra = state.extra;
                  if (extra is (ApproveTimesheetItem, ApproveTimesheetRole)) {
                    return ApproveTimesheetDetailScreen(
                      item: extra.$1,
                      showSeniorStage: extra.$2 == ApproveTimesheetRole.senior,
                    );
                  }
                  return Scaffold(
                    appBar: AppBar(title: const Text('Chi tiết phiếu')),
                    body: const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'Không có dữ liệu phiếu. Vui lòng mở từ danh sách.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          //---(ApproveBookingGuestHouse)---//
          // Màn Duyệt phiếu Đặt phòng nhà nghỉ — singleton bloc wrap ở
          // ShellRoute để share state khi điều hướng giữa list / detail.
          ShellRoute(
            builder: (context, state, child) {
              return BlocProvider.value(
                value: getIt<ApproveBookingGuestHouseBloc>(),
                child: child,
              );
            },
            routes: [
              GoRoute(
                path: RouteNames.personalApproveBookingGuestHouse,
                builder: (context, state) =>
                    const ApproveBookingGuestHousePage(),
              ),
            ],
          ),
          //---(ApproveBookingPayment)---//
          // Màn Duyệt ĐNTT Đặt xe / Nhà nghỉ — bloc factory, do màn tự quản lý.
          GoRoute(
            path: RouteNames.personalApproveBookingPayment,
            builder: (context, state) => const ApproveBookingPaymentScreen(),
          ),
          //---(ApprovePurchasing)---//
          // Màn Duyệt phiếu yêu cầu mua hàng — singleton bloc wrap ở
          // ShellRoute để giữ state khi navigate ra/vào trang.
          ShellRoute(
            builder: (context, state, child) {
              return BlocProvider.value(
                value: getIt<ApprovePurchasingBloc>(),
                child: child,
              );
            },
            routes: [
              GoRoute(
                path: RouteNames.personalApprovePurchasing,
                builder: (context, state) => const ApprovePurchasingScreen(),
              ),
            ],
          ),
        ],
      ),

      //---(Warehouse)---//
      GoRoute(
        path: RouteNames.warehouse,
        builder: (context, state) => const WarehouseScreen(),
      ),

      // Warehouse Sale Area
      GoRoute(
        path: RouteNames.warehouseSaleArea,
        builder: (context, state) =>
            const WarehouseAreaScreen(warehouseType: WarehouseType.sale),
      ),

      // Warehouse Demo Area
      GoRoute(
        path: RouteNames.warehouseDemoArea,
        builder: (context, state) =>
            const WarehouseAreaScreen(warehouseType: WarehouseType.demo),
      ),

      // Warehouse AGV Area
      GoRoute(
        path: RouteNames.warehouseAgvArea,
        builder: (context, state) =>
            const WarehouseAreaScreen(warehouseType: WarehouseType.agv),
      ),

      // Warehouse Project Area
      GoRoute(
        path: RouteNames.warehouseProjectArea,
        builder: (context, state) =>
            const WarehouseAreaScreen(warehouseType: WarehouseType.project),
      ),

      // Warehouse Test Area
      GoRoute(
        path: RouteNames.warehouseTestArea,
        builder: (context, state) =>
            const WarehouseAreaScreen(warehouseType: WarehouseType.test),
      ),

      // Warehouse Sale
      GoRoute(
        path: RouteNames.warehouseSale,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return WarehouseSaleScreen(
            areaId: extra?['areaId'] as String? ?? '',
            areaName: extra?['areaName'] as String? ?? '',
          );
        },
      ),

      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(value: getIt<SaleGdnBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.warehouseSaleGdn,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;
              return SaleGdnScreen(areaId: extra?['areaId'] as String?);
            },
          ),
          GoRoute(
            path: RouteNames.warehouseSaleGdnDetail,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;
              final billId = extra?['billId'] as int? ?? 0;
              final bill = extra?['bill'] as BillExporResponse?;
              return SaleGdnDetailScreen(billId: billId, bill: bill);
            },
          ),
        ],
      ),

      GoRoute(
        path: RouteNames.warehouseSaleHistoryImportExport,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return HistoryImportExportScreen(areaId: extra?['areaId'] as String?);
        },
      ),

      // Warehouse Sale - Tra cứu theo sơ đồ vị trí (bloc singleton)
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<ProductLookupSaleBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.warehouseSaleProductLookup,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;
              return ProductLookupSaleScreen(
                areaId: extra?['areaId'] as String?,
              );
            },
          ),
          GoRoute(
            path: RouteNames.warehouseSaleProductAssign,
            builder: (context, state) => const ProductLookupSaleAssignScreen(),
          ),
        ],
      ),

      // Warehouse Demo
      GoRoute(
        path: RouteNames.warehouseDemo,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return WarehouseDemoScreen(
            areaId: extra?['areaId'] as String? ?? '',
            areaName: extra?['areaName'] as String? ?? '',
          );
        },
      ),

      // Warehouse Demo - Kiểm kê
      GoRoute(
        path: RouteNames.warehouseDemoInventoryCheck,
        builder: (context, state) => const InventoryCheckScreen(),
      ),

      GoRoute(
        path: RouteNames.warehouseDemoInventoryCheckAdd,
        builder: (context, state) => const InventoryCheckAddScreen(),
      ),

      GoRoute(
        path: RouteNames.warehouseDemoInventoryCheckEdit,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! int) {
            return const Scaffold(
              body: Center(child: Text('Thiếu id đợt kiểm kê')),
            );
          }
          return InventoryCheckEditScreen(id: extra);
        },
      ),

      GoRoute(
        path: RouteNames.warehouseDemoInventoryCheckSheet,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! int) {
            return const Scaffold(
              body: Center(child: Text('Thiếu id đợt kiểm kê')),
            );
          }
          return InventoryCheckSheetScreen(countId: extra);
        },
      ),

      // Warehouse Sale - Kiểm kê (copy từ kho Demo)
      GoRoute(
        path: RouteNames.warehouseSaleInventoryCheck,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return InventoryCheckSaleScreen(areaId: extra?['areaId'] as String?);
        },
      ),

      GoRoute(
        path: RouteNames.warehouseSaleInventoryCheckAdd,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return InventoryCheckSaleAddScreen(
            areaId: extra?['areaId'] as String?,
          );
        },
      ),

      GoRoute(
        path: RouteNames.warehouseSaleInventoryCheckEdit,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! int) {
            return const Scaffold(
              body: Center(child: Text('Thiếu id đợt kiểm kê')),
            );
          }
          return InventoryCheckSaleEditScreen(id: extra);
        },
      ),

      GoRoute(
        path: RouteNames.warehouseSaleInventoryCheckSheet,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is! InventoryCheckSaleSheetArgs) {
            return const Scaffold(
              body: Center(child: Text('Thiếu id đợt kiểm kê')),
            );
          }
          return InventoryCheckSaleSheetScreen(
            countId: extra.countId,
            productGroupId: extra.productGroupId,
          );
        },
      ),

      // Warehouse Demo - Duyệt trả sản phẩm
      GoRoute(
        path: RouteNames.warehouseDemoProductReturnApproval,
        builder: (context, state) => const ProductReturnApprovalScreen(),
      ),

      // Warehouse Demo - Tra cứu + Chuyển vị trí (dùng chung bloc singleton)
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<ProductLookupBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.warehouseDemoProductLookup,
            builder: (context, state) => const ProductLookupScreen(),
          ),
          GoRoute(
            path: RouteNames.warehouseDemoProductLocationTransfer,
            builder: (context, state) => const LocationTransferScreen(),
          ),
        ],
      ),

      // Warehouse AGV
      GoRoute(
        path: RouteNames.warehouseAgv,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return WarehouseAgvScreen(
            areaId: extra?['areaId'] as String? ?? '',
            areaName: extra?['areaName'] as String? ?? '',
          );
        },
      ),

      // Warehouse Project
      GoRoute(
        path: RouteNames.warehouseProject,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return WarehouseProjectScreen(
            areaId: extra?['areaId'] as String? ?? '',
            areaName: extra?['areaName'] as String? ?? '',
          );
        },
      ),

      // Warehouse Test
      GoRoute(
        path: RouteNames.warehouseTest,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return WarehouseTestScreen(
            areaId: extra?['areaId'] as String? ?? '',
            areaName: extra?['areaName'] as String? ?? '',
          );
        },
      ),

      //---(Summary Work)---//
      GoRoute(
        path: RouteNames.summarywork,
        builder: (context, state) => const SummaryWorkScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider.value(
            value: getIt<SummaryLeaveBloc>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RouteNames.summaryWorkLeaving,
            builder: (context, state) => const SummaryLeaveScreen(),
          ),
        ],
      ),
      GoRoute(
        path: RouteNames.summaryWorkInOut,
        builder: (context, state) => BlocProvider.value(
          value: getIt<SummaryInOutBloc>(),
          child: const SummaryInOutScreen(),
        ),
      ),
      GoRoute(
        path: RouteNames.summaryWorkWfh,
        builder: (context, state) => BlocProvider.value(
          value: getIt<SummaryWfhBloc>(),
          child: const SummaryWfhScreen(),
        ),
      ),
      GoRoute(
        path: RouteNames.summaryWorkFingerprint,
        builder: (context, state) => BlocProvider.value(
          value: getIt<SummaryMissedBloc>(),
          child: const SummaryMissedScreen(),
        ),
      ),
      GoRoute(
        path: RouteNames.summaryWorkOvernight,
        builder: (context, state) => BlocProvider.value(
          value: getIt<SummaryOvernightBloc>(),
          child: const SummaryOvernightScreen(),
        ),
      ),
      GoRoute(
        path: RouteNames.summaryWorkOvertime,
        builder: (context, state) => BlocProvider.value(
          value: getIt<SummaryOvertimeBloc>(),
          child: const SummaryOvertimeScreen(),
        ),
      ),

      //---(Chatbot - Rio Chat)---//
      GoRoute(
        path: RouteNames.chatbot,
        builder: (context, state) => BlocProvider.value(
          value: getIt<RioChatBloc>(),
          child: const RioChatScreen(),
        ),
      ),

      // Celebration popup (birthday/seniority)
      GoRoute(
        path: RouteNames.celebration,
        builder: (context, state) => BlocProvider(
          create: (_) =>
              CelebrationBloc(getIt<CelebrationRepo>())
                ..add(const CelebrationEvent.checkBirthdaySeniority()),
          child: const CelebrationPopupScreen(),
        ),
      ),

      //---(CRM - Tổng hợp khách hàng)---//
      // Flow: workspace → CRM menu → Tổng hợp khách hàng.
      // Menu là route cha, màn tổng hợp là route con.
      GoRoute(
        path: RouteNames.crmMenu,
        builder: (context, state) => const CrmMenuScreen(),
        routes: [
          GoRoute(
            path: RouteNames.crmSummaryCustomer,
            builder: (context, state) => BlocProvider.value(
              value: getIt<SummaryCustomerBloc>(),
              child: const SummaryCustomerScreen(),
            ),
          ),
          GoRoute(
            path: RouteNames.crmLeadMarketing,
            builder: (context, state) => const LeadMarketingScreen(),
            routes: [
              GoRoute(
                // Path con phải là relative (không có `/` đầu).
                path: 'add',
                builder: (context, state) => const LeadMarketingAddScreen(),
              ),
              GoRoute(
                // Path con phải là relative (không có `/` đầu).
                path: 'edit',
                builder: (context, state) {
                  final extra = state.extra;
                  int leadId = 0;
                  int? stage;
                  String? customerLabel;
                  LeadCustomer? customerSnapshot;
                  if (extra is Map) {
                    leadId = (extra['id'] as int?) ?? 0;
                    stage = extra['stage'] as int?;
                    customerLabel = extra['customerLabel'] as String?;
                    customerSnapshot =
                        extra['customerSnapshot'] as LeadCustomer?;
                  } else if (extra is int) {
                    leadId = extra;
                  }
                  return LeadMarketingEditScreen(
                    leadId: leadId,
                    stage: stage,
                    customerLabel: customerLabel,
                    customerSnapshot: customerSnapshot,
                  );
                },
              ),
              GoRoute(
                // Path con phải là relative (không có `/` đầu).
                path: 'activity/add',
                builder: (context, state) {
                  final extra = state.extra;
                  int leadId = 0;
                  String? leadCode;
                  if (extra is Map) {
                    leadId = (extra['id'] as int?) ?? 0;
                    leadCode = extra['leadCode'] as String?;
                  } else if (extra is int) {
                    leadId = extra;
                  }
                  return LeadActivityAddScreen(
                    leadId: leadId,
                    leadCode: leadCode,
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: RouteNames.crmLeadSale,
            builder: (context, state) => const LeadSaleScreen(),
            routes: [
              GoRoute(
                // Path con phải là relative (không có `/` đầu).
                path: 'add',
                builder: (context, state) => const LeadSaleAddScreen(),
              ),
              GoRoute(
                // Path con phải là relative (không có `/` đầu).
                path: 'edit',
                builder: (context, state) {
                  final extra = state.extra;
                  int leadId = 0;
                  int? stage;
                  String? customerLabel;
                  LeadSaleCustomer? customerSnapshot;
                  if (extra is Map) {
                    leadId = (extra['id'] as int?) ?? 0;
                    stage = extra['stage'] as int?;
                    customerLabel = extra['customerLabel'] as String?;
                    customerSnapshot =
                        extra['customerSnapshot'] as LeadSaleCustomer?;
                  } else if (extra is int) {
                    leadId = extra;
                  }
                  return LeadSaleEditScreen(
                    leadId: leadId,
                    stage: stage,
                    customerLabel: customerLabel,
                    customerSnapshot: customerSnapshot,
                  );
                },
              ),
              GoRoute(
                // Path con phải là relative (không có `/` đầu).
                path: 'activity/add',
                builder: (context, state) {
                  final extra = state.extra;
                  int leadId = 0;
                  String? leadCode;
                  if (extra is Map) {
                    leadId = (extra['id'] as int?) ?? 0;
                    leadCode = extra['leadCode'] as String?;
                  } else if (extra is int) {
                    leadId = extra;
                  }
                  return LeadSaleActivityAddScreen(
                    leadId: leadId,
                    leadCode: leadCode,
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: RouteNames.crmLeadSource,
            builder: (context, state) => const LeadSourceScreen(),
            routes: [
              GoRoute(
                // Path con phải là relative (không có `/` đầu).
                path: 'add',
                builder: (context, state) {
                  final extra = state.extra;
                  LeadSourceItem? source;
                  if (extra is LeadSourceItem) {
                    source = extra;
                  }
                  return LeadSourceAddScreen(source: source);
                },
              ),
            ],
          ),
          GoRoute(
            path: RouteNames.crmDashboard,
            builder: (context, state) => const CrmDashboardScreen(),
          ),
        ],
      ),
    ],
  );
}
