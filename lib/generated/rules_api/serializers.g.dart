// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers =
    (Serializers().toBuilder()
          ..add(CalcError.serializer)
          ..add(CalcErrorCodeEnum.serializer)
          ..add(CalcEvaluateRequest.serializer)
          ..add(CalcEvaluationResult.serializer)
          ..add(CalcSampleContext.serializer)
          ..add(CalculationAlgorithmType.serializer)
          ..add(CalculationMethod.serializer)
          ..add(CatalogListBrands200Response.serializer)
          ..add(CatalogListGrades200Response.serializer)
          ..add(CatalogListModels200Response.serializer)
          ..add(CatalogListSpecs200Response.serializer)
          ..add(CreateCalculationMethodRequest.serializer)
          ..add(CreateCatalogEntryRequest.serializer)
          ..add(CreateInspectionObjectRequest.serializer)
          ..add(CreateInspectionParameterRequest.serializer)
          ..add(CreateInspectionReportNameRequest.serializer)
          ..add(CreateInspectionSpecialtyRequest.serializer)
          ..add(CreateInspectionStandardRequest.serializer)
          ..add(CreateParamInterfaceRequest.serializer)
          ..add(CreateReportNameInterfaceRequest.serializer)
          ..add(CreateTechnicalRequirementRequest.serializer)
          ..add(ErrorResponse.serializer)
          ..add(InspectionBrand.serializer)
          ..add(
            InspectionDictionaryListObjectParameterLinks200Response.serializer,
          )
          ..add(
            InspectionDictionaryListObjectStandardLinks200Response.serializer,
          )
          ..add(InspectionDictionaryListObjects200Response.serializer)
          ..add(InspectionDictionaryListParameters200Response.serializer)
          ..add(InspectionDictionaryListSpecialties200Response.serializer)
          ..add(
            InspectionDictionaryListSpecialtyObjectLinks200Response.serializer,
          )
          ..add(
            InspectionDictionaryListStandardParameterLinks200Response
                .serializer,
          )
          ..add(InspectionDictionaryListStandards200Response.serializer)
          ..add(InspectionDictionaryUnlinkObjectParameterRequest.serializer)
          ..add(InspectionDictionaryUnlinkObjectStandardRequest.serializer)
          ..add(InspectionGrade.serializer)
          ..add(InspectionModel.serializer)
          ..add(InspectionObject.serializer)
          ..add(InspectionParameter.serializer)
          ..add(InspectionParameterSourceType.serializer)
          ..add(InspectionReportName.serializer)
          ..add(InspectionSpec.serializer)
          ..add(InspectionSpecialty.serializer)
          ..add(InspectionStandard.serializer)
          ..add(InspectionStandardRole.serializer)
          ..add(InspectionStandardStatus.serializer)
          ..add(ObjectParameterLink.serializer)
          ..add(ObjectReportNameLink.serializer)
          ..add(ObjectStandardLink.serializer)
          ..add(ParamInterface.serializer)
          ..add(ParamInterfaceLink.serializer)
          ..add(ParamInterfacesListParamInterfaceLinks200Response.serializer)
          ..add(ParamInterfacesListParamInterfaces200Response.serializer)
          ..add(ParamInterfacesUnlinkParamInterfaceRequest.serializer)
          ..add(QualificationLevel.serializer)
          ..add(ReportNameInterface.serializer)
          ..add(ReportNameInterfaceLink.serializer)
          ..add(
            ReportNameInterfacesListReportNameInterfaceLinks200Response
                .serializer,
          )
          ..add(
            ReportNameInterfacesListReportNameInterfaces200Response.serializer,
          )
          ..add(ReportNameInterfacesUnlinkReportNameInterfaceRequest.serializer)
          ..add(ReportNameParameterLink.serializer)
          ..add(ReportNameStandardLink.serializer)
          ..add(ReportNamesListObjectReportNameLinks200Response.serializer)
          ..add(ReportNamesListReportNameParameterLinks200Response.serializer)
          ..add(ReportNamesListReportNameStandardLinks200Response.serializer)
          ..add(ReportNamesListReportNames200Response.serializer)
          ..add(ReportNamesUnlinkObjectReportNameRequest.serializer)
          ..add(ReportNamesUnlinkReportNameParameterRequest.serializer)
          ..add(ReportNamesUnlinkReportNameStandardRequest.serializer)
          ..add(RequirementComparison.serializer)
          ..add(RequirementJudgmentMode.serializer)
          ..add(RequirementValueType.serializer)
          ..add(RequirementVerificationStatus.serializer)
          ..add(SpecialtyObjectLink.serializer)
          ..add(StandardParameterLink.serializer)
          ..add(TechnicalRequirement.serializer)
          ..add(UpdateCalculationMethodRequest.serializer)
          ..add(UpdateCatalogEntryRequest.serializer)
          ..add(UpdateInspectionObjectRequest.serializer)
          ..add(UpdateInspectionParameterRequest.serializer)
          ..add(UpdateInspectionReportNameRequest.serializer)
          ..add(UpdateInspectionSpecialtyRequest.serializer)
          ..add(UpdateInspectionStandardRequest.serializer)
          ..add(UpdateParamInterfaceRequest.serializer)
          ..add(UpdateReportNameInterfaceRequest.serializer)
          ..add(UpdateTechnicalRequirementRequest.serializer)
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(BuiltMap, const [
                const FullType(String),
                const FullType(double),
              ]),
            ]),
            () => ListBuilder<BuiltMap<String, double>>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(InspectionBrand)]),
            () => ListBuilder<InspectionBrand>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(InspectionGrade)]),
            () => ListBuilder<InspectionGrade>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(InspectionModel)]),
            () => ListBuilder<InspectionModel>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(InspectionObject)]),
            () => ListBuilder<InspectionObject>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(InspectionParameter),
            ]),
            () => ListBuilder<InspectionParameter>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(InspectionReportName),
            ]),
            () => ListBuilder<InspectionReportName>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(InspectionSpec)]),
            () => ListBuilder<InspectionSpec>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(InspectionSpecialty),
            ]),
            () => ListBuilder<InspectionSpecialty>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(InspectionStandard),
            ]),
            () => ListBuilder<InspectionStandard>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ObjectParameterLink),
            ]),
            () => ListBuilder<ObjectParameterLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ObjectReportNameLink),
            ]),
            () => ListBuilder<ObjectReportNameLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ObjectStandardLink),
            ]),
            () => ListBuilder<ObjectStandardLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(ParamInterface)]),
            () => ListBuilder<ParamInterface>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ParamInterfaceLink),
            ]),
            () => ListBuilder<ParamInterfaceLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ReportNameInterface),
            ]),
            () => ListBuilder<ReportNameInterface>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ReportNameInterfaceLink),
            ]),
            () => ListBuilder<ReportNameInterfaceLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ReportNameParameterLink),
            ]),
            () => ListBuilder<ReportNameParameterLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ReportNameStandardLink),
            ]),
            () => ListBuilder<ReportNameStandardLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(SpecialtyObjectLink),
            ]),
            () => ListBuilder<SpecialtyObjectLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(StandardParameterLink),
            ]),
            () => ListBuilder<StandardParameterLink>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType.nullable(double)]),
            () => ListBuilder<double?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(CalcError)]),
            () => ListBuilder<CalcError>(),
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
          ))
        .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
