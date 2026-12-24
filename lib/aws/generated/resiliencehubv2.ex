# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.Resiliencehubv2 do
  @moduledoc """
  The next generation of AWS Resilience Hub is the single location in AWS where
  you assess and improve the resilience of your critical applications.

  It helps Site Reliability Engineers (SREs) and development teams proactively
  reason about resilience at scale — identifying failure modes, discovering hidden
  dependencies, and report on progress across the enterprise.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:

      access_denied_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      achievability() :: %{
        "availabilitySlo" => list(any()),
        "dataRecoveryTimeBetweenBackups" => list(any()),
        "multiAzRtoRpo" => list(any()),
        "multiRegionRtoRpo" => list(any())
      }

  """
  @type achievability() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      alarm_state_change_detail() :: %{
        "previousState" => list(any()),
        "reason" => [String.t() | atom()],
        "state" => list(any())
      }

  """
  @type alarm_state_change_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      assertion() :: %{
        "assertionId" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "serviceArn" => String.t() | atom(),
        "source" => list(any()),
        "text" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type assertion() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      assertion_created_metadata() :: %{
        "assertionId" => [String.t() | atom()],
        "assertionName" => [String.t() | atom()]
      }

  """
  @type assertion_created_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      assertion_deleted_metadata() :: %{
        "assertionId" => [String.t() | atom()],
        "assertionName" => [String.t() | atom()]
      }

  """
  @type assertion_deleted_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      assertion_updated_metadata() :: %{
        "assertionId" => [String.t() | atom()],
        "assertionName" => [String.t() | atom()]
      }

  """
  @type assertion_updated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      assessment_cost() :: %{
        "amount" => [float()],
        "currency" => list(any())
      }

  """
  @type assessment_cost() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      assessment_summary() :: %{
        "achievability" => achievability(),
        "assessmentCost" => assessment_cost(),
        "assessmentId" => String.t() | atom(),
        "assessmentStatus" => list(any()),
        "assessmentStep" => list(any()),
        "billableAssessmentUnitCount" => [integer()],
        "endedAt" => [non_neg_integer()],
        "errorCode" => list(any()),
        "errorMessage" => [String.t() | atom()],
        "serviceArn" => String.t() | atom(),
        "startedAt" => [non_neg_integer()],
        "totalFindings" => [integer()]
      }

  """
  @type assessment_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associated_system() :: %{
        "systemArn" => String.t() | atom(),
        "systemName" => String.t() | atom(),
        "userJourneyIds" => list(String.t() | atom())
      }

  """
  @type associated_system() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      attributed_resource() :: %{
        "awsRegion" => String.t() | atom(),
        "identifier" => [String.t() | atom()],
        "name" => [String.t() | atom()],
        "queryCount" => [float()],
        "resourceType" => [String.t() | atom()]
      }

  """
  @type attributed_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      availability_slo() :: %{
        "target" => [float()]
      }

  """
  @type availability_slo() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_assertion_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("serviceArn") => String.t() | atom(),
        required("text") => String.t() | atom()
      }

  """
  @type create_assertion_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_assertion_response() :: %{
        "assertion" => assertion()
      }

  """
  @type create_assertion_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_input_source_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("resourceConfiguration") => list(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type create_input_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_input_source_response() :: %{
        "inputSourceId" => String.t() | atom(),
        "serviceArn" => String.t() | atom()
      }

  """
  @type create_input_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_policy_request() :: %{
        optional("availabilitySlo") => availability_slo(),
        optional("clientToken") => String.t() | atom(),
        optional("dataRecovery") => data_recovery_targets(),
        optional("description") => String.t() | atom(),
        optional("kmsKeyId") => String.t() | atom(),
        optional("multiAz") => multi_az_targets(),
        optional("multiRegion") => multi_region_targets(),
        optional("sharingEnabled") => [boolean()],
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_policy_response() :: %{
        "policy" => policy()
      }

  """
  @type create_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_report_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("testRunId") => String.t() | atom(),
        required("reportType") => list(any()),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type create_report_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_report_response() :: %{
        "reportGenerationResult" => report_generation_result()
      }

  """
  @type create_report_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_function_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        required("criticality") => list(any()),
        required("name") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type create_service_function_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_function_resources_request() :: %{
        required("resources") => list([String.t() | atom()]()),
        required("serviceArn") => String.t() | atom(),
        required("serviceFunctionId") => String.t() | atom()
      }

  """
  @type create_service_function_resources_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_function_resources_response() :: %{
        "resources" => list([String.t() | atom()]()),
        "serviceArn" => String.t() | atom(),
        "serviceFunctionId" => String.t() | atom()
      }

  """
  @type create_service_function_resources_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_function_response() :: %{
        "serviceFunction" => service_function()
      }

  """
  @type create_service_function_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_request() :: %{
        optional("associatedSystems") => list(associated_system()),
        optional("clientToken") => String.t() | atom(),
        optional("dependencyDiscovery") => list(any()),
        optional("description") => String.t() | atom(),
        optional("devOpsAgentConfiguration") => dev_ops_agent_configuration(),
        optional("kmsKeyId") => String.t() | atom(),
        optional("policyArn") => String.t() | atom(),
        optional("reportConfiguration") => service_report_configuration(),
        optional("tags") => map(),
        required("name") => String.t() | atom(),
        required("permissionModel") => permission_model(),
        required("regions") => list(String.t() | atom())
      }

  """
  @type create_service_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_response() :: %{
        "service" => service()
      }

  """
  @type create_service_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_system_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("kmsKeyId") => String.t() | atom(),
        optional("sharingEnabled") => [boolean()],
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_system_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_system_response() :: %{
        "system" => system()
      }

  """
  @type create_system_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_test_request() :: %{
        optional("loggingConfiguration") => logging_configuration(),
        optional("parameters") => map(),
        optional("roleName") => String.t() | atom(),
        optional("stopConditions") => list(stop_condition()),
        optional("testTemplateVersion") => String.t() | atom(),
        required("serviceArn") => String.t() | atom(),
        required("testTemplateArn") => String.t() | atom()
      }

  """
  @type create_test_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_test_response() :: %{
        "test" => test()
      }

  """
  @type create_test_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_test_template_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("sharingEnabled") => [boolean()],
        optional("tags") => map(),
        required("actions") => list(test_template_action_input()),
        required("description") => String.t() | atom(),
        required("evaluationCriteria") => list(any()),
        required("name") => String.t() | atom(),
        required("testBoundary") => list(any())
      }

  """
  @type create_test_template_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_test_template_response() :: %{
        "testTemplate" => test_template()
      }

  """
  @type create_test_template_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_test_template_version_request() :: %{
        optional("actions") => list(test_template_action_input()),
        optional("clientToken") => String.t() | atom(),
        optional("evaluationCriteria") => list(any()),
        optional("versionDescription") => String.t() | atom(),
        required("testTemplateArn") => String.t() | atom()
      }

  """
  @type create_test_template_version_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_test_template_version_response() :: %{
        "testTemplate" => test_template()
      }

  """
  @type create_test_template_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_user_journey_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("policyArn") => String.t() | atom(),
        required("name") => String.t() | atom(),
        required("systemArn") => String.t() | atom()
      }

  """
  @type create_user_journey_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_user_journey_response() :: %{
        "userJourney" => user_journey()
      }

  """
  @type create_user_journey_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cross_account_role() :: %{
        "crossAccountRoleArn" => String.t() | atom(),
        "externalId" => [String.t() | atom()]
      }

  """
  @type cross_account_role() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_recovery_targets() :: %{
        "timeBetweenBackupsInMinutes" => [integer()]
      }

  """
  @type data_recovery_targets() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_assertion_request() :: %{
        required("assertionId") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type delete_assertion_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_assertion_response() :: %{
        "assertionId" => String.t() | atom()
      }

  """
  @type delete_assertion_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_input_source_request() :: %{
        required("inputSourceId") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type delete_input_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_input_source_response() :: %{
        "inputSourceId" => String.t() | atom(),
        "serviceArn" => String.t() | atom()
      }

  """
  @type delete_input_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_policy_request() :: %{
        required("policyArn") => String.t() | atom()
      }

  """
  @type delete_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_policy_response() :: %{
        "policyArn" => String.t() | atom()
      }

  """
  @type delete_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_service_function_request() :: %{
        required("serviceArn") => String.t() | atom(),
        required("serviceFunctionId") => String.t() | atom()
      }

  """
  @type delete_service_function_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_service_function_resources_request() :: %{
        required("resources") => list([String.t() | atom()]()),
        required("serviceArn") => String.t() | atom(),
        required("serviceFunctionId") => String.t() | atom()
      }

  """
  @type delete_service_function_resources_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_service_function_resources_response() :: %{
        "resources" => list([String.t() | atom()]()),
        "serviceArn" => String.t() | atom(),
        "serviceFunctionId" => String.t() | atom()
      }

  """
  @type delete_service_function_resources_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_service_function_response() :: %{
        "serviceFunctionId" => String.t() | atom()
      }

  """
  @type delete_service_function_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_service_request() :: %{
        required("serviceArn") => String.t() | atom()
      }

  """
  @type delete_service_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_service_response() :: %{
        "serviceArn" => String.t() | atom()
      }

  """
  @type delete_service_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_system_request() :: %{
        required("systemArn") => String.t() | atom()
      }

  """
  @type delete_system_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_system_response() :: %{
        "systemArn" => String.t() | atom()
      }

  """
  @type delete_system_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_test_request() :: %{
        required("serviceArn") => String.t() | atom(),
        required("testId") => String.t() | atom()
      }

  """
  @type delete_test_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_test_response() :: %{
        "testId" => String.t() | atom()
      }

  """
  @type delete_test_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_test_sources_request() :: %{
        required("serviceArn") => String.t() | atom(),
        required("testId") => String.t() | atom(),
        required("testSources") => list(list())
      }

  """
  @type delete_test_sources_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_test_sources_response() :: %{}

  """
  @type delete_test_sources_response() :: %{}

  @typedoc """

  ## Example:

      delete_test_template_request() :: %{
        required("testTemplateArn") => String.t() | atom()
      }

  """
  @type delete_test_template_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_test_template_response() :: %{
        "testTemplateArn" => String.t() | atom()
      }

  """
  @type delete_test_template_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_user_journey_request() :: %{
        required("systemArn") => String.t() | atom(),
        required("userJourneyId") => String.t() | atom()
      }

  """
  @type delete_user_journey_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_user_journey_response() :: %{
        "userJourneyId" => String.t() | atom()
      }

  """
  @type delete_user_journey_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dependency_discovery_config() :: %{
        "eligibleResourceCount" => [integer()],
        "message" => [String.t() | atom()],
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type dependency_discovery_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dependency_insight() :: %{
        "category" => list(any()),
        "description" => [String.t() | atom()]
      }

  """
  @type dependency_insight() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dependency_summary() :: %{
        "attributedResourceCount" => [integer()],
        "comment" => [String.t() | atom()],
        "criticality" => list(any()),
        "dependencyId" => String.t() | atom(),
        "dependencyName" => [String.t() | atom()],
        "dnsName" => [String.t() | atom()],
        "lastDetectedTime" => [non_neg_integer()],
        "location" => [String.t() | atom()],
        "provider" => [String.t() | atom()],
        "queryRange" => query_range(),
        "serviceArn" => String.t() | atom(),
        "sourceRegions" => list(String.t() | atom()),
        "topAttributedResources" => list(attributed_resource())
      }

  """
  @type dependency_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dev_ops_agent_configuration() :: %{
        "agentSpaceArn" => String.t() | atom()
      }

  """
  @type dev_ops_agent_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dev_ops_agent_configuration_view() :: %{
        "agentSpaceArn" => String.t() | atom(),
        "agentSpaceId" => String.t() | atom(),
        "connectedAt" => [non_neg_integer()],
        "operatorAppUrl" => [String.t() | atom()],
        "region" => String.t() | atom(),
        "status" => list(any()),
        "statusReason" => [String.t() | atom()]
      }

  """
  @type dev_ops_agent_configuration_view() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dev_ops_agent_investigation() :: %{
        "confidence" => list(any()),
        "deepLink" => [String.t() | atom()],
        "status" => list(any()),
        "summary" => [String.t() | atom()],
        "verdict" => list(any())
      }

  """
  @type dev_ops_agent_investigation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disaster_recovery_source() :: %{
        "policyName" => String.t() | atom(),
        "source" => list(any()),
        "value" => [String.t() | atom()]
      }

  """
  @type disaster_recovery_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      edge_property_summary() :: %{
        "label" => [String.t() | atom()],
        "topologyType" => list(any())
      }

  """
  @type edge_property_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      effective_policy_values() :: %{
        "availabilitySlo" => slo_source(),
        "dataRecoveryTimeBetweenBackups" => target_source(),
        "multiAzDrApproach" => disaster_recovery_source(),
        "multiAzRpo" => target_source(),
        "multiAzRto" => target_source(),
        "multiRegionDrApproach" => disaster_recovery_source(),
        "multiRegionRpo" => target_source(),
        "multiRegionRto" => target_source()
      }

  """
  @type effective_policy_values() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      eks_label_selector() :: %{
        "matchExpressions" => list(eks_label_selector_requirement()),
        "matchLabels" => map()
      }

  """
  @type eks_label_selector() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      eks_label_selector_requirement() :: %{
        "key" => String.t() | atom(),
        "operator" => list(any()),
        "values" => list(String.t() | atom())
      }

  """
  @type eks_label_selector_requirement() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      eks_source() :: %{
        "clusterArn" => String.t() | atom(),
        "labelSelector" => eks_label_selector(),
        "namespaces" => list(String.t() | atom())
      }

  """
  @type eks_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      event_actor() :: %{
        "accountId" => [String.t() | atom()],
        "principalId" => [String.t() | atom()],
        "type" => list(any()),
        "userName" => [String.t() | atom()]
      }

  """
  @type event_actor() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      experiment_details() :: %{
        "details" => [String.t() | atom()],
        "experimentArn" => String.t() | atom()
      }

  """
  @type experiment_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      failed_report_output() :: %{
        "errorCode" => list(any()),
        "errorMessage" => [String.t() | atom()]
      }

  """
  @type failed_report_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      failure_mode_assessment_recency_signal() :: %{
        "stalenessThresholdDays" => integer(),
        "status" => list(any()),
        "weight" => integer()
      }

  """
  @type failure_mode_assessment_recency_signal() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      failure_mode_assessment_signals() :: %{
        "failureModeAssessmentRecency" => failure_mode_assessment_recency_signal(),
        "failureModeFindingResolutionRate" => failure_mode_finding_resolution_rate_signal(),
        "failureModeFindingSeverity" => failure_mode_finding_severity_signal(),
        "policyAchievability" => policy_achievability_signal()
      }

  """
  @type failure_mode_assessment_signals() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      failure_mode_finding_resolution_rate_details() :: %{
        "openFindingCount" => [integer()],
        "resolvedFindingCount" => [integer()],
        "totalOpenDays" => [integer()],
        "totalResolutionDays" => [integer()]
      }

  """
  @type failure_mode_finding_resolution_rate_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      failure_mode_finding_resolution_rate_signal() :: %{
        "resolutionTargetDays" => integer(),
        "status" => list(any()),
        "weight" => integer()
      }

  """
  @type failure_mode_finding_resolution_rate_signal() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      failure_mode_finding_severity_details() :: %{
        "openHighFindingCount" => [integer()],
        "openLowFindingCount" => [integer()],
        "openMediumFindingCount" => [integer()]
      }

  """
  @type failure_mode_finding_severity_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      failure_mode_finding_severity_signal() :: %{
        "status" => list(any()),
        "weight" => integer()
      }

  """
  @type failure_mode_finding_severity_signal() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      finding() :: %{
        "comment" => [String.t() | atom()],
        "description" => String.t() | atom(),
        "failureCategory" => list(any()),
        "findingId" => String.t() | atom(),
        "infrastructureAndCodeRecommendations" => list(infrastructure_and_code_recommendation()),
        "investigationDeepLink" => [String.t() | atom()],
        "name" => [String.t() | atom()],
        "observabilityRecommendations" => list(observability_recommendation()),
        "policyComponent" => list(any()),
        "reasoning" => [String.t() | atom()],
        "serviceFunctions" => list(String.t() | atom()),
        "severity" => list(any()),
        "status" => list(any()),
        "testingRecommendations" => list(testing_recommendation()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type finding() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      finding_summary() :: %{
        "description" => String.t() | atom(),
        "failureCategory" => list(any()),
        "findingId" => String.t() | atom(),
        "investigationDeepLink" => [String.t() | atom()],
        "name" => [String.t() | atom()],
        "policyComponent" => list(any()),
        "serviceArn" => String.t() | atom(),
        "severity" => list(any()),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type finding_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_dependency_insights_request() :: %{
        required("serviceArn") => String.t() | atom()
      }

  """
  @type get_dependency_insights_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_dependency_insights_response() :: %{
        "createdAt" => [non_neg_integer()],
        "errorCode" => list(any()),
        "errorMessage" => [String.t() | atom()],
        "insights" => list(dependency_insight()),
        "overview" => [String.t() | atom()],
        "status" => list(any())
      }

  """
  @type get_dependency_insights_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_failure_mode_finding_request() :: %{
        required("findingId") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type get_failure_mode_finding_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_failure_mode_finding_response() :: %{
        "finding" => finding()
      }

  """
  @type get_failure_mode_finding_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_policy_request() :: %{
        required("policyArn") => String.t() | atom()
      }

  """
  @type get_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_policy_response() :: %{
        "policy" => policy()
      }

  """
  @type get_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resilience_score_request() :: %{
        optional("scoreThresholds") => score_thresholds(),
        optional("signals") => scoring_signals(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type get_resilience_score_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resilience_score_response() :: %{
        "resilienceScore" => resilience_score(),
        "serviceArn" => String.t() | atom()
      }

  """
  @type get_resilience_score_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_scoring_configuration_request() :: %{}

  """
  @type get_scoring_configuration_request() :: %{}

  @typedoc """

  ## Example:

      get_scoring_configuration_response() :: %{
        "scoringConfiguration" => scoring_configuration()
      }

  """
  @type get_scoring_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_service_request() :: %{
        required("serviceArn") => String.t() | atom()
      }

  """
  @type get_service_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_service_response() :: %{
        "service" => service()
      }

  """
  @type get_service_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_system_request() :: %{
        required("systemArn") => String.t() | atom()
      }

  """
  @type get_system_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_system_response() :: %{
        "system" => system()
      }

  """
  @type get_system_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_test_request() :: %{
        required("serviceArn") => String.t() | atom(),
        required("testId") => String.t() | atom()
      }

  """
  @type get_test_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_test_response() :: %{
        "test" => test()
      }

  """
  @type get_test_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_test_run_request() :: %{
        required("serviceArn") => String.t() | atom(),
        required("testRunId") => String.t() | atom()
      }

  """
  @type get_test_run_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_test_run_response() :: %{
        "testRun" => test_run()
      }

  """
  @type get_test_run_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_test_template_request() :: %{
        optional("testTemplateVersion") => String.t() | atom(),
        required("testTemplateArn") => String.t() | atom()
      }

  """
  @type get_test_template_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_test_template_response() :: %{
        "testTemplate" => test_template()
      }

  """
  @type get_test_template_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_user_journey_request() :: %{
        required("systemArn") => String.t() | atom(),
        required("userJourneyId") => String.t() | atom()
      }

  """
  @type get_user_journey_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_user_journey_response() :: %{
        "userJourney" => user_journey()
      }

  """
  @type get_user_journey_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      import_app_request() :: %{
        optional("associatedSystems") => list(associated_system()),
        optional("clientToken") => String.t() | atom(),
        optional("kmsKeyId") => String.t() | atom(),
        optional("policyArn") => String.t() | atom(),
        optional("skipManuallyAddedResources") => [boolean()],
        optional("tags") => map(),
        required("v1AppArn") => String.t() | atom()
      }

  """
  @type import_app_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      import_app_response() :: %{
        "service" => service()
      }

  """
  @type import_app_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      import_policy_request() :: %{
        optional("availabilitySlo") => availability_slo(),
        optional("clientToken") => String.t() | atom(),
        optional("kmsKeyId") => String.t() | atom(),
        optional("multiAzDisasterRecoveryApproach") => list(any()),
        optional("multiRegionDisasterRecoveryApproach") => list(any()),
        optional("tags") => map(),
        required("v1PolicyArn") => String.t() | atom()
      }

  """
  @type import_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      import_policy_response() :: %{
        "policy" => policy()
      }

  """
  @type import_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      infrastructure_and_code_recommendation() :: %{
        "suggestedChanges" => list(String.t() | atom())
      }

  """
  @type infrastructure_and_code_recommendation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      input_source() :: %{
        "identifier" => [String.t() | atom()],
        "type" => list(any())
      }

  """
  @type input_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      input_source_summary() :: %{
        "cfnStackArn" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "designFileS3Url" => String.t() | atom(),
        "eks" => eks_source(),
        "inputSourceId" => String.t() | atom(),
        "resourceTags" => list(resource_tag()),
        "tfStateFileUrl" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type input_source_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_assertions_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("source") => list(any()),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_assertions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_assertions_response() :: %{
        "assertions" => list(assertion()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_assertions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_dependencies_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("queryRangeEndTime") => [non_neg_integer()],
        optional("queryRangeGranularity") => list(any()),
        optional("queryRangeStartTime") => [non_neg_integer()],
        optional("serviceArn") => String.t() | atom()
      }

  """
  @type list_dependencies_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_dependencies_response() :: %{
        "dependencySummaries" => list(dependency_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_dependencies_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_failure_mode_assessments_request() :: %{
        optional("assessmentStatuses") => list(list(any())()),
        optional("endedBefore") => [non_neg_integer()],
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("sortBy") => list(any()),
        optional("sortOrder") => list(any()),
        optional("startedAfter") => [non_neg_integer()],
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_failure_mode_assessments_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_failure_mode_assessments_response() :: %{
        "assessmentSummaries" => list(assessment_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_failure_mode_assessments_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_failure_mode_findings_request() :: %{
        optional("failureCategory") => list(any()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("severity") => list(any()),
        optional("status") => list(any()),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_failure_mode_findings_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_failure_mode_findings_response() :: %{
        "findingsSummary" => list(finding_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_failure_mode_findings_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_input_sources_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("type") => list(any()),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_input_sources_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_input_sources_response() :: %{
        "inputSourceSummaries" => list(input_source_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_input_sources_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policies_request() :: %{
        optional("accountId") => String.t() | atom(),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_policies_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policies_response() :: %{
        "nextToken" => String.t() | atom(),
        "policySummaries" => list(policy_summary())
      }

  """
  @type list_policies_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_events_request() :: %{
        optional("endTime") => [non_neg_integer()],
        optional("eventTypes") => list(list(any())()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("startTime") => [non_neg_integer()],
        required("policyArn") => String.t() | atom()
      }

  """
  @type list_policy_events_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_events_response() :: %{
        "events" => list(policy_event()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_policy_events_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_reports_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("reportType") => list(any()),
        optional("serviceArn") => String.t() | atom(),
        optional("testRunId") => String.t() | atom()
      }

  """
  @type list_reports_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_reports_response() :: %{
        "nextToken" => String.t() | atom(),
        "reportGenerationResults" => list(report_generation_result())
      }

  """
  @type list_reports_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resolved_test_run_target_resources_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_resolved_test_run_target_resources_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resolved_test_run_target_resources_response() :: %{
        "nextToken" => String.t() | atom(),
        "resolvedTargetResources" => list(resolved_target_resource())
      }

  """
  @type list_resolved_test_run_target_resources_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resources_request() :: %{
        optional("awsRegion") => String.t() | atom(),
        optional("billable") => [boolean()],
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("resourceTypes") => list(String.t() | atom()),
        optional("serviceFunctionId") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_resources_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resources_response() :: %{
        "nextToken" => String.t() | atom(),
        "serviceFunctionId" => String.t() | atom(),
        "serviceResources" => list(service_resource())
      }

  """
  @type list_resources_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_events_request() :: %{
        optional("endTime") => [non_neg_integer()],
        optional("eventTypes") => list(list(any())()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("startTime") => [non_neg_integer()],
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_service_events_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_events_response() :: %{
        "events" => list(service_event()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_service_events_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_functions_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_service_functions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_functions_response() :: %{
        "nextToken" => String.t() | atom(),
        "serviceFunctions" => list(service_function())
      }

  """
  @type list_service_functions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_score_events_request() :: %{
        optional("endTime") => [non_neg_integer()],
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("startTime") => [non_neg_integer()],
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_service_score_events_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_score_events_response() :: %{
        "events" => list(service_score_event()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_service_score_events_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_topology_edges_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_service_topology_edges_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_topology_edges_response() :: %{
        "nextToken" => String.t() | atom(),
        "serviceTopologyEdgeSummaries" => list(service_topology_edge_summary())
      }

  """
  @type list_service_topology_edges_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_services_request() :: %{
        optional("accountId") => String.t() | atom(),
        optional("assessmentStatus") => list(any()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("ouId") => String.t() | atom(),
        optional("policyArn") => String.t() | atom(),
        optional("systemArn") => String.t() | atom(),
        optional("userJourneyId") => String.t() | atom()
      }

  """
  @type list_services_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_services_response() :: %{
        "nextToken" => String.t() | atom(),
        "serviceSummaries" => list(service_summary())
      }

  """
  @type list_services_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_system_events_request() :: %{
        optional("endTime") => [non_neg_integer()],
        optional("eventTypes") => list(list(any())()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("startTime") => [non_neg_integer()],
        required("systemArn") => String.t() | atom()
      }

  """
  @type list_system_events_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_system_events_response() :: %{
        "events" => list(system_event()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_system_events_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_systems_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("ouId") => String.t() | atom()
      }

  """
  @type list_systems_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_systems_response() :: %{
        "nextToken" => String.t() | atom(),
        "systemSummaries" => list(system_summary())
      }

  """
  @type list_systems_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_request() :: %{}

  """
  @type list_tags_for_resource_request() :: %{}

  @typedoc """

  ## Example:

      list_tags_for_resource_response() :: %{
        "tags" => map()
      }

  """
  @type list_tags_for_resource_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_run_dependencies_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_test_run_dependencies_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_run_dependencies_response() :: %{
        "dependencies" => list(test_run_dependency_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_test_run_dependencies_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_run_events_request() :: %{
        optional("endedAt") => [non_neg_integer()],
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("startedAt") => [non_neg_integer()],
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_test_run_events_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_run_events_response() :: %{
        "events" => list(test_run_event()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_test_run_events_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_run_source_events_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("serviceArn") => String.t() | atom(),
        required("sourceArn") => String.t() | atom()
      }

  """
  @type list_test_run_source_events_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_run_source_events_response() :: %{
        "nextToken" => String.t() | atom(),
        "testRunSourceEvents" => list(test_run_source_event())
      }

  """
  @type list_test_run_source_events_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_run_sources_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("type") => list(any()),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_test_run_sources_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_run_sources_response() :: %{
        "nextToken" => String.t() | atom(),
        "testRunSources" => list(list())
      }

  """
  @type list_test_run_sources_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_runs_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("testId") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_test_runs_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_runs_response() :: %{
        "nextToken" => String.t() | atom(),
        "testRuns" => list(test_run_summary())
      }

  """
  @type list_test_runs_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_sources_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("type") => list(any()),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_test_sources_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_sources_response() :: %{
        "nextToken" => String.t() | atom(),
        "testSources" => list(list())
      }

  """
  @type list_test_sources_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_template_versions_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("testTemplateArn") => String.t() | atom()
      }

  """
  @type list_test_template_versions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_template_versions_response() :: %{
        "nextToken" => String.t() | atom(),
        "testTemplateVersions" => list(test_template_version_summary())
      }

  """
  @type list_test_template_versions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_templates_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("source") => list(any())
      }

  """
  @type list_test_templates_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_test_templates_response() :: %{
        "nextToken" => String.t() | atom(),
        "testTemplates" => list(test_template_summary())
      }

  """
  @type list_test_templates_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tests_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type list_tests_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tests_response() :: %{
        "nextToken" => String.t() | atom(),
        "tests" => list(test_summary())
      }

  """
  @type list_tests_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_user_journeys_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("systemArn") => String.t() | atom()
      }

  """
  @type list_user_journeys_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_user_journeys_response() :: %{
        "nextToken" => String.t() | atom(),
        "userJourneySummaries" => list(user_journey_summary())
      }

  """
  @type list_user_journeys_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      logging_configuration() :: %{
        "cloudWatchLogGroupArn" => String.t() | atom(),
        "logSchemaVersion" => [String.t() | atom()],
        "s3BucketName" => [String.t() | atom()]
      }

  """
  @type logging_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      multi_az_targets() :: %{
        "disasterRecoveryApproach" => list(any()),
        "rpoInMinutes" => [integer()],
        "rtoInMinutes" => [integer()]
      }

  """
  @type multi_az_targets() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      multi_region_targets() :: %{
        "disasterRecoveryApproach" => list(any()),
        "rpoInMinutes" => [integer()],
        "rtoInMinutes" => [integer()]
      }

  """
  @type multi_region_targets() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      observability_alarm_input() :: %{
        "alarmArn" => String.t() | atom()
      }

  """
  @type observability_alarm_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      observability_alarm_summary() :: %{
        "accountId" => [String.t() | atom()],
        "alarmArn" => String.t() | atom(),
        "alarmName" => [String.t() | atom()],
        "createdAt" => [non_neg_integer()],
        "region" => [String.t() | atom()]
      }

  """
  @type observability_alarm_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      observability_recommendation() :: %{
        "suggestedChanges" => list(String.t() | atom())
      }

  """
  @type observability_recommendation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      permission_model() :: %{
        "crossAccountRoles" => list(cross_account_role()),
        "invokerRoleName" => String.t() | atom()
      }

  """
  @type permission_model() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy() :: %{
        "associatedServiceCount" => [integer()],
        "availabilitySlo" => availability_slo(),
        "createdAt" => [non_neg_integer()],
        "dataRecovery" => data_recovery_targets(),
        "description" => String.t() | atom(),
        "kmsKeyId" => String.t() | atom(),
        "multiAz" => multi_az_targets(),
        "multiRegion" => multi_region_targets(),
        "name" => String.t() | atom(),
        "organizationId" => String.t() | atom(),
        "policyArn" => String.t() | atom(),
        "sharingEnabled" => [boolean()],
        "tags" => map(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type policy() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_achievability_signal() :: %{
        "status" => list(any()),
        "weight" => integer()
      }

  """
  @type policy_achievability_signal() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_attached_to_service_metadata() :: %{
        "accountId" => String.t() | atom(),
        "serviceArn" => String.t() | atom()
      }

  """
  @type policy_attached_to_service_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_deleted_metadata() :: %{
        "affectedServiceCount" => [integer()]
      }

  """
  @type policy_deleted_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_detached_from_service_metadata() :: %{
        "accountId" => String.t() | atom(),
        "serviceArn" => String.t() | atom()
      }

  """
  @type policy_detached_from_service_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_event() :: %{
        "actor" => event_actor(),
        "eventDetails" => policy_event_details(),
        "eventId" => String.t() | atom(),
        "eventType" => list(any()),
        "policyArn" => String.t() | atom(),
        "timestamp" => [non_neg_integer()]
      }

  """
  @type policy_event() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_event_details() :: %{
        "description" => [String.t() | atom()],
        "eventMetadata" => list(),
        "title" => [String.t() | atom()]
      }

  """
  @type policy_event_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_sharing_revoked_metadata() :: %{
        "affectedServiceCount" => [integer()]
      }

  """
  @type policy_sharing_revoked_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_summary() :: %{
        "associatedServiceCount" => [integer()],
        "availabilitySlo" => availability_slo(),
        "createdAt" => [non_neg_integer()],
        "dataRecovery" => data_recovery_targets(),
        "multiAz" => multi_az_targets(),
        "multiRegion" => multi_region_targets(),
        "name" => String.t() | atom(),
        "organizationId" => String.t() | atom(),
        "policyArn" => String.t() | atom(),
        "sharingEnabled" => [boolean()],
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type policy_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_scoring_configuration_request() :: %{
        optional("scoreThresholds") => score_thresholds(),
        optional("signals") => scoring_signals(),
        required("scope") => list(any()),
        required("status") => list(any())
      }

  """
  @type put_scoring_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_scoring_configuration_response() :: %{
        "scoringConfiguration" => scoring_configuration()
      }

  """
  @type put_scoring_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_test_sources_request() :: %{
        required("serviceArn") => String.t() | atom(),
        required("testId") => String.t() | atom(),
        required("testSources") => list(list())
      }

  """
  @type put_test_sources_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_test_sources_response() :: %{}

  """
  @type put_test_sources_response() :: %{}

  @typedoc """

  ## Example:

      query_data_point() :: %{
        "attributedResourceCount" => [integer()],
        "queryCount" => [float()],
        "timestamp" => [non_neg_integer()]
      }

  """
  @type query_data_point() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_range() :: %{
        "dataPoints" => list(query_data_point()),
        "endTime" => [non_neg_integer()],
        "granularity" => list(any()),
        "startTime" => [non_neg_integer()]
      }

  """
  @type query_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      report_generation_result() :: %{
        "assessmentId" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "reportOutput" => list(),
        "reportType" => list(any()),
        "serviceArn" => String.t() | atom(),
        "status" => list(any()),
        "testRunId" => String.t() | atom(),
        "testTemplateArn" => String.t() | atom()
      }

  """
  @type report_generation_result() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resilience_score() :: %{
        "band" => list(any()),
        "score" => [float()],
        "signals" => list(score_signal())
      }

  """
  @type resilience_score() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resilience_score_summary() :: %{
        "band" => list(any()),
        "score" => [float()]
      }

  """
  @type resilience_score_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resilience_testing_signals() :: %{
        "testRunSuccessRate" => test_run_success_rate_signal()
      }

  """
  @type resilience_testing_signals() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resolved_target_resource() :: %{
        "resourceType" => [String.t() | atom()],
        "targetInformation" => map(),
        "targetName" => [String.t() | atom()]
      }

  """
  @type resolved_target_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource() :: %{
        "availabilityZoneId" => [String.t() | atom()],
        "availabilityZoneName" => [String.t() | atom()],
        "awsAccountId" => String.t() | atom(),
        "awsRegion" => String.t() | atom(),
        "containmentParentId" => [String.t() | atom()],
        "identifier" => [String.t() | atom()],
        "logicalResourceGroupId" => [String.t() | atom()],
        "resourceType" => [String.t() | atom()]
      }

  """
  @type resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_discovery_status() :: %{
        "errorCode" => list(any()),
        "errorMessage" => [String.t() | atom()],
        "lastRunAt" => [non_neg_integer()],
        "status" => list(any())
      }

  """
  @type resource_discovery_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "message" => [String.t() | atom()],
        "resourceId" => [String.t() | atom()],
        "resourceType" => [String.t() | atom()]
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_tag() :: %{
        "key" => String.t() | atom(),
        "values" => list(String.t() | atom())
      }

  """
  @type resource_tag() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_report_output() :: %{
        "s3ObjectKey" => [String.t() | atom()]
      }

  """
  @type s3_report_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_report_output_configuration() :: %{
        "bucketOwner" => String.t() | atom(),
        "bucketPath" => String.t() | atom()
      }

  """
  @type s3_report_output_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      score_signal() :: %{
        "details" => list(),
        "name" => list(any()),
        "status" => list(any()),
        "subScore" => [float()],
        "weight" => [integer()]
      }

  """
  @type score_signal() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      score_thresholds() :: %{
        "fair" => [integer()],
        "good" => [integer()]
      }

  """
  @type score_thresholds() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      scoring_configuration() :: %{
        "scope" => list(any()),
        "scoreThresholds" => score_thresholds(),
        "signals" => scoring_signals(),
        "source" => list(any()),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type scoring_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      scoring_signals() :: %{
        "failureModeAssessment" => failure_mode_assessment_signals(),
        "resilienceTesting" => resilience_testing_signals()
      }

  """
  @type scoring_signals() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service() :: %{
        "accountId" => String.t() | atom(),
        "achievability" => achievability(),
        "assessmentStatus" => list(any()),
        "associatedSystems" => list(associated_system()),
        "createdAt" => [non_neg_integer()],
        "dependencyDiscovery" => dependency_discovery_config(),
        "description" => String.t() | atom(),
        "devOpsAgentConfiguration" => dev_ops_agent_configuration_view(),
        "effectivePolicyValues" => effective_policy_values(),
        "estimatedAssessmentCost" => assessment_cost(),
        "kmsKeyId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "openFindingsCount" => [integer()],
        "organizationId" => String.t() | atom(),
        "ouId" => String.t() | atom(),
        "permissionModel" => permission_model(),
        "policyArn" => String.t() | atom(),
        "regions" => list(String.t() | atom()),
        "reportConfiguration" => service_report_configuration(),
        "rerunAssessment" => [boolean()],
        "resilienceScore" => resilience_score(),
        "resolvedFindingsCount" => [integer()],
        "resourceDiscovery" => resource_discovery_status(),
        "serviceArn" => String.t() | atom(),
        "tags" => map(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type service() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_achievability_updated_metadata() :: %{
        "assessmentId" => [String.t() | atom()],
        "availabilitySlo" => [String.t() | atom()],
        "dataRecoveryTimeBetweenBackups" => [String.t() | atom()],
        "multiAzRtoRpo" => [String.t() | atom()],
        "multiRegionRtoRpo" => [String.t() | atom()]
      }

  """
  @type service_achievability_updated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_created_metadata() :: %{}

  """
  @type service_created_metadata() :: %{}

  @typedoc """

  ## Example:

      service_deleted_metadata() :: %{}

  """
  @type service_deleted_metadata() :: %{}

  @typedoc """

  ## Example:

      service_event() :: %{
        "actor" => event_actor(),
        "eventDetails" => service_event_details(),
        "eventId" => String.t() | atom(),
        "eventType" => list(any()),
        "serviceArn" => String.t() | atom(),
        "timestamp" => [non_neg_integer()]
      }

  """
  @type service_event() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_event_details() :: %{
        "description" => [String.t() | atom()],
        "eventMetadata" => list(),
        "title" => [String.t() | atom()]
      }

  """
  @type service_event_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_function() :: %{
        "createdAt" => [non_neg_integer()],
        "criticality" => list(any()),
        "description" => String.t() | atom(),
        "name" => String.t() | atom(),
        "resourceCount" => [integer()],
        "serviceArn" => String.t() | atom(),
        "serviceFunctionId" => String.t() | atom(),
        "source" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type service_function() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_function_created_metadata() :: %{
        "serviceFunctionId" => [String.t() | atom()],
        "serviceFunctionName" => [String.t() | atom()]
      }

  """
  @type service_function_created_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_function_deleted_metadata() :: %{
        "serviceFunctionId" => [String.t() | atom()],
        "serviceFunctionName" => [String.t() | atom()]
      }

  """
  @type service_function_deleted_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_function_resources_added_metadata() :: %{
        "resourcesAdded" => list(String.t() | atom()),
        "serviceFunctionId" => [String.t() | atom()],
        "serviceFunctionName" => [String.t() | atom()]
      }

  """
  @type service_function_resources_added_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_function_resources_removed_metadata() :: %{
        "resourcesRemoved" => list(String.t() | atom()),
        "serviceFunctionId" => [String.t() | atom()],
        "serviceFunctionName" => [String.t() | atom()]
      }

  """
  @type service_function_resources_removed_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_function_updated_metadata() :: %{
        "resourcesAdded" => list(String.t() | atom()),
        "resourcesRemoved" => list(String.t() | atom()),
        "serviceFunctionId" => [String.t() | atom()],
        "serviceFunctionName" => [String.t() | atom()]
      }

  """
  @type service_function_updated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_input_sources_updated_metadata() :: %{}

  """
  @type service_input_sources_updated_metadata() :: %{}

  @typedoc """

  ## Example:

      service_policy_associated_metadata() :: %{
        "policyArn" => String.t() | atom(),
        "policyName" => [String.t() | atom()],
        "policyOwnerAccountId" => [String.t() | atom()],
        "policySource" => list(any())
      }

  """
  @type service_policy_associated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_policy_disassociated_metadata() :: %{
        "policyArn" => String.t() | atom(),
        "policyName" => [String.t() | atom()],
        "policyOwnerAccountId" => [String.t() | atom()],
        "policySource" => list(any()),
        "reason" => list(any())
      }

  """
  @type service_policy_disassociated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_reference() :: %{
        "serviceId" => [String.t() | atom()],
        "serviceName" => [String.t() | atom()]
      }

  """
  @type service_reference() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_reference_changes() :: %{
        "added" => list(service_reference()),
        "removed" => list(service_reference())
      }

  """
  @type service_reference_changes() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_report_configuration() :: %{
        "reportOutputs" => list(list())
      }

  """
  @type service_report_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_resource() :: %{
        "inputSource" => input_source(),
        "resource" => resource(),
        "resourceIdentifier" => [String.t() | atom()]
      }

  """
  @type service_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_resources_associated_metadata() :: %{
        "resourceCount" => [integer()],
        "resourceTypes" => list([String.t() | atom()]())
      }

  """
  @type service_resources_associated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_resources_disassociated_metadata() :: %{
        "resourceCount" => [integer()],
        "resourceTypes" => list([String.t() | atom()]())
      }

  """
  @type service_resources_disassociated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_score_event() :: %{
        "band" => list(any()),
        "eventDetails" => service_score_event_details(),
        "eventId" => String.t() | atom(),
        "eventType" => list(any()),
        "newScore" => [float()],
        "oldScore" => [float()],
        "serviceArn" => String.t() | atom(),
        "timestamp" => [non_neg_integer()]
      }

  """
  @type service_score_event() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_score_event_details() :: %{
        "description" => [String.t() | atom()],
        "title" => [String.t() | atom()]
      }

  """
  @type service_score_event_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_summary() :: %{
        "accountId" => String.t() | atom(),
        "achievability" => achievability(),
        "assessmentStatus" => list(any()),
        "associatedSystems" => list(associated_system()),
        "createdAt" => [non_neg_integer()],
        "dependencyDiscovery" => dependency_discovery_config(),
        "devOpsAgentSpaceArn" => String.t() | atom(),
        "devOpsAgentStatus" => list(any()),
        "name" => String.t() | atom(),
        "openFindingsCount" => [integer()],
        "organizationId" => String.t() | atom(),
        "ouId" => String.t() | atom(),
        "policyArn" => String.t() | atom(),
        "regions" => list(String.t() | atom()),
        "resilienceScore" => resilience_score_summary(),
        "resolvedFindingsCount" => [integer()],
        "serviceArn" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type service_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_system_associated_metadata() :: %{
        "systemArn" => String.t() | atom(),
        "systemName" => [String.t() | atom()]
      }

  """
  @type service_system_associated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_system_disassociated_metadata() :: %{
        "systemArn" => String.t() | atom(),
        "systemId" => [String.t() | atom()],
        "systemName" => [String.t() | atom()]
      }

  """
  @type service_system_disassociated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_topology_edge_summary() :: %{
        "destinationAccount" => String.t() | atom(),
        "destinationRegion" => String.t() | atom(),
        "destinationResourceIdentifier" => [String.t() | atom()],
        "properties" => list(edge_property_summary()),
        "sourceAccount" => String.t() | atom(),
        "sourceRegion" => String.t() | atom(),
        "sourceResourceIdentifier" => [String.t() | atom()]
      }

  """
  @type service_topology_edge_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_workflow_updated_metadata() :: %{
        "serviceFunctionId" => [String.t() | atom()],
        "serviceFunctionName" => [String.t() | atom()]
      }

  """
  @type service_workflow_updated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      slo_source() :: %{
        "policyName" => String.t() | atom(),
        "source" => list(any()),
        "value" => [float()]
      }

  """
  @type slo_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_dependency_insights_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type start_dependency_insights_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_dependency_insights_response() :: %{
        "status" => list(any())
      }

  """
  @type start_dependency_insights_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_failure_mode_assessment_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type start_failure_mode_assessment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_failure_mode_assessment_response() :: %{
        "assessmentId" => String.t() | atom(),
        "assessmentStatus" => list(any()),
        "serviceArn" => String.t() | atom(),
        "startedAt" => [non_neg_integer()]
      }

  """
  @type start_failure_mode_assessment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_test_run_request() :: %{
        required("serviceArn") => String.t() | atom(),
        required("testId") => String.t() | atom()
      }

  """
  @type start_test_run_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_test_run_response() :: %{
        "experimentArns" => list(String.t() | atom()),
        "status" => list(any()),
        "testRunId" => String.t() | atom()
      }

  """
  @type start_test_run_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stop_condition() :: %{
        "source" => list(any()),
        "value" => [String.t() | atom()]
      }

  """
  @type stop_condition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stop_test_run_request() :: %{
        required("serviceArn") => String.t() | atom(),
        required("testRunId") => String.t() | atom()
      }

  """
  @type stop_test_run_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stop_test_run_response() :: %{
        "status" => list(any()),
        "testRunId" => String.t() | atom()
      }

  """
  @type stop_test_run_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      string_change() :: %{
        "newValue" => [String.t() | atom()],
        "oldValue" => [String.t() | atom()]
      }

  """
  @type string_change() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      success_criteria_alarm_input() :: %{
        "alarmArn" => String.t() | atom()
      }

  """
  @type success_criteria_alarm_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      success_criteria_alarm_summary() :: %{
        "accountId" => [String.t() | atom()],
        "alarmArn" => String.t() | atom(),
        "alarmName" => [String.t() | atom()],
        "createdAt" => [non_neg_integer()],
        "region" => [String.t() | atom()]
      }

  """
  @type success_criteria_alarm_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      system() :: %{
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "kmsKeyId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "organizationId" => String.t() | atom(),
        "ouId" => String.t() | atom(),
        "sharingEnabled" => [boolean()],
        "systemArn" => String.t() | atom(),
        "systemId" => String.t() | atom(),
        "tags" => map(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type system() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      system_created_metadata() :: %{}

  """
  @type system_created_metadata() :: %{}

  @typedoc """

  ## Example:

      system_deleted_metadata() :: %{}

  """
  @type system_deleted_metadata() :: %{}

  @typedoc """

  ## Example:

      system_event() :: %{
        "actor" => event_actor(),
        "eventDetails" => system_event_details(),
        "eventId" => String.t() | atom(),
        "eventType" => list(any()),
        "systemArn" => String.t() | atom(),
        "timestamp" => [non_neg_integer()]
      }

  """
  @type system_event() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      system_event_details() :: %{
        "description" => [String.t() | atom()],
        "eventMetadata" => list(),
        "title" => [String.t() | atom()]
      }

  """
  @type system_event_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      system_policy_associated_metadata() :: %{
        "policyArn" => String.t() | atom(),
        "policyName" => [String.t() | atom()]
      }

  """
  @type system_policy_associated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      system_policy_disassociated_metadata() :: %{
        "policyArn" => String.t() | atom(),
        "policyName" => [String.t() | atom()]
      }

  """
  @type system_policy_disassociated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      system_service_associated_metadata() :: %{
        "serviceArn" => String.t() | atom(),
        "serviceName" => [String.t() | atom()],
        "userJourneys" => list([String.t() | atom()]())
      }

  """
  @type system_service_associated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      system_service_disassociated_metadata() :: %{
        "comment" => [String.t() | atom()],
        "serviceArn" => String.t() | atom(),
        "serviceName" => [String.t() | atom()],
        "userJourneysAffected" => list([String.t() | atom()]())
      }

  """
  @type system_service_disassociated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      system_summary() :: %{
        "createdAt" => [non_neg_integer()],
        "name" => String.t() | atom(),
        "organizationId" => String.t() | atom(),
        "ouId" => String.t() | atom(),
        "servicesCount" => [integer()],
        "systemArn" => String.t() | atom(),
        "systemId" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()],
        "userJourneysCount" => [integer()]
      }

  """
  @type system_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      system_user_journey_created_metadata() :: %{
        "associatedServices" => list(service_reference()),
        "userJourneyName" => [String.t() | atom()]
      }

  """
  @type system_user_journey_created_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      system_user_journey_deleted_metadata() :: %{
        "associatedServicesAtDeletion" => list(service_reference()),
        "userJourneyName" => [String.t() | atom()]
      }

  """
  @type system_user_journey_deleted_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      system_user_journey_updated_metadata() :: %{
        "changes" => user_journey_changes(),
        "userJourneyName" => [String.t() | atom()]
      }

  """
  @type system_user_journey_updated_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_request() :: %{
        required("tags") => map()
      }

  """
  @type tag_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_response() :: %{}

  """
  @type tag_resource_response() :: %{}

  @typedoc """

  ## Example:

      target_source() :: %{
        "policyName" => String.t() | atom(),
        "source" => list(any()),
        "value" => [integer()]
      }

  """
  @type target_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test() :: %{
        "actions" => list(test_action()),
        "creationTime" => [non_neg_integer()],
        "evaluationCriteria" => list(any()),
        "loggingConfiguration" => logging_configuration(),
        "maxDurationInMinutes" => [integer()],
        "name" => [String.t() | atom()],
        "parameters" => map(),
        "roleName" => String.t() | atom(),
        "serviceArn" => String.t() | atom(),
        "stopConditions" => list(stop_condition()),
        "successfulTestRuns" => [integer()],
        "testBoundary" => list(any()),
        "testId" => String.t() | atom(),
        "testTemplateArn" => String.t() | atom(),
        "testTemplateVersion" => String.t() | atom(),
        "totalTestRuns" => [integer()]
      }

  """
  @type test() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_action() :: %{
        "actionId" => [String.t() | atom()],
        "actionName" => String.t() | atom(),
        "description" => [String.t() | atom()],
        "parameters" => map(),
        "resourceType" => [String.t() | atom()],
        "startAfter" => list(String.t() | atom())
      }

  """
  @type test_action() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run() :: %{
        "accountTargeting" => list(any()),
        "devOpsAgentInvestigation" => dev_ops_agent_investigation(),
        "effectivePolicyValues" => test_run_effective_policy_values(),
        "endedAt" => [non_neg_integer()],
        "errorMessage" => [String.t() | atom()],
        "eventCount" => [integer()],
        "experiments" => list(experiment_details()),
        "loggingConfiguration" => logging_configuration(),
        "maxDurationInMinutes" => [integer()],
        "parameters" => map(),
        "permissionModel" => permission_model(),
        "policy" => test_run_policy_snapshot(),
        "reasonCode" => list(any()),
        "regionSwitchExecutionId" => String.t() | atom(),
        "regionSwitchPlanArn" => String.t() | atom(),
        "regions" => list(String.t() | atom()),
        "reportConfiguration" => test_run_report_configuration(),
        "reportOutput" => report_generation_result(),
        "roleName" => String.t() | atom(),
        "serviceArn" => String.t() | atom(),
        "startedAt" => [non_neg_integer()],
        "status" => list(any()),
        "stopConditions" => list(stop_condition()),
        "testId" => String.t() | atom(),
        "testRunId" => String.t() | atom(),
        "testTemplateArn" => String.t() | atom(),
        "testTemplateVersion" => String.t() | atom()
      }

  """
  @type test_run() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run_dependency_summary() :: %{
        "criticality" => list(any()),
        "dependencyId" => String.t() | atom(),
        "dependencyName" => [String.t() | atom()],
        "dnsName" => [String.t() | atom()],
        "location" => [String.t() | atom()],
        "provider" => [String.t() | atom()],
        "source" => list(any()),
        "sourceRegions" => list(String.t() | atom())
      }

  """
  @type test_run_dependency_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run_effective_policy_values() :: %{
        "availabilitySlo" => slo_source(),
        "dataRecoveryTimeBetweenBackups" => target_source(),
        "multiAzDrApproach" => disaster_recovery_source(),
        "multiAzRpo" => target_source(),
        "multiAzRto" => target_source(),
        "multiRegionDrApproach" => disaster_recovery_source(),
        "multiRegionRpo" => target_source(),
        "multiRegionRto" => target_source()
      }

  """
  @type test_run_effective_policy_values() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run_event() :: %{
        "attributes" => map(),
        "eventId" => [String.t() | atom()],
        "eventType" => [String.t() | atom()],
        "message" => [String.t() | atom()],
        "timestamp" => [non_neg_integer()]
      }

  """
  @type test_run_event() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run_observability_alarm_summary() :: %{
        "accountId" => [String.t() | atom()],
        "alarmArn" => String.t() | atom(),
        "alarmName" => [String.t() | atom()],
        "region" => [String.t() | atom()]
      }

  """
  @type test_run_observability_alarm_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run_policy_snapshot() :: %{
        "availabilitySlo" => availability_slo(),
        "dataRecovery" => data_recovery_targets(),
        "multiAz" => multi_az_targets(),
        "multiRegion" => multi_region_targets(),
        "name" => String.t() | atom(),
        "policyArn" => String.t() | atom()
      }

  """
  @type test_run_policy_snapshot() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run_report_configuration() :: %{
        "reportOutput" => list(list())
      }

  """
  @type test_run_report_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run_source_event() :: %{
        "detail" => list(),
        "eventType" => list(any()),
        "sourceArn" => String.t() | atom(),
        "timestamp" => [non_neg_integer()]
      }

  """
  @type test_run_source_event() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run_source_event_error() :: %{
        "errorCode" => list(any()),
        "errorMessage" => [String.t() | atom()]
      }

  """
  @type test_run_source_event_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run_success_criteria_alarm_summary() :: %{
        "accountId" => [String.t() | atom()],
        "alarmArn" => String.t() | atom(),
        "alarmName" => [String.t() | atom()],
        "outcome" => list(any()),
        "outcomeReason" => [String.t() | atom()],
        "region" => [String.t() | atom()]
      }

  """
  @type test_run_success_criteria_alarm_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run_success_rate_details() :: %{
        "passedTestRunCount" => [integer()],
        "totalTestRunCount" => [integer()]
      }

  """
  @type test_run_success_rate_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run_success_rate_signal() :: %{
        "status" => list(any()),
        "weight" => integer()
      }

  """
  @type test_run_success_rate_signal() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_run_summary() :: %{
        "accountTargeting" => list(any()),
        "endedAt" => [non_neg_integer()],
        "errorMessage" => [String.t() | atom()],
        "reasonCode" => list(any()),
        "serviceArn" => String.t() | atom(),
        "startedAt" => [non_neg_integer()],
        "status" => list(any()),
        "testRunId" => String.t() | atom(),
        "testTemplateArn" => String.t() | atom(),
        "testTemplateVersion" => String.t() | atom()
      }

  """
  @type test_run_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_summary() :: %{
        "creationTime" => [non_neg_integer()],
        "serviceArn" => String.t() | atom(),
        "successfulTestRuns" => [integer()],
        "testId" => String.t() | atom(),
        "testTemplateArn" => String.t() | atom(),
        "testTemplateVersion" => String.t() | atom(),
        "totalTestRuns" => [integer()]
      }

  """
  @type test_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_template() :: %{
        "actions" => list(test_action()),
        "createdAt" => [non_neg_integer()],
        "description" => [String.t() | atom()],
        "evaluationCriteria" => list(any()),
        "maxDurationInMinutes" => [integer()],
        "name" => [String.t() | atom()],
        "organizationId" => String.t() | atom(),
        "parameters" => list(test_template_parameter()),
        "sharingEnabled" => [boolean()],
        "tags" => map(),
        "testBoundary" => list(any()),
        "testTemplateArn" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()],
        "version" => String.t() | atom(),
        "versionCreatedAt" => [non_neg_integer()],
        "versionDescription" => [String.t() | atom()]
      }

  """
  @type test_template() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_template_action_input() :: %{
        "actionId" => String.t() | atom(),
        "actionName" => String.t() | atom(),
        "parameters" => map(),
        "startAfter" => list(String.t() | atom())
      }

  """
  @type test_template_action_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_template_parameter() :: %{
        "defaultValue" => [String.t() | atom()],
        "description" => [String.t() | atom()],
        "maxValues" => [integer()],
        "name" => [String.t() | atom()],
        "required" => [boolean()],
        "type" => list(any())
      }

  """
  @type test_template_parameter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_template_summary() :: %{
        "createdAt" => [non_neg_integer()],
        "description" => [String.t() | atom()],
        "latestVersion" => String.t() | atom(),
        "name" => [String.t() | atom()],
        "organizationId" => String.t() | atom(),
        "sharingEnabled" => [boolean()],
        "source" => list(any()),
        "testBoundary" => list(any()),
        "testTemplateArn" => String.t() | atom()
      }

  """
  @type test_template_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_template_version_summary() :: %{
        "description" => [String.t() | atom()],
        "name" => [String.t() | atom()],
        "testTemplateArn" => String.t() | atom(),
        "version" => String.t() | atom(),
        "versionCreatedAt" => [non_neg_integer()],
        "versionDescription" => [String.t() | atom()]
      }

  """
  @type test_template_version_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      testing_recommendation() :: %{
        "suggestedChanges" => list(String.t() | atom())
      }

  """
  @type testing_recommendation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      throttling_exception() :: %{
        "message" => [String.t() | atom()],
        "retryAfterSeconds" => [integer()]
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_request() :: %{
        required("tagKeys") => list(String.t() | atom())
      }

  """
  @type untag_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_response() :: %{}

  """
  @type untag_resource_response() :: %{}

  @typedoc """

  ## Example:

      update_assertion_request() :: %{
        optional("text") => String.t() | atom(),
        required("assertionId") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type update_assertion_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_assertion_response() :: %{
        "assertion" => assertion()
      }

  """
  @type update_assertion_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_dependency_request() :: %{
        optional("comment") => [String.t() | atom()],
        optional("criticality") => list(any()),
        required("dependencyId") => String.t() | atom(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type update_dependency_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_dependency_response() :: %{
        "comment" => [String.t() | atom()],
        "criticality" => list(any()),
        "dependencyId" => String.t() | atom(),
        "dependencyName" => [String.t() | atom()],
        "location" => [String.t() | atom()],
        "provider" => [String.t() | atom()],
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type update_dependency_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_failure_mode_finding_request() :: %{
        optional("comment") => [String.t() | atom()],
        required("findingId") => String.t() | atom(),
        required("serviceArn") => String.t() | atom(),
        required("status") => list(any())
      }

  """
  @type update_failure_mode_finding_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_failure_mode_finding_response() :: %{
        "finding" => finding()
      }

  """
  @type update_failure_mode_finding_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_policy_request() :: %{
        optional("availabilitySlo") => availability_slo(),
        optional("dataRecovery") => data_recovery_targets(),
        optional("description") => String.t() | atom(),
        optional("multiAz") => multi_az_targets(),
        optional("multiRegion") => multi_region_targets(),
        optional("sharingEnabled") => [boolean()],
        required("policyArn") => String.t() | atom()
      }

  """
  @type update_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_policy_response() :: %{
        "policy" => policy()
      }

  """
  @type update_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_service_function_request() :: %{
        optional("criticality") => list(any()),
        optional("description") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        required("serviceArn") => String.t() | atom(),
        required("serviceFunctionId") => String.t() | atom()
      }

  """
  @type update_service_function_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_service_function_response() :: %{
        "serviceFunction" => service_function()
      }

  """
  @type update_service_function_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_service_request() :: %{
        optional("associatedSystems") => list(associated_system()),
        optional("dependencyDiscovery") => list(any()),
        optional("description") => String.t() | atom(),
        optional("devOpsAgentConfiguration") => dev_ops_agent_configuration(),
        optional("permissionModel") => permission_model(),
        optional("policyArn") => String.t() | atom(),
        optional("regions") => list(String.t() | atom()),
        optional("reportConfiguration") => service_report_configuration(),
        required("serviceArn") => String.t() | atom()
      }

  """
  @type update_service_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_service_response() :: %{
        "service" => service()
      }

  """
  @type update_service_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_system_request() :: %{
        optional("description") => String.t() | atom(),
        optional("sharingEnabled") => [boolean()],
        required("systemArn") => String.t() | atom()
      }

  """
  @type update_system_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_system_response() :: %{
        "system" => system()
      }

  """
  @type update_system_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_test_request() :: %{
        optional("loggingConfiguration") => logging_configuration(),
        optional("parameters") => map(),
        optional("roleName") => String.t() | atom(),
        optional("stopConditions") => list(stop_condition()),
        optional("testTemplateVersion") => String.t() | atom(),
        required("serviceArn") => String.t() | atom(),
        required("testId") => String.t() | atom()
      }

  """
  @type update_test_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_test_response() :: %{
        "test" => test()
      }

  """
  @type update_test_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_test_template_request() :: %{
        optional("description") => String.t() | atom(),
        optional("sharingEnabled") => [boolean()],
        required("testTemplateArn") => String.t() | atom()
      }

  """
  @type update_test_template_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_test_template_response() :: %{
        "testTemplate" => test_template()
      }

  """
  @type update_test_template_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_user_journey_request() :: %{
        optional("description") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        optional("policyArn") => String.t() | atom(),
        required("systemArn") => String.t() | atom(),
        required("userJourneyId") => String.t() | atom()
      }

  """
  @type update_user_journey_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_user_journey_response() :: %{
        "userJourney" => user_journey()
      }

  """
  @type update_user_journey_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      user_journey() :: %{
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyArn" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()],
        "userJourneyId" => String.t() | atom()
      }

  """
  @type user_journey() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      user_journey_changes() :: %{
        "associatedServices" => service_reference_changes(),
        "journeyDescription" => string_change()
      }

  """
  @type user_journey_changes() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      user_journey_summary() :: %{
        "createdAt" => [non_neg_integer()],
        "name" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()],
        "userJourneyId" => String.t() | atom()
      }

  """
  @type user_journey_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "fieldList" => list(validation_exception_field()),
        "message" => [String.t() | atom()],
        "reason" => list(any())
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception_field() :: %{
        "message" => [String.t() | atom()],
        "name" => [String.t() | atom()]
      }

  """
  @type validation_exception_field() :: %{(String.t() | atom()) => any()}

  @type create_assertion_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_input_source_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_policy_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_report_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_service_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_service_function_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_service_function_resources_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_system_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_test_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_test_template_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_test_template_version_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_user_journey_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_assertion_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_input_source_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_policy_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_service_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_service_function_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_service_function_resources_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_system_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_test_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_test_sources_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_test_template_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_user_journey_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_dependency_insights_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_failure_mode_finding_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_policy_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_resilience_score_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_scoring_configuration_errors() ::
          validation_exception() | internal_server_exception() | access_denied_exception()

  @type get_service_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_system_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_test_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_test_run_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_test_template_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_user_journey_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type import_app_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type import_policy_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type list_assertions_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_dependencies_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_failure_mode_assessments_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_failure_mode_findings_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_input_sources_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_policies_errors() ::
          validation_exception() | internal_server_exception() | access_denied_exception()

  @type list_policy_events_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_reports_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_resolved_test_run_target_resources_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_resources_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_service_events_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_service_functions_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_service_score_events_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_service_topology_edges_errors() ::
          validation_exception() | internal_server_exception() | access_denied_exception()

  @type list_services_errors() ::
          validation_exception() | internal_server_exception() | access_denied_exception()

  @type list_system_events_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_systems_errors() ::
          validation_exception() | internal_server_exception() | access_denied_exception()

  @type list_tags_for_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_test_run_dependencies_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_test_run_events_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_test_run_source_events_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_test_run_sources_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_test_runs_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_test_sources_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_test_template_versions_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_test_templates_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_tests_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_user_journeys_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type put_scoring_configuration_errors() ::
          validation_exception() | internal_server_exception() | access_denied_exception()

  @type put_test_sources_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_dependency_insights_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_failure_mode_assessment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_test_run_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type stop_test_run_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type tag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type untag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type update_assertion_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_dependency_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_failure_mode_finding_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_policy_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_service_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_service_function_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_system_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_test_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_test_template_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_user_journey_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2026-02-17",
      content_type: "application/json",
      credential_scope: nil,
      endpoint_prefix: "resiliencehub",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "resiliencehubv2",
      signature_version: "v4",
      signing_name: "resiliencehub",
      target_prefix: nil
    }
  end

  @doc """
  Creates a resilience assertion for a service.
  """
  @spec create_assertion(map(), create_assertion_request(), list()) ::
          {:ok, create_assertion_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_assertion_errors()}
  def create_assertion(%Client{} = client, input, options \\ []) do
    url_path = "/v2/create-assertion"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Creates an input source for a service.
  """
  @spec create_input_source(map(), create_input_source_request(), list()) ::
          {:ok, create_input_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_input_source_errors()}
  def create_input_source(%Client{} = client, input, options \\ []) do
    url_path = "/v2/create-input-source"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Creates a resilience policy that defines availability and disaster recovery
  requirements.
  """
  @spec create_policy(map(), create_policy_request(), list()) ::
          {:ok, create_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_policy_errors()}
  def create_policy(%Client{} = client, input, options \\ []) do
    url_path = "/v2/create-policy"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  On-demand report creation.

  Idempotent — duplicate requests with same clientToken return existing result.
  """
  @spec create_report(map(), create_report_request(), list()) ::
          {:ok, create_report_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_report_errors()}
  def create_report(%Client{} = client, input, options \\ []) do
    url_path = "/v2/create-report"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Creates a service.
  """
  @spec create_service(map(), create_service_request(), list()) ::
          {:ok, create_service_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_service_errors()}
  def create_service(%Client{} = client, input, options \\ []) do
    url_path = "/v2/create-service"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Creates a service function within a service.
  """
  @spec create_service_function(map(), create_service_function_request(), list()) ::
          {:ok, create_service_function_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_service_function_errors()}
  def create_service_function(%Client{} = client, input, options \\ []) do
    url_path = "/v2/create-service-function"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Associates resources with a service function.
  """
  @spec create_service_function_resources(
          map(),
          create_service_function_resources_request(),
          list()
        ) ::
          {:ok, create_service_function_resources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_service_function_resources_errors()}
  def create_service_function_resources(%Client{} = client, input, options \\ []) do
    url_path = "/v2/create-service-function-resources"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Creates a system that represents a logical grouping of services.
  """
  @spec create_system(map(), create_system_request(), list()) ::
          {:ok, create_system_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_system_errors()}
  def create_system(%Client{} = client, input, options \\ []) do
    url_path = "/v2/create-system"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Creates a test for a service by configuring a test template.

  Each service has one test per template.
  """
  @spec create_test(map(), create_test_request(), list()) ::
          {:ok, create_test_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_test_errors()}
  def create_test(%Client{} = client, input, options \\ []) do
    url_path = "/v2/create-test"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  The `CreateTestTemplate` operation creates a custom test template in AWS
  Resilience Hub.

  A custom test template defines the fault actions to run, the order to run them
  in, the test boundary, and the evaluation criteria. You can then create tests
  for your services from the template. The new template starts at version 1.

  You don't specify a test duration. The maximum duration of a test run is the
  duration of the longest chain of actions in the template, up to 720 minutes.
  Each account has a quota of 100 test templates. If you exceed this quota, the
  operation fails with a `ServiceQuotaExceededException`.
  """
  @spec create_test_template(map(), create_test_template_request(), list()) ::
          {:ok, create_test_template_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_test_template_errors()}
  def create_test_template(%Client{} = client, input, options \\ []) do
    url_path = "/v2/create-test-template"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Creates a new version of a custom test template.

  You must specify at least one of `evaluationCriteria`, `actions`, or
  `versionDescription`. Every request creates a new version, even if it matches
  the previous version. The new version becomes the latest version of the
  template, and fields that you don't specify keep their values from the previous
  latest version.

  Tests that you pinned to an earlier version keep using that version until you
  update them. You can't create versions of recommended test templates.
  """
  @spec create_test_template_version(map(), create_test_template_version_request(), list()) ::
          {:ok, create_test_template_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_test_template_version_errors()}
  def create_test_template_version(%Client{} = client, input, options \\ []) do
    url_path = "/v2/create-test-template-version"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Creates a user journey within a system.
  """
  @spec create_user_journey(map(), create_user_journey_request(), list()) ::
          {:ok, create_user_journey_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_user_journey_errors()}
  def create_user_journey(%Client{} = client, input, options \\ []) do
    url_path = "/v2/create-user-journey"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Deletes a resilience assertion from a service.
  """
  @spec delete_assertion(map(), delete_assertion_request(), list()) ::
          {:ok, delete_assertion_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_assertion_errors()}
  def delete_assertion(%Client{} = client, input, options \\ []) do
    url_path = "/v2/delete-assertion"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Deletes an input source.
  """
  @spec delete_input_source(map(), delete_input_source_request(), list()) ::
          {:ok, delete_input_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_input_source_errors()}
  def delete_input_source(%Client{} = client, input, options \\ []) do
    url_path = "/v2/delete-input-source"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Deletes a resilience policy.
  """
  @spec delete_policy(map(), delete_policy_request(), list()) ::
          {:ok, delete_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_policy_errors()}
  def delete_policy(%Client{} = client, input, options \\ []) do
    url_path = "/v2/delete-policy"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Deletes a service.
  """
  @spec delete_service(map(), delete_service_request(), list()) ::
          {:ok, delete_service_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_service_errors()}
  def delete_service(%Client{} = client, input, options \\ []) do
    url_path = "/v2/delete-service"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Deletes a service function.
  """
  @spec delete_service_function(map(), delete_service_function_request(), list()) ::
          {:ok, delete_service_function_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_service_function_errors()}
  def delete_service_function(%Client{} = client, input, options \\ []) do
    url_path = "/v2/delete-function"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Removes resources from a service function.
  """
  @spec delete_service_function_resources(
          map(),
          delete_service_function_resources_request(),
          list()
        ) ::
          {:ok, delete_service_function_resources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_service_function_resources_errors()}
  def delete_service_function_resources(%Client{} = client, input, options \\ []) do
    url_path = "/v2/delete-service-function-resources"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Deletes a system.
  """
  @spec delete_system(map(), delete_system_request(), list()) ::
          {:ok, delete_system_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_system_errors()}
  def delete_system(%Client{} = client, input, options \\ []) do
    url_path = "/v2/delete-system"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Deletes a test.
  """
  @spec delete_test(map(), delete_test_request(), list()) ::
          {:ok, delete_test_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_test_errors()}
  def delete_test(%Client{} = client, input, options \\ []) do
    url_path = "/v2/delete-test"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Removes monitoring sources from a test.

  The operation is transactional and idempotent — removing a source that is not
  attached is a no-op.
  """
  @spec delete_test_sources(map(), delete_test_sources_request(), list()) ::
          {:ok, delete_test_sources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_test_sources_errors()}
  def delete_test_sources(%Client{} = client, input, options \\ []) do
    url_path = "/v2/delete-test-sources"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Deletes a custom test template and all of its versions.

  You can't delete recommended test templates.
  """
  @spec delete_test_template(map(), delete_test_template_request(), list()) ::
          {:ok, delete_test_template_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_test_template_errors()}
  def delete_test_template(%Client{} = client, input, options \\ []) do
    url_path = "/v2/delete-test-template"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Deletes a user journey.
  """
  @spec delete_user_journey(map(), delete_user_journey_request(), list()) ::
          {:ok, delete_user_journey_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_user_journey_errors()}
  def delete_user_journey(%Client{} = client, input, options \\ []) do
    url_path = "/v2/delete-user-journey"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Retrieves the dependency insights generated for a service.

  The response reports the current generation status; insights are populated once
  generation has completed. If generation failed, the response includes an error
  code, whose possible values are listed under the response's errorCode field, and
  a message describing the cause. To use this operation, you must have the
  `resiliencehub:GetDependencyInsights` permission on the service.
  """
  @spec get_dependency_insights(map(), String.t() | atom(), list()) ::
          {:ok, get_dependency_insights_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_dependency_insights_errors()}
  def get_dependency_insights(%Client{} = client, service_arn, options \\ []) do
    url_path = "/v2/get-dependency-insights"
    headers = []
    query_params = []

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a finding by findingId.
  """
  @spec get_failure_mode_finding(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_failure_mode_finding_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_failure_mode_finding_errors()}
  def get_failure_mode_finding(%Client{} = client, finding_id, service_arn, options \\ []) do
    url_path = "/v2/get-failure-mode-finding"
    headers = []
    query_params = []

    query_params =
      if !is_nil(finding_id) do
        [{"findingId", finding_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a resilience policy by ARN.
  """
  @spec get_policy(map(), String.t() | atom(), list()) ::
          {:ok, get_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_policy_errors()}
  def get_policy(%Client{} = client, policy_arn, options \\ []) do
    url_path = "/v2/get-policy"
    headers = []
    query_params = []

    query_params =
      if !is_nil(policy_arn) do
        [{"policyArn", policy_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the resilience score of a service, or previews it under a proposed
  scoring configuration.
  """
  @spec get_resilience_score(map(), get_resilience_score_request(), list()) ::
          {:ok, get_resilience_score_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_resilience_score_errors()}
  def get_resilience_score(%Client{} = client, input, options \\ []) do
    url_path = "/v2/get-resilience-score"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Retrieves the active resilience scoring configuration for your account.
  """
  @spec get_scoring_configuration(map(), list()) ::
          {:ok, get_scoring_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_scoring_configuration_errors()}
  def get_scoring_configuration(%Client{} = client, options \\ []) do
    url_path = "/v2/get-scoring-configuration"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a service by ARN.
  """
  @spec get_service(map(), String.t() | atom(), list()) ::
          {:ok, get_service_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_service_errors()}
  def get_service(%Client{} = client, service_arn, options \\ []) do
    url_path = "/v2/get-service"
    headers = []
    query_params = []

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a system by ARN.
  """
  @spec get_system(map(), String.t() | atom(), list()) ::
          {:ok, get_system_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_system_errors()}
  def get_system(%Client{} = client, system_arn, options \\ []) do
    url_path = "/v2/get-system"
    headers = []
    query_params = []

    query_params =
      if !is_nil(system_arn) do
        [{"systemArn", system_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a test by ID.
  """
  @spec get_test(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_test_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_test_errors()}
  def get_test(%Client{} = client, service_arn, test_id, options \\ []) do
    url_path = "/v2/get-test"
    headers = []
    query_params = []

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(test_id) do
        [{"testId", test_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a test run by ID, including its status, results, and the configuration
  snapshotted when the run started.
  """
  @spec get_test_run(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_test_run_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_test_run_errors()}
  def get_test_run(%Client{} = client, service_arn, test_run_id, options \\ []) do
    url_path = "/v2/get-test-run"
    headers = []
    query_params = []

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(test_run_id) do
        [{"testRunId", test_run_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a resilience test template by ARN, including the parameters it accepts
  and the fault actions it runs.
  """
  @spec get_test_template(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_test_template_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_test_template_errors()}
  def get_test_template(
        %Client{} = client,
        test_template_arn,
        test_template_version \\ nil,
        options \\ []
      ) do
    url_path = "/v2/get-test-template"
    headers = []
    query_params = []

    query_params =
      if !is_nil(test_template_arn) do
        [{"testTemplateArn", test_template_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(test_template_version) do
        [{"testTemplateVersion", test_template_version} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a user journey.
  """
  @spec get_user_journey(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_user_journey_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_user_journey_errors()}
  def get_user_journey(%Client{} = client, system_arn, user_journey_id, options \\ []) do
    url_path = "/v2/get-user-journey"
    headers = []
    query_params = []

    query_params =
      if !is_nil(system_arn) do
        [{"systemArn", system_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(user_journey_id) do
        [{"userJourneyId", user_journey_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Imports a V1 app into the V2 resource model, creating a service with the same
  name.
  """
  @spec import_app(map(), import_app_request(), list()) ::
          {:ok, import_app_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, import_app_errors()}
  def import_app(%Client{} = client, input, options \\ []) do
    url_path = "/v2/import-app"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Imports a V1 policy into V2, mapping RTO/RPO values from V1 scenarios.
  """
  @spec import_policy(map(), import_policy_request(), list()) ::
          {:ok, import_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, import_policy_errors()}
  def import_policy(%Client{} = client, input, options \\ []) do
    url_path = "/v2/import-policy"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Lists resilience assertions for a service.
  """
  @spec list_assertions(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_assertions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_assertions_errors()}
  def list_assertions(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        source \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-assertions"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(source) do
        [{"source", source} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists dependencies discovered for services.
  """
  @spec list_dependencies(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_dependencies_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_dependencies_errors()}
  def list_dependencies(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        query_range_end_time \\ nil,
        query_range_granularity \\ nil,
        query_range_start_time \\ nil,
        service_arn \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-dependencies"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(query_range_end_time) do
        [{"queryRangeEndTime", query_range_end_time} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(query_range_granularity) do
        [{"queryRangeGranularity", query_range_granularity} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(query_range_start_time) do
        [{"queryRangeStartTime", query_range_start_time} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists failure mode assessments.
  """
  @spec list_failure_mode_assessments(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_failure_mode_assessments_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_failure_mode_assessments_errors()}
  def list_failure_mode_assessments(
        %Client{} = client,
        assessment_statuses \\ nil,
        ended_before \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        sort_by \\ nil,
        sort_order \\ nil,
        started_after \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-failure-mode-assessments"
    headers = []
    query_params = []

    query_params =
      if !is_nil(assessment_statuses) do
        [{"assessmentStatuses", assessment_statuses} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(ended_before) do
        [{"endedBefore", ended_before} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(sort_by) do
        [{"sortBy", sort_by} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(sort_order) do
        [{"sortOrder", sort_order} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(started_after) do
        [{"startedAfter", started_after} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  List findings.
  """
  @spec list_failure_mode_findings(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_failure_mode_findings_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_failure_mode_findings_errors()}
  def list_failure_mode_findings(
        %Client{} = client,
        failure_category \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        severity \\ nil,
        status \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-failure-mode-findings"
    headers = []
    query_params = []

    query_params =
      if !is_nil(failure_category) do
        [{"failureCategory", failure_category} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(severity) do
        [{"severity", severity} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(status) do
        [{"status", status} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists input sources for a service.
  """
  @spec list_input_sources(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_input_sources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_input_sources_errors()}
  def list_input_sources(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        type \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-input-sources"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(type) do
        [{"type", type} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists resilience policies.
  """
  @spec list_policies(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_policies_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_policies_errors()}
  def list_policies(
        %Client{} = client,
        account_id \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-policies"
    headers = []
    query_params = []

    query_params =
      if !is_nil(account_id) do
        [{"accountId", account_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists events for a resilience policy, including services that started or stopped
  using it, changes to cross-account sharing, and deletion of the policy.
  """
  @spec list_policy_events(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_policy_events_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_policy_events_errors()}
  def list_policy_events(
        %Client{} = client,
        end_time \\ nil,
        event_types \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        policy_arn,
        start_time \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-policy-events"
    headers = []
    query_params = []

    query_params =
      if !is_nil(end_time) do
        [{"endTime", end_time} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(event_types) do
        [{"eventTypes", event_types} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(policy_arn) do
        [{"policyArn", policy_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(start_time) do
        [{"startTime", start_time} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  List reports for a service, or all reports owned by the account if serviceArn is
  not provided.
  """
  @spec list_reports(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_reports_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_reports_errors()}
  def list_reports(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        report_type \\ nil,
        service_arn \\ nil,
        test_run_id \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-reports"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(report_type) do
        [{"reportType", report_type} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(test_run_id) do
        [{"testRunId", test_run_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the AWS resources that AWS Fault Injection Service (AWS FIS) resolved as
  targets for a test run.
  """
  @spec list_resolved_test_run_target_resources(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_resolved_test_run_target_resources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_resolved_test_run_target_resources_errors()}
  def list_resolved_test_run_target_resources(
        %Client{} = client,
        test_run_id,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        options \\ []
      ) do
    url_path = "/v2/test-runs/#{AWS.Util.encode_uri(test_run_id)}/resolved-target-resources"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  List resources.
  """
  @spec list_resources(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_resources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_resources_errors()}
  def list_resources(
        %Client{} = client,
        aws_region \\ nil,
        billable \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        resource_types \\ nil,
        service_arn,
        service_function_id \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-resources"
    headers = []
    query_params = []

    query_params =
      if !is_nil(aws_region) do
        [{"awsRegion", aws_region} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(billable) do
        [{"billable", billable} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(resource_types) do
        [{"resourceTypes", resource_types} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_function_id) do
        [{"serviceFunctionId", service_function_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists events for a service.
  """
  @spec list_service_events(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_service_events_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_service_events_errors()}
  def list_service_events(
        %Client{} = client,
        end_time \\ nil,
        event_types \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        start_time \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-service-events"
    headers = []
    query_params = []

    query_params =
      if !is_nil(end_time) do
        [{"endTime", end_time} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(event_types) do
        [{"eventTypes", event_types} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(start_time) do
        [{"startTime", start_time} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists service functions for a service.
  """
  @spec list_service_functions(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_service_functions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_service_functions_errors()}
  def list_service_functions(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        options \\ []
      ) do
    url_path = "/v2/list-functions"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists score events for a service.
  """
  @spec list_service_score_events(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_service_score_events_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_service_score_events_errors()}
  def list_service_score_events(
        %Client{} = client,
        end_time \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        start_time \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-service-score-events"
    headers = []
    query_params = []

    query_params =
      if !is_nil(end_time) do
        [{"endTime", end_time} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(start_time) do
        [{"startTime", start_time} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists topology edges for a service.
  """
  @spec list_service_topology_edges(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_service_topology_edges_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_service_topology_edges_errors()}
  def list_service_topology_edges(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        options \\ []
      ) do
    url_path = "/v2/list-service-topology-edges"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists services.
  """
  @spec list_services(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_services_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_services_errors()}
  def list_services(
        %Client{} = client,
        account_id \\ nil,
        assessment_status \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        ou_id \\ nil,
        policy_arn \\ nil,
        system_arn \\ nil,
        user_journey_id \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-services"
    headers = []
    query_params = []

    query_params =
      if !is_nil(account_id) do
        [{"accountId", account_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(assessment_status) do
        [{"assessmentStatus", assessment_status} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(ou_id) do
        [{"ouId", ou_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(policy_arn) do
        [{"policyArn", policy_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(system_arn) do
        [{"systemArn", system_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(user_journey_id) do
        [{"userJourneyId", user_journey_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists events for a system.
  """
  @spec list_system_events(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_system_events_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_system_events_errors()}
  def list_system_events(
        %Client{} = client,
        end_time \\ nil,
        event_types \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        start_time \\ nil,
        system_arn,
        options \\ []
      ) do
    url_path = "/v2/list-system-events"
    headers = []
    query_params = []

    query_params =
      if !is_nil(end_time) do
        [{"endTime", end_time} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(event_types) do
        [{"eventTypes", event_types} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(start_time) do
        [{"startTime", start_time} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(system_arn) do
        [{"systemArn", system_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists systems.
  """
  @spec list_systems(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_systems_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_systems_errors()}
  def list_systems(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        ou_id \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-systems"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(ou_id) do
        [{"ouId", ou_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the tags for a resource.
  """
  @spec list_tags_for_resource(map(), String.t() | atom(), list()) ::
          {:ok, list_tags_for_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_for_resource_errors()}
  def list_tags_for_resource(%Client{} = client, resource_arn, options \\ []) do
    url_path = "/v2/tags/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the dependencies that a test run blocked.

  Each dependency reflects the discovered classification captured when the run
  started, so results do not change if a dependency is reclassified after the run.
  """
  @spec list_test_run_dependencies(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_test_run_dependencies_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_test_run_dependencies_errors()}
  def list_test_run_dependencies(
        %Client{} = client,
        test_run_id,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        options \\ []
      ) do
    url_path = "/v2/test-runs/#{AWS.Util.encode_uri(test_run_id)}/dependencies"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the events in a test run's timeline.
  """
  @spec list_test_run_events(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_test_run_events_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_test_run_events_errors()}
  def list_test_run_events(
        %Client{} = client,
        test_run_id,
        ended_at \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        started_at \\ nil,
        options \\ []
      ) do
    url_path = "/v2/test-runs/#{AWS.Util.encode_uri(test_run_id)}/events"
    headers = []
    query_params = []

    query_params =
      if !is_nil(ended_at) do
        [{"endedAt", ended_at} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(started_at) do
        [{"startedAt", started_at} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the state-change events observed for a test run monitoring source.

  Events are returned for one source per call, in chronological order.
  """
  @spec list_test_run_source_events(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_test_run_source_events_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_test_run_source_events_errors()}
  def list_test_run_source_events(
        %Client{} = client,
        test_run_id,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        source_arn,
        options \\ []
      ) do
    url_path = "/v2/test-runs/#{AWS.Util.encode_uri(test_run_id)}/source-events"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(source_arn) do
        [{"sourceArn", source_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the monitoring source snapshots captured for a test run, optionally
  filtered by type.
  """
  @spec list_test_run_sources(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_test_run_sources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_test_run_sources_errors()}
  def list_test_run_sources(
        %Client{} = client,
        test_run_id,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        type \\ nil,
        options \\ []
      ) do
    url_path = "/v2/test-runs/#{AWS.Util.encode_uri(test_run_id)}/sources"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(type) do
        [{"type", type} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the runs of a test, or all test runs for a service.
  """
  @spec list_test_runs(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_test_runs_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_test_runs_errors()}
  def list_test_runs(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        test_id \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-test-runs"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(test_id) do
        [{"testId", test_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the monitoring sources attached to a test, optionally filtered by type.
  """
  @spec list_test_sources(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_test_sources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_test_sources_errors()}
  def list_test_sources(
        %Client{} = client,
        test_id,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        type \\ nil,
        options \\ []
      ) do
    url_path = "/v2/tests/#{AWS.Util.encode_uri(test_id)}/sources"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(type) do
        [{"type", type} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the versions of a test template.

  We recommend using pagination to ensure that the operation returns quickly and
  successfully.
  """
  @spec list_test_template_versions(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_test_template_versions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_test_template_versions_errors()}
  def list_test_template_versions(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        test_template_arn,
        options \\ []
      ) do
    url_path = "/v2/list-test-template-versions"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(test_template_arn) do
        [{"testTemplateArn", test_template_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the available resilience test templates.

  A test template is a pre-configured, AWS recommended test that defines which
  resilience capability to validate.
  """
  @spec list_test_templates(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_test_templates_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_test_templates_errors()}
  def list_test_templates(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        source \\ nil,
        options \\ []
      ) do
    url_path = "/v2/list-test-templates"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(source) do
        [{"source", source} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the tests configured for a service.
  """
  @spec list_tests(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_tests_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tests_errors()}
  def list_tests(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        service_arn,
        options \\ []
      ) do
    url_path = "/v2/list-tests"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_arn) do
        [{"serviceArn", service_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists user journeys for a system.
  """
  @spec list_user_journeys(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_user_journeys_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_user_journeys_errors()}
  def list_user_journeys(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        system_arn,
        options \\ []
      ) do
    url_path = "/v2/list-user-journeys"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"nextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(system_arn) do
        [{"systemArn", system_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Sets the resilience scoring configuration for your account.
  """
  @spec put_scoring_configuration(map(), put_scoring_configuration_request(), list()) ::
          {:ok, put_scoring_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_scoring_configuration_errors()}
  def put_scoring_configuration(%Client{} = client, input, options \\ []) do
    url_path = "/v2/put-scoring-configuration"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Adds or updates the monitoring sources on a test.

  The operation is transactional — either every source is written or the call
  fails and nothing is written.
  """
  @spec put_test_sources(map(), put_test_sources_request(), list()) ::
          {:ok, put_test_sources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_test_sources_errors()}
  def put_test_sources(%Client{} = client, input, options \\ []) do
    url_path = "/v2/put-test-sources"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Starts generating dependency insights for a service.

  Generation runs asynchronously; the response returns the initial status, and you
  retrieve the results with GetDependencyInsights. To use this operation, you must
  have the `resiliencehub:StartDependencyInsights` permission on the service.
  """
  @spec start_dependency_insights(map(), start_dependency_insights_request(), list()) ::
          {:ok, start_dependency_insights_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_dependency_insights_errors()}
  def start_dependency_insights(%Client{} = client, input, options \\ []) do
    url_path = "/v2/start-dependency-insights"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Starts a failure mode assessment.
  """
  @spec start_failure_mode_assessment(map(), start_failure_mode_assessment_request(), list()) ::
          {:ok, start_failure_mode_assessment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_failure_mode_assessment_errors()}
  def start_failure_mode_assessment(%Client{} = client, input, options \\ []) do
    url_path = "/v2/start-failure-mode-assessment"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Starts a run of a test.

  Each run scopes to the current resources in the service and produces a pass or
  fail outcome.
  """
  @spec start_test_run(map(), start_test_run_request(), list()) ::
          {:ok, start_test_run_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_test_run_errors()}
  def start_test_run(%Client{} = client, input, options \\ []) do
    url_path = "/v2/start-test-run"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Stops an in-progress test run.
  """
  @spec stop_test_run(map(), stop_test_run_request(), list()) ::
          {:ok, stop_test_run_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, stop_test_run_errors()}
  def stop_test_run(%Client{} = client, input, options \\ []) do
    url_path = "/v2/stop-test-run"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Adds tags to a resource.
  """
  @spec tag_resource(map(), String.t() | atom(), tag_resource_request(), list()) ::
          {:ok, tag_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, tag_resource_errors()}
  def tag_resource(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/v2/tags/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Removes tags from a resource.
  """
  @spec untag_resource(map(), String.t() | atom(), untag_resource_request(), list()) ::
          {:ok, untag_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, untag_resource_errors()}
  def untag_resource(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/v2/tags/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"tagKeys", "tagKeys"}
      ]
      |> Request.build_params(input)

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :delete,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates a resilience assertion.
  """
  @spec update_assertion(map(), update_assertion_request(), list()) ::
          {:ok, update_assertion_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_assertion_errors()}
  def update_assertion(%Client{} = client, input, options \\ []) do
    url_path = "/v2/update-assertion"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates a dependency classification.
  """
  @spec update_dependency(map(), update_dependency_request(), list()) ::
          {:ok, update_dependency_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_dependency_errors()}
  def update_dependency(%Client{} = client, input, options \\ []) do
    url_path = "/v2/update-dependency"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates an existing finding.
  """
  @spec update_failure_mode_finding(map(), update_failure_mode_finding_request(), list()) ::
          {:ok, update_failure_mode_finding_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_failure_mode_finding_errors()}
  def update_failure_mode_finding(%Client{} = client, input, options \\ []) do
    url_path = "/v2/update-failure-mode-finding"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates an existing resilience policy.
  """
  @spec update_policy(map(), update_policy_request(), list()) ::
          {:ok, update_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_policy_errors()}
  def update_policy(%Client{} = client, input, options \\ []) do
    url_path = "/v2/update-policy"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates an existing service.
  """
  @spec update_service(map(), update_service_request(), list()) ::
          {:ok, update_service_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_service_errors()}
  def update_service(%Client{} = client, input, options \\ []) do
    url_path = "/v2/update-service"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates a service function.
  """
  @spec update_service_function(map(), update_service_function_request(), list()) ::
          {:ok, update_service_function_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_service_function_errors()}
  def update_service_function(%Client{} = client, input, options \\ []) do
    url_path = "/v2/update-function"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates an existing system.
  """
  @spec update_system(map(), update_system_request(), list()) ::
          {:ok, update_system_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_system_errors()}
  def update_system(%Client{} = client, input, options \\ []) do
    url_path = "/v2/update-system"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates the configuration of an existing test.
  """
  @spec update_test(map(), update_test_request(), list()) ::
          {:ok, update_test_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_test_errors()}
  def update_test(%Client{} = client, input, options \\ []) do
    url_path = "/v2/update-test"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates the description and organization sharing of a custom test template.

  These settings apply to the template as a whole and don't create a new version.
  To change the actions or evaluation criteria, use `CreateTestTemplateVersion`.
  """
  @spec update_test_template(map(), update_test_template_request(), list()) ::
          {:ok, update_test_template_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_test_template_errors()}
  def update_test_template(%Client{} = client, input, options \\ []) do
    url_path = "/v2/update-test-template"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates an existing user journey.
  """
  @spec update_user_journey(map(), update_user_journey_request(), list()) ::
          {:ok, update_user_journey_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_user_journey_errors()}
  def update_user_journey(%Client{} = client, input, options \\ []) do
    url_path = "/v2/update-user-journey"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :post,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end
end
