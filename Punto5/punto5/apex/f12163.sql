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
,p_default_workspace_id=>5789114343671769334
,p_default_application_id=>12163
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PROYECTO2FBD'
);
end;
/
 
prompt APPLICATION 12163 - Wheels Alpes
--
-- Application Export:
--   Application:     12163
--   Name:            Wheels Alpes
--   Date and Time:   01:54 Wednesday December 2, 2026
--   Exported By:     DA.LEONG1@UNIANDES.EDU.CO
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     36
--       Items:                  110
--       Processes:               34
--       Regions:                 75
--       Buttons:                 40
--       Dynamic Actions:          4
--     Shared Components:
--       Logic:
--         Items:                  2
--         Build Options:          1
--       Navigation:
--         Lists:                  2
--         Breadcrumbs:            1
--           Entries:             12
--       Security:
--         Authentication:         2
--         Authorization:          4
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   4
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
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_PROYECTO2FBD')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Wheels Alpes')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'WHEELS-ALPES')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'6FCCED7BDF0A018ED1921597A0822109479C4132E9149B12C28804F689F03980'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(7609991768000372120)
,p_application_tab_set=>0
,p_logo_type=>'T'
,p_logo_text=>'Wheels Alpes'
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
,p_substitution_value_01=>'Wheels Alpes'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025234311Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461339030055
,p_version_scn=>'15849494016900'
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
,p_navigation_list_id=>wwv_flow_imp.id(7612553717979957996)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(7612554551681958002)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612548429159957986)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612548716384957987)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612549061168957988)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612549365658957988)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612549620263957989)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612549991333957989)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612550278143957989)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612550527031957990)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612550830599957990)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612551162580957991)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612551449424957991)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612551708642957992)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612552062874957992)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(7612552397469957993)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(7612554551681958002)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:vnb1-G39r80BPE-5P2Enpuf0sMSVvBeNQDVbFiNwRto'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030056Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7612567743441958057)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261025030056Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030056Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7612568301771958058)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(7612567743441958057)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261025030056Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030056Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7612568862698958059)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(7612567743441958057)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261025030056Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030056Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(7612553717979957996)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:lNHXnNlSvOPcsmWK61330uWwD0jwKHaFhFqQrQCXLCo'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025234047Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7816906569118359459)
,p_list_item_display_sequence=>130
,p_list_item_link_text=>'Buscar viajes'
,p_static_id=>'buscar-viajes'
,p_list_item_link_target=>'f?p=&APP_ID.:41:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-search'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'41'
,p_created_on=>wwv_flow_imp.dz('20261025223036Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223036Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8819999999999999006)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Calificar pasajero (RF6)'
,p_static_id=>'calificar-pasajero-rf'
,p_list_item_link_target=>'f?p=&APP_ID.:74:&SESSION.::&DEBUG.:::'
,p_parent_list_item_id=>wwv_flow_imp.id(8819999999999999000)
,p_security_scheme=>wwv_flow_imp.id(7615221478738131410)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'74'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8819999999999999003)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>unistr('Crear rese\00F1a (RF1)')
,p_static_id=>unistr('crear-rese\00F1a-rf')
,p_list_item_link_target=>'f?p=&APP_ID.:71:&SESSION.::&DEBUG.:::'
,p_parent_list_item_id=>wwv_flow_imp.id(8819999999999999000)
,p_security_scheme=>wwv_flow_imp.id(7615255180630133707)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'71'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7800535666313562277)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Ingresos por localidad'
,p_static_id=>'create-a-new-entry'
,p_list_item_link_target=>'f?p=&APP_ID.:51:&SESSION.::&DEBUG.::::'
,p_security_scheme=>wwv_flow_imp.id(7615312548459138201)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'51'
,p_created_on=>wwv_flow_imp.dz('20261025212138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025212650Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7796890785568509993)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Demanda por localidad'
,p_static_id=>'demanda-por-localidad'
,p_list_item_link_target=>'f?p=&APP_ID.:50:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-bar-chart'
,p_security_scheme=>wwv_flow_imp.id(7615312548459138201)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'50'
,p_created_on=>wwv_flow_imp.dz('20261025211255Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211801Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7813455160931903991)
,p_list_item_display_sequence=>120
,p_list_item_link_text=>'Detalle del viaje'
,p_static_id=>'detalle-del-viaje'
,p_list_item_link_target=>'f?p=&APP_ID.:42:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'42'
,p_created_on=>wwv_flow_imp.dz('20261025221835Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221835Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7612565285482958051)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7827277676160749994)
,p_list_item_display_sequence=>160
,p_list_item_link_text=>'Mi cuenta'
,p_static_id=>'mi-cuenta'
,p_list_item_link_target=>'f?p=&APP_ID.:40:&SESSION.::&DEBUG.::::'
,p_security_scheme=>wwv_flow_imp.id(7615255180630133707)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'40'
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025234047Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7805373531735093514)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Mi tablero de conductor'
,p_static_id=>'mi-tablero-de-conductor'
,p_list_item_link_target=>'f?p=&APP_ID.:60:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-dashboard'
,p_security_scheme=>wwv_flow_imp.id(7615221478738131410)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'60'
,p_created_on=>wwv_flow_imp.dz('20261025214617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025215043Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7805760690566148004)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>'Mi tablero de pasajero'
,p_static_id=>'mi-tablero-de-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:61:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'61'
,p_created_on=>wwv_flow_imp.dz('20261025215522Z')
,p_updated_on=>wwv_flow_imp.dz('20261025215522Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8819999999999999008)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>unistr('Mi tablero de reputaci\00F3n (RFA1)')
,p_static_id=>unistr('mi-tablero-de-reputaci\00F3n-rfa')
,p_list_item_link_target=>'f?p=&APP_ID.:81:&SESSION.::&DEBUG.:::'
,p_parent_list_item_id=>wwv_flow_imp.id(8819999999999999000)
,p_security_scheme=>wwv_flow_imp.id(7615221478738131410)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'81'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8819999999999999005)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>unistr('Mi tablero de rese\00F1as (RFA2)')
,p_static_id=>unistr('mi-tablero-de-rese\00F1as-rfa')
,p_list_item_link_target=>'f?p=&APP_ID.:82:&SESSION.::&DEBUG.:::'
,p_parent_list_item_id=>wwv_flow_imp.id(8819999999999999000)
,p_security_scheme=>wwv_flow_imp.id(7615255180630133707)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'82'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8819999999999999004)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>unistr('Mis rese\00F1as (RF2, RF3, RF5)')
,p_static_id=>unistr('mis-rese\00F1as-rf2-rf3-rf')
,p_list_item_link_target=>'f?p=&APP_ID.:72:&SESSION.::&DEBUG.:::'
,p_parent_list_item_id=>wwv_flow_imp.id(8819999999999999000)
,p_security_scheme=>wwv_flow_imp.id(7615255180630133707)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'72'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7823326427666680341)
,p_list_item_display_sequence=>150
,p_list_item_link_text=>'Mis solicitudes'
,p_static_id=>'mis-solicitudes'
,p_list_item_link_target=>'f?p=&APP_ID.:43:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-ticket'
,p_security_scheme=>wwv_flow_imp.id(7615255180630133707)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'43'
,p_created_on=>wwv_flow_imp.dz('20261025232405Z')
,p_updated_on=>wwv_flow_imp.dz('20261025232940Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7621962459775832854)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>unistr('Mis veh\00EDculos')
,p_static_id=>unistr('mis-veh\00EDculos')
,p_list_item_link_target=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-table'
,p_security_scheme=>wwv_flow_imp.id(7615221478738131410)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'20'
,p_created_on=>wwv_flow_imp.dz('20261025042250Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042829Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7627942239812888287)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Mis viajes'
,p_static_id=>'mis-viajes'
,p_list_item_link_target=>'f?p=&APP_ID.:30:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-history'
,p_security_scheme=>wwv_flow_imp.id(7615221478738131410)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'30'
,p_created_on=>wwv_flow_imp.dz('20261025053558Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054934Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8819999999999999002)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>unistr('Perfil p\00FAblico de pasajero')
,p_static_id=>unistr('perfil-p\00FAblico-de-pasajero')
,p_list_item_link_target=>'f?p=&APP_ID.:77:&SESSION.::&DEBUG.:::'
,p_parent_list_item_id=>wwv_flow_imp.id(8819999999999999000)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'77'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7623835925712033489)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Publicar viaje'
,p_static_id=>'publicar-viaje'
,p_list_item_link_target=>'f?p=&APP_ID.:31:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-car'
,p_security_scheme=>wwv_flow_imp.id(7615221478738131410)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'31'
,p_created_on=>wwv_flow_imp.dz('20261025045617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025052156Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7815776550387245636)
,p_list_item_display_sequence=>110
,p_list_item_link_text=>'Registro pasajero'
,p_static_id=>'registro-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'11'
,p_created_on=>wwv_flow_imp.dz('20261025221138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8819999999999999001)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>unistr('Rese\00F1as de conductores (RF4)')
,p_static_id=>unistr('rese\00F1as-de-conductores-rf')
,p_list_item_link_target=>'f?p=&APP_ID.:70:&SESSION.::&DEBUG.:::'
,p_parent_list_item_id=>wwv_flow_imp.id(8819999999999999000)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'70'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8819999999999999007)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>unistr('Rese\00F1as recibidas (RF7, RF8, RF9)')
,p_static_id=>unistr('rese\00F1as-recibidas-rf7-rf8-rf')
,p_list_item_link_target=>'f?p=&APP_ID.:75:&SESSION.::&DEBUG.:::'
,p_parent_list_item_id=>wwv_flow_imp.id(8819999999999999000)
,p_security_scheme=>wwv_flow_imp.id(7615221478738131410)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'75'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8819999999999999000)
,p_list_item_display_sequence=>200
,p_list_item_link_text=>unistr('Rese\00F1as y reputaci\00F3n')
,p_static_id=>unistr('rese\00F1as-y-reputaci\00F3n')
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-star'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'70,71,72,73,74,75,76,77,78,79,80,81,82'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8819999999999999009)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'RFC1 Top conductores'
,p_static_id=>'rfc1-top-conductores'
,p_list_item_link_target=>'f?p=&APP_ID.:78:&SESSION.::&DEBUG.:::'
,p_parent_list_item_id=>wwv_flow_imp.id(8819999999999999000)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'78'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8819999999999999010)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>unistr('RFC2 Evoluci\00F3n reputaci\00F3n')
,p_static_id=>unistr('rfc2-evoluci\00F3n-reputaci\00F3n')
,p_list_item_link_target=>'f?p=&APP_ID.:79:&SESSION.::&DEBUG.:::'
,p_parent_list_item_id=>wwv_flow_imp.id(8819999999999999000)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'79'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8819999999999999011)
,p_list_item_display_sequence=>110
,p_list_item_link_text=>'RFC3 Comparativo universidad'
,p_static_id=>'rfc3-comparativo-universidad'
,p_list_item_link_target=>'f?p=&APP_ID.:80:&SESSION.::&DEBUG.:::'
,p_parent_list_item_id=>wwv_flow_imp.id(8819999999999999000)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'80'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7818461565208082818)
,p_list_item_display_sequence=>140
,p_list_item_link_text=>'Solicitudes recibidas'
,p_static_id=>'solicitudes-recibidas'
,p_list_item_link_target=>'f?p=&APP_ID.:33:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-inbox'
,p_security_scheme=>wwv_flow_imp.id(7615221478738131410)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'33'
,p_created_on=>wwv_flow_imp.dz('20261025224823Z')
,p_updated_on=>wwv_flow_imp.dz('20261025225929Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(7802014178409614602)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Viajes por conductor'
,p_static_id=>'viajes-por-conductor'
,p_list_item_link_target=>'f?p=&APP_ID.:52:&SESSION.::&DEBUG.::::'
,p_security_scheme=>wwv_flow_imp.id(7615312548459138201)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'52'
,p_created_on=>wwv_flow_imp.dz('20261025213021Z')
,p_updated_on=>wwv_flow_imp.dz('20261025214029Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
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
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800001000494441547801EC5D7B7454D5B9FFF63C9249422699C913508410C027AF0490C8BDADF7D6C7BD5AFFF0AE7A5DF7AE75B5B7AB90A80965AD7BAB026DA90BD2D6';
wwv_flow_imp.g_varchar2_table(2) := 'B6564881846A5F6AD7EA12B416A40BF181B53C82588B224411E52184775E9379CFEC7EDF9E890D9899CC9C73E675CE3EEB7CE7B9F7F77DFBF7FD66EF7DCEDE336302B9480454202009A4023C9915401248B24015029240AAE093992581240754212009A4';
wwv_flow_imp.g_varchar2_table(3) := '0A3E99591248724015028A09A4CAAACCAC1B0424817413CACC1444122833B8EBC6AA24906E429999824802650677DD589504D24D2833531049A0CCE0AE1BABE9275002D0FDEF8F9E2E7EE0F1B5D5CD8F774C6E7EAC7D46CBCA0D0D8B57B5DFD2BCB2FDAB';
wwv_flow_imp.g_varchar2_table(4) := '46102A2B9599CA4E181016844902D0A53D496609C4397BA8B5E3EA96D68EFB16AF5ABFAE6555C7BE9655EDFE31C140BF2560EE6601FE3133C3DF80857772805718833F1A41A8AC54662A3B6140581026844D4B04A3B58419610788216470492B819A5B7F';
wwv_flow_imp.g_varchar2_table(5) := '59B1B875DD5DCD2BD7AF6A695DBFBDA5B5A3C7C4F92104E1D71C581300AF432CAC28721D1901C44660F4006146D8118602CB551D2BA9765EB2E229E7C8595373357D04C24F0A0BFB1B70F730636C2970F6152C52098A5CD5215012C1922F333178389C17';
wwv_flow_imp.g_varchar2_table(6) := '68407231752A13CF9D72022DECE8B02E6E5DFF4DFCA47401833F00B006904B4A10E00037E1077433627D68716BFB3708FB94181AA634A5045AB272FD78DB79D88D85DA8036A7A2C8353D084CE31C9E2A38CF773563B72195265346A0E6D6F66B438C7546';
wwv_flow_imp.g_varchar2_table(7) := 'FB35A92C83D41D0301AC91EA19F7EF5EF2D886EB6224517D3925046A59D9B18071D885DE8D47D168956A14223039640EEF6C6EDDF02585F9E366D39C4054F300E3DBD0AAEC20230859B296301EDE9A8A9A4853022D5CD1518835CFF3085A218A5CB30B81';
wwv_flow_imp.g_varchar2_table(8) := 'C2A025FC7B8A91966E694A209B25BC0E9DBB1645AE5988007EB8AF8BC64833EF342350F3AAF5F70363F769E69954941A04304622561A69D784404B9E78A280017B42239FA49A142380B1FAE942EC6E686146130285DC8554F338B47048EA480B024E9B85';
wwv_flow_imp.g_varchar2_table(9) := 'FF8F1696D413887324347C0BB277919E8D8400632D5A0C79A82650CB0F3B6E43FFA6A1C835A710E0D74463A7CA6BD504E26190B50FE4E6A245EC5411E8FE15BFB231805B72133EE935C58E1E80D420A18A40A566EF8D685C950ECC2FD7CC2160E28305F3';
wwv_flow_imp.g_varchar2_table(10) := 'D4985715FCB0D9440452635FE6CD30026A63A88A40D88B9704CA3001549BE75C550C151388D3E33BC002D505C8620506712D33047AF0C7EBAA10E03214B9E63602550FB6FE5C711C15D740F961AB62A3B98DB7FEBCCF33E5552B2D9562028539C8291B4A';
wwv_flow_imp.g_varchar2_table(11) := '51CFB27C6A62A982404149A02C23825277C25C792C151388315381528765BEEC4280719345A9478A09C46513A614F3ECCB67022B285C141308640D141BF21CBBA3A632504C207338A498B5B982EF607F1F90E48ABF8AFD545119282610071654EC700E64';
wwv_flow_imp.g_varchar2_table(12) := 'ECEF390F83034820143ACE019733E2A2620265C4DB3419EDBB780EBC6E375455960BA1E3BE8BE7D3643DB7CC48025D16AFDE0B67C1E7F180D3510A7366CD10E27496E23537F45E3877596A792A09348C03FD3D17C0EFF542B17D0CCC9F331BCC669390F9';
wwv_flow_imp.g_varchar2_table(13) := 'F5B3A1A4C48EF73C4069866531FCA1245094026E573F365B83505C3C0616CC9B03168B397A07C4710312AAA8A850A4F10C0E7C7ECFE80726A30340E5F779DDE0EAEB85C2421B34CCAD833CEB17DFABE5E55961C18D73A000D30CF4F680DFE7A5AC1A4BEE';
wwv_flow_imp.g_varchar2_table(14) := 'A9333C81C2E1B06896186330AFBE0E6CF97931A348F7E6CD9E05CCC4A01F3BD59437666283DC303C81FAF1719DE368E2D5536AC13EA670D4B09760FF686A6D0D1079067A2F8C9A5EEF090C4D208FDB05439DE6293557251CEB693593C08E44A2A7359FC7';
wwv_flow_imp.g_varchar2_table(15) := '9D703E3D26342C81A80671F5F500630CEA67CE006A96120D30A5AD9B7183C83BD07B1138368389E6D55B3AC31268B0BF1703CFE1EAA953126ABA2E0FBC1D9FD6A8D92322D21BEBCBEF1BE5DC90040A0602E01974413E7698E925E1C59E3E502294979ECE';
wwv_flow_imp.g_varchar2_table(16) := 'DCAE010885743DB213F3F3604802B9B0F621447C3E3FECDCBD17DE52283BF7BC0D7E7F805401D568E220339B8C59351C8142C100769C3D70D595E3E06B77DDA6894CB8621CBE60741BB216321C81A8B9A18FEBED37DF0477DC3C5F13B9FDE6C84F5F7B07';
wwv_flow_imp.g_varchar2_table(17) := '0749B5A1C45004E29C634D3108661CA6987DDD54CD025D77FD34A1935E0B68A6344714198A405ECF201089E6CE9A0EF93834A1558C4857FD8CEB201C0A010D8B68A53717F4188A403E8F47C4647EDD0D621F6BE3C5CEF596D776C1FA675F10B2E5F5DD40';
wwv_flow_imp.g_varchar2_table(18) := 'D762A5A7EBF3674FA71D0CD9102706D818864054F3F87D1E282A2A80E9D36A6286F6E499F3F0E80FD7C2C62DAF40E73BEF09D9B8799BB876EA6CECA18B99D7D64241814D74D0632AD7E10DC31088C8031CA0A17E56CC3086F08D72FB339BA0DFE5827FFF';
wwv_flow_imp.g_varchar2_table(19) := 'CA3FC3035FBF179AEEFF4F714CD7DA9FDD049426968286FA99628C2CE0F7C54A9275D7D53A64200245827AE3ECEB636276F8E8493871B21BE6D54D874913C68BA10A93C9248EE7611375FCC429F8E4F8A998F9E7CE8AFC2545C017B11533A18E6E188640';
wwv_flow_imp.g_varchar2_table(20) := 'A1805F846DF28471623FD2E6B3EEB3E272B9A354EC876FA65F33599C9E3C7D4EEC47DA4CBA62ACB81C0C466C89139D6F0C43201ABEA0F1AB78F1B4171789DB5EFF1709F0C9F16E716F4C9C291F34118D26A5912D91D8001B4310881EAF69D0D3516A8F1B';
wwv_flow_imp.g_varchar2_table(21) := 'D21A7C3B4D09BA3EFA0477D861C26D64E5D075F853000630199B3688B39496D821886FBBF17D419C54FAB96508020D0D745270E385AEDC6187BBEFB8058E7FD60DCF6DDA0A6FEE7947081D1FFFEC147CEDABB781C33E269E0A282B2D01EAAC87C2A1B8E9';
wwv_flow_imp.g_varchar2_table(22) := 'F472D31004A247780AD86804A23477FE6B03FCD7DD77C0000E4B1C38F81190B8F0F8BFFFE34EF8B72F8FFE635EF4ED0DD263943942C620103E9E53504B8AE3D71E94C6C418DCFA4F73E0E91F7F07563DF210FC60690BACFFC1A370CB827AA07B94269E0C';
wwv_flow_imp.g_varchar2_table(23) := 'D9A026335EBA9CBF172D80210814E661515C4749B1D827BA195F550E632B9C60B57CF15B1AB1740CD908CB262C1644B97B3D1DB50263D8D3268886F7C1E95CA762881A88B14850FBFA5D290F634F5FE44B878C456CA6DC60860D188240261629666F7F24';
wwv_flow_imp.g_varchar2_table(24) := 'B8A9C47CC806C337D8A9B4932DBA23C8668B3729F263289843C14D9119A1B6AFAF5FEC6908441CE87C6308020DCD42EC8D06379531BDD0DB27D4BB5D112289131D6F744F20FA5D1F5FF4CB7FF4CD8B6462F9E1A7278024993C4336E83785E85BAFC9E4CD';
wwv_flow_imp.g_varchar2_table(25) := 'C5B4C91328874AD977F11C1079C68FAB86B1D555E01A74434F121DE95F3CB7099EFADD0B0997F842EF0078BD3E618B6C128988C0092BC8C184FA2410E7403F06E5F378A01A895337FD7AA8AE2C17E13974E498D827B20987398442893F8F1FFC18C7CB50';
wwv_flow_imp.g_varchar2_table(26) := '71755505089B68DB87B51F1159AF6363BA24505FCF793133B00A033977D60DC04C0C2A2B22FFCC70A0EB08863835EB81AE8F85E2EA8A7261936CD3CFE4F990C8E493B8A9B38DEE08E41EE8C766CB0315E54EA0C9F38C45DEC7D8F2F3A1C45E0CFB3F3884';
wwv_flow_imp.g_varchar2_table(27) := '9541E2B50A24B88471B864FF812E287594007D5B95B231C6C44FE495391DC227F28DAEEB497445209A87E31AE885828202983B7B265CFE285D55550983831E381E9D38A665208F9E3C0334F1BEBAA2F212B566B309E6D5CF029B2D1FC837FA62E3250972';
wwv_flow_imp.g_varchar2_table(28) := 'FC443F04C27E4F5FCF393195A27EE60D60B1FCE327EA866244CD091D1FA4B93D74A0A11C3C7C5468ABAC8C3495E224BAB1A22FB3B11F46D33C44A71A7D8DDECAF99D6E08E4F7FB20140882C3510A4E6C46468A8C039B30ABD5026FEDF92B84350C224DB4';
wwv_flow_imp.g_varchar2_table(29) := '7F73F75E20DD646324DBD4A452134AB564203ABD76A474B9762D8D044A2D344393C6A8BF11CB12630C265D35014E9D3E0BEF1CF83056B2A4AFBFFD5E179C3BDF03359326C6CD5B5EE614F743C1A0D8EB61A31F024583525EE6881B97C93513C16236C38B';
wwv_flow_imp.g_varchar2_table(30) := '5B5FD7A416A29A6CD3CBAF8ADAA776E284B8B62581E2C293D99B1C9F82C883027CDAA27D2CC9C3FEC8D42993452DF4EE078763254BF8FABEF73FC4DAE7224C9B523B62BF6BB8A2C2029B380DEB68AE906E6A201199043735575D29BE1BFFD2B61DAA1EE9';
wwv_flow_imp.g_varchar2_table(31) := 'A9F67971EB6BF8846503FA1E5982E67595CC9004A247EB69536B8126CAEF57F162916AB0EE33E7E09AA993BFF0CA40572C895318431288F09878C578AC39F2E1998D5B60D0E3A54B4989DBE313790B0B0BE0CA716393CAABA7C4862510BD39A6178E172E';
wwv_flow_imp.g_varchar2_table(32) := 'F642FBB32F24D59451D3B5F6998D40D3436CF97940BAF4448A64CA920B044AA63C09A5F5F903F056E73EE8E9E90586E364EF1FFC08B6EED893505E4AF4F26BBBE0834387455E9ABE41BA4827DD339A188E402E971BFEBCAB1368E6A0ADB008CAAAC68319';
wwv_flow_imp.g_varchar2_table(33) := '9FCC366E7E050E1F3B396AFC697ED00B5B5F1579282FE9205DA4D3ED8EFCFED0A84A7494C0A4A3B28C5A14AA2DDEDCDD0914E8227B09D81D65603299705F2E9AB0D5BF780E8626C593B2C8CB6A4E8742CEF7F4C39AA77F27D296382BA279CB807491CE1D';
wwv_flow_imp.g_varchar2_table(34) := '3BF7404F1AE65D0B67B264631802759F3D077FD9F3360471B8C3EEC4A017977C1E026B5EBE20014D38FBDE4FDA61E39F76C0CB6FEC068FD70B6EEC60D3315DFBFE131D6230768CBD142CD67FFC294B11EA229D01D4FD975D7BE1F459E3FCBBA1E9731475';
wwv_flow_imp.g_varchar2_table(35) := '7C70E4E809D8BBEF6F403F8EE0A8A8025B41E4573860D8422420E9770DC2965776C0F37FDC0634BB90848EE9DA00DEA33485C5F661392387A49374731C31EDDCF72E7C7AECB3C80D9D6F754FA00387E8FBED5DA2CFE2ACA806AA6D62C5949AA28AB15700';
wwv_flow_imp.g_varchar2_table(36) := '11A1B4BC523451D4C4D1315DA37B9426567ED24D364C6633BCF7C12138D075385652DD5CD72D81FCD89C74BEB31F8E7C7A0C2C7979488AB14822EBA881A3AF0059B149CBCBB7013026848EE91ADD835116B3C50A4422B279E493A3B0F7AFEF01356DA364';
wwv_flow_imp.g_varchar2_table(37) := 'CBD9DBBA23D01B6FED8697B66E873F6D7F034E9F390BF494E428AF12B549BAA264329B816CDA0A0BA1FBF419D8BAFD0DE113F9962E1FD265473704A21A220F075285D80AA0A0680C50D3434F5A8C614DA200D17CD443A2202B565E4C3CDD910FE44B9ECD';
wwv_flow_imp.g_varchar2_table(38) := '06C237F4D18AA2446736E6514CA03083ACFAA7351BBED329C59A4648590514973A3160D80CA9409D7490A850217C201DA5659548E82A21D4E156A353F3BC3CACF805966202E1873AAB08A439A80652A826968A09C455B0D640B1C989A2AA89A562029998';
wwv_flow_imp.g_varchar2_table(39) := '45D64039418FD19D54134B1504CAAE3ED0E830C914B110C0F164C595816202010F2AEE78C52A48D65C379A232A62A998403E3357CC5AA3C527DBCBAB26968A09142CB1D05FD7243F952FDBD1349E7FDE682C15955C3181362C5A1400E09D8AACCA4C5984';
wwv_flow_imp.g_varchar2_table(40) := '00EF8CC452994B8A091435B723BA97BBDC4540550C5511C8140655C6412E1947406D0C5511A83764A389C4B21F94711A2876C01B8DA16205AA08F4EB155FF772062F29B6AEBB8CB955208A1DC5508DD7AA08240C87C34F8ABDDCE41E021AC44E3581DA96';
wwv_flow_imp.g_varchar2_table(41) := '3F40CD987C1ACB3DFA744663A7CA73D5048A58E7B2168A0091435B6D62A609819C81331B113963CC22C782EA603D198D99EAA26842A0152B560481C343AABD910AD28200E7D02462A681354D08447EAC59DE484F63ABE9584A5623B0BA6D79E366AD3CD4';
wwv_flow_imp.g_varchar2_table(42) := '8C40E490B79CFD3F0E6FBC4DC7529242202D89F1B17D472446DA99D3944034A66232C13DE8874659D700000236494441545E2F8A5CB30B8133266EBE9762A4A55B9A12881C7BF2D1A6A3DCC4FF058F8FA2C8352B1060C7B8196E5BBDEC9B67B476477302';
wwv_flow_imp.g_varchar2_table(43) := '91836D8F36BD1B62C17A60FC553A979239041883D7432C50D7F648E3FE547891120291A36B973E74A1BBB6EC763C6E47916B0610E0C07F7AAAD6792BC52255E653462072F8F97BEE09AD59D6D8848FF84D78EE47916B7A10F0300EF7B62D6BFA3F8A412A';
wwv_flow_imp.g_varchar2_table(44) := '4DA69440438EE3237EBB99F31A7C0AF81E073831745DEE3547005FE6B21588F594D5CB1B7F0F6958D242202AC7CF96379D6C5BDAF8D8E929CE49C0F9DD48A46D781D77B895AB62043063086533077667F714E7C435CB167D9FB0C66B6959D346A0A1D250';
wwv_flow_imp.g_varchar2_table(45) := '95BA6679D38B6DCB1A6FF79A9903ABDA2FE1BD6F21A97E030CDEC763FDFC0F001646E33548187180DF72CE967066FAB2CD62756037E1AEB6658B5E266C35B637AABAB41368B8471B1E59D48755ED9F1180D548AAFBD72C6D9C8EC75697C56A0F5A4363B9';
wwv_flow_imp.g_varchar2_table(46) := '95D5F210CC046EBA8901DCCA39DC6504A1B25299A9EC8401614198103684117EF8EE6B5BBEE8C9B6A50BDF7CFCE16F0C4006978C122856B97F89A0ACFBF683A7DBBEBDE848DB771BF7AF59BE70D7EA658DDBE915BC1184CA4A65A6B21306840561120BAF';
wwv_flow_imp.g_varchar2_table(47) := '4C5ECF4A02651210693B3904248192C34BA6BE0C0149A0CB0091A7C9212009941C5EFA49AD514924813402D2A86A24818C1A798DCA2D09A411904655230964D4C86B546E49208D8034AA1A4920A3465EA3724B026904A471D45C5A5249A04BF190674922';
wwv_flow_imp.g_varchar2_table(48) := '200994246032F9A508FC1D0000FFFFB1E0AC3600000006494441540300A460E68A39F510480000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7612555916811958005)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700001000494441547801EC5D796C1CD779FF6697C7F2E69214458A97EE833AAC239215C35793A66DDCF68F262D90066891162850348581A6400B146861A0688B0685DB';
wwv_flow_imp.g_varchar2_table(2) := 'A271E016699DBAF2D1AA7612D91692C87224C5A224DB9275CB92755FD6418A14B9BC77C9BCDF1BCE9B59EE35BB9C5DCEEC7C04DFCCF7BEF7BDF7BEF77BEF37F3E6CDB18167FFEEC5690E8C815FC74080F88F11F031024C001F773E379D8809C0A3C0D708';
wwv_flow_imp.g_varchar2_table(3) := '30017CDDFDDC781F13803B9F11E029108F019F23C067009F0F00BF379F09E0F711E0F3F633017C3E00FCDE7C26801F4700B75921C0045050B0E0470498007EEC756EB3428009A0A060C18F083001FCD8EBDC668500134041C1821F1098DD4626C06C4438';
wwv_flow_imp.g_varchar2_table(4) := 'EE2B049800BEEA6E6EEC6C049800B311E1B8AF106002F8AABBB9B1B3116002CC4684E3BE42C04704F055BF72636D22C004B009149B1527024C80E2EC576E954D049800368162B3E2448009509CFDCAADB2890013C026509E3663E75322C00448090D27F8';
wwv_flow_imp.g_varchar2_table(5) := '010126801F7A99DB98120126404A6838C10F083001FCD0CBDCC6940830015242C309C58040A63630013221C4E9458D0013A0A8BB971B9709012640268438BDA81160021475F772E33221C004C88410A7173502454C80A2EE376E9C430830011C02928BF1';
wwv_flow_imp.g_varchar2_table(6) := '26024C006FF61B7BED10024C008780E462BC890013C09BFDC65E3B840013C021205D550C3B631B0126806DA8D8B0181160021463AF729B6C23C004B00D151B1623024C8062EC556E936D049800B6A162432F2090AD8F4C806C1173C83E168BD240EF5D19';
wwv_flow_imp.g_varchar2_table(7) := '203B542C179325024C802C0173C23C168D52FFFDBB34313E2E0364E89C289BCBC80E0126407678CDD93A169D1483FF0E4DC562AA2CC8FDF7EF10D29492858220C0042808CC7A259313E3F4400CF4A9A929A9A8AAAA240444A0435A747202510E05428009';
wwv_flow_imp.g_varchar2_table(8) := '5020A031F8077AEFD1F4D4B4ACB1AAAA821EDFBE5506C85022AD5F5C17C016710EF947A08808907FB072AD61627C4C4C7BEED2F4B431F82BC5C0DF46A1F232191EDFBE4D9D094002108549902BDAD9E50B6467CED6D922808BDB870FEEAB6CD53555F4E4';
wwv_flow_imp.g_varchar2_table(9) := 'E7F5C16F284104E88CE9108832D0774F5C13440D13DEE7090126409E8045B1D362AE3FD0278EFC33D39E5045889E78742B95959522392E40872951281492FA699167E001A64CFAF58254F2C6710498008E433A53A098EEE0C81F8BEAAB3D25A52562F07F';
wwv_flow_imp.g_varchar2_table(10) := '2EE9E09FC921A7438F6DDB42A52541A98A4D460965C8086FF2820013202FB0120D0E3C906BFC285E0B68F4D8D62D5459598168DA50535D49DB1FFD1C210F0C27C4BD82A187FD1039E4010126401E401D1D1EA2B1916155F2B6CD1B295C5FABE2998486BA';
wwv_flow_imp.g_varchar2_table(11) := '5ADAB669A3321B8D0CD1E84844C5130456E48C00132067E89267C43AFED08079C45ED7BD9A5A9A9B921BA7D1B62C6CA2EE352B95C59038A3442727559C05671060023883A32C05AB370F1FF44A199B969685B46C7107C49CC28A255DD42ACA9099C50AEA';
wwv_flow_imp.g_varchar2_table(12) := 'C37EB19A24AE2D649C378E20C004700446BD90C8E0805ABA0C85CA69CB86B57AC21CB69BD6775348AC1EA1085C1447861E42E4E010024C0087809C1037BB3057378AC3BCBF646635C7D0E5B22F2D2DA1AD1B37A8AC234383C437C9141C73169800738690';
wwv_flow_imp.g_varchar2_table(13) := '685AACF70FF6F7A992D6AC5C91D545AFCA98426808D7D1CAE54B552AEAC2744B297C2CCCB5E94C80B92228F26399124F740A9170A777C5B22E888E86D52B96AAC72562D128457869D4117C99007384313A3911B7E4B979C33AD2346D8EA52666D7348D36';
wwv_flow_imp.g_varchar2_table(14) := '89B28D94D1E108457955C88023E73D132067E8F48C38FAEB125157473B85C51ABE11777ADF28A6429D1D6DAA585C74AB080B3921C004C809363DD3F8D8084D8A3BB588E15187EED52B20E63574AF5A41A80B954C8C8DF205318098436002E40A9E588FB7';
wwv_flow_imp.g_varchar2_table(15) := '1E81D7AD5E496562C526D7E2ECE62B2F2BA5B5A22EC3DE7A063274BCB78F80870960BF91F9B0C4A309589737CA3E7EEA2CFD68F79E828413A22EA3DEE8C4048D8F8E1851DE67890013204BC0608E25C8E141F7DC908A0C9A8F5EC03F0EF6116002D8C74A';
wwv_flow_imp.g_varchar2_table(16) := '598E8D4408EFF02AC53C0BB1688CCF0239F601132007E04622432AD737FFF06BF4FD7F7E6E5EC29FFCC1D7941F23C3A64F4AC9424604980019218A37C0230F3171230ADA9AEA2ADABCD67C6213BA42862DEB5652ADF0017562352A2AEE4940E6601F0126';
wwv_flow_imp.g_varchar2_table(17) := '807DACA4A5F5E8FF2B4F3D46C1C03C40283D2159F7179EDC3E1323B2FAA6942CA44560FE7A2FAD5BEE4CC4911F6BEFF04ED3347AFAF39B20CE6B78EAD14DEACEF3D8E8B0ABAE4DE615189B9533016C020533BCE9853DC2F62D8F504D5525C4790DE1DA6A';
wwv_flow_imp.g_varchar2_table(18) := 'DABA699DEEC334D1D830BF39A683616FCB04B08793B41AB3ACB77FE1F1AD52E786CD171FDFA6DC181377A75584858C0830013242A41BE002D378E2B3A1BE96567499CFE4E816F6B6038311FABF77DEA3E7BFF71A3DFB37FF2403E49DBB7F4648B3574ABC';
wwv_flow_imp.g_varchar2_table(19) := 'D5AA251D545B532D95B831E6A6255AE9948B374C009B9D333E36AA2C37E7F8A6D7C9F397E9AFFEF13BB4FBDD0374F2CC791A1C8AC800F99D3DFB651A6C544559089B36742BEBF1223E0BA8463A2430016C02695CFCC27CFD9AE5D86515F6F61CA5E75F7C';
wwv_flow_imp.g_varchar2_table(20) := '994646C652E6431A6C7E76E8584A9B54091B569B3E597D4D65CF7A1D0126808E43DA2DA6149313FA579B03C100ADC9F28597DBF7FAE8D537DF51752CE96AA7AFFCC697E89BE2461602E4259DE694EA15617BB737BBC71BD6AE58AC568326C604C9A6C515';
wwv_flow_imp.g_varchar2_table(21) := 'B1AA918554083001522163D15B8FA8EB562DCFEAA9CFD8D4147DF7BF77522CA67FE2707DF74A7AE68B4F502B3E95229652C5A895F233BFFC04AD9BF90C4A341AA31777BC41C86B7123AD88EF8BAE5EA9BF368967952626C6D3DA73A28E001340C721EDD6';
wwv_flow_imp.g_varchar2_table(22) := 'FA12FA236B57A5B59D9D78F9C66774F3F61DA9AEAC0CD1938F6E9672E246A327B76F26D820EDCAB59B74FDF63D88B6C3C66ED337DC19B69DD1C7864C001B9D8F1520C36C9965AA62E8D2EDFBFACDA746977675128EF894E24FD334923633E9BDFD033392';
wwv_flow_imp.g_varchar2_table(23) := 'BDDDF2C5EDCA301AD5A76C4AC14252043C4480A4FE1744396979C6A6B5B931AB3A0787CC4F24565767BE71565D657E3FF4E1A099D74EA5AD0B4CDFA2FCBEB01DC888099001263CFE4033D7938D0DF58437B23264894BB6122612C9FCE24A64D85C6E6D59';
wwv_flow_imp.g_varchar2_table(24) := 'D0105756A648654539D5D7D64833DDEF19C7A58637C91060022443C5A2B34E25DA17B55852EC89EDADCDCAF0CAB51B4469566770F17AE9EA7565DF61C9AB9419848E36D347EB992B4336DF2633013274BD752AD1DEBA30837562329ED5316E9C0D8F8CD2';
wwv_flow_imp.g_varchar2_table(25) := 'FEC3A9D7F80F1C3E4AA3A362095314B3717D37D5D5540929BBFF368B8FF22C905D76DF5933013274B9F5A74B17B52CC8609D3CF9F7BEFA6531752A9389A7CF5D9077823FBBD72BCF0638EA7F76BF8F76EF3D40A7CF7D2A6DCACBCAE81BBFFD8C94B3DD58';
wwv_flow_imp.g_varchar2_table(26) := '7D8C5AAE5DB22DC72FF64C800C3D8D9B60864978667E6DC4EDEEC3B5D5F4BBBFF565657EE5FA2D7AF3ED3DF4C24BAFD3774578F3AD9FD2956BB754FAD7BFF28C98CBEBCFF64865169BB0C547ABEF5914E12B53264086EEC6773F0D13DC6C32E46CF74F6F';
wwv_flow_imp.g_varchar2_table(27) := 'DF44DFFAE3DF57EBFCC9F2E31E006C9E7AD4FC718C6476E974F82AB5913E3DADDF7C33E2BC4F4480099088499C66DA72D13A1702A0D00DAB96D2DFFFE59FD2AF7FE929DA20EE086359B4BEAE46CABFF9AB4FCB34D8C036D760F591CF009951640264C068';
wwv_flow_imp.g_varchar2_table(28) := 'DA7214AD28D7E7F119B2A44DAE17D3A1DF79E697E85B7FF475FACEDFFE05FDCB737F2EE5AFFEDAD3394F7BAC155A7DB49EBDAC362C9B0830014C2C924AD6A368B90304485A89834A5C401BC5597D3774BC8F478009108F47426C7ACABC99649D5E2418BA';
wwv_flow_imp.g_varchar2_table(29) := '44112A377F83787ACAFBD700F9869509900961CD34F0C21155234D393C6DDCC2561A166623C004988DC8ACB8661950E3E3EEFF95C6B199F716D00C4DD3B0E390060126401A7090A469E6201A9BF000012C24D534EE5EF461BAC008A54347A469960F5F8D';
wwv_flow_imp.g_varchar2_table(30) := 'CDFC168050BBF6DFEAA31630C9EB5A87E7D9312640860E080483CA62DC036780D171F33D8060C0F45D35828538045C4C80383FE72D12089810599FED9F378732546CF551630264408BC8ECDD8CA6FE3498B6DC09BED7D7EF7A10EE5B7CB4FAEE7AC7E7C9';
wwv_flow_imp.g_varchar2_table(31) := '4126401AE087061E90FCC2C28C8D170870B7F7C18CB7247C1F25B441295848408009900089AE18ECEF23FC14A91ED3B7F7EEF7EA828BB7F72D04809B6803930048240F4C8024B860C08C8D24BE8F7B07CFF027B1CF453530344CFFF0C2F765809C4B19C9';
wwv_flow_imp.g_varchar2_table(32) := 'F2DCB97F3F41CD244880442998000A0A5DC0E0C780D16344ED6DAD8648F7661D5D55420EC2D1539FD0F98B5765801C57C41C22BD7DE69724DA2CBEA34D68DB1C8A2ECAAC4C004BB7CE9EF67476B4115E676C6A325F4EBF7127F1086B29C2B6386659AEB4';
wwv_flow_imp.g_varchar2_table(33) := 'CAB60B486278EDD65DA56D6A6AA42D1BD612DA60284102B4D188F39E5781D418C0C0B04E7BBA3ADB69D3FA6ED2348D1A1BC2CAEEC265F3A575A5748970E1CA0DE5097CD6344DB6016D3112D046B4D588FB7D1FF03B00683F060406066484A54BBA68E3BA';
wwv_flow_imp.g_varchar2_table(34) := '35106568ACAF977B6C3EB974153B57867317AF28BF9AC2A6CF680B9340411327F89E0098175B07FFF2A58B69FDCC373A0DA41AEAEB0C914E9FBBA064370953E27EC5D9F317A54B9AA651D8E233942001880D19016D46DB21FB39F89A002391C1B8A5CE95';
wwv_flow_imp.g_varchar2_table(35) := 'CB97D2DAD52B12C643B02448F575B5523F3A3A4EB7EEBA6F39F4B6F0696C4CFF206EBD18FCC16062D782D820B86C88D8E09A001808D135FF85762411A5427B304FF5E18BCF9187E68A0906FF9A95CB527AB370E1029576FAFC6525BB4538F9897EF4873F';
wwv_flow_imp.g_varchar2_table(36) := 'ADCDA6AF885B0308BE5C10DDD001838971FD5B4486CE4F7B5F12008F0860DE6F7434564AD20D7ED82D6A31BFB8D6F3D171A85C150E1C3AAAFC695FD4AAE464C25A41F4CE8E452A69F0412F0113A5F091E04B02E0B46FBCDD5527A63658EDC9D4E7B5D595';
wwv_flow_imp.g_varchar2_table(37) := '543DF3A5B66B376E53AFE5ABCF99F2E63B1D5332E3261DA66A1515E519ABDCB47E2DD5D4544B3B60311A1992B2DF36BE2400E6BE464777AF5A6E8819F79D6D6DCAE6D0D1D34A9E6FE1C393E7940BED6DE6915D295308DDABCCEB9D916126400A988A4B8D';
wwv_flow_imp.g_varchar2_table(38) := '1FBB307EED111F916A16378CECB6B0AD65A132DD7BF00861E54529E649C0AFC8ECEBF950D5DE96C507755B9A9B285411927981891F3FA5E8A23380EC87BC6FC647CD4F946773B48463F8725B7D585F121D1818A4E367F56F79226DBEC2C7673E25F882FA';
wwv_flow_imp.g_varchar2_table(39) := '1BC4DA7FA83CF3F407B646686B35AF6DC62CD818E9C5BEF71D01AC9F0CB71ED1ED76F492CE0E65FA937D3D4A9E2FE19DF7DE57552F5DDCA964BB42EBC266651AF5E1EF8AF98E0038D51B3D5E535D6588B6F71DE288691C65F130DB4D879E0DB2ED80C5F0';
wwv_flow_imp.g_varchar2_table(40) := 'CACD3B74E5AAFEF803A6328B2C83D9629656ACB560109B8AA5B52DC644DF1120168BAA7E4C76B34825A610F0A2F9F2654B54EA8FF71F5672A1853D078EA82A572E5D42F04D296C0A560CAC07079BD93D6FE63B0238F1ADA8AEF645545252223BBFE7838F';
wwv_flow_imp.g_varchar2_table(41) := 'E9FE03F3869A54166073A7B79F0ECDDC8F282B2BA54EE1532ED5062CEF3C4F5BBE82974B595ECCE33F0238D04B2525415AB6A44B968435F4D776ED9172CE9B1C32EE7863B7BA79B56CC962B21EC97328CEB75998003976FD3271C189232FB21F3B71863E';
wwv_flow_imp.g_varchar2_table(42) := 'BD7A136241C2B94BD7E9F427FA0A546969092DEB322FCC0BE2401155C204C8B13331F0AC37CF28CE03000006BF494441549276BCB9BB20F705F0C8C2AB3FDCADBC5ED7BD9A82E28CA4142C64850013202BB8E28DBB3ADAC8B82F80C7238E1C3F1B6F9087';
wwv_flow_imp.g_varchar2_table(43) := '58CFB1D37443ACFEA0683CF6D06979ED113A0ED921C004C80EAF04EB47BAD728DD8E37DEA6C888F93BBF2AC12161303242AFFEC03CFAE397241D2ADAB7C53001E6D8F5F889A34E71264031C3C3A3F4BDD77741CC4BF88F577E40A80385E30DAF3ACB0FE2';
wwv_flow_imp.g_varchar2_table(44) := '41E7C530DF3E33011CE801E3C6188A3A7EEA1CBDFFD129888E867D478EAB0B5F145C5E36F79F6B42397E0F4C80398C00AC9B7F7CEA2C5DB818FF82CCCB3B77516FFFE01C4A8ECF7AAF6F8076FCFF5B714AD489BAE1435C0247B242800990155CA6F1E464';
wwv_flow_imp.g_varchar2_table(45) := '947A3EFA98AEDFB8A594C69DD8898949FAB7975EA70961A3127314F045EA7FFDAFD7281A8DC9128C3A1041DDF001BE20CE217B049800D96346782F787FCF11EAEDED53B92BAAAAA971611B0582FA27C9B12AF49FFFBB4BA5E72260C9F3DF5FF921DDBAAD';
wwv_flow_imp.g_varchar2_table(46) := '7FEF27100CCA3A5097511E7C802FF0C9D0F1DE3E024C00FB5849CBFE8141DA77F090B818351FABAEA90F534D7D03E1B182BA8626228DE4DF91A32769F7BEDC9F157AFBBD4374ECE419591636281B75A02ED4091DC2F0F088F469E0A13F5F6A0106B98679';
wwv_flow_imp.g_varchar2_table(47) := '2440AE2ECF5FBEDB77EED1CF0F7D4098E2C00B4DD3A8BE71015554D5202A43695939D5D485A58CCDCE5D3FA1B317AF41CC2A9C3C7F99DE78FBA72A4F755D3DA16C43813A51B7A66952059F0E88B3127C940ADED8428009600B26A20B97AED287C74EA8E7';
wwv_flow_imp.g_varchar2_table(48) := '6F02C1208517B45059A822A1040CCEF20A5D8F69CCB75F7889F6F61C25ACE32718CF52C0E6DD8347E9F9175F562928ABB25AFF2C8B520A017587172CA440509F76A12EF878E152F68413C5F9F29F0990A1DBB1CAF2D1F15374EEBCFEEC0DCC4B4A4BA941';
wwv_flow_imp.g_varchar2_table(49) := '0C7EEC114F166AEB1BE31E51F89F9D6FD1B37FFD6DFAC69F3D2703CE0C463EC8861E36D6151F3CE6501B16D32AC378D6BEA4B42CC19773E72F10AF10CD022A459409900218A8B18A73F083A3E222F40EA232E847DD1675D495CA241B2D10A070538B98B6';
wwv_flow_imp.g_varchar2_table(50) := 'E4BE5E5F5A5E2ECBD0347D9A93A41AA90A048DB35148C6B1C10A117CE71522A0913A30015260333C324A077A0E53DF03F367912AAB6BC83AEF4E9155A903417D6062FE0EE20482FA544519241102C1A09C56214FB8C99CDE50863F4DD3A8BEB1992A848F';
wwv_flow_imp.g_varchar2_table(51) := '86297CC70A11DA62E8781F8F0013201E0F19EBEB7F48FB0F1E162B3D33CFF58803704DB881AA2D17B7D2D0E606F37710A7A9A58D9ADB3AA95984AA9A3A951BB2A1870D6C9147196421E0021CBE1A59B04284B6F48BD52B43C77B130126808985942E5FBB';
wwv_flow_imp.g_varchar2_table(52) := '49EF8B951E63EAA0691AC9236B65B54CF7C2A642F85ADFD44C9A26982B1C465B0E8815A22BD70BF7CE82A8D613FF4C00D14D439161BA2A06C7BBFB0FD2A933E647A67001DAD02C567ACACDB9B530F7C47F99F019AB546883E1F0C9D3E768EF811EBA2AEE';
wwv_flow_imp.g_varchar2_table(53) := '5EA3CD86DECF7B5F13E047BBF710C27B62509C108303D3056330C80BD005AD6225A7D450796E8F55AAB06843699979211E11643F71EA2CA1CD683B82E71AE6A0C3BE2380A6E9D3825418E28859DBD028565F1612EEBAA6B29BAB5ED34C3F34CD94E75AEE';
wwv_flow_imp.g_varchar2_table(54) := 'ECFC6843582CD956D7D5AB29D16C1B23AE69F9F3C3A8C36D7BDF1120545995D00725E20889D593BAC626F9AC4DA822D12621D31C15C6AA50201894AB3E94E73F5C543734B71256B2CA422171664B5C914A868DD36EB9AD3CDF1100CFD1182B2EC61E37B5';
wwv_flow_imp.g_varchar2_table(55) := 'B07A521EAA2C58FF607A82151F04C885A83858522257B270518F07F78CF61B7B6053083FDC5447C04DCEB02F8C40A1116002141A71AECF550830015CD51DEC4CA1116002141A71AECF5508149000AE6A373BC308480498001206DEF8150126805F7B9EDB';
wwv_flow_imp.g_varchar2_table(56) := '2D116002481878E3570498007EED796EB74480092061C8F3868B772D024C00D7760D3B5608049800854099EB702D024C00D7760D3B5608049800854099EB702D024C00D7764D7138E6F6563001DCDE43EC5F5E116002E4155E2EDCED083001DCDE43EC5F';
wwv_flow_imp.g_varchar2_table(57) := '5E116002E4155E2EDCED083001DCDE43EC5F5E11C82301F2EA3717CE0838820013C01118B910AF22C004F06ACFB1DF8E20C0047004462EC4AB083001BCDA73ECB7230830011C817156211CF50C024C00CF74153B9A0F049800F94095CBF40C024C00CF74';
wwv_flow_imp.g_varchar2_table(58) := '153B9A0F049800F94095CBF40C024C00CF7495371CF59A974C00AFF518FBEB28024C0047E1E4C2BC860013C06B3DC6FE3A8A0013C05138B930AF21C004F05A8FB1BF8E22E020011CF58B0B63040A820013A0203073256E458009E0D69E61BF0A820013A0';
wwv_flow_imp.g_varchar2_table(59) := '203073256E458009E0D69E61BF0A820013C00998B90CCF22C004F06CD7B1E34E20C0047002452EC3B30830013CDB75ECB8130830019C4091CBF02C024C00CF769D3B1CF7BA17BF000000FFFF1A4AC47A000000064944415403002F1057798E36757D0000';
wwv_flow_imp.g_varchar2_table(60) := '000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7612556213434958006)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC5D097C1CD579FFDEEC6A75CB922CDBB2240B1B631BDF27C6809334697E81362D096D925E34478F58062C489A96609B540D96A149DA6019B0';
wwv_flow_imp.g_varchar2_table(2) := '4C522024246D388203249010B0011B63636C7070C0173EC1C6BAACFBD89DE9FB469A63E59534BBDA7DF366E7DBDFBC99376FDEF17DFFEFBDFFBC63665601FA110284806F112002F0ADE9497142008008806A0121E0630488007C6C7C52DDDF08A0F64400';
wwv_flow_imp.g_varchar2_table(3) := '88023942C0A7081001F8D4F0A4362180081001200AE408019F224004E053C393DAFE46C0D09E08C040828E84800F112002F0A1D1496542C0408008C040828E84800F112002F0A1D149657F2360D79E08C08E06F909019F214004E0338393BA84801D0122';
wwv_flow_imp.g_varchar2_table(4) := '003B1AE427047C86001180CF0C4EEAFA1B81C1DA13010C4684CE09011F214004E0236393AA84C060048800062342E784808F102002F091B149557F23104B7B228058A8501821E0130488007C626852931088850011402C54288C10F0090244003E3134A9';
wwv_flow_imp.g_varchar2_table(5) := 'E96F0486D29E08602864289C10F001024400838CBCAAAE2EF3969AEF17DE50736FE9D7D73D30E9A63B7E30A5FA3BF5D356ADAF9F7573ED7DF36EACDDBCA8FACEFB1693930F03B40DDA086D853643DBA10DD1966853B4ED2073FBFED49704B0EA8ECD5379';
wwv_flow_imp.g_varchar2_table(6) := '25F98B9BD7D5FF47756DFD93DCEDADAEDD749A1F35D616EA5633B29B8319810FC2ACF784A2448E421F1C641ABCAD81F26600B43DA02AAF93930F03B40DDA086D853643DBA10DD1966853B42DDA78C0D6DCE6F54F621DC0BAF0B53BEFBBD88F6CE00B02B8';
wwv_flow_imp.g_varchar2_table(7) := 'A5F6FE05D5B59B6FAFAEADDFC65D3B53B4C3BC923CAE31F81637FA67B85B00C0CA807E3E4140B735B7397C06EB00D68588AA1CC1BAC1C9612B2784B5ABEEAA9F9F2E600CA7475A12404DCDCF43D5EBEBFFF4E6DA4DF7ADAAAD3FA182BA1740FB3607E2A3';
wwv_flow_imp.g_varchar2_table(8) := 'DCE572471B21100B015E37D8C7980677B008ECE3847094BBBBB9FB63AC53B112783D2CAD08E06B77DE7B0937D6FAA68CA6A3A0C1331AB0950C6092D78D44F2BB86C0145EF2CDDC3D8F756AD5BA4DB558C7F879DA6C9E27003EC193B7AA76D33FF086FF72';
wwv_flow_imp.g_varchar2_table(9) := '440D1CE296B98DBB72EE68230492894039636C35D6315ED75EE275EECB58F79259801B79799A00AAD76DBA2E100AEC64C0FE8783B79C3BDA080111087C84D7B9078319C1AD7C9879B58802132D63A4749E24805BEED8F4479C855F05C69EE0E3B5D92329';
wwv_flow_imp.g_varchar2_table(10) := '49D70981D420A02DE6C3CC67B12E629D4C4D19A9CDD55304805DAEEADACD3F5315F62287651977B411023220B00CEB64756DFD8FB18ECA209053193C4300D5EBEEBF92AFE7BEC967F3FFDAA972148F10108CC0F5BC8EEEC387C404979B70719E20809B6B';
wwv_flow_imp.g_varchar2_table(11) := 'EBBF084CC5BBBE2F1FD648D8BA94D00D04A682AAECD0EBAC1BA5DBCA74E2959B00348DE1D28B06F023AE4C883BDA08012F2010C23A7BF3BAFA3B6417565A02C0072F6E5EBFF9315C7A911D44928F10888580C660EDAADAFA1F615D8E755D86302909A0A6';
wwv_flow_imp.g_varchar2_table(12) := 'A626D8146C7A9CB3E85FC80012C94008248A0003F8626346F3A358A713CD2395E9A42480E650E9C3C0E0CF52A938E54D0888428081766D5346E983A2CAC3729C3AE908804F9EDCA569F0374E15A07884804710B81EEBB66CB24A4500ABD66DBE8577FB6F';
wwv_flow_imp.g_varchar2_table(13) := '950D2492871048060258B7B18E2723AF64E5210D01DCB47ED3558C69FF952CC5281F42404604781DFF5EF5BACDD23CB62E0501E02CA9A2315CEA93421E192B0EC994360804F8EAC08358E753A5513CF94AD1E09A339ABECD859ECA1D6D8440DA23C02705';
wwv_flow_imp.g_varchar2_table(14) := '2F19A8F3AEEBEA3A0154D76E9AC3C746DF701D09128010108800D6F99BBEBD79AEC0226316E53A0100B0750010E08E3642C04F08049480E6FA9382AE1240F5BAFBAFE416C76FF2F1036D8480EF10F84CB22704E345D055020016F96EBC02537C4220AD10';
wwv_flow_imp.g_varchar2_table(15) := '602AF6805D53C93502B865FDE6CF0230EC0100FD0801FF22C03E567D67FD356EE9EF1A01A89A7A8B5B4A53B984805408A8DA37DD92C71502B871DD3D170130FC4437D08F102004D8476FBAE307F805E25141914862570820C0025FE1C232EE6823040801';
wwv_flow_imp.g_varchar2_table(16) := '00A628E12F810B3FF104A069BCE12B5F7641572A9210901801F645D0DB86581115B1C501ACAADD743980C68700A24BA6F20801A91198D2DF36C4CA289C0014A6F0D97FB14A526984801710608C25BC1A90A87E4AA209134DA769205CC94465A574848058';
wwv_flow_imp.g_varchar2_table(17) := '04D29C006EFACF8D65C0609E5850A93442C033082CFDEA5D9BC7889456680F8085839FE2CAF14940BEA78D1020040623C0B222EA9F0C0E4CE5B950025040A17FF349A535296FCF23C040F92388F3379AE8CA6812C79B56036D41BC69283E21E0270444B7';
wwv_flow_imp.g_varchar2_table(18) := '1161045053538365D1F8DF4FB599744D0481B9036D2591B471A7C1461977A24412B4649461E3CF4E242DA521047C84404E4368E27451FA0A2300555369FC2FCAAA548EA7115034D5F15079B48A0A2300C69830A5460B0AA52704DC44800113D656841180';
wwv_flow_imp.g_varchar2_table(19) := '0ADA643741A5B20901AF20A0015C2A4A566104C0342815A514954308781A010D84DD2C851100302200A01F21E00401876DC5495623C511420003CB1A63471286AE130284808E40F1409BD14F52B913420027B227E5722582DCD146081002232390F13E4C';
wwv_flow_imp.g_varchar2_table(20) := 'CC1A39DAE86308218082AED6C0E845A51C0801FF2090039D2111DA0A2180606E961065440046651002221018A9CD244B06210410EE55A807902C8B513EBE4040549B114200BD5A98C6FFBEA8B6A464B21010D56684104028403D8064550CCAC71F08886A';
wwv_flow_imp.g_varchar2_table(21) := '33420820122602F047B5252D9385C0706D265965603E4208201052681210D196CC69AA0AE824138BC4E108A8012664DE4C0801406F2F5789369910E8E9EA848633A775877E996423590032227D6944006451A910E8EEEA80F3CD0DA0699AEED0DFD3DD29';
wwv_flow_imp.g_varchar2_table(22) := '958C248C18041431C55029B220808DBFB5A91140B349C4FDE79B1A00AFD942C92B2102C916890820D9884A9C5F776707E88D7F40C6DCDC1C40A79F7212C06B18473FA79D2F102002F0859901BA3ADBA1B599DFF907F4CDCDCD86E5CB2EE36E894502FC1A';
wwv_flow_imp.g_varchar2_table(23) := 'C62112E040F8642302F081A1BB3ADAA0ADB9C9D414EFFACB972D85ACCC1077993A09E4E5E1FB5AFD515A39512061F49FD13E9D1150D25939D20DA0B7BB0BDA5A9A4D28F2F273E1A357F4377E23302B1349E032B093401B270C4C6BC4A1A3FB08A4420222';
wwv_flow_imp.g_varchar2_table(24) := '8054A02A499EE1BE5EC0C93D431C6CFC1FE177FE5028C308328F993C6C391F12E417E499619836DCD7679E9327FD102002483F9BEA1A4522616869F8505FE6C3809C1C3EE6BFFC3208650CFD5A0692C0554B974056562626D1D3B6347E086A24A29FD32E';
wwv_flow_imp.g_varchar2_table(25) := 'FD102002483F9B5A0D575575ED8281005C79D922C006AE070CB3C338577212C034180D1B3F92003E3380E7E4D20B012280F4B2275FDFD778B7FF1C44FAC2BA668C3158C61B3F4EFCE9010E76F97939B074F102608CE9B1711880C301FD8476AE2090AA42';
wwv_flow_imp.g_varchar2_table(26) := '89005285AC4BF9B6B5B6F089BF6EB3F4F97367C1D8E242F3DCA9675C4931CC9B33D38C8E1382ED3C6F33803C69810011405A98B15F89DE9E6EE86A6FEB3FE1FBC9951570514519F725B64D9E540E95DC19A93BDB5A01CB30CEE9E87D048800BC6F435D03';
wwv_flow_imp.g_varchar2_table(27) := '958FF75B9B1A743FEE70496FCECC19E81D959B37EBD20B1E14A237084705A954898900A43247E2C2B43637009200E6C01406972F590881C0E8CD8B792C5D341F304FCC1B27055B5BAC878A308C5C6A114865EEA3AF21A9948EF27684003EE9D7DB6D1BF7';
wwv_flow_imp.g_varchar2_table(28) := 'CF9905797CD9CF516207910AF2F360DE6C6B3EA0A7AB935E1C72809B17A2100178C14AC3C8180987A1FD7C8B19A374C2B8518DFBCD8C0679703EA0B4748219DAC67B01F8AC8119401E4F224004E049B3594263D7DF58A30F0683B070DE1CEB62927D0BF9';
wwv_flow_imp.g_varchar2_table(29) := 'AA009681D96AAA066DCDD6CB451846CE7B08100178CF66A6C4DD5D1DD067FBDAD29C5933867DD2CF4C98A0071F219E3D73BA99BAB7A7077079D00C204FD2114875864400A9463855F96B1A74D8D6E50BC714A4A4EB3F587C5C56B4BF2FD0D66ABD683438';
wwv_flow_imp.g_varchar2_table(30) := '2E9DCB8F001180FC368A2921BEAE1B095BCFE82F4861D7DF2E00630C16CDB58619F8C4217D3FC08E90B7FC4400DEB2972E2D8EF93B5ACFEB7EDCE1033F63F2ADF7F9312C95AE704C3E544E2A338BE868E39390BC47620690C73308289E9194043511E86C';
wwv_flow_imp.g_varchar2_table(31) := '6F35D7FC31B0E57C2BECD8F58650D7DADA8E45EB0E7B22D823D14F68973404446444042002E52496810FFBE023B9F62C9100CE353482488765DA65C01E09F64CEC61E4971F012200F96D142521DEFD656C68484CF8405294B074223D024400D29B285AC0';
wwv_flow_imp.g_varchar2_table(32) := 'EE0EABEBBD70DE4CF8FCB557BBEA16CCB59E10240288B69517CE8800BC60A5011971B61DEFB478CA18832FFDE5A7E1D31FBFC255F7A5CF7DDAFC6E00CE05D07301689DD13B5139100188423A09E57476B499B92C9E3F1B0A6DDFEF332F08F614711916CE';
wwv_flow_imp.g_varchar2_table(33) := '9B65966A97D10C248FB4081001486B9A68C1FA7A7B206C7BEAEF931FB93C3A828B679F5CBED42C1D5F4A8A84FBBF46640692475A048800A4354DB460F6F175E9F8129831A5223A828B6733A756C2B892225302EA05985048EF210290DE44009AAA4277A7';
wwv_flow_imp.g_varchar2_table(34) := 'F5E79DD77C62B939EE96417CC6185CF3F1E5A628DD9DD644A519481EC708888C48042012ED04CBEAE9E93253666586E08A85B3CDF3D1783E38D704E846938791F6AAC573015F16C2734DD5A0B7C7FA3E018691931301220039ED1225957D667DC982398E';
wwv_flow_imp.g_varchar2_table(35) := '3EEF1D9581ED64EB6BFB60CD7737C197BF5E03B7ADAFD31DFAD77EAF1EB6F16BB6A87179919816CEB526037BBA2DD28A2B238A2C14012200A170275698BD31CD9B392DA14C7AFBC2B0F9A75BE0A1FF7D124EBF7F968F2B6CD96800A74E9F8107F9B5FB7F';
wwv_flow_imp.g_varchar2_table(36) := 'B60530AEEDAA63EFFCD9B6578589001CE3E66644220037D1775036CEFE6397DA883A6BDA64C31BD7F13F373D0CAFEEDE3B629A1DBBF6C27778DC1123C6883067DA1433145702D09901E4718480E8484400A2118FB33CFBDD7FEA94CA84BEF5F7D4F3DBE1';
wwv_flow_imp.g_varchar2_table(37) := 'C87B27CC92A74D9D0C9FBBF66AB8F12B7FAD3BF4639811E1308FFBF48BAF1AA78E8F05793930B9B2DC8CDF6B9BBB3003C923150244005299E34261ECE3FF85B32FBD30C20821273F38074FFCEA7933D6D24573E0531F5B06134A8A812F25E80EFD1876D9';
wwv_flow_imp.g_varchar2_table(38) := '42EB3DFFC79FFE0D9C3E6B7D661C1CFE16CCB164B49397C3E4144D3002440082018FA7387CEC17FF96CB483367C6C586D7F1F177DB7783F1F25045D904B86C01367216233D83A59C002ACAC6EBD770D8F1E28E3DBA3F9EDDDC1953CDE8F8509079421E29';
wwv_flow_imp.g_varchar2_table(39) := '11200290D22CFD4285FB7AFB3D7CCF1883CA72EBABBC3CC8D176F2FD3366BC99D3B171C66AFC46140633A75F629CC0C9F73F30FD4E3D17711919B3CA08D3DF8B3B850EDC884804E006EA0ECB0CDB08A0B2622228B686E5300B38652380E2C2312326B3C7';
wwv_flow_imp.g_varchar2_table(40) := '39C15706464C302842301080B289FDBD08BC140E5B2486E7E4E4428008402E7B444913B6DD3D2BCA4AA3AE393DB137684D53474CA6015F131C885534A660C017DFA1B2BCCC4C60D7C10C248F3408100148638A0B0509DB7A0015B6BBEA8531870EC1EF05';
wwv_flow_imp.g_varchar2_table(41) := '1A574F9C3E6B78873C9E386575FBED69874C10E3825DD6B08DC46244A5209711200270D900C3151F0EF79997CB268C33FDF1782ACBAD9EC3DEFD6F435777CF90C9BBBABBE18DB70E98D727F36187791287A7BCD4923542430047C8B9158908C02DE44728';
wwv_flow_imp.g_varchar2_table(42) := '57BF735ABD71281B5F32428AD897AFE4CB7ED9D959FAC59E9E3EF8D5EF5E8A4902D8F89FF9172DE7260000100049444154DDCBD0DBDB4F3AB9B9D970E5625C31D093C6B5B3CB1A0947CC5588B832A1C842102002100273FC85A891E877EA4B8A121B8FE3';
wwv_flow_imp.g_varchar2_table(43) := 'E7C2FFF16FAF330538C3D7F61FF8E913B075C76EF8FD3B8775F7E2F65DF0C04F7F0167F9352362D5DF7F3EA1878E30FDE00F9544E8FB00088B948E08404AB340D45D33331402C6ACA5B578455E326706FCC9273F1A95EC6DDEF8B771124077E0DD2351D7';
wwv_flow_imp.g_varchar2_table(44) := '3E73CD27606E02CF1C189984328286573F3A997CD423D24E38024400C2217756A06A9BB1CFCBCB71966898587FF5E94FC06DD5FF08858543F7248A8B0AF538D75D1D4D16C3643BE4A522DB92A3AA5AFF603464021F5F705375220037D11FAE6CDB3FEDE4';
wwv_flow_imp.g_varchar2_table(45) := 'E6640F17D3F1B5195326C1FA5B6F8455FFF4B7F0B93FBF1A962D990F572E5DA47F55B8FA9FFE8E5FBB01308EE30C8789989D9D695ED554DB6486194A1E1910200290C10A3164C0C7808DE0BCDCE4FDED574E56262C9E3D1DFEEC135740D5DF5D075FFD9B';
wwv_flow_imp.g_varchar2_table(46) := '6B01BF2CBC68F634C077FA2149BF7C9BCC34044812A829C886082005A026234BCDDE03E033F2C9C853641EB939D6B0C54E662265A0B24646800860648C5C89A1A9D6537BB9D9C919028854243727CB2CCEAE8B19481E1D01B77744006E5BC041F98C25BE';
wwv_flow_imp.g_varchar2_table(47) := '02E020FB9444510201335F7B6FC60C248F140810014861860B8560CC6AF4DDC33CBD77614A3942BABBBB4D4118B3743103C923050244005298218610B646D3696B4C31624A19D4D5652700AA66521A890B4596E120C8B829CC328DFD6E2AA3ACB164EAB0';
wwv_flow_imp.g_varchar2_table(48) := '1380423D805818C91066D53219A421194C0458C0324D57B7F7DEA9C7770B0C659480351F6084D1510E04AC5A26873C24C5000201C56A345D1EFCC4765797F5D6A162D365403D3A48820011802486182C06532CD334369F1F7C59EA735CF73FDF66FD93B1';
wwv_flow_imp.g_varchar2_table(49) := '62D3456AC17D289C55CB7CA8BCCC2A77B65B0D488DA8D0D8629DCB2C37CAD6D8D20A2833FAD175B4B5E2819C0D0159BC4400B258C29043D3E07CD339E8E9EA3442F4E3B9A616FDE885DD878DD1B2A22EA81370DDBC20BF9F64240290CCDAE79B1B79E3BF';
wwv_flow_imp.g_varchar2_table(50) := 'F07FF5CE9E6B4CBAA46F1F3A06E8929DF19918B2F6747501EA96ECB228BFD1214004303AFC929AFA7C53036FFCD69D1FBFB06B1470A6A1C9F026E5B8EBAD77E0BBF73DA4BB3DBF3F98943C8D4CCEDA64B5EBD0C37B35A8A3118F8EEE234004E0BE0D7409';
wwv_flow_imp.g_varchar2_table(51) := 'B08B8C0D443FE1BB8A8A89307BD60CEEEBDF8E9D3CDDEF49D2FEF07B27CD9CDE3D7ADCF427C3F3DE8953663673665F0AA88B11803AFA9D040C2C64381201B86D053E2E6E69C431BFD5ED2F2B2B8545736743B1EDA31A078F1C83089F0C4C96B851CFE727';
wwv_flow_imp.g_varchar2_table(52) := 'F175FDBE70188EDAC8A5B8B050D7057532644712409D694EC040C4BD2311807BD8E377BFA08577FBEDFFFF870D65C9BC39FA27C0F2F3F22038F079AD483802273EF8D04D691D957DFCF459880CBCC9180C06213F2F47D705752AB57DD9187546DD89041C';
wwv_flow_imp.g_varchar2_table(53) := 'C19AB2484ACA72A68C874700EFFC831A3F36106C286CE0D1597C1DA064EC58339FC3C7ACAEB5192899E7904DC671E34A4CE950A7A50BE703EA680412091848B87724027009FBF3CD0D800DC0287EFCF8F1B074D17CC0866284E1B1A4B8080FBA3B78F498';
wwv_flow_imp.g_varchar2_table(54) := '7E947977D0369F50525C18252AEA863A8E1F3FCE0C470C100B3320CD3DB2A94704E08245DACE37F3D97E6BCC3F9EDF292F5F3457EF2A0F16A7D8360FF0EE61B90940E5BD9A770E1D3155C0F1BF7932E0618CC1E58BE6414989D5B3E9E14B84ED1C938128';
wwv_flow_imp.g_varchar2_table(55) := '74108800118040B0B1A8AECE76E8B23DE537766CB17EE71FEA71D9A2C202C8189807686D6B071C63633E32BA63A7CE80F10E406666080AC7E4C71413755DB67801A0EE46047CF2B1BBB3C338A5A32004880004018DC5A89108B4B558EBF9B9B9B9B06CC9';
wwv_flow_imp.g_varchar2_table(56) := '42080486374345791926D7DD6BFBDED68F32EE76D964AB289B38AC88A8F3E57CC8939B9B63C6436C102333803C294760F89A97F2E2FD55407B6B0B9FF9EFD71967C8AFB86C21044768FC18BBBC74021E74B7E3F57D7CE23C89EB767AAEA3DFE1B2E22BAF';
wwv_flow_imp.g_varchar2_table(57) := 'BD6166543EB1D4F40FE5C19ECDB2CB16710CFADF7CC43C3ADABCF5E2D350BAC50A97318C0840905522E13EB077712F9D36157273B21D953E964FA66565F57F64B3A5A5150E1F4FEE43418E841821D2413EFBDFDED1FF1463566626E0D0658424FAE53C8E';
wwv_flow_imp.g_varchar2_table(58) := 'C1748E857EC277384442ACB89736010810010800198BE8EC68C783EEB2B2B360CA4515BADFE9AEA2DCEA52EFDA77C0693261F176DB64AA9C541E57B9175F34099034F444BC73D365C34A0FA35DCA1020024819B4D119F7F558DFC8BBB872122871BE236F';
wwv_flow_imp.g_varchar2_table(59) := '1F06BCB26B0FF40CFC8B6F7429EE9CA12CDB77DBBBFFD690C58944381F30D94688BDBDD6C7449CA4A738892340049038768E53E20732F4BFFB1E485152523CE0737EC019F5C231057A029C697FE5F5B774BF0CBB9777BF65CEFE8F29C88782FCBCB8C51A';
wwv_flow_imp.g_varchar2_table(60) := '677BE029DCDB0BE9F65F027103222801118000A0C37DD1DFF42BCC8FBD3C369228D3A64E31A3FCFA855700D7DDCD00973CF8D8EFAF5F78D92C1DE736CC93383C059C38ECD1FB066166BF46FEE4214004903C2C87CCC97E37CB0C85800D3CEA3B6482212E';
wwv_flow_imp.g_varchar2_table(61) := '4C1C3F0EB207FE25A8A1B119F61D3834444C71C17BDF3E048D4D7C758317894B7A13B88CDC1BF786AB2141DBC74335CDFA67A4B833A3048E112002700C55E211555B65C609C0447342E2983E75B299FCE9E7AD3BAF1928D8F3F4EF2C19A65D3C19184B5C';
wwv_flow_imp.g_varchar2_table(62) := '80ACA8BF13E3B381896745291D224004E010A85145D3ACCAAC2478F737CA9F545E06A150867E7AF4D8C9947CD147CFDCC1EECD778EC0B1E3FD2F28A14C955C3607C9868C9211ECD70B2368606186E75E7632CB4E0420B37562C88633E6974C996C5EF9C9';
wwv_flow_imp.g_varchar2_table(63) := 'E3CF004E329A01823CF86D829F3CFEB459DA257C7E027B286600793C8100118027CC142DE494C995662FE083B3E7E095D7F747471070B66DD73E38D7D0AC9784CFFD5F3CA942F7D3CE5B08100178CB5EBAB4C18002B32F9DAEFB71F77FBF7C16BA7BA257';
wwv_flow_imp.g_varchar2_table(64) := '1A303C55AEB3BB071E7DEA3933FBD933674020D8FF38AF19481E4F204004E009335D28E4A4F289909797AB5FE8E8E882C77EBD55F78BD83DFACC0BE6BA7F41411E4C2A2B1551AC27CB905D6845760149BED80830C660FE9C59E6C5E7B7ED007C1EDF0C48';
wwv_flow_imp.g_varchar2_table(65) := '91E79DA327E0C5575E33739F3F77B6E9278FF7102002F09ECD4C89F18B3BA5B63705EB1F7E2CA54301ECFA6FFAD1CFCDF2F1FB85C5034F279A81E4F11402440022CCC5EFD6A92A06870246DE4DCD2DF0B3A79E374E937EFCE996DFC0F956EBA5A68A52EA';
wwv_flow_imp.g_varchar2_table(66) := 'FA271D64C11912018800DCF61C40328BC37F0B7A7DEF9B51596EDBBE0B0E1C4EEE77FEB180FDEF1E855776EE41AFE9F6BCB91F500633803C510878E18408C00B568A21E3A1F74EC0CEDD6F80A65EF8C00C76D39B6D77EA18C9E30A6A6C69854D0F5B5D7F';
wwv_flow_imp.g_varchar2_table(67) := '23712412D16538C26531C2E8E82D048800BC652FD0786F62EFFE0370E00FEF9A922B8100148D9B004AA07F29AEADBD03EEFEE1CFA0B72F6CC649D483AFFAFEF70F1E81CECEFED7999540745998EFEFB92CFB7EFF075D363C27E71D048800BC632BE8E30D';
wwv_flow_imp.g_varchar2_table(68) := '7AC7EEBD70C2F63761818C20148F2B858C50268C29B6BEC37F9CC779E0E74FC1687E48369B1F79124EBF7FD6CC06CBC0B2B04C2CDBB870FCC42940D9C2E1881144470F20400420C248499804C46F006CDBF11A343458FF121CCACA82E29252F3CE8F0D33';
wwv_flow_imp.g_varchar2_table(69) := '377F8CA9D1CED7DF845F6DDD699EC7EB79E68557E18DB7AC8F90E6168CD18906F3510201BD6C9401CFD1A16C2FBDBACB7C4600C3FCEABCA2371180072CD5CCC7E05BB7BF0A1D03DFDC4391B37272A170EC78604AB409B191DA1BE5CFB73C0BAFEEB51A31';
wwv_flow_imp.g_varchar2_table(70) := 'A61DECF04E3F380C1F2F7EECE9DF98C198A79D5CF002968D32A02C788EAEADAD1D50D696F36D784A4E7204A26B8FE4C2FA51BCF7CF7C082FF3BB6AAFED1360790585505064FDB1C6605CC614954020183483373FFC28DC79EF8FE017CFBD04CFBCF8AAEE';
wwv_flow_imp.g_varchar2_table(71) := '8E1C3F695E47BF11FEC473DB60FD3D0FC10F1F79DCBC8E79619E66C0200FCA823219C128EB4BBCB782B21B6174941301220039EDA24B75E8C831D8FDC69B51936B05C5632127BF40BF3ED40EEFCC638AC78162EB1DBC7BF83DD8F2EC0BF0E82F9FD31DBE';
wwv_flow_imp.g_varchar2_table(72) := '4A6CA447BF11FECB675F04FC2762E31AE6513876DC053D0DE3BA7144995036E31C7B1528FB21DB5F8519D7E8280F024400226CC167EEE3290697F65EDFB71F0EBC7BC84CC614A6CFF46765E79A61C379821919503C7E221FB387868B36ECB56028A4E711';
wwv_flow_imp.g_varchar2_table(73) := 'B0BDA73F5C02940D5723505623DE81770E02AE5AA04E4658BA1FBDA41F1180086B31E6B8145CBADBBE6B0F9F793F63A6C137ED70D63D83CFF49B810E3C4A20C049A314C68C2DD17B0DA1AC6C086566EA4E0904CC1C9440400FD3AFF1387837C73458A612';
wwv_flow_imp.g_varchar2_table(74) := 'B0E281831FCA88E95066233AAE5A6CDFFD86BE8A6184D1510E04880044D8C1610FA0A3B30B5EDAB1131A9B9A4DA9F04E5E346E221FD35B5FCB312F3AF46466E5008ED1B12B5F583201D065F2866E24473F86E98E77F7312EA631AEC77BC41E43115F9D40';
wwv_flow_imp.g_varchar2_table(75) := 'D98DB48D8D4D80AB18B89A6184D1D17D04880044D8C0410FE0ECB906D8B67D279FE9B7FE3538C41B69115FE3C771B8083193598612E8EF7D84F852A5912FAE62E00AC1B9862623888E2E234004E0A201F0293B5C2EDBC3D7DA77EEDE1BD545CECECD03BC';
wwv_flow_imp.g_varchar2_table(76) := '6333E67CF8E0A22A318B668C012E13A22E46045C21D8C18738A833EA8EE7C6359C3834FC5E3D7A4D6E22001116B30D019A9BCFC3965FFD5677CF3EBF55BFEB9F3AF57E941479630A21BF30FE3F0F89CA44A213D405871576915067ECF1FC9A6360E0D1D2';
wwv_flow_imp.g_varchar2_table(77) := '72DE1E85FC021020021000322ECB392906C7CC388B9E9337FC329F93BC468CC3EFCE461CC652DFCBC08945D4CDFEF8B0517EAC2363A9972956B97E0B23021060F150280BEC4B63838BC4E5B6FCC2227DC90D67D1075F4FC5394EFC19F96666E718DE941E';
wwv_flow_imp.g_varchar2_table(78) := '51B7B1E3CB007B38A8F35085E19C4728337BA8CB149E440488009208E650592981009494564061C978D3E1DD706C69198C2FAF045C36CBCECD1F2A794AC24399595032B102C671870D3325850C9129F6705067D41D31402CECD8A05C480243249736D88B';
wwv_flow_imp.g_varchar2_table(79) := '82292284EE0B64F8FE1531C6185F6BCF321D36BA40202802FE21CBC046E67478326426A3BC801820164848861B659669913C0241219F795644A0A54434DF1380089CA98CF44120105485B4192104204A99F4313F69E277047A23694400A294F17BA521FD';
wwv_flow_imp.g_varchar2_table(80) := 'DD4320D925875870F49F73722094901E8028651CE84B5108014F20100CA5510F00FA3AADE75B3D013F094908B88B40B8A33B7D26010BA1BCD35D38A97442C05B08886A3342860035355F4036EBF19609485A42C019022988D533D06652907574964208A0';
wwv_flow_imp.g_varchar2_table(81) := 'BF4866BDE0DE1F407B428010888980B8B622900034228098C6A64042603002EAB1C121A93A1748004004902A2B52BE698580C6D2B007C000DE492B2B9132840000A402044583F4EB0168A0ED03FA110284C08808886C2BC286002A53880046343D452004';
wwv_flow_imp.g_varchar2_table(82) := '0044B6154514E025BD1F1CE465A9DCD1460810024323D039D056868E91C42BC208A0A6A6061BBFF5A1FB242A415911026E2090A232F70FB49514651F9DAD3002C0623506340C00FA11024323C080096D23420980A9B015E8470810024322A0695AFA1280';
wwv_flow_imp.g_varchar2_table(83) := '9611789A6BAE71471B2140085C8880A666F4FDF2C2E0D48508ED016CBCF59F4F81066FA54E1DCA99101083404A637CC0C3000005F1494441544AE16DE39E5B57457F233E250559990A25002C963178168FE4080142201A0137DA8678025035228068BBD3';
wwv_flow_imp.g_varchar2_table(84) := '1921A023A06AEA93BA47E04E3801748E57B603B0E3403F428010B02370626CF8C3D7ED0122FCC209E0FE152BFA00D487442847651002A9402035796A0FD6D4D408F90EA05D7EE104808547B4C883FC48AB011C04DA08018E401802CA03FC287C738500EE';
wwv_flow_imp.g_varchar2_table(85) := '5D7BD371DEFA7F235C5B2A901090138167EABEB9E2841BA2B94200A86840D5EEC2233942C0EF0828AA76B75B18B8460077DFBE72AB06F09C5B8A53B984402208243B0DB6016C0BC9CED7697EAE11802E60006ED58FB423047C8A801661FFEAA6EAAE12C0';
wwv_flow_imp.g_varchar2_table(86) := 'C66F56BDC995DFC21D6D84801F11D872CFB756EC775371570900150F28916FF0633B77B411027E42A04353D9BFB8ADB0EB04F0FDDB6E3CAC69EC76B781A0F20981911048EA750DBEB1F1F61547929A670299B94E0028F399E9451BF9F115EE682304D21E';
wwv_flow_imp.g_varchar2_table(87) := '0106B0BD6E6D55BD0C8A4A41008F7EE10B113E14F80A078486021C04DAD21A810E55655F924543290800C1C0A100D3B42F73BFCA1D6D84403A22A082A6FDBD0C5D7F035C69080005DAB076E5E3C0D81AF493230464422019B2F0B9AE7FA95BBBF217C9C8';
wwv_flow_imp.g_varchar2_table(88) := '2B5979484500A854DDEA15778106F8AE009E922304D205810D1BD7AE70ED89BFA140948E0050D0EE716C053FFE963BDA08817440E017C57D67BE2EA322521200BE32DCDDC73ECB009E9011349289108803812DBC2E5F5F53A37F163F8E6462A24A4900A8';
wwv_flow_imp.g_varchar2_table(89) := 'FAFD352B3A37AC5EF139A6C13A3C274708B885C028CABD930F69AFC3BA3C8A3C529A545A02D0B5664CDBB0B6EA76DE13C06593881E463B42407E047A354DBBBE6E4DD56A3EA9ADC92CAEDC043080DC8635550F33C6AEE2A7EF72471B21202F020CF6AB1A';
wwv_flow_imp.g_varchar2_table(90) := '5CB571EDCA47E415D292CC130480E2F2E1C06BAD7D990B00B4FFE0E77DDCD14608C88400AF93DA1DDD63D9E27BD65609FFB65FA24078860050C1876ABED25DB766654D842973F8F953DCD14608A4140107996317FFB1801299C5EBE6B77002DB411A69A2';
wwv_flow_imp.g_varchar2_table(91) := '788A000CD4EE5DFDD583756BAAAE5599B69CCF0F6C37C2E9480888444063B05553B4C5BC2E7E1E9F64155976B2CAF2240118CADFB37AE5763E3FB05CD3D42B40633FE6E13DDCD14608A412811E60F008DE7C36AEAEFAF8C6DB56EE4D6561A9CEDBD30460';
wwv_flow_imp.g_varchar2_table(92) := '80B371ED0D3BEBD6AEF862461FABE0C6C12FACB8FE9AA5211B1DD30681A3C0B45BB18ED5ADAEBA1E6F3EE9A0595A10806188FFAA59D1C08DF33DDE25BB8481760D0FBF8F0FD04EF2236D8440DC0860DDE1F568131F667E8AD7A9A975AB577E07EB58DC19';
wwv_flow_imp.g_varchar2_table(93) := '499C20AD08C08EF386352B9FE346BB71E39AAA4A2D000BF8780D3F3AF2128FD3C11D6D84402C04B06EF03AC2BEA580B210EB0EAF47376C585395B68FA5A72D01D8AD8BDF1EE4E3B5759C103EC65D5E4051A77242F84BA6C1B7793CFC26E13E004DE8BFB2';
wwv_flow_imp.g_varchar2_table(94) := 'F27269730D01DDD6DCE6B005EB00D6054D659760DDE08ED7911577DCBDE6AB78DD35094515EC0B02180CE6F76FBBE12827842736ACADFA776EF0CF72B7B06ECDCAF2BA35554CCBEFCD52FABA8AC27D9189412D54A9AA818B2103A6F34A329B813A3F026C';
wwv_flow_imp.g_varchar2_table(95) := '3128EA1272F26180B6411BA1ADD066683BB421DA126D8AB6451BD7F5DB9ADBBCEAB35807B02EC8F48EFEE0FA9ACA735F12C070806EACAEEEB9BBE66B2DF7D5DC78E6BFD7FEC3C97B6EFFE7F7EAFEADEA10AF240736ACB9E1AD7BD7AC78A3EEB61BF69093';
wwv_flow_imp.g_varchar2_table(96) := '0F03B40DDA086D853643DBA10DD1966853B4ED70B6B75FF38B9F08C02F96263D098118081001C40085820801BF204004E0174B939E84400C04880062804241FE46C04FDA1301F8C9DAA42B2130080122804180D02921E027048800FC646DD29510188400';
wwv_flow_imp.g_varchar2_table(97) := '11C02040E8D4DF08F84D7B2200BF599CF425046C081001D8C0202F21E037048800FC6671D29710B0214004600383BCFE46C08FDA1301F8D1EAA4332130800011C00010742004FC880011801FAD4E3A1302030810010C0041077F23E057ED8900FC6A79D2';
wwv_flow_imp.g_varchar2_table(98) := '9B10E00810017010682304FC8A0011805F2D4F7A13021C0122000E026DFE46C0CFDA1301F8D9FAA4BBEF112002F07D152000FC8C0011809FAD4FBAFB1E012200DF57017F03E077EDFF1F0000FFFF1612868D000000064944415403006903A7C48F454139';
wwv_flow_imp.g_varchar2_table(99) := '0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7612556586381958006)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF40000022E494441547801EC93C96E13411086FF197B3C9B1C6FC409369B212CE60017E05DE09C03270417DE8077E0C2037001894B402842118B82A244320A120A7088C2';
wwv_flow_imp.g_varchar2_table(2) := '2A886DB0C7CC660FDD9DCC288B62773B4A224563E9EFEEFAAB5CFDA9342DDFBA773F3848C938E05F0C104F209EC0AE26D075FE816A372F796880AE6BE3CAE52AD145F804645888A1005CC74675E2143455254AA17AB602CF7586621007080278B6857ABD';
wwv_flow_imp.g_varchar2_table(3) := '898F9F97991AE4EC76DAFB03E09071DF99BC81BB3737EBF6E475D0C98852084FC050154C9C2CC3F57C3C78F884899ECF104F5312A2F74318E0F48912BBA4F1B785423ECBF4A7D5862C49A81C3FCA72228B30403E33C2FA8F1572281547511E2B62948050';
wwv_flow_imp.g_varchar2_table(4) := '339749D34D48C2008EEB45175C23CFF0EAA50B51ECFB7E74E63D0801D81D0B2B5FBF45BD5B560754A1B1F2E53B684D18F3ECDC00F40B3F5F3906CFEF457D7FFC6EE02711357AE479BA5E17E7480DADA51E8FB801460C15A5F122B2D90CE61797B6F55E20';
wwv_flow_imp.g_varchar2_table(5) := '5E219F4399D4989AB22DBF93C10D60EA3AEB51221FDEA3A969F87E97C57471C9937CFCEC05C68B4768888C69B09D67E10690D6BB49B20455D3F174E6EDBA034CCDCC42D70CD0DC9A1956AF45FD56B95F726B2EE80558FCF009CDB68DE7AFE6F07AAE8697';
wwv_flow_imp.g_varchar2_table(6) := '44D36FE6516F75F09EE468CDD6FFF58BB9017EADAE6276A186A6E520A9A4A09A69D49696F18E4833D2CC6B5836ABA1B5FD2EDD98E30690541350742492C9E8FF4A4A05556824920AAB61B5A139609707E4F73C1D03C41338FC1318F48CFE030000FFFF08';
wwv_flow_imp.g_varchar2_table(7) := '8AE12E0000000649444154030093420A90606907440000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7612555680779958005)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECBD07985C5776E7775E5557E71CD1C881044144022487E44833A3BC5AC95AA5B52DCB6B7D6BC996D7D64A9FA5F5CAF6EEA7F0590E5A85D5EE';
wwv_flow_imp.g_varchar2_table(2) := 'CE4A1AD9DE515C69A2269243718633C308824804411089201291D1395657DA7B0A6CA21BE877DFEBEA0A2FFC1AA8AEAA77D339BF535DEFFF6E7A895FFABF3E51E001033E037C06F80CF019E03310AFCF4042F88100042000010840206604441000B10B39';
wwv_flow_imp.g_varchar2_table(3) := '0E4300021080000410007C0620000108400002B123A00ED303A01478400002108000046246000110B380E32E0420000108C49DC01DFF11007738F01B021080000420102B02088058851B67210001084020EE04E6FD4700CC93E019021080000420102302';
wwv_flow_imp.g_varchar2_table(4) := '088018051B57210001084020EE04EEFA8F00B8CB825710800004200081D8104000C426D4380A01084000027127B0D07F04C0421ABC86000420000108C4840002202681C64D0840000210883B81C5FE230016F3E01D0420000108402016041000B108334E';
wwv_flow_imp.g_varchar2_table(5) := '420002108040DC09DCEB3F02E05E22BC87000420000108C4800002200641C6450840000210883B81FBFD4700DCCF842310800004200081C8134000443EC4380801084000027127B094FF0880A5A8700C0210800004201071020880880718F72000010840';
wwv_flow_imp.g_varchar2_table(6) := '20EE0496F61F01B034178E42000210800004224D000110E9F0E21C0420000108C49D809BFF080037321C870004200001084498000220C2C1C5350840000210883B0177FF1100EE6C48810004200001084496000220B2A1C5310840000210883B019BFF08';
wwv_flow_imp.g_varchar2_table(7) := '001B1DD22000010840000211258000886860710B0210800004E24EC0EE3F02C0CE875408400002108040240920002219569C820004200081B813F0F21F01E045887408400002108040040920002218545C820004200081B813F0F61F01E0CD881C108000';
wwv_flow_imp.g_varchar2_table(8) := '04200081C8114000442EA4380401084000027127E0C77F04801F4AE481000420000108448C0002206201C51D0840000210883B017FFE2300FC7122170420000108402052041000910A27CE400002108040DC09F8F51F01E09714F9200001084000021122';
wwv_flow_imp.g_varchar2_table(9) := '800088503071050210800004E24EC0BFFF0800FFACC809010840000210880C010440644289231080000420107702CBF11F01B01C5AE48500042000010844840002202281C40D0840000210883B81E5F98F00581E2F724300021080000422410001108930';
wwv_flow_imp.g_varchar2_table(10) := 'E2040420000108C49DC072FD47002C9718F9210001084000021120800088401071010210800004E24E60F9FE230096CF8C1210800004200081D0134000843E84380001084000027127508AFF088052A851060210800004201072020880900710F3210001';
wwv_flow_imp.g_varchar2_table(11) := '084020EE044AF31F01501A374A41000210800004424D000110EAF0613C0420000108C49D40A9FE23004A2547390840000210804088092000421C3C4C870004200081B81328DD7F0440E9EC2809010840000210082D010440684387E11080000420107702';
wwv_flow_imp.g_varchar2_table(12) := '2BF11F01B0127A94850004200001088494000220A481C36C0840000210883B8195F98F0058193F4A430002108000044249000110CAB061340420000108C49DC04AFD4700AC9420E521000108400002212480000861D030190210800004E24E60E5FE2300';
wwv_flow_imp.g_varchar2_table(13) := '56CE901A20000108400002A1238000085DC830180210800004E24EA01CFE2300CA41913A20000108400002212380000859C030170210800004E24EA03CFE2300CAC3915A20000108400002A12280000855B830160210800004E24EA05CFE2300CA45927A';
wwv_flow_imp.g_varchar2_table(14) := '20000108400002212280000851B030150210800004E24EA07CFE2300CAC7929A20000108400002A1218000084DA830140210800004E24EA09CFE2300CA4993BA20000108400002212180000849A030130210800004E24EA0BCFE2300CACB93DA20000108';
wwv_flow_imp.g_varchar2_table(15) := '400002A120800008459830120210800004E24EA0DCFE2300CA4D94FA200001084000022120800008419030110210800004E24EA0FCFE2300CACF941A2100010840000281278000087C8830100210800004E24EA012FE23002A41953A2100010840000201';
wwv_flow_imp.g_varchar2_table(16) := '278000087880300F0210800004E24EA032FE23002AC3955A2100010840000281268000087478300E0210800004E24EA052FE23002A45967A2100010840000201268000087070300D0210800004E24EA072FE23002AC7969A210001084000028125800008';
wwv_flow_imp.g_varchar2_table(17) := '6C68300C0210800004E24EA092FE23002A4997BA2100010840000201258000086860300B0210800004E24EA0B2FE23002ACB97DA2100010840000281248000086458300A0210800004E24EA0D2FE23002A4D98FA21000108400002012480000860503009';
wwv_flow_imp.g_varchar2_table(18) := '0210800004E24EA0F2FE23002ACF98162000010840000281238000085C4830080210800004E24EA01AFE2300AA419936200001084000020123800008584030070210800004E24EA03AFE2300AAC399562000010840000281228000085438300602108000';
wwv_flow_imp.g_varchar2_table(19) := '04E24EA05AFE2300AA459A76200001084000020122800008503030050210800004E24EA07AFE2300AAC79A962000010840000281218000084C2830040210800004E24EA09AFE2300AA499BB6200001084000020121800008482030030210800004E24EA0';
wwv_flow_imp.g_varchar2_table(20) := 'BAFE2300AACB9BD6200001084000028120800008441830020210800004E24EA0DAFE2300AA4D9CF6200001084000020120800008401030010210800004E24EA0FAFE2300AACF9C162100010840000235278000A8790830000210800004E24EA016FE2300';
wwv_flow_imp.g_varchar2_table(21) := '6A419D362100010840000235268000A87100681E0210800004E24EA036FE23006AC39D562100010840000235258000A8297E1A870004200081B813A895FF08805A91A75D084000021080400D0920006A089FA6210001084020EE046AE73F02A076EC6919';
wwv_flow_imp.g_varchar2_table(22) := '02108000042050330208809AA1A7610840000210883B815AFA8F00A8257DDA86000420000108D4880002A046E069160210800004E24EA0B6FE23006ACB9FD62100010840000235218000A809761A85404008140A0131043320103F02B5F6180150EB08D0';
wwv_flow_imp.g_varchar2_table(23) := '3E04AA4CA0604EFA531363327AFB868C98C7F4E4B8E473B92A5B4173108040AD0920006A1D01DA87401509643373327CF3AA4C8D8FC95C3A2D99B939991C1B3542E0BA685A154DA12908C49C40EDDD4700D43E06580081AA1048CF4CCBD8F02DC965EFBF';
wwv_flow_imp.g_varchar2_table(24) := 'DAD763A3B76F8AE6A98A3134020108D49C0002A0E621C00008549EC05C7A56C64787963CF9CFB79ECFE765626C44D2B3D3F387788600042A442008D522008210056C80400509CC4C4FCAD8D02D29E4BD27FCE95C80B1E1DB323B3D55418BA81A02100802';
wwv_flow_imp.g_varchar2_table(25) := '01044010A2800D10A8108199A90933C63F223AF1CF771346274C8C0ECBF4C4B8EF226484000496432018791100C188035640A0BC040A05D1D9FD13A3E6E4EFE3CAFFDEC655304C8E8F8AAE16B8378DF710804034082000A21147BC80C0220213E6E4ADB3';
wwv_flow_imp.g_varchar2_table(26) := 'FB171D2CE18DAE169830BD012514A5080420E04220288711004189047640A00C048A57EE63233233395186DAEE543133352988803B2CF80D812811400044299AF8127B0253E6CA7FDAE7C9BFA9B141927575BE98A9089834C2C25766324100021602C149';
wwv_flow_imp.g_varchar2_table(27) := '4200042716580281D20998317FBD4AF77BF2EFEDED91EF7CF231F98E271F97D5ABFA7DB5AB7523027CA122130442410001108A30612404DC0914BBFD27C644AFD2DD73DD4DE9EBE992471FD929CDCDCDD2D5DE2ABBB66F93FEBE9EBB192CAF8A22C0F432';
wwv_flow_imp.g_varchar2_table(28) := '58B2900401085808042929112463B005021058260173E5AF57E57E97EC0D0CF4C9138FEF93C6FAFA0F1A6A3443014FEC7B445699B40F0E5A5E685B53E363961C2441000261208000084394B011024B10D02BFFF1D161DF57FEAB560DC8637B76493271FF';
wwv_flow_imp.g_varchar2_table(29) := '9F7D22999047766E97B56B069768E9FE43BA3C707C64E8FE048E4000021602C14ABAFF9B2058F6610D0420B0140173E53F65BAE2FDEED83768C6F91FDFB353EAEA924BD5563CD6D0502FBB1E7E480607078AEFBD7E69DBDAFBE0958F7408402098041000';
wwv_flow_imp.g_varchar2_table(30) := 'C18C0B5641C04A4037E9D1F1786BA6F713D7AC5E258F3DB24BF42AFFFD43AE4FF5F5A9622FC1EAC155AE791626A80DDA1BB0F018AF210081A50904ED68226806610F04206027A07BFB4F4FF95BE7BFDA9CFCF7EEDA2E8925BAFDDD5A49241C331CB04D36';
wwv_flow_imp.g_varchar2_table(31) := 'AC5BED9665D1719D13A05B0E2F3AC81B084020F0041000810F110642E02E01BDAB9F2EF793C2DD636EAF569BAEFCC74CB77F32E9DEEDEF5636954AC98E6D0F890E1DB8E5993FAE7311F42E826ADBFC319E2100817B0904EF3D02207831C122082C49606E';
wwv_flow_imp.g_varchar2_table(32) := '76468A13EF7C9CFCD7AF5F2B8F9A93BFE3384BD6E5E7602A55278FEFDD2DEBD6AEF1CE6E6C1A1FBE2D88006F54E4804050082000821209EC808085402E9B9189B161D1DBF55AB215937412DF9EED0F2DABDBBF5870895F8EE3C82E53D7FA75DE22209FCF';
wwv_flow_imp.g_varchar2_table(33) := '8BCE4D505B97A88A4310883581203A8F00086254B009020B08E47259191DBA29B96C6EC1D1A55FEA863E8FEFD9559693FF7C0BA9BAA4EC34C3017D3E360BCACECDC998E909281831305F9E6708402098041000C18C0B5641A048404FA4132343BE4EFEED';
wwv_flow_imp.g_varchar2_table(34) := 'ED6D77BAFD13A577FB171B5DE2572A9594C776EF9496D6962552171FCA6632A2FB13E8DC80C529BC83405C0904D36F044030E38255102812D06EFFB974BAF8DAF6ABA13E551CAFAF5FB0C39F2D7F2969F50DF5B26FD70E696A6AF22C9E9E999672DE91D0';
wwv_flow_imp.g_varchar2_table(35) := 'B34132400002CB2680005836320A40A03A047469DDECF4B467633A59EFD147764B6B4BB367DE9566E8EEEA90DD3B1E163F2B0B743E802E595C699B948740D80904D57E04405023835DB126909E9D2E4EA8F382E0388EECD9B95DFA7ABBBDB2962D7D557F';
wwv_flow_imp.g_varchar2_table(36) := '8FECDEF9B0388EF750C3C4E8B0643373656B9B8A200081F2114000948F253541A02C0474A6FFE4D8A814F205CFFAF69893FF9AC101CF7CE5CEB07ECDA03CB4F501EF6A8D0B3A1F407DF2CE4C0E08449140707D420004373658164302857C5EC6866F492E';
wwv_flow_imp.g_varchar2_table(37) := '9BF5F47ECBE68DB27EADBFDDFA3C2B2B21C343A6FD4D1BD77B96D495012A02A460D480676E32400002D5228000A81669DA818017017382D47DF53373DE5DE6AB570DC80E7305EEA317DEABD5D2D3CD08C0AE6D5B65F5AA7ECF3A7413A3A9C971CF7C6480';
wwv_flow_imp.g_varchar2_table(38) := '40D40804D99F44908DC33608C489804E98D39BEB78F9DCD3DD29BB776C13A702CBFDBCDABE375D6DD8B76797747777DD9B74DFFBA9F1315121705F02072000819A104000D4043B8D426031816C26E36BD25F734BB3ECDBBD4BF4D6BD8B6BA8DDBB643221';
wwv_flow_imp.g_varchar2_table(39) := '8F3EB24BDADB5A3D8D98181B11F5D533231920100902C176020110ECF8605D0C08E804B9F1D12129784CFAABABAB9327F6EE96E6E6C6C051696E6C28AE46A86F48596DD3B90D9363C3D63C24420002D5218000A80E675A81802B011DF7D78972AE194C82';
wwv_flow_imp.g_varchar2_table(40) := 'E338B277F70ED1DDFECCDB40FED73D02F6EEDAE1699B6E6CA43E7B66240304424E20E8E62300821E21EC8B34011DF79F9D9EF2F4F1C12D1B6570A0CF335FAD330CF4F5CA86F5EB3CCD5001303BE3EDB76745648000044A26800028191D0521B03202DA1D';
wwv_flow_imp.g_varchar2_table(41) := '3EA5EBFD0BF6E5711D1DEDB275F3265F1BEFACCCA29597761C47766E7B50DABCE60318977552A0DEE868E5AD520304824820F8362100821F232C8C2081423E2F1366DC3F6F9E6DEEA5CCB8FFA37B764AB22E69CB16A8B43A63AB0E57D4A5EAAC76A9009A';
wwv_flow_imp.g_varchar2_table(42) := '1C1BB1E621110210A81C010440E5D85233045C09E89A781D0B77CD60121CC79187B76D9536D82D777700001000494441541F77E033D903F5BFCBF45AECD9BECDD3A6F4CC8CCC3214E0C9890CE12310068B110061881236468AC05C7A56A67D6C8AB37EDD';
wwv_flow_imp.g_varchar2_table(43) := '1AD9B47E4D687D5FB37A95ACF6B14DF1E4284B03431B640C0F35010440A8C387F16123A063DEE3234322660CDC667BAB1943DF61C6D26D79829EE6388E3CB273BBB4B7DBF707D061105D0619747FB00F02FE0984232702201C71C2CA8810989E9C105DF7';
wwv_flow_imp.g_varchar2_table(44) := '6F73A74EC7D0773E2C3AFE6FCB1786B454AA4EB69B618CFA947D7F005D06393335110697B0110291218000884C287124E804F416BF7E4E720F6ED92CDD5D9D4177C7B77D03BD3DB2F5C1CDE2F573679740EFFB2078D5433A046A4D202CED2300C21229EC';
wwv_flow_imp.g_varchar2_table(45) := '0C358142A1209363A39E5DFF8366CCFC814D1B42EDEB52C66FDEB04E06FA7B974ABA7BCC0C8B4C8E8F89AE90B87B9057108040A50820002A45967A21304FA078F21FF1BCC56F6353836C7FF0014904E0263FF3A697EBD971EECC07686D69B656A9370BD2';
wwv_flow_imp.g_varchar2_table(46) := '61126B261221106802E1310E01109E5861694809CCCE4ECBCCD4A4D57AC779FF04D96A3F415A2B0978626363833CFCD083924CD8BF76A626C78C58CA04DC1BCC8340F809D8FF12C3EF1F1E40A0A60474C29F9F2BDA0DEBD6C840AF4717794D3D294FE383';
wwv_flow_imp.g_varchar2_table(47) := 'FD7DB26EED1A7B65662840E70388E939B167241502C12310268B1000618A16B6868E806EF8A333DC6D866BB7F8D607368B3812F91FC70C6F6CDDB2C97367C3B9D959999B4B479E070E42A096041000B5A44FDB912690CD644CD7BFF7D2369DF5DF64BAC7';
wwv_flow_imp.g_varchar2_table(48) := '230D6381734D4D0DB2C30C052C38B4E44BDD2658F7085832918310082481701985000857BCB036240474D6FFD484F7ACFF3ED325BE76F54048BC2A9F991BD7AF939E9E1E6B852AA05404583391080108944C000150323A0A42C09D80CE664FCFCCB86730';
wwv_flow_imp.g_varchar2_table(49) := '298964A278E7BC84C7A438933572FF1D33DCB1EDC1CD9E9B1DE9AD92B319F60688DC0720A20E85CD2D0440D82286BD812750BCFAF7B1D7BF4E866B0FE18D7ECA1580DEEE4ED9E463CF8369C352990A3F10804059092000CA8A93CA2020323531269E13FF';
wwv_flow_imp.g_varchar2_table(50) := 'DA5AE5A12D9B628FEB818DEBA5A1A1C1CA61767A5A7417456B261221507302E133000110BE9861718009E4B25999999CF0B470C7B6AD12A7897F6E40F45E01CAC22D7DFEF8D4F8A8D00B304F83670894870002A03C1CA9050262CE50323D35619E0A561A';
wwv_flow_imp.g_varchar2_table(51) := '0303FDD2DFD365CD13A7C4B58303D2D7D767753997CD890E0558339108811A120863D3088030460D9B034940D7ADCF7AECF8A76BFDB76F7B50E238F1CF2D684EC291877D4C089C9E18F714576E6D701C0210B89F0002E07E261C81404904A6CDD8BF5737';
wwv_flow_imp.g_varchar2_table(52) := 'F5E68D1BA5DD633FFC921A0F79A1AE8E76D9E2312742D9AA0808B9AB981F4902E1740A0110CEB86175C00864E6D29E3BD775B4B7C9E60D6B03667970CC596786029A9B1AAD06CD4C4F0ACB02AD884884806F020800DFA8C808017702C50D6BEC43FFD2DF';
wwv_flow_imp.g_varchar2_table(53) := 'D7234D0DF5A2BBDBF1C82FE650C84B437D4AD60CAE12C7715C41EBBD1566A6A75CD34980402D0884B54D0440582387DD8121909E9996CC9CF7663567CF5D9067BEF1827CF3A557CD63BF79E8330FE5F1FC0BAFC8D79E7F51CEBE7BC1739C7FD6F402A810';
wwv_flow_imp.g_varchar2_table(54) := '08CC07004320105202088090060EB3834140C7A567A6BC97FDCD5B9BCBE5646A6AC63CA6CD439F79288FE999595136F39C6CCF857CA1B8D782510AB66CA441A04A04C2DB0C0220BCB1C3F20010D0ABFFB939EE5A57ED50CC985E806C365BED66690F0291';
wwv_flow_imp.g_varchar2_table(55) := '22800088543871A6DA04A626C7443CC6FEAB6D532CDA33CC6796D1F3120B2638591302616E140110E6E8617B4D09E8F6B4B90C57A1B50AC2ECCC94CCA5676BD53CED4220F4041000A10F210ED48240219F17D6A4D782FCDD360BF982CC786DBC74373BAF';
wwv_flow_imp.g_varchar2_table(56) := '20500102E1AE120110EEF8617D8D08A467677CCDFCAF9179B16976CEC4811501B109378E96990002A0CC40A92E06040A05D13DFFBD3C6D696996BEDE6E1E2532E835E55A0D43B1FC1457614C4F5A72900481CA11087BCD0880B04710FBAB4E4067FDE732';
wwv_flow_imp.g_varchar2_table(57) := '196BBBDFFB9127E4E3BFF5CFE577FFE52FF12891C1EF99727FF09BBF22DFFD1D8F5B59EBBE003956045819910881A508200096A2C2310858084C4F4E885E79BA65D1ED6C9FDCB75B12961DEDDCCA727C3181545D9D7CEF777E489A2C5B04E7B239D10981';
wwv_flow_imp.g_varchar2_table(58) := '8B4BF20E02952610FEFA1100E18F211E5491402E9B111D77B635B979E33AD9B876C09685B46510E8EFE9921D0F3D602DA1BD003651662D4C2204624A000110D3C0E3766904663CF6A1D72BD68F3DF9A8E873692D50EA5E02F5A93AF9CE0F3D72EFE145EF';
wwv_flow_imp.g_varchar2_table(59) := '8BBD00CC0558C4843795251085DA11005188223E548540D68CFBCF7A2C3BEBEDE994AD9BD757C59E3835F2C086B5B26ECDA0D5E5E2C4CC42C19A87440840E02E0104C05D16BC828095C05C7AA678073BB74C8EE3C8777C689F74B436BB65E17889049A1B';
wwv_flow_imp.g_varchar2_table(60) := '1BE4A9C7F6584BEBA64C998CF74D99AC959008015F04A2910901108D38E2451508E8DA7F5B333DDD1DB277C7565B16D24A24904838F2E14777497B5BABB506AF18590B93088198114000C42CE0B85B1A81ACB9B2CC7ADCF277FB430FCA9A81DED21AA094';
wwv_flow_imp.g_varchar2_table(61) := '2781B6E626D9B77BBB359F4ED0CCB124D0CA88C49513884A0D0880A844123F2A4A40B79CB5CD324F2693F2C4233B2B6A43DC2B4F2613F2D127F65A3164B319C97077462B231221304F0001304F826708B810D0AD66BDD6996FDEB896A57F2EFCCA797875';
wwv_flow_imp.g_varchar2_table(62) := '7F8F6C7D6093B8FE14446667A65D934980C0CA0944A70604407462892715223037372B7AE3195BF51F7BF23169696AB46521AD0C041AEA53F27D1F79C25A53263D2B2ADAAC99488400040401C08700021E04D23333D61C6B060764DB960DD63C24968780';
wwv_flow_imp.g_varchar2_table(63) := 'E338B2FD810DD2D1DEEA5AA10ED5CCCE4CB9A69300819510885259044094A2892F6527A0E3C9FAB055FCE89E1DD2DBD56ECB425A1909E856CB1F7DEA716B8DB3D353A6D7266FCD432204E24E000110F74F00FE5B09CC7974277776B4C93E96FE5919963B';
wwv_flow_imp.g_varchar2_table(64) := '31617A013EFAA14724954AB9569DCD642497CBBAA6930081D20844AB1402205AF1C49B3213F05A57BEF3E1ADB271EDAA32B74A755E047A3ADB65F78E87ACD9BC62672D4C220462400001108320E36269047422593663DF596EAFC749A8B4962B5F2A97CF';
wwv_flow_imp.g_varchar2_table(65) := 'CB5C262B996C4EF2F942E51B2C730BBA3190D79240EDBD29183FCBDC34D5C59840D45C4700442DA2F8533602E9F48C88E5DC3838D02BEB56F797ADBD4A553436392DA7DEBD2C9F7BF605F9F77FF179F983FFF029F9DD4FFC95FCCE1FFF99FCF61FFEA9FC';
wwv_flow_imp.g_varchar2_table(66) := 'CE9FFCA5FC9B4F7E5AFEE8AFBE204F7FEB353979EE928C4D4C55CA9CB2D5BB79DDA03436D4BBD69733C3006C0DEC8A870408B00A80CF00049622A033C9D3D3F693E0A6F56BA5BFBB73A9E2353F962F14E4FAED11F9D2D75F968FFFE9A7E5DFFE7F7F255F';
wwv_flow_imp.g_varchar2_table(67) := 'FDBB6FC9A1A3C7E5D85BA7E4D4D977E59DF3EFC9B90BEFC9A933EFCA1BC74FCAEB878FC967BFFCACFC8E11051FFFB3CFC857BFF5AA5CBB355C735FDC0C686E6C945DDBDD8701F2E6EA9F6100377A1C5F3E81E895A007207A31C5A33210D0EEFF8CC7D6BF';
wwv_flow_imp.g_varchar2_table(68) := '0F6DD9588696CA5FC5ADE131F9CAF3AFC8FFF3EFFE837CE1996FC83BEF5E9499D9B4EF8654FC6899CF7DF939F9D79FF84BF9EA375F95E1B109DFE5AB95517706DCFDF083D6E6F4064ED60C244220C6041000310E3EAEBB13D013879E08DD72D4D52565A3';
wwv_flow_imp.g_varchar2_table(69) := 'E982764BAFC5F1BC19CB7FCB5CCDFFFE9FFC857CE1E96F986EFCC9159B716B78443EF795E7E4F7FEF82FE4C01B6FAFB8BE7257A0FB2F388EE35AADDE17401FAE194880804F0251CC8600886254F169C504E6D2696B1D0F6FDD223D9D1DD63CD54C4CCF65';
wwv_flow_imp.g_varchar2_table(70) := 'E4B9970EC8BFFE93BF92EB3787CADEF4D51BB7E4937FF30579F685D7249BCB95BDFE522BECEE6893FEDE6EF7E205111573EE194881407C092000E21B7B3C7721A0EBC7BD66FF3FFCC026696D0EC6D6BFD33369F9DC33CFCBA7BEF8ACE4CDB8B78B5B2B3E';
wwv_flow_imp.g_varchar2_table(71) := 'AC2243DBF8F457BE2EFA7AC51596A1025D0DF0A1BDBBAC35A998B3F5E6580B930881228168FE42004433AE78B502021973F5AF73006C556CDDBCDE965CB5343D117FF1B96FCBD7CD9579B51AD5B6FEF66BDFAA5673D6761CC7913DDB1F1427E13E0CA03D';
wwv_flow_imp.g_varchar2_table(72) := '00793605B27224319E041000F18C3B5E5B08E8CC71DB15E3C6F5ABA5CB743D5BAAA84A92CEF47FF9D09BF2DCB7F757A5BD858D3CF7C27E79F6C5030B0FD5ECF5DA557DD2D2D2ECDA7E215F10BD4DB06B061220E04120AAC90880A84616BF4A2690CDD8C7';
wwv_flow_imp.g_varchar2_table(73) := 'FFB76C582F3AF65C7203652A78F6FC65F9EBBF7DC6776D3DDD1DF2E4638FC84FFEC80FC8CFFEF48FCB2FFCEC4F151FFA5A8F3DF9D81EE9E9F237AF4105924E347CEBEC79DFED572A637D7D4AB63FB8C55ABD0E03583390088118124000C430E8B8EC4E20';
wwv_flow_imp.g_varchar2_table(74) := '9FCB49CE3CDC73886CDDB2411CC7BDCBD956B65C69A3E393F21FBFF08CA7ADDA5E4F77A7FCF0F77F547EEAC7FEBE3CBAFB6159D5D7234D8D3A7F417D708AAFF5D8A3BBB7CB4FFDF8DF971F3279BBBB3AB5A8F5A1C30F9FF9D2DF2D6B89A1B5C212131326';
wwv_flow_imp.g_varchar2_table(75) := '16FB766DB396F69AD3612D4C62CC0944D77D044074638B672510C8E8D57FC1BD6067679B6C5853FBBDFF8F9E382D97AFDC7037F4FD14BD57C14FFDD80FCAC6756BCC113DE19B27EB7F473699BCFF9529B3D3638DBD5673E9CA7579E9E09BFAB2A68F6D9B';
wwv_flow_imp.g_varchar2_table(76) := 'D74B329170B5419702E6B219D7741220104702EE7F3171A481CFB12730373B6B65B079FDDA9A77FF0F8D8ECBDF7DFB55D16E789BB11FDAB75B3EF6D4A3268B9F13BFC9B6F0BFB9AAFED8538FC9E3A68E8587977AFDCCF32FCA688DB70EEE686B91B51661';
wwv_flow_imp.g_varchar2_table(77) := '96CFE7646ECE3EB4B3946F1C834094092000A21C5D7C5B1601BD4ACC789C2474F7BFFA54DDB2EA2D77E6E3A7CE79AEF5DFBD639B3CFEC88E1537FD215387D75DF746C726E4E543C756DCD64A2A701C47F6EE7AD8BD0AD3ABE325EEDC0B93028168124000';
wwv_flow_imp.g_varchar2_table(78) := '4433AE785502815C2E2B2A02DC8AEA52B31D5B37BB2557E5F8D4CCACBC76C4DEE5DED7DB2D1F79626FD9ECF9C813FBA4A7A7CB5ADFC1A36F59D3AB91F8C8F6AD9248BA7FA5152777168C12A88631B4111102D176C3FDAF25DA7EE31D04EE23A063C4B66E';
wwv_flow_imp.g_varchar2_table(79) := '75EDFE6F6D6EBAAF5C350FDC1C1A956BD76F599B7CE2D1DDD6F452129F7A748FB5D88D9BB7E57A8D6F1CB47EB04F5A9BDD9703E6B2B98A6E9464054422040248000110C0A060526D086433F649629B36AC95A6A686DA18F77EABE72F5DB1EEF1DF6BAED4';
wwv_flow_imp.g_varchar2_table(80) := '37AC197C3F77F99E36AC1D94DE6EF79501994C568E9F7EB77C0D965093E338B2DED8692BAABD3CB674D220B09040D45F2300A21E61FCF34D407B006C99077ABAA52195B265A978DA85F7AE59DB7860F3466BFA4A126D75E7F279B9F0DED59554BFE2B28E';
wwv_flow_imp.g_varchar2_table(81) := 'E3C8C6B5ABAD4B34D91068C598A92042041000110A26AE944E40BBFE731EEBFF07FABA4B6FA04C25D369FB4CF6B583FD656AE9FE6AD678D47D7B78E4FE42553EA2FEEB6D82DD9ACD79F4F2B895E3781C0944DF670440F4638C873E08643373523057B1B6';
wwv_flow_imp.g_varchar2_table(82) := 'ACDD01B8FBDFAC8700E8686FB5B9B0A2B4CEF6366BF989C9296B7A3512379A2100EB44C06C4674B3A76AD8421B10083A010440D023847D5521A002205FC8BBB6D5D0502F8DE6E19AA10A09B95C5EA667ECFB1434D6D757CC92C606FBF0C7ECECACA88D15';
wwv_flow_imp.g_varchar2_table(83) := '33C047C57A8F8664C27D99A60EF3E472591F359125EE04E2E07F220E4EE22304BC0814D7FF5B56886DD9B8561A4C2E891E0000100049444154EAED2740AF36569AEE388EE8B6B762FDB138612DB7F2443DF92712256C3AB4F2A63FA841F768B0DDCF4057';
wwv_flow_imp.g_varchar2_table(84) := '02E4B208800F80F122D6041000B10E3FCE2B011DFFCF7A8C0D6F58BBA6E602404FAE8D8DF6550833E93975A9228F99597BDD7A473EC7A9AD00701C47560DF459FD470058F1905824108F5F088078C4192F6D040A05D3756DBF2A1CE8EB11BDBAB455538D';
wwv_flow_imp.g_varchar2_table(85) := 'B4C6E24D7CDC5B1A1B9F704F5C618AEEF867ABA2ADB5C5965CB5B4F5AB5759DB622580150F89312280008851B0717569023AF65FC8BB779D3B8E2383FD3D4B17AEF2D1068F31FE2BD76F57CCA2AB376E5AEBEE686BB3A6572B71CDAA3E4959B66BCE3307';
wwv_flow_imp.g_varchar2_table(86) := 'A05AA1086D3B71311C01109748E3A72B81BCC7F23F31BDDA9D159C5DEF6AD8120983FDBD4B1CBD7BE8DCF98B77DF94F9D5B90BF6BAD75B6EC6536653ACD5AD5FDD2F09C7FDAB2DAFAB3D4CAF8FB5121221100302EE7F2531701E1721A004BC04404F57A7';
wwv_flow_imp.g_varchar2_table(87) := '785D796B3DD5786C5ABF461209F73FDB5BB787E5D2D5EB6537E5C2956B72EBF6A86BBD7AC55DEBFB24CC1BD7D9DE26A97AF795003AE7238F0098C7C5F37D04E273C0FD9B243E0CF034E604BC9685AD3363CAA9BA642028E950C4E68D6BADB6EC3FF88649';
wwv_flow_imp.g_varchar2_table(88) := '771FD23089CBFC5F9003878E5ACBF4F7F5C8C63503D63CD54AD458755BF66C2814F2EC0550AD60D04EA0092000021D1E8CAB06819CC710C0EA55FDD2D2D4580D533CDBE8686D96C7766FB7E6BB3D34222F1D501160CDE63BF185FD47E4F6D0986B7EC771';
wwv_flow_imp.g_varchar2_table(89) := 'E4F13D3BC571CC58896BAEEA260C0EF4B93768B491EE07E09E819438138893EF088038451B5F972490F79814B6DA63DC7DC94A2B7870EFCE87AC37E6D1A6DF3C714A0EBE71425FAEE8F1BAA9E3AD9367AC75B41951F23D1F7ED49AA7DA89DA6B232E7AA4';
wwv_flow_imp.g_varchar2_table(90) := '2005612960B523427B41248000086254B0A96A04B29939F1EA01181CB04FBCAB9AB1EF3734D0D325DFF39127DE7FE7FEF4FA9137E585FD874D0673C96B7E2FEBBF19237F61FF213968EAB095731C47BEEB3B9E907623026CF9AA9DB67EF580B8EE8A6870';
wwv_flow_imp.g_varchar2_table(91) := '1497021A1FAB6D17ED059D40BCEC4300C42BDE787B0F019D115EC8E7EE397AF7ADEE2BDFD9168CF5ED77AD12796ADF2E59BDCAD2CDFD7E66BD7AFFF4979E5DD6C4409DF0F7E92F7F4DDE3A79F6FD5ADC9F06FABAE587BFFB29F70C354A5963D8D459EEDC';
wwv_flow_imp.g_varchar2_table(92) := '9833BD3E0504408DA243B341218000084A24B0A32604F2E6E49FB3CC01686B6D9564325913DB6C8D76B5B7CA0F7EF7476C593E48BB3D342A5F79F65BF2B9AF7E5D8EBE755AAEDF1A929959BDA780B9143627417D7DEDE690493B259F7BFAEBF2F4DF7DDB';
wwv_flow_imp.g_varchar2_table(93) := '3AE63F5F71BD39C1FEE80F7EAFD47A8BE4797B163E77B6B57AEC05901304C04262BC5602717B2000E21671FC5D44A0505C13BEE8D0A237ADAD2DE2382E83C98B7256FFCD87F7ED901FFEBE8FFA6EF8C6CDDBF2EAEB47E4F35F794E3EF9D75F903FFCE4A7';
wwv_flow_imp.g_varchar2_table(94) := 'E40FFFF453C5D77FFBD5E74CDA51B971E3B6AFFA1CC791EFFDE853F2E4230FFBCA5FED4CC9644254A0B8B59B37C24FE702B8A5731C0271208000884394F1D195403EE77E07402DD4DCD8185801505797941FFD818F9A13F1136A6A551F8FEED92EFFF087';
wwv_flow_imp.g_varchar2_table(95) := 'BE2BB06CC4FCD80440F1EADFF47E986CFC87C0FB04E2F78400885FCCF1780101BD125CF0F6BE976D01EE015063EB5375F2533FF2FDF29D4FECD5B7157F388E238FECDC263FFFD33F2EC944B0BF3E1A6C374E2A8E7E985F1527460310082E8160FF050797';
wwv_flow_imp.g_varchar2_table(96) := '1B96458440F14AD0E24B4F57BBB9CAB564084052AAAE4E7EE6277F58FEC10F7E77454FCA8D0DF5F2A3A68D5FFA6FFF0BD3BDEEBED35E0090144D705D05504C15E600BCCF81A73B04E2F81B0110C7A8E3F307040A05FB10407D2A257AE2FBA040405FD49B';
wwv_flow_imp.g_varchar2_table(97) := '9E809FF87B1F939FFBAF7F42DADB5BCA6AA5E338D2DBD329FFF8BFFC51F93133E49008F895FFBCF3CD1E9B371518029847C5734C092000621A78DCBE4320AF9300EFBC5CF2779339892413E1F933F9F0BE9DF22F7FF1BF93EFFBE853525F9F5AD2A7E51C';
wwv_flow_imp.g_varchar2_table(98) := '6C6D6992EFFFAE0FCB6FFCF2CFCB937B772CA768CDF336DA86008C75058FD89B2CFC8F0D81783A1A9E6FB678C607AF2B4CC0EB24D0E47112A9B07925553FD0DB25FFE8C7FF9EFCFAAFFC0FF23D1F79D2F408B4157B319209EF3FF76422515CD637D0DF2B';
wwv_flow_imp.g_varchar2_table(99) := 'DFF7B10FCBAFFEC2CFCA4FFF83EF97B696E6926CA96521ED15B1B59FCFBBEFFF602B471A04A242C0FB1B212A9EE207049620E0D50D1C460130EFE6DA815EF9999FF841F9B7BFF92BF2BFFDE2CFC98FFFF0F7C9637B76C8C35B37CBC675ABA5A7AB4356F5';
wwv_flow_imp.g_varchar2_table(100) := 'F588DE6170FB435BE4F1BD3BE5277FE4FBE537FED93F917FF5BFFF53F9473FF603B27ED07BB32109E88FAEE0B09956C83309D0C6274E6971F5150110D7C8E3F71D02CE9D27B7DF4D0DF56E49A139EE388EE89DFAFEB3EFF9B0FCD37FFC9FCBFFFA3FFE8C';
wwv_flow_imp.g_varchar2_table(101) := 'FCE6AFFCBCFCFEAFFFB2FCF6BFF845D3BDFFDFCBAFFE93FF467EE167FEA1FCD0773D25ABFB7B42E39BCD501DBEB1A57B893F5B59D22010050208802844111F2A46A02E19FCD9EE15733EE4153735D68B6D2260C1630268C8DDC77CDF04E29B110110DFD8';
wwv_flow_imp.g_varchar2_table(102) := 'E3B98F59E061580140209726D0E4B18953C147FC97AE99A310880601044034E28817A512F018066E6C48955A33E56A4CA0BFA7531CC7638CA7C636D27CED09C4D90204409CA38FEF9E04EAEBC33F07C0D3C98866D00D926CE7FF024300118D3C6EF92580';
wwv_flow_imp.g_varchar2_table(103) := '00F04B8A7CB123E0388ED4D72563E777541CD6E11BC771EF01283004109550AFC08F78174DC4DB7DBC87800701CB09C4A324C93526D0509F9284E3FE15C7F9BFC601A2F99A1370FFEBA8B969180081DA12A83357FF5C25D636062B693D5557271A43F73A';
wwv_flow_imp.g_varchar2_table(104) := '3C2680B81724252204E2EE060220EE9F00FC7725A0277FAE125DF1043E41E3E7692401F6444486E81240004437B678E68780FB10B1E47279D3856CC9E0A77EF2D48C40269B95ACD776BF0CF1D42C3EB56F180B10007C06E24BC0E3CB5FAF200B52882F9F';
wwv_flow_imp.g_varchar2_table(105) := '907B9E9ECB483E6BBBDB23E22EE421C6FC15124000AC1020C5A34D2093C946DBC1087BA7B1B309380FFD176132B8A60478882000F814C49A80238ED57FBD8AB4662031B004462726C53EC46F8F7D601DC3300894890002A04C20A9269A0466D373D1742C';
wwv_flow_imp.g_varchar2_table(106) := '065E8D4F4C1901E03E84E3380880187C0C5C5CE4B012400028051EF125E07112400084F7A331339B96A9E91957071C0701E00A878458104000C422CC38E946C0EB14309B4EBB15E578C0094C1B0110701331AF460468F60E0104C01D0EFC8E2901C7B14B';
wwv_flow_imp.g_varchar2_table(107) := '00E60084F783313D3B1B5EE3B11C0255208000A802649A083001CB56B16A753A93D1271E21243037678F5D22C17D1E4218D632984C15F3041000F324788E258144C2DE03A0E3C8B1041301A7D31E13381D8FD84700012E40C04A000160C54362D409388E';
wwv_flow_imp.g_varchar2_table(108) := 'FD4F607A866EE4B07E06BC62E724ECB10FABDFD86D2740EA5D02FC05DC65C1AB18124824EDDDC033336999420484F293E1D57B9340008432AE185D3E020880F2B1A4A610124824ED0260646C5CEC9BC984D0E998983C3DE3BE045011249803A01862F6C0';
wwv_flow_imp.g_varchar2_table(109) := 'DD850410000B69F03A7604121E4300D76EDE161440F83E167A1F07DB1E00EA91E3D8E77F681E1E10883201044094A38B6F9E04BCC681C72727259BCB79D6438660119849CFC98C6D0F0773EE771CF32B5866634D850950FD62020880C53C781733020933';
wwv_flow_imp.g_varchar2_table(110) := '0EEC38EE2782CC5C46D80B207C1F8AA19171C959EE04E83826E6FA089F6B580C81B2114000940D25158591C0DCECACE9E177DF2F3E97CDCAADE1D130BA166B9BAFDCB82DF9BCFB9D1C0BF982A467A663CD287ECEE3F1BD041000F712E17D6C0864E6D232';
wwv_flow_imp.g_varchar2_table(111) := '333DE1E9EFED11048027A48065D0B91BE9B47D23A099A909994BB3CC3360A1C39C2A1240005411364D0587807EF18FDEBE69BA89BDC7F78746C6841D0183133B3F96DCB83564EDD9D13A72D99C8C0DDF4204288C183C70F17E020880FB997024E204D2B3';
wwv_flow_imp.g_varchar2_table(112) := 'D33231EA7D8298C770CD742767CDC962FE3DCFC127706B68C497913A14303E7C5BE666ED4B067D55462608848C0002206401C3DC9511D06EFF8991615F57FEF32D9DBB78591000F33482FF9CCFE7E5E6ED21DF866AFEF1D161D15E21DF85C818320298BB';
wwv_flow_imp.g_varchar2_table(113) := '140104C05254381649027A953736744BF40B7F390E4E4DCF4836975F4E11F2D69080EEDC98CDDAC7FFEF352F9FCB897E361001F792E17D94092000A21C5D7CFB80807EB14F8C0D2FFBE4AF15E8D57F36EB3EA35CF384F1912F144AE211745FC727A7255F';
wwv_flow_imp.g_varchar2_table(114) := '8260D3CD8326CCD0900AC5A0FB887DCB2340EEA509200096E6C2D10811D06E7F1DE7D5495FA5B85528E4E586CF31E552EAAF769933E7DF938FFFF9E7E59FFF9FFF4E7EF5FFFEB87CFCCF3E27EF5EBE566D332AD6DEA56B3745C54D290DE867647C6448F4';
wwv_flow_imp.g_varchar2_table(115) := '33534A79CA40204C041000618A16B62E9B805ECD8D8FDC96E576FB2F6AA820323236B9E85058DF9C3E7F59FED51FFEA91C7EE3B80C0D8FC86D236C0E1F7B4B7EEF137F2EEF5CBC1A56B716D97DEDE650493D00F395E8676574E8267302E68184FE1907DC';
wwv_flow_imp.g_varchar2_table(116) := '082000DCC8703CF404F42A4EBBFDF5AA6E25CE14A420378786250A5B023FFDFC2B9233E3DDF7F2989E9E95175F3F2AB97CF8E73A5CBB797BC57EE8EA008603EEFD94F03E6A041000518B28FE1409E8C95FAFE2FC9CFC753BE0645D5DB1DC92BF4C0FC0D5';
wwv_flow_imp.g_varchar2_table(117) := 'EBB764D663639925CB06E8A05ED99EBF7CC5D5A26BD76FCAE8F8946B7A58126EDEB62F016C6A6A1071C4F3473F3B63A6F7483F4B9E99C910580218E64E0001E0CE86949012B8D3ED3F247A15E7E5425353933CF6C84ED9B279A33809F7B3C2C9B3E7243D';
wwv_flow_imp.g_varchar2_table(118) := '37E7555DA0D3F5EABE60B9C2BF6A0440D87DD41500C323EE3B376A8CB76ED92C7B76EE94969666CF7815F20556077852224358092000C21A39EC5E92805EADDDE9F6F79EB5DFD8D0207B77EF90550303B27EF5A0B4594E08E9D9B45CBB35BC649B613958';
wwv_flow_imp.g_varchar2_table(119) := '303D19B6BB1F66B3B995CD950800887397AE9AB1FBB4AB25CDCDCD3238D0271BD6AE923D3BB64943A3E90D70CD7D27417B4E2646879918780747C87E63AE8D0002C04687B45011D0A57EBA965BBB6EBD0C6F3027FF0F3DB657FA7ABAC43117FE4DE644D0';
wwv_flow_imp.g_varchar2_table(120) := 'DEDEE65AAC60CE9E57AEDF764D27211804DE3E7B41E62C3D35ED6D6D525F5F6F62EE485F6F8F3C653E03A954CAD3F85C365BEC09C8CCB98B0BCF4AC8008180114000042C2098531A013DF94F98AB34BD5AF3AAA1B9B9499E7CEC11E9EAB87BC24F98EEFF';
wwv_flow_imp.g_varchar2_table(121) := 'EECE2E6BD10BEF5D15ED62B66622B1A6044E9FBB282AD6DC8CE8EAEC289EFCE7D33B8CE8FBD0BE3DD2623E13F3C7DC9EF5B3353E32647A18B881901BA3A01DC71E3B0104809D0FA92120A0576577D6F97B77FB373535CA637B774B6747FB7D9E7576DE7F';
wwv_flow_imp.g_varchar2_table(122) := '6C61A6B7CFBE2B33E970CF0358E84FD45ECF9AD8DCB865EFA5E93427FC7BFDEE35BD407B76EF141D12BA37EDDEF7DA13A0AB03B2193E07F7B2E17DF8082000C217332C5E40E0CE84BFDBBEC6AE9B9A1B45AFF6BA9638F96B95AD4D4D62EB0E9E9E9A9691';
wwv_flow_imp.g_varchar2_table(123) := '31EFDB076B5D3CAA4FE0D2B55B929E75BF3A6F3557F9ADCD4B4FFCEBEBEE94271FDF2B3A34E465792E9B13BD93A40A4FAFBCA4D792006D7B1140007811223DB004F40B78626C44F40BD9CBC8A6C6467972DF234B5EF9CF97D5A580B6790039330E7CE9CA';
wwv_flow_imp.g_varchar2_table(124) := '8DF9EC3C07888076FB9F39FF9EE4F23957AB34B6F5F5EEE3FD3A1CF0E4A38F485BEBD2226161C5C5E100DD3638ED2E3816E6E73504403AC06700001000494441548248000110C4A8609327013DF9DF59E7EFDDEDDFAC57FEE68B5D4F00B68A751E405757';
wwv_flow_imp.g_varchar2_table(125) := 'A76B16FDD2BFF8DE3599B54C32732D4C424509144CEDA7CE5D10D117E6F552FF3B3B3B2499B47FE5759A61A047CC70800E152D55C7C263B94C5674E8299B59DE8D8716D6C1EBCA11A0666F02F6BF06EFF2E48040D509DCE9F6F7B7CE5FD77A7F68DF5E73';
wwv_flow_imp.g_varchar2_table(126) := 'E57F77C29FCDE0BEEE2E49EAB200974C27CEBE2B53D3CC0477C153B3C3197332BEF49EFB56C68EE3485767A72FFBBA8D5078EAF17DD2D858EF995F45A10A519D84EA99990C100818010440C002823976027AE53F31366CBAFDBDAFFCF52A4E67FB77B4B7';
wwv_flow_imp.g_varchar2_table(127) := 'DA2B5D90AAF303EAEADD77051C1D1D95B1C9F0EF96B7C0E548BCBC393C2AD3D3EE71A94BA5ACFB3CDC0BA1ADB5453E64868C5ACDF3BD69F7BED75B09EB0A14FD6CDE9BC6FB5A11A05D3F0410007E2891271004F40BD6EF3A7FFDE27EF2B1BDD2DAD2B22C';
wwv_flow_imp.g_varchar2_table(128) := 'DB53A93A69769928A615E93EFAD76E0EE94B1E0121303FFE9F35BD006E26B59A71FD9411016EE94B1DD72583BA51544B73D352C98B8EE9FC10ED096038601116DE049C000220E001C2BC3B0472D98C4C8C8DF89AEDDFDAD6525CEAD7DEE6FFCAFF4E2B77';
wwv_flow_imp.g_varchar2_table(129) := '7E2FB544F04E8AF96DC6982FBC179D5BE71A8F42FFBF60627252C7FF2D9EF476772F5AFF6FC9BA284987031EDFB7477405C9A28425DEE8B6C1E3A343A6778A39014BE0A9EA211AF3470001E08F13B96A49C07CC38F8F0E4BD6C7E4BBE6A62679F2B17DD2';
wwv_flow_imp.g_varchar2_table(130) := '51E2C95FDDECECE81071C4F5E7C2E5AB2C0774A553FD844C362BEF5E78CFB561C771A4C78CEB9B27D73CB6848EF63679C20C07B4F9F84CE96774727CD4BA1991AD2DD220504D0208806AD2A6ADE51378FFE49F497B4FBCD32FE8A71EDF2B2D4D8DCB6F67';
wwv_flow_imp.g_varchar2_table(131) := '41091DFFB575175FB8FC9EDC1C1E5B508297B524F0DEF5DB323EE1BE3F43AAAE4E746EC74A6C5411B06FF70ED1CF98573DE9991999303D014605786525BD2204A8D42F0104805F52E4AB0981A9897199B54CEE9A37AA4DBBFDF7EC92561F93B6E6CBB83D';
wwv_flow_imp.g_varchar2_table(132) := 'B734375B4F1899F49CBCFDCE45B7E21CAF22011DFF3F74FC94E42C4BF19ACD187EAADE7DFDBF5F733B3BDAE5515D2268EAF32A333B3D2D33D3935ED94887404D09246ADA3A8D43C0426076664AA626BCAFB47592D6773EF1B8B42F63B6BFA559D12BC6EE';
wwv_flow_imp.g_varchar2_table(133) := 'CE4E5B16397DEEBC8C8EF3056F855485C439D3FD7FF0D8DBE662BBE0DA5A5F6FAF388E654CC7B5E4FD091D1D6DC51B08B5347BF732E99C95F4CCF4FD9570A4A204A8DC3F0104807F56E4AC2281E2A4BF9161CF165B5A74CC7FAFD87678F3ACE49E0C7AAE';
wwv_flow_imp.g_varchar2_table(134) := '5835D077CFD1C56FCF5FBC2C378646171FE45DD5095CBE7A4B8687DD3F27C9BAA4F4F7F596D52E1D22DAF7C86EEF1B08194D32393E22BA4CB0AC06501904CA4400015026905453460266DC7F7A72C27A55A7ADD5992FF75D0F3F5C966E7FAD6FE1A3BDB5';
wwv_flow_imp.g_varchar2_table(135) := 'D55AEFDCDC9C9C387B6161115E579940DE7C4E8E9C386B3DC1EA157B97B96A2FB769DD9D1DB26BFB439248D8BF4273D99C684F80F93097DB04EA5B9200079743C0FEE95D4E4DE485409908CCA5677D8DFBEFD9B54306FA7BCAD4EAE26A9C84236B06572D';
wwv_flow_imp.g_varchar2_table(136) := '3EB8E09D2EF93A7DEE828C300CB0804A755FEAECFFA3274E591B1DECEBF7DCFED75A812571A0BF4FF6EC7CD892E34E920E0364B87BE01D18FC0E148144A0ACC1180818029366DC5F27779997AEFF1F7A708BAC5935E09A5E8E84358303D693C7051D06B8';
wwv_flow_imp.g_varchar2_table(137) := 'CD304039589752C7A5AB37E5D6ED21D7A27A75DEDF57198138DFE8BA35AB65D3C6F5F36F5D9FA727C74D2780191370CD4142390850C7F208200096C78BDC1526303B33E5B9DE7F60A05FB66ED9243A565F4973DA5A5BA4C53CDCDA48A7D3AC06708353E1';
wwv_flow_imp.g_varchar2_table(138) := 'E3F97C418EBC75D6FA59D11B3BB5B63457D412FD0CEE78E841F19A33929E999159F3D9AEA831540E81651240002C1318D92B47A090CFCBD4B8FD8ABAA9A941766EDB2A09D3455F394BEED6BC7A95FB3080E63AFBEE45191E735F83AE7978949F8076FFBF';
wwv_flow_imp.g_varchar2_table(139) := '79F28CB5E275AB5799CF49E5BFE2F40E83BB776C93BA64D26ACFD4F818BD0056422B4DA4FC720954FEAF63B916913FB60474DDB44E9AB201D8B26183B4B678EFCD6EAB6339697DBDDDD250EF7E57B84B57AEC8D59BEEB3D097D31679FD13B874ED96DCB8';
wwv_flow_imp.g_varchar2_table(140) := '79CBB5804E101D28F3EC7FD7C64C425363A33CB065B379E5FE5F5703CCB237803B2052AA4E00015075E434B81401BD89CAF4A4FD4ABAB9B959D6AD5DBD54F18A1DEB6C6B93AEEE2ED7FAA7A7A6E5D8A9775CD349283F01EDFE7FE3C419C965DDEF08D9D9';
wwv_flow_imp.g_varchar2_table(141) := 'D9218D0D0DE56FDC52E3968DEBA4A1C15D2C6AD1A98971C9E5DCEDD63C3C4A2340A9E51340002C9F19252A4040C747F50AC956F58E6D0F9475BDBFADADF9341D6A18E8775F47AE93152F5EBECAA640F3C0AAF03C97C9C891B74E59BBD30707FA45CAB3F7';
wwv_flow_imp.g_varchar2_table(142) := '8FF8FDD15E87877CF5024CF9AD927C10A82801044045F152B95F02E959FB8E697A4557FC52F75B6119F30DF4D8EF24F7DED56BF2DE8DDB656C91AA6C048ADDFF376EBA66D179227D7D7DAEE9954C58B36650BA2D3D46DA76263DAB4F3CCA4A80CA4A2180';
wwv_flow_imp.g_varchar2_table(143) := '0028851A65CA4A40AFFC7319F76E51C771E481CD1BC571AA7C49F7BE978D8D0DD26344C0FB6FEF7B9A9E9E96D78F9D945C3E7F5F5A900E246AC4AF9C0CB2B95C9175DEC2BAB7A747DA7C6CD55B4EBBE6EBAA4FD5C9A6F56BE7DF2EF99C333ED8862F962C';
wwv_flow_imp.g_varchar2_table(144) := 'C4410854800002A00250A97279043219FB9DFEDA5B5BA4CF72025E5E6BCBCFED388EAC375776AE250B22A7CEBC23D7023E195077CE73F5212409A3E353F2F2EB47ADD60E5478EDBFB5719338D0DB230D96F9072A783373F6CFBCA986FFCB2040D6D20820';
wwv_flow_imp.g_varchar2_table(145) := '004AE346A972112814642E6DFF32EC315DAA7A6555AE264BA967557FAFF952779FE075F3D6901C7D9BC980A5B05D4E99D7DF3C695D4F5F6F4EBC5D9DEE933697D356A979EB4C2F405F7F9F6B719D3732979E714D270102D5228000A81669DA5992402E9F';
wwv_flow_imp.g_varchar2_table(146) := '13AFABA1EEAECE25CB56F3602A95121522B6368F1C3F2913537CB1DB18AD246D7A362DFB0F1D13313D2E6EF5E83C91A64677A1E656AE9CC71DC7914123181DC771ADB6F89937E2D7350309CB2040D6520920004A2547B9B210D0EED0AC659F74BD9AEAE8';
wwv_flow_imp.g_varchar2_table(147) := '682F4B5B2BAD64EDEA41EBC63257AE5D93C327EC9BD3ACD48638973F7EFA825CB97ADD8A60C3DAC19ACD155968588F11ADBA41D0C2630B5FEB3C80280CC92CF489D7E1238000085FCC2265714ED7445BAEE8BACCC9DF369E5A4D18BD6628A2A7DBBD3762';
wwv_flow_imp.g_varchar2_table(148) := '2E3D27AF1F7D5B32D95C35CD8A455B33E6EAFFA58347C536F9AFABAB5DBA3A3A02C1A3A13E252DB66D88CD673EAF9F7DE167A504285F3A010440E9EC28590602BAFDAFAD9A9EAE2EA94B06E3639A3263BB1B3C66789FBF78494E9EBB647389B412089CB9';
wwv_flow_imp.g_varchar2_table(149) := '70454E9E3EEB5AD2711CD9B86E9D887BAFBB54FBA7ADA5D5DAA44DCC580B920881321108C6376B999CA19AF011C8E7DC97CE398E23ED6DADE238C1F9565FD5D72BB6AD81676666E4D5C3C7AD9BD4842F4AB5B5383D979103C7DE969CA567A5ABAB436CB7';
wwv_flow_imp.g_varchar2_table(150) := '6FAE85075E3722F212BFB5B0397C6D62F14A0824565298B2105829817CDEDE5D9EAAAB5B6913652D9F4C26E581073659EB3C79F69CBC73E99A350F89FE095CB93124078F1EB716D8B8768D2403D253346F68B2CE7E7320AFCFFE7C3D3C43A05204100095';
wwv_flow_imp.g_varchar2_table(151) := '224BBDBE08D8BA411DC791BA54D2573DD5CCB461ED6AD1FB12B8B539363A26BA5CCD2D9DE3CB2370E4C469EB6D7F75ACBDDFF4CC2CAFD6CAE7F612AFB99C5DFC56DEC2F0B780072B23800058193F4AAF9080AE89B65551970C560F80DAAA5FEC6B57AFD2';
wwv_flow_imp.g_varchar2_table(152) := '97AE8FE327CFCAF5DB23AEE924F823706368540EBEF196754865F37AEF9BF0F86BADBCB9EA53296B85790480950F8995278000A83C635AB01028142C73004C399D78679E02F75F054053A3FBDDE66EDEBC2587DF6249E04A0377ECD4BB72E386FB6D7FF5';
wwv_flow_imp.g_varchar2_table(153) := 'F3B16EDD9A95365391F22923001A1B1B5DEBD6210044802B1E1F096459290104C04A0952BE7402BA118A3E5C6A30230012D4FDEBDB5A5B64D386752E968BE817FB6B478E8B4E6073CD448295C0EDD17179EDC89BD63C6B570F4ACA63ACDD5A41051313C9';
wwv_flow_imp.g_varchar2_table(154) := 'A43436D4BBB650309F7DDB10986B41122050260208803281A49AE51328781449249222AA0224983F1BCC95A7E3B8AF50B872F5AA7CFBC0B1601A1F02AB8E9E7847CE5FB8E86A696343836CF45896E95AB80A097575759248BA7FC516F27933B4E1DE0356';
wwv_flow_imp.g_varchar2_table(155) := '051343DD04C6AF9C80FBA773E575530304224DA0BEBE5ED6AE59EDEAA32E717CE1C011B93532E69A8784A509E8FC896FBDFABA14F2EE3271D5AABEE232D1A56BA8FDD12673F5EF2E0F45726C0454FB20C5DC020440CC3F00B8BF32020F6C5C278984FB9F';
wwv_flow_imp.g_varchar2_table(156) := 'D1B5ABD7E45BAFBDB1B24662587AFFD1B7E5DAB51B56CFD70E0E5AD36B9DA89F0BC77197003A04A08F5ADB19CEF6B1BA1C04DCBFB9CA513B754020E204DADBDAA4BBBBDBD54BFD827FE5C061B97CFDB66B1E121613B870E586BC74E09028BBC52977DFAD';
wwv_flow_imp.g_varchar2_table(157) := '5EBD4ABA3ADBEF1EE0150420B06C0208806523A3000416103017789B4C2FC08223F7BD1C1B1F97AFBF7CF0BEE31CB89FC05C262B2FBE7E4C8687EC4B28376F586FED79B9BF668E448900BE94870002A03C1CA925C604067ABA65A0BFD79D8019C67EEDD0';
wwv_flow_imp.g_varchar2_table(158) := '1B72F6E255F73CA414099CBB74555E7DFD48F1B5DBAFEEEE2EE9EEEC704BE6380420E0930002C02728B241C08D403299902D9B368AE398EE00974C73E9B43CFDAD575D5239AC0466D273F2CD570FCBECECACBE5DF2A19B303DBCF501C37AC9640EC68200';
wwv_flow_imp.g_varchar2_table(159) := '4E968B0002A05C24A927D6047ABB3B65DD9A412B8313A7CEC81B27CF59F3C43951EFA278F4F8DB5604BAE94F6F57A7350F891080803F0208007F9CC805012B01C77164DB835BA4A1C17DE3978CB9C27DFAF957245F306302D6DAE2973831352D4F7FE365';
wwv_flow_imp.g_varchar2_table(160) := 'C96632AECE371AB69B74DDBF7B478B6B5912A243004FCA470001503E96D41473024D4D8DB269D3062B8577DE3D2FAF1EB15FE55A2B8868E29BA7CFCBBB17DD37FD51B71F3202ABB5A5595FF2800004CA40000150068854018179029BD7AD95F6F6B6F9B7';
wwv_flow_imp.g_varchar2_table(161) := 'F73DEBD2B6AF7CFD05999D9BBB2F2DAE0774CBDF67BEF5AAD836FDE9EC6C970D866D5C19E1F73C019ECB490001504E9AD4157B02A9549D6CDFF6A08823AE3F376EDC946FEE678BE07940AFE9A63F57AFCDBFBDEF59B7D3DDB6F54131A32CF7A571000210';
wwv_flow_imp.g_varchar2_table(162) := '289D0002A074769484C09204FA7B7A64DDDA354BA6CD1F7CFAF917E4D6305B04EBA63FCF7DFB15B1DD1467F5E0A0E852CB79763CC797009E97970002A0BC3CA90D02C52BD587B66C12BD7275C3313531297FF6F96724CE13026766D3F2D9A7BF29E3E313';
wwv_flow_imp.g_varchar2_table(163) := '6E98447B5494A5587A545C0B9300010858092000AC7848844069045A9A9B64D3C68DD6C2274E9E8EF57D029EDF7F54DE3E7DC6CA68EB035BA4B5A5C99A87C4B810C0CF72134000949B28F541E07D020F6E5C276D6DADEFBF5BE2A920F2F9679E972B37E2';
wwv_flow_imp.g_varchar2_table(164) := '779F00DD15F1EB2FD827FE35B7B6C886B5EE775B5C822887200081651040002C03165921B01C02BA27C0836628C0D67D3D3D39297FF395E72593CD2DA7EA50E74DCF65E4335FFD868C8D8DBBFAE1388E6C7FF081E210806B261262450067CB4F0001507E';
wwv_flow_imp.g_varchar2_table(165) := 'A6D408810F080CF6F7C9E0AA551FBC5FEAC58993A7E49BAF1D5D2A2992C7BEF6E2EBF2CEB9F356DF060757C9E0409F350F891080C0CA08200056C68FD2107F0DFF000010004944415410B012A8AB4BCA406F8F358FAE7FFFCC979E95F3EF5DB7E68B42E2';
wwv_flow_imp.g_varchar2_table(166) := 'E9F397E5F917F78BEE8760F347B7564E2498F9676314AF34BCAD0401044025A8522704161048FA3891E5B259F9F4579F17BD21CE82A2917AA99B1F7DEACB5F978989494FBF1CDBB8896769324000027E082000FC50220F044A20A057B927CF9C93236F9E';
wwv_flow_imp.g_varchar2_table(167) := 'F055FAF49977E48503C73CAF8E7D5516C04C5F797EBF5CBCF49E2FCBDE3C71524E1A1EDA3BE2AB0099224D00E72A4300015019AED41A7302B95C4E8E9D382567CD58B70A013F3834DFE79FFEBABC1BC1A1803317AE98AEFF57C5B6E1CF4246CAE2ECB90B';
wwv_flow_imp.g_varchar2_table(168) := 'F2D6A9D392C9641726F11A021028130104409940520D04E609E809EBF523C78A57BB7A229B3FEEE7393337279F7FFA9B323533EB277B28F2CCA6E7E44F3FF315999D4D2FCB5E65F7EE85CB72F8D87199335C965598CC1122802B95228000A81459EA8D25';
wwv_flow_imp.g_varchar2_table(169) := '81B1B1097969FF01B9796BA864FFDF3E7D56BEF1F22189C22E81EAC3E79F7D41AE5D2B7D82E38D9BB7E5D5D70FCBF8B8F7DC8192A1531002312480008861D071B932044646C7E4C091376462727AC50D7CF1D9E7E5D0F1D32BAEA7D615BC74F0B87CEBE5';
wwv_flow_imp.g_varchar2_table(170) := 'D7566CC69839F9BF76F888DC1A1A59715D54102E02585B39020880CAB1A5E61811B872F59ABCF2DA21992953D7BD4E7EFBCBCF7E454E9FF737692E88A8DFBD7C5D3EF5A567245BA64D8E6666D272E0D011B97AFD4610DDC52608848E0002207421C3E020';
wwv_flow_imp.g_varchar2_table(171) := '11D0716A9DAC76E4CDB72597CFFB32ADA9A5555ADA3BA4A1A9C99A7F62724AFEFA0BCFC88D105EF58E9B5E903FFECBCFCBCCB47D2E43229128B2686C6EB6B2984FCCE5F272F0E89B72E6DC79C9E70BF387798E2C011CAB2401044025E95277A409E895ED';
wwv_flow_imp.g_varchar2_table(172) := '5B27CF1497ABE5FD9CFC1D91E6B67669EBEC9696B60E69EDE8123D01DA205DBC7C55BE60C6D0273D4EA4B63AAA9DA6EBFD3FF11FBF20B76EDDB2369D4826A5B377A0C8A2ADB3A7F86C2D309F68CEFB274FBF233A574263307F986708406079041000CBE3';
wwv_flow_imp.g_varchar2_table(173) := '456E081409E88CF6236FBE25EF5EB8E46BDDBEE338D2DED523ADED9DC5F2FA2B99AC2B8A01C731CA400FB83C5E3BFC863CF7E2EB92CD05FF7E01DA0BF2B7CFBE286F9F3AEBE2CDDDC36D9D5D52974A150F388E53EC09E8E8EE15C7B1F3281630BFCE9DBF';
wwv_flow_imp.g_varchar2_table(174) := '28878FBDC93241C322AAFFF1ABB2041295AD9EDA21103D025353D3B2FFF051B976FDA62FE7927549E9E8E993C6A696FBF23734354B536BDB7DC7171D3057BC5F7EEE9B72F8AD338B0E07ED8D0E87EC3F7A42BEFEC22B9EA6351B9F1B1A9BEFCBA73C9623';
wwv_flow_imp.g_varchar2_table(175) := '02AEDFB82DAF1E3CCC0A81FB48720002DE041000DE8CC801810F08DC1E1E9117F61F90F1B1890F8ED95E245375D2D9D32FF50D8DAED95ACD70407DA37B7AB1A011017FF5F9A7E5F4BB978B6F83F8EB9D4B57E52F3EFB65D1098C36FBEAEAEB17F584C83D';
wwv_flow_imp.g_varchar2_table(176) := '3FF58D4DD2DDBF4A927575E2E76774745C0E1E3DC60A013FB0429507632B4D00015069C2D41F190257AFDD90FD078F4866CEDFCE74F5E6A4DEDDAB27B23BDDDCAE204C9777BB1903F73AE1E91EFA7FF1B9AFCAF55BC15B0A373631257FF4E79F91B974C6';
wwv_flow_imp.g_varchar2_table(177) := 'D54D4DD0390F6D1D5D62FAF9C5F693AC4B49676FBFE744C9F93A264DAFCCC1C36FC8B51BFE7A65E6CBF10C8138134000C439FAF8EE8B40C15C7D9F3977410EBD715CF2397F33FD75867F67779F38097F7F628964B23806EE38F6F1EF2B46847CE6E96FC8';
wwv_flow_imp.g_varchar2_table(178) := 'C4D48C2FDBAB916966362D7FF2D75F94919131CFE6741264AABEC1339F66D03912ED4618F95D2190C966E5E09137E5DC854B5A9C47C809607EE509F8FB76AABC1DB400814012D059E66F9F3C25274F9F151DE3F663A44EF4EB30277FAFABDC7BEBD23902';
wwv_flow_imp.g_varchar2_table(179) := '2D6638E0DEE3F7BE3F72EC843CF3ADFD3217803DF2D5862F3EF792AF497FBAFCB1B9B5FD5E77ACEF5540B577F54A6B47A7885D1B89FE688C4E9C3C237A33215F2B33B4100F08C494000220A681C76D6F02737319397AFC84BC73C1DFB87BB17BBBB3ABB8';
wwv_flow_imp.g_varchar2_table(180) := 'D4CFBBF6A573E884401D3A583AF5EED1AF7DF34579E6DBFB256D6CBC7BD4FECA71CC1954BB33ACD94C1E6BFADD44DDE3FF6BDF7E4D9EF331E92FD5D020C5AEFFBBC597F54A8543871102CAD8ABA08A80F317DF33B17B5B3219FB9084575DA4D78A00ED56';
wwv_flow_imp.g_varchar2_table(181) := '830002A01A9469237404744CF9E5038744C7FDFD18AF27265DE6D7D4D2E627BB6B1EC77144AF7813C9A46B9E62821996F8E233CFCB273FF355B931342ABAE77EF1B8E597A95AB447C3358B539064D2FB2B219F2FC8A819F3FFFF3FFD15F9C233DF10AF49';
wwv_flow_imp.g_varchar2_table(182) := '7FC9BA3A69EFEC165103A4F41F5D21D0DEDD2B5A9F9F5ADEBB724D5E79FD884C4D0767B8C48FDDE48140B50878FFB557CB12DA81404008E88D7C74CB599D74E7C724BDBAEDEA5B25F58D4D7EB27BE6492412A262C2711CCFBC070E1F93DFFA37FFAF7CC9';
wwv_flow_imp.g_varchar2_table(183) := '74C3EBBD032E5FBB29E39353E6043DB9E8A193F4B4B69959F793613E5790ACB9629E9E995D547674625286CCF8FE852BD7E5F56327E5B34678FCFAEFFC911C3A7ADCD33E318DB699937FB22EE59DD7470E5D4DD1DD3F28A9FA7A1FB945C6C6C6E5D5D70F';
wwv_flow_imp.g_varchar2_table(184) := 'C9F0C8A8AFFC640A0601ACA80E0104407538D34A180898ABEAEB376ECAD137DF92499F93EC74829A9EAC93E62AB79C2EEA89AED50C27F8A97372725ABEF4EC37E5DF7FF26FE4D7CC89F9977EED77E5977FE3F7173DFEE7DFF83DF9B9FFE5B7448C8F6E75';
wwv_flow_imp.g_varchar2_table(185) := 'EA24BA5FFBDD3F96FFE95FFCF6A2B25AD73FFB3FFE407EF3F73E217FF4679F96AF3DFF725164B8D5B3F0786B5BA77509E4C2BC7E5F3B8E23BAB452275AFA29333D3D2BAF1D3C7A678580C57F3F7591070251228000885234F1A57402E6C4F0CEF90BA257';
wwv_flow_imp.g_varchar2_table(186) := 'D43AB6EDA7A2A6965669EFEC31DDE6757EB22F3B4F5373ABEF6570F756AEE3E0F73EEECD637BBF92B2F3F56A97BDCEFA9F7F5FCE679D1CA8132D35067EEA5571A32B04DED1150226D67ECA90A7560468B75A041000D5224D3B812590CFE5E4E85B6FCB09';
wwv_flow_imp.g_varchar2_table(187) := '1FDBD7169D30DDDAEDDD3DC56D7CC55C8D168F55E8579B11187EAF742B644249D5D63736AE68D29FDF46DBCCF0424B7B87AFEC2A6ADE3E7546DE3CF1B6EFE59CBE2A261304424A000110D2C061767908E898F7E1636FC9A5CB577C55E8388EE86C745DB2';
wwv_flow_imp.g_varchar2_table(188) := 'E7ABC00A33E97C80D6F62ED113EA0AABAA5AF1547D7D511C259249A9C68F2E9DD4879FB654049CBF7445DE30826F2EC30A013FCCAA9D87F6AA470001503DD6B4143002BAA7FF8BAF1D92AB3EF7F47712CEFBBBD33557D5139D5FA0DDDD61E809D039113A';
wwv_flow_imp.g_varchar2_table(189) := '3E9F4CD6559591F60274F50D88DE77C14FC397AF5C93570F1C969999B49FECE48140240920002219569CF222707B68B8B8ADAFDF99FEBAA77F57EF80A4EA1BBCAAAE48BAE338A2CB0375431C15221569640595DEE9A9E83457FE3DA2E3F32BA8AAE4A21A';
wwv_flow_imp.g_varchar2_table(190) := '9B8EEE7EDFBD2563E313F2E2FE033232EABD8361C94651709904C85E4D0208806AD2A6AD4010B871E3961C7AE34DDFEBC3EB1B9B44F7F4AF4BD54B2D7F1CC791E28638DD7DA237D4A9A52D0BDB4E3534487B77AFE8843FC771A4963F75A994B477F6F816';
wwv_flow_imp.g_varchar2_table(191) := '01B3B36979EDD051B97EEB762DCDA66D08D48440A226ADD228046A4440F7893F70E498A43D6E5A336F9E9ED43ACCC9AD5657B5F3762C7CD62582DD7DAB44D7C3B775758BCE84D793B05E854B25CFBFA6EE4432593CB96A9BDA76CFC0A068CF88DA2401F9';
wwv_flow_imp.g_varchar2_table(192) := '492493A2F761D0D8F93149777C3C70F0A89CBF78593C374AF45321794A2640C1EA124000549737ADD588402E979737DF3E2DBA4FBC4E04F332C3719CE2CD795ADB3AC471CC99CFAB400DD2F56A57970AB67674152726769A210A3D1977F6F449474FEF07';
wwv_flow_imp.g_varchar2_table(193) := '8FCEDE7ED1637AD2160F57348F0A0B2DB3A80E53A78EEDEB43AFB0B54D6D3B59A60D7ECA8ECFC44C63D7A67B2978F83CDFF69B274EC9C933EF4836EBEF6E8FF3E578864058092000C21A39ECF64D203D372747DE3C2EE72F5C325778DE8BC0758CBD4D97';
wwv_flow_imp.g_varchar2_table(194) := '979993BF981389EF866A94D1711C492493A28240C7C175C8A2A1B159E61F7A755E6F8631F48A3869D9B0C8711CD1D9F45A8F966958588729AFC7342D914C1A2C8E04FEC7F8D3D4D226BA5193E3F8B3F7ECB9F372FCE469C904E0464B81E75B7603A9B0DA';
wwv_flow_imp.g_varchar2_table(195) := '041000D5264E7B5525303D3D2DAF1F7A43AE5EBBE9AB5D3D41EA557463738BAFFC61CA947012A20F9BCDF97CDE961CCA345DB2B99C1502972E5F95D70E1F91D9D9D950FA8BD110F04B0001E09714F9C245C05CE80F0D8FCA8BFB0FC9B0CF59DEF50D0DA2';
wwv_flow_imp.g_varchar2_table(196) := '5DDCB59EEC5731D07A15AC0F4B038542F40480BAAB31BD13DB94BEF57C0C0F8F156F2474F3F690675E32948700B5549F0002A0FACC69B1C204F42AF6E2E5F7E4C0A1A3924EFB5BE75D6FBAB83BCD18BAF60054D83CAAAF1181645DAA38613155EF6F35C7';
wwv_flow_imp.g_varchar2_table(197) := 'E4E4941C3E7A5CDE397F919D036B14339AAD2C01044065F952FB4A08140AE2987F7EAB2898FC2323A3F2CA8143F2C65B2745F77FF753B6B9B5CD5CF9F7F9C94A9E9013701209E9E8E917157C7E5CD1DD0275E2E8AB878E887EB6F433E6A79CE62998DE94';
wwv_flow_imp.g_varchar2_table(198) := '82F94CEA6B1E5E0448AF050104402DA8D3A62F02599FE3D1FA253B36362EBAA5EF8BFB0FCAF088FF8D5D5A3B3AA5B5A3CB973D648A06015D2EA9AB2274F740C7717C39353434521C123866846571F3A88277B1B94C5674F589774E7240A036041000B5E1';
wwv_flow_imp.g_varchar2_table(199) := '4EAB3E08E4CD15D40D33063B393D2B53E63139932E3E8F4D4C8A8ECD5EB87459DE3E795A0E1E79A3B8ABDF95ABD77DD47A274B22992C5EF5EBC63A778EF03B6E045ADA3AE4CE1E0FFE44402E97938B97AF143F6BAF1D3A2C274F9D29DE43E2C6AD21199B';
wwv_flow_imp.g_varchar2_table(200) := '9892E9F73F9FBABDB0AE22B87AE3A6F9BCCEC40D6B49FE52A836041000B5E14EAB7E0898ABACC3C78ECBCBFB5F97970F1C94575E7B5D5E7CEDA0BC64DEBF76F0A81C7BEB949C3D7F49AEDDB82DE939FF3776D15DF4F48BDF6F37B01F53C9134E02FA1958';
wwv_flow_imp.g_varchar2_table(201) := 'CEE440F57266362D376E0DCB99772FCAD1E36F17E79ABCB4FF80BC681EFA397DD17C4EBFF1D2AB469C9E910C371C52643C024A000110D0C060D61D02857CA138916F766656F431373B2BB96CCED77AFE3B352CFE9DAAAF2F5EF5A5EA1B1627F02EB604F4';
wwv_flow_imp.g_varchar2_table(202) := 'B3A082508561291074084A3F9369230CF433AA8F39F35A8F97525FFCCAE071AD0820006A459E76AB4AC0719CE2CE7EC599FEC9BAAAB64D63C12730BF4240374B721C27F806632104CA40000150068854511A01FD9A35BDFCA5155E4629BD935F474F5F71';
wwv_flow_imp.g_varchar2_table(203) := '973BC7D1569751384259BD3C771C471CC78990C7CB73C5711C696DEF2CEE1C98B4EC98B8BC5ADD73EBA64C8E135FDEF36478AE1D010440EDD8D372A50998EF56BDA2EBEE1B14DDC6B6D2CD05BE7E8F934D2299340280AF8486A666E9EA5B254DAD6D22E6';
wwv_flow_imp.g_varchar2_table(204) := '332415FA49A6529248242B543BD542C09B40C23B0B3920502102E6845457812BAD443259ECEEEF5BB5B67845E73815FC16AF109A4A559B48B8FFC9EB6E7949C3AE526D87A95EE5D4D6D1253D03AB8B775BD4F7E5B63F6986A212C9B80B807253A5BEE510';
wwv_flow_imp.g_varchar2_table(205) := '70FF36584E2DE485408904F46ACB71CA7082365524537532BFA94F4B5B87E8A62F259A15D962CA7B29E71CC729B213F3BC547A5C8FE949BAADB35B7408A9A9A555124973C276CA4343EF37E13865AAAC3C26514BCC0820006216F0A0B9DBD0D82CEDDD3D';
wwv_flow_imp.g_varchar2_table(206) := 'D2D8DC2CC57157FD3EF4783809C7E44D9A6EFD86E2D5595B57B7F4F40F9AC76AD14D7DF44A56F8599280DE184767BC3736B748AABEDE70AC1315057A8283DB92C88A0753F54119BAEB00000867494441540DA242A0D7F408E867ADADB3ABF8D94B353418';
wwv_flow_imp.g_varchar2_table(207) := '8649A39B1C11F3DFF6701CC7E4BDC35B372262584A44F8A9290104404DF1D3B812288A80AE5ED1EED6FED5EBC5EBD137B8CEE45D233AA35FBF949B9A5BCD176B4AABE2E183809EF0DBBB7A8AE3DCCA5C050127231FE0344BF1249E3227FFB6A220D03B47';
wwv_flow_imp.g_varchar2_table(208) := 'F60CAC91BED5EBBC3FB7264F8F111045DE8D4D5A1B0F08D4940002A0A6F8691C021080405C09E077AD0920006A1D01DA87000420000108D4800002A006D0691202108040DC09E07FED0920006A1F032C80000420000108549D0002A0EAC8691002108040';
wwv_flow_imp.g_varchar2_table(209) := 'DC09E07F100820008210056C8000042000010854990002A0CAC0690E02108040DC09E07F30082000821107AC8000042000010854950002A0AAB8690C02108040DC09E07F50082000821209EC8000042000010854910002A08AB0690A02108040DC09E07F';
wwv_flow_imp.g_varchar2_table(210) := '7008200082130B2C81000420000108548D0002A06AA8690802108040DC09E07F9008200082140D6C8100042000010854890002A04AA0690602108040DC09E07FB008200082150FAC8100042000010854850002A02A98690402108040DC09E07FD0082000';
wwv_flow_imp.g_varchar2_table(211) := '821611EC8100042000010854810002A00A90690202108040DC09E07FF00820008217132C82000420000108549C0002A0E288690002108040DC09E07F100920008218156C8200042000010854980002A0C280A91E02108040DC09E07F30092000821917AC';
wwv_flow_imp.g_varchar2_table(212) := '8200042000010854940002A0A278A91C02108040DC09E07F50092000821A19EC8200042000010854900002A08270A91A02108040DC09E07F70092000821B1B2C83000420000108548C0002A06268A91802108040DC09E07F90092000821C1D6C83000420';
wwv_flow_imp.g_varchar2_table(213) := '00010854880002A04260A91602108040DC09E07FB0092000821D1FAC8300042000010854840002A02258A91402108040DC09E07FD0092000821E21EC8300042000010854800002A00250A91202108040DC09E07FF0092000821F232C8400042000010894';
wwv_flow_imp.g_varchar2_table(214) := '9D0002A0EC48A91002108040DC09E07F18082000C210256C8400042000010894990002A0CC40A90E02108040DC09E07F38082000C21127AC8400042000010894950002A0AC38A90C02108040DC09E07F58082000C21229EC8400042000010894910002A0';
wwv_flow_imp.g_varchar2_table(215) := '8C30A90A02108040DC09E07F78082000C2132B2C85000420000108948D0002A06C28A90802108040DC09E07F98082000C2142D6C8500042000010894890002A04C20A90602108040DC09E07FB8082000C2152FAC8500042000010894850002A02C18A904';
wwv_flow_imp.g_varchar2_table(216) := '02108040DC09E07FD8082000C21631EC8500042000010894810002A00C10A90202108040DC09E07FF8082000C217332C86000420000108AC98000260C508A90002108040DC09E07F18092000C218356C86000420000108AC900002608500290E01084020';
wwv_flow_imp.g_varchar2_table(217) := 'EE04F03F9C041000E18C1B564300021080000456440001B0227C1486000420107702F81F56020880B0460EBB210001084000022B20800058013C8A42000210883B01FC0F2F010440786387E510800004200081920920004A46474108400002712780FF61';
wwv_flow_imp.g_varchar2_table(218) := '2680000873F4B01D021080000420502201044089E0280601084020EE04F03FDC041000E18E1FD6430002108000044A22800028091B8520000108C49D00FE879D000220EC11C47E08400002108040090410002540A30804200081B813C0FFF0134000843F';
wwv_flow_imp.g_varchar2_table(219) := '86780001084000021058360104C0B291510002108040DC09E07F14082000A210457C800004200001082C9300026099C0C80E01084020EE04F03F1A041000D188235E4000021080000496450001B02C5C6486000420107702F81F15020880A844123F2000';
wwv_flow_imp.g_varchar2_table(220) := '0108400002CB20800058062CB242000210883B01FC8F0E0104407462892710800004200001DF041000BE51911102108040DC09E07F94082000A2144D7C81000420000108F8248000F0098A6C10800004E24E00FFA345000110AD78E20D042000010840C0';
wwv_flow_imp.g_varchar2_table(221) := '170104802F4C6482000420107702F81F35020880A845147F200001084000023E0820007C40220B04200081B813C0FFE8114000442FA67804010840000210F0248000F044440608400002712780FF51248000886254F109021080000420E0410001E00188';
wwv_flow_imp.g_varchar2_table(222) := '6408400002712780FFD124800088665CF10A02108000042060258000B0E2211102108040DC09E07F54092000A21A59FC82000420000108580820002C704882000420107702F81F5D020880E8C616CF20000108400002AE041000AE684880000420107702';
wwv_flow_imp.g_varchar2_table(223) := 'F81F65020880284717DF200001084000022E0410002E60380C01084020EE04F03FDA041000D18E2FDE410002108000049624800058120B0721000108C49D00FE479D000220EA11C63F084000021080C0120410004B40E11004200081B813C0FFE8134000';
wwv_flow_imp.g_varchar2_table(224) := '443FC67808010840000210B88F0002E03E241C80000420107702F81F070208803844191F21000108400002F7104000DC0384B710800004E24E00FFE3410001108F38E32504200001084060110104C0221CBC81000420107702F81F17020880B8441A3F21';
wwv_flow_imp.g_varchar2_table(225) := '0001084000020B08200016C0E02504200081B813C0FFF8104000C427D6780A010840000210F8800002E00314BC80000420107702F81F2702088038451B5F21000108400002EF134000BC0F822708400002712780FFF12280008857BCF116021080000420';
wwv_flow_imp.g_varchar2_table(226) := '502480002862E01704200081B813C0FFB8114000C42DE2F80B010840000210300410000602FF21000108C49D00FEC78F0002207E31C763084000021080802000F81040000210883D0100C4910002208E51C7670840000210883D010440EC3F0200800004';
wwv_flow_imp.g_varchar2_table(227) := 'E24E00FFE349000110CFB8E3350420000108C49C000220E61F00DC870004E24E00FFE34A000110D7C8E3370420000108C49A000220D6E1C779084020EE04F03FBE041000F18D3D9E4300021080408C092000621C7C5C870004E24E00FFE34C000110E7E8';
wwv_flow_imp.g_varchar2_table(228) := 'E33B0420000108C496000220B6A1C771084020EE04F03FDE04FE13000000FFFF0B5A2BF80000000649444154030067A31FA5A04B1E140000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(7612556841315958008)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7612558127052958010)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/es_admin
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7615312548459138201)
,p_name=>'ES_ADMIN'
,p_static_id=>'es-admin'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'RETURN :G_ROL = ''ADMIN'';')).to_clob
,p_error_message=>unistr('Esta secci\00F3n es solo para el administrador de Wheels Alpes.')
,p_version_scn=>'SH256:3eSKgc0WELsHAkQwSYlW-7LjL1NmGsy6oBMRMRzMpLA'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261025033057Z')
,p_updated_on=>wwv_flow_imp.dz('20261025033122Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/es_conductor	
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7615221478738131410)
,p_name=>'ES_CONDUCTOR	'
,p_static_id=>'es-conductor'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'RETURN :G_ROL = ''CONDUCTOR'';')).to_clob
,p_error_message=>unistr('Esta secci\00F3n es solo para conductores. Inicia sesi\00F3n con ese rol para verla.')
,p_version_scn=>'SH256:Cs-3vay_hcP3fzcTQiNHx9n7jhg2zMIxNxGwfY0KTR4'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261025032949Z')
,p_updated_on=>wwv_flow_imp.dz('20261025033132Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/es_pasajero
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(7615255180630133707)
,p_name=>'ES_PASAJERO'
,p_static_id=>'es-pasajero'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'RETURN :G_ROL = ''PASAJERO'';')).to_clob
,p_error_message=>unistr('Esta secci\00F3n es solo para pasajeros. Inicia sesi\00F3n con ese rol para verla.')
,p_version_scn=>'SH256:3e06kndDxLtgoW_oQx2mqs1E6W9NtzLzK8jT9CyvetA'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261025033012Z')
,p_updated_on=>wwv_flow_imp.dz('20261025033144Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_items/g_id_usuario
begin
wwv_flow_imp_shared.create_flow_item(
 p_id=>wwv_flow_imp.id(7609941795669354542)
,p_name=>'G_ID_USUARIO'
,p_protection_level=>'I'
,p_version_scn=>'SH256:qFsme8yAYyQQQl8x452Q3oYkwS-pFsrSaQEUdUZVgqM'
,p_created_on=>wwv_flow_imp.dz('20261025030307Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030307Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/logic/application_items/g_rol
begin
wwv_flow_imp_shared.create_flow_item(
 p_id=>wwv_flow_imp.id(7609923006102349960)
,p_name=>'G_ROL'
,p_protection_level=>'I'
,p_version_scn=>'SH256:cRlOCDGxXMZiLNdDnY1Grm5WbZb8w5B3mJjJshq24sU'
,p_created_on=>wwv_flow_imp.dz('20261025030221Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030221Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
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
 p_id=>wwv_flow_imp.id(7612566722523958054)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(7612566722523958054)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030056Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(7612567348059958056)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(7612566971580958055)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/lov_conductores
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(7611174321948546191)
,p_lov_name=>'LOV_CONDUCTORES'
,p_static_id=>'lov-conductores'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT u.nombre || '' '' || u.apellido d, u.documento_identidad r',
'  FROM usuario u',
'  JOIN conductor c ON c.documento_identidad = u.documento_identidad',
' ORDER BY 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:lxcQuHm3NMAky53ofQ6uszJiLNAm7ysXWpDRUV-dOog'
,p_created_on=>wwv_flow_imp.dz('20261025033504Z')
,p_updated_on=>wwv_flow_imp.dz('20261025033504Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/user_interface/lovs/lov_localidades	
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(7615361414597154625)
,p_lov_name=>'LOV_LOCALIDADES	'
,p_static_id=>'lov-localidades'
,p_lov_query=>'SELECT nombre d, id_localidad r FROM localidad ORDER BY 1'
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:FGJydS6OYavhZZ-VRbKzVYv7fsUBMl4leGQSaOKOE9M'
,p_created_on=>wwv_flow_imp.dz('20261025033341Z')
,p_updated_on=>wwv_flow_imp.dz('20261025033341Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/user_interface/lovs/lov_mis_vehiculos
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(7615380393852160474)
,p_lov_name=>'LOV_MIS_VEHICULOS'
,p_static_id=>'lov-mis-vehiculos'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT marca || '' '' || modelo || '' ('' || placa || '')'' d, placa r',
'  FROM vehiculo',
' WHERE documento_identidad_conductor = :G_ID_USUARIO'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_default_sort_column_name=>'D'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:pxeQwWqkC-m23Kam2cIgthCmOUihN1W4nZ-LLwidoJ8'
,p_created_on=>wwv_flow_imp.dz('20261025033440Z')
,p_updated_on=>wwv_flow_imp.dz('20261025033440Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(7612558482388958011)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(7612553292187957995)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025232405Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7816907683055359509)
,p_short_name=>'Buscar viajes'
,p_static_id=>'buscar-viajes'
,p_link=>'f?p=&APP_ID.:41:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>41
,p_created_on=>wwv_flow_imp.dz('20261025223037Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223037Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7796891712228510022)
,p_short_name=>'Demanda por localidad'
,p_static_id=>'demanda-por-localidad'
,p_link=>'f?p=&APP_ID.:50:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>50
,p_created_on=>wwv_flow_imp.dz('20261025211255Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211255Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7813456142373904022)
,p_short_name=>'Detalle del viaje'
,p_static_id=>'detalle-del-viaje'
,p_link=>'f?p=&APP_ID.:42:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>42
,p_created_on=>wwv_flow_imp.dz('20261025221835Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221835Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7612553429147957995)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7805374520079093542)
,p_short_name=>'Mi tablero de conductor'
,p_static_id=>'mi-tablero-de-conductor'
,p_link=>'f?p=&APP_ID.:60:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>60
,p_created_on=>wwv_flow_imp.dz('20261025214617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025214617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7823328070581680371)
,p_short_name=>'Mis solicitudes'
,p_static_id=>'mis-solicitudes'
,p_link=>'f?p=&APP_ID.:43:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>43
,p_created_on=>wwv_flow_imp.dz('20261025232405Z')
,p_updated_on=>wwv_flow_imp.dz('20261025232405Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7621963364545832882)
,p_short_name=>unistr('Mis veh\00EDculos')
,p_static_id=>unistr('mis-veh\00EDculos')
,p_link=>'f?p=&APP_ID.:20:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>20
,p_created_on=>wwv_flow_imp.dz('20261025042251Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042251Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7627943281646888324)
,p_short_name=>'Mis viajes'
,p_static_id=>'mis-viajes'
,p_link=>'f?p=&APP_ID.:30:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>30
,p_created_on=>wwv_flow_imp.dz('20261025053558Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053558Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7622534232828938714)
,p_short_name=>'Paradas del viaje'
,p_static_id=>'paradas-del-viaje'
,p_link=>'f?p=&APP_ID.:32:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>32
,p_created_on=>wwv_flow_imp.dz('20261025044029Z')
,p_updated_on=>wwv_flow_imp.dz('20261025044029Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7623836953230033518)
,p_short_name=>'Publicar viaje'
,p_static_id=>'publicar-viaje'
,p_link=>'f?p=&APP_ID.:31:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>31
,p_created_on=>wwv_flow_imp.dz('20261025045617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025045617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7617842806752172115)
,p_short_name=>'Registro conductor'
,p_static_id=>'registro-conductor'
,p_link=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10
,p_created_on=>wwv_flow_imp.dz('20261025033636Z')
,p_updated_on=>wwv_flow_imp.dz('20261025033636Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(7818462581603082847)
,p_short_name=>'Solicitudes recibidas'
,p_static_id=>'solicitudes-recibidas'
,p_link=>'f?p=&APP_ID.:33:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>33
,p_created_on=>wwv_flow_imp.dz('20261025224823Z')
,p_updated_on=>wwv_flow_imp.dz('20261025224823Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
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
 p_id=>wwv_flow_imp.id(7612554137223957997)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>4194319937007846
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
,p_version_scn=>'SH256:_ZA2OCAT0oe8zXeYXS4pqku9eJXOHXBko77-CJUyv6E'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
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
 p_id=>wwv_flow_imp.id(7612552545920957993)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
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
 p_id=>wwv_flow_imp.id(7612552884836957994)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authentications/wa_auth
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(7609991768000372120)
,p_name=>'WA_AUTH'
,p_static_id=>'wa-auth'
,p_scheme_type=>'NATIVE_CUSTOM'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'authentication_function', 'wa_autenticar',
  'enable_legacy_attributes', 'N',
  'post_logout_procedure', 'wa_post_login')).to_clob
,p_invalid_session_type=>'LOGIN'
,p_post_auth_process=>'wa_post_login'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:9Bocs3Op0cnbB2mciJVofRnnRjhKhpvZf1SFEpchY00'
,p_created_on=>wwv_flow_imp.dz('20261025030603Z')
,p_updated_on=>wwv_flow_imp.dz('20261025032710Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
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
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Wheels Alpes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025032527Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1392990338643435024)
,p_plug_name=>'Bienvenido'
,p_static_id=>'bienvenido'
,p_title=>'Bienvenido'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'    Hola, &APP_USER.. Entraste como &G_ROL. (documento &G_ID_USUARIO.).'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025032527Z')
,p_updated_on=>wwv_flow_imp.dz('20261025032527Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7612566186951958053)
,p_plug_name=>'Wheels Alpes'
,p_static_id=>'wheels-alpes'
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
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Registro conductor'
,p_alias=>'REGISTRO-CONDUCTOR'
,p_step_title=>'Registro conductor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261025033636Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025040042Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7617842245420172089)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7612553292187957995)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025033636Z')
,p_updated_on=>wwv_flow_imp.dz('20261025033636Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1392990573401435026)
,p_plug_name=>unistr('Tu veh\00EDculo')
,p_static_id=>unistr('tu-veh\00EDculo')
,p_title=>unistr('Tu veh\00EDculo')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025034033Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034033Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1392990484224435025)
,p_plug_name=>'Tus datos'
,p_static_id=>'tus-datos'
,p_title=>'Tus datos'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025034033Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034033Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(1392992067650435041)
,p_button_sequence=>200
,p_button_plug_id=>wwv_flow_imp.id(1392990573401435026)
,p_button_name=>'REGISTRAR'
,p_static_id=>'registrar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Crear mi cuenta de conductor'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025035230Z')
,p_updated_on=>wwv_flow_imp.dz('20261025040042Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(1392992249228435043)
,p_branch_name=>'Ir al login'
,p_branch_action=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(1392992067650435041)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261025035616Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035616Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392991736616435038)
,p_name=>'P10_ANIO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(1392990573401435026)
,p_prompt=>unistr('A\00F1o')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392990816888435029)
,p_name=>'P10_APELLIDO'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(1392990484224435025)
,p_prompt=>'Apellido'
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
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392991923520435040)
,p_name=>'P10_CAPACIDAD'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(1392990573401435026)
,p_prompt=>unistr('\00BFCu\00E1ntos puestos tiene?')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392991229996435033)
,p_name=>'P10_CELULAR'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(1392990484224435025)
,p_prompt=>'Celular'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392991855514435039)
,p_name=>'P10_COLOR'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(1392990573401435026)
,p_prompt=>'Color'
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
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392991314838435034)
,p_name=>'P10_CONTRASENA'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(1392990484224435025)
,p_prompt=>unistr('Contrase\00F1a (m\00EDnimo 8 caracteres)')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392991132575435032)
,p_name=>'P10_CORREO_INSTITUCIONAL'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(1392990484224435025)
,p_prompt=>'Correo de la universidad'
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
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392990645525435027)
,p_name=>'P10_DOCUMENTO_IDENTIDAD'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(1392990484224435025)
,p_prompt=>'Documento de identidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025034033Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034033Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392991517426435036)
,p_name=>'P10_MARCA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(1392990573401435026)
,p_prompt=>'Marca'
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
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392991617073435037)
,p_name=>'P10_MODELO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(1392990573401435026)
,p_prompt=>'Modelo'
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
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392990767377435028)
,p_name=>'P10_NOMBRE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(1392990484224435025)
,p_prompt=>'Nombre'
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
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392991481235435035)
,p_name=>'P10_PLACA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(1392990573401435026)
,p_prompt=>'Placa'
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
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392991064673435031)
,p_name=>'P10_PROGRAMA_CURSANDO'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(1392990484224435025)
,p_prompt=>'Cursando'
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
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392990947831435030)
,p_name=>'P10_UNIVERSIDAD'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(1392990484224435025)
,p_prompt=>'Universidad'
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
,p_created_on=>wwv_flow_imp.dz('20261025034912Z')
,p_updated_on=>wwv_flow_imp.dz('20261025034912Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1392992198248435042)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Registrar conductor'
,p_static_id=>'registrar-conductor'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'wa_pkg.registrar_conductor(',
'    p_documento   => :P10_DOCUMENTO_IDENTIDAD,',
'    p_nombre      => :P10_NOMBRE,',
'    p_apellido    => :P10_APELLIDO,',
'    p_universidad => :P10_UNIVERSIDAD,',
'    p_programa    => :P10_PROGRAMA_CURSANDO,',
'    p_correo      => :P10_CORREO_INSTITUCIONAL,',
'    p_celular     => :P10_CELULAR,',
'    p_contrasena  => :P10_CONTRASENA,',
'    p_placa       => :P10_PLACA,',
'    p_marca       => :P10_MARCA,',
'    p_modelo      => :P10_MODELO,',
'    p_anio        => :P10_ANIO,',
'    p_color       => :P10_COLOR,',
'    p_capacidad   => :P10_CAPACIDAD);'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(1392992067650435041)
,p_process_success_message=>unistr('\00A1Listo, ya eres conductor! Inicia sesi\00F3n con el rol Conductor para publicar tu primer viaje.')
,p_internal_uid=>1392992198248435042
,p_created_on=>wwv_flow_imp.dz('20261025035616Z')
,p_updated_on=>wwv_flow_imp.dz('20261025035616Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Registro pasajero'
,p_alias=>'REGISTRO-PASAJERO'
,p_step_title=>'Registro pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261025221138Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025221426Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9208766709509680660)
,p_plug_name=>'Tus datos'
,p_static_id=>'tus-datos'
,p_title=>'Tus datos'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025221138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7797304157664906920)
,p_button_sequence=>200
,p_button_plug_id=>wwv_flow_imp.id(9208766709509680660)
,p_button_name=>'REGISTRAR'
,p_static_id=>'registrar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Crear mi cuenta de pasajero'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025221426Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221426Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7815784058594245676)
,p_branch_name=>'Ir al login'
,p_branch_action=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261025221139Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221426Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9208771563090680700)
,p_name=>'P11_APELLIDO'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(9208766709509680660)
,p_prompt=>'Apellido'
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
,p_created_on=>wwv_flow_imp.dz('20261025221138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9208771976198680704)
,p_name=>'P11_CELULAR'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(9208766709509680660)
,p_prompt=>'Celular'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025221138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9208772061040680705)
,p_name=>'P11_CONTRASENA'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(9208766709509680660)
,p_prompt=>unistr('Contrase\00F1a (m\00EDnimo 8 caracteres)')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025221139Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221139Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9208771878777680703)
,p_name=>'P11_CORREO_INSTITUCIONAL'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(9208766709509680660)
,p_prompt=>'Correo de la universidad'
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
,p_created_on=>wwv_flow_imp.dz('20261025221138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9208771391727680698)
,p_name=>'P11_DOCUMENTO_IDENTIDAD'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(9208766709509680660)
,p_prompt=>'Documento de identidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025221138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9208771513579680699)
,p_name=>'P11_NOMBRE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(9208766709509680660)
,p_prompt=>'Nombre'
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
,p_created_on=>wwv_flow_imp.dz('20261025221138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9208771810875680702)
,p_name=>'P11_PROGRAMA_CURSANDO'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(9208766709509680660)
,p_prompt=>'Cursando'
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
,p_created_on=>wwv_flow_imp.dz('20261025221138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9208771694033680701)
,p_name=>'P11_UNIVERSIDAD'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(9208766709509680660)
,p_prompt=>'Universidad'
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
,p_created_on=>wwv_flow_imp.dz('20261025221138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7815783559089245676)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Registrar pasajero'
,p_static_id=>'registrar-conductor'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    wa_pkg.registrar_pasajero(',
'        p_documento   => :P11_DOCUMENTO_IDENTIDAD,',
'        p_nombre      => :P11_NOMBRE,',
'        p_apellido    => :P11_APELLIDO,',
'        p_universidad => :P11_UNIVERSIDAD,',
'        p_programa    => :P11_PROGRAMA_CURSANDO,',
'        p_correo      => :P11_CORREO_INSTITUCIONAL,',
'        p_celular     => :P11_CELULAR,',
'        p_contrasena  => :P11_CONTRASENA);'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>unistr('\00A1Bienvenido a Wheels Alpes! Inicia sesi\00F3n con el rol Pasajero.')
,p_internal_uid=>7815783559089245676
,p_created_on=>wwv_flow_imp.dz('20261025221139Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221426Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00020
begin
wwv_flow_imp_page.create_page(
 p_id=>20
,p_name=>unistr('Mis veh\00EDculos')
,p_alias=>unistr('MIS-VEH\00CDCULOS')
,p_step_title=>unistr('Mis veh\00EDculos')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261025042250Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025043208Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.VANEGAS295@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7621962893239832855)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7612553292187957995)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025042251Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042251Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7621963880684833132)
,p_plug_name=>unistr('Mis veh\00EDculos')
,p_static_id=>unistr('mis-veh\00EDculos')
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT placa, marca, modelo, anio, color, capacidad',
'      FROM vehiculo',
'     WHERE documento_identidad_conductor = :G_ID_USUARIO'))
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
,p_created_on=>wwv_flow_imp.dz('20261025042253Z')
,p_updated_on=>wwv_flow_imp.dz('20261025043208Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'F.VANEGAS295@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(7621963983651833132)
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
,p_internal_uid=>7621963983651833132
,p_created_on=>wwv_flow_imp.dz('20261025042253Z')
,p_updated_on=>wwv_flow_imp.dz('20261025043208Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'F.VANEGAS295@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7621966366611833141)
,p_db_column_name=>'ANIO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Anio'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025042253Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042253Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7621967150039833143)
,p_db_column_name=>'CAPACIDAD'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Capacidad'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025042253Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042253Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7621966705834833142)
,p_db_column_name=>'COLOR'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025042253Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042253Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7621965541386833138)
,p_db_column_name=>'MARCA'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Marca'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025042253Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042253Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7621965903858833139)
,p_db_column_name=>'MODELO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Modelo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025042253Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042253Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7621965150110833136)
,p_db_column_name=>'PLACA'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Placa'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025042253Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042253Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(7620688705210505264)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PLACA:MARCA:MODELO:ANIO:COLOR:CAPACIDAD'
,p_created_on=>wwv_flow_imp.dz('20261025043208Z')
,p_updated_on=>wwv_flow_imp.dz('20261025043208Z')
,p_created_by=>'F.VANEGAS295@UNIANDES.EDU.CO'
,p_updated_by=>'F.VANEGAS295@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7617676623669791105)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7621963880684833132)
,p_button_name=>'NUEVO'
,p_static_id=>'nuevo'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Registrar veh\00EDculo')
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:21:&SESSION.::&DEBUG.:::'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261025042644Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042644Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(7617676706914791106)
,p_name=>'Refrescar al cerrar'
,p_static_id=>'refrescar-al-cerrar'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(7621963880684833132)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261025042644Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042644Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(7617676867491791107)
,p_event_id=>wwv_flow_imp.id(7617676706914791106)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(7621963880684833132)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025042644Z')
,p_updated_on=>wwv_flow_imp.dz('20261025042644Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00021
begin
wwv_flow_imp_page.create_page(
 p_id=>21
,p_name=>unistr('Registrar veh\00EDculo')
,p_alias=>unistr('REGISTRAR-VEH\00CDCULO')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Registrar veh\00EDculo')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261025041019Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025041955Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1392992313533435044)
,p_plug_name=>unistr('Datos del veh\00EDculo')
,p_static_id=>unistr('datos-del-veh\00EDculo')
,p_title=>unistr('Datos del veh\00EDculo')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025041955Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041955Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7617676326432791102)
,p_button_sequence=>200
,p_button_plug_id=>wwv_flow_imp.id(1392992313533435044)
,p_button_name=>'GUARDAR'
,p_static_id=>'guardar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Guardar veh\00EDculo')
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025041955Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041955Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392992766981435048)
,p_name=>'P21_ANIO'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(1392992313533435044)
,p_prompt=>unistr('A\00F1o')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025041955Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041955Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392992906929435050)
,p_name=>'P21_CAPACIDAD'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(1392992313533435044)
,p_prompt=>unistr('\00BFCu\00E1ntos puestos tiene?')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025041955Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041955Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392992894513435049)
,p_name=>'P21_COLOR'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(1392992313533435044)
,p_prompt=>'Color'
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
,p_created_on=>wwv_flow_imp.dz('20261025041955Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041955Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392992581601435046)
,p_name=>'P21_MARCA'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(1392992313533435044)
,p_prompt=>'Marca'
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
,p_created_on=>wwv_flow_imp.dz('20261025041955Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041955Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392992697548435047)
,p_name=>'P21_MODELO'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(1392992313533435044)
,p_prompt=>'Modelo'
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
,p_created_on=>wwv_flow_imp.dz('20261025041955Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041955Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392992487022435045)
,p_name=>'P21_PLACA'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(1392992313533435044)
,p_prompt=>'Placa'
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
,p_created_on=>wwv_flow_imp.dz('20261025041955Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041955Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7617676545578791104)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Cerrar ventana'
,p_static_id=>'cerrar-ventana'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7617676326432791102)
,p_internal_uid=>7617676545578791104
,p_created_on=>wwv_flow_imp.dz('20261025041955Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041955Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7617676460207791103)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Guardar veh\00EDculo')
,p_static_id=>unistr('guardar-veh\00EDculo')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    wa_pkg.registrar_vehiculo(:G_ID_USUARIO, :P21_PLACA, :P21_MARCA,',
'                              :P21_MODELO, :P21_ANIO, :P21_COLOR, :P21_CAPACIDAD);'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7617676326432791102)
,p_process_success_message=>unistr('Tu veh\00EDculo qued\00F3 registrado.')
,p_internal_uid=>7617676460207791103
,p_created_on=>wwv_flow_imp.dz('20261025041955Z')
,p_updated_on=>wwv_flow_imp.dz('20261025041955Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00030
begin
wwv_flow_imp_page.create_page(
 p_id=>30
,p_name=>'Mis viajes'
,p_alias=>'MIS-VIAJES'
,p_step_title=>'Mis viajes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261025053558Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025055109Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'PRUEBA.CONDUCTOR@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7627942625715888290)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7612553292187957995)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025053558Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053558Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7627943946208888674)
,p_plug_name=>'Mis viajes'
,p_static_id=>'mis-viajes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT id_viaje, hora_estimada_salida, hora_llegada, momento,',
'           punto_origen_conductor, destino, placa_vehiculo, costo_viaje,',
'           estado_viaje, cupos_disponibles, num_confirmados, pasajeros_confirmados,',
'           ''Cambiar estado'' AS cambiar, ''Paradas'' AS paradas',
'      FROM v_historial_conductor',
'     WHERE documento_identidad_conductor = :G_ID_USUARIO',
'     ORDER BY hora_estimada_salida DESC'))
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
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025055109Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'PRUEBA.CONDUCTOR@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(7627944005178888674)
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
,p_internal_uid=>7627944005178888674
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025055109Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'PRUEBA.CONDUCTOR@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627950065924888701)
,p_db_column_name=>'CAMBIAR'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Cambiar'
,p_column_link=>'f?p=&APP_ID.:35:&SESSION.::&DEBUG.::P35_ID_VIAJE:#ID_VIAJE#'
,p_column_linktext=>'#CAMBIAR#'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054829Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627948076341888694)
,p_db_column_name=>'COSTO_VIAJE'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Costo Viaje'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053602Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627948838129888697)
,p_db_column_name=>'CUPOS_DISPONIBLES'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Cupos Disponibles'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053602Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627947229515888689)
,p_db_column_name=>'DESTINO'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Destino'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053602Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627948439903888695)
,p_db_column_name=>'ESTADO_VIAJE'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Estado Viaje'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053602Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627945691201888682)
,p_db_column_name=>'HORA_ESTIMADA_SALIDA'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Hora Estimada Salida'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053602Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627946004147888684)
,p_db_column_name=>'HORA_LLEGADA'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Hora Llegada'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053602Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627945271499888679)
,p_db_column_name=>'ID_VIAJE'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id Viaje'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053602Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627946462008888685)
,p_db_column_name=>'MOMENTO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Momento'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053602Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627949200738888699)
,p_db_column_name=>'NUM_CONFIRMADOS'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Num Confirmados'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053602Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627950466399888703)
,p_db_column_name=>'PARADAS'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Paradas'
,p_column_link=>'f?p=&APP_ID.:32:&SESSION.::&DEBUG.::P32_ID_VIAJE:#ID_VIAJE#'
,p_column_linktext=>'#PARADAS#'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054829Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627949677378888700)
,p_db_column_name=>'PASAJEROS_CONFIRMADOS'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Pasajeros Confirmados'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053602Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627947649201888691)
,p_db_column_name=>'PLACA_VEHICULO'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Placa Vehiculo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053602Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7627946846414888687)
,p_db_column_name=>'PUNTO_ORIGEN_CONDUCTOR'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Punto Origen Conductor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025053602Z')
,p_updated_on=>wwv_flow_imp.dz('20261025053602Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(7630110525125362687)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_VIAJE:HORA_ESTIMADA_SALIDA:HORA_LLEGADA:MOMENTO:PUNTO_ORIGEN_CONDUCTOR:DESTINO:PLACA_VEHICULO:COSTO_VIAJE:ESTADO_VIAJE:CUPOS_DISPONIBLES:NUM_CONFIRMADOS:PASAJEROS_CONFIRMADOS:CAMBIAR:PARADAS'
,p_created_on=>wwv_flow_imp.dz('20261025055109Z')
,p_updated_on=>wwv_flow_imp.dz('20261025055109Z')
,p_created_by=>'PRUEBA.CONDUCTOR@UNIANDES.EDU.CO'
,p_updated_by=>'PRUEBA.CONDUCTOR@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(7617680726707791146)
,p_name=>'New'
,p_static_id=>'new'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(7627943946208888674)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261025054828Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054828Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(7617680868090791147)
,p_event_id=>wwv_flow_imp.id(7617680726707791146)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(7627943946208888674)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025054828Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054828Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00031
begin
wwv_flow_imp_page.create_page(
 p_id=>31
,p_name=>'Publicar viaje'
,p_alias=>'PUBLICAR-VIAJE'
,p_step_title=>'Publicar viaje'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261025045617Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025052520Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7623836343941033491)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7612553292187957995)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025045617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025045617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7617678300558791122)
,p_plug_name=>'Datos del viaje'
,p_static_id=>'datos-del-viaje'
,p_title=>'Datos del viaje'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051618Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7617679345787791132)
,p_plug_name=>'Primera parada'
,p_static_id=>'primera-parada'
,p_title=>'Primera parada'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051618Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7617679773075791136)
,p_button_sequence=>200
,p_button_plug_id=>wwv_flow_imp.id(7617679345787791132)
,p_button_name=>'PUBLICAR'
,p_static_id=>'publicar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Publicar viaje'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025051618Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051618Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7617679921038791138)
,p_branch_name=>'Ir a paradas'
,p_branch_action=>'f?p=&APP_ID.:32:&SESSION.::&DEBUG.::P32_ID_VIAJE:&P31_ID_VIAJE.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(7617679773075791136)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261025051618Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051618Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617679128735791130)
,p_name=>'P31_COSTO_VIAJE'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(7617678300558791122)
,p_prompt=>'Costo por pasajero ($)'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617679088571791129)
,p_name=>'P31_CUPOS_DISPONIBLES'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(7617678300558791122)
,p_prompt=>unistr('\00BFCu\00E1ntos cupos ofreces?')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617678882492791127)
,p_name=>'P31_DESTINO'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(7617678300558791122)
,p_prompt=>'Destino'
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
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617679253894791131)
,p_name=>'P31_DISTANCIA_KM'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(7617678300558791122)
,p_prompt=>'Distancia (km)'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025052520Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617678528584791124)
,p_name=>'P31_HORA_ESTIMADA_SALIDA'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7617678300558791122)
,p_prompt=>'salida'
,p_format_mask=>'YYYY-MM-DD HH24:MI'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'Y',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617678669106791125)
,p_name=>'P31_HORA_LLEGADA'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(7617678300558791122)
,p_prompt=>'Llegada estimada'
,p_format_mask=>'YYYY-MM-DD HH24:MI'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'Y',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617679694282791135)
,p_name=>'P31_ID_VIAJE'
,p_item_sequence=>30
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051618Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051618Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617679472004791133)
,p_name=>'P31_PARADA_DIRECCION'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7617679345787791132)
,p_prompt=>unistr('Direcci\00F3n de la parada')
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
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617679579300791134)
,p_name=>'P31_PARADA_LOCALIDAD'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7617679345787791132)
,p_prompt=>'localidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_LOCALIDADES	'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617678497406791123)
,p_name=>'P31_PLACA_VEHICULO'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7617678300558791122)
,p_prompt=>unistr('\00BFEn qu\00E9 carro vas?')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_MIS_VEHICULOS'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617678710741791126)
,p_name=>'P31_PUNTO_ORIGEN_CONDUCTOR'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(7617678300558791122)
,p_prompt=>unistr('\00BFDesde d\00F3nde sales?')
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
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617678943849791128)
,p_name=>'P31_RUTA_GENERAL'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(7617678300558791122)
,p_prompt=>'Ruta general'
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
,p_created_on=>wwv_flow_imp.dz('20261025051617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7617679854887791137)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Publicar viaje'
,p_static_id=>'publicar-viaje'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    wa_pkg.publicar_viaje(',
'        p_documento        => :G_ID_USUARIO,',
'        p_placa            => :P31_PLACA_VEHICULO,',
'        p_salida           => TO_TIMESTAMP(:P31_HORA_ESTIMADA_SALIDA, ''YYYY-MM-DD HH24:MI''),',
'        p_llegada          => TO_TIMESTAMP(:P31_HORA_LLEGADA, ''YYYY-MM-DD HH24:MI''),',
'        p_origen           => :P31_PUNTO_ORIGEN_CONDUCTOR,',
'        p_destino          => :P31_DESTINO,',
'        p_ruta             => :P31_RUTA_GENERAL,',
'        p_cupos            => :P31_CUPOS_DISPONIBLES,',
'        p_costo            => :P31_COSTO_VIAJE,',
'        p_distancia_km     => :P31_DISTANCIA_KM,',
'        p_parada_dir       => :P31_PARADA_DIRECCION,',
'        p_parada_localidad => :P31_PARADA_LOCALIDAD,',
'        p_id_viaje         => :P31_ID_VIAJE);'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7617679773075791136)
,p_process_success_message=>unistr('\00A1Tu viaje qued\00F3 publicado! Agrega m\00E1s paradas si quieres.')
,p_internal_uid=>7617679854887791137
,p_created_on=>wwv_flow_imp.dz('20261025051618Z')
,p_updated_on=>wwv_flow_imp.dz('20261025051618Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00032
begin
wwv_flow_imp_page.create_page(
 p_id=>32
,p_name=>'Paradas del viaje'
,p_alias=>'PARADAS-DEL-VIAJE'
,p_step_title=>'Paradas del viaje'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261025044029Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025055032Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7617677430261791113)
,p_plug_name=>'Agregar otra parada'
,p_static_id=>'agregar-otra-parada'
,p_title=>'Agregar otra parada'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025045025Z')
,p_updated_on=>wwv_flow_imp.dz('20261025045025Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7622533572680938677)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7612553292187957995)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025044029Z')
,p_updated_on=>wwv_flow_imp.dz('20261025044029Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(7617677084456791109)
,p_name=>'Paradas de tu viaje'
,p_static_id=>'paradas-de-tu-viaje'
,p_title=>'Paradas de tu viaje'
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT p.id_parada, p.direccion, l.nombre AS localidad',
'      FROM parada p JOIN localidad l ON l.id_localidad = p.id_localidad',
'     WHERE p.id_viaje = :P32_ID_VIAJE',
'     ORDER BY p.id_parada'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P32_ID_VIAJE'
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
,p_created_on=>wwv_flow_imp.dz('20261025045025Z')
,p_updated_on=>wwv_flow_imp.dz('20261025045025Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7617677223288791111)
,p_query_column_id=>2
,p_column_alias=>'DIRECCION'
,p_column_display_sequence=>20
,p_column_heading=>'Direccion'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025045025Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7617677177498791110)
,p_query_column_id=>1
,p_column_alias=>'ID_PARADA'
,p_column_display_sequence=>10
,p_column_heading=>'Id Parada'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025045025Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7617677372321791112)
,p_query_column_id=>3
,p_column_alias=>'LOCALIDAD'
,p_column_display_sequence=>30
,p_column_heading=>'Localidad'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025045025Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7617677917523791118)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(7617677430261791113)
,p_button_name=>'AGREGAR'
,p_static_id=>'agregar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Agregar parada'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025045025Z')
,p_updated_on=>wwv_flow_imp.dz('20261025045025Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7617678073827791119)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(7617677430261791113)
,p_button_name=>'TERMINAR'
,p_static_id=>'terminar'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Terminar'
,p_button_redirect_url=>'f?p=&APP_ID.:30:&SESSION.::&DEBUG.:::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025045025Z')
,p_updated_on=>wwv_flow_imp.dz('20261025055032Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7617678268544791121)
,p_branch_name=>'Volver a paradas'
,p_branch_action=>'f?p=&APP_ID.:32:&SESSION.::&DEBUG.:   P32_DIRECCION,P32_ID_LOCALIDAD:P32_ID_VIAJE:&P32_ID_VIAJE.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(7617677917523791118)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261025045025Z')
,p_updated_on=>wwv_flow_imp.dz('20261025045025Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617677714057791116)
,p_name=>'P32_DIRECCION'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7617677430261791113)
,p_prompt=>'Direccion'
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
,p_created_on=>wwv_flow_imp.dz('20261025045025Z')
,p_updated_on=>wwv_flow_imp.dz('20261025045025Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617677869243791117)
,p_name=>'P32_ID_LOCALIDAD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7617677430261791113)
,p_prompt=>'Localidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_LOCALIDADES	'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025045025Z')
,p_updated_on=>wwv_flow_imp.dz('20261025045025Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617676997923791108)
,p_name=>'P32_ID_VIAJE'
,p_item_sequence=>10
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025045025Z')
,p_updated_on=>wwv_flow_imp.dz('20261025045025Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7617678137350791120)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Agregar parada'
,p_static_id=>'agregar-parada'
,p_process_sql_clob=>'    wa_pkg.agregar_parada(:G_ID_USUARIO, :P32_ID_VIAJE, :P32_DIRECCION, :P32_ID_LOCALIDAD);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7617677917523791118)
,p_process_success_message=>'Parada agregada.'
,p_internal_uid=>7617678137350791120
,p_created_on=>wwv_flow_imp.dz('20261025045025Z')
,p_updated_on=>wwv_flow_imp.dz('20261025045025Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00033
begin
wwv_flow_imp_page.create_page(
 p_id=>33
,p_name=>'Solicitudes recibidas'
,p_alias=>'SOLICITUDES-RECIBIDAS'
,p_step_title=>'Solicitudes recibidas'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261025224823Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025230429Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7818461957074082820)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7612553292187957995)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025224823Z')
,p_updated_on=>wwv_flow_imp.dz('20261025224823Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(7818046430798059113)
,p_name=>'Pendientes por responder'
,p_static_id=>'pendientes-por-responder'
,p_title=>'Pendientes por responder'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT s.id_solicitud, v.id_viaje,',
'           TO_CHAR(v.hora_estimada_salida, ''YYYY-MM-DD HH24:MI'') AS salida,',
'           u.nombre || '' '' || u.apellido AS pasajero,',
'           p.direccion || '' - '' || l.nombre AS punto_recogida,',
'           v.cupos_disponibles AS cupos_libres, ''Responder'' AS accion',
'      FROM solicitud s',
'      JOIN parada    p  ON p.id_parada    = s.id_parada',
'      JOIN viaje     v  ON v.id_viaje     = p.id_viaje',
'      JOIN vehiculo  ve ON ve.placa       = v.placa_vehiculo',
'      JOIN localidad l  ON l.id_localidad = p.id_localidad',
'      JOIN usuario   u  ON u.documento_identidad = s.documento_identidad_pasajero',
'     WHERE ve.documento_identidad_conductor = :G_ID_USUARIO',
'       AND s.estado_solicitud = ''PENDIENTE''',
'       AND v.estado_viaje = ''PROGRAMADO''',
'     ORDER BY v.hora_estimada_salida'))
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
,p_created_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818047108359059120)
,p_query_column_id=>7
,p_column_alias=>'ACCION'
,p_column_display_sequence=>70
,p_column_heading=>'Accion'
,p_column_link=>'f?p=&APP_ID.:34:&SESSION.::&DEBUG.:34:P34_ID_SOLICITUD:#ID_SOLICITUD#'
,p_column_linktext=>'#ACCION#'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818047061452059119)
,p_query_column_id=>6
,p_column_alias=>'CUPOS_LIBRES'
,p_column_display_sequence=>60
,p_column_heading=>'Cupos Libres'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818046593648059114)
,p_query_column_id=>1
,p_column_alias=>'ID_SOLICITUD'
,p_column_display_sequence=>10
,p_column_heading=>'Id Solicitud'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818046646881059115)
,p_query_column_id=>2
,p_column_alias=>'ID_VIAJE'
,p_column_display_sequence=>20
,p_column_heading=>'Id Viaje'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818046840019059117)
,p_query_column_id=>4
,p_column_alias=>'PASAJERO'
,p_column_display_sequence=>40
,p_column_heading=>'Pasajero'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818046940850059118)
,p_query_column_id=>5
,p_column_alias=>'PUNTO_RECOGIDA'
,p_column_display_sequence=>50
,p_column_heading=>'Punto Recogida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818046798221059116)
,p_query_column_id=>3
,p_column_alias=>'SALIDA'
,p_column_display_sequence=>30
,p_column_heading=>'Salida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(7818047266668059121)
,p_name=>'Ya respondidas'
,p_static_id=>'ya-respondidas'
,p_title=>'Ya respondidas'
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT s.id_solicitud, v.id_viaje,',
'           TO_CHAR(v.hora_estimada_salida, ''YYYY-MM-DD HH24:MI'') AS salida,',
'           u.nombre || '' '' || u.apellido AS pasajero,',
'           p.direccion || '' - '' || l.nombre AS punto_recogida,',
'           v.cupos_disponibles AS cupos_libres, s.estado_solicitud AS estado',
'      FROM solicitud s',
'      JOIN parada    p  ON p.id_parada    = s.id_parada',
'      JOIN viaje     v  ON v.id_viaje     = p.id_viaje',
'      JOIN vehiculo  ve ON ve.placa       = v.placa_vehiculo',
'      JOIN localidad l  ON l.id_localidad = p.id_localidad',
'      JOIN usuario   u  ON u.documento_identidad = s.documento_identidad_pasajero',
'     WHERE ve.documento_identidad_conductor = :G_ID_USUARIO',
'       AND s.estado_solicitud <> ''PENDIENTE''',
'     ORDER BY v.hora_estimada_salida'))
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
,p_created_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818047843597059127)
,p_query_column_id=>6
,p_column_alias=>'CUPOS_LIBRES'
,p_column_display_sequence=>60
,p_column_heading=>'Cupos Libres'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818048045307059129)
,p_query_column_id=>7
,p_column_alias=>'ESTADO'
,p_column_display_sequence=>70
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818047345340059122)
,p_query_column_id=>1
,p_column_alias=>'ID_SOLICITUD'
,p_column_display_sequence=>10
,p_column_heading=>'Id Solicitud'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818047468876059123)
,p_query_column_id=>2
,p_column_alias=>'ID_VIAJE'
,p_column_display_sequence=>20
,p_column_heading=>'Id Viaje'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818047699341059125)
,p_query_column_id=>4
,p_column_alias=>'PASAJERO'
,p_column_display_sequence=>40
,p_column_heading=>'Pasajero'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818047773981059126)
,p_query_column_id=>5
,p_column_alias=>'PUNTO_RECOGIDA'
,p_column_display_sequence=>50
,p_column_heading=>'Punto Recogida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818047570281059124)
,p_query_column_id=>3
,p_column_alias=>'SALIDA'
,p_column_display_sequence=>30
,p_column_heading=>'Salida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(7818048100359059130)
,p_name=>'New'
,p_static_id=>'new'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(7818046430798059113)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_on=>wwv_flow_imp.dz('20261025230429Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(7818048258011059131)
,p_event_id=>wwv_flow_imp.id(7818048100359059130)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(7818046430798059113)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025225814Z')
,p_updated_on=>wwv_flow_imp.dz('20261025230429Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(7818048302606059132)
,p_event_id=>wwv_flow_imp.id(7818048100359059130)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh_1'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(7818047266668059121)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025230429Z')
,p_updated_on=>wwv_flow_imp.dz('20261025230429Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00034
begin
wwv_flow_imp_page.create_page(
 p_id=>34
,p_name=>'Responder solicitud'
,p_alias=>'RESPONDER-SOLICITUD'
,p_page_mode=>'MODAL'
,p_step_title=>'Responder solicitud'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261025224318Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(7818045317972059102)
,p_name=>'Solicitud'
,p_static_id=>'solicitud'
,p_title=>'Solicitud'
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT u.nombre || '' '' || u.apellido AS pasajero, u.celular,',
'           p.direccion || '' - '' || l.nombre AS punto_recogida,',
'           TO_CHAR(v.hora_estimada_salida, ''YYYY-MM-DD HH24:MI'') AS salida,',
'           v.cupos_disponibles AS cupos_libres, s.estado_solicitud AS estado',
'      FROM solicitud s',
'      JOIN parada    p ON p.id_parada    = s.id_parada',
'      JOIN localidad l ON l.id_localidad = p.id_localidad',
'      JOIN viaje     v ON v.id_viaje     = p.id_viaje',
'      JOIN usuario   u ON u.documento_identidad = s.documento_identidad_pasajero',
'     WHERE s.id_solicitud = :P34_ID_SOLICITUD'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P34_ID_SOLICITUD'
,p_lazy_loading=>false
,p_query_row_template=>2103943081508282569
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025224754Z')
,p_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818045588657059104)
,p_query_column_id=>2
,p_column_alias=>'CELULAR'
,p_column_display_sequence=>20
,p_column_heading=>'Celular'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818045885287059107)
,p_query_column_id=>5
,p_column_alias=>'CUPOS_LIBRES'
,p_column_display_sequence=>50
,p_column_heading=>'Cupos Libres'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818045964816059108)
,p_query_column_id=>6
,p_column_alias=>'ESTADO'
,p_column_display_sequence=>60
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818045424299059103)
,p_query_column_id=>1
,p_column_alias=>'PASAJERO'
,p_column_display_sequence=>10
,p_column_heading=>'Pasajero'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818045657712059105)
,p_query_column_id=>3
,p_column_alias=>'PUNTO_RECOGIDA'
,p_column_display_sequence=>30
,p_column_heading=>'Punto Recogida'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818045740570059106)
,p_query_column_id=>4
,p_column_alias=>'SALIDA'
,p_column_display_sequence=>40
,p_column_heading=>'Salida'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7818046050380059109)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7818045317972059102)
,p_button_name=>'ACEPTAR'
,p_static_id=>'aceptar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Aceptar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025224754Z')
,p_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7818046185991059110)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(7818045317972059102)
,p_button_name=>'RECHAZAR'
,p_static_id=>'rechazar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Rechazar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025224754Z')
,p_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7818045257308059101)
,p_name=>'P34_ID_SOLICITUD'
,p_item_sequence=>10
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025224754Z')
,p_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7818046328115059112)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Cerrar ventana'
,p_static_id=>'cerrar-ventana'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7818046328115059112
,p_created_on=>wwv_flow_imp.dz('20261025224754Z')
,p_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7818046202468059111)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Responder'
,p_static_id=>'responder'
,p_process_sql_clob=>'    wa_pkg.responder_solicitud(:G_ID_USUARIO, :P34_ID_SOLICITUD, :REQUEST);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>unistr('Listo, la solicitud qued\00F3 respondida.')
,p_internal_uid=>7818046202468059111
,p_created_on=>wwv_flow_imp.dz('20261025224754Z')
,p_updated_on=>wwv_flow_imp.dz('20261025224754Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00035
begin
wwv_flow_imp_page.create_page(
 p_id=>35
,p_name=>'Cambiar estado del viaje'
,p_alias=>'CAMBIAR-ESTADO-DEL-VIAJE'
,p_page_mode=>'MODAL'
,p_step_title=>'Cambiar estado del viaje'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261025053903Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025211002Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7617680051365791139)
,p_plug_name=>'Estado del viaje'
,p_static_id=>'estado-del-viaje'
,p_title=>'Estado del viaje'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025054353Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054353Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7617680437587791143)
,p_button_sequence=>200
,p_button_plug_id=>wwv_flow_imp.id(7617680051365791139)
,p_button_name=>'GUARDAR'
,p_static_id=>'guardar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Cambiar estado'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025054353Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054353Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617680240914791141)
,p_name=>'P35_ESTADO_ACTUAL'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7617680051365791139)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Estado actual'
,p_source=>'SELECT estado_viaje FROM viaje WHERE id_viaje = :P35_ID_VIAJE'
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025054353Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211002Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617680170393791140)
,p_name=>'P35_ID_VIAJE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7617680051365791139)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025054353Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054353Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617680345547791142)
,p_name=>'P35_NUEVO_ESTADO'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7617680051365791139)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Nuevo estado'
,p_source=>'SELECT estado_viaje FROM viaje WHERE id_viaje = :P35_ID_VIAJE'
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:En curso;EN_CURSO,Completado;COMPLETADO,Cancelado;CANCELADO'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Elige el nuevo estado -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025054353Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211002Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7617680570172791144)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cambiar estado'
,p_static_id=>'cambiar-estado'
,p_process_sql_clob=>'wa_pkg.cambiar_estado_viaje(:G_ID_USUARIO, :P35_ID_VIAJE, :P35_NUEVO_ESTADO);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7617680437587791143)
,p_process_success_message=>unistr('El estado del viaje qued\00F3 actualizado.')
,p_internal_uid=>7617680570172791144
,p_created_on=>wwv_flow_imp.dz('20261025054353Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054353Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7617680612137791145)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Cerrar ventana'
,p_static_id=>'cerrar-ventana'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7617680437587791143)
,p_internal_uid=>7617680612137791145
,p_created_on=>wwv_flow_imp.dz('20261025054353Z')
,p_updated_on=>wwv_flow_imp.dz('20261025054353Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00040
begin
wwv_flow_imp_page.create_page(
 p_id=>40
,p_name=>'Mi cuenta'
,p_alias=>'MI-CUENTA'
,p_step_title=>'Mi cuenta'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615255180630133707)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025234311Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(17036044107278430652)
,p_plug_name=>'Tus datos'
,p_static_id=>'tus-datos'
,p_title=>'Tus datos'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025233542Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7827278536126750023)
,p_button_sequence=>200
,p_button_plug_id=>wwv_flow_imp.id(17036044107278430652)
,p_button_name=>'REGISTRAR'
,p_static_id=>'registrar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Guardar cambios'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025234311Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7827282030301750027)
,p_branch_name=>'Ir al login'
,p_branch_action=>'f?p=&APP_ID.:40:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025234010Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(17036050530612430724)
,p_name=>'P40_APELLIDO'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(17036044107278430652)
,p_prompt=>'Apellido'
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
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025233542Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(17036050943720430728)
,p_name=>'P40_CELULAR'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(17036044107278430652)
,p_prompt=>'Celular'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025233542Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(17036051028562430729)
,p_name=>'P40_CONTRASENA_NUEVA'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(17036044107278430652)
,p_prompt=>unistr('Nueva contrase\00F1a (d\00E9jala vac\00EDa si no la cambias)')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025234010Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(17036050846299430727)
,p_name=>'P40_CORREO_INSTITUCIONAL'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(17036044107278430652)
,p_prompt=>'Correo de la universidad'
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
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025233542Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(17036050359249430722)
,p_name=>'P40_DOCUMENTO_IDENTIDAD'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(17036044107278430652)
,p_prompt=>'Documento de identidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025233542Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(17036050481101430723)
,p_name=>'P40_NOMBRE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(17036044107278430652)
,p_prompt=>'Nombre'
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
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025233542Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(17036050778397430726)
,p_name=>'P40_PROGRAMA_CURSANDO'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(17036044107278430652)
,p_prompt=>'Cursando'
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
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025233542Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(17036050661555430725)
,p_name=>'P40_UNIVERSIDAD'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(17036044107278430652)
,p_prompt=>'Universidad'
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
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025233542Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7818050056314059149)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cargar mis datos'
,p_static_id=>'cargar-mis-datos'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT documento_identidad, nombre, apellido, universidad,',
'           programa_cursando, correo_institucional, celular',
'      INTO :P40_DOCUMENTO_IDENTIDAD, :P40_NOMBRE, :P40_APELLIDO, :P40_UNIVERSIDAD,',
'           :P40_PROGRAMA_CURSANDO, :P40_CORREO_INSTITUCIONAL, :P40_CELULAR',
'      FROM usuario',
'     WHERE documento_identidad = :G_ID_USUARIO;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>7818050056314059149
,p_created_on=>wwv_flow_imp.dz('20261025234010Z')
,p_updated_on=>wwv_flow_imp.dz('20261025234010Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7827281523954750027)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Guardar cambios'
,p_static_id=>'registrar-conductor'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    wa_pkg.actualizar_pasajero(:G_ID_USUARIO, :P40_DOCUMENTO_IDENTIDAD,',
'        :P40_NOMBRE, :P40_APELLIDO, :P40_UNIVERSIDAD, :P40_PROGRAMA_CURSANDO,',
'        :P40_CORREO_INSTITUCIONAL, :P40_CELULAR, :P40_CONTRASENA_NUEVA);',
'    :G_ID_USUARIO := :P40_DOCUMENTO_IDENTIDAD;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Tus datos quedaron actualizados.'
,p_internal_uid=>7827281523954750027
,p_created_on=>wwv_flow_imp.dz('20261025233542Z')
,p_updated_on=>wwv_flow_imp.dz('20261025234010Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00041
begin
wwv_flow_imp_page.create_page(
 p_id=>41
,p_name=>'Buscar viajes'
,p_alias=>'BUSCAR-VIAJES'
,p_step_title=>'Buscar viajes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261025223036Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025223601Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'E.LEAL849@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7816906952451359462)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7612553292187957995)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025223037Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223037Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7816919143070360075)
,p_plug_name=>'Buscar viajes'
,p_static_id=>'buscar-viajes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT d.id_viaje, d.hora_estimada_salida, d.punto_origen_conductor, d.destino,',
'           d.localidades, d.costo_viaje, d.cupos_disponibles, d.conductor, d.vehiculo,',
'           ''Ver detalle'' AS detalle',
'      FROM v_viajes_disponibles d',
'     WHERE (:P41_FECHA IS NULL OR d.fecha = TO_DATE(:P41_FECHA, ''YYYY-MM-DD''))',
'       AND (:P41_LOCALIDAD IS NULL OR EXISTS (',
'             SELECT 1 FROM parada p',
'              WHERE p.id_viaje = d.id_viaje AND p.id_localidad = :P41_LOCALIDAD))',
'     ORDER BY d.hora_estimada_salida'))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P41_FECHA,P41_LOCALIDAD'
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
,p_created_on=>wwv_flow_imp.dz('20261025223043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223601Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'E.LEAL849@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(7816919216756360075)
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
,p_internal_uid=>7816919216756360075
,p_created_on=>wwv_flow_imp.dz('20261025223043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223601Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'E.LEAL849@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7816923270656360097)
,p_db_column_name=>'CONDUCTOR'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Conductor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025223043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223043Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7816922474980360093)
,p_db_column_name=>'COSTO_VIAJE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Costo Viaje'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025223043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223043Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7816922848899360095)
,p_db_column_name=>'CUPOS_DISPONIBLES'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Cupos Disponibles'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025223043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223043Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7816921685705360090)
,p_db_column_name=>'DESTINO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Destino'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025223043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223043Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7816924052086360100)
,p_db_column_name=>'DETALLE'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Detalle'
,p_column_link=>'f?p=&APP_ID.:42:&SESSION.::&DEBUG.:42:P42_ID_VIAJE:#ID_VIAJE#'
,p_column_linktext=>'#DETALLE#'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025223043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223503Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7816920808334360086)
,p_db_column_name=>'HORA_ESTIMADA_SALIDA'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Hora Estimada Salida'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025223043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223043Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7816920496841360082)
,p_db_column_name=>'ID_VIAJE'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id Viaje'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025223043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223043Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7816922014348360091)
,p_db_column_name=>'LOCALIDADES'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Localidades'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025223043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223043Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7816921229836360088)
,p_db_column_name=>'PUNTO_ORIGEN_CONDUCTOR'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Punto Origen Conductor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025223043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223043Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(7816923675113360098)
,p_db_column_name=>'VEHICULO'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Vehiculo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025223043Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223043Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(7814504885966008567)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_VIAJE:HORA_ESTIMADA_SALIDA:PUNTO_ORIGEN_CONDUCTOR:DESTINO:LOCALIDADES:COSTO_VIAJE:CUPOS_DISPONIBLES:CONDUCTOR:VEHICULO:DETALLE'
,p_created_on=>wwv_flow_imp.dz('20261025223601Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223601Z')
,p_created_by=>'E.LEAL849@UNIANDES.EDU.CO'
,p_updated_by=>'E.LEAL849@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7797306712789906946)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025223503Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223503Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7797307000862906949)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(7797306712789906946)
,p_button_name=>'BUSCAR'
,p_static_id=>'buscar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Buscar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025223503Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223503Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7797306881132906947)
,p_name=>'P41_FECHA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7797306712789906946)
,p_prompt=>unistr('\00BFQu\00E9 d\00EDa viajas?')
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025223503Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223503Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7797306949819906948)
,p_name=>'P41_LOCALIDAD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7797306712789906946)
,p_prompt=>unistr('\00BFPor qu\00E9 zona te recogen?')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_LOCALIDADES	'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Todas -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025223503Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223503Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00042
begin
wwv_flow_imp_page.create_page(
 p_id=>42
,p_name=>'Detalle del viaje'
,p_alias=>'DETALLE-DEL-VIAJE'
,p_step_title=>'Detalle del viaje'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261025221835Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025233248Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7813455529113903993)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7612553292187957995)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025221835Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221835Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(7797304598508906924)
,p_name=>unistr('Informaci\00F3n del viaje')
,p_static_id=>unistr('informaci\00F3n-del-viaje')
,p_title=>unistr('Informaci\00F3n del viaje')
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT TO_CHAR(v.hora_estimada_salida, ''YYYY-MM-DD HH24:MI'') AS hora_salida,',
'           v.punto_origen_conductor AS origen, v.destino, v.ruta_general,',
'           v.costo_viaje AS costo, v.cupos_disponibles AS cupos,',
'           u.nombre || '' '' || u.apellido AS conductor, u.universidad,',
'           ve.marca || '' '' || ve.modelo || '' '' || ve.color || '' ('' || ve.placa || '')'' AS vehiculo',
'      FROM viaje v',
'      JOIN vehiculo ve ON ve.placa = v.placa_vehiculo',
'      JOIN usuario  u  ON u.documento_identidad = ve.documento_identidad_conductor',
'     WHERE v.id_viaje = :P42_ID_VIAJE'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P42_ID_VIAJE'
,p_lazy_loading=>false
,p_query_row_template=>2103943081508282569
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223814Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797305224052906931)
,p_query_column_id=>7
,p_column_alias=>'CONDUCTOR'
,p_column_display_sequence=>70
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025222907Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797305049815906929)
,p_query_column_id=>5
,p_column_alias=>'COSTO'
,p_column_display_sequence=>50
,p_column_heading=>'Costo'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797305112880906930)
,p_query_column_id=>6
,p_column_alias=>'CUPOS'
,p_column_display_sequence=>60
,p_column_heading=>'Cupos'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797304863585906927)
,p_query_column_id=>3
,p_column_alias=>'DESTINO'
,p_column_display_sequence=>30
,p_column_heading=>'Destino'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797304688045906925)
,p_query_column_id=>1
,p_column_alias=>'HORA_SALIDA'
,p_column_display_sequence=>10
,p_column_heading=>'Hora Salida'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797304711000906926)
,p_query_column_id=>2
,p_column_alias=>'ORIGEN'
,p_column_display_sequence=>20
,p_column_heading=>'Origen'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797304956659906928)
,p_query_column_id=>4
,p_column_alias=>'RUTA_GENERAL'
,p_column_display_sequence=>40
,p_column_heading=>'Ruta General'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797305392731906932)
,p_query_column_id=>8
,p_column_alias=>'UNIVERSIDAD'
,p_column_display_sequence=>80
,p_column_heading=>'Universidad'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025222907Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797305436234906933)
,p_query_column_id=>9
,p_column_alias=>'VEHICULO'
,p_column_display_sequence=>90
,p_column_heading=>'Vehiculo'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025222907Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7797305968894906938)
,p_plug_name=>'Pide tu cupo'
,p_static_id=>'pide-tu-cupo'
,p_title=>'Pide tu cupo'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_required_role=>wwv_flow_imp.id(7615255180630133707)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(7797305684465906935)
,p_name=>'Puntos de recogida'
,p_static_id=>'puntos-de-recogida'
,p_title=>'Puntos de recogida'
,p_template=>4075786578761660127
,p_display_sequence=>30
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT p.direccion, l.nombre AS localidad',
'      FROM parada p JOIN localidad l ON l.id_localidad = p.id_localidad',
'     WHERE p.id_viaje = :P42_ID_VIAJE',
'     ORDER BY p.id_parada'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P42_ID_VIAJE'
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
,p_created_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_on=>wwv_flow_imp.dz('20261025222907Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797305717180906936)
,p_query_column_id=>1
,p_column_alias=>'DIRECCION'
,p_column_display_sequence=>10
,p_column_heading=>'Direccion'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025222907Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797305873362906937)
,p_query_column_id=>2
,p_column_alias=>'LOCALIDAD'
,p_column_display_sequence=>20
,p_column_heading=>'Localidad'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025222907Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7797306397148906942)
,p_plug_name=>unistr('\00BFQuieres reservar?')
,p_static_id=>'quieres-reservar'
,p_title=>unistr('\00BFQuieres reservar?')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>unistr('Inicia sesi\00F3n como pasajero para pedir un cupo en este viaje.')
,p_plug_display_condition_type=>'USER_IS_PUBLIC_USER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7797306461373906943)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(7797306397148906942)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>unistr('Iniciar sesi\00F3n')
,p_button_redirect_url=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7797306294317906941)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(7797305968894906938)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Pedir cupo'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(7797306642464906945)
,p_branch_action=>'f?p=&APP_ID.:43:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(7797306294317906941)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_on=>wwv_flow_imp.dz('20261025233248Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7797306009261906939)
,p_name=>'P42_ID_PARADA'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7797305968894906938)
,p_prompt=>unistr('\00BFD\00F3nde te recogemos?')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'        SELECT p.direccion || '' - '' || l.nombre d, p.id_parada r',
'          FROM parada p JOIN localidad l ON l.id_localidad = p.id_localidad',
'         WHERE p.id_viaje = :P42_ID_VIAJE',
'         ORDER BY p.id_parada'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7797306190217906940)
,p_name=>'P42_ID_SOLICITUD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7797305968894906938)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7797304489298906923)
,p_name=>'P42_ID_VIAJE'
,p_item_sequence=>10
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7797306566543906944)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'NewPedir cupo'
,p_static_id=>'newpedir-cupo'
,p_process_sql_clob=>'    wa_pkg.solicitar_cupo(:G_ID_USUARIO, :P42_ID_PARADA, :P42_ID_SOLICITUD);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7797306294317906941)
,p_process_success_message=>unistr('Tu solicitud ya le lleg\00F3 al conductor. Te avisaremos cuando la responda.')
,p_internal_uid=>7797306566543906944
,p_created_on=>wwv_flow_imp.dz('20261025222906Z')
,p_updated_on=>wwv_flow_imp.dz('20261025222906Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00043
begin
wwv_flow_imp_page.create_page(
 p_id=>43
,p_name=>'Mis solicitudes'
,p_alias=>'MIS-SOLICITUDES'
,p_step_title=>'Mis solicitudes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615255180630133707)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261025232405Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025232905Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7823326964961680342)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7612553292187957995)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025232405Z')
,p_updated_on=>wwv_flow_imp.dz('20261025232405Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(7818048928642059138)
,p_name=>'Mis solicitudes'
,p_static_id=>'mis-solicitudes'
,p_title=>'Mis solicitudes'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT s.id_solicitud,',
'       TO_CHAR(v.hora_estimada_salida, ''YYYY-MM-DD HH24:MI'') AS salida,',
'       uc.nombre || '' '' || uc.apellido AS conductor,',
'       p.direccion || '' - '' || l.nombre AS punto_recogida,',
'       v.costo_viaje AS costo, s.estado_solicitud AS estado, v.estado_viaje,',
'       CASE WHEN s.estado_solicitud IN (''PENDIENTE'', ''ACEPTADA'') THEN ''Cancelar'' END AS accion',
'  FROM solicitud s',
'  JOIN parada    p  ON p.id_parada    = s.id_parada',
'  JOIN localidad l  ON l.id_localidad = p.id_localidad',
'  JOIN viaje     v  ON v.id_viaje     = p.id_viaje',
'  JOIN vehiculo  ve ON ve.placa       = v.placa_vehiculo',
'  JOIN usuario   uc ON uc.documento_identidad = ve.documento_identidad_conductor',
' WHERE s.documento_identidad_pasajero = :G_ID_USUARIO',
' ORDER BY v.hora_estimada_salida DESC'))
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
,p_created_on=>wwv_flow_imp.dz('20261025232905Z')
,p_updated_on=>wwv_flow_imp.dz('20261025232905Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818049790864059146)
,p_query_column_id=>8
,p_column_alias=>'ACCION'
,p_column_display_sequence=>80
,p_column_heading=>'Accion'
,p_column_link=>'f?p=&APP_ID.:44:&SESSION.::&DEBUG.:44:P44_ID_SOLICITUD:#ID_SOLICITUD#'
,p_column_linktext=>'#ACCION#'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025232905Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818049244101059141)
,p_query_column_id=>3
,p_column_alias=>'CONDUCTOR'
,p_column_display_sequence=>30
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025232905Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818049443640059143)
,p_query_column_id=>5
,p_column_alias=>'COSTO'
,p_column_display_sequence=>50
,p_column_heading=>'Costo'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025232905Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818049592975059144)
,p_query_column_id=>6
,p_column_alias=>'ESTADO'
,p_column_display_sequence=>60
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025232905Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818049617744059145)
,p_query_column_id=>7
,p_column_alias=>'ESTADO_VIAJE'
,p_column_display_sequence=>70
,p_column_heading=>'Estado Viaje'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025232905Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818049058153059139)
,p_query_column_id=>1
,p_column_alias=>'ID_SOLICITUD'
,p_column_display_sequence=>10
,p_column_heading=>'Id Solicitud'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025232905Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818049327667059142)
,p_query_column_id=>4
,p_column_alias=>'PUNTO_RECOGIDA'
,p_column_display_sequence=>40
,p_column_heading=>'Punto Recogida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025232905Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7818049109803059140)
,p_query_column_id=>2
,p_column_alias=>'SALIDA'
,p_column_display_sequence=>20
,p_column_heading=>'Salida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025232905Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(7818049859226059147)
,p_name=>'Refrescar al cerrar'
,p_static_id=>'refrescar-al-cerrar'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(7818048928642059138)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261025232905Z')
,p_updated_on=>wwv_flow_imp.dz('20261025232905Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(7818049946487059148)
,p_event_id=>wwv_flow_imp.id(7818049859226059147)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(7818048928642059138)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025232905Z')
,p_updated_on=>wwv_flow_imp.dz('20261025232905Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00044
begin
wwv_flow_imp_page.create_page(
 p_id=>44
,p_name=>'Cancelar solicitud'
,p_alias=>'CANCELAR-SOLICITUD'
,p_page_mode=>'MODAL'
,p_step_title=>'Cancelar solicitud'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615255180630133707)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261025232022Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025232329Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7818048448538059133)
,p_plug_name=>'Cancelar reserva'
,p_static_id=>'cancelar-reserva'
,p_title=>'Cancelar reserva'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>unistr('\00BFSeguro que quieres cancelar esta reserva?')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025232329Z')
,p_updated_on=>wwv_flow_imp.dz('20261025232329Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7818048623780059135)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(7818048448538059133)
,p_button_name=>'CONFIRMAR'
,p_static_id=>'confirmar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('S\00ED, cancelar')
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025232329Z')
,p_updated_on=>wwv_flow_imp.dz('20261025232329Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7818048502320059134)
,p_name=>'P44_ID_SOLICITUD'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7818048448538059133)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025232329Z')
,p_updated_on=>wwv_flow_imp.dz('20261025232329Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7818048725828059136)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cancelar'
,p_static_id=>'cancelar'
,p_process_sql_clob=>'    wa_pkg.cancelar_solicitud(:G_ID_USUARIO, :P44_ID_SOLICITUD);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7818048623780059135)
,p_process_success_message=>unistr('Tu reserva qued\00F3 cancelada.')
,p_internal_uid=>7818048725828059136
,p_created_on=>wwv_flow_imp.dz('20261025232329Z')
,p_updated_on=>wwv_flow_imp.dz('20261025232329Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7818048846897059137)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Cerrar ventana'
,p_static_id=>'cerrar-ventana'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(7818048623780059135)
,p_internal_uid=>7818048846897059137
,p_created_on=>wwv_flow_imp.dz('20261025232329Z')
,p_updated_on=>wwv_flow_imp.dz('20261025232329Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00050
begin
wwv_flow_imp_page.create_page(
 p_id=>50
,p_name=>'Demanda por localidad'
,p_alias=>'DEMANDA-POR-LOCALIDAD'
,p_step_title=>'Demanda por localidad'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615312548459138201)
,p_protection_level=>'C'
,p_page_component_map=>'04'
,p_created_on=>wwv_flow_imp.dz('20261025211255Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025211656Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7796891178441509995)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7612553292187957995)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025211255Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211255Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7796892462019510279)
,p_plug_name=>'Demanda por localidad'
,p_static_id=>'demanda-por-localidad'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261025211258Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211656Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(7796892768131510280)
,p_region_id=>wwv_flow_imp.id(7796892462019510279)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261025211258Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211656Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(7796894487670510283)
,p_chart_id=>wwv_flow_imp.id(7796892768131510280)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT l.nombre, COUNT(s.id_solicitud) AS cantidad_solicitudes',
'      FROM solicitud s',
'     INNER JOIN parada p    ON p.id_parada = s.id_parada',
'     INNER JOIN localidad l ON p.id_localidad = l.id_localidad',
'     WHERE (:P50_FECHA_INICIO IS NULL OR s.fecha_solicitud >= TO_DATE(:P50_FECHA_INICIO, ''YYYY-MM-DD''))',
'       AND (:P50_FECHA_FIN    IS NULL OR s.fecha_solicitud <  TO_DATE(:P50_FECHA_FIN, ''YYYY-MM-DD'') + 1)',
'     GROUP BY l.nombre',
'     ORDER BY cantidad_solicitudes DESC'))
,p_ajax_items_to_submit=>'P50_FECHA_INICIO,P50_FECHA_FIN'
,p_items_value_column_name=>'CANTIDAD_SOLICITUDES'
,p_group_short_desc_column_name=>'NOMBRE'
,p_items_label_column_name=>'NOMBRE'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261025211258Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211656Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7796893239218510281)
,p_chart_id=>wwv_flow_imp.id(7796892768131510280)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261025211258Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211258Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7796893814473510282)
,p_chart_id=>wwv_flow_imp.id(7796892768131510280)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261025211258Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211258Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7617680974007791148)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025211656Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211656Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7797302255045906901)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(7617680974007791148)
,p_button_name=>'CONSULTAR'
,p_static_id=>'consultar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Consultar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025211656Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211656Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617681156858791150)
,p_name=>'P50_FECHA_FIN'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7617680974007791148)
,p_prompt=>'Hasta'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025211656Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211656Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7617681035368791149)
,p_name=>'P50_FECHA_INICIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7617680974007791148)
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025211656Z')
,p_updated_on=>wwv_flow_imp.dz('20261025211656Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00051
begin
wwv_flow_imp_page.create_page(
 p_id=>51
,p_name=>'Ingresos por localidad'
,p_alias=>'INGRESOS-POR-LOCALIDAD'
,p_step_title=>'Ingresos por localidad'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615312548459138201)
,p_protection_level=>'C'
,p_page_component_map=>'04'
,p_created_on=>wwv_flow_imp.dz('20261025212138Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025212427Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15597427861350072554)
,p_plug_name=>'Ingresos estimados por localidad'
,p_static_id=>'demanda-por-localidad'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261025212138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025212427Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(7800536994460562313)
,p_region_id=>wwv_flow_imp.id(15597427861350072554)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261025212138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025212427Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(7800538663379562320)
,p_chart_id=>wwv_flow_imp.id(7800536994460562313)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Ingresos'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT l.nombre, SUM(v.costo_viaje) AS ingresos_totales_estim',
'      FROM viaje v',
'     INNER JOIN parada p    ON v.id_viaje = p.id_viaje',
'     INNER JOIN localidad l ON p.id_localidad = l.id_localidad',
'     INNER JOIN solicitud s ON s.id_parada = p.id_parada',
'     WHERE s.estado_solicitud = ''ACEPTADA''',
'       AND v.estado_viaje <> ''CANCELADO''',
'       AND (:P51_FECHA_INICIO IS NULL OR s.fecha_solicitud >= TO_DATE(:P51_FECHA_INICIO, ''YYYY-MM-DD''))',
'       AND (:P51_FECHA_FIN    IS NULL OR s.fecha_solicitud <  TO_DATE(:P51_FECHA_FIN, ''YYYY-MM-DD'') + 1)',
'     GROUP BY l.nombre',
'     ORDER BY ingresos_totales_estim DESC'))
,p_ajax_items_to_submit=>'P51_FECHA_INICIO,P51_FECHA_FIN'
,p_items_value_column_name=>'INGRESOS_TOTALES_ESTIM'
,p_group_short_desc_column_name=>'NOMBRE'
,p_items_label_column_name=>'NOMBRE'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261025212138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025212427Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7800537429867562315)
,p_chart_id=>wwv_flow_imp.id(7800536994460562313)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261025212138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025212138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7800538067902562316)
,p_chart_id=>wwv_flow_imp.id(7800536994460562313)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261025212138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025212138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15418216373338353423)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025212138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025212138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7800539881505562322)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(15418216373338353423)
,p_button_name=>'CONSULTAR'
,p_static_id=>'consultar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Consultar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025212138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025212138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15418221383910353473)
,p_name=>'P51_FECHA_FIN'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(15418216373338353423)
,p_prompt=>'Hasta'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025212138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025212138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15418221262420353472)
,p_name=>'P51_FECHA_INICIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15418216373338353423)
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025212138Z')
,p_updated_on=>wwv_flow_imp.dz('20261025212138Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00052
begin
wwv_flow_imp_page.create_page(
 p_id=>52
,p_name=>'Viajes por conductor'
,p_alias=>'VIAJES-POR-CONDUCTOR'
,p_step_title=>'Viajes por conductor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615312548459138201)
,p_protection_level=>'C'
,p_page_component_map=>'04'
,p_created_on=>wwv_flow_imp.dz('20261025213021Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025213724Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15598906211382124879)
,p_plug_name=>'Viajes completados por conductor y mes'
,p_static_id=>'demanda-por-localidad'
,p_title=>'Viajes completados por conductor y mes'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261025213021Z')
,p_updated_on=>wwv_flow_imp.dz('20261025213724Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(7802015596071614652)
,p_region_id=>wwv_flow_imp.id(15598906211382124879)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261025213021Z')
,p_updated_on=>wwv_flow_imp.dz('20261025213724Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(7802017267046614654)
,p_chart_id=>wwv_flow_imp.id(7802015596071614652)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Viajes'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT u.nombre || '' '' || u.apellido               AS conductor,',
'           TO_CHAR(v.hora_estimada_salida, ''YYYY-MM'')   AS mes,',
'           COUNT(DISTINCT v.id_viaje)                   AS viajes',
'      FROM viaje v',
'     INNER JOIN vehiculo ve ON v.placa_vehiculo = ve.placa',
'     INNER JOIN usuario u   ON ve.documento_identidad_conductor = u.documento_identidad',
'     INNER JOIN parada p    ON v.id_viaje = p.id_viaje',
'     INNER JOIN localidad l ON p.id_localidad = l.id_localidad',
'     WHERE v.estado_viaje = ''COMPLETADO''',
'       AND (:P52_CONDUCTOR IS NULL OR u.documento_identidad = :P52_CONDUCTOR)',
'       AND (:P52_LOCALIDAD IS NULL OR l.id_localidad = :P52_LOCALIDAD)',
'       AND (:P52_FECHA_INICIO IS NULL OR v.hora_estimada_salida >= TO_DATE(:P52_FECHA_INICIO, ''YYYY-MM-DD''))',
'       AND (:P52_FECHA_FIN    IS NULL OR v.hora_estimada_salida <  TO_DATE(:P52_FECHA_FIN, ''YYYY-MM-DD'') + 1)',
'     GROUP BY u.nombre || '' '' || u.apellido, TO_CHAR(v.hora_estimada_salida, ''YYYY-MM'')',
'     ORDER BY mes, conductor'))
,p_ajax_items_to_submit=>'P52_CONDUCTOR,P52_LOCALIDAD,P52_FECHA_INICIO,P52_FECHA_FIN'
,p_series_name_column_name=>'CONDUCTOR'
,p_items_value_column_name=>'VIAJES'
,p_items_label_column_name=>'MES'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261025213021Z')
,p_updated_on=>wwv_flow_imp.dz('20261025213724Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7802016059084614652)
,p_chart_id=>wwv_flow_imp.id(7802015596071614652)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261025213021Z')
,p_updated_on=>wwv_flow_imp.dz('20261025213021Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7802016659738614653)
,p_chart_id=>wwv_flow_imp.id(7802015596071614652)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261025213021Z')
,p_updated_on=>wwv_flow_imp.dz('20261025213021Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15419694723370405748)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025213022Z')
,p_updated_on=>wwv_flow_imp.dz('20261025213022Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7802018382788614657)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(15419694723370405748)
,p_button_name=>'CONSULTAR'
,p_static_id=>'consultar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Consultar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261025213022Z')
,p_updated_on=>wwv_flow_imp.dz('20261025213022Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7797302397235906902)
,p_name=>'P52_CONDUCTOR'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(15419694723370405748)
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_CONDUCTORES'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Todos -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025213724Z')
,p_updated_on=>wwv_flow_imp.dz('20261025213724Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15419699924542405809)
,p_name=>'P52_FECHA_FIN'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(15419694723370405748)
,p_prompt=>'Hasta'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025213022Z')
,p_updated_on=>wwv_flow_imp.dz('20261025213022Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15419699803052405808)
,p_name=>'P52_FECHA_INICIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15419694723370405748)
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025213022Z')
,p_updated_on=>wwv_flow_imp.dz('20261025213022Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7797302451406906903)
,p_name=>'P52_LOCALIDAD'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(15419694723370405748)
,p_prompt=>'Localidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_LOCALIDADES	'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Todas -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025213724Z')
,p_updated_on=>wwv_flow_imp.dz('20261025213724Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00060
begin
wwv_flow_imp_page.create_page(
 p_id=>60
,p_name=>'Mi tablero de conductor'
,p_alias=>'MI-TABLERO-DE-CONDUCTOR'
,p_step_title=>'Mi tablero de conductor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261025214617Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025215004Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7805373943089093516)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(7612553292187957995)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261025214617Z')
,p_updated_on=>wwv_flow_imp.dz('20261025214617Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(7797302565498906904)
,p_name=>'Mis indicadores'
,p_static_id=>'mis-indicadores'
,p_title=>'Mis indicadores'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-BadgeList--large:t-BadgeList--fixed:t-BadgeList--circular'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT COUNT(*)                                 AS "Viajes completados",',
'           NVL(SUM(x.pasajeros), 0)                 AS "Pasajeros transportados",',
'           ROUND(NVL(SUM(x.minutos), 0) / 60, 1)    AS "Horas al volante",',
'           NVL(SUM(x.costo_viaje * x.pasajeros), 0) AS "Ingresos ($)",',
'           NVL(SUM(x.distancia_km), 0)              AS "Km recorridos"',
'      FROM (SELECT v.id_viaje, v.costo_viaje, v.distancia_km,',
'                   (CAST(v.hora_llegada AS DATE) - CAST(v.hora_estimada_salida AS DATE)) * 24 * 60 AS minutos,',
'                   (SELECT COUNT(*) FROM solicitud s JOIN parada p ON p.id_parada = s.id_parada',
'                     WHERE p.id_viaje = v.id_viaje AND s.estado_solicitud = ''ACEPTADA'') AS pasajeros',
'              FROM viaje v',
'              JOIN vehiculo ve ON ve.placa = v.placa_vehiculo',
'             WHERE ve.documento_identidad_conductor = :G_ID_USUARIO',
'               AND v.estado_viaje = ''COMPLETADO'') x'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2108071605011515574
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025214839Z')
,p_updated_on=>wwv_flow_imp.dz('20261025214839Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797302802213906907)
,p_query_column_id=>3
,p_column_alias=>'Horas al volante'
,p_column_display_sequence=>30
,p_column_heading=>'Horas Al Volante'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025214839Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797302948105906908)
,p_query_column_id=>4
,p_column_alias=>'Ingresos ($)'
,p_column_display_sequence=>40
,p_column_heading=>'Ingresos ($)'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025214839Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797303014342906909)
,p_query_column_id=>5
,p_column_alias=>'Km recorridos'
,p_column_display_sequence=>50
,p_column_heading=>'Km Recorridos'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025214839Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797302765575906906)
,p_query_column_id=>2
,p_column_alias=>'Pasajeros transportados'
,p_column_display_sequence=>20
,p_column_heading=>'Pasajeros Transportados'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025214839Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797302600804906905)
,p_query_column_id=>1
,p_column_alias=>'Viajes completados'
,p_column_display_sequence=>10
,p_column_heading=>'Viajes Completados'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025214839Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7797303179963906910)
,p_plug_name=>'Mis ingresos por mes'
,p_static_id=>'mis-ingresos-por-mes'
,p_title=>'Mis ingresos por mes'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261025215004Z')
,p_updated_on=>wwv_flow_imp.dz('20261025215004Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(7797303299174906911)
,p_region_id=>wwv_flow_imp.id(7797303179963906910)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261025215004Z')
,p_updated_on=>wwv_flow_imp.dz('20261025215004Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(7797303335449906912)
,p_chart_id=>wwv_flow_imp.id(7797303299174906911)
,p_static_id=>'ingresos'
,p_seq=>10
,p_name=>'Ingresos'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT TO_CHAR(v.hora_estimada_salida, ''YYYY-MM'') AS mes,',
'           SUM(v.costo_viaje)                          AS ingresos',
'      FROM viaje v',
'      JOIN vehiculo  ve ON ve.placa    = v.placa_vehiculo',
'      JOIN parada    p  ON p.id_viaje  = v.id_viaje',
'      JOIN solicitud s  ON s.id_parada = p.id_parada AND s.estado_solicitud = ''ACEPTADA''',
'     WHERE ve.documento_identidad_conductor = :G_ID_USUARIO',
'       AND v.estado_viaje = ''COMPLETADO''',
'     GROUP BY TO_CHAR(v.hora_estimada_salida, ''YYYY-MM'')',
'     ORDER BY mes'))
,p_items_value_column_name=>'INGRESOS'
,p_items_label_column_name=>'MES'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261025215004Z')
,p_updated_on=>wwv_flow_imp.dz('20261025215004Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7797303472054906913)
,p_chart_id=>wwv_flow_imp.id(7797303299174906911)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261025215004Z')
,p_updated_on=>wwv_flow_imp.dz('20261025215004Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7797303509605906914)
,p_chart_id=>wwv_flow_imp.id(7797303299174906911)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261025215004Z')
,p_updated_on=>wwv_flow_imp.dz('20261025215004Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00061
begin
wwv_flow_imp_page.create_page(
 p_id=>61
,p_name=>'Mi tablero de pasajero'
,p_alias=>'MI-TABLERO-DE-PASAJERO'
,p_step_title=>'Mi tablero de pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615255180630133707)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261025215522Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025220255Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(15603062881096054906)
,p_name=>'Mis indicadores'
,p_static_id=>'mis-indicadores'
,p_title=>'Mis indicadores'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-BadgeList--large:t-BadgeList--fixed:t-BadgeList--circular'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT a.viajes_tomados,',
'       a.total_gastado,',
'       a.distancia_promedio_km,',
'       a.tiempo_promedio_min,',
'       z.zona_mas_solicitada',
'  FROM (SELECT COUNT(*)                      AS viajes_tomados,',
'               NVL(SUM(v.costo_viaje), 0)    AS total_gastado,',
'               ROUND(AVG(v.distancia_km), 1) AS distancia_promedio_km,',
'               ROUND(AVG((CAST(v.hora_llegada AS DATE) - CAST(v.hora_estimada_salida AS DATE)) * 24 * 60), 0)',
'                                             AS tiempo_promedio_min',
'          FROM solicitud s',
'          JOIN parada p ON p.id_parada = s.id_parada',
'          JOIN viaje  v ON v.id_viaje  = p.id_viaje',
'         WHERE s.documento_identidad_pasajero = :G_ID_USUARIO',
'           AND s.estado_solicitud = ''ACEPTADA''',
'           AND v.estado_viaje = ''COMPLETADO'') a',
' CROSS JOIN',
'       (SELECT MAX(t.nombre) KEEP (DENSE_RANK FIRST ORDER BY t.cnt DESC) AS zona_mas_solicitada',
'          FROM (SELECT l.nombre, COUNT(*) AS cnt',
'                  FROM solicitud s2',
'                  JOIN parada    p2 ON p2.id_parada   = s2.id_parada',
'                  JOIN localidad l  ON l.id_localidad = p2.id_localidad',
'                 WHERE s2.documento_identidad_pasajero = :G_ID_USUARIO',
'                 GROUP BY l.nombre) t) z'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2108071605011515574
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261025215522Z')
,p_updated_on=>wwv_flow_imp.dz('20261025220255Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797303886975906917)
,p_query_column_id=>3
,p_column_alias=>'DISTANCIA_PROMEDIO_KM'
,p_column_display_sequence=>30
,p_column_heading=>'Distancia Promedio Km'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025220255Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797303977864906918)
,p_query_column_id=>4
,p_column_alias=>'TIEMPO_PROMEDIO_MIN'
,p_column_display_sequence=>40
,p_column_heading=>'Tiempo Promedio Min'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025220255Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797303791917906916)
,p_query_column_id=>2
,p_column_alias=>'TOTAL_GASTADO'
,p_column_display_sequence=>20
,p_column_heading=>'Total Gastado'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025220255Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797303661758906915)
,p_query_column_id=>1
,p_column_alias=>'VIAJES_TOMADOS'
,p_column_display_sequence=>10
,p_column_heading=>'Viajes Tomados'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025220255Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(7797304018123906919)
,p_query_column_id=>5
,p_column_alias=>'ZONA_MAS_SOLICITADA'
,p_column_display_sequence=>50
,p_column_heading=>'Zona Mas Solicitada'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261025220255Z')
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15603063495561054912)
,p_plug_name=>'Mis solicitudes por localidad'
,p_static_id=>'mis-ingresos-por-mes'
,p_title=>'Mis solicitudes por localidad'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261025215522Z')
,p_updated_on=>wwv_flow_imp.dz('20261025220255Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(7805764644165148039)
,p_region_id=>wwv_flow_imp.id(15603063495561054912)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261025215522Z')
,p_updated_on=>wwv_flow_imp.dz('20261025220255Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(7805769241470148046)
,p_chart_id=>wwv_flow_imp.id(7805764644165148039)
,p_static_id=>'ingresos'
,p_seq=>10
,p_name=>'Solicitudes'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    SELECT l.nombre AS localidad, COUNT(*) AS solicitudes',
'      FROM solicitud s',
'      JOIN parada    p ON p.id_parada   = s.id_parada',
'      JOIN localidad l ON l.id_localidad = p.id_localidad',
'     WHERE s.documento_identidad_pasajero = :G_ID_USUARIO',
'     GROUP BY l.nombre',
'     ORDER BY solicitudes DESC'))
,p_items_value_column_name=>'SOLICITUDES'
,p_items_label_column_name=>'LOCALIDAD'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261025215522Z')
,p_updated_on=>wwv_flow_imp.dz('20261025220255Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7805766340657148042)
,p_chart_id=>wwv_flow_imp.id(7805764644165148039)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261025215522Z')
,p_updated_on=>wwv_flow_imp.dz('20261025215522Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(7805767196838148043)
,p_chart_id=>wwv_flow_imp.id(7805764644165148039)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261025215522Z')
,p_updated_on=>wwv_flow_imp.dz('20261025215522Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00070
begin
wwv_flow_imp_page.create_page(
 p_id=>70
,p_name=>unistr('Rese\00F1as de conductores')
,p_alias=>'RESENAS-70'
,p_step_title=>unistr('Rese\00F1as de conductores')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000001)
,p_plug_name=>'Buscar conductor'
,p_static_id=>'buscar-conductor'
,p_title=>'Buscar conductor'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000018)
,p_plug_name=>unistr('Paginaci\00F3n')
,p_static_id=>unistr('paginaci\00F3n')
,p_title=>unistr('Paginaci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>900
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(8810000000000000008)
,p_name=>unistr('Rese\00F1as publicadas')
,p_static_id=>unistr('rese\00F1as-publicadas')
,p_title=>unistr('Rese\00F1as publicadas')
,p_template=>4075786578761660127
,p_display_sequence=>36
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select wa_mongo.fecha(fecha_creacion) "Fecha",',
unistr('       rpad(''\2605'', calificacion, ''\2605'') || rpad(''\2606'', 5 - calificacion, ''\2606'') "Calificaci\00F3n",'),
'       comentario "Comentario", pasajero "Pasajero",',
unistr('       case when destacada = ''S\00ED'' then ''\2605 Destacada'' end "Destacada",'),
unistr('       respuesta "Respuesta del conductor", votos_utiles "Votos \00FAtiles",'),
unistr('       ''Marcar \00FAtil'' util, id'),
'  from json_table(wa_mongo.get(''/api/conductores/'' || :P70_CONDUCTOR || ''/resenas?orden='' || nvl(:P70_ORDEN,''fecha'') || ''&pagina='' || nvl(:P70_PAGINA,1) || ''&tam=5''), ''$.items[*]''',
'         columns (',
'           id varchar2(30) path ''$.id'',',
'           fecha_creacion varchar2(40) path ''$.fecha_creacion'',',
'           calificacion number path ''$.calificacion'',',
'           comentario varchar2(1000) path ''$.comentario'',',
'           pasajero varchar2(200) path ''$.pasajero'',',
'           votos_utiles number path ''$.votos_utiles'',',
'           destacada varchar2(5) path ''$.destacada'',',
'           respuesta varchar2(1000) path ''$.respuesta''))',
' where :P70_CONDUCTOR is not null'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>unistr('Seleccione un conductor para ver sus rese\00F1as.')
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000010)
,p_query_column_id=>2
,p_column_alias=>unistr('Calificaci\00F3n')
,p_column_display_sequence=>20
,p_column_heading=>unistr('Calificaci\00F3n')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000011)
,p_query_column_id=>3
,p_column_alias=>'Comentario'
,p_column_display_sequence=>30
,p_column_heading=>'Comentario'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000013)
,p_query_column_id=>5
,p_column_alias=>'Destacada'
,p_column_display_sequence=>50
,p_column_heading=>'Destacada'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000009)
,p_query_column_id=>1
,p_column_alias=>'Fecha'
,p_column_display_sequence=>10
,p_column_heading=>'Fecha'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000017)
,p_query_column_id=>9
,p_column_alias=>'ID'
,p_column_display_sequence=>90
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000012)
,p_query_column_id=>4
,p_column_alias=>'Pasajero'
,p_column_display_sequence=>40
,p_column_heading=>'Pasajero'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000014)
,p_query_column_id=>6
,p_column_alias=>'Respuesta del conductor'
,p_column_display_sequence=>60
,p_column_heading=>'Respuesta del conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000016)
,p_query_column_id=>8
,p_column_alias=>'UTIL'
,p_column_display_sequence=>80
,p_column_heading=>unistr('\00BFTe sirvi\00F3?')
,p_column_link=>'f?p=&APP_ID.:70:&SESSION.:UTIL:&DEBUG.::P70_VOTO_ID:#ID#'
,p_column_linktext=>'#UTIL#'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000015)
,p_query_column_id=>7
,p_column_alias=>unistr('Votos \00FAtiles')
,p_column_display_sequence=>70
,p_column_heading=>unistr('Votos \00FAtiles')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000019)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000018)
,p_button_name=>'ANTERIOR'
,p_static_id=>'anterior'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>unistr('\00AB Anterior')
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000020)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000018)
,p_button_name=>'SIGUIENTE'
,p_static_id=>'siguiente'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>unistr('Siguiente \00BB')
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(8810000000000000024)
,p_branch_name=>'Ir'
,p_branch_action=>'f?p=&APP_ID.:70:&SESSION.::&DEBUG.:::'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000002)
,p_name=>'P70_CONDUCTOR'
,p_item_sequence=>21
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000001)
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('select nombre || '' \2013 '' || universidad d, documento_identidad r'),
'  from json_table(wa_mongo.get(''/api/catalogos/conductores''), ''$.items[*]''',
'       columns (documento_identidad number path ''$.documento_identidad'', nombre varchar2(200) path ''$.nombre'',',
'                universidad varchar2(200) path ''$.universidad''))',
' order by 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione un conductor -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'SUBMIT')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000003)
,p_name=>'P70_ORDEN'
,p_item_sequence=>22
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000001)
,p_item_default=>'fecha'
,p_prompt=>'Ordenar por'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>unistr('STATIC2:M\00E1s recientes;fecha,M\00E1s \00FAtiles;utilidad')
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '6',
  'page_action_on_selection', 'SUBMIT')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000004)
,p_name=>'P70_PAGINA'
,p_item_sequence=>23
,p_item_default=>'1'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000005)
,p_name=>'P70_PAGINAS'
,p_item_sequence=>24
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000006)
,p_name=>'P70_RESUMEN'
,p_item_sequence=>25
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000001)
,p_prompt=>'Resumen'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000007)
,p_name=>'P70_VOTO_ID'
,p_item_sequence=>26
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000023)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Paginar'
,p_static_id=>'paginar'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  if :REQUEST = ''ANTERIOR'' then :P70_PAGINA := greatest(nvl(:P70_PAGINA,1) - 1, 1);',
'  elsif :REQUEST = ''SIGUIENTE'' then :P70_PAGINA := least(nvl(:P70_PAGINA,1) + 1, greatest(nvl(:P70_PAGINAS,1),1));',
'  else :P70_PAGINA := 1;',
'  end if;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>8810000000000000023
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000022)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Resumen'
,p_static_id=>'resumen'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare l clob;',
'begin',
'  if :P70_CONDUCTOR is not null then',
'    l := wa_mongo.get(''/api/conductores/'' || :P70_CONDUCTOR || ''/resenas?orden='' || nvl(:P70_ORDEN,''fecha'') || ''&pagina='' || nvl(:P70_PAGINA,1) || ''&tam=5'');',
'    :P70_PAGINAS := nvl(json_value(l, ''$.paginas''), 1);',
unistr('    :P70_RESUMEN := ''Calificaci\00F3n promedio: '' || nvl(json_value(l, ''$.promedio''), ''-'') || '' / 5   \00B7   '''),
unistr('                    || json_value(l, ''$.total'') || '' rese\00F1as publicadas   \00B7   P\00E1gina '' || nvl(:P70_PAGINA,1)'),
'                    || '' de '' || greatest(nvl(:P70_PAGINAS,1),1);',
'  else',
'    :P70_RESUMEN := null;',
'  end if;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>8810000000000000022
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000021)
,p_process_sequence=>5
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Voto \00FAtil')
,p_static_id=>unistr('voto-\00FAtil')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  if :P70_VOTO_ID is not null then',
'    apex_application.g_print_success_message := wa_mongo.enviar(''POST'', ''/api/resenas/'' || :P70_VOTO_ID || ''/util'');',
'    :P70_VOTO_ID := null;',
'  end if;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_when=>'v(''REQUEST'') = ''UTIL'''
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>8810000000000000021
);
end;
/
prompt --application/pages/page_00071
begin
wwv_flow_imp_page.create_page(
 p_id=>71
,p_name=>unistr('Crear rese\00F1a')
,p_alias=>'RESENAS-71'
,p_step_title=>unistr('Crear rese\00F1a')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615255180630133707)
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000025)
,p_plug_name=>unistr('Rese\00F1ar un recorrido completado')
,p_static_id=>unistr('rese\00F1ar-un-recorrido-completado')
,p_title=>unistr('Rese\00F1ar un recorrido completado')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000029)
,p_button_sequence=>100
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000025)
,p_button_name=>'CREAR'
,p_static_id=>'crear'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Publicar rese\00F1a')
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(8810000000000000031)
,p_branch_name=>'Ir'
,p_branch_action=>'f?p=&APP_ID.:72:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(8810000000000000029)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000027)
,p_name=>'P71_CALIFICACION'
,p_is_required=>true
,p_item_sequence=>22
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000025)
,p_prompt=>unistr('Calificaci\00F3n')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>unistr('STATIC2:\2605 1;1,\2605\2605 2;2,\2605\2605\2605 3;3,\2605\2605\2605\2605 4;4,\2605\2605\2605\2605\2605 5;5')
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '6',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000028)
,p_name=>'P71_COMENTARIO'
,p_is_required=>true
,p_item_sequence=>23
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000025)
,p_prompt=>'Comentario'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>1000
,p_cHeight=>4
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'Y',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000026)
,p_name=>'P71_VIAJE'
,p_is_required=>true
,p_item_sequence=>21
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000025)
,p_prompt=>'Recorrido'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('select to_char(wa_mongo.fecha(hora_salida),''DD/MM/YYYY HH24:MI'') || '' \2013 '' || conductor_nombre || '' (sale de '' || origen || '')'' d,'),
'       id_viaje r',
'  from json_table(wa_mongo.get(''/api/pasajeros/'' || :G_ID_USUARIO || ''/viajes-por-resenar''), ''$.items[*]''',
'       columns (id_viaje number path ''$.id_viaje'', hora_salida varchar2(40) path ''$.hora_salida'',',
'                conductor_nombre varchar2(200) path ''$.conductor_nombre'', origen varchar2(100) path ''$.origen''))'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione el recorrido -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_inline_help_text=>unistr('Solo aparecen recorridos COMPLETADOS en los que particip\00F3 y que a\00FAn no ha rese\00F1ado.')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000030)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Crear rese\00F1a')
,p_static_id=>unistr('crear-rese\00F1a')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare l_body clob;',
'begin',
'  select json_object(''id_viaje'' value to_number(:P71_VIAJE), ''pasajero_doc'' value to_number(:G_ID_USUARIO),',
'                     ''calificacion'' value to_number(:P71_CALIFICACION), ''comentario'' value :P71_COMENTARIO)',
'    into l_body from dual;',
'  apex_application.g_print_success_message := wa_mongo.enviar(''POST'', ''/api/resenas'', l_body);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(8810000000000000029)
,p_internal_uid=>8810000000000000030
);
end;
/
prompt --application/pages/page_00072
begin
wwv_flow_imp_page.create_page(
 p_id=>72
,p_name=>unistr('Mis rese\00F1as')
,p_alias=>'RESENAS-72'
,p_step_title=>unistr('Mis rese\00F1as')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615255180630133707)
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000032)
,p_plug_name=>'Acciones'
,p_static_id=>'acciones'
,p_title=>'Acciones'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>unistr('<p>Historial de rese\00F1as que usted ha escrito, con su estado actual.</p>')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(8810000000000000034)
,p_name=>unistr('Rese\00F1as escritas')
,p_static_id=>unistr('rese\00F1as-escritas')
,p_title=>unistr('Rese\00F1as escritas')
,p_template=>4075786578761660127
,p_display_sequence=>30
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select wa_mongo.fecha(fecha_creacion) "Fecha", conductor "Conductor", id_viaje "Viaje",',
unistr('       calificacion "Calificaci\00F3n", comentario "Comentario", estado "Estado",'),
unistr('       case eliminada_por when ''CONDUCTOR'' then ''Por el conductor'' when ''PASAJERO'' then ''Por m\00ED'' end "Eliminada",'),
unistr('       recibio_respuesta "\00BFRecibi\00F3 respuesta?", respuesta "Respuesta",'),
'       case when editable = ''S'' then ''Editar / eliminar'' end accion, id',
'  from json_table(wa_mongo.get(''/api/pasajeros/'' || :G_ID_USUARIO || ''/resenas''), ''$.items[*]''',
'         columns (',
'           id varchar2(30) path ''$.id'',',
'           id_viaje number path ''$.id_viaje'',',
'           conductor varchar2(200) path ''$.conductor'',',
'           fecha_creacion varchar2(40) path ''$.fecha_creacion'',',
'           calificacion number path ''$.calificacion'',',
'           comentario varchar2(1000) path ''$.comentario'',',
'           estado varchar2(20) path ''$.estado'',',
'           eliminada_por varchar2(20) path ''$.eliminada_por'',',
'           recibio_respuesta varchar2(5) path ''$.recibio_respuesta'',',
'           respuesta varchar2(1000) path ''$.respuesta'',',
'           editable varchar2(1) path ''$.editable''))'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>unistr('A\00FAn no ha escrito rese\00F1as.')
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000044)
,p_query_column_id=>10
,p_column_alias=>'ACCION'
,p_column_display_sequence=>100
,p_column_heading=>unistr('Acci\00F3n')
,p_column_link=>'f?p=&APP_ID.:73:&SESSION.::&DEBUG.:73:P73_ID:#ID#'
,p_column_linktext=>'#ACCION#'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000038)
,p_query_column_id=>4
,p_column_alias=>unistr('Calificaci\00F3n')
,p_column_display_sequence=>40
,p_column_heading=>unistr('Calificaci\00F3n')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000039)
,p_query_column_id=>5
,p_column_alias=>'Comentario'
,p_column_display_sequence=>50
,p_column_heading=>'Comentario'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000036)
,p_query_column_id=>2
,p_column_alias=>'Conductor'
,p_column_display_sequence=>20
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000041)
,p_query_column_id=>7
,p_column_alias=>'Eliminada'
,p_column_display_sequence=>70
,p_column_heading=>'Eliminada'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000040)
,p_query_column_id=>6
,p_column_alias=>'Estado'
,p_column_display_sequence=>60
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000035)
,p_query_column_id=>1
,p_column_alias=>'Fecha'
,p_column_display_sequence=>10
,p_column_heading=>'Fecha'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000045)
,p_query_column_id=>11
,p_column_alias=>'ID'
,p_column_display_sequence=>110
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000043)
,p_query_column_id=>9
,p_column_alias=>'Respuesta'
,p_column_display_sequence=>90
,p_column_heading=>'Respuesta'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000037)
,p_query_column_id=>3
,p_column_alias=>'Viaje'
,p_column_display_sequence=>30
,p_column_heading=>'Viaje'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000042)
,p_query_column_id=>8
,p_column_alias=>unistr('\00BFRecibi\00F3 respuesta?')
,p_column_display_sequence=>80
,p_column_heading=>unistr('\00BFRecibi\00F3 respuesta?')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000033)
,p_button_sequence=>100
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000032)
,p_button_name=>'NUEVA'
,p_static_id=>'nueva'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Nueva rese\00F1a')
,p_button_redirect_url=>'f?p=&APP_ID.:71:&SESSION.::&DEBUG.:::'
,p_grid_new_row=>'N'
);
end;
/
prompt --application/pages/page_00073
begin
wwv_flow_imp_page.create_page(
 p_id=>73
,p_name=>unistr('Editar rese\00F1a')
,p_alias=>'RESENAS-73'
,p_step_title=>unistr('Editar rese\00F1a')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615255180630133707)
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000046)
,p_plug_name=>unistr('Editar o eliminar rese\00F1a')
,p_static_id=>unistr('editar-o-eliminar-rese\00F1a')
,p_title=>unistr('Editar o eliminar rese\00F1a')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000052)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000046)
,p_button_name=>'ELIMINAR'
,p_static_id=>'eliminar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>unistr('Eliminar rese\00F1a')
,p_confirm_message=>unistr('\00BFEliminar la rese\00F1a? Dejar\00E1 de verse en el perfil del conductor.')
,p_confirm_style=>'danger'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000051)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000046)
,p_button_name=>'GUARDAR'
,p_static_id=>'guardar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Guardar cambios'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000053)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000046)
,p_button_name=>'VOLVER'
,p_static_id=>'volver'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Volver'
,p_button_redirect_url=>'f?p=&APP_ID.:72:&SESSION.::&DEBUG.:::'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(8810000000000000057)
,p_branch_name=>'Ir'
,p_branch_action=>'f?p=&APP_ID.:72:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000049)
,p_name=>'P73_CALIFICACION'
,p_is_required=>true
,p_item_sequence=>23
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000046)
,p_prompt=>unistr('Calificaci\00F3n')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>unistr('STATIC2:\2605 1;1,\2605\2605 2;2,\2605\2605\2605 3;3,\2605\2605\2605\2605 4;4,\2605\2605\2605\2605\2605 5;5')
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '6',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000050)
,p_name=>'P73_COMENTARIO'
,p_is_required=>true
,p_item_sequence=>24
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000046)
,p_prompt=>'Comentario'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>1000
,p_cHeight=>4
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'Y',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000048)
,p_name=>'P73_CONDUCTOR'
,p_item_sequence=>22
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000046)
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000047)
,p_name=>'P73_ID'
,p_item_sequence=>21
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000054)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Cargar rese\00F1a')
,p_static_id=>unistr('cargar-rese\00F1a')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select calificacion, comentario, conductor into :P73_CALIFICACION, :P73_COMENTARIO, :P73_CONDUCTOR',
'    from json_table(wa_mongo.get(''/api/resenas/'' || :P73_ID), ''$.items[*]''',
'         columns (calificacion number path ''$.calificacion'', comentario varchar2(1000) path ''$.comentario'',',
'                  conductor varchar2(200) path ''$.conductor''));',
'exception when no_data_found then null;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_when=>':P73_ID is not null and :REQUEST is null'
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>8810000000000000054
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000056)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Eliminar (RF3)'
,p_static_id=>'eliminar-rf'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare l_body clob;',
'begin',
'  select json_object(''pasajero_doc'' value to_number(:G_ID_USUARIO)) into l_body from dual;',
'  apex_application.g_print_success_message := wa_mongo.enviar(''POST'', ''/api/resenas/'' || :P73_ID || ''/eliminar-pasajero'', l_body);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(8810000000000000052)
,p_internal_uid=>8810000000000000056
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000055)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Guardar (RF2)'
,p_static_id=>'guardar-rf'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare l_body clob;',
'begin',
'  select json_object(''pasajero_doc'' value to_number(:G_ID_USUARIO), ''calificacion'' value to_number(:P73_CALIFICACION),',
'                     ''comentario'' value :P73_COMENTARIO) into l_body from dual;',
'  apex_application.g_print_success_message := wa_mongo.enviar(''PUT'', ''/api/resenas/'' || :P73_ID, l_body);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(8810000000000000051)
,p_internal_uid=>8810000000000000055
);
end;
/
prompt --application/pages/page_00074
begin
wwv_flow_imp_page.create_page(
 p_id=>74
,p_name=>'Calificar pasajero'
,p_alias=>'RESENAS-74'
,p_step_title=>'Calificar pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000058)
,p_plug_name=>'Calificar a un pasajero de un recorrido completado'
,p_static_id=>'calificar-a-un-pasajero-de-un-recorrido-completado'
,p_title=>'Calificar a un pasajero de un recorrido completado'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000062)
,p_button_sequence=>100
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000058)
,p_button_name=>'CALIFICAR'
,p_static_id=>'calificar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Registrar calificaci\00F3n')
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(8810000000000000064)
,p_branch_name=>'Ir'
,p_branch_action=>'f?p=&APP_ID.:74:&SESSION.::&DEBUG.:74::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(8810000000000000062)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000061)
,p_name=>'P74_COMENTARIO'
,p_item_sequence=>23
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000058)
,p_prompt=>'Comentario (opcional)'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>300
,p_cHeight=>3
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'Y',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000059)
,p_name=>'P74_PAR'
,p_is_required=>true
,p_item_sequence=>21
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000058)
,p_prompt=>'Recorrido y pasajero'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('select to_char(wa_mongo.fecha(hora_salida),''DD/MM/YYYY HH24:MI'') || '' \2013 Viaje '' || id_viaje || '' \2013 '' || pasajero_nombre d, clave r'),
'  from json_table(wa_mongo.get(''/api/conductores/'' || :G_ID_USUARIO || ''/pasajeros-por-calificar''), ''$.items[*]''',
'       columns (clave varchar2(40) path ''$.clave'', id_viaje number path ''$.id_viaje'',',
'                hora_salida varchar2(40) path ''$.hora_salida'', pasajero_nombre varchar2(200) path ''$.pasajero_nombre''))'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_inline_help_text=>unistr('Solo aparecen pasajeros de recorridos COMPLETADOS que a\00FAn no ha calificado.')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000060)
,p_name=>'P74_PUNTUACION'
,p_is_required=>true
,p_item_sequence=>22
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000058)
,p_prompt=>unistr('Puntuaci\00F3n')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>unistr('STATIC2:\2605 1;1,\2605\2605 2;2,\2605\2605\2605 3;3,\2605\2605\2605\2605 4;4,\2605\2605\2605\2605\2605 5;5')
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '6',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000063)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Calificar (RF6)'
,p_static_id=>'calificar-rf'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare l_body clob;',
'begin',
'  select json_object(''id_viaje'' value to_number(substr(:P74_PAR, 1, instr(:P74_PAR,''-'') - 1)),',
'                     ''conductor_doc'' value to_number(:G_ID_USUARIO),',
'                     ''pasajero_doc'' value to_number(substr(:P74_PAR, instr(:P74_PAR,''-'') + 1)),',
'                     ''puntuacion'' value to_number(:P74_PUNTUACION),',
'                     ''comentario'' value :P74_COMENTARIO absent on null)',
'    into l_body from dual;',
'  apex_application.g_print_success_message := wa_mongo.enviar(''POST'', ''/api/calificaciones'', l_body);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(8810000000000000062)
,p_internal_uid=>8810000000000000063
);
end;
/
prompt --application/pages/page_00075
begin
wwv_flow_imp_page.create_page(
 p_id=>75
,p_name=>unistr('Rese\00F1as recibidas')
,p_alias=>'RESENAS-75'
,p_step_title=>unistr('Rese\00F1as recibidas')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000065)
,p_plug_name=>'Opciones'
,p_static_id=>'opciones'
,p_title=>'Opciones'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(8810000000000000067)
,p_name=>unistr('Rese\00F1as recibidas en mi perfil')
,p_static_id=>unistr('rese\00F1as-recibidas-en-mi-perfil')
,p_title=>unistr('Rese\00F1as recibidas en mi perfil')
,p_template=>4075786578761660127
,p_display_sequence=>31
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select wa_mongo.fecha(fecha_creacion) "Fecha", pasajero "Pasajero", id_viaje "Viaje",',
unistr('       calificacion "Calificaci\00F3n", comentario "Comentario", estado "Estado",'),
unistr('       respondida "\00BFRespond\00ED?", respuesta "Mi respuesta",'),
unistr('       wa_mongo.fecha(fecha_eliminacion) "Fecha eliminaci\00F3n", eliminada_por "Eliminada por",'),
'       ''Gestionar'' accion, id',
'  from json_table(wa_mongo.get(''/api/conductores/'' || :G_ID_USUARIO || ''/resenas-recibidas?orden='' || nvl(:P75_ORDEN,''fecha'')), ''$.items[*]''',
'         columns (',
'           id varchar2(30) path ''$.id'',',
'           id_viaje number path ''$.id_viaje'',',
'           pasajero varchar2(200) path ''$.pasajero'',',
'           fecha_creacion varchar2(40) path ''$.fecha_creacion'',',
'           calificacion number path ''$.calificacion'',',
'           comentario varchar2(1000) path ''$.comentario'',',
'           estado varchar2(20) path ''$.estado'',',
'           respondida varchar2(5) path ''$.respondida'',',
'           respuesta varchar2(1000) path ''$.respuesta'',',
'           fecha_eliminacion varchar2(40) path ''$.fecha_eliminacion'',',
'           eliminada_por varchar2(20) path ''$.eliminada_por''))'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P75_ORDEN'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>unistr('A\00FAn no ha recibido rese\00F1as.')
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000078)
,p_query_column_id=>11
,p_column_alias=>'ACCION'
,p_column_display_sequence=>110
,p_column_heading=>unistr('Acci\00F3n')
,p_column_link=>'f?p=&APP_ID.:76:&SESSION.::&DEBUG.:76:P76_ID:#ID#'
,p_column_linktext=>'#ACCION#'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000071)
,p_query_column_id=>4
,p_column_alias=>unistr('Calificaci\00F3n')
,p_column_display_sequence=>40
,p_column_heading=>unistr('Calificaci\00F3n')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000072)
,p_query_column_id=>5
,p_column_alias=>'Comentario'
,p_column_display_sequence=>50
,p_column_heading=>'Comentario'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000077)
,p_query_column_id=>10
,p_column_alias=>'Eliminada por'
,p_column_display_sequence=>100
,p_column_heading=>'Eliminada por'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000073)
,p_query_column_id=>6
,p_column_alias=>'Estado'
,p_column_display_sequence=>60
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000068)
,p_query_column_id=>1
,p_column_alias=>'Fecha'
,p_column_display_sequence=>10
,p_column_heading=>'Fecha'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000076)
,p_query_column_id=>9
,p_column_alias=>unistr('Fecha eliminaci\00F3n')
,p_column_display_sequence=>90
,p_column_heading=>unistr('Fecha eliminaci\00F3n')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000079)
,p_query_column_id=>12
,p_column_alias=>'ID'
,p_column_display_sequence=>120
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000075)
,p_query_column_id=>8
,p_column_alias=>'Mi respuesta'
,p_column_display_sequence=>80
,p_column_heading=>'Mi respuesta'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000069)
,p_query_column_id=>2
,p_column_alias=>'Pasajero'
,p_column_display_sequence=>20
,p_column_heading=>'Pasajero'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000070)
,p_query_column_id=>3
,p_column_alias=>'Viaje'
,p_column_display_sequence=>30
,p_column_heading=>'Viaje'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000074)
,p_query_column_id=>7
,p_column_alias=>unistr('\00BFRespond\00ED?')
,p_column_display_sequence=>70
,p_column_heading=>unistr('\00BFRespond\00ED?')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000066)
,p_name=>'P75_ORDEN'
,p_item_sequence=>21
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000065)
,p_item_default=>'fecha'
,p_prompt=>'Ordenar por'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>unistr('STATIC2:Fecha;fecha,Calificaci\00F3n;calificacion')
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '6',
  'page_action_on_selection', 'SUBMIT')).to_clob
);
end;
/
prompt --application/pages/page_00076
begin
wwv_flow_imp_page.create_page(
 p_id=>76
,p_name=>unistr('Gestionar rese\00F1a')
,p_alias=>'RESENAS-76'
,p_step_title=>unistr('Gestionar rese\00F1a')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000091)
,p_plug_name=>unistr('Eliminar por violar pol\00EDticas de convivencia (RF8)')
,p_static_id=>unistr('eliminar-por-violar-pol\00EDticas-de-convivencia-rf')
,p_title=>unistr('Eliminar por violar pol\00EDticas de convivencia (RF8)')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>46
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000080)
,p_plug_name=>unistr('Rese\00F1a')
,p_static_id=>unistr('rese\00F1a')
,p_title=>unistr('Rese\00F1a')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000086)
,p_plug_name=>unistr('Responder p\00FAblicamente (RF7)')
,p_static_id=>unistr('responder-p\00FAblicamente-rf')
,p_title=>unistr('Responder p\00FAblicamente (RF7)')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>35
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000089)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000086)
,p_button_name=>'DESTACAR'
,p_static_id=>'destacar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Destacar'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000093)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000091)
,p_button_name=>'ELIMINAR'
,p_static_id=>'eliminar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>unistr('Eliminar rese\00F1a')
,p_confirm_message=>unistr('\00BFEliminar la rese\00F1a de su perfil? Quedar\00E1 registrada con fecha y hora.')
,p_confirm_style=>'danger'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000090)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000086)
,p_button_name=>'QUITAR_DESTACADO'
,p_static_id=>'quitar-destacado'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Quitar destacado'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000088)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000086)
,p_button_name=>'RESPONDER'
,p_static_id=>'responder'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Publicar / editar respuesta'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000094)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000091)
,p_button_name=>'VOLVER'
,p_static_id=>'volver'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Volver'
,p_button_redirect_url=>'f?p=&APP_ID.:75:&SESSION.::&DEBUG.:::'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(8810000000000000100)
,p_branch_name=>'Ir'
,p_branch_action=>'f?p=&APP_ID.:75:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000083)
,p_name=>'P76_CALIFICACION'
,p_item_sequence=>23
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000080)
,p_prompt=>unistr('Calificaci\00F3n')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000084)
,p_name=>'P76_COMENTARIO'
,p_item_sequence=>24
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000080)
,p_prompt=>'Comentario'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000085)
,p_name=>'P76_ESTADO'
,p_item_sequence=>25
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000080)
,p_prompt=>'Estado'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000081)
,p_name=>'P76_ID'
,p_item_sequence=>21
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000092)
,p_name=>'P76_MOTIVO'
,p_item_sequence=>47
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000091)
,p_prompt=>'Motivo'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>300
,p_cHeight=>2
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'Y',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000082)
,p_name=>'P76_PASAJERO'
,p_item_sequence=>22
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000080)
,p_prompt=>'Pasajero'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000087)
,p_name=>'P76_RESPUESTA'
,p_item_sequence=>36
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000086)
,p_prompt=>'Respuesta'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>1000
,p_cHeight=>3
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'Y',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000095)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Cargar rese\00F1a')
,p_static_id=>unistr('cargar-rese\00F1a')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
unistr('  select pasajero, rpad(''\2605'', calificacion, ''\2605'') || '' ('' || calificacion || '')'', comentario, estado, respuesta'),
'    into :P76_PASAJERO, :P76_CALIFICACION, :P76_COMENTARIO, :P76_ESTADO, :P76_RESPUESTA',
'    from json_table(wa_mongo.get(''/api/resenas/'' || :P76_ID), ''$.items[*]''',
'         columns (pasajero varchar2(200) path ''$.pasajero'', calificacion number path ''$.calificacion'',',
'                  comentario varchar2(1000) path ''$.comentario'', estado varchar2(20) path ''$.estado'',',
'                  respuesta varchar2(1000) path ''$.respuesta''));',
'exception when no_data_found then null;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_when=>':P76_ID is not null'
,p_process_when_type=>'EXPRESSION'
,p_process_when2=>'PLSQL'
,p_internal_uid=>8810000000000000095
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000098)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Destacar N'
,p_static_id=>'destacar-n'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare l_body clob;',
'begin',
'  select json_object(''conductor_doc'' value to_number(:G_ID_USUARIO), ''destacada'' value ''N'') into l_body from dual;',
'  apex_application.g_print_success_message := wa_mongo.enviar(''PUT'', ''/api/resenas/'' || :P76_ID || ''/destacar'', l_body);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(8810000000000000090)
,p_internal_uid=>8810000000000000098
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000097)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Destacar S'
,p_static_id=>'destacar-s'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare l_body clob;',
'begin',
'  select json_object(''conductor_doc'' value to_number(:G_ID_USUARIO), ''destacada'' value ''S'') into l_body from dual;',
'  apex_application.g_print_success_message := wa_mongo.enviar(''PUT'', ''/api/resenas/'' || :P76_ID || ''/destacar'', l_body);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(8810000000000000089)
,p_internal_uid=>8810000000000000097
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000099)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Eliminar (RF8)'
,p_static_id=>'eliminar-rf'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare l_body clob;',
'begin',
'  select json_object(''conductor_doc'' value to_number(:G_ID_USUARIO), ''motivo'' value :P76_MOTIVO absent on null) into l_body from dual;',
'  apex_application.g_print_success_message := wa_mongo.enviar(''POST'', ''/api/resenas/'' || :P76_ID || ''/eliminar-conductor'', l_body);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(8810000000000000093)
,p_internal_uid=>8810000000000000099
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000096)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Responder (RF7)'
,p_static_id=>'responder-rf'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare l_body clob;',
'begin',
'  select json_object(''conductor_doc'' value to_number(:G_ID_USUARIO), ''texto'' value :P76_RESPUESTA) into l_body from dual;',
'  apex_application.g_print_success_message := wa_mongo.enviar(''PUT'', ''/api/resenas/'' || :P76_ID || ''/respuesta'', l_body);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(8810000000000000088)
,p_internal_uid=>8810000000000000096
);
end;
/
prompt --application/pages/page_00077
begin
wwv_flow_imp_page.create_page(
 p_id=>77
,p_name=>unistr('Perfil p\00FAblico del pasajero')
,p_alias=>'RESENAS-77'
,p_step_title=>unistr('Perfil p\00FAblico del pasajero')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000101)
,p_plug_name=>'Buscar pasajero'
,p_static_id=>'buscar-pasajero'
,p_title=>'Buscar pasajero'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(8810000000000000106)
,p_name=>'Calificaciones recibidas de conductores'
,p_static_id=>'calificaciones-recibidas-de-conductores'
,p_title=>'Calificaciones recibidas de conductores'
,p_template=>4075786578761660127
,p_display_sequence=>32
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select wa_mongo.fecha(fecha_creacion) "Fecha", conductor "Conductor", id_viaje "Viaje",',
unistr('       rpad(''\2605'', puntuacion, ''\2605'') || '' ('' || puntuacion || '')'' "Puntuaci\00F3n", comentario "Comentario"'),
'  from json_table(wa_mongo.get(''/api/pasajeros/'' || :P77_PASAJERO || ''/calificaciones''), ''$.items[*]''',
'         columns (',
'           id_viaje number path ''$.id_viaje'',',
'           conductor varchar2(200) path ''$.conductor'',',
'           puntuacion number path ''$.puntuacion'',',
'           comentario varchar2(300) path ''$.comentario'',',
'           fecha_creacion varchar2(40) path ''$.fecha_creacion''))',
' where :P77_PASAJERO is not null'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'Ingrese el documento de un pasajero.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000111)
,p_query_column_id=>5
,p_column_alias=>'Comentario'
,p_column_display_sequence=>50
,p_column_heading=>'Comentario'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000108)
,p_query_column_id=>2
,p_column_alias=>'Conductor'
,p_column_display_sequence=>20
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000107)
,p_query_column_id=>1
,p_column_alias=>'Fecha'
,p_column_display_sequence=>10
,p_column_heading=>'Fecha'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000110)
,p_query_column_id=>4
,p_column_alias=>unistr('Puntuaci\00F3n')
,p_column_display_sequence=>40
,p_column_heading=>unistr('Puntuaci\00F3n')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000109)
,p_query_column_id=>3
,p_column_alias=>'Viaje'
,p_column_display_sequence=>30
,p_column_heading=>'Viaje'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000103)
,p_button_sequence=>100
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000101)
,p_button_name=>'VER'
,p_static_id=>'ver'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Ver perfil'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000102)
,p_name=>'P77_PASAJERO'
,p_item_sequence=>21
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000101)
,p_prompt=>'Documento del pasajero'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_inline_help_text=>'Ej.: 1020000001'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000104)
,p_name=>'P77_RESUMEN'
,p_item_sequence=>22
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000101)
,p_prompt=>'Resumen'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000105)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Resumen'
,p_static_id=>'resumen'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare l clob;',
'begin',
'  if :P77_PASAJERO is not null then',
'    l := wa_mongo.get(''/api/pasajeros/'' || :P77_PASAJERO || ''/calificaciones'');',
unistr('    :P77_RESUMEN := ''Calificaci\00F3n promedio recibida: '' || nvl(json_value(l,''$.promedio''),''-'') || '' / 5   \00B7   '' || json_value(l,''$.total'') || '' calificaciones'';'),
'  end if;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>8810000000000000105
);
end;
/
prompt --application/pages/page_00078
begin
wwv_flow_imp_page.create_page(
 p_id=>78
,p_name=>unistr('RFC1 \2013 Top conductores')
,p_alias=>'RESENAS-78'
,p_step_title=>unistr('RFC1 \2013 Top conductores')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000123)
,p_plug_name=>unistr('Calificaci\00F3n promedio (Top 10)')
,p_static_id=>unistr('calificaci\00F3n-promedio-top')
,p_title=>unistr('Calificaci\00F3n promedio (Top 10)')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>43
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(8810000000000000124)
,p_region_id=>wwv_flow_imp.id(8810000000000000123)
,p_chart_type=>'bar'
,p_height=>'380'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(8810000000000000125)
,p_chart_id=>wwv_flow_imp.id(8810000000000000124)
,p_static_id=>'s1'
,p_seq=>10
,p_name=>unistr('Calificaci\00F3n promedio')
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select nombre, calificacion_promedio',
'  from json_table(wa_mongo.get(''/api/rfc1?desde='' || :P78_DESDE || ''&hasta='' || :P78_HASTA || case when :P78_ZONA is not null then ''&zona='' || wa_mongo.q(:P78_ZONA) end), ''$.items[*]''',
'         columns (',
'           nombre varchar2(200) path ''$.nombre'',',
'           calificacion_promedio number path ''$.calificacion_promedio'',',
'           puesto number path ''$.puesto''))',
' order by puesto'))
,p_ajax_items_to_submit=>'P78_DESDE,P78_HASTA,P78_ZONA'
,p_series_type=>'bar'
,p_items_value_column_name=>'CALIFICACION_PROMEDIO'
,p_group_short_desc_column_name=>'NOMBRE'
,p_items_label_column_name=>'NOMBRE'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(8810000000000000126)
,p_chart_id=>wwv_flow_imp.id(8810000000000000124)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(8810000000000000127)
,p_chart_id=>wwv_flow_imp.id(8810000000000000124)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_min=>0
,p_max=>5
,p_format_type=>'decimal'
,p_decimal_places=>2
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000112)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(8810000000000000117)
,p_name=>unistr('Top 10 conductores por calificaci\00F3n')
,p_static_id=>unistr('top-10-conductores-por-calificaci\00F3n')
,p_title=>unistr('Top 10 conductores por calificaci\00F3n')
,p_template=>4075786578761660127
,p_display_sequence=>33
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('select puesto "Puesto", nombre "Conductor", calificacion_promedio "Calificaci\00F3n promedio",'),
unistr('       total_resenas "Total rese\00F1as", viajes_completados "Viajes completados"'),
'  from json_table(wa_mongo.get(''/api/rfc1?desde='' || :P78_DESDE || ''&hasta='' || :P78_HASTA || case when :P78_ZONA is not null then ''&zona='' || wa_mongo.q(:P78_ZONA) end), ''$.items[*]''',
'         columns (',
'           puesto number path ''$.puesto'',',
'           nombre varchar2(200) path ''$.nombre'',',
'           calificacion_promedio number path ''$.calificacion_promedio'',',
'           total_resenas number path ''$.total_resenas'',',
'           viajes_completados number path ''$.viajes_completados''))',
' order by puesto'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No hay datos para mostrar.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000120)
,p_query_column_id=>3
,p_column_alias=>unistr('Calificaci\00F3n promedio')
,p_column_display_sequence=>30
,p_column_heading=>unistr('Calificaci\00F3n promedio')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000119)
,p_query_column_id=>2
,p_column_alias=>'Conductor'
,p_column_display_sequence=>20
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000118)
,p_query_column_id=>1
,p_column_alias=>'Puesto'
,p_column_display_sequence=>10
,p_column_heading=>'Puesto'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000121)
,p_query_column_id=>4
,p_column_alias=>unistr('Total rese\00F1as')
,p_column_display_sequence=>40
,p_column_heading=>unistr('Total rese\00F1as')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000122)
,p_query_column_id=>5
,p_column_alias=>'Viajes completados'
,p_column_display_sequence=>50
,p_column_heading=>'Viajes completados'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000116)
,p_button_sequence=>100
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000112)
,p_button_name=>'CONSULTAR'
,p_static_id=>'consultar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Consultar'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000113)
,p_name=>'P78_DESDE'
,p_item_sequence=>21
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000112)
,p_item_default=>'2026-01-01'
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000114)
,p_name=>'P78_HASTA'
,p_item_sequence=>22
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000112)
,p_item_default=>'2026-11-30'
,p_prompt=>'Hasta'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000115)
,p_name=>'P78_ZONA'
,p_item_sequence=>23
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000112)
,p_prompt=>'Zona de origen'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select zona d, zona r from json_table(wa_mongo.get(''/api/catalogos/zonas''), ''$.items[*]'' columns (zona varchar2(100) path ''$.zona''))'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'Todas las zonas'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
end;
/
prompt --application/pages/page_00079
begin
wwv_flow_imp_page.create_page(
 p_id=>79
,p_name=>unistr('RFC2 \2013 Evoluci\00F3n de reputaci\00F3n')
,p_alias=>'RESENAS-79'
,p_step_title=>unistr('RFC2 \2013 Evoluci\00F3n de reputaci\00F3n')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000134)
,p_plug_name=>unistr('Calificaci\00F3n promedio mes a mes')
,p_static_id=>unistr('calificaci\00F3n-promedio-mes-a-mes')
,p_title=>unistr('Calificaci\00F3n promedio mes a mes')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>33
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(8810000000000000135)
,p_region_id=>wwv_flow_imp.id(8810000000000000134)
,p_chart_type=>'line'
,p_height=>'380'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(8810000000000000136)
,p_chart_id=>wwv_flow_imp.id(8810000000000000135)
,p_static_id=>'s1'
,p_seq=>10
,p_name=>unistr('Calificaci\00F3n promedio')
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select mes, promedio from json_table(wa_mongo.get(''/api/rfc2?conductor='' || :P79_CONDUCTOR || ''&anio='' || nvl(:P79_ANIO, 2026)), ''$.items[*]''',
'         columns (',
'           mes varchar2(3) path ''$.mes'',',
'           mes_num number path ''$.mes_num'',',
'           promedio number path ''$.promedio'',',
'           total_resenas number path ''$.total_resenas''))',
' where :P79_CONDUCTOR is not null order by mes_num'))
,p_ajax_items_to_submit=>'P79_CONDUCTOR,P79_ANIO'
,p_series_type=>'line'
,p_items_value_column_name=>'PROMEDIO'
,p_group_short_desc_column_name=>'MES'
,p_items_label_column_name=>'MES'
,p_line_style=>'solid'
,p_line_type=>'auto'
,p_marker_rendered=>'on'
,p_marker_shape=>'auto'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(8810000000000000137)
,p_chart_id=>wwv_flow_imp.id(8810000000000000135)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(8810000000000000138)
,p_chart_id=>wwv_flow_imp.id(8810000000000000135)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_min=>0
,p_max=>5
,p_format_type=>'decimal'
,p_decimal_places=>2
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(8810000000000000139)
,p_name=>'Detalle mensual'
,p_static_id=>'detalle-mensual'
,p_title=>'Detalle mensual'
,p_template=>4075786578761660127
,p_display_sequence=>43
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('select mes "Mes", promedio "Calificaci\00F3n promedio", total_resenas "Rese\00F1as"'),
'  from json_table(wa_mongo.get(''/api/rfc2?conductor='' || :P79_CONDUCTOR || ''&anio='' || nvl(:P79_ANIO, 2026)), ''$.items[*]''',
'         columns (',
'           mes varchar2(3) path ''$.mes'',',
'           mes_num number path ''$.mes_num'',',
'           promedio number path ''$.promedio'',',
'           total_resenas number path ''$.total_resenas'')) where :P79_CONDUCTOR is not null order by mes_num'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'Seleccione un conductor.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000141)
,p_query_column_id=>2
,p_column_alias=>unistr('Calificaci\00F3n promedio')
,p_column_display_sequence=>20
,p_column_heading=>unistr('Calificaci\00F3n promedio')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000140)
,p_query_column_id=>1
,p_column_alias=>'Mes'
,p_column_display_sequence=>10
,p_column_heading=>'Mes'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000142)
,p_query_column_id=>3
,p_column_alias=>unistr('Rese\00F1as')
,p_column_display_sequence=>30
,p_column_heading=>unistr('Rese\00F1as')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000128)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000132)
,p_button_sequence=>100
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000128)
,p_button_name=>'CONSULTAR'
,p_static_id=>'consultar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Consultar'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000130)
,p_name=>'P79_ANIO'
,p_item_sequence=>22
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000128)
,p_item_default=>'2026'
,p_prompt=>unistr('A\00F1o')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC2:2025;2025,2026;2026'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000129)
,p_name=>'P79_CONDUCTOR'
,p_item_sequence=>21
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000128)
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select nombre d, documento_identidad r',
'  from json_table(wa_mongo.get(''/api/catalogos/conductores''), ''$.items[*]''',
'       columns (documento_identidad number path ''$.documento_identidad'', nombre varchar2(200) path ''$.nombre'')) order by 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000131)
,p_name=>'P79_TENDENCIA'
,p_item_sequence=>23
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000128)
,p_prompt=>'Tendencia'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(8810000000000000133)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Tendencia'
,p_static_id=>'tendencia'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare t number;',
'begin',
'  if :P79_CONDUCTOR is not null then',
'    t := to_number(json_value(wa_mongo.get(''/api/rfc2?conductor='' || :P79_CONDUCTOR || ''&anio='' || nvl(:P79_ANIO, 2026)), ''$.tendencia''));',
unistr('    :P79_TENDENCIA := case when t > 0 then ''\2191 Mejora (+'' || t || '' entre el primer y el \00FAltimo mes con rese\00F1as)'''),
unistr('                           when t < 0 then ''\2193 Empeora ('' || t || '' entre el primer y el \00FAltimo mes con rese\00F1as)'''),
unistr('                           else ''\2192 Estable'' end;'),
'  end if;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>8810000000000000133
);
end;
/
prompt --application/pages/page_00080
begin
wwv_flow_imp_page.create_page(
 p_id=>80
,p_name=>unistr('RFC3 \2013 Comparativo por universidad')
,p_alias=>'RESENAS-80'
,p_step_title=>unistr('RFC3 \2013 Comparativo por universidad')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(8810000000000000145)
,p_name=>'Conductores activos de la universidad'
,p_static_id=>'conductores-activos-de-la-universidad'
,p_title=>'Conductores activos de la universidad'
,p_template=>4075786578761660127
,p_display_sequence=>31
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('select nombre "Conductor", calificacion_promedio "Calificaci\00F3n promedio", total_resenas "Total rese\00F1as",'),
'       pct_con_respuesta || '' %'' "% con respuesta", zona_principal "Zona principal", promedio_zonal "Promedio zonal",',
'       viajes_completados "Viajes completados",',
unistr('       case por_debajo when ''S\00ED'' then ''\25BC S\00ED, por debajo'' else ''No'' end "\00BFPor debajo del promedio zonal?"'),
'  from json_table(wa_mongo.get(''/api/rfc3?universidad='' || wa_mongo.q(:P80_UNIVERSIDAD)), ''$.items[*]''',
'         columns (',
'           nombre varchar2(200) path ''$.nombre'',',
'           calificacion_promedio number path ''$.calificacion_promedio'',',
'           total_resenas number path ''$.total_resenas'',',
'           pct_con_respuesta number path ''$.pct_con_respuesta'',',
'           zona_principal varchar2(100) path ''$.zona_principal'',',
'           promedio_zonal number path ''$.promedio_zonal'',',
'           viajes_completados number path ''$.viajes_completados'',',
'           por_debajo varchar2(5) path ''$.por_debajo_promedio_zonal''))',
' where :P80_UNIVERSIDAD is not null'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'Seleccione una universidad.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000149)
,p_query_column_id=>4
,p_column_alias=>'% con respuesta'
,p_column_display_sequence=>40
,p_column_heading=>'% con respuesta'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000147)
,p_query_column_id=>2
,p_column_alias=>unistr('Calificaci\00F3n promedio')
,p_column_display_sequence=>20
,p_column_heading=>unistr('Calificaci\00F3n promedio')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000146)
,p_query_column_id=>1
,p_column_alias=>'Conductor'
,p_column_display_sequence=>10
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000151)
,p_query_column_id=>6
,p_column_alias=>'Promedio zonal'
,p_column_display_sequence=>60
,p_column_heading=>'Promedio zonal'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000148)
,p_query_column_id=>3
,p_column_alias=>unistr('Total rese\00F1as')
,p_column_display_sequence=>30
,p_column_heading=>unistr('Total rese\00F1as')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000152)
,p_query_column_id=>7
,p_column_alias=>'Viajes completados'
,p_column_display_sequence=>70
,p_column_heading=>'Viajes completados'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000150)
,p_query_column_id=>5
,p_column_alias=>'Zona principal'
,p_column_display_sequence=>50
,p_column_heading=>'Zona principal'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000153)
,p_query_column_id=>8
,p_column_alias=>unistr('\00BFPor debajo del promedio zonal?')
,p_column_display_sequence=>80
,p_column_heading=>unistr('\00BFPor debajo del promedio zonal?')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000143)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000144)
,p_name=>'P80_UNIVERSIDAD'
,p_item_sequence=>21
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000143)
,p_prompt=>'Universidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select universidad d, universidad r from json_table(wa_mongo.get(''/api/catalogos/universidades''), ''$.items[*]'' columns (universidad varchar2(200) path ''$.universidad''))'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleccione -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'SUBMIT')).to_clob
);
end;
/
prompt --application/pages/page_00081
begin
wwv_flow_imp_page.create_page(
 p_id=>81
,p_name=>unistr('RFA1 \2013 Tablero de reputaci\00F3n (conductor)')
,p_alias=>'RESENAS-81'
,p_step_title=>unistr('RFA1 \2013 Tablero de reputaci\00F3n (conductor)')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615221478738131410)
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000163)
,p_plug_name=>unistr('Evoluci\00F3n de mi calificaci\00F3n promedio')
,p_static_id=>unistr('evoluci\00F3n-de-mi-calificaci\00F3n-promedio')
,p_title=>unistr('Evoluci\00F3n de mi calificaci\00F3n promedio')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>42
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(8810000000000000164)
,p_region_id=>wwv_flow_imp.id(8810000000000000163)
,p_chart_type=>'line'
,p_height=>'380'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(8810000000000000165)
,p_chart_id=>wwv_flow_imp.id(8810000000000000164)
,p_static_id=>'s1'
,p_seq=>10
,p_name=>unistr('Calificaci\00F3n promedio')
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select periodo, promedio',
'  from json_table(wa_mongo.get(''/api/rfa1?conductor='' || :G_ID_USUARIO || ''&desde='' || :P81_DESDE || ''&hasta='' || :P81_HASTA), ''$.evolucion[*]''',
'         columns (',
'           periodo varchar2(7) path ''$.periodo'',',
'           promedio number path ''$.promedio'')) order by periodo'))
,p_ajax_items_to_submit=>'P81_DESDE,P81_HASTA'
,p_series_type=>'line'
,p_items_value_column_name=>'PROMEDIO'
,p_group_short_desc_column_name=>'PERIODO'
,p_items_label_column_name=>'PERIODO'
,p_line_style=>'solid'
,p_line_type=>'auto'
,p_marker_rendered=>'on'
,p_marker_shape=>'auto'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(8810000000000000166)
,p_chart_id=>wwv_flow_imp.id(8810000000000000164)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(8810000000000000167)
,p_chart_id=>wwv_flow_imp.id(8810000000000000164)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_min=>0
,p_max=>5
,p_format_type=>'decimal'
,p_decimal_places=>2
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000154)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(8810000000000000158)
,p_name=>unistr('Mis indicadores de reputaci\00F3n')
,p_static_id=>unistr('mis-indicadores-de-reputaci\00F3n')
,p_title=>unistr('Mis indicadores de reputaci\00F3n')
,p_template=>4075786578761660127
,p_display_sequence=>32
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-BadgeList--large:t-BadgeList--fixed:t-BadgeList--circular'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('select calificacion_promedio "Calificaci\00F3n promedio", total_resenas "Rese\00F1as recibidas",'),
'       pct_respondidas || ''%'' "Respondidas", resenas_eliminadas "Eliminadas"',
'  from json_table(wa_mongo.get(''/api/rfa1?conductor='' || :G_ID_USUARIO || ''&desde='' || :P81_DESDE || ''&hasta='' || :P81_HASTA), ''$.kpis[*]''',
'         columns (',
'           calificacion_promedio number path ''$.calificacion_promedio'',',
'           total_resenas number path ''$.total_resenas'',',
'           pct_respondidas number path ''$.pct_respondidas'',',
'           resenas_eliminadas number path ''$.resenas_eliminadas''))'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2108071605011515574
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No hay datos para mostrar.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000159)
,p_query_column_id=>1
,p_column_alias=>unistr('Calificaci\00F3n promedio')
,p_column_display_sequence=>10
,p_column_heading=>unistr('Calificaci\00F3n promedio')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000162)
,p_query_column_id=>4
,p_column_alias=>'Eliminadas'
,p_column_display_sequence=>40
,p_column_heading=>'Eliminadas'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000160)
,p_query_column_id=>2
,p_column_alias=>unistr('Rese\00F1as recibidas')
,p_column_display_sequence=>20
,p_column_heading=>unistr('Rese\00F1as recibidas')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000161)
,p_query_column_id=>3
,p_column_alias=>'Respondidas'
,p_column_display_sequence=>30
,p_column_heading=>'Respondidas'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000157)
,p_button_sequence=>100
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000154)
,p_button_name=>'CONSULTAR'
,p_static_id=>'consultar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Consultar'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000155)
,p_name=>'P81_DESDE'
,p_item_sequence=>21
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000154)
,p_item_default=>'2025-01-01'
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000156)
,p_name=>'P81_HASTA'
,p_item_sequence=>22
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000154)
,p_item_default=>'2026-11-30'
,p_prompt=>'Hasta'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
end;
/
prompt --application/pages/page_00082
begin
wwv_flow_imp_page.create_page(
 p_id=>82
,p_name=>unistr('RFA2 \2013 Tablero de reputaci\00F3n (pasajero)')
,p_alias=>'RESENAS-82'
,p_step_title=>unistr('RFA2 \2013 Tablero de reputaci\00F3n (pasajero)')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(7615255180630133707)
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(8810000000000000168)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(8810000000000000172)
,p_name=>'Mis indicadores'
,p_static_id=>'mis-indicadores'
,p_title=>'Mis indicadores'
,p_template=>4075786578761660127
,p_display_sequence=>32
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-BadgeList--large:t-BadgeList--fixed:t-BadgeList--circular'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('select total_resenas_escritas "Rese\00F1as escritas", calificacion_promedio_otorgada "Promedio que otorgo",'),
'       resenas_con_respuesta "Con respuesta", calificacion_promedio_recibida "Promedio que recibo",',
'       calificaciones_recibidas "Calificaciones recibidas"',
'  from json_table(wa_mongo.get(''/api/rfa2?pasajero='' || :G_ID_USUARIO || ''&desde='' || :P82_DESDE || ''&hasta='' || :P82_HASTA), ''$.kpis[*]''',
'         columns (',
'           total_resenas_escritas number path ''$.total_resenas_escritas'',',
'           calificacion_promedio_otorgada number path ''$.calificacion_promedio_otorgada'',',
'           resenas_con_respuesta number path ''$.resenas_con_respuesta'',',
'           calificacion_promedio_recibida number path ''$.calificacion_promedio_recibida'',',
'           calificaciones_recibidas number path ''$.calificaciones_recibidas''))'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2108071605011515574
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No hay datos para mostrar.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000177)
,p_query_column_id=>5
,p_column_alias=>'Calificaciones recibidas'
,p_column_display_sequence=>50
,p_column_heading=>'Calificaciones recibidas'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000175)
,p_query_column_id=>3
,p_column_alias=>'Con respuesta'
,p_column_display_sequence=>30
,p_column_heading=>'Con respuesta'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000174)
,p_query_column_id=>2
,p_column_alias=>'Promedio que otorgo'
,p_column_display_sequence=>20
,p_column_heading=>'Promedio que otorgo'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000176)
,p_query_column_id=>4
,p_column_alias=>'Promedio que recibo'
,p_column_display_sequence=>40
,p_column_heading=>'Promedio que recibo'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(8810000000000000173)
,p_query_column_id=>1
,p_column_alias=>unistr('Rese\00F1as escritas')
,p_column_display_sequence=>10
,p_column_heading=>unistr('Rese\00F1as escritas')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(8810000000000000171)
,p_button_sequence=>100
,p_button_plug_id=>wwv_flow_imp.id(8810000000000000168)
,p_button_name=>'CONSULTAR'
,p_static_id=>'consultar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Consultar'
,p_grid_new_row=>'N'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000169)
,p_name=>'P82_DESDE'
,p_item_sequence=>21
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000168)
,p_item_default=>'2025-01-01'
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(8810000000000000170)
,p_name=>'P82_HASTA'
,p_item_sequence=>22
,p_item_plug_id=>wwv_flow_imp.id(8810000000000000168)
,p_item_default=>'2026-11-30'
,p_prompt=>'Hasta'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Wheels Alpes - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261025223552Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_last_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(7612559083594958013)
,p_plug_name=>'Wheels Alpes'
,p_static_id=>'wheels-alpes'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7612560798090958046)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(7612559083594958013)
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
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7797307116048906950)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(7612559083594958013)
,p_button_name=>'New'
,p_static_id=>'new'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Ver viajes disponibles'
,p_button_redirect_url=>'f?p=&APP_ID.:41:&SESSION.::&DEBUG.:::'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261025223552Z')
,p_updated_on=>wwv_flow_imp.dz('20261025223552Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7797304244729906921)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(7612559083594958013)
,p_button_name=>'REG_CONDUCTOR'
,p_static_id=>'reg-conductor'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Quiero ser conductor'
,p_button_redirect_url=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.:::'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261025221621Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221621Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(7797304330283906922)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(7612559083594958013)
,p_button_name=>'REG_PASAJERO'
,p_static_id=>'reg-pasajero'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Quiero ser pasajero'
,p_button_redirect_url=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.:::'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261025221621Z')
,p_updated_on=>wwv_flow_imp.dz('20261025221621Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7612560044051958046)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(7612559083594958013)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025031113Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7612560457165958046)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(7612559083594958013)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025031113Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1392990282851435023)
,p_name=>'P9999_ROL'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(7612559083594958013)
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'PASAJERO',
''))
,p_prompt=>'Ingresar como '
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:Pasajero;PASAJERO,Conductor;CONDUCTOR,Administrador;ADMIN'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025031113Z')
,p_updated_on=>wwv_flow_imp.dz('20261025031523Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(7612559680683958045)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(7612559083594958013)
,p_prompt=>'Correo de la universidad.'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025031113Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7612564820535958050)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>7612564820535958050
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7612564458460958050)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>7612564458460958050
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7612561103582958047)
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
,p_internal_uid=>7612561103582958047
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7612562191713958048)
,p_page_process_id=>wwv_flow_imp.id(7612561103582958047)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7612562668134958048)
,p_page_process_id=>wwv_flow_imp.id(7612561103582958047)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7612561614294958048)
,p_page_process_id=>wwv_flow_imp.id(7612561103582958047)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(7612563068337958048)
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
,p_internal_uid=>7612563068337958048
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7612564027994958049)
,p_page_process_id=>wwv_flow_imp.id(7612563068337958048)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(7612563529843958049)
,p_page_process_id=>wwv_flow_imp.id(7612563068337958048)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261025030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261025030055Z')
,p_created_by=>'DA.LEONG1@UNIANDES.EDU.CO'
,p_updated_by=>'DA.LEONG1@UNIANDES.EDU.CO'
);
end;
/
prompt --application/deployment/definition
begin
null;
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
