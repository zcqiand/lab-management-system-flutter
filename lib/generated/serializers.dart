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
import 'package:lab_management_system_flutter/generated/model/contract.dart';
import 'package:lab_management_system_flutter/generated/model/contract_status.dart';
import 'package:lab_management_system_flutter/generated/model/contracts_list_contracts200_response.dart';
import 'package:lab_management_system_flutter/generated/model/create_contract_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_sample_receipt_request.dart';
import 'package:lab_management_system_flutter/generated/model/create_sample_request.dart';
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
import 'package:lab_management_system_flutter/generated/model/login_request.dart';
import 'package:lab_management_system_flutter/generated/model/login_response.dart';
import 'package:lab_management_system_flutter/generated/model/material_qualified_rate.dart';
import 'package:lab_management_system_flutter/generated/model/menu_node.dart';
import 'package:lab_management_system_flutter/generated/model/my_tenant.dart';
import 'package:lab_management_system_flutter/generated/model/o_auth_grant_type.dart';
import 'package:lab_management_system_flutter/generated/model/o_auth_response_type.dart';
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
import 'package:lab_management_system_flutter/generated/model/receipt_result.dart';
import 'package:lab_management_system_flutter/generated/model/receipts_list_receipts200_response.dart';
import 'package:lab_management_system_flutter/generated/model/refresh_token_request.dart';
import 'package:lab_management_system_flutter/generated/model/retest_mode.dart';
import 'package:lab_management_system_flutter/generated/model/sample.dart';
import 'package:lab_management_system_flutter/generated/model/sample_receipt.dart';
import 'package:lab_management_system_flutter/generated/model/samples_list_samples200_response.dart';
import 'package:lab_management_system_flutter/generated/model/sso_callback_request.dart';
import 'package:lab_management_system_flutter/generated/model/sso_redirect.dart';
import 'package:lab_management_system_flutter/generated/model/summary_column.dart';
import 'package:lab_management_system_flutter/generated/model/summary_data.dart';
import 'package:lab_management_system_flutter/generated/model/switch_tenant_request.dart';
import 'package:lab_management_system_flutter/generated/model/test_record.dart';
import 'package:lab_management_system_flutter/generated/model/test_records_list_test_records200_response.dart';
import 'package:lab_management_system_flutter/generated/model/test_records_set_verdict_request.dart';
import 'package:lab_management_system_flutter/generated/model/token_storage_keys.dart';
import 'package:lab_management_system_flutter/generated/model/update_contract_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_sample_ext_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_sample_receipt_request.dart';
import 'package:lab_management_system_flutter/generated/model/update_sample_request.dart';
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
  Contract,
  ContractStatus,
  ContractsListContracts200Response,
  CreateContractRequest,
  CreateSampleReceiptRequest,
  CreateSampleRequest,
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
  LoginRequest,
  LoginResponse,
  MaterialQualifiedRate,
  MenuNode,
  MyTenant,
  OAuthGrantType,
  OAuthResponseType,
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
  ReceiptResult,
  ReceiptsListReceipts200Response,
  RefreshTokenRequest,
  RetestMode,
  Sample,
  SampleReceipt,
  SamplesListSamples200Response,
  SsoCallbackRequest,
  SsoRedirect,
  SummaryColumn,
  SummaryData,
  SwitchTenantRequest,
  TestRecord,
  TestRecordsListTestRecords200Response,
  TestRecordsSetVerdictRequest,
  TokenStorageKeys,
  UpdateContractRequest,
  UpdateSampleExtRequest,
  UpdateSampleReceiptRequest,
  UpdateSampleRequest,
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
            const FullType(BuiltList, [FullType(SummaryColumn)]),
            () => ListBuilder<SummaryColumn>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(BackendConfig)]),
            () => ListBuilder<BackendConfig>(),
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
            const FullType(BuiltList, [FullType(MenuNode)]),
            () => ListBuilder<MenuNode>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(FlowHistoryEntry)]),
            () => ListBuilder<FlowHistoryEntry>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(FlowActionResult)]),
            () => ListBuilder<FlowActionResult>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [
              FullType(BuiltMap, [FullType(String), FullType(String)]),
            ]),
            () => ListBuilder<BuiltMap<String, String>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, [
              FullType(String),
              FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(SampleReceipt)]),
            () => ListBuilder<SampleReceipt>(),
          )
          ..add(const OneOfSerializer())
          ..add(const AnyOfSerializer())
          ..add(const DateSerializer())
          ..add(Iso8601DateTimeSerializer()))
        .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
