// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers =
    (Serializers().toBuilder()
          ..add(AssignTaskRequest.serializer)
          ..add(AuthContext.serializer)
          ..add(AuthHeaderKind.serializer)
          ..add(AuthLogoutRequest.serializer)
          ..add(AuthState.serializer)
          ..add(AuthStateAnonymous.serializer)
          ..add(AuthStateAnonymousKindEnum.serializer)
          ..add(AuthStateAnonymousValue.serializer)
          ..add(AuthStateAnonymousValueKindEnum.serializer)
          ..add(AuthStateAuthenticated.serializer)
          ..add(AuthStateAuthenticatedKindEnum.serializer)
          ..add(AuthStateAuthenticatedValue.serializer)
          ..add(AuthStateAuthenticatedValueKindEnum.serializer)
          ..add(AuthStateAwaitingTenant.serializer)
          ..add(AuthStateAwaitingTenantKindEnum.serializer)
          ..add(AuthStateAwaitingTenantValue.serializer)
          ..add(AuthStateAwaitingTenantValueKindEnum.serializer)
          ..add(AuthStateIdle.serializer)
          ..add(AuthStateIdleKindEnum.serializer)
          ..add(AuthStateIdleValue.serializer)
          ..add(AuthStateIdleValueKindEnum.serializer)
          ..add(BackendConfig.serializer)
          ..add(BackendFeatures.serializer)
          ..add(BackendId.serializer)
          ..add(BackendRegistry.serializer)
          ..add(Contract.serializer)
          ..add(ContractStatus.serializer)
          ..add(ContractsListContracts200Response.serializer)
          ..add(CreateContractRequest.serializer)
          ..add(CreateSampleReceiptRequest.serializer)
          ..add(CreateSampleRequest.serializer)
          ..add(CreateTestRecordRequest.serializer)
          ..add(CurrentUser.serializer)
          ..add(CurrentUserSession.serializer)
          ..add(DashboardStats.serializer)
          ..add(DashboardStatsFunnelByStage.serializer)
          ..add(DashboardStatsQualifiedRateByMaterial.serializer)
          ..add(DashboardStatsReportCountByStatus.serializer)
          ..add(DashboardStatsReportOutputByStatus.serializer)
          ..add(ErrorResponse.serializer)
          ..add(FlowAction.serializer)
          ..add(FlowActionRequest.serializer)
          ..add(FlowActionResult.serializer)
          ..add(FlowHistoryEntry.serializer)
          ..add(FlowStatus.serializer)
          ..add(FrontendBindMetaFrontendBindSnapshot.serializer)
          ..add(LoginRequest.serializer)
          ..add(LoginResponse.serializer)
          ..add(MaterialQualifiedRate.serializer)
          ..add(MenuNode.serializer)
          ..add(MyTenant.serializer)
          ..add(OAuthGrantType.serializer)
          ..add(OAuthResponseType.serializer)
          ..add(PermissionSet.serializer)
          ..add(PrintFieldSchemaMismatchError.serializer)
          ..add(PrintFieldSchemaMismatchErrorCodeEnum.serializer)
          ..add(PrintForbiddenError.serializer)
          ..add(PrintForbiddenErrorCodeEnum.serializer)
          ..add(PrintRenderRequest.serializer)
          ..add(PrintRenderRequestFieldsValue.serializer)
          ..add(PrintRenderRequestFieldsValueAnyOfInner.serializer)
          ..add(PrintTemplateManifestItem.serializer)
          ..add(PrintTemplateNotFoundError.serializer)
          ..add(PrintTemplateNotFoundErrorCodeEnum.serializer)
          ..add(PrintTemplateSchema.serializer)
          ..add(PrintUnauthorizedError.serializer)
          ..add(PrintUnauthorizedErrorCodeEnum.serializer)
          ..add(ReceiptResult.serializer)
          ..add(ReceiptsListReceipts200Response.serializer)
          ..add(RefreshTokenRequest.serializer)
          ..add(RetestMode.serializer)
          ..add(Sample.serializer)
          ..add(SampleReceipt.serializer)
          ..add(SamplesListSamples200Response.serializer)
          ..add(SsoCallbackRequest.serializer)
          ..add(SsoRedirect.serializer)
          ..add(SummaryColumn.serializer)
          ..add(SummaryData.serializer)
          ..add(SwitchTenantRequest.serializer)
          ..add(TestRecord.serializer)
          ..add(TestRecordsListTestRecords200Response.serializer)
          ..add(TestRecordsSetVerdictRequest.serializer)
          ..add(TokenStorageKeys.serializer)
          ..add(TokenStorageKeysAccessTokenEnum.serializer)
          ..add(TokenStorageKeysActiveTenantIdEnum.serializer)
          ..add(TokenStorageKeysPermissionsCacheEnum.serializer)
          ..add(TokenStorageKeysRefreshTokenEnum.serializer)
          ..add(UpdateContractRequest.serializer)
          ..add(UpdateSampleExtRequest.serializer)
          ..add(UpdateSampleReceiptRequest.serializer)
          ..add(UpdateSampleRequest.serializer)
          ..add(UpdateTestRecordRequest.serializer)
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(BackendConfig)]),
            () => ListBuilder<BackendConfig>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Contract)]),
            () => ListBuilder<Contract>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(MenuNode)]),
            () => ListBuilder<MenuNode>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(MyTenant)]),
            () => ListBuilder<MyTenant>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(MyTenant)]),
            () => ListBuilder<MyTenant>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(MyTenant)]),
            () => ListBuilder<MyTenant>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(Sample)]),
            () => ListBuilder<Sample>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(SampleReceipt)]),
            () => ListBuilder<SampleReceipt>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(SummaryColumn)]),
            () => ListBuilder<SummaryColumn>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(BuiltMap, const [
                const FullType(String),
                const FullType(String),
              ]),
            ]),
            () => ListBuilder<BuiltMap<String, String>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(TestRecord)]),
            () => ListBuilder<TestRecord>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(PrintRenderRequestFieldsValue),
            ]),
            () => MapBuilder<String, PrintRenderRequestFieldsValue>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(FlowHistoryEntry)]),
            () => ListBuilder<FlowHistoryEntry>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
          ))
        .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
