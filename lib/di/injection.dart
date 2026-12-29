import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../base/network/dio/dio_interceptor.dart';
import '../common/app/app_config.dart';
import '../common/config/api_config.dart';
import '../common/local_data/shared_pref.dart';
import '../common/logger/index.dart';
import '../common/utils/snack_bar_helper.dart';

import '../features/auth/data/datasource/service/auth_service.dart';
import '../features/auth/data/repository/auth_repo.dart';
import '../features/auth/data/repository/auth_repo_impl.dart';
import '../features/auth/view/bloc/auth_bloc.dart';
import '../features/celebration/data/datasource/service/celebration_service.dart';
import '../features/celebration/data/repository/celebration_repo.dart';
import '../features/celebration/data/repository/celebration_repo_impl.dart';
import '../features/celebration/view/bloc/celebration_bloc.dart';
import '../features/contact/business_card/data/datasource/services/contact_save_service.dart';
import '../features/contact/contact/data/datasource/services/contact_service.dart';
import '../features/contact/contact/data/repository/contact_repo.dart';
import '../features/contact/contact/data/repository/contact_repo_impl.dart';
import '../features/contact/contact/view/bloc/contact_bloc.dart';
import '../features/contact/business_card/data/datasource/services/business_card_service.dart';
import '../features/contact/business_card/data/repository/business_card_repo.dart';
import '../features/contact/business_card/data/repository/business_card_repo_impl.dart';
import '../features/contact/business_card/view/bloc/business_card_bloc.dart';
import '../features/more/data/datasource/service/more_service.dart';
import '../features/more/data/repository/more_repo.dart';
import '../features/more/data/repository/more_repo_impl.dart';
import '../features/more/view/settings/notification/bloc/notification_bloc.dart';
import '../features/dashboard/view/newsfeed/data/datasource/service/newsfeed_service.dart';
import '../features/dashboard/view/newsfeed/data/repository/newsfeed_repo.dart';
import '../features/dashboard/view/newsfeed/data/repository/newsfeed_repository.dart';
import '../features/dashboard/view/newsfeed/view/bloc/newsfeed_bloc.dart';
import '../features/notification/data/datasource/service/notification_inbox_service.dart';
import '../features/notification/data/repository/notification_inbox_repo.dart';
import '../features/notification/data/repository/notification_inbox_repo_impl.dart';
import '../features/notification/view/bloc/notification_inbox_bloc.dart';
import '../features/workplace/app/crm/dashboard/data/datasource/service/crm_dashboard_service.dart';
import '../features/workplace/app/crm/dashboard/data/repo/crm_dashboard_repo.dart';
import '../features/workplace/app/crm/dashboard/data/repo/crm_dashboard_repo_impl.dart';
import '../features/workplace/app/crm/dashboard/view/bloc/crm_dashboard_bloc.dart';
import '../features/workplace/app/personal_approve/app/approve_timesheet/data/datasource/service/approve_timesheet_service.dart';
import '../features/workplace/app/personal_approve/app/approve_timesheet/data/repository/approve_timesheet_repo.dart';
import '../features/workplace/app/personal_approve/app/approve_timesheet/data/repository/approve_timesheet_repo_impl.dart';
import '../features/workplace/app/personal_approve/app/approve_timesheet/view/bloc/approve_timesheet_bloc.dart';
import '../features/workplace/app/personal_approve/app/approve_booking_guest_house/data/datasource/service/approve_booking_guest_house_service.dart';
import '../features/workplace/app/personal_approve/app/approve_booking_guest_house/data/repository/approve_booking_guest_house_repo.dart';
import '../features/workplace/app/personal_approve/app/approve_booking_guest_house/data/repository/approve_booking_guest_house_repo_impl.dart';
import '../features/workplace/app/personal_approve/app/approve_booking_guest_house/view/bloc/approve_booking_guest_house_bloc.dart';
import '../features/workplace/app/personal_approve/app/approve_booking_payment/data/datasource/service/approve_booking_payment_service.dart';
import '../features/workplace/app/personal_approve/app/approve_booking_payment/data/repository/approve_booking_payment_repo.dart';
import '../features/workplace/app/personal_approve/app/approve_booking_payment/data/repository/approve_booking_payment_repo_impl.dart';
import '../features/workplace/app/personal_approve/app/approve_booking_payment/view/bloc/approve_booking_payment_bloc.dart';
import '../features/workplace/app/personal_approve/app/approve_purchasing/data/datasource/service/approve_purchasing_service.dart';
import '../features/workplace/app/personal_approve/app/approve_purchasing/data/repository/approve_purchasing_repo.dart';
import '../features/workplace/app/personal_approve/app/approve_purchasing/data/repository/approve_purchasing_repo_impl.dart';
import '../features/workplace/app/personal_approve/app/approve_purchasing/view/bloc/approve_purchasing_bloc.dart';
import '../features/workplace/app/personal_approve/view/bloc/personal_approve_menu_bloc.dart';
import '../features/version/data/datasource/service/app_version_service.dart';
import '../features/version/data/repository/app_version_repo.dart';
import '../features/version/data/repository/app_version_repo_impl.dart';
import '../features/version/view/bloc/app_version_bloc.dart';
import '../features/workplace/app/project/project_list/app/material_category/data/repository/material_category_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/booking_vehicle/data/datasource/service/booking_vehicle_service.dart';
import '../features/workplace/app/reg_general/view/pages/booking_vehicle/data/repository/booking_vehicle_repo.dart';
import '../features/workplace/app/reg_general/view/pages/booking_vehicle/data/repository/booking_vehicle_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/booking_vehicle/view/bloc/booking_vehicle_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/booking_guest_house/data/datasource/service/booking_guest_house_service.dart';
import '../features/workplace/app/reg_general/view/pages/booking_guest_house/data/repository/booking_guest_house_repo.dart';
import '../features/workplace/app/reg_general/view/pages/booking_guest_house/data/repository/booking_guest_house_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/booking_guest_house/view/bloc/booking_guest_house_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/rental_vehicle/data/datasource/service/rental_vehicle_service.dart';
import '../features/workplace/app/reg_general/view/pages/rental_vehicle/data/repository/rental_vehicle_repo.dart';
import '../features/workplace/app/reg_general/view/pages/rental_vehicle/data/repository/rental_vehicle_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/rental_vehicle/view/bloc/rental_vehicle_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/contract_registration/data/datasource/service/contract_registration_service.dart';
import '../features/workplace/app/reg_general/view/pages/contract_registration/data/repository/contract_registration_repo.dart';
import '../features/workplace/app/reg_general/view/pages/contract_registration/data/repository/contract_registration_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/contract_registration/view/bloc/contract_registration_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/meeting_room/data/datasource/service/meeting_room_service.dart';
import '../features/workplace/app/reg_general/view/pages/meeting_room/data/repository/meeting_room_repo.dart';
import '../features/workplace/app/reg_general/view/pages/meeting_room/data/repository/meeting_room_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/meeting_room/view/bloc/meeting_room_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/personal_assets/data/datasource/service/personal_asset_service.dart';
import '../features/workplace/app/reg_general/view/pages/personal_assets/data/repository/personal_asset_repo.dart';
import '../features/workplace/app/reg_general/view/pages/personal_assets/data/repository/pesonal_asset_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/personal_assets/view/bloc/personal_asset_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/poll/data/datasource/service/poll_service.dart';
import '../features/workplace/app/reg_general/view/pages/poll/data/repository/poll_repo.dart';
import '../features/workplace/app/reg_general/view/pages/poll/data/repository/poll_repository.dart';
import '../features/workplace/app/reg_general/view/pages/poll/view/bloc/poll_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/stationery/data/datasource/service/stationery_service.dart';
import '../features/workplace/app/reg_general/view/pages/stationery/data/repository/stationery_repo.dart';
import '../features/workplace/app/reg_general/view/pages/stationery/data/repository/stationery_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/stationery/view/bloc/stationery_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/stamp/data/datasource/service/stamp_service.dart';
import '../features/workplace/app/reg_general/view/pages/stamp/data/repository/stamp_repo.dart';
import '../features/workplace/app/reg_general/view/pages/stamp/data/repository/stamp_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/stamp/view/bloc/stamp_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/test_table/data/datasource/service/test_table_service.dart';
import '../features/workplace/app/reg_general/view/pages/test_table/data/repository/test_table_repo.dart';
import '../features/workplace/app/reg_general/view/pages/test_table/data/repository/test_table_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/test_table/view/bloc/test_table_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/work_requirement/data/datasource/service/work_requirement_service.dart';
import '../features/workplace/app/reg_general/view/pages/work_requirement/data/repository/work_requirement_repo.dart';
import '../features/workplace/app/reg_general/view/pages/work_requirement/data/repository/work_requirement_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/work_requirement/view/bloc/work_requirement_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/idea_registration/data/datasource/service/idea_registration_service.dart';
import '../features/workplace/app/reg_general/view/pages/idea_registration/data/repository/idea_registration_repo.dart';
import '../features/workplace/app/reg_general/view/pages/idea_registration/data/repository/idea_registration_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/idea_registration/view/bloc/idea_registration_bloc.dart';
import '../features/workplace/app/reg_general/view/pages/work_category/data/datasource/service/work_category_service.dart';
import '../features/workplace/app/reg_general/view/pages/work_category/data/repository/work_category_repo.dart';
import '../features/workplace/app/reg_general/view/pages/work_category/data/repository/work_category_repo_impl.dart';
import '../features/workplace/app/reg_general/view/pages/work_category/view/bloc/work_category_bloc.dart';
import '../features/workplace/app/general_form/data/datasource/service/general_form_service.dart';
import '../features/workplace/app/general_form/data/repository/general_form_repo.dart';
import '../features/workplace/app/general_form/data/repository/general_form_repo_impl.dart';
import '../features/workplace/app/general_form/view/bloc/general_form_bloc.dart';
import '../features/workplace/app/borrow_history/data/datasource/service/borrow_history_service.dart';
import '../features/workplace/app/borrow_history/data/repository/borrow_history_repo.dart';
import '../features/workplace/app/borrow_history/data/repository/borrow_history_repo_impl.dart';
import '../features/workplace/app/borrow_history/view/bloc/borrow_history_bloc.dart';
import '../features/workplace/app/borrow_history/view/bloc/borrow_return_qr_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/leave/data/datasource/service/leave_service.dart';
import '../features/workplace/app/reg_work/view/pages/leave/data/repository/leave_repo.dart';
import '../features/workplace/app/reg_work/view/pages/leave/data/repository/leave_repo_impl.dart';
import '../features/workplace/app/reg_work/view/pages/leave/view/bloc/leave_bloc.dart';
import '../features/workplace/app/summary_work/leave/data/datasource/service/summary_leave_service.dart';
import '../features/workplace/app/summary_work/leave/data/repository/summary_leave_repo.dart';
import '../features/workplace/app/summary_work/leave/data/repository/summary_leave_repo_impl.dart';
import '../features/workplace/app/summary_work/leave/view/bloc/summary_leave_bloc.dart';
import '../features/workplace/app/summary_work/in_out/data/datasource/service/summary_in_out_service.dart';
import '../features/workplace/app/summary_work/in_out/data/repository/summary_in_out_repo.dart';
import '../features/workplace/app/summary_work/in_out/data/repository/summary_in_out_repo_impl.dart';
import '../features/workplace/app/summary_work/in_out/view/bloc/summary_in_out_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/overnight/data/datasource/service/overnight_service.dart';
import '../features/workplace/app/reg_work/view/pages/overnight/data/repository/overnight_repo.dart';
import '../features/workplace/app/reg_work/view/pages/overnight/data/repository/overnight_repo_impl.dart';
import '../features/workplace/app/reg_work/view/pages/overnight/view/bloc/overnight_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/overtime/data/datasource/service/overtime_service.dart';
import '../features/workplace/app/reg_work/view/pages/overtime/data/repository/overtime_repo.dart';
import '../features/workplace/app/reg_work/view/pages/overtime/data/repository/overtime_repo_impl.dart';
import '../features/workplace/app/reg_work/view/pages/overtime/view/bloc/overtime_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/personal_summary/data/datasource/service/personal_summary_service.dart';
import '../features/workplace/app/reg_work/view/pages/personal_summary/data/repository/personal_summary_repo.dart';
import '../features/workplace/app/reg_work/view/pages/personal_summary/data/repository/personal_summary_repo_impl.dart';
import '../features/workplace/app/reg_work/view/pages/personal_summary/view/bloc/personal_summary_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/lunch/data/datasource/service/lunch_service.dart';
import '../features/workplace/app/reg_work/view/pages/lunch/data/repository/lunch_repo.dart';
import '../features/workplace/app/reg_work/view/pages/lunch/data/repository/lunch_repo_impl.dart';
import '../features/workplace/app/reg_work/view/pages/lunch/view/bloc/lunch_bloc.dart';
import '../features/workplace/app/project/project_list/app/material_category/data/datasource/service/material_category_service.dart';
import '../features/workplace/app/project/project_list/app/material_category/data/repository/material_category_repo.dart';
import '../features/workplace/app/project/project_list/app/material_category/data/repository/solution_repo.dart';
import '../features/workplace/app/project/project_list/app/material_category/data/repository/solution_repo_impl.dart';
import '../features/workplace/app/project/project_list/app/material_category/data/repository/version_repo.dart';
import '../features/workplace/app/project/project_list/app/material_category/data/repository/version_repo_impl.dart';
import '../features/workplace/app/project/project_list/app/material_category/view/bloc/material_category_bloc.dart';
import '../features/workplace/app/project/project_list/app/material_category/view/bloc/solution_bloc.dart';
import '../features/workplace/app/project/project_list/app/material_category/view/bloc/version_bloc.dart';
import '../features/workplace/app/project/project_list/data/datasource/service/project_list_service.dart';
import '../features/workplace/app/project/project_list/data/repository/project_list_repo.dart';
import '../features/workplace/app/project/project_list/data/repository/project_list_repo_impl.dart';
import '../features/workplace/app/project/project_list/view/bloc/project_list_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/in_out/data/datasource/service/in_out_service.dart';
import '../features/workplace/app/reg_work/view/pages/in_out/data/repository/in_out_repo.dart';
import '../features/workplace/app/reg_work/view/pages/in_out/data/repository/in_out_repo_impl.dart';
import '../features/workplace/app/reg_work/view/pages/in_out/view/bloc/in_out_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/missed/data/datasource/service/missed_service.dart';
import '../features/workplace/app/reg_work/view/pages/missed/data/repository/missed_repo.dart';
import '../features/workplace/app/reg_work/view/pages/missed/data/repository/missed_repo_impl.dart';
import '../features/workplace/app/reg_work/view/pages/missed/view/bloc/missed_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/wfh/data/datasource/service/wfh_service.dart';
import '../features/workplace/app/reg_work/view/pages/wfh/data/repository/wfh_repo.dart';
import '../features/workplace/app/reg_work/view/pages/wfh/data/repository/wfh_repo_impl.dart';
import '../features/workplace/app/reg_work/view/pages/wfh/view/bloc/wfh_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/work_trip/data/datasource/service/work_trip_service.dart';
import '../features/workplace/app/reg_work/view/pages/work_trip/data/repository/work_trip_repo.dart';
import '../features/workplace/app/reg_work/view/pages/work_trip/data/repository/work_trip_repo_impl.dart';
import '../features/workplace/app/reg_work/view/pages/work_trip/view/bloc/work_trip_bloc.dart';
import '../features/workplace/app/reports/data/datasource/service/report_service.dart';
import '../features/workplace/app/reports/data/repository/report_repo.dart';
import '../features/workplace/app/reports/data/repository/report_repo_impl.dart';
import '../features/workplace/app/reports/view/ad/view/bloc/ad_bloc.dart';
import '../features/workplace/app/reports/view/agv/view/bloc/agv_bloc.dart';
import '../features/workplace/app/reports/view/hr/view/bloc/hr_bloc.dart';
import '../features/workplace/app/reports/view/accountant/view/bloc/accountant_bloc.dart';
import '../features/workplace/app/reports/view/marketing/view/bloc/marketing_bloc.dart';
import '../features/workplace/app/reports/view/sale/view/bloc/sale_bloc.dart';
import '../features/workplace/app/reports/view/tech/view/bloc/tech_bloc.dart';
import '../features/chatbot/data/datasource/service/rio_chat_service.dart';
import '../features/chatbot/data/repository/rio_chat_repo.dart';
import '../features/chatbot/data/repository/rio_chat_repo_impl.dart';
import '../features/chatbot/view/bloc/rio_chat_bloc.dart';
import '../features/workplace/app/signature/data/datasource/service/signature_service.dart';
import '../features/workplace/app/signature/data/repository/signature_repo.dart';
import '../features/workplace/app/signature/data/repository/signature_repo_impl.dart';
import '../features/workplace/app/signature/view/bloc/my_signature_bloc.dart';
import '../features/workplace/app/summary_work/wfh/data/datasource/service/summary_wfh_service.dart';
import '../features/workplace/app/summary_work/wfh/data/repository/summary_wfh_repo.dart';
import '../features/workplace/app/summary_work/wfh/data/repository/summary_wfh_repo_impl.dart';
import '../features/workplace/app/summary_work/wfh/view/bloc/summary_wfh_bloc.dart';
import '../features/workplace/app/summary_work/missed/data/datasource/service/summary_missed_service.dart';
import '../features/workplace/app/summary_work/missed/data/repository/summary_missed_repo.dart';
import '../features/workplace/app/summary_work/missed/data/repository/summary_missed_repo_impl.dart';
import '../features/workplace/app/summary_work/missed/view/bloc/summary_missed_bloc.dart';
import '../features/workplace/app/summary_work/overnight/data/datasource/service/summary_overnight_service.dart';
import '../features/workplace/app/summary_work/overnight/data/repository/summary_overnight_repo.dart';
import '../features/workplace/app/summary_work/overnight/data/repository/summary_overnight_repo_impl.dart';
import '../features/workplace/app/summary_work/overnight/view/bloc/summary_overnight_bloc.dart';
import '../features/workplace/app/summary_work/overtime/data/datasource/service/summary_overtime_service.dart';
import '../features/workplace/app/summary_work/overtime/data/repository/summary_overtime_repo.dart';
import '../features/workplace/app/summary_work/overtime/data/repository/summary_overtime_repo_impl.dart';
import '../features/workplace/app/summary_work/overtime/view/bloc/summary_overtime_bloc.dart';
import '../features/workplace/app/crm/summary_customer/data/datasource/service/summary_customer_service.dart';
import '../features/workplace/app/crm/summary_customer/data/repository/summary_customer_repo.dart';
import '../features/workplace/app/crm/summary_customer/data/repository/summary_customer_repo_impl.dart';
import '../features/workplace/app/crm/summary_customer/view/bloc/summary_customer_bloc.dart';
import '../features/workplace/app/crm/lead_marketing/data/datasource/service/lead_marketing_service.dart';
import '../features/workplace/app/crm/lead_marketing/data/repo/lead_marketing_repo.dart';
import '../features/workplace/app/crm/lead_marketing/data/repo/lead_marketing_repo_impl.dart';
import '../features/workplace/app/crm/lead_marketing/view/bloc/lead_marketing_bloc.dart';
import '../features/workplace/app/crm/lead_sale/data/datasource/service/lead_sale_service.dart';
import '../features/workplace/app/crm/lead_sale/data/repo/lead_sale_repo.dart';
import '../features/workplace/app/crm/lead_sale/data/repo/lead_sale_repo_impl.dart';
import '../features/workplace/app/crm/lead_sale/view/bloc/lead_sale_bloc.dart';
import '../features/workplace/app/crm/lead_source/data/datasource/service/lead_source_service.dart';
import '../features/workplace/app/crm/lead_source/data/repo/lead_source_repo.dart';
import '../features/workplace/app/crm/lead_source/data/repo/lead_source_repo_impl.dart';
import '../features/workplace/app/crm/lead_source/view/bloc/lead_source_bloc.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/history_import_export/data/datasource/service/history_import_export_service.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/history_import_export/data/repository/history_import_export_repo.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/history_import_export/data/repository/history_import_export_repo_impl.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/history_import_export/view/bloc/history_import_export_bloc.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/inventory_check/data/datasource/service/inventory_check_service.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/inventory_check/data/repository/inventory_check_repo.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/inventory_check/data/repository/inventory_check_repo_impl.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/datasource/service/inventory_check_service.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/repository/inventory_check_repo.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/data/repository/inventory_check_repo_impl.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/inventory_check/view/bloc/inventory_check_bloc.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_return_approval/data/datasource/service/product_return_approval_service.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_return_approval/data/repository/product_return_approval_repo.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_return_approval/data/repository/product_return_approval_repo_impl.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_return_approval/view/bloc/product_return_approval_bloc.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/datasource/service/product_lookup_service.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/repository/product_lookup_repo.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/data/repository/product_lookup_repo_impl.dart';
import '../features/workplace/app/warehouse/pages/warehouse_demo/view/pages/product_lookup/view/bloc/product_lookup_bloc.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/datasource/service/product_lookup_service.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/repository/product_lookup_repo.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/data/repository/product_lookup_repo_impl.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/product_lookup/view/bloc/product_lookup_bloc.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/data/datasource/service/sale_gdn_service.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/data/repository/sale_gdn_repo.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/data/repository/sale_gdn_repo_impl.dart';
import '../features/workplace/app/warehouse/pages/warehouse_sale/view/pages/sale_gdn/view/bloc/sale_gdn_bloc.dart';
import '../features/workplace/app/week_plan/data/datasource/service/week_plan_service.dart';
import '../features/workplace/app/week_plan/data/repository/week_plan_repo.dart';
import '../features/workplace/app/week_plan/data/repository/week_plan_repo_impl.dart';
import '../features/workplace/app/week_plan/view/bloc/week_plan_approval_bloc.dart';
import '../features/workplace/app/week_plan/view/bloc/week_plan_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/salary/data/datasource/service/salary_service.dart';
import '../features/workplace/app/reg_work/view/pages/salary/data/datasource/service/salary_pin_service.dart';
import '../features/workplace/app/reg_work/view/pages/salary/data/repository/salary_repo.dart';
import '../features/workplace/app/reg_work/view/pages/salary/data/repository/salary_repo_impl.dart';
import '../features/workplace/app/reg_work/view/pages/salary/data/repository/salary_pin_repo.dart';
import '../features/workplace/app/reg_work/view/pages/salary/data/repository/salary_pin_repo_impl.dart';
import '../features/workplace/app/reg_work/view/pages/salary/view/bloc/salary_bloc.dart';
import '../features/workplace/app/reg_work/view/pages/salary/view/bloc/timekeeping_bloc.dart';
import '../features/workplace/view/bloc/workspace_bloc.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  // ===== COMMON =====
  getIt.registerLazySingleton<LocalStorage>(() => LocalStorageImpl());

  getIt.registerLazySingleton<LogUtils>(() => LogUtils());

  getIt.registerLazySingleton<SnackBarHelper>(() => SnackBarHelper());

  /// ===== NETWORK =====
  getIt.registerLazySingleton<Dio>(() {
    final baseUrl = AppConfig.baseUrl;

    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: Duration(seconds: ApiConfig.connectTimeout),
        receiveTimeout: Duration(seconds: ApiConfig.receiveTimeout),
        receiveDataWhenStatusError: true,
        headers: const {
          'accept': 'application/json',
          'content-Type': 'Application/json',
        },
      ),
    );
    if (AppConfig.enableDioLog) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: false,
          responseHeader: false,
          requestBody: false,
          responseBody: false,
          request: false,
          logPrint: printDebug,
        ),
      );
    }
    dio.interceptors.add(DioInterceptor());
    return dio;
  });

  /// ===== SERVICES =====
  getIt.registerLazySingleton<AuthService>(() => AuthService(getIt<Dio>()));

  getIt.registerLazySingleton<ReportService>(() => ReportService(getIt<Dio>()));

  getIt.registerLazySingleton<MeetingRoomService>(
    () => MeetingRoomService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<BookingVehicleService>(
    () => BookingVehicleService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<BookingGuestHouseService>(
    () => BookingGuestHouseService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<RentalVehicleService>(
    () => RentalVehicleService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<ApproveBookingGuestHouseService>(
    () => ApproveBookingGuestHouseService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<ApproveBookingPaymentService>(
    () => ApproveBookingPaymentService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<ApprovePurchasingService>(
    () => ApprovePurchasingService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<LunchService>(() => LunchService(getIt<Dio>()));

  getIt.registerLazySingleton<ProjectListService>(
    () => ProjectListService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<MaterialCategoryService>(
    () => MaterialCategoryService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<InOutService>(() => InOutService(getIt<Dio>()));

  getIt.registerLazySingleton<WfhService>(() => WfhService(getIt<Dio>()));

  getIt.registerLazySingleton<MissedService>(() => MissedService(getIt<Dio>()));

  getIt.registerLazySingleton<LeaveService>(() => LeaveService(getIt<Dio>()));

  getIt.registerLazySingleton<OvertimeService>(
    () => OvertimeService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<PersonalSummaryService>(
    () => PersonalSummaryService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<WorkTripService>(
    () => WorkTripService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<OverNightService>(
    () => OverNightService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<WorkCategoryService>(
    () => WorkCategoryService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<PersonalAssetService>(
    () => PersonalAssetService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<MoreService>(() => MoreService(getIt<Dio>()));

  getIt.registerLazySingleton<StationeryService>(
    () => StationeryService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<StampService>(() => StampService(getIt<Dio>()));

  getIt.registerLazySingleton<WorkRequirementService>(
    () => WorkRequirementService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<IdeaRegistrationService>(
    () => IdeaRegistrationService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<ContractRegistrationService>(
    () => ContractRegistrationService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<WeekPlanService>(
    () => WeekPlanService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<SalaryService>(() => SalaryService(getIt<Dio>()));

  getIt.registerLazySingleton<PollService>(() => PollService(getIt<Dio>()));

  getIt.registerLazySingleton<GeneralFormService>(
    () => GeneralFormService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<NewsfeedService>(
    () => NewsfeedService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<NotificationInboxService>(
    () => NotificationInboxService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<AppVersionService>(
    () => AppVersionService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<ApproveTimeSheetService>(
    () => ApproveTimeSheetService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<ContactService>(
    () => ContactService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<CelebrationService>(
    () => CelebrationService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<BusinessCardService>(
    () => BusinessCardService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<ContactSaveService>(
      () => ContactSaveService(),
  );

  getIt.registerLazySingleton<SaleGdnService>(
    () => SaleGdnService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<HistoryImportExportService>(
    () => HistoryImportExportService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<InventoryCheckService>(
    () => InventoryCheckService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<InventoryCheckSaleService>(
    () => InventoryCheckSaleService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<ProductReturnApprovalService>(
    () => ProductReturnApprovalService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<ProductLookupService>(
    () => ProductLookupService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<ProductLookupSaleService>(
    () => ProductLookupSaleService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<BorrowHistoryService>(
    () => BorrowHistoryService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<SignatureService>(
    () => SignatureService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<SummaryLeaveService>(
    () => SummaryLeaveService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<SummaryInOutService>(
    () => SummaryInOutService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<SummaryWfhService>(
    () => SummaryWfhService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<SummaryMissedService>(
    () => SummaryMissedService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<SummaryOvernightService>(
    () => SummaryOvernightService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<SummaryOvertimeService>(
    () => SummaryOvertimeService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<SummaryCustomerService>(
    () => SummaryCustomerService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<LeadMarketingService>(
    () => LeadMarketingService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<LeadSaleService>(
    () => LeadSaleService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<LeadSourceService>(
    () => LeadSourceService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<CrmDashboardService>(
        () => CrmDashboardService(getIt<Dio>()),
  );
  getIt.registerLazySingleton<TestTableService>(
    () => TestTableService(getIt<Dio>()),
  );

  // Chatbot - Rio Chat
  getIt.registerLazySingleton<RioChatService>(
    () => RioChatService(getIt<Dio>()),
  );


  /// ===== REPOSITORY =====
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(
      getIt<AuthService>(),
      getIt<MoreRepo>(),
      getIt<LocalStorage>(),
    ),
  );

  getIt.registerLazySingleton<ReportRepo>(
    () => ReportRepoImpl(getIt<ReportService>()),
  );

  getIt.registerLazySingleton<MeetingRoomRepo>(
    () => MeetingRoomRepoImpl(getIt<MeetingRoomService>()),
  );

  getIt.registerLazySingleton<BookingVehicleRepo>(
    () => BookingVehicleRepoImpl(getIt<BookingVehicleService>()),
  );

  getIt.registerLazySingleton<BookingGuestHouseRepo>(
    () => BookingGuestHouseRepoImpl(getIt<BookingGuestHouseService>()),
  );

  getIt.registerLazySingleton<RentalVehicleRepo>(
    () => RentalVehicleRepoImpl(getIt<RentalVehicleService>()),
  );

  getIt.registerLazySingleton<ApproveBookingGuestHouseRepo>(
    () => ApproveBookingGuestHouseRepoImpl(getIt<ApproveBookingGuestHouseService>()),
  );

  getIt.registerLazySingleton<ApproveBookingPaymentRepo>(
    () => ApproveBookingPaymentRepoImpl(getIt<ApproveBookingPaymentService>()),
  );

  getIt.registerLazySingleton<ApprovePurchasingRepo>(
    () => ApprovePurchasingRepoImpl(getIt<ApprovePurchasingService>()),
  );

  getIt.registerLazySingleton<LunchRepo>(
    () => LunchRepoImpl(getIt<LunchService>()),
  );

  getIt.registerLazySingleton<ProjectListRepo>(
    () => ProjectListRepoImpl(getIt<ProjectListService>()),
  );

  getIt.registerLazySingleton<MaterialCategoryRepo>(
    () => MaterialCategoryRepoImpl(getIt<MaterialCategoryService>()),
  );

  getIt.registerLazySingleton<SolutionRepo>(
    () => SolutionRepoImpl(getIt<MaterialCategoryService>()),
  );

  getIt.registerLazySingleton<VersionRepo>(
    () => VersionRepoImpl(getIt<MaterialCategoryService>()),
  );

  getIt.registerLazySingleton<InOutRepo>(
    () => InOutRepoImpl(getIt<InOutService>()),
  );

  getIt.registerLazySingleton<WfhRepo>(() => WfhRepoImpl(getIt<WfhService>()));

  getIt.registerLazySingleton<MissedRepo>(
    () => MissedRepoImpl(getIt<MissedService>()),
  );

  getIt.registerLazySingleton<LeaveRepo>(
    () => LeaveRepoImpl(getIt<LeaveService>()),
  );

  getIt.registerLazySingleton<OvertimeRepo>(
    () => OvertimeRepoImpl(getIt<OvertimeService>()),
  );

  getIt.registerLazySingleton<PersonalSummaryRepo>(
    () => PersonalSummaryRepoImpl(getIt<PersonalSummaryService>()),
  );

  getIt.registerLazySingleton<WorkTripRepo>(
    () => WorkTripRepoImpl(getIt<WorkTripService>()),
  );

  getIt.registerLazySingleton<OvernightRepo>(
    () => OvernightRepoImpl(getIt<OverNightService>()),
  );

  getIt.registerLazySingleton<WorkCategoryRepo>(
    () => WorkCategoryRepoImpl(getIt<WorkCategoryService>()),
  );

  getIt.registerLazySingleton<PersonalAssetRepo>(
    () => PersonalAssetRepoImpl(getIt<PersonalAssetService>()),
  );

  getIt.registerLazySingleton<MoreRepo>(
    () => MoreRepoImpl(getIt<MoreService>()),
  );

  getIt.registerLazySingleton<StationeryRepo>(
    () => StationeryRepoImpl(getIt<StationeryService>()),
  );

  getIt.registerLazySingleton<StampRepo>(
    () => StampRepoImpl(getIt<StampService>()),
  );

  getIt.registerLazySingleton<WorkRequirementRepo>(
    () => WorkRequirementRepoImpl(getIt<WorkRequirementService>()),
  );

  getIt.registerLazySingleton<IdeaRegistrationRepo>(
    () => IdeaRegistrationRepoImpl(getIt<IdeaRegistrationService>()),
  );

  getIt.registerLazySingleton<ContractRegistrationRepo>(
    () => ContractRegistrationRepoImpl(getIt<ContractRegistrationService>()),
  );

  getIt.registerLazySingleton<WeekPlanRepo>(
    () => WeekPlanRepoImpl(getIt<WeekPlanService>()),
  );

  getIt.registerLazySingleton<SalaryRepo>(
    () => SalaryRepoImpl(getIt<SalaryService>()),
  );

  getIt.registerLazySingleton<PollRepo>(
    () => PollRepoImpl(getIt<PollService>()),
  );

  getIt.registerLazySingleton<GeneralFormRepo>(
    () => GeneralFormRepoImpl(getIt<GeneralFormService>()),
  );

  getIt.registerLazySingleton<NewsfeedRepo>(
    () => NewsfeedRepoImpl(getIt<NewsfeedService>()),
  );

  getIt.registerLazySingleton<NotificationInboxRepo>(
    () => NotificationInboxRepoImpl(
      getIt<NotificationInboxService>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerLazySingleton<AppVersionRepo>(
    () => AppVersionRepoImpl(getIt<AppVersionService>()),
  );

  getIt.registerLazySingleton<SaleGdnRepo>(
    () => SaleGdnRepoImpl(getIt<SaleGdnService>()),
  );

  getIt.registerLazySingleton<HistoryImportExportRepo>(
    () => HistoryImportExportRepoImpl(getIt<HistoryImportExportService>()),
  );

  getIt.registerLazySingleton<InventoryCheckRepo>(
    () => InventoryCheckRepoImpl(getIt<InventoryCheckService>()),
  );

  getIt.registerLazySingleton<InventoryCheckSaleRepo>(
    () => InventoryCheckSaleRepoImpl(getIt<InventoryCheckSaleService>()),
  );

  getIt.registerLazySingleton<ProductReturnApprovalRepo>(
    () => ProductReturnApprovalRepoImpl(getIt<ProductReturnApprovalService>()),
  );

  getIt.registerLazySingleton<ProductLookupRepo>(
    () => ProductLookupRepoImpl(getIt<ProductLookupService>()),
  );

  getIt.registerLazySingleton<ProductLookupSaleRepo>(
    () => ProductLookupSaleRepoImpl(getIt<ProductLookupSaleService>()),
  );

  getIt.registerLazySingleton<BorrowHistoryRepo>(
    () => BorrowHistoryRepoImpl(getIt<BorrowHistoryService>()),
  );

  getIt.registerLazySingleton<SignatureRepo>(
    () => SignatureRepoImpl(getIt<SignatureService>()),
  );

  getIt.registerLazySingleton<SummaryLeaveRepo>(
    () => SummaryLeaveRepoImpl(getIt<SummaryLeaveService>()),
  );

  getIt.registerLazySingleton<SummaryInOutRepo>(
    () => SummaryInOutRepoImpl(getIt<SummaryInOutService>()),
  );

  getIt.registerLazySingleton<SummaryWfhRepo>(
    () => SummaryWfhRepoImpl(getIt<SummaryWfhService>()),
  );

  getIt.registerLazySingleton<SummaryMissedRepo>(
    () => SummaryMissedRepoImpl(getIt<SummaryMissedService>()),
  );

  getIt.registerLazySingleton<SummaryOvernightRepo>(
    () => SummaryOvernightRepoImpl(getIt<SummaryOvernightService>()),
  );

  getIt.registerLazySingleton<SummaryOvertimeRepo>(
    () => SummaryOvertimeRepoImpl(getIt<SummaryOvertimeService>()),
  );

  getIt.registerLazySingleton<SummaryCustomerRepo>(
    () => SummaryCustomerRepoImpl(getIt<SummaryCustomerService>()),
  );

  getIt.registerLazySingleton<LeadMarketingRepo>(
    () => LeadMarketingRepoImpl(getIt<LeadMarketingService>()),
  );

  getIt.registerLazySingleton<LeadSaleRepo>(
    () => LeadSaleRepoImpl(getIt<LeadSaleService>()),
  );

  getIt.registerLazySingleton<LeadSourceRepo>(
    () => LeadSourceRepoImpl(getIt<LeadSourceService>()),
  );

  getIt.registerLazySingleton<CrmDashboardRepo>(
        () => CrmDashboardRepoImpl(getIt<CrmDashboardService>()),
  );

  getIt.registerLazySingleton<TestTableRepo>(
    () => TestTableRepoImpl(getIt<TestTableService>()),
  );

  getIt.registerLazySingleton<RioChatRepo>(
    () => RioChatRepoImpl(getIt<RioChatService>()),
  );

  getIt.registerLazySingleton<ApproveTimesheetRepo>(
    () => ApproveTimesheetRepoImpl(getIt<ApproveTimeSheetService>()),
  );

  /// ===== BLOCS =====
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(getIt<AuthRepo>(), getIt<LogUtils>()),
  );
  getIt.registerFactory<TechBloc>(
    () => TechBloc(
      getIt<ReportRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
      getIt<OvertimeRepo>(),
    ),
  );
  getIt.registerFactory<WorkspaceBloc>(
    () => WorkspaceBloc(
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );
  getIt.registerFactory<HrBloc>(
    () => HrBloc(getIt<ReportRepo>(), getIt<AuthRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<MarketingBloc>(
    () => MarketingBloc(
      getIt<ReportRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );
  getIt.registerFactory<AgvBloc>(
    () => AgvBloc(getIt<ReportRepo>(), getIt<AuthRepo>(), getIt<LogUtils>()),
  );
  getIt.registerFactory<AdBloc>(
    () => AdBloc(getIt<ReportRepo>(), getIt<AuthRepo>(), getIt<LogUtils>()),
  );
  getIt.registerFactory<SaleBloc>(
    () => SaleBloc(getIt<ReportRepo>(), getIt<AuthRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<MeetingRoomBloc>(
    () => MeetingRoomBloc(
      getIt<MeetingRoomRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<BookingVehicleBloc>(
    () => BookingVehicleBloc(
      getIt<BookingVehicleRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

getIt.registerLazySingleton<BookingGuestHouseBloc>(
  () => BookingGuestHouseBloc(
    getIt<BookingGuestHouseRepo>(),
    getIt<LogUtils>(),
  ),
);

  getIt.registerFactory<RentalVehicleBloc>(
    () => RentalVehicleBloc(
      getIt<RentalVehicleRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

getIt.registerLazySingleton<ApproveBookingGuestHouseBloc>(
  () => ApproveBookingGuestHouseBloc(
    getIt<ApproveBookingGuestHouseRepo>(),
    getIt<LogUtils>(),
  ),
);

  getIt.registerFactory<LunchBloc>(
    () => LunchBloc(getIt<LunchRepo>(), getIt<AuthRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<ProjectListBloc>(
    () => ProjectListBloc(getIt<ProjectListRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<MaterialCategoryBloc>(
    () => MaterialCategoryBloc(getIt<MaterialCategoryRepo>()),
  );

  getIt.registerFactory<SolutionBloc>(
    () => SolutionBloc(getIt<SolutionRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<VersionBloc>(
    () => VersionBloc(getIt<VersionRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<InOutBloc>(
    () => InOutBloc(getIt<InOutRepo>(), getIt<AuthRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<WfhBloc>(
    () => WfhBloc(getIt<WfhRepo>(), getIt<AuthRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<MissedBloc>(
    () => MissedBloc(getIt<MissedRepo>(), getIt<AuthRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<LeaveBloc>(
    () => LeaveBloc(getIt<LeaveRepo>(), getIt<AuthRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<OvertimeBloc>(
    () => OvertimeBloc(
      getIt<OvertimeRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<PersonalSummaryBloc>(
    () => PersonalSummaryBloc(
      getIt<PersonalSummaryRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<WorkTripBloc>(
    () => WorkTripBloc(
      getIt<WorkTripRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<OvernightBloc>(
    () => OvernightBloc(
      getIt<OvernightRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<WorkCategoryBloc>(
    () => WorkCategoryBloc(
      getIt<WorkCategoryRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<PersonalAssetBloc>(
    () => PersonalAssetBloc(
      getIt<PersonalAssetRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<NotificationBloc>(
    () => NotificationBloc(
      getIt<MoreRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<StationeryBloc>(
    () => StationeryBloc(
      getIt<StationeryRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<WorkRequirementBloc>(
    () => WorkRequirementBloc(
      getIt<WorkRequirementRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<IdeaRegistrationBloc>(
    () => IdeaRegistrationBloc(
      getIt<IdeaRegistrationRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<ContractRegistrationBloc>(
    () => ContractRegistrationBloc(
      getIt<ContractRegistrationRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<StampBloc>(
    () => StampBloc(getIt<StampRepo>(), getIt<AuthRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<WeekPlanBloc>(
    () => WeekPlanBloc(
      getIt<WeekPlanRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
      getIt<LocalStorage>(),
    ),
  );

  getIt.registerFactory<WeekPlanApprovalBloc>(
    () => WeekPlanApprovalBloc(getIt<WeekPlanRepo>(), getIt<LogUtils>()),
  );

  getIt.registerLazySingleton<SalaryPinService>(
    () => SalaryPinService(getIt<Dio>()),
  );

  getIt.registerLazySingleton<SalaryPinRepo>(
    () => SalaryPinRepoImpl(getIt<SalaryPinService>()),
  );

  getIt.registerFactory<SalaryBloc>(
    () => SalaryBloc(
      getIt<SalaryRepo>(),
      getIt<SalaryPinRepo>(),
      getIt<AuthRepo>(),
      getIt<OvertimeRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<TimekeepingBloc>(
    () => TimekeepingBloc(
      getIt<SalaryRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<PollBloc>(
    () => PollBloc(getIt<PollRepo>(), getIt<LogUtils>()),
  );
  getIt.registerFactory<NewsfeedBloc>(
    () => NewsfeedBloc(getIt<NewsfeedRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<NotificationInboxBloc>(
    () => NotificationInboxBloc(getIt<NotificationInboxRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<AppVersionBloc>(
    () => AppVersionBloc(getIt<AppVersionRepo>(), getIt<LogUtils>()),
  );

  getIt.registerLazySingleton<ContactRepo>(
    () => ContactRepoImpl(getIt<ContactService>()),
  );

  getIt.registerLazySingleton<BusinessCardRepo>(
    () => BusinessCardRepoImpl(
      getIt<BusinessCardService>(),
      getIt<ContactSaveService>(),
    ),
  );

  getIt.registerFactory<ContactBloc>(
    () => ContactBloc(getIt<ContactRepo>(), getIt<BusinessCardRepo>()),
  );

  getIt.registerFactory<BusinessCardBloc>(
    () => BusinessCardBloc(getIt<LogUtils>(), getIt<BusinessCardRepo>()),
  );
  getIt.registerLazySingleton<CelebrationRepo>(
    () => CelebrationRepoImpl(getIt<CelebrationService>()),
  );

  getIt.registerFactory<CelebrationBloc>(
    () => CelebrationBloc(getIt<CelebrationRepo>()),
  );

  getIt.registerFactory<AccountantBloc>(
    () => AccountantBloc(
      getIt<ReportRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<ApproveTimesheetBloc>(
    () => ApproveTimesheetBloc(
      getIt<ApproveTimesheetRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<ApproveBookingPaymentBloc>(
    () => ApproveBookingPaymentBloc(
      getIt<ApproveBookingPaymentRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<ApprovePurchasingBloc>(
    () => ApprovePurchasingBloc(
      getIt<ApprovePurchasingRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<PersonalApproveMenuBloc>(
    () => PersonalApproveMenuBloc(getIt<ApproveTimesheetRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<GeneralFormBloc>(
    () => GeneralFormBloc(getIt<GeneralFormRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<SaleGdnBloc>(
    () =>
        SaleGdnBloc(getIt<SaleGdnRepo>(), getIt<AuthRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<HistoryImportExportBloc>(
    () => HistoryImportExportBloc(
      getIt<HistoryImportExportRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<InventoryCheckBloc>(
    () => InventoryCheckBloc(
      getIt<InventoryCheckRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<InventoryCheckSaleBloc>(
    () => InventoryCheckSaleBloc(
      getIt<InventoryCheckSaleRepo>(),
      getIt<ProductLookupSaleRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<ProductReturnApprovalBloc>(
    () => ProductReturnApprovalBloc(
      getIt<ProductReturnApprovalRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerLazySingleton<ProductLookupBloc>(
    () => ProductLookupBloc(
      getIt<ProductLookupRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerLazySingleton<ProductLookupSaleBloc>(
    () => ProductLookupSaleBloc(
      getIt<ProductLookupSaleRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<BorrowHistoryBloc>(
    () => BorrowHistoryBloc(
      getIt<BorrowHistoryRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<BorrowReturnQrBloc>(
    () => BorrowReturnQrBloc(
      getIt<BorrowHistoryRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<MySignatureBloc>(
    () => MySignatureBloc(getIt<SignatureRepo>(), getIt<LogUtils>()),
  );

  getIt.registerFactory<SummaryLeaveBloc>(
    () => SummaryLeaveBloc(
      getIt<SummaryLeaveRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<SummaryInOutBloc>(
    () => SummaryInOutBloc(
      getIt<SummaryInOutRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<SummaryWfhBloc>(
    () => SummaryWfhBloc(
      getIt<SummaryWfhRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<SummaryMissedBloc>(
    () => SummaryMissedBloc(
      getIt<SummaryMissedRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<SummaryOvernightBloc>(
    () => SummaryOvernightBloc(
      getIt<SummaryOvernightRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<SummaryOvertimeBloc>(
    () => SummaryOvertimeBloc(
      getIt<SummaryOvertimeRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<SummaryCustomerBloc>(
    () => SummaryCustomerBloc(
      getIt<SummaryCustomerRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerLazySingleton<LeadMarketingBloc>(
    () => LeadMarketingBloc(
      getIt<LeadMarketingRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerLazySingleton<LeadSaleBloc>(
    () => LeadSaleBloc(
      getIt<LeadSaleRepo>(),
      getIt<AuthRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerLazySingleton<LeadSourceBloc>(
    () => LeadSourceBloc(
      getIt<LeadSourceRepo>(),
      getIt<LogUtils>(),
    ),
  );

  getIt.registerFactory<CrmDashboardBloc>(
    () => CrmDashboardBloc(
      getIt<CrmDashboardRepo>(),
    ),
  );

  getIt.registerFactory<TestTableBloc>(
    () => TestTableBloc(
      getIt<LogUtils>(),
      getIt<TestTableRepo>(),
      getIt<AuthRepo>(),
    ),
  );

  getIt.registerFactory<RioChatBloc>(
    () => RioChatBloc(
      getIt<RioChatRepo>(),
      getIt<LogUtils>(),
      getIt<LocalStorage>(),
    ),
  );
}
