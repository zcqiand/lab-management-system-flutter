//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:lab_management_system_flutter/generated/date_serializer.dart';
import 'package:lab_management_system_flutter/generated/model/date.dart';

import 'package:lab_management_system_flutter/generated/model/assign_task_request.dart';
import 'package:lab_management_system_flutter/generated/model/auth_context.dart';
import 'package:lab_management_system_flutter/generated/model/auth_header_kind.dart';
import 'package:lab_management_system_flutter/generated/model/auth_logout_request.dart';
import 'package:lab_management_system_flutter/generated/model/auth_state.dart';
import 'package:lab_management_system_flutter/generated/model/auth_state_anonymous.dart';
import 'package:lab_management_system_flutter/generated/model/auth_state_anonymous_value.dart';
import 'package:lab_management_system_flutter/generated/model/auth_state_authenticated.dart';
import 'package:lab_management_system_flutter/generated/model/auth_state_authenticated_value.dart';
import 'package:lab_management_system_flutter/generated/model/auth_state_awaiting_tenant.dart';
import 'package:lab_management_system_flutter/generated/model/auth_state_awaiting_tenant_value.dart';
import 'package:lab_management_system_flutter/generated/model/auth_state_idle.dart';
import 'package:lab_management_system_flutter/generated/model/auth_state_idle_value.dart';
import 'package:lab_management_system_flutter/generated/model/backend_config.dart';
import 'package:lab_management_system_flutter/generated/model/backend_features.dart';
import 'package:lab_management_system_flutter/generated/model/backend_id.dart';
import 'package:lab_management_system_flutter/generated/model/backend_registry.dart';
import 'package:lab_management_system_flutter/generated/model/calc_error.dart';
import 'package:lab_management_system_flutter/generated/model/calc_evaluate_request.dart';
import 'package:lab_management_system_flutter/generated/model/calc_evaluation_result.dart';
import 'package:lab_management_system_flutter/generated/model/calc_sample_context.dart';
import 'package:lab_management_system_flutter/generated/model/calculation_algorithm_type.dart';
import 'package:lab_management_system_flutter/generated/model/calculation_method.dart';
import 'package:lab_management_system_flutter/generated/model/catalog_list_brands200_response.dart';
import 'package:lab_management_system_flutter/generated/model/catalog_list_grades200_response.dart';
import 'package:lab_management_system_flutter/generated/model/catalog_list_models200_response.dart';
import 'package:lab_management_system_flutter/generated/model/catalog_list_specs200_response.dart';
import 'package:lab_management_system_flutter/generated/model/contract.dart';
import 'package:lab_management_system_flutter/generated/model/contract_status.dart';
import 'package:lab_management_system_flutter/generated/model/contracts_list_contracts200_response.dart';
import 'package:lab_management_system_flutter/generated/model/create_calculation_method_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_catalog_entry_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_contract_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_inspection_object_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_inspection_parameter_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_inspection_report_name_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_inspection_specialty_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_inspection_standard_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_param_interface_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_report_name_interface_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_sample_receipt_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_sample_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_technical_requirement_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_test_record_request.dart';
import 'package:lab_management_system_flutter/generated/model/current_user.dart';
import 'package:lab_management_system_flutter/generated/model/current_user_session.dart';
import 'package:lab_management_system_flutter/generated/model/dashboard_stats.dart';
import 'package:lab_management_system_flutter/generated/model/dashboard_stats_funnel_by_stage.dart';
import 'package:lab_management_system_flutter/generated/model/dashboard_stats_qualified_rate_by_material.dart';
import 'package:lab_management_system_flutter/generated/model/dashboard_stats_report_count_by_status.dart';
import 'package:lab_management_system_flutter/generated/model/dashboard_stats_report_output_by_status.dart';
import 'package:lab_management_system_flutter/generated/model/error_response.dart';
import 'package:lab_management_system_flutter/generated/model/flow_action.dart';
import 'package:lab_management_system_flutter/generated/model/flow_action_request.dart';
import 'package:lab_management_system_flutter/generated/model/flow_action_result.dart';
import 'package:lab_management_system_flutter/generated/model/flow_history_entry.dart';
import 'package:lab_management_system_flutter/generated/model/flow_status.dart';
import 'package:lab_management_system_flutter/generated/model/frontend_bind_meta_frontend_bind_snapshot.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_brand.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_dictionary_list_object_parameter_links200_response.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_dictionary_list_object_standard_links200_response.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_dictionary_list_objects200_response.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_dictionary_list_parameters200_response.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_dictionary_list_specialties200_response.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_dictionary_list_specialty_object_links200_response.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_dictionary_list_standard_parameter_links200_response.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_dictionary_list_standards200_response.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_dictionary_unlink_object_parameter_request.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_dictionary_unlink_object_standard_request.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_grade.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_model.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_object.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_parameter.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_parameter_source_type.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_report_name.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_spec.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_specialty.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_standard.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_standard_role.dart';
import 'package:lab_management_system_flutter/generated/model/inspection_standard_status.dart';
import 'package:lab_management_system_flutter/generated/model/login_request.dart';
import 'package:lab_management_system_flutter/generated/model/login_response.dart';
import 'package:lab_management_system_flutter/generated/model/material_qualified_rate.dart';
import 'package:lab_management_system_flutter/generated/model/menu_node.dart';
import 'package:lab_management_system_flutter/generated/model/my_tenant.dart';
import 'package:lab_management_system_flutter/generated/model/o_auth_grant_type.dart';
import 'package:lab_management_system_flutter/generated/model/o_auth_response_type.dart';
import 'package:lab_management_system_flutter/generated/model/object_parameter_link.dart';
import 'package:lab_management_system_flutter/generated/model/object_report_name_link.dart';
import 'package:lab_management_system_flutter/generated/model/object_standard_link.dart';
import 'package:lab_management_system_flutter/generated/model/param_interface.dart';
import 'package:lab_management_system_flutter/generated/model/param_interface_link.dart';
import 'package:lab_management_system_flutter/generated/model/param_interfaces_list_param_interface_links200_response.dart';
import 'package:lab_management_system_flutter/generated/model/param_interfaces_list_param_interfaces200_response.dart';
import 'package:lab_management_system_flutter/generated/model/param_interfaces_unlink_param_interface_request.dart';
import 'package:lab_management_system_flutter/generated/model/permission_set.dart';
import 'package:lab_management_system_flutter/generated/model/print_field_schema_mismatch_error.dart';
import 'package:lab_management_system_flutter/generated/model/print_forbidden_error.dart';
import 'package:lab_management_system_flutter/generated/model/print_render_request.dart';
import 'package:lab_management_system_flutter/generated/model/print_render_request_fields_value.dart';
import 'package:lab_management_system_flutter/generated/model/print_render_request_fields_value_any_of_inner.dart';
import 'package:lab_management_system_flutter/generated/model/print_template_manifest_item.dart';
import 'package:lab_management_system_flutter/generated/model/print_template_not_found_error.dart';
import 'package:lab_management_system_flutter/generated/model/print_template_schema.dart';
import 'package:lab_management_system_flutter/generated/model/print_unauthorized_error.dart';
import 'package:lab_management_system_flutter/generated/model/qualification_level.dart';
import 'package:lab_management_system_flutter/generated/model/receipt_result.dart';
import 'package:lab_management_system_flutter/generated/model/receipts_list_receipts200_response.dart';
import 'package:lab_management_system_flutter/generated/model/refresh_token_request.dart';
import 'package:lab_management_system_flutter/generated/model/report_name_interface.dart';
import 'package:lab_management_system_flutter/generated/model/report_name_interface_link.dart';
import 'package:lab_management_system_flutter/generated/model/report_name_interfaces_list_report_name_interface_links200_response.dart';
import 'package:lab_management_system_flutter/generated/model/report_name_interfaces_list_report_name_interfaces200_response.dart';
import 'package:lab_management_system_flutter/generated/model/report_name_interfaces_unlink_report_name_interface_request.dart';
import 'package:lab_management_system_flutter/generated/model/report_name_parameter_link.dart';
import 'package:lab_management_system_flutter/generated/model/report_name_standard_link.dart';
import 'package:lab_management_system_flutter/generated/model/report_names_list_object_report_name_links200_response.dart';
import 'package:lab_management_system_flutter/generated/model/report_names_list_report_name_parameter_links200_response.dart';
import 'package:lab_management_system_flutter/generated/model/report_names_list_report_name_standard_links200_response.dart';
import 'package:lab_management_system_flutter/generated/model/report_names_list_report_names200_response.dart';
import 'package:lab_management_system_flutter/generated/model/report_names_unlink_object_report_name_request.dart';
import 'package:lab_management_system_flutter/generated/model/report_names_unlink_report_name_parameter_request.dart';
import 'package:lab_management_system_flutter/generated/model/report_names_unlink_report_name_standard_request.dart';
import 'package:lab_management_system_flutter/generated/model/requirement_comparison.dart';
import 'package:lab_management_system_flutter/generated/model/requirement_judgment_mode.dart';
import 'package:lab_management_system_flutter/generated/model/requirement_value_type.dart';
import 'package:lab_management_system_flutter/generated/model/requirement_verification_status.dart';
import 'package:lab_management_system_flutter/generated/model/retest_mode.dart';
import 'package:lab_management_system_flutter/generated/model/sample.dart';
import 'package:lab_management_system_flutter/generated/model/sample_receipt.dart';
import 'package:lab_management_system_flutter/generated/model/samples_list_samples200_response.dart';
import 'package:lab_management_system_flutter/generated/model/specialty_object_link.dart';
import 'package:lab_management_system_flutter/generated/model/sso_callback_request.dart';
import 'package:lab_management_system_flutter/generated/model/sso_redirect.dart';
import 'package:lab_management_system_flutter/generated/model/standard_parameter_link.dart';
import 'package:lab_management_system_flutter/generated/model/summary_column.dart';
import 'package:lab_management_system_flutter/generated/model/summary_data.dart';
import 'package:lab_management_system_flutter/generated/model/switch_tenant_request.dart';
import 'package:lab_management_system_flutter/generated/model/technical_requirement.dart';
import 'package:lab_management_system_flutter/generated/model/test_record.dart';
import 'package:lab_management_system_flutter/generated/model/test_records_list_test_records200_response.dart';
import 'package:lab_management_system_flutter/generated/model/test_records_set_verdict_request.dart';
import 'package:lab_management_system_flutter/generated/model/token_storage_keys.dart';
import 'package:lab_management_system_flutter/generated/model/update_calculation_method_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_catalog_entry_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_contract_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_inspection_object_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_inspection_parameter_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_inspection_report_name_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_inspection_specialty_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_inspection_standard_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_param_interface_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_report_name_interface_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_sample_ext_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_sample_receipt_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_sample_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_technical_requirement_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_test_record_request.dart';

part 'serializers.g.dart';

@SerializersFor([
  AssignTaskRequest,
  AuthContext,
  AuthHeaderKind,
  AuthLogoutRequest,
  AuthState,
  AuthStateAnonymous,
  AuthStateAnonymousValue,
  AuthStateAuthenticated,
  AuthStateAuthenticatedValue,
  AuthStateAwaitingTenant,
  AuthStateAwaitingTenantValue,
  AuthStateIdle,
  AuthStateIdleValue,
  BackendConfig,
  BackendFeatures,
  BackendId,
  BackendRegistry,
  CalcError,
  CalcEvaluateRequest,
  CalcEvaluationResult,
  CalcSampleContext,
  CalculationAlgorithmType,
  CalculationMethod,
  CatalogListBrands200Response,
  CatalogListGrades200Response,
  CatalogListModels200Response,
  CatalogListSpecs200Response,
  Contract,
  ContractStatus,
  ContractsListContracts200Response,
  CreateCalculationMethodRequest,
  CreateCatalogEntryRequest,
  CreateContractRequest,
  CreateInspectionObjectRequest,
  CreateInspectionParameterRequest,
  CreateInspectionReportNameRequest,
  CreateInspectionSpecialtyRequest,
  CreateInspectionStandardRequest,
  CreateParamInterfaceRequest,
  CreateReportNameInterfaceRequest,
  CreateSampleReceiptRequest,
  CreateSampleRequest,
  CreateTechnicalRequirementRequest,
  CreateTestRecordRequest,
  CurrentUser,
  CurrentUserSession,
  DashboardStats,
  DashboardStatsFunnelByStage,
  DashboardStatsQualifiedRateByMaterial,
  DashboardStatsReportCountByStatus,
  DashboardStatsReportOutputByStatus,
  ErrorResponse,
  FlowAction,
  FlowActionRequest,
  FlowActionResult,
  FlowHistoryEntry,
  FlowStatus,
  FrontendBindMetaFrontendBindSnapshot,
  InspectionBrand,
  InspectionDictionaryListObjectParameterLinks200Response,
  InspectionDictionaryListObjectStandardLinks200Response,
  InspectionDictionaryListObjects200Response,
  InspectionDictionaryListParameters200Response,
  InspectionDictionaryListSpecialties200Response,
  InspectionDictionaryListSpecialtyObjectLinks200Response,
  InspectionDictionaryListStandardParameterLinks200Response,
  InspectionDictionaryListStandards200Response,
  InspectionDictionaryUnlinkObjectParameterRequest,
  InspectionDictionaryUnlinkObjectStandardRequest,
  InspectionGrade,
  InspectionModel,
  InspectionObject,
  InspectionParameter,
  InspectionParameterSourceType,
  InspectionReportName,
  InspectionSpec,
  InspectionSpecialty,
  InspectionStandard,
  InspectionStandardRole,
  InspectionStandardStatus,
  LoginRequest,
  LoginResponse,
  MaterialQualifiedRate,
  MenuNode,
  MyTenant,
  OAuthGrantType,
  OAuthResponseType,
  ObjectParameterLink,
  ObjectReportNameLink,
  ObjectStandardLink,
  ParamInterface,
  ParamInterfaceLink,
  ParamInterfacesListParamInterfaceLinks200Response,
  ParamInterfacesListParamInterfaces200Response,
  ParamInterfacesUnlinkParamInterfaceRequest,
  PermissionSet,
  PrintFieldSchemaMismatchError,
  PrintForbiddenError,
  PrintRenderRequest,
  PrintRenderRequestFieldsValue,
  PrintRenderRequestFieldsValueAnyOfInner,
  PrintTemplateManifestItem,
  PrintTemplateNotFoundError,
  PrintTemplateSchema,
  PrintUnauthorizedError,
  QualificationLevel,
  ReceiptResult,
  ReceiptsListReceipts200Response,
  RefreshTokenRequest,
  ReportNameInterface,
  ReportNameInterfaceLink,
  ReportNameInterfacesListReportNameInterfaceLinks200Response,
  ReportNameInterfacesListReportNameInterfaces200Response,
  ReportNameInterfacesUnlinkReportNameInterfaceRequest,
  ReportNameParameterLink,
  ReportNameStandardLink,
  ReportNamesListObjectReportNameLinks200Response,
  ReportNamesListReportNameParameterLinks200Response,
  ReportNamesListReportNameStandardLinks200Response,
  ReportNamesListReportNames200Response,
  ReportNamesUnlinkObjectReportNameRequest,
  ReportNamesUnlinkReportNameParameterRequest,
  ReportNamesUnlinkReportNameStandardRequest,
  RequirementComparison,
  RequirementJudgmentMode,
  RequirementValueType,
  RequirementVerificationStatus,
  RetestMode,
  Sample,
  SampleReceipt,
  SamplesListSamples200Response,
  SpecialtyObjectLink,
  SsoCallbackRequest,
  SsoRedirect,
  StandardParameterLink,
  SummaryColumn,
  SummaryData,
  SwitchTenantRequest,
  TechnicalRequirement,
  TestRecord,
  TestRecordsListTestRecords200Response,
  TestRecordsSetVerdictRequest,
  TokenStorageKeys,
  UpdateCalculationMethodRequest,
  UpdateCatalogEntryRequest,
  UpdateContractRequest,
  UpdateInspectionObjectRequest,
  UpdateInspectionParameterRequest,
  UpdateInspectionReportNameRequest,
  UpdateInspectionSpecialtyRequest,
  UpdateInspectionStandardRequest,
  UpdateParamInterfaceRequest,
  UpdateReportNameInterfaceRequest,
  UpdateSampleExtRequest,
  UpdateSampleReceiptRequest,
  UpdateSampleRequest,
  UpdateTechnicalRequirementRequest,
  UpdateTestRecordRequest,
])
Serializers serializers =
    (_$serializers.toBuilder()
          ..addBuilderFactory(
            const FullType(BuiltMap, [FullType(String), FullType(String)]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, [
              FullType(String),
              FullType(PrintRenderRequestFieldsValue),
            ]),
            () => MapBuilder<String, PrintRenderRequestFieldsValue>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType.nullable(double)]),
            () => ListBuilder<double>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ParamInterface)]),
            () => ListBuilder<ParamInterface>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(Contract)]),
            () => ListBuilder<Contract>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(TestRecord)]),
            () => ListBuilder<TestRecord>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(TechnicalRequirement)]),
            () => ListBuilder<TechnicalRequirement>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(Sample)]),
            () => ListBuilder<Sample>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(PrintTemplateManifestItem)]),
            () => ListBuilder<PrintTemplateManifestItem>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(MyTenant)]),
            () => ListBuilder<MyTenant>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(FlowActionResult)]),
            () => ListBuilder<FlowActionResult>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [
              FullType(BuiltMap, [FullType(String), FullType(double)]),
            ]),
            () => ListBuilder<BuiltMap<String, double>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(InspectionParameter)]),
            () => ListBuilder<InspectionParameter>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ObjectStandardLink)]),
            () => ListBuilder<ObjectStandardLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ObjectReportNameLink)]),
            () => ListBuilder<ObjectReportNameLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(CalculationMethod)]),
            () => ListBuilder<CalculationMethod>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ReportNameStandardLink)]),
            () => ListBuilder<ReportNameStandardLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ObjectParameterLink)]),
            () => ListBuilder<ObjectParameterLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(SampleReceipt)]),
            () => ListBuilder<SampleReceipt>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, [FullType(String), FullType(double)]),
            () => MapBuilder<String, double>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(SummaryColumn)]),
            () => ListBuilder<SummaryColumn>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(InspectionBrand)]),
            () => ListBuilder<InspectionBrand>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(InspectionSpec)]),
            () => ListBuilder<InspectionSpec>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(StandardParameterLink)]),
            () => ListBuilder<StandardParameterLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(InspectionStandard)]),
            () => ListBuilder<InspectionStandard>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(BackendConfig)]),
            () => ListBuilder<BackendConfig>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(InspectionReportName)]),
            () => ListBuilder<InspectionReportName>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(CalcError)]),
            () => ListBuilder<CalcError>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(InspectionGrade)]),
            () => ListBuilder<InspectionGrade>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(InspectionModel)]),
            () => ListBuilder<InspectionModel>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ReportNameInterfaceLink)]),
            () => ListBuilder<ReportNameInterfaceLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(InspectionObject)]),
            () => ListBuilder<InspectionObject>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ParamInterfaceLink)]),
            () => ListBuilder<ParamInterfaceLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(MenuNode)]),
            () => ListBuilder<MenuNode>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(FlowHistoryEntry)]),
            () => ListBuilder<FlowHistoryEntry>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [
              FullType(BuiltMap, [FullType(String), FullType(String)]),
            ]),
            () => ListBuilder<BuiltMap<String, String>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ReportNameInterface)]),
            () => ListBuilder<ReportNameInterface>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(SpecialtyObjectLink)]),
            () => ListBuilder<SpecialtyObjectLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ReportNameParameterLink)]),
            () => ListBuilder<ReportNameParameterLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, [
              FullType(String),
              FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(InspectionSpecialty)]),
            () => ListBuilder<InspectionSpecialty>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..add(const OneOfSerializer())
          ..add(const AnyOfSerializer())
          ..add(const DateSerializer())
          ..add(Iso8601DateTimeSerializer()))
        .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
