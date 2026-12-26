prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>24252232064265308981
,p_default_application_id=>158606
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PRINTSHOP2026'
);
end;
/
 
prompt APPLICATION 158606 - Smart Print Shop
--
-- Application Export:
--   Application:     158606
--   Name:            Smart Print Shop
--   Date and Time:   07:43 Saturday December 26, 2026
--   Exported By:     owner@example.com
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     13
--       Items:                   31
--       Validations:              3
--       Processes:               14
--       Regions:                 41
--       Buttons:                  8
--       Dynamic Actions:          2
--     Shared Components:
--       Logic:
--         Items:                  2
--         Processes:              1
--         Build Options:          1
--       Navigation:
--         Lists:                  2
--         Breadcrumbs:            1
--           Entries:              9
--       Security:
--         Authentication:         2
--         Authorization:          3
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   1
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_PRINTSHOP2026')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Smart Print Shop')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'SMART-PRINT-SHOP')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'CBB5407A571447A64F0656B3B39352369A7BD0CA3ADE57B68F66CCCF57715C32'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(27124492602421398251)
,p_application_tab_set=>0
,p_logo_type=>'T'
,p_logo_text=>'Smart Print Shop'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'Smart Print Shop'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261225180701Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461389211914
,p_version_scn=>'15874819056241'
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(24286229679114857096)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(24286230476256857101)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286224350124857084)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286224696881857085)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286224989828857086)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286225288483857087)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286225587945857088)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286225889447857088)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286226144862857089)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286226443569857090)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286226776439857090)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286227021016857091)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286227396815857091)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286227696678857092)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286227973920857092)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24286228216877857093)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(24286230476256857101)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:SbO013w0WLyOVlHQVC_CeAVfpEbtvv9Qs31Et1rAxK4'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261224172034Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26962949502809799238)
,p_list_item_display_sequence=>5
,p_list_item_link_text=>'Admin'
,p_static_id=>'admin'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-gear'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261224162519Z')
,p_updated_on=>wwv_flow_imp.dz('20261224162519Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24286243528668857128)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261224163533Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26963401454261817042)
,p_list_item_display_sequence=>7
,p_list_item_link_text=>'Expenses'
,p_static_id=>'expenses'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-money'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(26962949502809799238)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261224162817Z')
,p_updated_on=>wwv_flow_imp.dz('20261224163616Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24286244108877857129)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(24286243528668857128)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26963274334649185138)
,p_list_item_display_sequence=>6
,p_list_item_link_text=>'Manage Rates'
,p_static_id=>'manage-rates'
,p_list_item_link_target=>'f?p=&APP_ID.:5:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-inr'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(26962949502809799238)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261224162724Z')
,p_updated_on=>wwv_flow_imp.dz('20261224162724Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26963808845020845631)
,p_list_item_display_sequence=>9
,p_list_item_link_text=>'Paper Stock'
,p_static_id=>'paper-stock'
,p_list_item_link_target=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-files-o'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(26962949502809799238)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261224163303Z')
,p_updated_on=>wwv_flow_imp.dz('20261224163303Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24286244651624857129)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(24286243528668857128)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(24286229679114857096)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:tZ8Ogh5FfRvm0tfVCMgEAGeFg66gGCO92qoQmvANhpE'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174028Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25730597383217433558)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Check Status'
,p_static_id=>'check-status'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'4'
,p_created_on=>wwv_flow_imp.dz('20261219193518Z')
,p_updated_on=>wwv_flow_imp.dz('20261219193518Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24286240985114857122)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26763674186838548079)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Our Services'
,p_static_id=>'our-services'
,p_list_item_link_target=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'7'
,p_created_on=>wwv_flow_imp.dz('20261223173007Z')
,p_updated_on=>wwv_flow_imp.dz('20261223173007Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(27118740743278890138)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Register'
,p_static_id=>'register'
,p_list_item_link_target=>'f?p=&APP_ID.:20:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'20'
,p_created_on=>wwv_flow_imp.dz('20261225174028Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174028Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26972003259978697941)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Shop Settings'
,p_static_id=>'shop-settings'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'11'
,p_created_on=>wwv_flow_imp.dz('20261224175253Z')
,p_updated_on=>wwv_flow_imp.dz('20261224175253Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24286362219295865167)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Upload'
,p_static_id=>'upload'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-calendar-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'2'
,p_created_on=>wwv_flow_imp.dz('20261214212034Z')
,p_updated_on=>wwv_flow_imp.dz('20261214212034Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800000B22494441547801EC9C5DA81D5715C7F7B9524B0B91D25B3FD02AC1E26D35D8870A410C68822D222A82A2E04BF4417C14F159E92DF559C417417CD0BC08152B7E';
wwv_flow_imp.g_varchar2_table(2) := '143F5A49AAC487A23E285153A8148D52AB37482E24246D73BA7FBBB36EE74E66E6CE99BD67E6CC5E2B649D3DB33FD7FEAFDFD97B9F7B3E369CFD33052214308022C4B3A6CE1940464194020650947CD6D8003206A2143080A2E4B3C606903110A5406F80';
wwv_flow_imp.g_varchar2_table(3) := 'A246B5C6D92860006513CA692662004DA37B36A31A40D984729A891840D3E89ECDA8065036A19C662206D034BA6733EAF8001D20DDF61327B7CAF6F013273FAADDCA7A1C20DFE8C59303B4FDF8E78E6FFFF2E4F6438F7FF6B4B7E562B9385FB6EBCBC54F';
wwv_flow_imp.g_varchar2_table(4) := 'B55B590F3442AF605EBBD189A90C38094040E385780518B73CBDD8583CE8FD3AEECDFE775000BD8279EDBC8ECB00937F1276689ABCCAA80009380B3F713F1303C68B90E27F80C93F0905A6147D76ED6314807886303903A76B58FAD70326B446F3FEBD74';
wwv_flow_imp.g_varchar2_table(5) := '6F3938404C84497577C96AA65000CDD13E455F6D7D0C06D0DE76E597D63607AC6C380580C8AF46A789C550A30C02100EA7DFAE869220FB7E8F130B6232C44C930384A3383C84B3D6677F058809B1E9DF437DCBE400794779495E3F9AE54EAAC010B1490A';
wwv_flow_imp.g_varchar2_table(6) := '507168B397E79362D23A78F8A36D6B8D150B9301043C1CDA561CDFAA8FAC00312256A9864D06108EA572CAFA19568194B14A02504AA28795CE7A1705521DA893009492689960C2D4BAAA5120D5813A1A205B7D6AA2338FACE32956A16880E6A1957959A7';
wwv_flow_imp.g_varchar2_table(7) := '408A55281A20DBBEEA42339BBCE83FB944019462099C8DD4993A1A1BC32880DCF5EBD104671A97F94C2B32867100CD4726F3B441017F04F9404351A7EC2880FCE059BFEFD549C1F9578ADA457A03C43705E6AF9DCD00056262D91B20063633050C206320';
wwv_flow_imp.g_varchar2_table(8) := '4A81DE00BDC6B9ADA891AD71160AF406288BD9DB248202318B81011424B487BE0A18407D956B6BA7A8CC006A09F6EECE6587B554515F640035200038BB17AFB8601EA4866AEAB30DA01A04049ED7DFFE0687194435221559065021842465788EBEFB98C3';
wwv_flow_imp.g_varchar2_table(9) := '0C2251E7C6D4002A695285478A0C2251E2C6D4002A341178B80518D2B26D1DBE27DCDA761664D87B3080BC1465788EDDF77E9F73E3FFDB0E6D3A2903A26B575EB8B15274CEFC3A30807CCC00C227EE9EB7BFCB010AD775469940F4BF0B97EAAAA8CB530F';
wwv_flow_imp.g_varchar2_table(10) := '10AB0F51079EBBDE7A3797AD0644D4A592B4E55AABA906080064F5E9028F40425D7965A67D2B530DD0B52B2F0626644509371D1FF60ED53B573AB6C8B39A5A80587DAEFA8330F0B0A2AC1A5ED9CAE883BE566D9F4B7DBD00F9B72908E2E66D77B8FFEFEE';
wwv_flow_imp.g_varchar2_table(11) := 'F432DA6ADFCA5402545E31CEFEF1372EC6FE7BF17938F46FBA4EBA95051FA678D00950B1FA7CFCD8675C0A7BE7E17B1D5B99C603B53A8064F5019C0F1EF9844B611F7ECFA7A778F2AFC598EA00BA56BCF2029C541138BCF9CADF8F7615BE225305105BCC';
wwv_flow_imp.g_varchar2_table(12) := '55FFCA8BD527153CD28FD66D4C1540572F777FFFEAD99DF3EE5BBF7A38D8AFCF3D2A9C34A6B28D695B855401247F756EDBBE049CAFFFF02BEEAFCFFE29D88FCF7EDF7DF1DB9F7294351124DB585379AEF96A00DA2D3E967AD0F6F5F33F3C12A0397AE47D';
wwv_flow_imp.g_varchar2_table(13) := 'EEF31FF95230AE018032D2269BE336D63497AEF96A00EA22082B0CAB0EC0DC7BF8E85E13AEEF7CE3DB0258D4D92BA85CC836B6CA5659E96276B7EA00BAEB4D471A83F4CC73E71ACBEEDB7A6F286BAB132AF8876BC52B3D7F99FD7F35004950DBCE2A6D70';
wwv_flow_imp.g_varchar2_table(14) := '3D77F1C28130B4F57D60E399565003D055FFF2BD6B8C9E3AF7BB7D559FBFF46F27796D07F07D8D94DCA801887872C8256D32561039647FE7B16FB85FFCFED1603FF9ED23A18994859B8607C65805D6866E6693AD0AA02E51618511502EFCE71F0EA3DD97';
wwv_flow_imp.g_varchar2_table(15) := '3FF9B5F0B607D766AF2AA00220FE02CD94B7DED27C80A65C0C88BEF9851F380C7048599DA4BC2D953164CCB6BAB32E2B9C570150CCCBEAAEE0147AAA4B540074F3AD378D1ED818684777366240150045E8D3BBE914D0F67636A2A12A809EFE57F31F0A23';
wwv_flow_imp.g_varchar2_table(16) := '3454DD54154063445A1BA42A00DA9DE0835E538C39C613A43A46F600ED5CB8143EAFCCC479A394B4ABF1C66997CF0295FB9331F863226397CB72BC5E1DA019A9400009245FBDC1701D2848BB189F09E2B3405DEA96EBF05D33C6636C7C2897E5769D2D40';
wwv_flow_imp.g_varchar2_table(17) := '048E0012487EAE45BE493A6400CBAB156332363EE0CB90E34ED97796001130024700096459E0833E1456AEDBF75ABEE9CAD8F8802FF8D4B7BF756E971D40BB3B97C39987C01140119FAF2293276714C94F99D66D77F8C0B840846F29C75B87BEB20288F7';
wwv_flow_imp.g_varchar2_table(18) := '9FE473CF04AE49E055CE414D7D54F365FBE2FC532DC31720C2377CAC96CFF93E2B80768B97EB75412448720E1A721BE3FBF28C5535195B7CAC96CFF53E2B80D82678A6CB19A41A14B6B16A5EAA7BD9BE9AC6201FDFF031D598EBD0CF88000D3B5DD91A9A';
wwv_flow_imp.g_varchar2_table(19) := '5600199DD5897350CA6DAC6DFB927149C537F195BCB95B3600757DF75B56A794DB98AC3ED27713140250575F9BFA59A7FC6C0012512548725F97A65C85BAAE3E757EE490971D405D82222B458A55A8EBEAD3C5AF39D6510910814AB10A695F7DD0512D40';
wwv_flow_imp.g_varchar2_table(20) := 'B20AF17E57DF03B5F6D54735404C9E97D5A47DB6327EB983B6D207D71A6D0E2BD0207179EACF679DFCBE212FEB653BEA32187569435DFAA02FAE359A3A80F84556024EE06FBEE526F7E6776C86B8B31D75D9CA8087BA34A2EDA1DB6F0920D2277D93AFC9';
wwv_flow_imp.g_varchar2_table(21) := '54014480F94556E021F09B77BE2EC4FA8E22E53C14321A1E004CE0A13DD50E6DDEEAB8A64FFA660CF2B5981A809EF9E7F9F073BE0496801378AEB1D7FA95883CAEF9212956198C7B8C6BCE3C021875CBEDB9268FBA40C4585C6B30150011D0BFFDFD2F21';
wwv_flow_imp.g_varchar2_table(22) := '9EAC36043CDC941EC8130858653029E65ACE3CD4A1AE94494A1E65DC331663729DBB650F108124A0041278586DB8AE3320E05C433D4CEA708D51461DC9AFA694518F7CC6646CAE73B66C01E22CC2C19640CA61B90D9E7290A987491ED798DCB7A5D40334';
wwv_flow_imp.g_varchar2_table(23) := 'C6646C7CC819A4EC00E20CF2D8933F0AE71D0EB604520ECB6D814F5DC6986C69F80048E253EA71A6EE2F1B80F82A31B0948DED8440F6151900B0DEED8B5768F451F60B5FFBF6B96EEDB20188AD0358CA465E8CE09C69B0147DA4F42BC69FD46DB30128B5';
wwv_flow_imp.g_varchar2_table(24) := '30D65F37050CA06E3A59AD06057A03F492734F37F469D98A14E80D90228DB29F6ACC626000D5E161799D1530803A4B6515EB14E80DD0F6FDA7EC0C54A7E80CF36262D91BA042A733456AC94C15585E5F3E14E37A14407EF0276306B7B6F357200A20B7B1';
wwv_flow_imp.g_varchar2_table(25) := '612BD0DC19888CE146CCFCB71FF8AE011423E01AB48D8D611440C5FC0DA24208E7E675E18F2051E71F661B0DD0D22DA29DC011B3792A100D50B104DA2A34C3F86F7FE8D476ACDBD100E180AD42A8302F4BB17D31E3240015AB10FD99CD448114AB0F534D';
wwv_flow_imp.g_varchar2_table(26) := '02101DA5229ABECC86552065AC920104D1291D1B5642BDBD132362954A816400E150E1981DA81163351BABF6992246C9C64B0A105ED9811A15D6D386884D728038507B474FACA7847ABD2226C426B502C901C2411CC5617F6DDB991761E2FF6788053119';
wwv_flow_imp.g_varchar2_table(27) := 'C28F4100C2511C7EF081EF9DE0D0C6BDD9F80AA03D312016438D3E1840E23087362622F7968EA3009AA3FDD0A30D0E10136022FE99B06052DC9B0DA640D8AED01ACD071BA5D4F12800C9784C8AC9011226F996F657A06829E09C1872BB2AC6DA978C0A90';
wwv_flow_imp.g_varchar2_table(28) := '8C0C485880C92DC239C98012753AA567D08BC3311A7A1B1D1CF17212806470529E31C084792116CBC5F26EB18DC5F263DA4DB490148DBC9D402FB443C3296D7280AA93E71B02625FBDFFD4CFB49B68216955AFA9EFD70EA0A905B1F15753C0005A4D2FAB';
wwv_flow_imp.g_varchar2_table(29) := '5D51C000AA0862B7AB296000ADA6573EB513CDC4004A24A4D66E0C20AD914F346F032891905ABB3180B4463ED1BC0DA044426AEDC600D21AF944F336801209A9A79BFD333580F6EB61772B2A6000AD289855DFAFC0CB000000FFFFC4E265730000000649';
wwv_flow_imp.g_varchar2_table(30) := '44415403003384897B9F5604CB0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24286231848734857105)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700000F47494441547801EC9D4FA81F5715C787625B5248297D6D95DA4AB0D846835D54C9C2603782288242A505576E447053C4755D88AE8BB8118A7BA1D21685A0282E';
wwv_flow_imp.g_varchar2_table(2) := 'AAC445501795D45668091A8BD6BC20F9414252C1FE3EF372E69DDFFDFD993B3377E6CDCCFD8677E7FE3FF79CEF3DDF3B67E6F7DE2FB77DEF375FFFBF9230C8D5076E2BF44F08648C800890F1E6CBF4A21001E4055923200264BDFD323E630268F3858042';
wwv_flow_imp.g_varchar2_table(3) := '20F940E608E80E90B903E46EBE0890BB07646EBF0890B903E46EBE0890A307C8E60A0111A08242851C11100172DC75D95C2120025450A890230222408EBB2E9B2B0444800A0A15724020B451040811513D2B044480ACB65BC6860888002122AA67858008';
wwv_flow_imp.g_varchar2_table(4) := '90D576CBD8100111204444F5AC10C8880059EDAB8C8D44400488044AC3E689800830CF7D955591088800914069D83C111001E6B9AFB22A1201112012A8490F93F25B111001B642A38E1C10100172D865D9B8150111602B34EAC801011120875D968D5B11';
wwv_flow_imp.g_varchar2_table(5) := '1001B642A38E392050678308508790FA678D800830EBED9571750888007508A97FD6088800B3DE5E1957878008508790FA678DC08C0930EB7D93718910100112012931D344400498E6BE49EB4408880089809498692220024C73DFA4752204448044408E';
wwv_flow_imp.g_varchar2_table(6) := '4A8C948946400488864A03E788800830C75D954DD1088800D15069E01C111001E6B8ABB2291A0111201A2A0D9C02024D7514019A229668FCCDEBEF15FB97AE96897222B112D3100111A021602986E3F09797CE7F6349021265DA52C8968C66088800CDF0';
wwv_flow_imp.g_varchar2_table(7) := 'EA3C1A47C7E14341B4D117B6ABDE2F022240BFF8AE48C7C171F4954657A18F31AE49C59E1110017A06D8C4E3D838B8D5C9CF3CF16441A26C89318CB5BAF27E11981101FA05AA8BF4C5FEB502C7F63270FC7B8EEF1524CABE8FB1228147A4BFB208D01FB6';
wwv_flow_imp.g_varchar2_table(8) := 'A5641C7971E57A59B60B0E8FE35B9D326D5627170940A1FF2402F48C318EEC9738F9D14F94A7BE6FA3BC89048BFD55E2304E292D0222405A3C57A4F19EDF37E0FC8F3CFC986F5A294302C65823AF484319D6A73C0D0222401A1CD7A42C96713F0E6C1D38';
wwv_flow_imp.g_varchar2_table(9) := 'F62EE7B7718C61ACD591812CAB2B4F8B80089016CF521A0EEBE37E1C1AC72E3B232E8C658E0D451632ADBE96ABA1350222406BE8364FC4517158EBC5917168ABC7E6CC61AE8D47260FD456579E060111200D8E95141CD52AF7DFFB4081235BBD69CE5C64';
wwv_flow_imp.g_varchar2_table(10) := 'D8BC851E8A0D8A64B908900CCAA2582CE37E2FEED113277DB555D9CBE079400FC5AD60DC3A4904D80A4DB30E9CDF9FFE842FBCD56926657D343290653D9040A190A1D13D1701BA63584AF0CE4FD842F8527624B8200B99262AFC6CC1DA73CCBBDA2C0274';
wwv_flow_imp.g_varchar2_table(11) := '4570399FD37F99553F3E6CA91A3B1642990A853A027A6BBA08700B88B619CEEF4F7FC215C296B6F2B6CD4326B2AD5FA19021D12D1701BAE15784CE4FB8D251E4D6E9C8F6A1D0426F85B66215DB2102C422B561DC2278EB83836E1896B4C98742BA0B7487';
wwv_flow_imp.g_varchar2_table(12) := '5604E8806178FA7710153D350C85F4401C0DDDC6811326C0467B066B0C4FFF37DE7EBD38FBEA2B8324D6F28686BAF83E9577232002ECC6676BAF3FFDB70E1AA8634CBA0C6472B265448016508EF1C4D587632D36723945045882D0F4C79FB85F39F3B5E2';
wwv_flow_imp.g_varchar2_table(13) := '47DFFCD991A4EF7CF50795EA0BBD11AAB0685210019AA0B51CBB08DEFC7CEED453CBD6A3F939B177F8C7357A23D46E0F448076B895B338FDCBC2D017B79ED761A1BB804326AE2802C4E1548DF2E1CF519EFEA6D0231F3A65C54277810A8AE88208100DD5';
wwv_flow_imp.g_varchar2_table(14) := 'EAAF3BFB93B78188E44309833E7EE2F14AAEEE021514510511200AA68341FEF43F6819C7F58B9F7A661C8A4C500B112072D3C2D78C5DC29FDF5E78B9F8F1AFBF5F3CFBC2D365A24C5BA42A6BC3B80B58A3C22043222E1701E2702A6E5C7BAF1AD936FCB9';
wwv_flow_imp.g_varchar2_table(15) := 'B8FF66E9F03F3FF7D3E2AF175FABE451A60D42B425820F832AC1332CA43649048844F4E6F5FF458EDC3C0CC77EFEA5E73677BA5688C058D71455F461909E03A2202B078900250CF5971BD70FEF004DC31F4E7E1CDB5679E8831F29BEFCD9678A6F7CE9DB';
wwv_flow_imp.g_varchar2_table(16) := '653A7DEA33056DD6CF58E6583D260FC3A098391A5314224084172CDC875F6D428D5FFEE9C56A159CFD0B9F7EAA78E0EE07ABB6C74F9C2E68F324F073AA813505AF5BF8CC523335DB6E11A0E1D63FFAE1C3F7EEB15389F16D2CCE6EE5308704D6C69CA677';
wwv_flow_imp.g_varchar2_table(17) := '01AFDB421F8A19943B731160273C079D375DFCEF3F783AE8DD7DF5F13CA7FFEED1C54A28543736EC6FAA5B383FC7FA84087074DB73C3C5FF3ED6EE43A307EF7BA812FBD6BF2E54E5A605AF73D3B9398D17017ADE6D7F2ABF73F952AFAB85E4D473403DDC';
wwv_flow_imp.g_varchar2_table(18) := '22400D46DE89FC4366CDB48DDD97FEFDF78DEDBEF1FC853F54D5A66F9B98D8554764E49444809ADDF61F80F987CC9A695537A7B277CA5FFDF1E5AA2F2CBC76F17CD5E4E7548D0D0B5EF78653B3192E020CB0D5FE432AEE0290C03BFBBB57DF2968F3A7BF';
wwv_flow_imp.g_varchar2_table(19) := '9FD344453FEFA67B786F2223A7B12240CD6E7B27F2F17CCDB4956EEE02FED7272001CEFE93B33F2C48BFF8FD8B056D3689B1CCB17AA1426F088800BD41BB2A98781EC75E6D5DAFF1678E8C5DEF514B1F0888007DA0BA45268ECDDF0F43041FE353A68D3E';
wwv_flow_imp.g_varchar2_table(20) := '9DFC5BC0EBA95904E809D85D6221C2B73EFFDDEA0FE929D3B66B8EFAFA414004A8C1F5C6801F82D5A812D5EDEF205EF7A8C9190E120132DCF42999DCB7AE2240DF084BFEA811100146BD3D52AE6F0444801A84EF3C767B35A2E9AF275713072C781DBDEE';
wwv_flow_imp.g_varchar2_table(21) := '03AA30A9A54480496D97944D8D8008901A51C99B14022326C0A4701C8DB25DFE866034460CA888085003F61DC73E508D90735550CCA62002ECD8CAC5FEB595FF04EF6FFF6CFF175A3B96E9AD8B0FC2B0A1B70566205804D8B28938CE58BF0A718BCA6573';
wwv_flow_imp.g_varchar2_table(22) := '48526CC096B253973504448035480EBE0417C709BBF8A686B0AD4B9DAF4424F957975DE43177938ED8221280CE7A1201024C70141CC69AFD7F4E4D5B2A67E5DB22705612725752A28AD71D9BB02D91E8D9881101DC56E220388A35E1408F3CFC5871FFBD';
wwv_flow_imp.g_varchar2_table(23) := '0F58532F79AA876B48650AA233BA6383B5611B365A5DB9BE19AEF2011C0307B1061C0707A2BE77CF7D64656AF38D6DE5C4812FA63336608B2D8F8DD86AF5DC73DD01961E8043E018CB62F983C3E03865657931675A1647FDE31F80BDCED8824DA63CB662';
wwv_flow_imp.g_varchar2_table(24) := 'B3D573CEB327008E80439813E028388CD5C9EF39BE4756A63E63F672810E17AF9BD71991D8846D9449D88CED94734E59130007C011CC0170101CC5EA3E27A6B67AAA07619397220FE3FF4D32B10D1BAD0FDBC1C0EA63C887D6215B02B0F13880018E63E0';
wwv_flow_imp.g_varchar2_table(25) := '2056DF958FFD39C0873FA11DD888ADD60E06FECBBFAC3D973C5F025CB95EED31A73B8E51356C283C7AE264D5EA438DAAF1880BFC9F02A6429D2DF463B38D5F64FC4DD2591260B17FCDF6BECC4F7FF24C99EFBA10537BA71953181413FE84B6799BF99589';
wwv_flow_imp.g_varchar2_table(26) := '5CEF027912C09DFE3E1C089D24ACFBBBC058C3A05DE14F688FB7FDF2A5AB617716F5EC08109E7484036D767A4C615093F0C7DB8AEDFEAE1662E3C7CEB53C22020C03B1FFC2587F02C6AC1E86413EF48899DFC718AF43537B427D16193E0B6447809B1DBF';
wwv_flow_imp.g_varchar2_table(27) := '30D68741FE83A7D09986AAFBD3BFCD9ADE9E36F3A73E273B02F80D6B122FDB3C7F17200C3ACA87617FFAA31F210DB9523C02D911E086FBA6379C391EAAC391FED41CCBC370DBF0C763E0B139B476DEA5EC0890623BBDD31CD55D80D3DF873F3AFDDBEDAC';
wwv_flow_imp.g_varchar2_table(28) := '08D00EB7C29FB89DEF022D74F0CF1F5E9716A2B29E2202B4DC7E7FE20E7D17E0F4674D53DDEB626DCAE3101001E270DA38EACC134F56ED43DE057CE8A3D3BFDA82560511A0156C07937816B00F92389139990F7AFABBFA35585BA77F37AC45806EF815FE';
wwv_flow_imp.g_varchar2_table(29) := '8D1027739FAF4591CD1AA6729BD7B83657F9010222C0010EADAFFE2E80903E43212F9BD0670EA73F981D65120112A0EF4FE2BE4221421F64275057221C02228003A34DF1AD7FBC59BCF1F6EB2B5309530857561A3B5490854C2F823559DBB7A9DC1C0111';
wwv_flow_imp.g_varchar2_table(30) := 'A03966D58CF37F39B7E6FCD6E9C3156B6B9B7B59FE3BFF4582B6881ECE13010EB1882EFD77B15FE0FCFFB9F26E35E7F8BDC78A073FB657988312AEF0AD6FD580968530F4D97BE8EE82B54C1C244017AB2B6F868008D00CAF02E73FF7E7DF15A1F31FDFBB';
wwv_flow_imp.g_varchar2_table(31) := 'AB94747CEF58997381043830E53689B93EF4B96FE9FCC8612D4F027439FBEA2BA56EF42BC5237084048857722C2389B9717EAF0F8E88435ADB1DC76E5F39A171601CD9FA6373E630D7C6B30EB2ABFA9270B4599D1CDDD091B2521C0222401C4E058E45B8';
wwv_flow_imp.g_varchar2_table(32) := 'E18773227BE7B73EDABC73E2C838B4F5EFCA79E0652C736C1CB2906975CB694307AB93A323BA5256AA474004A8C768CDF989F3713C7F228762704EC6593B0EFDEC0B4F1796A86FEA7BFEA5E70ADF870C64D9D8304707FFEC41BF48000A714904A8C18907';
wwv_flow_imp.g_varchar2_table(33) := '4C1CCA86E1903C88E278D6B62D671CA7F7B6FEBA765BAB6E1CFDE15AE8AC3B01C8EC4E22C0167C78D8C5F979C0B42138338E66F5989CD39B79A498F1383D893B4CDBB56C1D48800D5657BE8E8008B08E49F9368507CAD0F971E60DC36B9B9847225429D3';
wwv_flow_imp.g_varchar2_table(34) := 'F275A92704656BC7E9493177984D0BB30EF2AC0F1BF486C8D058CF45800013C2069CDF37E35038966F1B73195DD1D9EB884DD8E6DB54D6FF0F50FA00E10E897081B0A16CBC752114C1A16E552793A133BA7B85B10D12907C7BCEE5ACEF008406244E4712';
wwv_flow_imp.g_varchar2_table(35) := 'E1823983C5E16D431193739439BA135A618BE9010948D86DC9FA72CCB326C0B60D277CE812876F93EBDBEFBCEB765FEDB58C2DD8D4EB2213159E1D013639022724893EC206C28721F693354943ACC71ADC0DB091B4C9BE6DED9BC6B66D1BDBBCFC08B077';
wwv_flow_imp.g_varchar2_table(36) := '57F94B6B3883254E48124E42D830C426B10E6B928658CFD6C04692D9EE73DA6D5C2E797604C8656365671C0222401C4E1A3553044480996EACCC8A43400488C349A3668AC08004982982326BD208880093DE3E29DF150111A02B829A3F69044480496F9F';
wwv_flow_imp.g_varchar2_table(37) := '94EF8A8008D01541CD9F340222C010DBA735468B800830DAAD9162432020020C81B2D6182D0222C068B7468A0D8180083004CA5A63B4088800A3DD9A792836762B4480B1EF90F4EB150111A05778257CEC08880063DF21E9D72B022240AFF04AF8D81110';
wwv_flow_imp.g_varchar2_table(38) := '01C6BE43D2AF57047A2440AF7A4BB8104882800890044609992A0222C054774E7A274140044802A3844C15011160AA3B27BD9320200224813110A2EA6410100126B35552B40F0444803E5095CCC92020024C66ABA4681F0888007DA02A999341400498CC';
wwv_flow_imp.g_varchar2_table(39) := '564D43D1A96929024C6DC7A46F52044480A4704AD8D4101001A6B663D237290222405238256C6A08880053DB31E99B1481840448AA97840981411010010681598B8C15011160AC3B23BD064140041804662D3256044480B1EE8CF41A0401112005CC9231';
wwv_flow_imp.g_varchar2_table(40) := '59044480C96E9D144F818008900245C9982C0222C064B74E8AA74040044881A2644C16011160B25B370EC5A7AEC5FB000000FFFF45F6EAA6000000064944415403006B22AE5BADB190F90000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24286232012972857105)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC9D5DA82ED759C7E71C4C4202A784EC34969ACAA1C12436B417518278B04D9058A5A058B1E08D7A218237225E2B39A15E7BE14DC1ABDA1BA1';
wwv_flow_imp.g_varchar2_table(2) := '624541D41649AA4424682F5AD24F5A429B9636ED3E946CC8E19C96ECCE6FF6BBE63CEFDA33EF9E77DE35EB63D63FECB5D7CC9AF5F1ACDF33CF7FAD99F7CD3E971BFD270222502D010940B5AED7C445A0692400BA0B44A0620212808A9DAFA9D74D80D94B';
wwv_flow_imp.g_varchar2_table(3) := '00A0A024029512900054EA784D5B0420200180829208544A400250A9E335EDBA09B8D94B001C09E5225021010940854ED79445C01190003812CA45A0420212800A9DAE29D74DC0CE5E026069E858042A232001A8CCE19AAE08580212004B43C722501901';
wwv_flow_imp.g_varchar2_table(4) := '0940650ED774EB26E0CF5E02E013D1B908544440025091B3355511F00948007C223A17818A0848002A72B6A65A3781A1D94B0086A8A84C042A212001A8C4D19AA6080C1190000C51519908544240025089A335CDBA098CCD5E02304646E52250010109C0';
wwv_flow_imp.g_varchar2_table(5) := '8893AF7FE60F9F1E4CFFF1FBD7AF2BE5CB60C46F236EAEBEB85A01E883BB0DE6E73FF3072F9874DA1E9F5E6A4E5F184C972F3D7749295F06237EC3A72675FEEE85BC158D5A95A01A0120E0DB1BA0737C9BDF09F036985BE73F6D527BA89F9513E8FCDD0B';
wwv_flow_imp.g_varchar2_table(6) := '792B1ADC136D7AC189C29AE6BF6B2EAB1500021E67E2D4367501DF82E81CDFE6FA118121024F3B51E09E69D39920AC7887B03A0120F0715CB77DBFB3BA0F395B65227011813341D8EC1058502E6A50DAF55508800BFA36F0ED4A5F9A2F646FE604D81D70';
wwv_flow_imp.g_varchar2_table(7) := '8F2104A4CCCD9D645ED102E0029FD5BE9D2DDBFB36D38F082C4B0021202102A465473BACF78B5A1729000AFC8BDCAAEB31082002A49245A0380100B656FC18B7B7C6984A0011708F0653DBE452AF1801E857FDB3177BB9F0931D22D013400858A0FA8202';
wwv_flow_imp.g_varchar2_table(8) := '0E8A1000A06AD52FE06E92890D2290CB6E608A3BB217802EF8B5EA4FF1A5EA64440021E0DECDC8A44153B21600000272D072158A40E604B877B9877336335B01001C00738627DB44E02202DCC3DCCB17D54B753D4B010018E05241D1B822109200F732F7';
wwv_flow_imp.g_varchar2_table(9) := '74C83E2FEA6BEAF5EC040050009B3A01D513811208704F736FE7666B5602002040E50649F688400802DCDBDCE321FA0AD547560200A05013533F22902301EE71BED3928B6DD908406ECA988B8364C7FA085C6A4E9F5B7256FBF49D850010FC28E33E86AB';
wwv_flow_imp.g_varchar2_table(10) := 'AE08144CE069EEF91CECCF420014FC39DC0AB2212601EEF91C1E05920B402E4A18D3F91A4B042090C3A340520120F85142602889408504BABF3C1D72DEFBF6955400F63556F545606D0452EF0292098056FFB5DDCA9ACF4C02497701C90460262C351381';
wwv_flow_imp.g_varchar2_table(11) := 'D51148B90B4826007AF65FDD7DAC09CD2710E4EF59CE193E8900B0FD9F63ACDA88C05A09A4FA4830890068F55FEB6DAC79CD2590EA3120BA00A452BAB98E513B11884420C9CBC0E802D0BCF556B2E79D488ED43022308FC001B1316FC0A6892E00EDF6FF';
wwv_flow_imp.g_varchar2_table(12) := '03738D553B1158338114B1115D005A076A07D042D08F080C10881E1B5105406FFF075CAE2211300462BF238B2A00669E3A140111182030E7D380816E261745158014CF389349A8A208544820AA00B47CA33FE3B463EA47044A22103546A20940EC679B92';
wwv_flow_imp.g_varchar2_table(13) := '3C2E5B45C01288192BD104409FFF5B17EB5804C21038B497780270A8A56A2F02B51088F885A06802A01780B5DCBD9AE7A10462C64A340138148ADA8B80088427105300A2BEDD0C8F4A3D8A405E04425813530042D8AB3E44A00602D1164B09400DB793E6';
wwv_flow_imp.g_varchar2_table(14) := '28022304A20840CCCF3547E6A96211288A40AC98892200459197B12250008150264A004291543F225020010940814E93C922108A8004201449F523020512900014E834995C378190B38F230011BFDB1C128EFA1281640422C54C1C01484651038F113839';
wwv_flow_imp.g_varchar2_table(15) := '7EB3F9CED78EBBC4F1583D95AF9B800460DDFE1D9C1D017F72E3667F8D63CAFA021D54434002508DABCF264AA013F06767777E53C6B53B253ACA9140689B2400A18966DC1F014EA08F99C835EA8C5D57F9FA084800D6E7D3C11911D804B8BD78EDC9F737';
wwv_flow_imp.g_varchar2_table(16) := '245B461DEADA321DAF97800460BDBEED67464013D87D417B40E0DF7FE5A82171DC16F53FD4A54D5FA083D5129000ACD6B56713239009E8B3B3A679FB030F75AB3E81EFCA389608381AF9E64B58260158826A267DFAC18F594FBDF75AB7EA736C1322F0A1';
wwv_flow_imp.g_varchar2_table(17) := '0FFC762710AE1CE1B87DF347EE54F90A09480056E854A644E012C01CBBE4AFF2AEDCE68F5E7DDC9E363F78ED8D86BEB60A75B21A021280D5B8727B2227C7773EE7E70AC1CF2ACFF1AE441DEADA3A7E5FF69A8ECB26200128DB7F83D61FB7ABF62DB3757F';
wwv_flow_imp.g_varchar2_table(18) := 'FCDDEF19DCF60F366E0B1101DAB487DD0F7DD16777A25F49082C35A8046029B289FA3D397EB32160DDF004F223EF7ACC9D4ECE69435BD7803EE9DB9D2B5F070109C03AFCD8CD8200B5CFFD043081DC5D9CF18BB67C6AE09AD2B7DE07381AEBC82500EBF0';
wwv_flow_imp.g_varchar2_table(19) := '63370B02B43BD8FC22803787B3333E35B022C04BC1D99DA96176042400D9B9649E41ACFEB6A5FF22CF5EDBF7D8FF6440EF03F6257858FD255B4B0096A41BA96F82DFAEFE6CFD7991176A78FAA24FD79FDE073812E5E71280F27DD8F8C11F62EBEF63A14F';
wwv_flow_imp.g_varchar2_table(20) := 'FB28C0987A1FE0532AEF5C02509ECFB62C66F5B70504AA3D0F79EC3F0A9C78DF35083996FA8A4340021087F322A39CB41FF9B112BBCEED36DD9585CC871E05B40B0849F87C5F4B9748009626BC60FF36F8D99E2FB9FABB69300663B9F313ED021C8A2273';
wwv_flow_imp.g_varchar2_table(21) := '0940916E6B9A9376F5B7A61FDDFFA03D5DF4D83E0AE885E0A2A817EF5C02B038E26506B0AB3F5B7F56E665463ADF2B8F025BBB00F3F705CFD75649CE042400397B67C4367FF53FFEE10F9A97BFF052D4E49BE6DBE45FD7F9FE0462B49000C4A01C780CBB';
wwv_flow_imp.g_varchar2_table(22) := 'FAD3F5F76FBCDEA4488CED1236E985A0A3514E2E0128C7579DA539AFB4277A21D8F9A8A45F128092BCD5DACA4ADB66DDCFCF5F7D5FF35BD77E2F79EA8C697FF142B0CDF4531001094041CE3AF1DEFCFFC9AFFD65F3AB4F7C38697AE41D4F6C11D463C016';
wwv_flow_imp.g_varchar2_table(23) := '8ED927B11A4A0062910E30CEED9B3FEE7B61E5EF4F121E5C3D7AAC6127E24C38D163804351442E0128C24D4DF777F96E99BFF29393D9BFF10B1FE9CDC146ED027A1CD91F4800B277D19981B7DEDCFEEBBC6CFDCFAEA4FFAD5D407A1FCCB5400230975CE4';
wwv_flow_imp.g_varchar2_table(24) := '76F6E55F2EDB7F8BC0DF05D86B3ADE8F40CCDA128098B4678E75E2BDFC0BB5FABF7AFC9599169D6FC62EC096EA31C0D2C8F7580290AF6F062D3B74F527E83FF6E98F367FFAB7BFDBFCF53FFE4597734CD97FBEF2A9C131A716EA65E05452F9D49300E4E3';
wwv_flow_imp.g_varchar2_table(25) := '8B514BECF67FB4D2840B043841FFA5573F7FAE3665FFFCD2DF37D439777162811E032682CAA89A042023670C99E26FA5E76EFF59E509F0A1316C1975D80DD8B2B9C7BEED73FBA9A95DECB94A006213DF733CFBF6DF6EB1F7E9C65FD51FFEE99F6D7EF357';
wwv_flow_imp.g_varchar2_table(26) := '3ED2FCD187FEAC4B4F3DF1CB0D65AE4F76037E1B776D57CE7B006BA3B57D573B5D4B474002908EFDA4916F9B2FFF3CFA33DBDFBA9BD201CFFCACEAAE2EC1FEEBBFF8E1E6A1B7BDD31535EFBBFA544319D75C216D68EBCEE7E4D6F639EDD56679021280E5';
wwv_flow_imp.g_varchar2_table(27) := '191F34C22DF3E51FFF6BB7533AFEFA775FD9AA46B06F159813AED99DC0BFFDFF27CDD569877A0F308D532EB52400B97862C00EFF199A2DF640B59D455FFDF61D01B02BFC58A3271FFDA5B14B93CA7D1BFD394CEAA4D24A29A62D0148417DE298F619DA3E';
wwv_flow_imp.g_varchar2_table(28) := '5B4F6CDE55E379BE3B687FBDE38187DBDFD37F6CDBE9AD9AADFF37609F76AA1B9F8004203EF35923CE79FE67A07D85E3BB375EA359B074A2FF392818CB253A92002C4135509FB7CD0BC0105D7EEEABFFBB573773BF743457ACF6324E958310900004C1B8';
wwv_flow_imp.g_varchar2_table(29) := '4C27B7CC0BC0B923D89772AF7DEF9BCDEB6F7C67B42BAEBDFCCAFF8C5E9F7AC1BEAC0C3187A9E3965C2F95ED128054E4F71CD706D53E4D7929671F03FEE5BF3FD97CFED597CF7541F0FB3B84B95F3AF23BD78B409F483EE712807C7CB165891F3404F256';
wwv_flow_imp.g_varchar2_table(30) := '853D4EEC2E8066ACF288804BFFFE7F9F6A100676085C27CDDDFED3F6105B69AF148F8004201EEB642311907E4023022ED9C0C748EA865AFDE94F295F0212807C7D13D432029AC0DED5298F0A7FFE3B7FD5FD8DC15DF5A65CA3AF29F554A76952329000A4';
wwv_flow_imp.g_varchar2_table(31) := 'A4BF63EC10DF01F0BB4704FEE68FFFA1FF2BC20429096120F0F923A3EC16FC76879EDBB91CDA97DA8725200108CBB388DE100212014FE27889C02F0246E5464A002ABF0134FDBA0948000AF0BFBE58538093669A98BA990420B507268C6FFF879E09D5B3';
wwv_flow_imp.g_varchar2_table(32) := 'A822D1CAC20D171A2101B810912ACC2150A268CD9967E96D2400A57B50F68BC00104240007C05BB2E93DF7DDB564F7EA3B030239982001C8C10B2BB7416296AF832500F9FAA6B76CEE1FE6E83B487050A2CD0930251F520290DC05324004D2119000A463';
wwv_flow_imp.g_varchar2_table(33) := 'BF7364FF2FE91CFA177A770E16F8A26FAB3F97C0C315D95D2E464B0072F184B1E3F8B5379A92FF9086FF9788990B733253D461260424009938C29941A01030EEDCE57E50B9F24372566AD2217D4C6DCB9C98DBD4FAAA17878004200EE749A3102004CA50';
wwv_flow_imp.g_varchar2_table(34) := 'E5D05FACE15FFEE1DF092449048688D7512601C8C4CF7EF0BFFD81879A6B4FBE3F8A75A17717FCAB42CEF0C7DFFD9E86B9B873048EB9BAF31AF39CE62C01C8C01B040481E14C21609E7AEF3577DAE5A57EAC7674FF830D73614EDD44DA5FCC9539B787FA';
wwv_flow_imp.g_varchar2_table(35) := '494C400290D801040201E1CC20500818CEEFBF7244D6A7585BF57EC019073C5AD8666E0ECC89B9B96BCC99B9BB73E569084800D270EF4625000884EEA4FD45801028ED61FF43993B99F36FF5B9B629726B3BE333375BC6DC61C035A53404240069B83727';
wwv_flow_imp.g_varchar2_table(36) := 'C76F6E7DD447601020BE396CA1FDB29CCFEDCBCA21DB9923737573A84D04DCBC73C92500093C41F09FDCB8D98F4C4010187D8139B04154C27B006BA3B5DD4C69F09D004C6C1D1DC721200188C3B91F851B7D6AF0D3C83D43734CCAF93DC0D8F33F76FB09';
wwv_flow_imp.g_varchar2_table(37) := 'C143F85C394C60E3CE95C721200188C3B91F851BDD9D100004823B1FCBA9E7AE95F21E808FFF9CCD633973B773B36CC6DAA83C2C010940589E3B7BF357B847AF3EBEB3BEBB68EBD92DB6BB9E4B6E3FFF9F6A939D1B6DD6FC5290F9E5962400113D625738';
wwv_flow_imp.g_varchar2_table(38) := '56487F7B3F668A5F2FC7C7007FFBFFC8BB1E1B9BCE56397383852BE4A5A0FFCFA2B96BCAC313900084673AD8A3BFFA4F0D10D799DD2AE7FE186003DAD9BF2BDF97C5AEBE746D3F021280FD78CDAE7DFBE68FFBB6FB06080DED5699C780DC760176FB3FF6';
wwv_flow_imp.g_varchar2_table(39) := 'F69F798C252B7027C7773E2119ABAFF23004240061385ED8CBAD9B3FBAB0CEAE0A6C956D90E4B40BF0B7FFD8BA6B2E43D7ACC01DCA6AA8FFD465B98E2F0188E019FF9976EE96D70609BB8008A64F1AC2AEFE7376370CE28B86CF8C3A4AE1094800C2335D';
wwv_flow_imp.g_varchar2_table(40) := 'AC4782C4EE02FC9577B1817774ECDB3057DC760CA14B0B1290002C08D7756DFF755C1BC0EEFA3EB97DBEB65FBBDDA78F907543ACFECE9E43D9B87E944F27200198CE2A8B9A7685E531C05F81631AE98F6D6D3BD40E2B9A87F695BA7DCEE34B0072F6CE88';
wwv_flow_imp.g_varchar2_table(41) := '6D76A5B42BF048F5C58AEDD8739FFD17334E1D4F222001988429AF4A7C85D65AE4AFC4F6DA52C7FE982157FFA56C56BFE7094800CE3329A2C4AEB8ACC4B1BF17C0980E94B5C595292F838004A00C3F9DB39215D73E0AC4FC5E805DFDB1015BCE19A8828E';
wwv_flow_imp.g_varchar2_table(42) := '40EEBF2400B97B68877DFEF70262EC02087EBBFADB4F257698AA4B9912900064EA982966F9547B00920000083E49444154DF0BE04F7C4F6977481D1BFC6CFDB5FA1F42337D5B09407A1F1C6481BF027FECD31F3DA8BF5D8D59FD775DD7B5F2084800CAF3';
wwv_flow_imp.g_varchar2_table(43) := '596FF1D7BFF595E6CBDFF8627FCE01DF0D58E25180E0B7AB3F6331363670AC749E400925128012BC3460238147000E5C6A7814082D027EF0BB71B1015BDCB9F2B2084800CAF25767EDCB5F78E9DCCA7FE5817BBB6BEE57C84F05FCC78A071F7E9B1BA6CB';
wwv_flow_imp.g_varchar2_table(44) := '25021D86227F49000A731BC1FFFD1BAFF756DF73EF5D0D0179E5E8BE2E6F36FFF128E007EEE6D25E195B7FFA728D109ABB376332B62B4704B0CD9D2B2F838004A00C3F353F3C396EFEF5B3FFD4F8C17FD4AEC60424D3202740392611B80430C773126DED';
wwv_flow_imp.g_varchar2_table(45) := 'D69FBE111AFA622CC6B622806DD888ADD4A9399532770940019E22A05EFADC7F6D594A3012805B85ED09016A8392002690DB4B7BFDD086B6AE11E3D1B73B77393670CD9D9363ABDE0B4022FF2401C8DC4704120165CD24E08682D1D52128874480A076C9';
wwv_flow_imp.g_varchar2_table(46) := 'FEAFC41CBB72721E1D6CF0D3EFAEF1B8864DD4738947026C77E7CAF3242001C8D32F9D55041081D49D6C7E116804DCE67434BB72B4FD529080B689C703D798E3B16BD4E11D03F9AE844DD866EB603B73B0653ACE8B8004202F7FF4D6F0428D00EA0BDA03';
wwv_flow_imp.g_varchar2_table(47) := '0291406B0F2FFCE119FD9D3F77D4D89DC0858DBC0AB4654CFAF22E0D9E621BF5ED45E6509B08D8F9E77E2C01C8D043043F2FD49C69FB06A26B47CEE3002B33897E5CE29A4BAECCE5D42590693B35F85D5FD4A72D7DB932448039B973E5F9109000E4E38B';
wwv_flow_imp.g_varchar2_table(48) := '496FFAE798CBCA4C22A05D22C85D5F77DFFB538D2B27A7EEDDED477DEEFABE396DE9C78A0082A64F08F625B97C7D09C0F28C278DB0CF9BFE491D66500911B0428349BCD0D4230124F2481280847E20E8496C8F090C6B0A81C34A6CCB4A3C660ECCC5DACE';
wwv_flow_imp.g_varchar2_table(49) := '2301224062FEF65AE9C7A5D92F0188EC31B715663B4CD09328B3661030048E2D2BF998B930273B074480C4FC6141F239D8FA3A5E8680046019AE5BBDDE73DF5D5BE763273C33F3028D8019AB536A3973E253095F084A9DCF5AEC960044F0242FC5C68621';
wwv_flow_imp.g_varchar2_table(50) := 'E849043ECFCCBBEA8EF531A77CAA28CDE97B571B840011208DD58307F5C6AEAB3C1C01094038963B7B62F523C86DA28CA027C50A7C6724E3313E2976B0311E89B1499609C7F07076969497686B1C01B87CF9C512E184B699A0B32974FFA5F66799705CEA';
wwv_flow_imp.g_varchar2_table(51) := '3C82DA1D29662E07355A9D898008144540025094BB64AC088425200108CB53BD554AA0D4694B004AF59CEC1681000424000120AA0B112895401401B8FEECC7F52940A97788EC4E422056CC441180240435A808442250F230310540BB8092EF14D9BE4A02';
wwv_flow_imp.g_varchar2_table(52) := '3105609500352911588040B4C55202B080F7D4A5089442209A009CBE75FAD952A0C84E11984A60897A3163259A003491BEDBBC8443D4A708AC95403C01582B41CD4B04421388B858461380589F6B86F685FA1381D80462C64A3401D8408CF67673339E32';
wwv_flow_imp.g_varchar2_table(53) := '11588CC0421D478D91D802B01033752B02EB2010F30520C4A20AC06973E9790655120111C88340540188F96C93075E592102FB11B8FEC14F5CDFAFC561B5A30AC0C6D4A8CF389B3195894050020B75163D36A20B40EC679C851CA56E4520388114B1115D';
wwv_flow_imp.g_varchar2_table(54) := '00F485A0E0F78D3A5C0B81889FFF3B64D10560F31E20FA56C74D58B908E44A60131B51CD8B2E00CC4E9F064041A954024BD8DD6EFF937C429644005228DD124E539F22108A40ECB7FFCEEE2402B0195C8F011B10CAEA26906AF5877A3201D06300F89544';
wwv_flow_imp.g_varchar2_table(55) := '202D816402B0790CD02E20ADFF35FA9E04425767F54FB5FD672EC90480C1B50B80829208A423905400B40B48E7788D9C9E40EAD51F0249050003B40B8082528D04526EFD1DEFE402C02E002574062917815C0984B42B977B3EB9000075A3847A21080CA5';
wwv_flow_imp.g_varchar2_table(56) := 'D51320F837F77CF2B966210050D0A30014946A20904BF0C33A1B01D0A300EE505A3B0156FF9CE6988D00000565CC0D10762989400802DCDBDCE321FA0AD5475602C0A40004288E9544602D04B8A7B9B7739B4F7602002040018C632511289D00F732F774';
wwv_flow_imp.g_varchar2_table(57) := '8EF3C85200000530C071AC2402A512E01EE65ECED5FE6C050060800320C74A22908AC0DC71B977B987E7B68FD12E6B0100000001C9B192089442807B967B37777BB317000002F2B967FFEE1250395712818C09BC78DA5C7A867B36631B7BD38A1000672D';
wwv_flow_imp.g_varchar2_table(58) := '5025028E86F2DC08706FB60BD5337CA72537DBC6EC294A00980422D042D66E00184A8B1398384051ABBE9D537102E08C4708505C922B532E0291097481DF2E4845ADFA9651B102C0241001122240A24C49042210283EF01DA3A205C04D021120B54AAC47';
wwv_flow_imp.g_varchar2_table(59) := '0307457968022EE82FB5F759B12BBE0F6515026027D50B41FB2676B32BD0FF666C01E9783281B6E28BDC43BCD55F53D0B7F3EA7F5627006E66BC89DD88C133ADF3BA9D01CE6CAF4B105A08FA1924C0BDB1BDD27FF013D7B997066BAFA070B502E0FB0631';
wwv_flow_imp.g_varchar2_table(60) := '20B5627026089B1D8211059CEF37D3F9FA08E0E72EE17B5677527B5F745BFB365FCDF67E8AEBAA11001F06AA8E209070FA26711374899B6230BD75FA7C77E328CF9303C23E905AFF767E6D7316802EE1FBEE3E78F6E308827F8B54715EAD005CE45D7763';
wwv_flow_imp.g_varchar2_table(61) := '9CCBD9122A5DEF8227470E6D309FF3595B7691BFFDEBB59C4B006AF1B4E62902030424000350542402B5109000D4E269CD53040608480006A0A8A86E0235CD5E025093B7355711F00848003C203A15819A0848006AF2B6E62A021E0109800744A77513A8';
wwv_flow_imp.g_varchar2_table(62) := '6DF61280DA3CAEF98A802120013030742802B5119000D4E671CD57040C01098081A1C3BA09D4387B09408D5ED79C4560434002B001A14C046A242001A8D1EB9AB3086C084800362094D54DA0D6D94B006AF5BCE62D022D0109400B413F22502B010940AD';
wwv_flow_imp.g_varchar2_table(63) := '9ED7BC45A02520016821E8A76E0235CF5E0250B3F735F7EA094800AABF0504A0660212809ABDAFB9574F400250FD2D503780DA67FF13000000FFFFC223D21100000006494441540300ABAD7BA60ED69DB90000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24286232309635857105)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000001BF494441547801EC94314BC34014C71F116B6DADA4A41D54C4860E2D086EDD1C049D3AFA05DCF543483F89BB83741105B1A020D4A1384890AA858A0A151B2846';
wwv_flow_imp.g_varchar2_table(2) := '6CA9B5B1FFD384D421BD4B868224F0EEDEBDF7F2DE2F2F7727154EB6CC718A44637E0280A00341077C75C0D03F08E2E7247B0640E10559A59554CE17842700AB787A3143724C218074DB9F9E1AE10920169659B1DA63952058187A1B93B008031883FF9E';
wwv_flow_imp.g_varchar2_table(3) := '53D7687BA330243BF95DF2D205491879F0C2FAF2E660242A56F69860915232341F4D431512610035996505EA7A95DE3B2D26CCE071100748FC00E08BE7E4255ACDE6EDD2EAAFCF367028C200B7CF9A9D16BF0220B6C1832204800DE8560370A362FEBECF';
wwv_flow_imp.g_varchar2_table(4) := '0D80C438EFA6D4B373601F402C037C8811390DDC0089789270F12872829C45ADE2A7DA01F32326D48F5AE6913337C09439C392E1E6BBBC2F31DD39F41D9D990DC79D2E579D1BC09945371A842FB66CD0CBDA99B5149A850170F536BB4F54BA29D251659F';
wwv_flow_imp.g_varchar2_table(5) := '6A0D8DE966A4635FCB2204DC007AAB495777657A9B78A1D0F424C59408BDF6EA74F170C874D8E03BBF3E26C4F24270034C2A5F44D1EE505E1485388D0063B14EA38BCE0DE092C3972B00083AF0FF3B30EA887C030000FFFF1D606F740000000649444154';
wwv_flow_imp.g_varchar2_table(6) := '030055E2E881ECCF5A620000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24286231571546857104)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECDD5FC86CDD5D1FF041AA122112F2AAB5564B306D4C0D5AB02594BED49B42692954B028E84D6F8AD01B2905AF6A2F8ABD2C52BC11A4775E48';
wwv_flow_imp.g_varchar2_table(2) := '23462C048B25175A524AA8B948899A1425D828D6E6849007DEC379DF40FB7C9FF7CC39CF9933336BCDCCFEB3D65E9FF0EE33337BAFBDD6FA7DD666D66FFF9927DFF06FFECB3FFD7F16068E01C78063C031E01818EB18F8869DFF112040800001028309EC';
wwv_flow_imp.g_varchar2_table(3) := '761280E1865CC004081020404002E018204080000102C30924605700A26021408000010283094800061B70E112204080C0E802EFC62F0178D7C1BF040810204060280109C050C32D5802040810185D601FBF04602FE19500010204080C2420011868B085';
wwv_flow_imp.g_varchar2_table(4) := '4A80000102A30BBC8C5F02F0D2C23B0204081020308C80046098A11628010204088C2EF0387E09C0630DEF0910204080C02002128041065A980408102030BAC0ABF14B005EF5F08900010204080C212001186298054980000102A30B1CC62F013814F199';
wwv_flow_imp.g_varchar2_table(5) := '00010204080C202001186090854880000102A30BBC1EBF04E075136B0810204080C0E60524009B1F620112204080C0E802C7E297001C53B18E00010204086C5C4002B0F101161E010204088C2E703C7E09C071176B0910204080C0A60524009B1E5EC111';
wwv_flow_imp.g_varchar2_table(6) := '204080C0E802A7E297009C92B19E00010204086C584002B0E1C1151A010204088C2E703A7E09C0691B5B0810204080C0660524009B1D5A8111204080C0E802E7E297009CD3B18D00010204086C544002B0D1811516010204088C2E703E7E09C0791F5B09';
wwv_flow_imp.g_varchar2_table(7) := '10204080C0260524009B1C564111204080C0E802A5F825002521DB0910204080C0060524001B1C542111204080C0E802E5F825006523250810204080C0E60424009B1B520111204080C0E80235F14B006A94942140800001021B1390006C6C4085438000';
wwv_flow_imp.g_varchar2_table(8) := '0102A30BD4C52F01A873528A00010204086C4A4002B0A9E1140C010204088C2E501BBF04A0564A390204081020B0210109C0860653280408102030BA407DFC12807A2B250910204080C0660424009B194A8110204080C0E80297C42F01B8444B59020408';
wwv_flow_imp.g_varchar2_table(9) := '1020B0110109C0460652180408102030BAC065F14B002EF3529A00010204086C424002B089611404010204088C2E7069FC12804BC5942740800001021B1090006C6010854080000102A30B5C1EBF04E072337B102040800081EE052400DD0FA100081020';
wwv_flow_imp.g_varchar2_table(10) := '406074816BE297005CA3661F0204081020D0B98004A0F301D47D02040810185DE0BAF82500D7B9D98B0001020408742D2001E87AF8749E000102044617B8367E09C0B572F62340800001021D0B48003A1E3C5D2740800081D105AE8F5F0270BD9D3D0910';
wwv_flow_imp.g_varchar2_table(11) := '20408040B70212806E874EC7091020406074815BE29700DCA2675F0204081020D0A98004A0D381D36D02040810185DE0B6F82500B7F9D99B000102040874292001E872D8749A000102044617B8357E09C0AD82F62740800001021D0A48003A1C345D2640';
wwv_flow_imp.g_varchar2_table(12) := '800081D1056E8F5F0270BBA11A08102040804077021280EE864C870910204060748129E297004CA1A80E0204081020D0998004A0B301D35D02040810185D609AF82500D338AA85000102040874252001E86AB87496000102044617982A7E09C05492EA21';
wwv_flow_imp.g_varchar2_table(13) := '40800001021D0948003A1A2C5D2540800081D105A68B5F02309DA59A081020408040370212806E864A470910204060748129E397004CA9A92E0204081020D0898004A09381D24D02040810185D60DAF82500D37AAA8D000102040874212001E862987492';
wwv_flow_imp.g_varchar2_table(14) := '000102044617983A7E09C0D4A2EA2340800001021D0848003A18245D2440800081D105A68F5F0230BDA91A091020408040F3021280E68748070910204060748139E29700CCA1AA4E0204081020D0B88004A0F101D23D02040810185D609EF82500F3B8AA';
wwv_flow_imp.g_varchar2_table(15) := '950001020408342D2001687A78748E000102044617982B7E09C05CB2EA2540800001020D0B48001A1E1C5D2340800081D105E68B5F02309FAD9A091020408040B3021280668746C70810204060748139E39700CCA9AB6E0204081020D0A88004A0D181D1';
wwv_flow_imp.g_varchar2_table(16) := '2D02040810185D60DEF82500F3FAAA9D000102040834292001687258748A000102044617983B7E09C0DCC2EA2740800001020D0A48001A1C145D2240800081D105E68F5F0230BFB11608102040804073021280E68644870810204060748125E297002CA1';
wwv_flow_imp.g_varchar2_table(17) := 'AC0D0204081020D0988004A0B101D11D02040810185D6099F82500CB386B85000102040834252001686A387486000102044617582A7E09C052D2DA2140800001020D0948001A1A0C5D2140800081D105968B5F02B09CB596081020408040330212806686';
wwv_flow_imp.g_varchar2_table(18) := '42470810204060748125E397002CA9AD2D0204081020D0888004A09181D00D02040810185D60D9F82500CB7A6B8D0001020408342120016862187482000102044617583A7E09C0D2E2DA2340800001020D0848001A18045D2040800081D105968F5F02B0';
wwv_flow_imp.g_varchar2_table(19) := 'BCB9160910204080C0EA021280D58740070810204060748135E29700ACA1AE4D0204081020B0B2800460E501D03C010204088C2EB04EFC128075DCB54A800001020456159000ACCAAF7102040810185D60ADF825006BC96B970001020408AC2820015811';
wwv_flow_imp.g_varchar2_table(20) := '5FD30408102030BAC07AF14B00D6B3D7320102040810584D4002B01ABD860910204060748135E39700ACA9AF6D0204081020B0928004602578CD12204080C0E802EBC62F0158D75FEB040810204060150109C02AEC1A2540800081D105D68E5F02B0F608';
wwv_flow_imp.g_varchar2_table(21) := '689FC0C2026F3F7D67F7E44B5FDBFDE9FF7AF2B0DC3D796BE11E688E0081160424002D8C823E1058482093FF97EF27FF67F749C0BEC9BBAF3C7D4804B26DBFCE2B0102730BAC5FBF0460FD31D003028B08E44C3F93FFA9C6B22D654E6DB79E00816D0948';
wwv_flow_imp.g_varchar2_table(22) := '00B6359EA221705420137BCEF48F6E7CB4326552F6D12A6F09109841A0852A25002D8C823E10985120137A26F6DA265236FBD496578E00813E0524007D8E9B5E13A812C8449E09BDAAF0A342D927FB3E5AE52D01029309B4519104A08D71D00B02930B64';
wwv_flow_imp.g_varchar2_table(23) := '02CF447E6DC5D937755CBBBFFD0810685B4002D0F6F8E81D81AB0432716702BF6AE7473BA58ED4F56895B70408DC28D0CAEE12805646423F084C2490093B13F744D5ED5257EA9CAA3EF51020D0868004A08D71D00B02930864A2CE845D53D9B7BFFF3B76';
wwv_flow_imp.g_varchar2_table(24) := '596ACAA6CED45D5356190204CE09B4B34D02D0CE58E809819B04324167A2AEA92413FF477FE0CD5D96BCAFD92775A78D9AB2CA1020D0BE8004A0FD31D2430245814CCC99A08B05EF0B64C2CFC47FFFF6E1BFBCCFBA870F857FD246DA2A14B39900811302';
wwv_flow_imp.g_varchar2_table(25) := '2DAD9600B4341AFA42E00A814CC899986B76CD449F09FFB06CD665DBE1FA639FD356DA3CB6CD3A0204FA119000F433567A4AE035814CC499905FDB70644526F84CF447363DACCAB69479F850F8276DA6ED42319B09107845A0AD0F1280B6C6436F08540B';
wwv_flow_imp.g_varchar2_table(26) := '6402CE445CB34326F64CF0A5B22993B2A572D99EB6D387BCB71020D09F8004A0BF31D36302BB4CBC99806B2832A16762AF299B32299B7DF2BEB4A40FE94BA99CED0408EC76AD1948005A1B11FD215010C8849B89B750EC617326F24CE80F1F2EF827FB64';
wwv_flow_imp.g_varchar2_table(27) := 'DF9A5DD297F4A9A6AC320408B423200168672CF4844051E0EDA7EF3CFC619E62C1FB0299C03391DFBFBDEABFECFBE1EFFDFEAA7D9304A46F5585152230A4407B414B00DA1B133D2270542013EC97BFF4B5A3DB0E5766E2CE047EB8FED2CF1FFC9EEFDBA5';
wwv_flow_imp.g_varchar2_table(28) := 'AE9AFDD2B7F4B1A6AC320408AC2F2001587F0CF48040954026D89A8299B03371D794AD2993BA52674DD9F451125023A5CC68022DC62B01687154F489C081C093CA33FF5CF6CF847DB0FBCD1F5367EAAEA9E8EEC9D39A62CA1020B0B2800460E501D03C81';
wwv_flow_imp.g_varchar2_table(29) := '924026FF67F7F7FE4BE532414F71D9FF543BA93B6D9CDABE5F9FBEA6CFFBCF5E091068534002D0E6B8E815810781BB276FED32A13E7C28FCF3A10F7CB850E2F6CDB56DA4CFE9FBED2DAA810081B904240073C9AA97C08D029940F3747D4D356FFED00FEF';
wwv_flow_imp.g_varchar2_table(30) := 'DEF7DE376A8ADE54266DA4AD9A4AD2F7C450535619025B166835360940AB23A35F430B64E2CC045A839007F43231D7949DA24CDA4A9B357525060F05D648294360790109C0F2E65A245014C8C4592C745F2013711ED0BB7FBBE87F69336DD734EA970135';
wwv_flow_imp.g_varchar2_table(31) := '4ACA6C57A0DDC82400ED8E8D9E0D2A50FB005D26E04CC46B31A5EDF4A1A6FD3BBF0CA8615286C0A202128045B93546E0BCC05DE5437F997833019FAF6DFEADE943ED2F0312DBFC3DD20281B6045AEE8D04A0E5D1D1B7A1043241D65CFACF849B89B7159C';
wwv_flow_imp.g_varchar2_table(32) := 'DA9F0726B6C4D84ABFF583C0E8021280D18F00F1372190893113644D6732E1D6945BB24CEDCF0313A38702971C196DAD2BD076EB1280B6C747EF0611C8C458136AED4FF06AEA9AB24C7E1950DBB73C143865DBEA2240E03A0109C0756EF622309940CEFE';
wwv_flow_imp.g_varchar2_table(33) := '6B2ACB7DFF4CB43565D72893BEA58F356DD73EE858539732045A1568BD5F1280D64748FF362D90C9BFE6EC3F136B4BF7FD4F0D4AFA98BE9EDABE5FEF2F05EE25BC12584F4002B09EBD960717C8BDF09AC9BFB587FE4AC39624207D2E954BEC312895B39D';
wwv_flow_imp.g_varchar2_table(34) := '409F02EDF75A02D0FE18E9E146056AEF85D73E60D712536D9FEFFC7D8096864D5F061390000C36E0C26D43E0EEC95B551DC9E5F4DC5BAF2ADC50A1F4397D2F75C9AD809290EDBD0AF4D06F09400FA3A48F9B12C8E49FCBDFA5A03281E6727AA95CABDBD3';
wwv_flow_imp.g_varchar2_table(35) := '77B7025A1D1DFD22B0DB49001C05041616A899FCD3A54CA079ED79A9FD9B05B5B7437AB6D0F79104FA885502D0C738E9E5460472F65F134ACEFE6BCAF550A6F6EF03F869600FA3A98F5B1290006C6934C5D2B44026FF9AB3FF4CFE5B38FBDF0FC625CF03';
wwv_flow_imp.g_varchar2_table(36) := 'F855C05ECD6BCF02BDF45D02D0CB48E967F70235937FEE996F69F2DF0F5A624A6CFBCFA75EDD0A3825633D81E9052400D39BAA91C06B0239FB7F6DE59115B5F7CC8FECDAFCAADA9F06BA15D0FC50EAE059817E364A00FA192B3DED5420937FCDD97F2EFD';
wwv_flow_imp.g_varchar2_table(37) := '771A6255B7732BA0E67980FC34D0AD802A528508DC242001B889CFCE04CA02B5937F2E93976BEBBB449200B702FA1E43BD3F2FD0D35609404FA3A5AFDD09E4ECBFA6D3234CFE7B87DADB1CB576FB7ABD122070998004E0322FA509540BE43276EDD97F75';
wwv_flow_imp.g_varchar2_table(38) := 'A51B295873BB237631DC48C8C21842A0AF2025007D8D97DE7624F0ECAD778ABDCD4438D2D9FF1E2431D7DC0AB8F3FF15B027F34A60720109C0E4A42A24B0DBDD3D796B9733D892C51BEFFBB65291CD6EAFF955800702373BFC9B0CACB7A02400BD8D98FE';
wwv_flow_imp.g_varchar2_table(39) := '76215033F9E7EC3F0FC57511D00C9D4CEC3128557DE72A4089C8760257094800AE62B31381D30277F767FFA7B7BEDC92CBE02F3F8DF9AEC62057016A4DC75414751B02FDF54202D0DF98E971E302B567FF8D87B158F76AFE36404C3D10B8D89068681001';
wwv_flow_imp.g_varchar2_table(40) := '09C020032DCC65046ACE5473D9BBE6CC77991EAFDF4A6E05782070FD71D083DB047ADC5B02D0E3A8E973930299FC73A65AEA9CC9FF75210F04BE6E620D81B9052400730BAB9FC023819CFD3FFAE8ED73815C05A8B1B9F340E073312F6D09F4D91B09409F';
wwv_flow_imp.g_varchar2_table(41) := 'E3A6D78D09DC3DA9FBD99FB3FFD303179BD2AD803C10E85980D386B610B8444002708996B2046E10A839C3BDA1FA4DEC5A732BE0CE55804D8CF59682E835160940AF23A7DFCD08DC559EFDFFC11FFDDEEE13BFFDEB9633069FFACCEF14C7D55580229102';
wwv_flow_imp.g_varchar2_table(42) := '04AA042400554C0A11382D50F3E0DFE9BD6DB946E0CE55806BD8EC338B40BF954A00FA1D3B8DDA9F1600001000494441543D6F40E0EEFEECBF816E0CD7055701861B7201CF20200198015595E30838FB5F6FACEF5C05580F5FCB2F047A7E2301E879F4F4';
wwv_flow_imp.g_varchar2_table(43) := '7D55813B67FFABFABB0AB02ABFC637202001D8C0200A611D81B79F7E7D9D86B5FA42E0CE55801716DEAC21D0779B1280BEC74FEF5712B8BB3FFB7FF6F49D955AD7EC5E2063E0EF02EC35BC12B84C4002709997D20408342670E72A406323324E777A8F54';
wwv_flow_imp.g_varchar2_table(44) := '02D0FB08EAFF2A02A587FF7EE4CD9FD8FDC24FFDAA650283BFFE811F3C3BC6AE029CE5B191C0490109C0491A1B081C17B8BBBFFC7F7CCBCBB51FFCCE8FBCFCE0DD4D02FFF06FFE7871FF3B57018A460A4C2DD07F7D1280FEC750040B0BD49CFD7FE08DEF';
wwv_flow_imp.g_varchar2_table(45) := '5BB857DB6D2E96355701B62B203202F3084800E67155EB4605EE2ACEFE371AFAAA61D55D05786BD53E6A7C2C812D442B01D8C2288A613181D2D97F3AF2F73EF2A379B14C28507315A0666C26EC92AA08742F2001E87E0805B09440CDD97F1EFE5BAA3FA3';
wwv_flow_imp.g_varchar2_table(46) := 'B5537315C04F02473B2AD68A771BED4A00B6318EA26844C0D9FF7C03517515C0C380F30D809A37272001D8DC900A682E81D2256667FF73C9BFACF7437FF9FCAF2BFC24F0A59577F3096CA56609C05646521CB30AD45CFE77F63FEB103C545EF3F3CA676F';
wwv_flow_imp.g_varchar2_table(47) := 'F90B8D0F58FE215010900014806C26100167FF51587FA9B90DF0B6FF8F86F5076AD33DD84E701280ED8CA5486612A839FB9FA969D51E11283D0CF8ECE93B3B0F031E81B38AC0818004E000C44702D708B8FC7F8DDA75FBE42A4069CF3B0F0396886CBF52';
wwv_flow_imp.g_varchar2_table(48) := '604BBB4900B6349A629945C0E5FF59586FAAD45F06BC89CFCE041E0424000F0CFE21705CE0AEE22FFF39FB3F6E37E7DAD26D80B4ED3640142CD30A6CAB3609C0B6C653340B0BF8E9DFC2E0CF9BCB6D80D255803BB7019E6B7921705C400270DCC55A020F';
wwv_flow_imp.g_varchar2_table(49) := '02A5CBFF0F85FCB38A40E92A401E065CA5631ADDACC0D60293006C6D44C53399C0DD862EFF7FF1C9E777597EF1B77E6EB75F7EFA977E6C9765FFF9939FFBF82ECB6480335794AB00A526DC062809D93EB2800460E4D117FB4D02A54BD037553ED1CE99D0';
wwv_flow_imp.g_varchar2_table(50) := '33C1FFFCAFFDEC2ECBEF7FF1B3BBFDB26F62FFF9373EF52BBB2C490A7EE6977FB28B64A03406776E03EC87D9EBCD02DBAB4002B0BD3115D14402A5CBFFA53F4B3B5137AEAA26137F26F24CE899E02FAD2497CFB36FEA485D97EEBF5479B7019692D6CE16';
wwv_flow_imp.g_varchar2_table(51) := '0524005B1C5531DD2C70D7E9E5FF5CE6CFA49DC9FB6684E715A4AED4D97222F0BCAB475FDC0638CA62E585025B2C2E01D8E2A88A697681D2A5E7D93B70A4814CD0B9CC7F64D324AB9208A48D492A9BA8923C07501A8B3BB70126D256CDD60424005B1B51';
wwv_flow_imp.g_varchar2_table(52) := 'F14C22D0DBE5FF4CCC99A02709FE4C2569236D9D29B2F826B70116271FB0C16D862C01D8E6B88AEA06819A4BC62DFDF19F4CC899986F08F9A25DD356DABC68A7950BD78CE9CA5DD43C81C50524008B936BB07581D2FF9D6CE992F392F16522CE84BC649B';
wwv_flow_imp.g_varchar2_table(53) := '692B6DA6EDBC5F7BA9B90DB0761FB5DFB7C0567B2F01D8EAC88A6B3681569EFECF049C89B836D0EFFE8B7F6597E51FFFDD1FDF65F967FFE85FECB2E4FD473FF27776596AEB4AB9B49D870EF3BEF5C57300AD8F90FEAD21200158435D9B4D0B94EEFFB7D2';
wwv_flow_imp.g_varchar2_table(54) := 'F94CC0357DD94FFAFFE06FFDE82ECB777CEB77EDB2ECF7CDFB1FFCC047775992105C9208CCF9D0E1BE7F35AF9E03A85152E63A81EDEE2501D8EED88AEC0A819A7BC52DDCFFCFD97F4D7899FCF7937E4DF994B93411A8ED4BEA9E6BC96D8052DD35635BAA';
wwv_flow_imp.g_varchar2_table(55) := 'C376025B1290006C6934C572B3402FF7FF6BCEFE73269FC9FF5A942402A9A3B47F4D5F4A754CB1BDF46C46696CA7E8833AB627B0E58824005B1E5DB15D2CF0F6D3AF9FDDA785FBFF3567DC99B833819F0DA66263EAC8558452D19A3E95EAB8757B696C4A';
wwv_flow_imp.g_varchar2_table(56) := '637B6BFBF627D09B8004A0B711D3DF59059E3D7DE76CFD1FFCCE8F9CDDBEC4C69A33EE4CDC53F52557114A49C017FEE473533577753DA5B1298DEDD50DDB71C302DB0E4D02B0EDF115DD050235F7886BEE355FD0E42C4573F63F75C53FF4A1BF7DB6CAFC';
wwv_flow_imp.g_varchar2_table(57) := 'FF0DACFD8B809AB1A919E3B381DA4860430212800D0DA6506E1328DD232EDD63BEADF5BABD6B2EB54F79F6BFEF557E2950BA0AB02FBBE66B0B63B466FCDA9E5660EBB54900B63EC2E29B4CA0748F79B2866EA8688EB3FFDAEEFCE6EF7EACB6E86AE5FC3D';
wwv_flow_imp.g_varchar2_table(58) := '80D5E835DCA08004A0C141D1A57504DE2E3C00B84EAF5E6D75CD7BEDA5DB00AFF6749D4FA5BF07B04EAFB4DAA7C0F67B2D01D8FE188BB052E059E101C0167EFF5F0AE53BDFFFDDA522436F2F8DF1D038821F4E400230DC900BF898402F0F87E561BB63FD';
wwv_flow_imp.g_varchar2_table(59) := 'DFAFCBBDFAFDFBA95F4B7597FA36757F8ED5E741C0632AD65D2330C23E12801146598C45811E1E002C06A1C0838007011F18FC43A02820012812294060B76BE501C0D2E4F6E75FFBD3D986AB5477A96FB375ECA0E2D2587910F000CCC7230263AC92008C';
wwv_flow_imp.g_varchar2_table(60) := '31CEA22C08BCDDC10380851066DFFC675FF9D2EC6D4CD140E90F024DD1863A086C414002B0855114C3CD02CF0A0F00F632A97CE60BFFFD668B6B2B289D795F5BEFD4FB95C67AEAF6D4D79FC0283D96008C32D2E2BC49A0E6E1B29B1AA8DC79CD9FB97DFA';
wwv_flow_imp.g_varchar2_table(61) := '73FFADB297EB16AB19AB5E1EFA5C5752EB5B1790006C7D84C55714284D06ADDCDB2E06725FE04BFFE78F77A57BF5F7C52EFEEFB35FFC74719F967E26D9D3981561155858609CE62400E38CB5484F08947E017062B75556E7ECB634B9CD711BA074F6FF57';
wwv_flow_imp.g_varchar2_table(62) := 'FFD2F7AFE2A1510204AE1790005C6F67CF41045ABBB75DEA4FAE02FCE7FFF1F1C946A7E6ECFF23DFFB37266B6F8A8A4A463D257D5378A8A35E60A492128091465BAC4705DEEEEC17003597DA9304D44CDC47411EAD4C1DA5B3FF14AFE953CA2DB5941EDA';
wwv_flow_imp.g_varchar2_table(63) := 'EC6DCC9772D3CE58021280B1C65BB457089426932BAABC79971F79F3278A7564E2CE045E2C78A240AE22A48E139B5FACAEE9CB8BC2DE10685A60ACCE4900C61A6FD11E117856F80960EEBB1FD96DD555B567DC99C0FFC327FEFDEE9244200F1166F2CF55';
wwv_flow_imp.g_varchar2_table(64) := '849A206BFB5253D752654A63BE543FB443604D0109C09AFADA267083C0BFFC27FFB67AEFC7894092814CF2FB9DF33E4B26FD2CFFE9BF7E6C573BF9B77AF6DF62D2B6F7F6DAAEC0683D93008C36E2E27D45A0F413C0570A37F62193DCA5137012812C99E4';
wwv_flow_imp.g_varchar2_table(65) := '7365204BDE67C9A49FA536CCB4DDE3D9FF3EBE9EC77E1F835702B70848006ED1B3EFE6054A3FB95B1B20137026E2A5FB9136D3F6D2ED5ED25EEB6377492CCA2E21305E1B1280F1C65CC41B13C8449C0979A9B0D256DA5CAA3DED1020308F8004601E57B5';
wwv_flow_imp.g_varchar2_table(66) := '762250FA3D78E9F7E4AD8499093913F3DCFD491B696BEE7696A8BF34F64BF4411BED088CD81309C088A32EE64D0A6462CE043D577079E8306DCC55FFD4F5F692BC4D1DB7FA08D40A48006AA59423D0814026E85FF8A95FDD4D9908A4AED499870E3B20A8';
wwv_flow_imp.g_varchar2_table(67) := 'EEE2DB9DFD01A8EAC014BC4260CC5D2400638EBBA89F0B6C7512B83511C80374FB893F753DE7EAEAA5C53FE0D415A0CE6E5E4002B0F92116E02D02BD4F2299BC73F69E25137A964CEE59F62E79BF5F72993FCB3FFFFBFF7A977DF765BC12D8B2C0A8B149';
wwv_flow_imp.g_varchar2_table(68) := '00461D79710F2790093D4B26F72C490AB2E4FD7EC965FE2CC3E10898C08002128001075DC804081020B01718F7550230EED88B9C00010204061690000C3CF842274080C0E80223C72F011879F4C5BE7BD6E1FF13A061AB13283DCB501AFBBA569422D0AF';
wwv_flow_imp.g_varchar2_table(69) := '8004A0DFB1D37302040810B84960EC9D2500638FBFE80910204060500109C0A0032F6C0204088C2E307AFC1280D18F00F113204080C09002128021875DD0040810185D40FC1200C7008133025F7CF2F9335B6D6A59C0D8B53C3AFAD6828004A08551D087';
wwv_flow_imp.g_varchar2_table(70) := 'D504BEF93DDFB85ADB1A2640603D012DEF76120047010102430A48FE861C76413F1290003CC2F096000102044610106304240051B01020B039813FFCB3CF6D2E2601119852400230A5A6BA36276012D9DC900A88C00EC1BB021280771DFC4B8000010204';
wwv_flow_imp.g_varchar2_table(71) := '861290000C35DC822540602FF04DEFF90BFBB75E871210EC5E4002B097F03AA4804960C86117340102F70212807B04FF113825F0853FF120D9299BD6D71BBBD647689DFE69F5A58004E0A58577030A7CF3B7F84340030EBB900910B8179000DC23F88F00';
wwv_flow_imp.g_varchar2_table(72) := '81F104247FE38DF96E27E6C7021280C71ADE133810F8FD2F7EF6608D8FBD0818BB5E464A3FD7129000AC25AFDD2604BEC9FF174013E3B046278CFD1AEAEBB6A9F557052400AF7AF844E03501FFAF72AF9134BFC298353F443AD8808004A08141D085F504';
wwv_flow_imp.g_varchar2_table(73) := 'DE7EFACE7A8D6B7936819ABFE068EC67E36FB462DD3A1490001C8AF83C8C4026802F7FE96BC5786B269362250A342790B1CF31D05CC77488C04202128085A035D39640BEF83301D4F4CAEFC96B94FA2C936320C7429FBDD7EB4B04947D5D4002F0BA8935';
wwv_flow_imp.g_varchar2_table(74) := '1B17C8177EBEF8371EE6D0E15D92B4E558C831313498E0871490000C39ECE3069D2FFA7CE15F22E0E7649768B551F6D231CB319163A38DDEEBC5F4026A3C26200138A662DD2605F2059F2FFA4D0627A89B05726CE418B9B9221510E8444002D0C940E9E6';
wwv_flow_imp.g_varchar2_table(75) := '6D02F962CF17FCB5B5F859D9B572CBEF77CB58E518C9B1B27CAFB538A780BA8F0B48008EBB58BB21817CA1E78B7D4321DD14CA1F7FF50BBB5FFCAD9FDBFDCC2FFFE4EEA77FE9C7769FFCDCC76FAAAFB59D6FFDD5468E951C33ADC5A53F04A61690004C2D';
wwv_flow_imp.g_varchar2_table(76) := 'AABEA604F2459E2FF45B3B75EBA4726BFB53EEFFEF3EF6AF76B947FEECF9DF40F88D4FFDCA432290C460CA767AAE2BC74C8E9D9E63D0F7BD80D7530212805332D6772F902FF07C914F11C8254F954FD1DE5C759C3BDBFFC4A7FFE35CCD76596F8E9D1C43';
wwv_flow_imp.g_varchar2_table(77) := '5D765EA709540848002A9014E94F205FDCF902AFEDF987BFF7FB6B8B765D2E67FBA702C8558153DB7A5A5F4AD6BEFDFDDF511D4E8EA11C4BD53B28D89C800E9D1690009CB6B1A553817C61E78BBBB6FB6FFED00FEFDE78DFB79D2DBE95C9F16C901BD958';
wwv_flow_imp.g_varchar2_table(78) := '1AAB0F7DE0C3BB8C796DB83996724CD596578E402F0212805E464A3FAB04F2459D2FECAAC2F7853211BCEFBD6FECB2DC7F3CFBDF2D4F979FADD8C6C904CEDDE2D83792B1CE92B1DFAF2BBDE698CAB1552A677B6B02FA734E4002704EC7B6AE04F2059D2F';
wwv_flow_imp.g_varchar2_table(79) := 'EADA4E6702C844B02F5FBA34BCA50701F7318FF6FAF8564FC63EC740AD418EAD1C63B5E59523D0BA8004A0F511D2BF2A817C31E70BBAAAF07DA17CF16702B87FFBE2BFD26D80D2BDE5171579B39AC0A563946320C7426D87738CE558AB2DAFDCBA025A3F';
wwv_flow_imp.g_varchar2_table(80) := '2F200138EF636B0702F942CE17736D57F3859F2FFEC3F2A504A0746FF9B03E9F9717288DD1B131CEB19063A2B6B739D672CCD596578E40AB021280564746BFAA04F2459C2FE4AAC2F785F2459F2FFCFBB7AFFD776AFDE3829E0378ACD1D6FB9AB13935C6';
wwv_flow_imp.g_varchar2_table(81) := '599F63A336A21C7339F66ACB2BB78680364B0212809290EDCD0AE40B385FC4B51DCC177CBEE8CF95F71CC0399DB6B7959ED1288D6D8E8D1C23B551E6D8CB31585B5E3902AD0948005A1B11FDA912C8176FBE80AB0ADF17CA177BBEE0EFDF9EFDEFD825E2';
wwv_flow_imp.g_varchar2_table(82) := 'C73B5C7A8FF9F1BEDECF2B501A9BD2D8A677394672ACE47DCD926330C7624D59659615D05A594002503652A231817CE1E68BB7B65BF942CF177B4DF9D22451BAC75CD38632F30894C6A634B6FB5EE558C931B3FF5C7ACDB19863B254CE7602AD0948005A';
wwv_flow_imp.g_varchar2_table(83) := '1B11FD392B902FDA7CE19E2DF46863BEC8F385FE68D5D9B735656BEE359F6DC4C6C9056AC6A4666CF71D4BD91CCC16E23100001000494441543BFBCFA5D71C9339364BE56C5F4A403B350212801A25659A10C8176CBE686B3B932FF07C91D796DF972BDD';
wwv_flow_imp.g_varchar2_table(84) := '2BDE97F3DA8EC0ADF7FF8F45926327C7D0B16DC7D6E5D8CC317A6C9B75045A149000B4382AFA7454205FB047371C59992FEE7C811FD974F3AADFFCDD8FDD5C870A9615A8BDFC7FD8AB1C4339960ED79FFA7CC9317AAA0EEB6F1750439D8004A0CE49A995';
wwv_flow_imp.g_varchar2_table(85) := '059E7CE96BD53DC81776BEB8AB77382898BF157FB0EA958FA57BCDAF14F661118173FF2747B77620C7528EA9DA7A2E39566BEB548EC01C0212803954D539A9C0DD93B776CF9EBE535567BEA8F3855D55F844A19AFD6BEE399FA8DEEA89056AC6E283DFF3';
wwv_flow_imp.g_varchar2_table(86) := '7D37B59A6322C7564D25395673CCD69455660E0175D60A48006AA5945B45205FA4775F795AD576BEA0F3455D55B850A8F41C80DB0005C00537CF71FFFF58F7736CE5183BB6ED705D8ED91CBB87EB7D26D0928004A0A5D1D0975704F2059A2FD257569EF8';
wwv_flow_imp.g_varchar2_table(87) := '902FE67C419FD86CF586054A97FFAFBDFF7F8C2CC7588EB563DB0ED7E5D8F550E0A1CAFC9FB5502F2001A8B7527261817C81D634992FE47C31D794AD2D53F31C40CDA5E7DAF694BB4EA0660C6EBDFC7FD8B31C6B39E60ED71FFB9C87022501C764AC6B41';
wwv_flow_imp.g_varchar2_table(88) := '4002D0C228E8C36B0239FB7F6DE59115F9BF77CD17F2914D37AD4A9D6E03DC44B8C8CE4B5DFE3F0C26C7478EBDC3F5C73EDF3DA9BB85756C5FEB2E1550FE120109C0255ACA2E2270F7E4AD5DCDD97FBE80A73EBB7B1C60E92AC0E3B2DEAF23B0E4E5FFC3';
wwv_flow_imp.g_varchar2_table(89) := '0873ECE5183C5C7FF8390F05BA0A70A8E2730B0212801646411F2E16C8176FBE802FDE71C21DF273C09A4BD01336A9AA470235F6731F23A9BF74A5285DBE7315200CB32F1AB84C4002709997D2330BDC559CFDE70B375FBC33776597CBBC69EB5C3B7E0D';
wwv_flow_imp.g_varchar2_table(90) := '704E67DE6D6B5DFE3F8CEAA33FF0E6AE749CB80A70A8E6730B0212801646411F5E08D45CFA5FF2D27CA9AD5C0578D1796F161558F3F2FF61A0A5E324E5EF5C0508C38C8BAA2F1590005C2AA6FC6C0277F767FFA5CA73E93F67E6A5724B6EAFB914BD647F';
wwv_flow_imp.g_varchar2_table(91) := '4668EB939FFB7831CC25AE12ED3B9163D25580BD86D75E042400BD8CD400FDAC39FB5FF24B3DE4355FEC6E0344AAAD2589E2D23D72156069F157DBF3E9720109C0E566F69841A0E629E935BED4136AE98BDD6D80282DBB942EFF2FDB9B775BAB49163D0B';
wwv_flow_imp.g_varchar2_table(92) := 'F0AE957FDB109000B4310EC3F7E2D95BE5BFF5BFF4D9FF7E50F2C5BE7F7FEAD56D805332D3AF6FEDF2FFE308F340E0E3CFC7DEDF7916E018CB8DEBEC7E8D8004E01A35FB4C2E50BAFCBFD6D9FF3ED0D2FD5DB701F652EBBFAE7DACACDDFEFA23A007BD08';
wwv_flow_imp.g_varchar2_table(93) := '48007A19A9C1FB39E5DF73BF86B2E63680AB00D7C85EBE4F8B97FF1F47513A56DD0678AC35CD7BB55C272001B8CECD5E130ADC553CFD5F73197EC22EBD56554DFBA5DFA5BF56A915170BB47CF97F1F4C8E95D215A37D59AF04D6149000ACA9AFED0781B7';
wwv_flow_imp.g_varchar2_table(94) := '9F7EFDE1F5D43FAD5C522D7DA9B77E667ACAB7A7F525E3568E9592E99DE7004A44176C57F45A0109C0B572F69B4CE0D9D3F203809335764345A5DB00A9DA6D8028CCB3D49CFDCFD3F2E5B5968E955E8EF9CB23B7474F0212809E466B837DADF9F9DF5A4F';
wwv_flow_imp.g_varchar2_table(95) := 'FF1F72D75CDAF530E0A1DA749F6BCEFE5B3A564A91D71CFBA53A6CDFED185C2F2001B8DECE9E1308947EFED7DA25DDD2995DFE2680AB00131C180755F474F6BFEF7AE996D1BE9C57026B094800D692D76E9702AE02B43B6CAD9CFDEF858ABF06A8F8DB17';
wwv_flow_imp.g_varchar2_table(96) := 'FBBABC9E12B0FE160109C02D7AF61D52C05580E587BDE6F2FFF2BDD22281BE0524007D8F5FF7BD7FBBF00B80D259D41A00B90A506AD7B30025A1FAED3597FF5B3BFB4F74A563B774ECA70ECB79015B6F139000DCE667EF41054ACF26E459804169260FDB';
wwv_flow_imp.g_varchar2_table(97) := 'D9FFE4A42A24F02020017860F0CF5A02CF0A3F01AC39DB5EA3EF35679C3567AE6BF4BDA7366B0C6BC6A2A798F5B55640B95B052400B70ADA7F5881D253DEA533D761E12E08BC6458BA1273415393172D25AFA5E477F20EA990C0818004E000C44702B502';
wwv_flow_imp.g_varchar2_table(98) := 'A58701534FCD196CCA595E17A8B173F6FFBADB286BC479BB8004E07643350C2A90333C5701E61BFC9ECFFEE753513381E9042400D359AA6940015701E6197467FFF3B86EA756914C2120019842511DC30AD45E05F0D7012F3B449CFD5FE6A534816B0424';
wwv_flow_imp.g_varchar2_table(99) := '00D7A8D987C023819AAB00FE2EC023B0C2DB9AB3FF4215366F5C4078D3084800A67154CBC002355701F277015C05281F2499FC6BCEFE3DFC57B65482404940025012B29D408580AB001548131529FD85BD899A514DB3023A36958004602A49F50C2DE02A';
wwv_flow_imp.g_varchar2_table(100) := 'C0EDC35F7BF61FEBDB5B530301021200C7008189043EFA036F166BF22CC069A2D2A5FFECE9D27F14C65E443F9D8004603A4B3511D895FE329D67018E1F2439FB3FBEE5E5DA92EDCB92DE112050232001A851528640A540CE504B7F1CE8E77FED672B6B1B';
wwv_flow_imp.g_varchar2_table(101) := 'A758E9EC3FA6B11D4744A4C705AC9D52400230A5A6BA08DC0BD43C105873C67B5FD510FFD55878F06F884341900B0B48001606D7DCF605F2905ACE58CF459A335E3F0B7C572816EFBE3BFE6F2EFD3BFB3F6E33DA5AF14E2B200198D6536D041E046AAE02';
wwv_flow_imp.g_varchar2_table(102) := '782070B7AB39FB37F93F1C52FE2130B980046072521512D8ED72152067AEE72CF24060CD0478AE8E9EB725F69AB3FF9E63D4F72905D435B58004606A51F511782E903357B7029E631CBCE4F64769F2CF2E31CCAB850081E9052400D39BAA91C00B01B702';
wwv_flow_imp.g_varchar2_table(103) := '5E50BCF2A6E6F647E90ACA2B15FAB07901014E2F200198DE548D045E08E45640E92AC068B70272E93F31BF403AF22693BFB3FF23305611985040023021A6AA081C13A8B90A90CBE1B92C7E6CFF2DAD4B8C89B51493C9BF2434DA76F1CE2120019843559D';
wwv_flow_imp.g_varchar2_table(104) := '041E093CF9EA971F7D3AFDB6E6B2F8E9BDFBD8521BE31FFEEFCFF711905E12E8584002D0F1E0E97AFB0299C8FEE08F7EAFAAA3B92C9ECBE355853B2C94D812634DD76316BB9AB2CA6C5F4084F3084800E671552B815D26B04C649750E4F2782E935FB24F';
wwv_flow_imp.g_varchar2_table(105) := '0F65135362BBA4AFB18BE125FB284B8040BD8004A0DE4A4902D5029FFE9F9FDA6502ABDEE151C1DACBE48F7669FEEDB531C53096CD07A883330AA87A2E0109C05CB2EA1D52E0AB774F7699B0FEEF57FEFCEAF873993C97CBAFAEA0B11D134B62BAB65BB1';
wwv_flow_imp.g_varchar2_table(106) := 'FCC46FFFFA2EB6D7D6613F02045E179000BC6E620D81AB0432417DEA33BFB3CB847555058F76CAE5F24C9C8F5675F936312496293A1F5BB704A690ECAB0EBD9D4F4002309FAD9A0712C8C49409AA36E46F7ECF37168B66E2CCBDF362C1460BA4EF8961CA';
wwv_flow_imp.g_varchar2_table(107) := 'EEE59640ACA7AC535D04461590008C3AF2E29E4C20135226A6DA0A33F9BFF1DDDFBACB6B699F6BEF9D97EA5D62FBCFFFDACF169B89C177FDB53776EF7DFF7B8A65F705621DF3FD67AF5B1610DB9C0212803975D5BD79814C4499906A03CD4497C93FE5DF';
wwv_flow_imp.g_varchar2_table(108) := 'FB4679D2CBBDF35FFCAD9F4BF1AE96DA3EBFB4F81649405723ACB35B1090006C6114C5B08A401EF6BB74F27FEF1BDFF2A2AFDF747F1B2009C18B1527DE2409C8BDF4139B9B5B9DBEA6CFA58E1DC61E9BC375E7EA887DC6E05C19DBFA16D0FB79052400F3';
wwv_flow_imp.g_varchar2_table(109) := 'FAAA7D830279D82F13CF250FFB7DDBFD25FF4C70871C595733E9E55E7A26D6C3FD5BFB9C3EA6AFA57E25E6C47E582EEBB2ED70FDA9CF1903BF1038A5633D81F3021280F33EB612784520937F1EF6CBC4F3CA86331F32F9E76CFF54914C7AB9177E6AFB7E';
wwv_flow_imp.g_varchar2_table(110) := '7D26D63C58B7FFDCDAEBAD93FF3E9E78C46CFFB9E6356392DB31356595E945403FE7169000CC2DACFECD086482C944531B5026F53CE0766EF2DFD755F33C40CAE6C1BA5693802428E96369C9045F2A13B3D8C5B05476BF3DB7043246FBCF5E0910382F20';
wwv_flow_imp.g_varchar2_table(111) := '0138EF632B8107814C2C99601E3E54FC93896BFF805B45F15D26BCDA4BDF2DFE32A0F6A1BF4BCFEC6358EB12E78C51C62AEF2D7D0BE8FDFC021280F98DB5D0B94026944C2CB56164C2CAC4555B7E5F2E67C6D977FFF9D46B1EB0CBE5F653DB975E9FBEA4';
wwv_flow_imp.g_varchar2_table(112) := '4FA576135B129D52B9C3EDB52EFBFD325619B3FD67AF04081C1790001C77B196C083401EF6CB84F2F0A1E29F4C7299B02A8A1E2D927D73F5E0E8C6472B73B93D13EFA355ABBC4D1FD29752E353B8A48E523BFBED19B38CDDFEB3D7DE04F477090109C012';
wwv_flow_imp.g_varchar2_table(113) := 'CADAE84E200FFB6502B9F461BF4CE0B7065B7BF520136F2EBDAFF14C40DA4CDBE94329DE243453B8A48E4B92808C9D5F089446C7F691052400238FBED88F0A64F2CFC37E99408E1638B232F7B6AFB9BC7DA4AA8755A9EFE14DE19F5C7ACF83813913CF92';
wwv_flow_imp.g_varchar2_table(114) := '89B9B0CBD59B5377964CFC69336DD754569BD0D4D49524A0D6665F5FC6D22D81BD461FAF7AB98C8004601967AD742290892213466D7773769BA7D5A79CFCD376EABBE46C3767E2593231FFF42FFDD8EED492BACF2DA7F6CBFAD49DA576E24F3B97C490F2';
wwv_flow_imp.g_varchar2_table(115) := '354B6C621EFB9AF229935B0219DBBCB71020F0AE8004E05D07FF12D86582C844514B910968CAB3DBC37673B63BC7047AD8CE5C9FD3F7C43057FDB14F1BB5F5676C33C6B5E5955B4B40BB4B0948009692D64ED30299183241D47632134F26A0DAF2D796CB';
wwv_flow_imp.g_varchar2_table(116) := '049AB6AEDD7FADFDD2E7F47DEEF6D346DAAA6D27639CB1AE2DAF1C812D0B4800B63CBA62AB12C8C37E9918AA0ADF17CA849389E7FEED22FFA5ADB4B94863133492BEA6CF1354555545DA4A9B5585EF0B65AC33E6F76FFDD7A0802E2D27200158CE5A4B8D';
wwv_flow_imp.g_varchar2_table(117) := '09E461BF4C04973EEC970967E950D2E62593DCD2FDDBB7973EA6AFFBCF4BBDA6CDB45DDB5EC6DC2F046AB594DBAA800460AB232BAEB30299FCF3B05F2682B3059F6FCCFDFE3C7D9E07D09EAF5AFCE5D2496EC90EEE7DD2C725DB7DDC56DACE183D5E577A';
wwv_flow_imp.g_varchar2_table(118) := '9F63C02D8192D292DBB5B5A4800460496D6D3521902FFC7CF1D77626935BEEF7AF39F9EFFB9A492E4FC0E76C37FDDAAF5FEB357DC8A4DB8A4FC6283EE957AD496E09E498A82DAF1C81AD084800B63292E2A812C8177DBEF0AB0ADF17CA449BC9EDFE6D53';
wwv_flow_imp.g_varchar2_table(119) := 'FF251148BF32D9A58F99F0B2CCDDC9B49125937E96F42193EEDCED5E5A7FFA1597DAFD724CE4D8A82DAFDC3C026A5D564002B0ACB7D65614C8177CBEE86BBB900924136D6DF9B5CAA58F99F0B2242138B794FA786EDF6C4B1B5932E96729D5B7E6F6B864';
wwv_flow_imp.g_varchar2_table(120) := '0C6BFB906323C7486D79E508F42E2001E87D04F5BF4A200FFBE50BBEAAF07DA14C1C9940EEDFFAAF63818C61C6B236841C2339566ACB2B37A580BA961690002C2DAEBD4505F2B05FBED06B1FF64BE772693B1347DE5BFA17C8585E9204E458F10B81FEC7';
wwv_flow_imp.g_varchar2_table(121) := '5D0465010940D948894E0532F9E761BF7CA1D784B0BFB7DDFAA5ED9A5894795520494012BB57D79EFF9463C72D81F346536E55D7F2021280E5CDB5B88040BEB8F3055EDB5426FFFDBDEDDA7D94EB4B20895D9E63C858D7F63CB704722CD596578E404F02';
wwv_flow_imp.g_varchar2_table(122) := '12809E464B5F8B0239EBCF25FF7C71170B3F2F90CBC399FC9F7FF4B271818C75C6BC36CC1C4B92805AAD6BCBD96F0D0109C01AEADA9C5C603FF1E7ACBFF6927F3A9189209787F3DE328E40C63C635F1B7192803C172011A81553AE070109400FA3A48FAF';
wwv_flow_imp.g_varchar2_table(123) := '0964C2CF92B3FD2C974EFCA93013402682BCB78C2790B1CF317049E4FB4420C75C92812C390E2FA943D9D705AC59474002B08EBB562B0572D6756CC9849F2567FB592AAB7B512C0F84650278B1C29B2105720C5C9A04042AC75C92812C390E8F1DA35997';
wwv_flow_imp.g_varchar2_table(124) := 'B21602AD0A48005A1D19FD9A45200F8065F2CF0361B334A0D2EE049204E498E8AEE39BE9B040D6129000AC25AFDDC50532F9E701303B94D9F30000084F4944415493FFE2F4CD37986322BF10B8E66A40F3C1E92081130212801330566F4B205FEC99FCB7';
wwv_flow_imp.g_varchar2_table(125) := '159568A616C8D5801C2B53D7ABBED302B6AC27200158CF5ECB0B08E4AC3F9777F3C5BE40739AD880408E958763E6FDEFD940344220705A400270DAC69605043241CFD14CEACD9778CEFA7379778E367AAC332EA7FAEDCCF7A54C8E99240231C9F272CB74';
wwv_flow_imp.g_varchar2_table(126) := 'EFE6AA77BA1E2E519336D6149000ACA9AFEDDD7BDF98EE2C2B935B1613FFE903EB9C7726BCD37B8EB925260FCBFDD580A927ECD43BA6AAA85B119000B4321283F623675AD73C7C95897EBF64C2CF92B3FD2CA97350CE62D8B139F48E63FC8A3B0F5C2093';
wwv_flow_imp.g_varchar2_table(127) := '7596D8C52AC94096D865B98426E553C725FB6CB5ACB8D6159000ACEBAFF5E702FB2FD77CC1D62C99E8F74B26B52CCFABF25221F0D83B8EFC2AD09E178955FCB2C42E4BCD31BB2F93F2A9E379755E08AC262001588D5EC3040810185940EC6B0B4800D61E';
wwv_flow_imp.g_varchar2_table(128) := '01ED132040800081150424002BA06B92000102A30B887F7D0109C0FA63A007040810204060710109C0E2E41A244080C0E802E26F414002D0C228E803010204081058584002B030B8E608102030BA80F8DB109000B4310E7A418000010204161590002CCA';
wwv_flow_imp.g_varchar2_table(129) := 'AD310204088C2E20FE56042400AD8C847E102040800081050524000B626B8A000102A30B88BF1D0109403B63A127040810204060310109C062D41A224080C0E802E26F494002D0D268E80B010204081058484002B010B46608102030BA80F8DB129000B4';
wwv_flow_imp.g_varchar2_table(130) := '351E7A438000010204161190002CC2AC110204088C2E20FED6042400AD8D88FE102040800081050424000B206B82000102A30B88BF3D0109407B63A247040810204060760109C0ECC41A204080C0E802E26F514002D0E2A8E81301020408109859400230';
wwv_flow_imp.g_varchar2_table(131) := '33B0EA09102030BA80F8DB149000B4392E7A45800001020466159000CCCAAB720204088C2E20FE56052400AD8E8C7E1120408000811905240033E2AA9A000102A30B88BF5D010940BB63A367040810204060360109C06CB42A264080C0E802E26F594002';
wwv_flow_imp.g_varchar2_table(132) := 'D0F2E8E81B0102040810984940023013AC6A09102030BA80F8DB169000B43D3E7A47800001020466119000CCC2AA520204088C2E20FED6052400AD8F90FE1120408000811904240033A0AA92000102A30B88BF7D010940FB63A487040810204060720109';
wwv_flow_imp.g_varchar2_table(133) := 'C0E4A42A244080C0E802E2EF414002D0C328E9230102040810985840023031A8EA08102030BA80F8FB109000F4314E7A498000010204261590004CCAA9320204088C2E20FE5E042400BD8C947E122040800081090524001362AA8A000102A30B88BF1F01';
wwv_flow_imp.g_varchar2_table(134) := '09403F63A5A7040810204060320109C064942A224080C0E802E2EF494002D0D368E92B0102040810984840023011A46A08102030BA80F8FB129000F4355E7A4B8000010204261190004CC2A8120204088C2E20FEDE042400BD8D98FE1220408000810904';
wwv_flow_imp.g_varchar2_table(135) := '24001320AA82000102A30B88BF3F0109407F63A6C70408102040E0660109C0CD842A204080C0E802E2EF514002D0E3A8E9330102040810B85140027023A0DD09102030BA80F8FB149000F4396E7A4D80000102046E129000DCC467670204088C2E20FE5E';
wwv_flow_imp.g_varchar2_table(136) := '052400BD8E9C7E1320408000811B04240037E0D995000102A30B88BF5F010940BF63A7E70408102040E06A0109C0D57476244080C0E802E2EF594002D0F3E8E93B0102040810B852400270259CDD08102030BA80F8FB169000F43D7E7A4F8000010204AE';
wwv_flow_imp.g_varchar2_table(137) := '1290005CC566270204088C2E20FEDE052400BD8FA0FE1320408000812B04240057A0D985000102A30B88BF7F010940FF632802020408102070B18004E062323B102040607401F16F414002B0855114030102040810B8504002702198E2040810185D40FC';
wwv_flow_imp.g_varchar2_table(138) := 'DB1090006C631C454180000102042E1290005CC4A530010204461710FF560424005B1949711020408000810B0424001760294A800081D105C4BF1D0109C076C652240408102040A05A4002504DA520010204461710FF960424005B1A4DB1102040800081';
wwv_flow_imp.g_varchar2_table(139) := '4A010940259462040810185D40FCDB1290006C6B3C45438000010204AA042400554C0A112040607401F16F4D4002B0B511150F0102040810A810900054202942800081D105C4BF3D0109C0F6C654440408102040A028200128122940800081D105C4BF45';
wwv_flow_imp.g_varchar2_table(140) := '0109C01647554C0408102040A02020012800D94C800081D105C4BF4D0109C036C755540408102040E0AC8004E02C8F8D040810185D40FC5B1590006C7564C5458000010204CE084800CEE0D844800081D105C4BF5D0109C076C756640408102040E0A480';
wwv_flow_imp.g_varchar2_table(141) := '04E0248D0D040810185D40FC5B1690006C7974C54680000102044E0848004EC0584D800081D105C4BF6D0109C0B6C757740408102040E0A88004E0288B95040810185D40FC5B1790006C7D84C54780000102048E0848008EA05845800081D105C4BF7D01';
wwv_flow_imp.g_varchar2_table(142) := '09C0F6C758840408102040E0350109C06B2456102040607401F18F202001186194C54880000102040E04240007203E122040607401F18F21200118639C454980000102045E119000BCC2E103010204461710FF2802128051465A9C0408102040E0918004';
wwv_flow_imp.g_varchar2_table(143) := 'E01186B7040810185D40FCE3084800C6196B91122040800081170212801714DE102040607401F18F2420011869B4C54A80000102049E0B48009E4378214080C0E802E21F4B400230D6788B9600010204083C0848001E18FC43800081D105C43F9A800460';
wwv_flow_imp.g_varchar2_table(144) := 'B411172F0102040810B8179000DC23F88F000102A30B887F3C0109C078632E620204081020B09300380808102030BC008011052400238EBA980910204060780109C0F08700000204461710FF9802128031C75DD40408102030B8800460F00340F804088C';
wwv_flow_imp.g_varchar2_table(145) := '2E20FE51052400A38EBCB80910204060680109C0D0C32F780204461710FFB802128071C75EE40408102030B0800460E0C1173A0102A30B887F640109C0C8A32F76020408101856400230ECD00B9C0081D105C43FB6C0FF070000FFFFFF00A33900000006';
wwv_flow_imp.g_varchar2_table(146) := '494441540300A41CC600FCF7CFE00000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24286232688081857106)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(24286233943095857107)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/security/authorizations/is_owner
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(26973579374501308493)
,p_name=>'Is Owner'
,p_static_id=>'is-owner'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', wwv_flow_string.join(wwv_flow_t_varchar2(
    'declare',
    '  l_count number;',
    'begin',
    '  select count(*) into l_count',
    '    from app_admins',
    '   where username = upper(:APP_USER)',
    '     and role in (''DEV'',''OWNER'')',
    '     and active = ''Y'';',
    '  return l_count > 0;',
    'end;')))).to_clob
,p_error_message=>'Only the shop owner can open this page.'
,p_version_scn=>'SH256:VTluHIERGEXkr7as8zRSuO0hUEyjQ81qnlknshGSOPg'
,p_caching=>'BY_USER_BY_SESSION'
,p_created_on=>wwv_flow_imp.dz('20261224175011Z')
,p_updated_on=>wwv_flow_imp.dz('20261224175011Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/security/authorizations/is_shop_admin
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(25692684962152688982)
,p_name=>'IS Shop Admin '
,p_static_id=>'is-shop-admin'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return upper(:APP_USER) = upper(''owner@example.com'');')).to_clob
,p_version_scn=>'SH256:QbLV0bAmPQTtzN7dktx1_67LcxSagQd7Cq4q6mllupY'
,p_caching=>'BY_USER_BY_SESSION'
,p_created_on=>wwv_flow_imp.dz('20261219173112Z')
,p_updated_on=>wwv_flow_imp.dz('20261219173112Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_processes/set_shop
begin
wwv_flow_imp_shared.create_flow_process(
 p_id=>wwv_flow_imp.id(27046941488167963323)
,p_process_sequence=>1
,p_process_point=>'BEFORE_HEADER'
,p_process_name=>'Set Shop'
,p_static_id=>'set-shop'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  if apex_authentication.is_authenticated then',
'    select shop_id into :G_SHOP_ID',
'      from shops',
'     where owner_username = upper(:APP_USER)',
'       and status = ''ACTIVE'';',
'  else',
'    select shop_id into :G_SHOP_ID',
'      from shops',
'     where shop_code = lower(nvl(:G_SHOP_CODE, ''smartprint''))',
'       and status = ''ACTIVE'';',
'  end if;',
'exception',
'  when no_data_found then',
'    :G_SHOP_ID := null;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_version_scn=>'SH256:SkO1xYoQ6DFjHTYqHOJHk2aQc_CgH76KxR_UKMCzjIk'
,p_created_on=>wwv_flow_imp.dz('20261225093240Z')
,p_updated_on=>wwv_flow_imp.dz('20261225093240Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/logic/application_items/g_shop_code
begin
wwv_flow_imp_shared.create_flow_item(
 p_id=>wwv_flow_imp.id(27046627245436945568)
,p_name=>'G_SHOP_CODE'
,p_version_scn=>'SH256:Cp8RnBvgsxsLcZOFIGRJAkFyyVmXiChbfVPPKr3eE3o'
,p_created_on=>wwv_flow_imp.dz('20261225092942Z')
,p_updated_on=>wwv_flow_imp.dz('20261225092942Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/logic/application_items/g_shop_id
begin
wwv_flow_imp_shared.create_flow_item(
 p_id=>wwv_flow_imp.id(27046630222694947266)
,p_name=>'G_SHOP_ID'
,p_protection_level=>'I'
,p_version_scn=>'SH256:SV0Q1kJ6wSm3D6F5JGqsadc6xm_1WwLf_qr3-rODsaE'
,p_created_on=>wwv_flow_imp.dz('20261225092959Z')
,p_updated_on=>wwv_flow_imp.dz('20261225092959Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24286242468995857126)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(24286242468995857126)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(24286243122998857127)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(24286242766029857127)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(24286234239290857109)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(24286229171089857095)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174028Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24891130681161735486)
,p_short_name=>'Admin Dashboard'
,p_static_id=>'admin-dashboard'
,p_link=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>3
,p_created_on=>wwv_flow_imp.dz('20261216163441Z')
,p_updated_on=>wwv_flow_imp.dz('20261216163441Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(25730598378705433593)
,p_short_name=>'Check Status'
,p_static_id=>'check-status'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
,p_created_on=>wwv_flow_imp.dz('20261219193518Z')
,p_updated_on=>wwv_flow_imp.dz('20261219193518Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(26704430270829743099)
,p_parent_id=>wwv_flow_imp.id(24891130681161735486)
,p_short_name=>'Expenses'
,p_static_id=>'expenses'
,p_link=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>6
,p_created_on=>wwv_flow_imp.dz('20261223141344Z')
,p_updated_on=>wwv_flow_imp.dz('20261223141344Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24286229308068857095)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(26763676194914548121)
,p_short_name=>'Our Services'
,p_static_id=>'our-services'
,p_link=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>7
,p_created_on=>wwv_flow_imp.dz('20261223173008Z')
,p_updated_on=>wwv_flow_imp.dz('20261223173008Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(26956849423442485197)
,p_short_name=>'Paper Stock'
,p_static_id=>'paper-stock'
,p_link=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10
,p_created_on=>wwv_flow_imp.dz('20261224153258Z')
,p_updated_on=>wwv_flow_imp.dz('20261224153258Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(27118742605490890181)
,p_short_name=>'Register'
,p_static_id=>'register'
,p_link=>'f?p=&APP_ID.:20:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>20
,p_created_on=>wwv_flow_imp.dz('20261225174028Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174028Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(26972004253425697983)
,p_short_name=>'Shop Settings'
,p_static_id=>'shop-settings'
,p_link=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>11
,p_created_on=>wwv_flow_imp.dz('20261224175253Z')
,p_updated_on=>wwv_flow_imp.dz('20261224175253Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24286363260513865176)
,p_short_name=>'Upload'
,p_static_id=>'upload'
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20261214212034Z')
,p_updated_on=>wwv_flow_imp.dz('20261214212034Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(24286230017547857097)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>3296857793218795781
,p_default_page_template=>4075783602716660119
,p_default_dialog_template=>2103835248774687739
,p_error_template=>2104585595298951431
,p_printer_friendly_template=>4075783602716660119
,p_login_template=>2104585595298951431
,p_default_button_template=>4075790603270660137
,p_default_region_template=>4075786578761660127
,p_default_chart_template=>4075786578761660127
,p_default_form_template=>4075786578761660127
,p_default_reportr_template=>4075786578761660127
,p_default_wizard_template=>4075786578761660127
,p_default_menur_template=>2534890969069732905
,p_default_listr_template=>4075786578761660127
,p_default_irr_template=>2103954283454391425
,p_default_report_template=>2542081983073888486
,p_default_label_template=>1612549609962752680
,p_default_menu_template=>4075790987805660140
,p_default_list_template=>4075788786379660133
,p_default_top_nav_list_temp=>2530182346535839887
,p_default_side_nav_list_temp=>2471166859590295591
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2129856781885180476
,p_default_dialogr_template=>4504868307683981366
,p_default_option_label=>1612549609962752680
,p_default_required_label=>1612549789555753698
,p_default_navbar_list_template=>2850970698196720012
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.2/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4075791579648660165,2000,'universal-theme',8842.262)
,p_version_scn=>'SH256:7DUXP8DodOp5dhJ4ZijsJHYMAuDec3PQCD87xg8ohzY'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261220181634Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(24286228429807857093)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(24286228761564857094)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/shared_components/security/authentications/shop_login
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(27124492602421398251)
,p_name=>'Shop Login'
,p_static_id=>'shop-login'
,p_scheme_type=>'NATIVE_CUSTOM'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'authentication_function', 'ps_auth.login',
  'enable_legacy_attributes', 'N')).to_clob
,p_invalid_session_type=>'LOGIN'
,p_post_auth_process=>'ps_auth.post_login'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:_-eLh3eSeAQGjLIn2LdfYW2wBNrbtaybThisIrc57p8'
,p_created_on=>wwv_flow_imp.dz('20261225180256Z')
,p_updated_on=>wwv_flow_imp.dz('20261225180701Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20261214211913Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261214211913Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Smart Print Shop'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'// Our Services button in the banner only (not in the side menu)',
'var st = Array.from(document.querySelectorAll("a")).find(function (a) {',
'  return a.textContent.trim() === "Check Status" && !a.closest("#t_Body_nav");',
'});',
'if (st) {',
'  var s = st.cloneNode(true);',
'  s.textContent = "Our Services";',
'  s.href = "f?p=&APP_ID.:7:&APP_SESSION.";',
'  s.removeAttribute("onclick");',
'  st.after(s);',
'}',
'',
'// Make the 3 step boxes clickable (title, target page)',
'[["Upload", 2], ["Choose & Pay", 2], ["Get Token", 4]].forEach(function (step) {',
'  var title = Array.from(document.querySelectorAll(".t-Body-content *")).find(function (el) {',
'    return el.children.length === 0 && el.textContent.trim() === step[0];',
'  });',
'  if (!title) return;',
'  var card = title.parentElement;',
'  card.style.cursor = "pointer";',
'  card.addEventListener("click", function () {',
'    location.href = "f?p=&APP_ID.:" + step[1] + ":&APP_SESSION.";',
'  });',
'});'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'body { background:#f4f6fb; }',
'.t-Body-contentInner { max-width:960px; margin:0 auto; }',
'.ps-hero { text-align:center; padding:48px 20px; border-radius:18px; color:#fff;',
'  background:linear-gradient(135deg,#2c3e50,#4ca1af); }',
'.ps-hero h1 { margin:0 0 10px; font-size:2.4rem; color:#fff; }',
'.ps-hero p { margin:0 auto 24px; max-width:560px; font-size:1.15rem; opacity:.95; }',
'.ps-btns { display:flex; gap:12px; justify-content:center; flex-wrap:wrap; }',
'.ps-btn { padding:14px 30px; border-radius:12px; font-weight:700; text-decoration:none; font-size:1.05rem; }',
'.ps-btn-main { background:#fff; color:#2c3e50; }',
'.ps-btn-alt { background:transparent; color:#fff; border:2px solid #fff; }',
'.ps-steps { display:flex; gap:16px; margin:24px 0; flex-wrap:wrap; }',
'.ps-step { flex:1; min-width:220px; background:#fff; border-radius:16px; padding:24px 18px;',
'  text-align:center; box-shadow:0 2px 12px rgba(0,0,0,.08); }',
'.ps-num { width:44px; height:44px; line-height:44px; margin:0 auto 10px; border-radius:50%;',
'  background:#4ca1af; color:#fff; font-weight:700; font-size:1.2rem; }',
'.ps-step h3 { margin:0 0 6px; }',
'.ps-step p { margin:0; color:#555; }',
'.ps-rates { background:#fff; border-radius:16px; padding:20px 24px; max-width:420px;',
'  margin:0 auto 24px; box-shadow:0 2px 12px rgba(0,0,0,.08); }',
'.ps-rates h3 { margin:0 0 12px; text-align:center; }',
'.ps-rate-row { display:flex; justify-content:space-between; padding:8px 0; border-bottom:1px solid #eee; }',
'.ps-rate-row:last-child { border-bottom:none; }',
'.t-Body-title, .t-HeroRegion { display:none; }'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261225092052Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736582019270074410)
,p_plug_name=>'Home Content'
,p_static_id=>'new'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="ps-hero">',
unistr('  <h1>\D83D\DDA8\FE0F Smart Print Shop</h1>'),
'  <p>Upload your file, pay online or at shop, and collect your prints. No WhatsApp, no waiting.</p>',
'  <div class="ps-btns">',
'    <a class="ps-btn ps-btn-main" href="f?p=&APP_ID.:2:&SESSION.">Upload &amp; Print</a>',
'    <a class="ps-btn ps-btn-alt" href="f?p=&APP_ID.:4:&SESSION.">Check Status</a>',
'  </div>',
'</div>',
'',
'<div class="ps-steps">',
'  <div class="ps-step"><div class="ps-num">1</div><h3>Upload</h3><p>Choose your PDF, JPG, PNG or DOCX file.</p></div>',
'  <div class="ps-step"><div class="ps-num">2</div><h3>Choose &amp; Pay</h3><p>Select copies, color and paper. See the price instantly.</p></div>',
'  <div class="ps-step"><div class="ps-num">3</div><h3>Get Token</h3><p>Show your token at the shop and collect your prints.</p></div>',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261220184614Z')
,p_updated_on=>wwv_flow_imp.dz('20261220185305Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736582163195074411)
,p_plug_name=>'Our Rates'
,p_static_id=>'new_1'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'  l_html clob;',
'begin',
'  l_html := ''<div class="ps-rates"><h3>Our Rates (per page)</h3>'';',
'  for r in (select paper_size,',
'                   decode(color_mode,''BW'',''Black & White'',''Color'') as mode_name,',
'                   rate',
'              from print_rates',
'             order by paper_size, color_mode) loop',
'    l_html := l_html || ''<div class="ps-rate-row"><span>''',
'              || apex_escape.html(r.paper_size || '' - '' || r.mode_name)',
'              || ''</span><b>Rs '' || r.rate || ''</b></div>'';',
'  end loop;',
'  l_html := l_html || ''</div>'';',
'  return l_html;',
'end;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_created_on=>wwv_flow_imp.dz('20261220185747Z')
,p_updated_on=>wwv_flow_imp.dz('20261220185826Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26972948095699715108)
,p_plug_name=>'New'
,p_static_id=>'new_2'
,p_title=>'Admin Panel'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div style="display:flex;flex-wrap:wrap;gap:12px;justify-content:center">',
unistr('  <a class="adm" href="f?p=&APP_ID.:3:&APP_SESSION.">\D83D\DCCA Dashboard</a>'),
unistr('  <a class="adm" href="f?p=&APP_ID.:5:&APP_SESSION.">\20B9 Manage Rates</a>'),
unistr('  <a class="adm" href="f?p=&APP_ID.:6:&APP_SESSION.">\D83E\DDFE Expenses</a>'),
unistr('  <a class="adm" href="f?p=&APP_ID.:10:&APP_SESSION.">\D83D\DCC4 Paper Stock</a>'),
unistr('  <a class="adm" href="f?p=&APP_ID.:11:&APP_SESSION.">\2699\FE0F Shop Settings</a>'),
'</div>',
'<style>',
'  .adm{padding:14px 22px;border-radius:12px;background:#1e1b4b;color:#fff;font-weight:600}',
'  .adm:hover{background:#4f46e5;color:#fff;text-decoration:none}',
'</style>'))
,p_plug_display_condition_type=>'USER_IS_NOT_PUBLIC_USER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261225090818Z')
,p_updated_on=>wwv_flow_imp.dz('20261225090818Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736586068168074450)
,p_plug_name=>'Quick Search'
,p_static_id=>'quick-search'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'  l_html clob;',
'',
'  procedure card(p_page number, p_title varchar2, p_icon varchar2, p_words varchar2) is',
'  begin',
'    l_html := l_html',
'      || ''<a class="qs-card" href="'' || apex_escape.html_attribute(apex_page.get_url(p_page => p_page))',
'      || ''" data-k="'' || lower(p_title || '' '' || p_words) || ''" ''',
'      || ''style="display:block;padding:18px;border-radius:14px;background:#fff;color:#2c3e50;''',
'      || ''text-align:center;text-decoration:none;box-shadow:0 4px 12px rgba(0,0,0,.10)">''',
'      || ''<div style="font-size:30px">'' || p_icon || ''</div><b>'' || p_title || ''</b></a>'';',
'  end;',
'begin',
'  l_html := ''<div style="max-width:900px;margin:0 auto 20px">''',
unistr('    || ''<input id="qsBox" type="search" autocomplete="off" placeholder="\D83D\DD0D Search... (upload, status, aadhaar)" '''),
'    || ''style="width:100%;padding:14px 18px;font-size:16px;border-radius:30px;border:2px solid #4a9fac;''',
'    || ''background:#fff;color:#333">''',
'    || ''<p id="qsNone" style="display:none;text-align:center">Kuch nahi mila.</p>''',
'    || ''<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));gap:14px;margin-top:14px">'';',
'',
unistr('  card(2, ''Upload & Print'', ''\D83D\DCE4'', ''print file pdf xerox photo'');'),
unistr('  card(4, ''Check Status'', ''\D83D\DD0E'', ''token order queue'');'),
unistr('  card(7, ''Our Services'', ''\D83C\DFDB\FE0F'', ''government aadhaar pan passport certificate income caste domicile ration 7/12 scholarship'');'),
'',
'  if apex_authentication.is_authenticated then',
unistr('    card(3,  ''Admin Dashboard'', ''\D83D\DCCA'', ''orders income profit'');'),
unistr('    card(5,  ''Manage Rates'', ''\20B9'', ''price rate'');'),
unistr('    card(6,  ''Expenses'', ''\D83E\DDFE'', ''kharcha bill'');'),
unistr('    card(10, ''Paper Stock'', ''\D83D\DCC4'', ''sheets restock'');'),
'  else',
unistr('    card(9999, ''Admin Login'', ''\D83D\DD10'', ''owner sign in'');'),
'  end if;',
'',
'  l_html := l_html || ''</div></div>'' || q''~',
'<script>',
'(function(){',
'  var box = document.getElementById("qsBox");',
'  var cards = Array.from(document.querySelectorAll(".qs-card"));',
'  var first = null;',
'  box.addEventListener("input", function(){',
'    var q = box.value.trim().toLowerCase();',
'    first = null;',
'    cards.forEach(function(c){',
'      var ok = c.dataset.k.indexOf(q) > -1;',
'      c.style.display = ok ? "block" : "none";',
'      c.style.outline = "";',
'      if (ok && q && !first) { first = c; c.style.outline = "3px solid #4a9fac"; }',
'    });',
'    document.getElementById("qsNone").style.display = q && !first ? "block" : "none";',
'  });',
'  box.addEventListener("keydown", function(e){',
'    if (e.key === "Enter") {',
'      e.preventDefault();',
'      if (first) { window.location.href = first.href; }',
'    }',
'  });',
'})();',
'</script>~'';',
'',
'  return l_html;',
'end;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_display_condition_type=>'NEVER'
,p_created_on=>wwv_flow_imp.dz('20261224173007Z')
,p_updated_on=>wwv_flow_imp.dz('20261225091218Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24286241847603857124)
,p_plug_name=>'Smart Print Shop'
,p_static_id=>'smart-print-shop'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Upload'
,p_alias=>'UPLOAD'
,p_step_title=>'Upload'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'body, .t-Body { background: linear-gradient(160deg,#eef2ff,#fdf2f8) !important; }',
'.t-Body-contentInner { max-width:760px; margin:0 auto; }',
'.t-NavigationBar { display:none; }',
'.t-Header-branding { background:#1e1b4b !important; }',
'',
'.t-Region { border-radius:20px; border:none; box-shadow:0 12px 32px rgba(30,27,75,.12); overflow:hidden; }',
'',
'.hero { text-align:center; padding:32px 16px; border-radius:18px; color:#fff;',
'  background:linear-gradient(135deg,#4f46e5,#9333ea,#db2777); }',
'.hero h1 { color:#fff; font-size:2.2rem; font-weight:800; margin:0 0 8px; }',
'.hero p { margin:0 0 16px; font-size:1.05rem; }',
'.steps span { display:inline-block; margin:4px; padding:6px 16px;',
'  border-radius:30px; background:rgba(255,255,255,.2); font-weight:600; }',
'',
'.apex-item-text, .apex-item-select, .apex-item-number { border-radius:10px; }',
'.t-Form-fieldContainer { margin-bottom:14px; }',
'input[type="radio"] { accent-color:#7c3aed; }',
'',
'.t-Button--hot, .t-Button--primary { border-radius:14px; padding:12px 28px; font-weight:700; }',
'.t-Button--hot { background:linear-gradient(135deg,#4f46e5,#db2777) !important;',
'  color:#fff !important; border:0; min-height:52px; font-size:1.1rem; }'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261214212034Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261225094642Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24286846820827908427)
,p_plug_name=>'Payment'
,p_static_id=>'payment'
,p_title=>'Place your print order'
,p_parent_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>80
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<h3>Pay Rs <span id="pay-amt"></span></h3>',
'<a id="pay-link" class="t-Button t-Button--hot" href="#">Pay Now (UPI app)</a>',
'<p>After paying in your UPI app, press the <b>Upload</b> button below. The shopkeeper will confirm your payment.</p>'))
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>':P2_PAY_MODE = ''ONLINE'''
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261219072826Z')
,p_updated_on=>wwv_flow_imp.dz('20261220183344Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24286845888124908417)
,p_plug_name=>'Token Display'
,p_static_id=>'token-display'
,p_title=>'Your Token'
,p_parent_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>100
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div style="text-align:center;padding:24px;background:#e8f7ee;border:2px solid #2e9e5b;border-radius:16px;">',
'  <div style="font-size:1rem;color:#2e9e5b;line-height:1.4;">Your Token Number</div>',
'  <div style="font-size:4rem;font-weight:700;color:#1b6b3a;line-height:1.2;margin:8px 0;">&P2_TOKEN.</div>',
'  <div style="font-size:1.2rem;line-height:1.4;">Amount: <b>Rs &P2_PAID_AMOUNT.</b></div>',
'  <div style="margin-top:6px;line-height:1.4;">Please remember this number or take a screenshot.</div>',
'</div>'))
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P2_TOKEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261218083742Z')
,p_updated_on=>wwv_flow_imp.dz('20261220183403Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24286844266113908401)
,p_plug_name=>'Upload File'
,p_static_id=>'upload-file'
,p_title=>'Upload File'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214214312Z')
,p_updated_on=>wwv_flow_imp.dz('20261214214312Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736581930623074409)
,p_plug_name=>'Welcome'
,p_static_id=>'welcome'
,p_title=>'Welcome'
,p_parent_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>1
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="hero">',
unistr('  <h1>\D83D\DDA8\FE0F Smart Print Shop</h1>'),
'  <p>Upload your file and collect your print. No WhatsApp number needed.</p>',
'  <div class="steps"><span>1. Upload</span><span>2. Pay</span><span>3. Get Token</span></div>',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261220182026Z')
,p_updated_on=>wwv_flow_imp.dz('20261225090249Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25736583321286074423)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24286845888124908417)
,p_button_name=>'TRACK_ORDER'
,p_static_id=>'track-order'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Track My Order'
,p_button_redirect_url=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.::P4_TOKEN:&P2_TOKEN.'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>'P2_TOKEN'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261222175948Z')
,p_updated_on=>wwv_flow_imp.dz('20261225081710Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24286844712279908406)
,p_button_sequence=>90
,p_button_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_button_name=>'UPLOAD'
,p_static_id=>'upload'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Upload'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261215032504Z')
,p_updated_on=>wwv_flow_imp.dz('20261220183300Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286846190029908420)
,p_name=>'P2_AMOUNT'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_prompt=>'Total Amount (Rs)'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261218223211Z')
,p_updated_on=>wwv_flow_imp.dz('20261225081151Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286844533496908404)
,p_name=>'P2_COLOR'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_item_default=>'BW'
,p_prompt=>'Print Type'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>'STATIC:Black & White;BW,Color;COLOR'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1',
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261215031634Z')
,p_updated_on=>wwv_flow_imp.dz('20261219135729Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286844498297908403)
,p_name=>'P2_COPIES'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_item_default=>'1'
,p_prompt=>'Copies'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214214615Z')
,p_updated_on=>wwv_flow_imp.dz('20261214214615Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286844361243908402)
,p_name=>'P2_FILE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_prompt=>'Choose File'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_FILE'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'allow_copy_paste', 'N',
  'allow_multiple_files', 'N',
  'display_as', 'INLINE',
  'file_types', '.pdf,.docx,.jpg,.jpeg,.png',
  'max_file_size', '20000',
  'purge_file_at', 'SESSION',
  'storage_type', 'APEX_APPLICATION_TEMP_FILES')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214214312Z')
,p_updated_on=>wwv_flow_imp.dz('20261214214312Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286846099570908419)
,p_name=>'P2_PAGES'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_item_default=>'1'
,p_prompt=>'Pages'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'min_value', '1',
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261218222838Z')
,p_updated_on=>wwv_flow_imp.dz('20261220183030Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286846726666908426)
,p_name=>'P2_PAID_AMOUNT'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261219071025Z')
,p_updated_on=>wwv_flow_imp.dz('20261219071025Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286844690175908405)
,p_name=>'P2_PAPER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_item_default=>'A4'
,p_prompt=>'Paper Size'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:A4;A4,A3;A3'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261215032236Z')
,p_updated_on=>wwv_flow_imp.dz('20261215032236Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286846664144908425)
,p_name=>'P2_PAY_MODE'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_item_default=>'OFFLINE'
,p_prompt=>'Payment'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>'STATIC:Pay Now (UPI);ONLINE,Pay at Shop;OFFLINE'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1',
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261219061338Z')
,p_updated_on=>wwv_flow_imp.dz('20261220183244Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286844839389908407)
,p_name=>'P2_TOKEN'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261215033353Z')
,p_updated_on=>wwv_flow_imp.dz('20261215033353Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26972947643990715104)
,p_name=>'P2_UPI_ID'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_source=>'select setting_value from shop_settings where setting_key = ''UPI_ID'''
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261224193545Z')
,p_updated_on=>wwv_flow_imp.dz('20261224193545Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26972947840845715106)
,p_name=>'P2_UPI_NAME'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_source=>'select setting_value from shop_settings where setting_key = ''UPI_ID'''
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261224193715Z')
,p_updated_on=>wwv_flow_imp.dz('20261224193715Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286846950529908428)
,p_name=>'P2_UTR'
,p_item_sequence=>76
,p_item_plug_id=>wwv_flow_imp.id(24286844266113908401)
,p_prompt=>'UPI Transaction ID (UTR) after payment'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_display_when_type=>'NEVER'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261219132612Z')
,p_updated_on=>wwv_flow_imp.dz('20261225094504Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(25736581791396074407)
,p_validation_name=>'File required'
,p_static_id=>'file-required'
,p_validation_sequence=>100
,p_validation=>'P2_FILE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Please choose a file to upload.'
,p_when_button_pressed=>wwv_flow_imp.id(24286844712279908406)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261220061038Z')
,p_updated_on=>wwv_flow_imp.dz('20261220061038Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(24286848224986908441)
,p_validation_name=>'UTR already used'
,p_static_id=>'utr-already-used'
,p_validation_sequence=>90
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from print_jobs',
' where utr = trim(:P2_UTR)',
'   and :P2_PAY_MODE = ''ONLINE'''))
,p_validation_type=>'NOT_EXISTS'
,p_error_message=>'This UTR is already used. Please enter your own payment''s UTR.'
,p_when_button_pressed=>wwv_flow_imp.id(24286844712279908406)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261219172425Z')
,p_updated_on=>wwv_flow_imp.dz('20261219172425Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(24286847032719908429)
,p_validation_name=>'UTR required'
,p_static_id=>'utr-required'
,p_validation_sequence=>80
,p_validation=>':P2_PAY_MODE != ''ONLINE'' OR REGEXP_LIKE(TRIM(:P2_UTR), ''^[0-9]{12}$'')'
,p_validation2=>'PLSQL'
,p_validation_type=>'EXPRESSION'
,p_error_message=>'Pay first, then enter your 12-digit UPI Transaction ID (numbers only).'
,p_validation_condition_type=>'NEVER'
,p_when_button_pressed=>wwv_flow_imp.id(24286844712279908406)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261219132741Z')
,p_updated_on=>wwv_flow_imp.dz('20261220172843Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(24286846449223908423)
,p_name=>'Calculate Amount'
,p_static_id=>'calculate-amount'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_COPIES,P2_COLOR,P2_PAPER,P2_PAGES'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261219053915Z')
,p_updated_on=>wwv_flow_imp.dz('20261225093855Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24286846574157908424)
,p_event_id=>wwv_flow_imp.id(24286846449223908423)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_name=>'Get Amount'
,p_static_id=>'get-amount'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'items_to_return', 'P2_AMOUNT',
  'items_to_submit', 'P2_COPIES,P2_COLOR,P2_PAPER,P2_PAGES',
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'declare',
    '  l_rate number;',
    'begin',
    '  select max(rate)',
    '    into l_rate',
    '    from print_rates',
    '   where shop_id = :G_SHOP_ID',
    '     and upper(trim(paper_size)) = upper(trim(:P2_PAPER))',
    '     and upper(trim(color_mode)) = upper(trim(:P2_COLOR));',
    '',
    '  :P2_AMOUNT := nvl(to_number(:P2_PAGES), 1)',
    '              * nvl(to_number(:P2_COPIES), 1)',
    '              * l_rate;',
    'end;')),
  'show_processing', 'N',
  'suppress_change_event', 'N')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261219053915Z')
,p_updated_on=>wwv_flow_imp.dz('20261225093855Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24286848108110908440)
,p_event_id=>wwv_flow_imp.id(24286846449223908423)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var amt  = (apex.item("P2_AMOUNT").getValue() || "0").toString().trim();',
    'var upi  = (apex.item("P2_UPI_ID").getValue() || "").replace(/\s+/g, "");',
    'var shop = (apex.item("P2_UPI_NAME").getValue() || "Smart Print Shop").trim();',
    '',
    'var amtEl  = document.getElementById("pay-amt");',
    'var linkEl = document.getElementById("pay-link");',
    '',
    'if (amtEl) {',
    '  amtEl.textContent = amt;',
    '}',
    '',
    'if (linkEl && upi) {',
    '  linkEl.href =',
    '    "upi://pay?pa=" + encodeURIComponent(upi) +',
    '    "&pn=" + encodeURIComponent(shop) +',
    '    "&am=" + encodeURIComponent(amt) +',
    '    "&cu=INR&tn=Print%20Order";',
    '}')))).to_clob
,p_created_on=>wwv_flow_imp.dz('20261219170117Z')
,p_updated_on=>wwv_flow_imp.dz('20261224193953Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(24286847151694908430)
,p_name=>'Toggle Payment'
,p_static_id=>'toggle-payment'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_PAY_MODE'
,p_condition_element=>'P2_PAY_MODE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'ONLINE'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261219134459Z')
,p_updated_on=>wwv_flow_imp.dz('20261219134459Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24286847443351908433)
,p_event_id=>wwv_flow_imp.id(24286847151694908430)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(24286846820827908427)
,p_created_on=>wwv_flow_imp.dz('20261219134459Z')
,p_updated_on=>wwv_flow_imp.dz('20261219134459Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24286847578855908434)
,p_event_id=>wwv_flow_imp.id(24286847151694908430)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide_1'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_UTR'
,p_created_on=>wwv_flow_imp.dz('20261219134459Z')
,p_updated_on=>wwv_flow_imp.dz('20261219134459Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24286847294089908431)
,p_event_id=>wwv_flow_imp.id(24286847151694908430)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(24286846820827908427)
,p_created_on=>wwv_flow_imp.dz('20261219134459Z')
,p_updated_on=>wwv_flow_imp.dz('20261219134459Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24286847334070908432)
,p_event_id=>wwv_flow_imp.id(24286847151694908430)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show_1'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_UTR'
,p_created_on=>wwv_flow_imp.dz('20261219134459Z')
,p_updated_on=>wwv_flow_imp.dz('20261219134459Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24286845421040908413)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save File'
,p_static_id=>'save-file_1'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'  l_rate   number;',
'  l_amount number;',
'  l_job_id print_jobs.job_id%type;',
'  l_file   apex_application_temp_files%rowtype;',
'begin',
'  if :G_SHOP_ID is null then',
'    raise_application_error(-20000, ''Shop not found or not active.'');',
'  end if;',
'',
'  if nvl(to_number(:P2_PAGES), 1) < 1 or nvl(to_number(:P2_COPIES), 1) < 1 then',
'    raise_application_error(-20002, ''Pages and copies must be 1 or more.'');',
'  end if;',
'',
'  select max(rate)',
'    into l_rate',
'    from print_rates',
'   where shop_id = :G_SHOP_ID',
'     and upper(trim(paper_size)) = upper(trim(:P2_PAPER))',
'     and upper(trim(color_mode)) = upper(trim(:P2_COLOR));',
'',
'  if l_rate is null then',
'    raise_application_error(-20003, ''Rate not found for this paper and color.'');',
'  end if;',
'',
'  l_amount := nvl(to_number(:P2_PAGES), 1) * nvl(to_number(:P2_COPIES), 1) * l_rate;',
'',
'  select *',
'    into l_file',
'    from apex_application_temp_files',
'   where name = :P2_FILE;',
'',
'  insert into print_jobs',
'    (shop_id, file_name, mime_type, file_blob, copies, color_mode,',
'     paper_size, pages, amount, payment_mode)',
'  values',
'    (:G_SHOP_ID, l_file.filename, l_file.mime_type, l_file.blob_content,',
'     nvl(to_number(:P2_COPIES), 1), :P2_COLOR, :P2_PAPER,',
'     nvl(to_number(:P2_PAGES), 1), l_amount, :P2_PAY_MODE)',
'  returning job_id into l_job_id;',
'',
'  update print_jobs',
'     set token_no = to_char(l_job_id)',
'   where job_id = l_job_id;',
'',
'  :P2_TOKEN := to_char(l_job_id);',
'  :P2_PAID_AMOUNT := l_amount;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(24286844712279908406)
,p_process_success_message=>'Upload successful! Your token number is: &P2_TOKEN.'
,p_internal_uid=>24286845421040908413
,p_created_on=>wwv_flow_imp.dz('20261218072416Z')
,p_updated_on=>wwv_flow_imp.dz('20261225094642Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/pages/page_00003
begin
wwv_flow_imp_page.create_page(
 p_id=>3
,p_name=>'Admin Dashboard'
,p_alias=>'ADMIN-DASHBOARD'
,p_step_title=>'Admin Dashboard'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.cs-card { text-align:center; padding:18px; border-radius:14px; font-size:1rem; }',
'.cs-card b { display:block; font-size:1.5rem; margin-bottom:4px; }',
'.cs-wait { background:#fff7e6; border:2px solid #f0a020; color:#8a5a00; }',
'.cs-ok { background:#e8f7ee; border:2px solid #2e9e5b; color:#1b6b3a; }',
'.cs-bad { background:#fdecec; border:2px solid #d9534f; color:#8a1f1c; }'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(25692684962152688982)
,p_protection_level=>'C'
,p_page_component_map=>'25'
,p_created_on=>wwv_flow_imp.dz('20261216163441Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223144038Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24891132510921735607)
,p_plug_name=>'Admin Dashboard'
,p_static_id=>'admin-dashboard'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select "JOB_ID",',
'       "FILE_NAME",',
'       "MIME_TYPE",',
'       sys.dbms_lob.getlength( "FILE_BLOB" ) "FILE_BLOB",',
'       "COPIES",',
'       "COLOR_MODE",',
'       "PAPER_SIZE",',
'       "PAGES",',
'       "AMOUNT",',
'       "PAYMENT_MODE",',
'       "UTR",',
'       "STATUS",',
'       "UPLOADED_AT",',
'       "TOKEN_NO",',
'       case',
'         when "STATUS" = ''VERIFY''  then ''Confirm Payment''',
'         when "STATUS" = ''PENDING'' then ''Mark as Printed''',
'       end as "MARK_PRINTED",',
'       case',
'         when "STATUS" = ''VERIFY'' then ''Reject''',
'       end as "REJECT"',
'  from "PRINT_JOBS"',
' order by "TOKEN_NO" desc'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261216163445Z')
,p_updated_on=>wwv_flow_imp.dz('20261219201611Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24891132620401735607)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>24891132620401735607
,p_created_on=>wwv_flow_imp.dz('20261216163445Z')
,p_updated_on=>wwv_flow_imp.dz('20261219201611Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24286847773897908436)
,p_db_column_name=>'AMOUNT'
,p_display_order=>40
,p_column_identifier=>'M'
,p_column_label=>'Amount'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261219163702Z')
,p_updated_on=>wwv_flow_imp.dz('20261219163702Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24891137975279735841)
,p_db_column_name=>'COLOR_MODE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Color Mode'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261216163445Z')
,p_updated_on=>wwv_flow_imp.dz('20261216163445Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24891137557678735840)
,p_db_column_name=>'COPIES'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Copies'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261216163445Z')
,p_updated_on=>wwv_flow_imp.dz('20261216163445Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24891137139851735838)
,p_db_column_name=>'FILE_BLOB'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'File Blob'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DOWNLOAD:PRINT_JOBS:FILE_BLOB:JOB_ID::MIME_TYPE:FILE_NAME:::inline:Preview'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261216163445Z')
,p_updated_on=>wwv_flow_imp.dz('20261218142302Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24891136379634735835)
,p_db_column_name=>'FILE_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'File Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261216163445Z')
,p_updated_on=>wwv_flow_imp.dz('20261216163445Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24891135724763735832)
,p_db_column_name=>'JOB_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Job ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261216163445Z')
,p_updated_on=>wwv_flow_imp.dz('20261216163445Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24286845640149908415)
,p_db_column_name=>'MARK_PRINTED'
,p_display_order=>20
,p_column_identifier=>'K'
,p_column_label=>'Mark Printed'
,p_column_link=>'f?p=&APP_ID.:3:&SESSION.:MARK_PRINTED:&DEBUG.::P3_JOB_ID:#JOB_ID#'
,p_column_linktext=>'#MARK_PRINTED#'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261218075022Z')
,p_updated_on=>wwv_flow_imp.dz('20261218080603Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24891136791645735836)
,p_db_column_name=>'MIME_TYPE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Mime Type'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261216163445Z')
,p_updated_on=>wwv_flow_imp.dz('20261216163445Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24286847607406908435)
,p_db_column_name=>'PAGES'
,p_display_order=>30
,p_column_identifier=>'L'
,p_column_label=>'Pages'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261219163702Z')
,p_updated_on=>wwv_flow_imp.dz('20261219163702Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24891138382021735842)
,p_db_column_name=>'PAPER_SIZE'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Paper Size'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261216163445Z')
,p_updated_on=>wwv_flow_imp.dz('20261216163445Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24286847864356908437)
,p_db_column_name=>'PAYMENT_MODE'
,p_display_order=>50
,p_column_identifier=>'N'
,p_column_label=>'Payment Mode'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261219163702Z')
,p_updated_on=>wwv_flow_imp.dz('20261219163702Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24286848900720908448)
,p_db_column_name=>'REJECT'
,p_display_order=>70
,p_column_identifier=>'P'
,p_column_label=>'Reject'
,p_column_link=>'f?p=&APP_ID.:3:&SESSION.:REJECT_JOB:&DEBUG.:3:P3_JOB_ID:#JOB_ID#'
,p_column_linktext=>'#REJECT#'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261219201109Z')
,p_updated_on=>wwv_flow_imp.dz('20261219201611Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24891138781148735844)
,p_db_column_name=>'STATUS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261216163445Z')
,p_updated_on=>wwv_flow_imp.dz('20261216163445Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24891139580998735847)
,p_db_column_name=>'TOKEN_NO'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Token No'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261216163445Z')
,p_updated_on=>wwv_flow_imp.dz('20261216163445Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24891139108057735845)
,p_db_column_name=>'UPLOADED_AT'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Uploaded At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261216163445Z')
,p_updated_on=>wwv_flow_imp.dz('20261216163445Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24286847922920908438)
,p_db_column_name=>'UTR'
,p_display_order=>60
,p_column_identifier=>'O'
,p_column_label=>'Utr'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261219163702Z')
,p_updated_on=>wwv_flow_imp.dz('20261219163702Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24891302142498742135)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'JOB_ID:FILE_NAME:MIME_TYPE:FILE_BLOB:COPIES:COLOR_MODE:PAPER_SIZE:STATUS:UPLOADED_AT:TOKEN_NO'
,p_created_on=>wwv_flow_imp.dz('20261216163548Z')
,p_updated_on=>wwv_flow_imp.dz('20261216163548Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24891129997665735474)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24286229171089857095)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261216163441Z')
,p_updated_on=>wwv_flow_imp.dz('20261216163441Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736583565350074425)
,p_plug_name=>'Business Summary'
,p_static_id=>'business-summary'
,p_title=>'Business Summary'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'  l_html  clob;',
'  l_now   date := cast(systimestamp at time zone ''Asia/Kolkata'' as date);',
'  l_month number;',
'  l_year  number;',
'  l_pct   number;',
'  l_color varchar2(10);',
'begin',
'  select nvl(sum(case when trunc(d, ''MM'') = trunc(l_now, ''MM'') then amount end), 0),',
'         nvl(sum(case when trunc(d, ''YYYY'') = trunc(l_now, ''YYYY'') then amount end), 0)',
'    into l_month, l_year',
'    from (select amount,',
'                 cast(from_tz(sale_date, ''UTC'') at time zone ''Asia/Kolkata'' as date) as d',
'            from sales_history);',
'',
'  l_html := ''<div style="display:flex;flex-wrap:wrap;gap:14px;margin-bottom:18px">''',
'    || ''<div style="flex:1;min-width:200px;padding:18px;border-radius:14px;color:#fff;background:#283593">''',
unistr('    || ''\D83D\DCC5 This Month Income<div style="font-size:28px;font-weight:700">\20B9'''),
'    || to_char(l_month, ''FM99G99G990D00'') || ''</div></div>''',
'    || ''<div style="flex:1;min-width:200px;padding:18px;border-radius:14px;color:#fff;background:#4527a0">''',
unistr('    || ''\D83C\DFC6 This Year Income<div style="font-size:28px;font-weight:700">\20B9'''),
'    || to_char(l_year, ''FM99G99G990D00'') || ''</div></div></div>''',
'    || ''<div style="display:flex;flex-wrap:wrap;gap:14px">'';',
'',
'  for s in (select paper_size, stock_sheets, min_alert from paper_stock order by paper_size) loop',
'    l_pct   := greatest(0, least(100, round(s.stock_sheets / 500 * 100)));',
'    l_color := case when s.stock_sheets <= s.min_alert then ''#c62828'' else ''#2e7d32'' end;',
'',
'    l_html := l_html',
'      || ''<div style="flex:1;min-width:220px;padding:18px;border-radius:14px;background:#fff;color:#333;''',
'      || ''box-shadow:0 4px 12px rgba(0,0,0,.10)">''',
unistr('      || ''<div style="font-size:16px">\D83D\DCC4 '' || apex_escape.html(s.paper_size) || '' Paper</div>'''),
'      || ''<div style="font-size:28px;font-weight:700;color:'' || l_color || ''">''',
'      || s.stock_sheets || '' sheets</div>''',
'      || ''<div style="height:10px;border-radius:5px;background:#e0e0e0;margin:10px 0">''',
'      || ''<div style="height:10px;border-radius:5px;width:'' || l_pct || ''%;background:'' || l_color || ''"></div></div>''',
unistr('      || case when s.stock_sheets <= s.min_alert then ''\26A0\FE0F LOW STOCK! Order paper now.'' else ''\2705 Stock OK'' end'),
'      || ''</div>'';',
'  end loop;',
'',
'  return l_html || ''</div>'';',
'end;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_created_on=>wwv_flow_imp.dz('20261222190106Z')
,p_updated_on=>wwv_flow_imp.dz('20261223144038Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736581877013074408)
,p_plug_name=>'New'
,p_static_id=>'new'
,p_title=>'Admin Tools'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>4
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'<a href="f?p=&APP_ID.:5:&SESSION." class="t-Button t-Button--hot">Manage Rates</a>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261220113014Z')
,p_updated_on=>wwv_flow_imp.dz('20261220113014Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736583645475074426)
,p_plug_name=>'Restock Paper'
,p_static_id=>'restock-paper'
,p_title=>'Restock Paper'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222192721Z')
,p_updated_on=>wwv_flow_imp.dz('20261222192721Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736584179555074431)
,p_plug_name=>'This Month Profit'
,p_static_id=>'this-month-profit'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'  l_month   date := trunc(cast(systimestamp at time zone ''Asia/Kolkata'' as date), ''MM'');',
'  l_income  number;',
'  l_expense number;',
'  l_profit  number;',
'',
'  function card(p_label varchar2, p_value number, p_color varchar2) return varchar2 is',
'  begin',
'    return ''<div style="flex:1;min-width:180px;padding:20px;border-radius:14px;color:#fff;''',
'        || ''box-shadow:0 4px 12px rgba(0,0,0,.15);background:'' || p_color || ''">''',
'        || ''<div style="font-size:15px">'' || p_label || ''</div>''',
unistr('        || ''<div style="font-size:30px;font-weight:700">\20B9'''),
'        || to_char(p_value, ''FM99G99G990D00'') || ''</div></div>'';',
'  end;',
'begin',
'  select nvl(sum(amount), 0) into l_income from sales_history',
'   where trunc(cast(from_tz(sale_date, ''UTC'') at time zone ''Asia/Kolkata'' as date), ''MM'') = l_month;',
'',
'  select nvl(sum(amount), 0) into l_expense from expenses',
'   where trunc(expense_date, ''MM'') = l_month;',
'',
'  l_profit := l_income - l_expense;',
'',
'  return ''<div style="display:flex;flex-wrap:wrap;gap:16px">''',
unistr('      || card(''\D83D\DCB0 Income'', l_income, ''#1565c0'')'),
unistr('      || card(''\D83E\DDFE Expense'', l_expense, ''#ef6c00'')'),
unistr('      || card(case when l_profit < 0 then ''\D83D\DCC9 Net Loss'' else ''\D83D\DCC8 Net Profit'' end,'),
'              abs(l_profit),',
'              case when l_profit < 0 then ''#c62828'' else ''#2e7d32'' end)',
'      || ''</div>'';',
'end;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_created_on=>wwv_flow_imp.dz('20261223143307Z')
,p_updated_on=>wwv_flow_imp.dz('20261223143520Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(24286849146939908450)
,p_name=>'Today'
,p_static_id=>'today'
,p_title=>'Today'
,p_template=>4075786578761660127
,p_display_sequence=>5
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select count(*) as total_orders,',
'       count(case when status = ''VERIFY''  then 1 end) as awaiting_payment,',
'       count(case when status = ''PENDING'' then 1 end) as in_queue,',
'       count(case when status = ''PRINTED'' then 1 end) as printed,',
'       nvl(sum(case when status = ''PRINTED'' then amount end), 0) as earnings_rs',
'  from print_jobs',
' where trunc(uploaded_at) = trunc(sysdate)'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261219203126Z')
,p_updated_on=>wwv_flow_imp.dz('20261219203126Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25736581275666074402)
,p_query_column_id=>2
,p_column_alias=>'AWAITING_PAYMENT'
,p_column_display_sequence=>20
,p_column_heading=>'Awaiting Payment'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261219203126Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25736581571757074405)
,p_query_column_id=>5
,p_column_alias=>'EARNINGS_RS'
,p_column_display_sequence=>50
,p_column_heading=>'Earnings Rs'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261219203126Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25736581377255074403)
,p_query_column_id=>3
,p_column_alias=>'IN_QUEUE'
,p_column_display_sequence=>30
,p_column_heading=>'In Queue'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261219203126Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25736581412988074404)
,p_query_column_id=>4
,p_column_alias=>'PRINTED'
,p_column_display_sequence=>40
,p_column_heading=>'Printed'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261219203126Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25736581161323074401)
,p_query_column_id=>1
,p_column_alias=>'TOTAL_ORDERS'
,p_column_display_sequence=>10
,p_column_heading=>'Total Orders'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261219203126Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736584502183074435)
,p_plug_name=>'Today Summary'
,p_static_id=>'today-summary'
,p_title=>'Today Summary'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>80
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'  l_today  date := trunc(cast(systimestamp at time zone ''Asia/Kolkata'' as date));',
'  l_income number;',
'  l_orders number;',
'  l_sheets number;',
'  l_online number;',
'',
'  function card(p_label varchar2, p_value varchar2, p_color varchar2) return varchar2 is',
'  begin',
'    return ''<div style="flex:1;min-width:160px;padding:18px;border-radius:14px;background:#fff;''',
'        || ''color:#333;box-shadow:0 4px 12px rgba(0,0,0,.10);border-top:6px solid '' || p_color || ''">''',
'        || ''<div style="font-size:14px">'' || p_label || ''</div>''',
'        || ''<div style="font-size:28px;font-weight:700;color:'' || p_color || ''">''',
'        || p_value || ''</div></div>'';',
'  end;',
'begin',
'  select nvl(sum(amount), 0),',
'         count(*),',
'         nvl(sum(sheets_used), 0),',
'         nvl(sum(case when upper(payment_mode) = ''ONLINE'' then amount end), 0)',
'    into l_income, l_orders, l_sheets, l_online',
'    from sales_history',
'   where trunc(cast(from_tz(sale_date, ''UTC'') at time zone ''Asia/Kolkata'' as date)) = l_today;',
'',
'  return ''<div style="display:flex;flex-wrap:wrap;gap:14px">''',
unistr('      || card(''\D83D\DCB0 Today Income'', ''\20B9'' || to_char(l_income, ''FM99G99G990D00''), ''#2e7d32'')'),
unistr('      || card(''\D83D\DDA8\FE0F Orders Printed'', to_char(l_orders), ''#1565c0'')'),
unistr('      || card(''\D83D\DCC4 Sheets Used'', to_char(l_sheets), ''#6a1b9a'')'),
unistr('      || card(''\D83D\DCF1 Online'', ''\20B9'' || to_char(l_online, ''FM99G99G990D00''), ''#00838f'')'),
unistr('      || card(''\D83D\DCB5 Offline'', ''\20B9'' || to_char(l_income - l_online, ''FM99G99G990D00''), ''#ef6c00'')'),
'      || ''</div>'';',
'end;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_created_on=>wwv_flow_imp.dz('20261223143931Z')
,p_updated_on=>wwv_flow_imp.dz('20261223143931Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25736583989425074429)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(25736583645475074426)
,p_button_name=>'RESTOCK'
,p_static_id=>'restock'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Add Stock'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261222193651Z')
,p_updated_on=>wwv_flow_imp.dz('20261222193651Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286845518070908414)
,p_name=>'P3_JOB_ID'
,p_item_sequence=>20
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261218074813Z')
,p_updated_on=>wwv_flow_imp.dz('20261218074813Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25736583864985074428)
,p_name=>'P3_RESTOCK_QTY'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25736583645475074426)
,p_prompt=>'Sheets to add'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222193456Z')
,p_updated_on=>wwv_flow_imp.dz('20261222193456Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25736583792746074427)
,p_name=>'P3_RESTOCK_SIZE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25736583645475074426)
,p_prompt=>'Paper Size'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:A4 ;A4,A3;A3'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222193018Z')
,p_updated_on=>wwv_flow_imp.dz('20261222193018Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24286845940932908418)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Mark as Printed'
,p_static_id=>'mark-as-printed'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'update print_jobs',
'   set status = case',
'                  when status = ''VERIFY''  then ''PENDING''',
'                  when status = ''PENDING'' then ''PRINTED''',
'                  else status',
'                end,',
'       payment_status = case',
'                  when status = ''VERIFY'' then ''PAID''',
'                  else payment_status',
'                end',
' where job_id = :P3_JOB_ID;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'MARK_PRINTED'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_internal_uid=>24286845940932908418
,p_created_on=>wwv_flow_imp.dz('20261218172419Z')
,p_updated_on=>wwv_flow_imp.dz('20261219163729Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24286845797487908416)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Mark Printed'
,p_static_id=>'mark-printed'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE print_jobs',
'   SET status = ''PRINTED''',
' WHERE job_id = :P3_JOB_ID;'))
,p_process_clob_language=>'PLSQL'
,p_process_when=>'MARK_PRINTED'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_internal_uid=>24286845797487908416
,p_created_on=>wwv_flow_imp.dz('20261218075648Z')
,p_updated_on=>wwv_flow_imp.dz('20261218075648Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24286849022731908449)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Reject Order'
,p_static_id=>'reject-order'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'update print_jobs',
'   set status = ''REJECTED''',
' where job_id = :P3_JOB_ID',
'   and status = ''VERIFY'';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'REJECT_JOB'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_internal_uid=>24286849022731908449
,p_created_on=>wwv_flow_imp.dz('20261219201818Z')
,p_updated_on=>wwv_flow_imp.dz('20261219201818Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25736584016319074430)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Restock Paper'
,p_static_id=>'restock-paper'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  update paper_stock',
'     set stock_sheets = stock_sheets + greatest(nvl(:P3_RESTOCK_QTY, 0), 0),',
'         updated_at   = systimestamp',
'   where paper_size = :P3_RESTOCK_SIZE;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(25736583989425074429)
,p_process_success_message=>'Stock updated!'
,p_internal_uid=>25736584016319074430
,p_created_on=>wwv_flow_imp.dz('20261222193811Z')
,p_updated_on=>wwv_flow_imp.dz('20261222193811Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'Check Status'
,p_alias=>'CHECK-STATUS'
,p_step_title=>'Check Status'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'setInterval(function () {',
'    var tok = $v(''P4_TOKEN'');',
'    var active = document.activeElement ? document.activeElement.id : '''';',
'    if (tok && tok.trim() !== '''' && active !== ''P4_TOKEN'') {',
'        apex.submit({ request: ''CHECK'', showWait: false });',
'    }',
'}, 15000);'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* Page background */',
'body { background:#f3f6fc; }',
'',
'.t-Body-contentInner {',
'  max-width:720px;',
'  margin:0 auto;',
'  padding:28px 16px 40px;',
'}',
'',
'/* Hero banner */',
'.cs-hero {',
'  text-align:center;',
'  padding:48px 25px;',
'  border-radius:24px;',
'  color:#fff;',
'  background:linear-gradient(135deg,#172554,#2563eb,#06b6d4);',
'  box-shadow:0 14px 35px rgba(37,99,235,.22);',
'  margin-bottom:28px;',
'}',
'.cs-hero h1 { margin:0 0 12px; font-size:2.3rem; font-weight:800; color:#fff; }',
'.cs-hero p  { margin:0; font-size:1.08rem; color:#e0f2fe; }',
'',
'/* Regions (cards) */',
'.t-Region {',
'  border-radius:20px;',
'  border:1px solid #e2e8f0;',
'  box-shadow:0 8px 25px rgba(15,23,42,.07);',
'  overflow:hidden;',
'  background:#fff;',
'}',
'.t-Region-header { display:none; }',
'.t-Region-body { padding:20px; }',
'',
'/* Token input */',
'#P4_TOKEN {',
'  min-height:54px;',
'  border:2px solid #dbeafe;',
'  border-radius:12px;',
'  font-size:17px;',
'  padding:12px 16px;',
'  background:#fff;',
'}',
'#P4_TOKEN:focus {',
'  border-color:#2563eb;',
'  box-shadow:0 0 0 4px rgba(37,99,235,.12);',
'  outline:none;',
'}',
'',
'/* Check button */',
'.t-Button--hot, .t-Button--primary {',
'  min-height:50px;',
'  width:100%;',
'  border-radius:12px;',
'  font-size:16px;',
'  font-weight:700;',
'  background:linear-gradient(135deg,#2563eb,#0891b2);',
'  color:#fff;',
'  border:none;',
'  box-shadow:0 5px 14px rgba(37,99,235,.2);',
'}',
'.t-Button--hot:hover, .t-Button--primary:hover { filter:brightness(1.08); }',
'',
'/* Status output */',
'#P4_STATUS_TEXT_CONTAINER .t-Form-labelContainer { display:none; }',
'#P4_STATUS_TEXT_CONTAINER .t-Form-inputContainer { width:100%; }',
'',
'.cs-card {',
'  text-align:center;',
'  padding:26px 20px;',
'  border-radius:16px;',
'  margin-top:12px;',
'  font-size:16px;',
'  line-height:1.6;',
'  font-weight:500;',
'  box-shadow:0 5px 15px rgba(15,23,42,.05);',
'}',
'.cs-card b { display:block; font-size:22px; margin-bottom:8px; font-weight:800; }',
'',
'.cs-wait    { background:#fff7e6; border:2px solid #f0a020; color:#8a5a00; }',
'.cs-pending { background:#eaf2ff; border:2px solid #3978d4; color:#174b91; }',
'.cs-ok      { background:#e8f7ee; border:2px solid #2e9e5b; color:#1b6b3a; }',
'.cs-bad     { background:#fdecec; border:2px solid #d9534f; color:#8a1f1c; }',
'',
'/* Mobile */',
'@media (max-width:600px) {',
'  .t-Body-contentInner { padding:15px; }',
'  .cs-hero { padding:35px 18px; }',
'  .cs-hero h1 { font-size:1.8rem; }',
'}',
'',
'/* Mall Receipt - hidden on screen, single crisp slip on print */',
'#mall-receipt {',
'  display:none;',
'}',
'',
'@media print {',
'  @page {',
'    margin:10mm;',
'    size:A4 portrait;',
'  }',
'  html, body, #t_PageBody, .t-Body, .t-Body-main, .t-Body-content, .t-Body-contentInner {',
'    height:100% !important;',
'    max-height:100% !important;',
'    min-height:0 !important;',
'    margin:0 !important;',
'    padding:0 !important;',
'    overflow:hidden !important;',
'    background:#ffffff !important;',
'  }',
'  .t-Header, .t-Footer, .t-Body-nav, .t-Body-title, .t-BreadcrumbRegion, #apexDevToolbar {',
'    display:none !important;',
'  }',
'  .t-Region {',
'    overflow:visible !important;',
'    border:none !important;',
'    box-shadow:none !important;',
'    padding:0 !important;',
'    margin:0 !important;',
'  }',
'  body * {',
'    visibility:hidden !important;',
'  }',
'  #mall-receipt, #mall-receipt * {',
'    visibility:visible !important;',
'  }',
'  #mall-receipt {',
'    display:block !important;',
'    position:fixed !important;',
'    top:16px !important;',
'    left:50% !important;',
'    transform:translateX(-50%) !important;',
'    width:380px !important;',
'    padding:24px 22px !important;',
'    background:#ffffff !important;',
'    color:#000000 !important;',
'    border:1.5px dashed #000000 !important;',
'    border-radius:0 !important;',
'    font-family:''Courier New'', Courier, monospace !important;',
'    font-size:15px !important;',
'    line-height:1.55 !important;',
'    box-shadow:none !important;',
'    page-break-inside:avoid !important;',
'    break-inside:avoid !important;',
'    -webkit-print-color-adjust:exact !important;',
'    print-color-adjust:exact !important;',
'  }',
'}'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'25'
,p_created_on=>wwv_flow_imp.dz('20261219193518Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261222183715Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25730597798291433559)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24286229171089857095)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261219193518Z')
,p_updated_on=>wwv_flow_imp.dz('20261219193518Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736583281790074422)
,p_plug_name=>'Live Queue Board'
,p_static_id=>'live-queue-board'
,p_parent_plug_id=>wwv_flow_imp.id(24286848332811908442)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>80
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_html  clob := '''';',
'    l_cards clob := '''';',
'    l_cnt   number := 0;',
'    l_bg    varchar2(10);',
'    l_fg    varchar2(10);',
'    l_lbl   varchar2(20);',
'    l_bdr   varchar2(40);',
'    l_you   varchar2(30);',
'begin',
'    for r in (',
'        select token_no, status',
'          from print_jobs',
'         where uploaded_at > systimestamp - interval ''1'' day',
'         order by uploaded_at desc',
'         fetch first 12 rows only',
'    ) loop',
'        l_cnt := l_cnt + 1;',
'',
'        if r.status = ''PRINTED'' then',
'            l_bg := ''#dcfce7''; l_fg := ''#166534''; l_lbl := ''Ready'';',
'        elsif r.status = ''PENDING'' then',
'            l_bg := ''#fef3c7''; l_fg := ''#92400e''; l_lbl := ''In Queue'';',
'        elsif r.status = ''VERIFY'' then',
'            l_bg := ''#dbeafe''; l_fg := ''#1e40af''; l_lbl := ''Checking'';',
'        elsif r.status = ''REJECTED'' then',
'            l_bg := ''#fee2e2''; l_fg := ''#991b1b''; l_lbl := ''Issue'';',
'        else',
'            l_bg := ''#f3f4f6''; l_fg := ''#374151''; l_lbl := apex_escape.html(r.status);',
'        end if;',
'',
'        if trim(:P4_TOKEN) is not null and r.token_no = trim(:P4_TOKEN) then',
'            l_bdr := ''border:2px solid #2563eb;'';',
'            l_you := '' (You)'';',
'        else',
'            l_bdr := ''border:1px solid #e5e7eb;'';',
'            l_you := '''';',
'        end if;',
'',
'        l_cards := l_cards ||',
'          ''<div style="background:#fff;'' || l_bdr || ''border-radius:10px;padding:10px;text-align:center;">'' ||',
'            ''<div style="font-weight:700;font-size:15px;color:#111827;margin-bottom:6px;">#'' || apex_escape.html(r.token_no) || l_you || ''</div>'' ||',
'            ''<span style="display:inline-block;padding:3px 10px;border-radius:999px;font-size:12px;font-weight:600;background:'' || l_bg || '';color:'' || l_fg || '';">'' || l_lbl || ''</span>'' ||',
'          ''</div>'';',
'    end loop;',
'',
'    if l_cnt = 0 then',
'        return',
'          ''<div style="max-width:650px;margin:14px auto;background:#f9fafb;border:1px solid #e5e7eb;border-radius:12px;padding:14px;text-align:center;color:#6b7280;font-size:14px;">'' ||',
'          ''No orders in the last 24 hours.'' ||',
'          ''</div>'';',
'    end if;',
'',
'    l_html :=',
'      ''<div style="max-width:650px;margin:14px auto 24px;background:#ffffff;border:1px solid #e5e7eb;border-radius:12px;padding:14px 16px;box-shadow:0 2px 6px rgba(0,0,0,0.04);">'' ||',
'        ''<div style="font-weight:700;font-size:15px;color:#111827;margin-bottom:10px;text-align:center;">Live Queue Board (Last 24h)</div>'' ||',
'        ''<div style="display:grid;grid-template-columns:repeat(auto-fill,minmax(120px,1fr));gap:10px;">'' ||',
'          l_cards ||',
'        ''</div>'' ||',
'      ''</div>'';',
'',
'    return l_html;',
'end;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_created_on=>wwv_flow_imp.dz('20261222141629Z')
,p_updated_on=>wwv_flow_imp.dz('20261222141629Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736583444190074424)
,p_plug_name=>'Mall Receipt'
,p_static_id=>'mall-receipt'
,p_parent_plug_id=>wwv_flow_imp.id(24286848332811908442)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>90
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_token      varchar2(20);',
'    l_copies     number;',
'    l_pages      number;',
'    l_color      varchar2(20);',
'    l_paper      varchar2(20);',
'    l_amount     number;',
'    l_unit_rate  number;',
'    l_pay        varchar2(30);',
'    l_status     varchar2(20);',
'    l_uploaded   timestamp;',
'    l_pay_stat   varchar2(30);',
'    l_type_lbl   varchar2(20);',
'    l_qty        number;',
'begin',
'    select token_no, copies, pages, color_mode, paper_size, amount, payment_mode, status, uploaded_at',
'      into l_token, l_copies, l_pages, l_color, l_paper, l_amount, l_pay, l_status, l_uploaded',
'      from print_jobs',
'     where token_no = trim(:P4_TOKEN)',
'     order by uploaded_at desc',
'     fetch first 1 row only;',
'',
'    l_qty := greatest(nvl(l_pages, 1) * nvl(l_copies, 1), 1);',
'    l_unit_rate := round(nvl(l_amount, 0) / l_qty, 2);',
'',
'    l_type_lbl := case',
'                    when l_color = ''BW'' then ''Black & White''',
'                    when l_color = ''COLOR'' then ''Color''',
'                    else apex_escape.html(l_color)',
'                  end;',
'',
'    l_pay_stat := case',
'                    when l_status = ''VERIFY'' then ''VERIFYING PAYMENT''',
'                    when l_status = ''REJECTED'' then ''NOT VERIFIED''',
'                    when upper(nvl(l_pay, ''SHOP'')) = ''ONLINE'' then ''PAID (ONLINE)''',
'                    when l_status = ''PRINTED'' then ''PAID''',
'                    else ''PAY AT COUNTER''',
'                  end;',
'',
'    return',
'      ''<div id="mall-receipt">'' ||',
'        ''<div style="text-align:center;font-weight:900;font-size:20px;letter-spacing:1.5px;">SMART PRINT SHOP</div>'' ||',
'        ''<div style="text-align:center;font-size:12px;margin-top:2px;">Official Order Receipt</div>'' ||',
'        ''<div style="text-align:center;font-size:11px;margin-bottom:10px;">Privacy-First QR Print System</div>'' ||',
'        ''<div style="border-top:2px dashed #000;margin:8px 0;"></div>'' ||',
'        ''<div style="display:flex;justify-content:space-between;"><span>Receipt No:</span><span>SPS-'' || apex_escape.html(l_token) || ''</span></div>'' ||',
'        ''<div style="display:flex;justify-content:space-between;font-weight:900;font-size:18px;margin:3px 0;"><span>TOKEN NO:</span><span>#'' || apex_escape.html(l_token) || ''</span></div>'' ||',
'        ''<div style="display:flex;justify-content:space-between;"><span>Date:</span><span>'' || to_char(l_uploaded, ''DD-MON-YYYY'') || ''</span></div>'' ||',
'        ''<div style="display:flex;justify-content:space-between;"><span>Time:</span><span>'' || to_char(l_uploaded, ''HH12:MI AM'') || ''</span></div>'' ||',
'        ''<div style="border-top:1px dashed #000;margin:8px 0;"></div>'' ||',
'        ''<div style="display:flex;justify-content:space-between;font-weight:700;"><span>ITEM DETAIL</span><span>VALUE</span></div>'' ||',
'        ''<div style="border-top:1px dashed #000;margin:4px 0 8px;"></div>'' ||',
'        ''<div style="display:flex;justify-content:space-between;"><span>Print Type</span><span>'' || l_type_lbl || ''</span></div>'' ||',
'        ''<div style="display:flex;justify-content:space-between;"><span>Paper Size</span><span>'' || apex_escape.html(l_paper) || ''</span></div>'' ||',
'        ''<div style="display:flex;justify-content:space-between;"><span>Pages x Copies</span><span>'' || nvl(l_pages, 1) || '' x '' || nvl(l_copies, 1) || ''</span></div>'' ||',
'        ''<div style="display:flex;justify-content:space-between;"><span>Rate / Page</span><span>Rs '' || to_char(l_unit_rate, ''FM999990.00'') || ''</span></div>'' ||',
'        ''<div style="border-top:2px dashed #000;margin:10px 0 8px;"></div>'' ||',
'        ''<div style="display:flex;justify-content:space-between;font-weight:900;font-size:19px;"><span>TOTAL</span><span>Rs '' || to_char(nvl(l_amount, 0), ''FM999990.00'') || ''</span></div>'' ||',
'        ''<div style="border-top:2px dashed #000;margin:8px 0;"></div>'' ||',
'        ''<div style="display:flex;justify-content:space-between;"><span>Payment Mode</span><span>'' || case when upper(l_pay) = ''ONLINE'' then ''Online (UPI)'' else ''Pay at Shop'' end || ''</span></div>'' ||',
'        ''<div style="display:flex;justify-content:space-between;"><span>Order Status</span><span>'' || apex_escape.html(l_status) || ''</span></div>'' ||',
'        ''<div style="text-align:center;font-weight:900;font-size:14px;border:1.5px solid #000;padding:5px;margin:10px 0;">** '' || l_pay_stat || '' **</div>'' ||',
'        ''<div style="text-align:center;font-size:11px;margin:8px 0;">File auto-deletes after 24 hrs.<br>No personal number stored or shared.</div>'' ||',
'        ''<div style="border-top:1px dashed #000;margin:8px 0;"></div>'' ||',
'        ''<div style="height:36px;margin:8px auto 4px;width:85%;background:repeating-linear-gradient(90deg,#000 0 2px,#fff 2px 4px,#000 4px 5px,#fff 5px 8px,#000 8px 11px,#fff 11px 13px,#000 13px 14px,#fff 14px 17px);"></div>'' ||',
'        ''<div style="text-align:center;font-size:12px;letter-spacing:3px;font-weight:700;">*SPS-'' || apex_escape.html(l_token) || ''*</div>'' ||',
'        ''<div style="text-align:center;font-weight:900;font-size:14px;margin-top:8px;">*** THANK YOU! ***</div>'' ||',
'        ''<div style="text-align:center;font-size:11px;margin-top:2px;">Show Token #'' || apex_escape.html(l_token) || '' at the counter<br>to collect your print.</div>'' ||',
'      ''</div>'';',
'exception',
'    when no_data_found then',
'        return null;',
'end;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P4_TOKEN'
,p_created_on=>wwv_flow_imp.dz('20261222181208Z')
,p_updated_on=>wwv_flow_imp.dz('20261222182021Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24286848332811908442)
,p_plug_name=>'Check Your Order'
,p_static_id=>'new'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261219193714Z')
,p_updated_on=>wwv_flow_imp.dz('20261221132113Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736582924737074419)
,p_plug_name=>'Now Serving'
,p_static_id=>'now-serving'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>15
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_token varchar2(20);',
'    l_count number;',
'begin',
'    select count(*)',
'      into l_count',
'      from print_jobs',
'     where status = ''PENDING'';',
'',
'    if l_count = 0 then',
'        return',
'          ''<div style="max-width:650px;margin:12px auto 0;background:#f3f4f6;border:1px solid #d1d5db;color:#374151;border-radius:10px;padding:10px 14px;text-align:center;font-weight:600;font-size:14px;">'' ||',
unistr('          ''Queue is empty \2014 ready for new prints'' ||'),
'          ''</div>'';',
'    end if;',
'',
'    select token_no',
'      into l_token',
'      from print_jobs',
'     where status = ''PENDING''',
'     order by uploaded_at asc',
'     fetch first 1 row only;',
'',
'    return',
'      ''<div style="max-width:650px;margin:12px auto 0;background:#eff6ff;border:1px solid #93c5fd;color:#1e40af;border-radius:10px;padding:10px 14px;text-align:center;font-weight:600;font-size:14px;">'' ||',
'      ''Now Serving: Token #'' || apex_escape.html(l_token) || '' &nbsp;|&nbsp; In Queue: '' || l_count ||',
'      ''</div>'';',
'exception',
'    when no_data_found then',
'        return null;',
'end;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_created_on=>wwv_flow_imp.dz('20261222122856Z')
,p_updated_on=>wwv_flow_imp.dz('20261222123427Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736583020156074420)
,p_plug_name=>'Order Summary'
,p_static_id=>'order-summary'
,p_parent_plug_id=>wwv_flow_imp.id(24286848332811908442)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_copies    number;',
'    l_pages     number;',
'    l_color     varchar2(20);',
'    l_paper     varchar2(20);',
'    l_amount    number;',
'    l_pay       varchar2(30);',
'    l_status    varchar2(20);',
'    l_uploaded  timestamp;',
'    l_diff      interval day to second;',
'    l_mins      number;',
'    l_privacy   varchar2(120);',
'    l_hint      varchar2(200);',
'    l_hint_bg   varchar2(10) := ''#eff6ff'';',
'    l_hint_bdr  varchar2(10) := ''#bfdbfe'';',
'    l_hint_txt  varchar2(10) := ''#1e40af'';',
'begin',
'    select copies, pages, color_mode, paper_size, amount, payment_mode, status, uploaded_at',
'      into l_copies, l_pages, l_color, l_paper, l_amount, l_pay, l_status, l_uploaded',
'      from print_jobs',
'     where token_no = trim(:P4_TOKEN)',
'     order by uploaded_at desc',
'     fetch first 1 row only;',
'',
'    l_diff := (l_uploaded + interval ''1'' day) - systimestamp;',
'    l_mins := extract(day from l_diff) * 1440',
'            + extract(hour from l_diff) * 60',
'            + extract(minute from l_diff);',
'',
'    if l_mins > 0 then',
'        l_privacy := ''Auto-deletes in '' || trunc(l_mins / 60) || ''h '' || mod(l_mins, 60) || ''m (privacy protected)'';',
'    else',
'        l_privacy := ''Scheduled for auto-cleanup soon (privacy protected)'';',
'    end if;',
'',
'    if l_status = ''VERIFY'' then',
'        l_hint := ''Next step: Payment check is in progress (usually 2-3 min).'';',
'        l_hint_bg := ''#fffbeb''; l_hint_bdr := ''#fde68a''; l_hint_txt := ''#92400e'';',
'    elsif l_status = ''PENDING'' and upper(nvl(l_pay, ''SHOP'')) = ''ONLINE'' then',
'        l_hint := ''Next step: Payment confirmed. Please wait for your turn.'';',
'    elsif l_status = ''PENDING'' then',
'        l_hint := ''Next step: Pay Rs '' || nvl(l_amount, 0) || '' at the counter when collecting Token #'' || apex_escape.html(trim(:P4_TOKEN)) || ''.'';',
'        l_hint_bg := ''#fffbeb''; l_hint_bdr := ''#fde68a''; l_hint_txt := ''#92400e'';',
'    elsif l_status = ''PRINTED'' then',
'        l_hint := ''Next step: Print ready! Show Token #'' || apex_escape.html(trim(:P4_TOKEN)) || '' at the counter.'';',
'        l_hint_bg := ''#f0fdf4''; l_hint_bdr := ''#bbf7d0''; l_hint_txt := ''#166534'';',
'    elsif l_status = ''REJECTED'' then',
'        l_hint := ''Next step: Payment could not be verified. Please contact the shopkeeper.'';',
'        l_hint_bg := ''#fef2f2''; l_hint_bdr := ''#fecaca''; l_hint_txt := ''#991b1b'';',
'    else',
'        l_hint := ''Current status: '' || apex_escape.html(l_status);',
'    end if;',
'',
'    return',
'      ''<div style="background:#ffffff;border:1px solid #e5e7eb;border-radius:12px;padding:14px 16px;margin-top:12px;box-shadow:0 2px 6px rgba(0,0,0,0.04);">'' ||',
'        ''<div style="font-weight:700;font-size:15px;margin-bottom:10px;color:#111827;">Order Summary &mdash; Token #'' || apex_escape.html(trim(:P4_TOKEN)) || ''</div>'' ||',
'        ''<div style="display:grid;grid-template-columns:1fr 1fr;gap:8px;font-size:14px;color:#374151;margin-bottom:10px;">'' ||',
'          ''<div><b>Copies:</b> '' || nvl(l_copies, 1) || ''</div>'' ||',
'          ''<div><b>Pages:</b> '' || nvl(l_pages, 1) || ''</div>'' ||',
'          ''<div><b>Type:</b> '' || case when l_color = ''BW'' then ''Black &amp; White'' when l_color = ''COLOR'' then ''Color'' else apex_escape.html(l_color) end || ''</div>'' ||',
'          ''<div><b>Paper:</b> '' || apex_escape.html(l_paper) || ''</div>'' ||',
'          ''<div><b>Amount:</b> Rs '' || nvl(l_amount, 0) || ''</div>'' ||',
'          ''<div><b>Payment:</b> '' || case when upper(l_pay) = ''ONLINE'' then ''Online (UPI)'' else ''Pay at Shop'' end || ''</div>'' ||',
'        ''</div>'' ||',
'        ''<div style="background:'' || l_hint_bg || '';border:1px solid '' || l_hint_bdr || '';color:'' || l_hint_txt || '';border-radius:8px;padding:8px 10px;font-size:13px;font-weight:600;margin-bottom:8px;">'' ||',
'          l_hint ||',
'        ''</div>'' ||',
'        ''<div style="font-size:12px;color:#4b5563;text-align:center;">'' ||',
'          ''Privacy: '' || l_privacy ||',
'        ''</div>'' ||',
'      ''</div>'';',
'exception',
'    when no_data_found then',
'        return null;',
'end;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P4_TOKEN'
,p_created_on=>wwv_flow_imp.dz('20261222123657Z')
,p_updated_on=>wwv_flow_imp.dz('20261222123657Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736582803780074418)
,p_plug_name=>'Queue Info'
,p_static_id=>'queue-info'
,p_parent_plug_id=>wwv_flow_imp.id(24286848332811908442)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'  l_status varchar2(20);',
'  l_ahead  number;',
'begin',
'  select status into l_status',
'    from print_jobs',
'   where token_no = :P4_TOKEN;',
'',
'  if l_status = ''PENDING'' then',
'    select count(*) into l_ahead',
'      from print_jobs',
'     where status = ''PENDING''',
'       and uploaded_at < (select uploaded_at from print_jobs',
'                           where token_no = :P4_TOKEN);',
'    return ''<div class="cs-card cs-wait"><b>Your turn: #'' || (l_ahead + 1)',
'        || ''</b>Orders ahead of you: '' || l_ahead',
'        || ''. Approx wait: '' || (l_ahead * 2 + 2) || '' min.</div>'';',
'  end if;',
'  return null;',
'exception',
'  when no_data_found then return null;',
'end;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P4_TOKEN'
,p_created_on=>wwv_flow_imp.dz('20261222121813Z')
,p_updated_on=>wwv_flow_imp.dz('20261222122909Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736582228304074412)
,p_plug_name=>'Status Banner'
,p_static_id=>'status-banner'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>1
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="cs-hero">',
unistr('  <h1>\D83D\DD0D Check Your Order</h1>'),
'  <p>Enter your token number to see if your print is ready.</p>',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261221132218Z')
,p_updated_on=>wwv_flow_imp.dz('20261221132218Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736582329634074413)
,p_plug_name=>'Status Result'
,p_static_id=>'status-result'
,p_title=>'Status Result'
,p_parent_plug_id=>wwv_flow_imp.id(24286848332811908442)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_doc_status     VARCHAR2(50);',
'    l_payment_status VARCHAR2(50);',
'',
'    l_doc_title      VARCHAR2(60);',
'    l_doc_sub        VARCHAR2(120);',
'    l_doc_bg         VARCHAR2(10) := ''#f3f4f6'';',
'    l_doc_bdr        VARCHAR2(10) := ''#d1d5db'';',
'    l_doc_hdr        VARCHAR2(10) := ''#4b5563'';',
'    l_doc_txt        VARCHAR2(10) := ''#111827'';',
'',
'    l_pay_title      VARCHAR2(60);',
'    l_pay_sub        VARCHAR2(120);',
'    l_pay_bg         VARCHAR2(10) := ''#fff8e1'';',
'    l_pay_bdr        VARCHAR2(10) := ''#ffb300'';',
'    l_pay_hdr        VARCHAR2(10) := ''#b45309'';',
'    l_pay_txt        VARCHAR2(10) := ''#92400e'';',
'BEGIN',
'    IF TRIM(:P4_TOKEN) IS NULL THEN',
'        RETURN ''<div style="padding:14px;text-align:center;color:#555;">Enter your token number and click Check Status.</div>'';',
'    END IF;',
'',
'    SELECT status, payment_status',
'      INTO l_doc_status, l_payment_status',
'      FROM print_jobs',
'     WHERE token_no = TRIM(:P4_TOKEN)',
'     ORDER BY uploaded_at DESC',
'     FETCH FIRST 1 ROW ONLY;',
'',
'    -- Document Status (clear, customer-friendly labels)',
'    IF l_doc_status = ''VERIFY'' THEN',
'        l_doc_title := ''Order Received'';',
'        l_doc_sub   := ''Checking payment before printing'';',
'        l_doc_bg := ''#fff7e6''; l_doc_bdr := ''#f0a020''; l_doc_hdr := ''#92400e''; l_doc_txt := ''#78350f'';',
'    ELSIF l_doc_status = ''PENDING'' THEN',
'        l_doc_title := ''In Print Queue'';',
'        l_doc_sub   := ''Document received, waiting to print'';',
'        l_doc_bg := ''#eaf2ff''; l_doc_bdr := ''#3b82f6''; l_doc_hdr := ''#1e40af''; l_doc_txt := ''#1e3a8a'';',
'    ELSIF l_doc_status = ''PRINTED'' THEN',
'        l_doc_title := ''Ready to Collect'';',
'        l_doc_sub   := ''Show your token at the counter'';',
'        l_doc_bg := ''#e8f5e9''; l_doc_bdr := ''#2e9e5b''; l_doc_hdr := ''#166534''; l_doc_txt := ''#14532d'';',
'    ELSIF l_doc_status = ''REJECTED'' THEN',
'        l_doc_title := ''Payment Issue'';',
'        l_doc_sub   := ''Please contact the shopkeeper'';',
'        l_doc_bg := ''#ffebee''; l_doc_bdr := ''#ef4444''; l_doc_hdr := ''#991b1b''; l_doc_txt := ''#7f1d1d'';',
'    ELSE',
'        l_doc_title := apex_escape.html(NVL(l_doc_status, ''Received''));',
'        l_doc_sub   := ''Order is being processed'';',
'    END IF;',
'',
'    -- Payment Status (clear labels)',
'    IF UPPER(NVL(l_payment_status, ''UNPAID'')) = ''PAID'' THEN',
'        l_pay_title := ''Paid'';',
'        l_pay_sub   := ''Payment received'';',
'        l_pay_bg := ''#e8f5e9''; l_pay_bdr := ''#2e9e5b''; l_pay_hdr := ''#166534''; l_pay_txt := ''#14532d'';',
'    ELSIF l_doc_status = ''VERIFY'' THEN',
'        l_pay_title := ''Verifying Payment'';',
'        l_pay_sub   := ''Checking your UPI reference'';',
'        l_pay_bg := ''#fff7e6''; l_pay_bdr := ''#f0a020''; l_pay_hdr := ''#92400e''; l_pay_txt := ''#78350f'';',
'    ELSIF l_doc_status = ''REJECTED'' OR UPPER(NVL(l_payment_status, ''UNPAID'')) IN (''REJECTED'', ''FAILED'') THEN',
'        l_pay_title := ''Not Verified'';',
'        l_pay_sub   := ''Please verify at the counter'';',
'        l_pay_bg := ''#ffebee''; l_pay_bdr := ''#ef4444''; l_pay_hdr := ''#991b1b''; l_pay_txt := ''#7f1d1d'';',
'    ELSE',
'        l_pay_title := ''Pay at Counter'';',
'        l_pay_sub   := ''Payment due on collection'';',
'    END IF;',
'',
'    RETURN',
'        ''<div style="display:flex;gap:12px;flex-wrap:wrap;margin-top:8px;">''',
'        || ''<div style="flex:1;min-width:200px;background:'' || l_doc_bg || '';border:2px solid '' || l_doc_bdr || '';border-radius:12px;padding:16px;text-align:center;">''',
'        ||   ''<div style="font-size:12px;font-weight:700;text-transform:uppercase;letter-spacing:.5px;color:'' || l_doc_hdr || '';">Document Status</div>''',
'        ||   ''<div style="font-size:20px;font-weight:800;color:'' || l_doc_txt || '';margin:4px 0 2px;">'' || l_doc_title || ''</div>''',
'        ||   ''<div style="font-size:12px;color:'' || l_doc_hdr || '';">'' || l_doc_sub || ''</div>''',
'        || ''</div>''',
'        || ''<div style="flex:1;min-width:200px;background:'' || l_pay_bg || '';border:2px solid '' || l_pay_bdr || '';border-radius:12px;padding:16px;text-align:center;">''',
'        ||   ''<div style="font-size:12px;font-weight:700;text-transform:uppercase;letter-spacing:.5px;color:'' || l_pay_hdr || '';">Payment Status</div>''',
'        ||   ''<div style="font-size:20px;font-weight:800;color:'' || l_pay_txt || '';margin:4px 0 2px;">'' || l_pay_title || ''</div>''',
'        ||   ''<div style="font-size:12px;color:'' || l_pay_hdr || '';">'' || l_pay_sub || ''</div>''',
'        || ''</div>''',
'        || ''</div>'';',
'EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'        RETURN',
'            ''<div style="background:#ffebee;border:2px solid #ef4444;border-radius:12px;padding:16px;text-align:center;">''',
'            || ''<div style="font-weight:800;font-size:18px;color:#991b1b;">Token Not Found</div>''',
'            || ''<div style="font-size:13px;color:#7f1d1d;margin-top:4px;">No document found for this token number. Please check and try again.</div>''',
'            || ''</div>'';',
'END;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_created_on=>wwv_flow_imp.dz('20261221182735Z')
,p_updated_on=>wwv_flow_imp.dz('20261222183544Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24286848677725908445)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(24286848332811908442)
,p_button_name=>'CHECK'
,p_static_id=>'check'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Check Status'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261219195636Z')
,p_updated_on=>wwv_flow_imp.dz('20261222122909Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25736583144701074421)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(24286848332811908442)
,p_button_name=>'PRINT_SLIP'
,p_static_id=>'print-slip'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--stretch:t-Button--padTop'
,p_button_template_id=>2086257187394300437
,p_button_image_alt=>'Print Slip'
,p_button_redirect_url=>'javascript:window.print();'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>'P4_TOKEN'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261222124341Z')
,p_updated_on=>wwv_flow_imp.dz('20261222162731Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286848460133908443)
,p_name=>'P4_TOKEN'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24286848332811908442)
,p_prompt=>'Enter your Token No'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261219194743Z')
,p_updated_on=>wwv_flow_imp.dz('20261222124533Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/pages/page_00005
begin
wwv_flow_imp_page.create_page(
 p_id=>5
,p_name=>'Manage Rates'
,p_alias=>'MANAGE-RATES'
,p_step_title=>'Manage Rates'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261220101344Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261224154847Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25817824176325010047)
,p_plug_name=>'Manage Rates'
,p_static_id=>'manage-rates'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PRINT_RATES'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261220101347Z')
,p_updated_on=>wwv_flow_imp.dz('20261224154847Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(25817825925058010053)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261220101347Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(25817825415992010051)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261220101347Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(25817827996182010057)
,p_name=>'Color Mode'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'COLOR_MODE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DISPLAY_ONLY'
,p_heading=>'Color Mode'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>20
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN')).to_clob
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261220102448Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(25817826997192010055)
,p_name=>'Paper Size'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PAPER_SIZE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DISPLAY_ONLY'
,p_heading=>'Paper Size'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>10
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN')).to_clob
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261220102325Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(25817828936095010058)
,p_name=>'Rate (Rs per page)'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RATE'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Rate (Rs per page)'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>30
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261220102405Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(25817824247360010047)
,p_internal_uid=>25817824247360010047
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261224154847Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(25817824996031010050)
,p_interactive_grid_id=>wwv_flow_imp.id(25817824247360010047)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261220101347Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(25817825057047010050)
,p_report_id=>wwv_flow_imp.id(25817824996031010050)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(25817826416236010054)
,p_view_id=>wwv_flow_imp.id(25817825057047010050)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(25817825925058010053)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(25817827470320010056)
,p_view_id=>wwv_flow_imp.id(25817825057047010050)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(25817826997192010055)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(25817828400862010058)
,p_view_id=>wwv_flow_imp.id(25817825057047010050)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(25817827996182010057)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(25817829435607010060)
,p_view_id=>wwv_flow_imp.id(25817825057047010050)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(25817828936095010058)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25817829990465010061)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(25817824176325010047)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Manage Rates - Save Interactive Grid Data'
,p_static_id=>'manage-rates-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>25817829990465010061
,p_created_on=>wwv_flow_imp.dz('20261220101347Z')
,p_updated_on=>wwv_flow_imp.dz('20261220101347Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>'Expenses'
,p_alias=>'EXPENSES'
,p_step_title=>'Expenses'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261223141344Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223142724Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26704429690617743065)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24286229171089857095)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261223141344Z')
,p_updated_on=>wwv_flow_imp.dz('20261223141344Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26704432785546743438)
,p_plug_name=>'Expenses'
,p_static_id=>'expenses'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'EXPENSES'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261223141348Z')
,p_updated_on=>wwv_flow_imp.dz('20261223142724Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26704439549574743455)
,p_name=>'AMOUNT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'AMOUNT'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Amount'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>70
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261223141348Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26704434501352743444)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261223141348Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26704434063548743442)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261223141348Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26704437510442743450)
,p_name=>'CATEGORY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CATEGORY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Category'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>30
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261223141348Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26704438588847743452)
,p_name=>'DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Description'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>200
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261223141348Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26704436565288743448)
,p_name=>'EXPENSE_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EXPENSE_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Expense Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261223141348Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26704435571174743446)
,p_name=>'EXPENSE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EXPENSE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261223142724Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(26704432822351743439)
,p_internal_uid=>26704432822351743439
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261223141348Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(26704433583666743441)
,p_interactive_grid_id=>wwv_flow_imp.id(26704432822351743439)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261223141348Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(26704433677847743441)
,p_report_id=>wwv_flow_imp.id(26704433583666743441)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26704435015830743445)
,p_view_id=>wwv_flow_imp.id(26704433677847743441)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(26704434501352743444)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26704436075289743447)
,p_view_id=>wwv_flow_imp.id(26704433677847743441)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(26704435571174743446)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26704437067842743450)
,p_view_id=>wwv_flow_imp.id(26704433677847743441)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(26704436565288743448)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26704438094446743452)
,p_view_id=>wwv_flow_imp.id(26704433677847743441)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(26704437510442743450)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26704439045834743454)
,p_view_id=>wwv_flow_imp.id(26704433677847743441)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(26704438588847743452)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26704440098080743456)
,p_view_id=>wwv_flow_imp.id(26704433677847743441)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(26704439549574743455)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26704440546921743457)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(26704432785546743438)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Expenses - Save Interactive Grid Data'
,p_static_id=>'expenses-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>26704440546921743457
,p_created_on=>wwv_flow_imp.dz('20261223141348Z')
,p_updated_on=>wwv_flow_imp.dz('20261223141348Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/pages/page_00007
begin
wwv_flow_imp_page.create_page(
 p_id=>7
,p_name=>'Our Services'
,p_alias=>'OUR-SERVICES'
,p_step_title=>'Our Services'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'var svc = [["Aadhaar Update","UID","#c2410c"],["PAN (","PAN","#1d4ed8"],["Passport","PP","#1e3a8a"],["Voter","VOTE","#7c3aed"],["Income","CERT","#b45309"],["Scholarship","EDU","#0f766e"],["7/12","7/12","#15803d"],["Affidavit","LAW","#475569"],["Rent"'
||',"RENT","#be185d"],["Stamp","STMP","#b91c1c"],["Driving","DL","#0369a1"]];',
'',
'function styleCards() {',
'  // badges',
'  document.querySelectorAll(".a-CardView-title").forEach(function (t) {',
'    if (t.querySelector(".svc-badge")) return;',
'    var b = svc.find(function (x) { return t.textContent.includes(x[0]); });',
'    if (!b) return;',
'    var s = document.createElement("span");',
'    s.className = "svc-badge";',
'    s.textContent = b[1];',
'    s.style.cssText = "display:flex;align-items:center;justify-content:center;width:56px;height:56px;border-radius:50%;color:#fff;font-size:14px;font-weight:700;margin-bottom:10px;background:" + b[2];',
'    t.prepend(s);',
'  });',
'',
'  // English text',
'  var walker = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);',
'  var node;',
'  while ((node = walker.nextNode())) {',
'    if (node.nodeValue.includes("Ye saath laana:")) {',
'      node.nodeValue = node.nodeValue.replace("Ye saath laana:", "Documents required:");',
'    }',
'  }',
'',
'  // official website address',
'  document.querySelectorAll(".a-CardView a[href^=''http'']").forEach(function (link) {',
'    if (link.parentElement.querySelector(".svc-site")) return;',
'    var note = document.createElement("div");',
'    note.className = "svc-site";',
'    note.textContent = "Official website: " + link.hostname;',
'    note.style.cssText = "font-size:12px;color:#15803d;margin-top:8px;width:100%";',
'    link.parentElement.appendChild(note);',
'  });',
'}',
'',
'styleCards();',
'new MutationObserver(styleCards).observe(document.body, {childList: true, subtree: true});'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.a-CardView {',
'  border-radius: 14px;',
'  border-top: 5px solid #2563eb;',
'  box-shadow: 0 4px 12px rgba(0,0,0,.08);',
'  transition: transform .2s;',
'}',
'.a-CardView:hover { transform: translateY(-4px); }',
'.a-CardView-title { color: #1e3a8a; font-weight: 700; }',
'.a-CardView-actions .t-Button,',
'.a-CardView-actions .a-CardView-button {',
'  background: #2563eb;',
'  color: #fff;',
'  border-radius: 8px;',
'}'))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'24'
,p_created_on=>wwv_flow_imp.dz('20261223173007Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261225084705Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26763674517475548081)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24286229171089857095)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261223173008Z')
,p_updated_on=>wwv_flow_imp.dz('20261223173008Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26972947994721715107)
,p_plug_name=>'Header'
,p_static_id=>'header'
,p_title=>'Header'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>1
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div style="text-align:center;padding:24px;border-radius:16px;background:linear-gradient(135deg,#1e3a8a,#2563eb);color:#fff;margin-bottom:16px">',
'  <div style="font-size:1.8rem;font-weight:700">Smart Print Shop Services</div>',
'  <div style="margin-top:8px">Helping you with government forms and online work</div>',
'  <div style="margin-top:8px;font-size:.85rem;opacity:.9">We are a private service center, not a government office.</div>',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261225083527Z')
,p_updated_on=>wwv_flow_imp.dz('20261225083706Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736584633208074436)
,p_plug_name=>'Our Services'
,p_static_id=>'our-services'
,p_title=>'Our Services'
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2076152157930740558
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select service_id,',
'       service_name,',
'       category,',
'       ''Ye saath laana: '' || documents',
unistr('         || case when fee is not null then '' | Fee: \20B9'' || fee end as docs,'),
'       portal_url,',
'       case when portal_url is null then ''u-hidden'' end as btn_class,',
'       case service_mode when ''SHOP'' then ''Shop par hoga''',
'            else ''Online portal'' end as badge,',
'       case category',
'            when ''Certificates'' then ''fa-certificate''',
'            when ''Education''    then ''fa-graduation-cap''',
'            when ''ID Cards''     then ''fa-id-card''',
'            when ''Land''         then ''fa-map-o''',
'            else ''fa-gavel'' end as icon',
'  from gov_services',
' where active = ''Y''',
' order by category, service_name'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_created_on=>wwv_flow_imp.dz('20261223173416Z')
,p_updated_on=>wwv_flow_imp.dz('20261223174633Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(25736584715076074437)
,p_region_id=>wwv_flow_imp.id(25736584633208074436)
,p_layout_type=>'GRID'
,p_title_adv_formatting=>false
,p_title_column_name=>'SERVICE_NAME'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'CATEGORY'
,p_body_adv_formatting=>false
,p_body_column_name=>'DOCS'
,p_second_body_adv_formatting=>false
,p_media_adv_formatting=>false
,p_updated_on=>wwv_flow_imp.dz('20261223174633Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(25736584812528074438)
,p_card_id=>wwv_flow_imp.id(25736584715076074437)
,p_action_type=>'BUTTON'
,p_position=>'PRIMARY'
,p_display_sequence=>10
,p_label=>'Open Official Portal'
,p_static_id=>'action'
,p_link_target_type=>'REDIRECT_URL'
,p_link_target=>'&PORTAL_URL.'
,p_link_attributes=>'target="_blank" rel="noopener"'
,p_button_display_type=>'TEXT'
,p_action_css_classes=>'&BTN_CLASS.'
,p_is_hot=>false
,p_updated_on=>wwv_flow_imp.dz('20261223174633Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736584957215074439)
,p_plug_name=>'Our Services'
,p_static_id=>'our-services_1'
,p_title=>'Search'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_SMART_FILTERS'
,p_filtered_region_id=>wwv_flow_imp.id(25736584633208074436)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'compact_numbers_threshold', '10000',
  'more_filters_suggestion_chip', 'N',
  'show_total_row_count', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223175115Z')
,p_updated_on=>wwv_flow_imp.dz('20261223175115Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25736585039963074440)
,p_name=>'P7_SEARCH'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25736584957215074439)
,p_prompt=>'Search'
,p_source=>'SERVICE_NAME,CATEGORY,DOCS'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SEARCH'
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'collapsed_search_field', 'N',
  'search_type', 'ROW')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223175115Z')
,p_updated_on=>wwv_flow_imp.dz('20261223175115Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/pages/page_00009
begin
wwv_flow_imp_page.create_page(
 p_id=>9
,p_name=>'Request Service'
,p_alias=>'REQUEST-SERVICE'
,p_page_mode=>'MODAL'
,p_step_title=>'Request Service'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261223175757Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223201421Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25736585107567074441)
,p_plug_name=>'Service Request Form'
,p_static_id=>'service-request-form'
,p_title=>'Service Request Form'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223181356Z')
,p_updated_on=>wwv_flow_imp.dz('20261223201420Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25736585893873074448)
,p_button_sequence=>80
,p_button_plug_id=>wwv_flow_imp.id(25736585107567074441)
,p_button_name=>'SUBMIT_REQUEST'
,p_static_id=>'submit-request'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Submit Request'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261223200518Z')
,p_updated_on=>wwv_flow_imp.dz('20261223201421Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25736585402537074444)
,p_name=>'P9_CUSTOMER_NAME'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(25736585107567074441)
,p_prompt=>'Your Name'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223200113Z')
,p_updated_on=>wwv_flow_imp.dz('20261223201420Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25736585579812074445)
,p_name=>'P9_MOBILE'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(25736585107567074441)
,p_prompt=>'Mobile Number'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223200136Z')
,p_updated_on=>wwv_flow_imp.dz('20261223201420Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25736585653908074446)
,p_name=>'P9_NOTES'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(25736585107567074441)
,p_prompt=>'Notes (optional)'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223200215Z')
,p_updated_on=>wwv_flow_imp.dz('20261223201420Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25736585281638074442)
,p_name=>'P9_SERVICE_ID'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25736585107567074441)
,p_use_cache_before_default=>'NO'
,p_source=>'1'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223181356Z')
,p_updated_on=>wwv_flow_imp.dz('20261223201420Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25736585383224074443)
,p_name=>'P9_SERVICE_NAME'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25736585107567074441)
,p_prompt=>'Service'
,p_source=>'select service_name from gov_services where service_id = :P9_SERVICE_ID'
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223181356Z')
,p_updated_on=>wwv_flow_imp.dz('20261223201420Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25736585709145074447)
,p_name=>'P9_TOKEN_OUT'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(25736585107567074441)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223200236Z')
,p_updated_on=>wwv_flow_imp.dz('20261223201421Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25736585924919074449)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert Service Request'
,p_static_id=>'insert-service-request'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_token service_requests.token_no%TYPE;',
'BEGIN',
'  INSERT INTO service_requests (service_id, customer_name, mobile, notes)',
'  VALUES (:P9_SERVICE_ID, :P9_CUSTOMER_NAME, :P9_MOBILE, :P9_NOTES)',
'  RETURNING token_no INTO l_token;',
'',
'  :P9_TOKEN_OUT := l_token;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(25736585893873074448)
,p_process_success_message=>'Request submitted! Your token is &P9_TOKEN_OUT.'
,p_internal_uid=>25736585924919074449
,p_created_on=>wwv_flow_imp.dz('20261223200648Z')
,p_updated_on=>wwv_flow_imp.dz('20261223200648Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Paper Stock'
,p_alias=>'PAPER-STOCK'
,p_step_title=>'Paper Stock'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(25692684962152688982)
,p_protection_level=>'C'
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261224153258Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261224154515Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26956848888454485160)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24286229171089857095)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261224153258Z')
,p_updated_on=>wwv_flow_imp.dz('20261224153258Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26956850360919485548)
,p_plug_name=>'Paper Stock'
,p_static_id=>'paper-stock'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'PAPER_STOCK'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261224153302Z')
,p_updated_on=>wwv_flow_imp.dz('20261224154355Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26956853747133485559)
,p_name=>'MIN_ALERT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'MIN_ALERT'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Alert Below'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>30
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'min_value', '0',
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261224154322Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26956851759222485553)
,p_name=>'PAPER_SIZE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PAPER_SIZE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Paper Size'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>10
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261224154201Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26956852744988485556)
,p_name=>'STOCK_SHEETS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STOCK_SHEETS'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Sheets in Stock'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>20
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'min_value', '0',
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261224154245Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26956854789396485561)
,p_name=>'UPDATED_AT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_AT'
,p_data_type=>'TIMESTAMP'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DISPLAY_ONLY'
,p_heading=>'Last Updated'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN')).to_clob
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261224154355Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(26956850402947485548)
,p_internal_uid=>26956850402947485548
,p_is_editable=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261224153302Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(26956851205829485552)
,p_interactive_grid_id=>wwv_flow_imp.id(26956850402947485548)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261224153302Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(26956851368133485552)
,p_report_id=>wwv_flow_imp.id(26956851205829485552)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26956852260995485556)
,p_view_id=>wwv_flow_imp.id(26956851368133485552)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(26956851759222485553)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26956853273731485559)
,p_view_id=>wwv_flow_imp.id(26956851368133485552)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(26956852744988485556)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26956854240537485561)
,p_view_id=>wwv_flow_imp.id(26956851368133485552)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(26956853747133485559)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26956855293616485563)
,p_view_id=>wwv_flow_imp.id(26956851368133485552)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(26956854789396485561)
,p_is_visible=>true
,p_is_frozen=>false
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Shop Settings'
,p_alias=>'SHOP-SETTINGS'
,p_step_title=>'Shop Settings'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(26973579374501308493)
,p_protection_level=>'C'
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261224175253Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261224175800Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26972003632708697943)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24286229171089857095)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261224175253Z')
,p_updated_on=>wwv_flow_imp.dz('20261224175253Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26972004589961698276)
,p_plug_name=>'Shop Settings'
,p_static_id=>'shop-settings'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'SHOP_SETTINGS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261224175256Z')
,p_updated_on=>wwv_flow_imp.dz('20261224175800Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26972947304294715101)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261224175619Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26972947472988715102)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261224175619Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26972009312974698294)
,p_name=>'DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DISPLAY_ONLY'
,p_heading=>'Description'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN')).to_clob
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261224175800Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26972007375012698289)
,p_name=>'SETTING_KEY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SETTING_KEY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DISPLAY_ONLY'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>30
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN')).to_clob
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261224175800Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26972008392048698292)
,p_name=>'SETTING_VALUE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SETTING_VALUE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Setting Value'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>300
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261224175619Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26972011396580698298)
,p_name=>'UPDATED_AT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_AT'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DISPLAY_ONLY'
,p_heading=>'Updated At'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN')).to_clob
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261224175800Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26972010362405698296)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DISPLAY_ONLY'
,p_heading=>'Updated By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN')).to_clob
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261224175800Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(26972004652734698279)
,p_internal_uid=>26972004652734698279
,p_is_editable=>true
,p_edit_operations=>'u'
,p_lost_update_check_type=>'VALUES'
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261224175619Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(26972005367636698283)
,p_interactive_grid_id=>wwv_flow_imp.id(26972004652734698279)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261224175619Z')
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(26972005448728698283)
,p_report_id=>wwv_flow_imp.id(26972005367636698283)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26972007818405698291)
,p_view_id=>wwv_flow_imp.id(26972005448728698283)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(26972007375012698289)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26972008825292698294)
,p_view_id=>wwv_flow_imp.id(26972005448728698283)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(26972008392048698292)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26972009842732698296)
,p_view_id=>wwv_flow_imp.id(26972005448728698283)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(26972009312974698294)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26972010837786698298)
,p_view_id=>wwv_flow_imp.id(26972005448728698283)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(26972010362405698296)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26972011830089698300)
,p_view_id=>wwv_flow_imp.id(26972005448728698283)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(26972011396580698298)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26972970931682718555)
,p_view_id=>wwv_flow_imp.id(26972005448728698283)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(26972947304294715101)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26972947512169715103)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(26972004589961698276)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Shop Settings - Save Interactive Grid Data'
,p_static_id=>'shop-settings-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>26972947512169715103
,p_created_on=>wwv_flow_imp.dz('20261224175619Z')
,p_updated_on=>wwv_flow_imp.dz('20261224175619Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/pages/page_00020
begin
wwv_flow_imp_page.create_page(
 p_id=>20
,p_name=>'Register'
,p_alias=>'REGISTER'
,p_step_title=>'Register'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261225174028Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261225174546Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(27118741102781890140)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24286229171089857095)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261225174028Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174028Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26972948181231715109)
,p_plug_name=>'Create Account'
,p_static_id=>'create-account'
,p_title=>'Create Account'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261225174139Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174139Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26972948721957715115)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(26972948181231715109)
,p_button_name=>'REGISTER'
,p_static_id=>'register'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Create Account'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261225174546Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174546Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26972948464801715112)
,p_name=>'P20_EMAIL'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(26972948181231715109)
,p_prompt=>'Email'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261225174338Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174338Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26972948390084715111)
,p_name=>'P20_OWNER_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(26972948181231715109)
,p_prompt=>'Owner Name'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261225174228Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174228Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26972948640579715114)
,p_name=>'P20_PASSWORD'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(26972948181231715109)
,p_prompt=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261225174338Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174338Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26972948507437715113)
,p_name=>'P20_PHONE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(26972948181231715109)
,p_prompt=>'Phone Number'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261225174338Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174338Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26972948201088715110)
,p_name=>'P20_SHOP_NAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(26972948181231715109)
,p_prompt=>'Shop Name'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261225174228Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174228Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26972948878913715116)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Register Shop'
,p_static_id=>'register-shop'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'ps_auth.register_shop(',
'  p_shop_name  => :P20_SHOP_NAME,',
'  p_owner_name => :P20_OWNER_NAME,',
'  p_email      => :P20_EMAIL,',
'  p_phone      => :P20_PHONE,',
'  p_password   => :P20_PASSWORD',
');'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(26972948721957715115)
,p_process_success_message=>'Account created successfully.'
,p_internal_uid=>26972948878913715116
,p_created_on=>wwv_flow_imp.dz('20261225174546Z')
,p_updated_on=>wwv_flow_imp.dz('20261225174546Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Smart Print Shop - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24286234810820857110)
,p_plug_name=>'Smart Print Shop'
,p_static_id=>'smart-print-shop'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24286236467618857118)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24286234810820857110)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286235788834857117)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24286234810820857110)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286236128094857118)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24286234810820857110)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24286235399049857117)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24286234810820857110)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24286240524639857121)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>24286240524639857121
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24286240196131857121)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>24286240196131857121
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24286236864864857119)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>24286236864864857119
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24286237873683857120)
,p_page_process_id=>wwv_flow_imp.id(24286236864864857119)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24286238303753857120)
,p_page_process_id=>wwv_flow_imp.id(24286236864864857119)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24286237314511857119)
,p_page_process_id=>wwv_flow_imp.id(24286236864864857119)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24286238774445857120)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>24286238774445857120
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24286239720108857121)
,p_page_process_id=>wwv_flow_imp.id(24286238774445857120)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24286239269928857121)
,p_page_process_id=>wwv_flow_imp.id(24286238774445857120)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261214211914Z')
,p_updated_on=>wwv_flow_imp.dz('20261214211914Z')
,p_created_by=>'owner@example.com'
,p_updated_by=>'owner@example.com'
);
end;
/
prompt --application/deployment/definition
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp_shared.create_install(
 p_id=>wwv_flow_imp.id(26131749504412110233)
,p_deinstall_script_clob=>wwv_flow_imp.varchar2_to_clob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261221131455Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261221131455Z')
,p_created_by=>'owner@example.com'
,p_last_updated_by=>'owner@example.com'
);
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
