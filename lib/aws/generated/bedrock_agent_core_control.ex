# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.BedrockAgentCoreControl do
  @moduledoc """
  Welcome to the Amazon Bedrock AgentCore Control plane API reference.

  Control plane actions configure, create, modify, and monitor Amazon Web Services
  resources.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:

      a2a_descriptor() :: %{
        "agentCard" => agent_card_definition()
      }

  """
  @type a2a_descriptor() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      access_denied_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      add_dataset_examples_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("source") => list()
      }

  """
  @type add_dataset_examples_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      add_dataset_examples_response() :: %{
        "addedCount" => [float()],
        "datasetArn" => String.t() | atom(),
        "datasetId" => String.t() | atom(),
        "exampleIds" => list(String.t() | atom()),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type add_dataset_examples_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_card_definition() :: %{
        "inlineContent" => String.t() | atom(),
        "schemaVersion" => String.t() | atom()
      }

  """
  @type agent_card_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_insight_store_encryption_configuration() :: %{
        "kmsKeyArn" => String.t() | atom(),
        "mode" => list(any())
      }

  """
  @type agent_insight_store_encryption_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_insight_store_summary() :: %{
        "agentInsightStoreArn" => String.t() | atom(),
        "agentInsightStoreId" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "enablementStatus" => list(any()),
        "encryptionConfiguration" => agent_insight_store_encryption_configuration(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type agent_insight_store_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_runtime() :: %{
        "agentRuntimeArn" => String.t() | atom(),
        "agentRuntimeId" => String.t() | atom(),
        "agentRuntimeName" => String.t() | atom(),
        "agentRuntimeVersion" => String.t() | atom(),
        "description" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "status" => list(any())
      }

  """
  @type agent_runtime() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_runtime_endpoint() :: %{
        "agentRuntimeArn" => String.t() | atom(),
        "agentRuntimeEndpointArn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "id" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "liveVersion" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "targetVersion" => String.t() | atom()
      }

  """
  @type agent_runtime_endpoint() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_runtime_version_summary() :: %{
        "agentRuntimeArn" => String.t() | atom(),
        "agentRuntimeVersion" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type agent_runtime_version_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_skills_descriptor() :: %{
        "skillDefinition" => skill_definition(),
        "skillMd" => skill_md_definition()
      }

  """
  @type agent_skills_descriptor() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      allowed_workload_configuration() :: %{
        "hostingEnvironments" => list(hosting_environment()),
        "workloadIdentities" => list(String.t() | atom())
      }

  """
  @type allowed_workload_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      amazon_pay_configuration_input() :: %{
        "amazonPayRegion" => list(any()),
        "authorizationToken" => String.t() | atom(),
        "authorizationTokenConfig" => secret_reference(),
        "authorizationTokenSource" => list(any()),
        "environment" => list(any()),
        "merchantId" => String.t() | atom(),
        "storeId" => String.t() | atom()
      }

  """
  @type amazon_pay_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      amazon_pay_configuration_output() :: %{
        "amazonPayRegion" => list(any()),
        "authorizationTokenArn" => secret(),
        "authorizationTokenJsonKey" => String.t() | atom(),
        "authorizationTokenSource" => list(any()),
        "environment" => list(any()),
        "merchantId" => String.t() | atom(),
        "storeId" => String.t() | atom()
      }

  """
  @type amazon_pay_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      api_gateway_target_configuration() :: %{
        "apiGatewayToolConfiguration" => api_gateway_tool_configuration(),
        "restApiId" => [String.t() | atom()],
        "stage" => [String.t() | atom()]
      }

  """
  @type api_gateway_target_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      api_gateway_tool_configuration() :: %{
        "toolFilters" => list(api_gateway_tool_filter()),
        "toolOverrides" => list(api_gateway_tool_override())
      }

  """
  @type api_gateway_tool_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      api_gateway_tool_filter() :: %{
        "filterPath" => [String.t() | atom()],
        "methods" => list(list(any())())
      }

  """
  @type api_gateway_tool_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      api_gateway_tool_override() :: %{
        "description" => [String.t() | atom()],
        "method" => list(any()),
        "name" => [String.t() | atom()],
        "path" => [String.t() | atom()]
      }

  """
  @type api_gateway_tool_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      api_key_credential_provider_item() :: %{
        "createdTime" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "lastUpdatedTime" => [non_neg_integer()],
        "name" => String.t() | atom()
      }

  """
  @type api_key_credential_provider_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      approval_configuration() :: %{
        "autoApproval" => [boolean()]
      }

  """
  @type approval_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      atlassian_oauth2_provider_config_input() :: %{
        "clientId" => String.t() | atom(),
        "clientSecret" => String.t() | atom(),
        "clientSecretConfig" => secret_reference(),
        "clientSecretSource" => list(any())
      }

  """
  @type atlassian_oauth2_provider_config_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      atlassian_oauth2_provider_config_output() :: %{
        "clientId" => String.t() | atom(),
        "oauthDiscovery" => list()
      }

  """
  @type atlassian_oauth2_provider_config_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      authorizing_claim_match_value_type() :: %{
        "claimMatchOperator" => list(any()),
        "claimMatchValue" => list()
      }

  """
  @type authorizing_claim_match_value_type() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      aws_billing_connector_configuration() :: %{
        "iamRoleArn" => String.t() | atom()
      }

  """
  @type aws_billing_connector_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_put_gateway_rate_limits_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("rateLimits") => list(batch_put_limit_entry())
      }

  """
  @type batch_put_gateway_rate_limits_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_put_gateway_rate_limits_response() :: %{
        "rateLimits" => list(gateway_rate_limit_detail())
      }

  """
  @type batch_put_gateway_rate_limits_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_put_limit_entry() :: %{
        "description" => String.t() | atom(),
        "dimensionKeys" => list(String.t() | atom()),
        "entries" => list(limit_entry()),
        "rateLimitId" => String.t() | atom()
      }

  """
  @type batch_put_limit_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      bedrock_evaluator_model_config() :: %{
        "additionalModelRequestFields" => any(),
        "inferenceConfig" => inference_configuration(),
        "modelId" => String.t() | atom(),
        "promptCachingConfig" => prompt_caching_configuration()
      }

  """
  @type bedrock_evaluator_model_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      browser_enterprise_policy() :: %{
        "location" => list(),
        "type" => list(any())
      }

  """
  @type browser_enterprise_policy() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      browser_network_configuration() :: %{
        "networkMode" => list(any()),
        "vpcConfig" => vpc_config()
      }

  """
  @type browser_network_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      browser_profile_summary() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "lastSavedAt" => non_neg_integer(),
        "lastSavedBrowserId" => String.t() | atom(),
        "lastSavedBrowserSessionId" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "profileArn" => String.t() | atom(),
        "profileId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type browser_profile_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      browser_signing_config_input() :: %{
        "enabled" => [boolean()]
      }

  """
  @type browser_signing_config_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      browser_signing_config_output() :: %{
        "enabled" => [boolean()]
      }

  """
  @type browser_signing_config_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      browser_summary() :: %{
        "browserArn" => String.t() | atom(),
        "browserId" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type browser_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      build_lifecycle_hooks() :: %{
        "warmup" => lifecycle_hook()
      }

  """
  @type build_lifecycle_hooks() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      capacity_provider_configuration() :: %{
        "capacityProviderArn" => String.t() | atom(),
        "operatingSystemConfiguration" => list()
      }

  """
  @type capacity_provider_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      capacity_provider_summary() :: %{
        "capacityProviderArn" => String.t() | atom(),
        "capacityProviderId" => String.t() | atom(),
        "lastUpdatedAt" => [non_neg_integer()],
        "name" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type capacity_provider_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      capacity_provider_volume_configuration() :: %{
        "mountPath" => String.t() | atom(),
        "volumeName" => String.t() | atom()
      }

  """
  @type capacity_provider_volume_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      capacity_reservation_specification() :: %{
        "capacityReservationPreference" => list(any()),
        "capacityReservationTarget" => capacity_reservation_target()
      }

  """
  @type capacity_reservation_specification() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      capacity_reservation_target() :: %{
        "capacityReservationId" => String.t() | atom(),
        "capacityReservationResourceGroupArn" => String.t() | atom()
      }

  """
  @type capacity_reservation_target() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      categorical_scale_definition() :: %{
        "definition" => [String.t() | atom()],
        "label" => [String.t() | atom()]
      }

  """
  @type categorical_scale_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cedar_policy() :: %{
        "statement" => String.t() | atom()
      }

  """
  @type cedar_policy() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      certificate() :: %{
        "location" => list()
      }

  """
  @type certificate() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      circuit_breaker_configuration() :: %{
        "mode" => list(any())
      }

  """
  @type circuit_breaker_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cloud_watch_logs_input_config() :: %{
        "logGroupNamePrefixes" => list(String.t() | atom()),
        "logGroupNames" => list(String.t() | atom()),
        "serviceNames" => list(String.t() | atom())
      }

  """
  @type cloud_watch_logs_input_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cloud_watch_output_config() :: %{
        "logGroupName" => String.t() | atom(),
        "metricsNamespace" => String.t() | atom(),
        "resultDestination" => list(any())
      }

  """
  @type cloud_watch_output_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      clustering_config() :: %{
        "frequencies" => list(list(any())())
      }

  """
  @type clustering_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      code_configuration() :: %{
        "code" => list(),
        "entryPoint" => list(String.t() | atom()),
        "runtime" => list(any())
      }

  """
  @type code_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      code_interpreter_network_configuration() :: %{
        "networkMode" => list(any()),
        "vpcConfig" => vpc_config()
      }

  """
  @type code_interpreter_network_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      code_interpreter_summary() :: %{
        "codeInterpreterArn" => String.t() | atom(),
        "codeInterpreterId" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type code_interpreter_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      coinbase_cdp_configuration_input() :: %{
        "apiKeyId" => String.t() | atom(),
        "apiKeySecret" => String.t() | atom(),
        "apiKeySecretConfig" => secret_reference(),
        "apiKeySecretSource" => list(any()),
        "walletSecret" => String.t() | atom(),
        "walletSecretConfig" => secret_reference(),
        "walletSecretSource" => list(any())
      }

  """
  @type coinbase_cdp_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      coinbase_cdp_configuration_output() :: %{
        "apiKeyId" => String.t() | atom(),
        "apiKeySecretArn" => secret(),
        "apiKeySecretJsonKey" => String.t() | atom(),
        "apiKeySecretSource" => list(any()),
        "walletSecretArn" => secret(),
        "walletSecretJsonKey" => String.t() | atom(),
        "walletSecretSource" => list(any())
      }

  """
  @type coinbase_cdp_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      coinbase_cdp_rotation_targets() :: %{
        "secrets" => list(list(any())())
      }

  """
  @type coinbase_cdp_rotation_targets() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      component_configuration() :: %{
        "configuration" => [any()]
      }

  """
  @type component_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      concurrent_modification_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type concurrent_modification_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      configuration_bundle_reference() :: %{
        "bundleArn" => String.t() | atom(),
        "bundleVersion" => [String.t() | atom()]
      }

  """
  @type configuration_bundle_reference() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      configuration_bundle_summary() :: %{
        "bundleArn" => String.t() | atom(),
        "bundleId" => String.t() | atom(),
        "bundleName" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom()
      }

  """
  @type configuration_bundle_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      configuration_bundle_version_summary() :: %{
        "bundleArn" => String.t() | atom(),
        "bundleId" => String.t() | atom(),
        "lineageMetadata" => version_lineage_metadata(),
        "versionCreatedAt" => [non_neg_integer()],
        "versionId" => String.t() | atom()
      }

  """
  @type configuration_bundle_version_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connector_configuration() :: %{
        "description" => [String.t() | atom()],
        "name" => [String.t() | atom()],
        "parameterOverrides" => list(connector_parameter_override()),
        "parameterValues" => [any()]
      }

  """
  @type connector_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connector_parameter_override() :: %{
        "description" => [String.t() | atom()],
        "path" => [String.t() | atom()],
        "visible" => [boolean()]
      }

  """
  @type connector_parameter_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connector_source() :: %{
        "connectorId" => String.t() | atom(),
        "version" => String.t() | atom()
      }

  """
  @type connector_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connector_target_configuration() :: %{
        "configurations" => list(connector_configuration()),
        "enabled" => list([String.t() | atom()]()),
        "source" => connector_source()
      }

  """
  @type connector_target_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      consent_portal_idp_config() :: %{
        "audience" => String.t() | atom(),
        "credentialProviderArn" => String.t() | atom(),
        "scopes" => list(String.t() | atom())
      }

  """
  @type consent_portal_idp_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      consent_portal_source() :: %{
        "identifier" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type consent_portal_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      consent_portal_summary() :: %{
        "consentPortalArn" => String.t() | atom(),
        "consentPortalId" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "name" => String.t() | atom(),
        "portalUrl" => String.t() | atom(),
        "sources" => list(consent_portal_source()),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type consent_portal_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      container_configuration() :: %{
        "containerUri" => String.t() | atom()
      }

  """
  @type container_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      content_configuration() :: %{
        "level" => list(any()),
        "type" => list(any())
      }

  """
  @type content_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cpu_configuration() :: %{
        "architecture" => list(any())
      }

  """
  @type cpu_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cpu_options() :: %{
        "nestedVirtualization" => list(any())
      }

  """
  @type cpu_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_agent_runtime_endpoint_request() :: %{
        optional("agentRuntimeVersion") => String.t() | atom(),
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_agent_runtime_endpoint_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_agent_runtime_endpoint_response() :: %{
        "agentRuntimeArn" => String.t() | atom(),
        "agentRuntimeEndpointArn" => String.t() | atom(),
        "agentRuntimeId" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "endpointName" => String.t() | atom(),
        "status" => list(any()),
        "targetVersion" => String.t() | atom()
      }

  """
  @type create_agent_runtime_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_agent_runtime_request() :: %{
        optional("allowedPorts") => list(list()),
        optional("authorizerConfiguration") => list(),
        optional("capacityProviderConfiguration") => capacity_provider_configuration(),
        optional("clientToken") => String.t() | atom(),
        optional("cpuConfigurations") => list(cpu_configuration()),
        optional("description") => String.t() | atom(),
        optional("environmentVariables") => map(),
        optional("filesystemConfigurations") => list(list()),
        optional("hooksConfiguration") => runtime_hooks_configuration(),
        optional("lifecycleConfiguration") => lifecycle_configuration(),
        optional("networkConfiguration") => network_configuration(),
        optional("platformVersion") => String.t() | atom(),
        optional("protocolConfiguration") => protocol_configuration(),
        optional("requestHeaderConfiguration") => list(),
        optional("resourceConfigurations") => list(resource_configuration()),
        optional("tags") => map(),
        optional("workloadIdentityTemplateArn") => String.t() | atom(),
        required("agentRuntimeArtifact") => list(),
        required("agentRuntimeName") => String.t() | atom(),
        required("roleArn") => String.t() | atom()
      }

  """
  @type create_agent_runtime_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_agent_runtime_response() :: %{
        "agentRuntimeArn" => String.t() | atom(),
        "agentRuntimeId" => String.t() | atom(),
        "agentRuntimeVersion" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "status" => list(any()),
        "workloadIdentityDetails" => workload_identity_details(),
        "workloadIdentityTemplateArn" => String.t() | atom()
      }

  """
  @type create_agent_runtime_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_api_key_credential_provider_request() :: %{
        optional("apiKey") => String.t() | atom(),
        optional("apiKeySecretConfig") => secret_reference(),
        optional("apiKeySecretSource") => list(any()),
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_api_key_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_api_key_credential_provider_response() :: %{
        "apiKeySecretArn" => secret(),
        "apiKeySecretJsonKey" => String.t() | atom(),
        "apiKeySecretSource" => list(any()),
        "credentialProviderArn" => String.t() | atom(),
        "name" => String.t() | atom()
      }

  """
  @type create_api_key_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_browser_profile_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_browser_profile_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_browser_profile_response() :: %{
        "createdAt" => non_neg_integer(),
        "profileArn" => String.t() | atom(),
        "profileId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type create_browser_profile_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_browser_request() :: %{
        optional("browserSigning") => browser_signing_config_input(),
        optional("certificates") => list(certificate()),
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("enterprisePolicies") => list(browser_enterprise_policy()),
        optional("executionRoleArn") => String.t() | atom(),
        optional("filesystemConfigurations") => list(list()),
        optional("recording") => recording_config(),
        optional("tags") => map(),
        required("name") => String.t() | atom(),
        required("networkConfiguration") => browser_network_configuration()
      }

  """
  @type create_browser_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_browser_response() :: %{
        "browserArn" => String.t() | atom(),
        "browserId" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "status" => list(any())
      }

  """
  @type create_browser_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_capacity_provider_input() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("tags") => map(),
        required("computeConfiguration") => list(),
        required("name") => String.t() | atom(),
        required("permissionsConfiguration") => permissions_configuration()
      }

  """
  @type create_capacity_provider_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_capacity_provider_output() :: %{
        "capacityProviderArn" => String.t() | atom(),
        "capacityProviderId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type create_capacity_provider_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_code_interpreter_request() :: %{
        optional("certificates") => list(certificate()),
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("executionRoleArn") => String.t() | atom(),
        optional("filesystemConfigurations") => list(list()),
        optional("tags") => map(),
        required("name") => String.t() | atom(),
        required("networkConfiguration") => code_interpreter_network_configuration()
      }

  """
  @type create_code_interpreter_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_code_interpreter_response() :: %{
        "codeInterpreterArn" => String.t() | atom(),
        "codeInterpreterId" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "status" => list(any())
      }

  """
  @type create_code_interpreter_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_configuration_bundle_request() :: %{
        optional("branchName") => String.t() | atom(),
        optional("clientToken") => String.t() | atom(),
        optional("commitMessage") => [String.t() | atom()],
        optional("createdBy") => version_created_by_source(),
        optional("description") => String.t() | atom(),
        optional("kmsKeyArn") => String.t() | atom(),
        optional("tags") => map(),
        required("bundleName") => String.t() | atom(),
        required("components") => map()
      }

  """
  @type create_configuration_bundle_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_configuration_bundle_response() :: %{
        "bundleArn" => String.t() | atom(),
        "bundleId" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "versionId" => String.t() | atom()
      }

  """
  @type create_configuration_bundle_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_consent_portal_request() :: %{
        optional("description") => String.t() | atom(),
        optional("tags") => map(),
        required("executionRoleArn") => String.t() | atom(),
        required("idpConfig") => consent_portal_idp_config(),
        required("name") => String.t() | atom(),
        required("sources") => list(consent_portal_source())
      }

  """
  @type create_consent_portal_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_consent_portal_response() :: %{
        "consentPortalArn" => String.t() | atom(),
        "consentPortalId" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "executionRoleArn" => String.t() | atom(),
        "idpConfig" => consent_portal_idp_config(),
        "name" => String.t() | atom(),
        "portalUrl" => String.t() | atom(),
        "sources" => list(consent_portal_source()),
        "status" => list(any()),
        "statusReason" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type create_consent_portal_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_dataset_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => [String.t() | atom()],
        optional("kmsKeyArn") => String.t() | atom(),
        optional("schemaType") => list(any()),
        optional("source") => list(),
        optional("tags") => map(),
        required("datasetName") => String.t() | atom()
      }

  """
  @type create_dataset_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_dataset_response() :: %{
        "createdAt" => [non_neg_integer()],
        "datasetArn" => String.t() | atom(),
        "datasetId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type create_dataset_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_dataset_version_request() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type create_dataset_version_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_dataset_version_response() :: %{
        "createdAt" => [non_neg_integer()],
        "datasetArn" => String.t() | atom(),
        "datasetId" => String.t() | atom(),
        "datasetVersion" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type create_dataset_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_evaluator_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("kmsKeyArn") => String.t() | atom(),
        optional("tags") => map(),
        required("evaluatorConfig") => list(),
        required("evaluatorName") => String.t() | atom(),
        required("level") => list(any())
      }

  """
  @type create_evaluator_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_evaluator_response() :: %{
        "createdAt" => [non_neg_integer()],
        "evaluatorArn" => String.t() | atom(),
        "evaluatorId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type create_evaluator_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_gateway_rate_limit_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("rateLimitId") => String.t() | atom(),
        required("dimensionKeys") => list(String.t() | atom()),
        required("entries") => list(limit_entry())
      }

  """
  @type create_gateway_rate_limit_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_gateway_rate_limit_response() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "dimensionKeys" => list(String.t() | atom()),
        "entries" => list(limit_entry()),
        "gatewayIdentifier" => String.t() | atom(),
        "rateLimitId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type create_gateway_rate_limit_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_gateway_request() :: %{
        optional("authorizerConfiguration") => list(),
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("domainOverride") => domain_override(),
        optional("exceptionLevel") => list(any()),
        optional("interceptorConfigurations") => list(gateway_interceptor_configuration()),
        optional("kmsKeyArn") => String.t() | atom(),
        optional("policyEngineConfiguration") => gateway_policy_engine_configuration(),
        optional("protocolConfiguration") => list(),
        optional("protocolType") => list(any()),
        optional("tags") => map(),
        optional("workloadIdentityTemplateArn") => String.t() | atom(),
        required("authorizerType") => list(any()),
        required("name") => String.t() | atom(),
        required("roleArn") => String.t() | atom()
      }

  """
  @type create_gateway_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_gateway_response() :: %{
        "authorizerConfiguration" => list(),
        "authorizerType" => list(any()),
        "createdAt" => non_neg_integer(),
        "customTransformConfiguration" => custom_transform_configuration(),
        "description" => String.t() | atom(),
        "domainOverride" => domain_override(),
        "exceptionLevel" => list(any()),
        "gatewayArn" => String.t() | atom(),
        "gatewayId" => String.t() | atom(),
        "gatewayUrl" => String.t() | atom(),
        "interceptorConfigurations" => list(gateway_interceptor_configuration()),
        "kmsKeyArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineConfiguration" => gateway_policy_engine_configuration(),
        "protocolConfiguration" => list(),
        "protocolType" => list(any()),
        "roleArn" => String.t() | atom(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer(),
        "wafConfiguration" => waf_configuration(),
        "webAclArn" => String.t() | atom(),
        "workloadIdentityDetails" => workload_identity_details(),
        "workloadIdentityTemplateArn" => String.t() | atom()
      }

  """
  @type create_gateway_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_gateway_rule_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("conditions") => list(list()),
        optional("description") => String.t() | atom(),
        required("actions") => list(list()),
        required("priority") => integer()
      }

  """
  @type create_gateway_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_gateway_rule_response() :: %{
        "actions" => list(list()),
        "conditions" => list(list()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "gatewayArn" => String.t() | atom(),
        "priority" => integer(),
        "ruleId" => String.t() | atom(),
        "status" => list(any()),
        "system" => system_managed_block()
      }

  """
  @type create_gateway_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_gateway_target_request() :: %{
        optional("certificateConfigurations") => list(list()),
        optional("clientToken") => String.t() | atom(),
        optional("credentialProviderConfigurations") => list(credential_provider_configuration()),
        optional("description") => String.t() | atom(),
        optional("metadataConfiguration") => metadata_configuration(),
        optional("name") => String.t() | atom(),
        optional("privateEndpoint") => list(),
        required("targetConfiguration") => list()
      }

  """
  @type create_gateway_target_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_gateway_target_response() :: %{
        "authorizationData" => list(),
        "certificateConfigurations" => list(list()),
        "createdAt" => non_neg_integer(),
        "credentialProviderConfigurations" => list(credential_provider_configuration()),
        "description" => String.t() | atom(),
        "gatewayArn" => String.t() | atom(),
        "lastSynchronizedAt" => non_neg_integer(),
        "metadataConfiguration" => metadata_configuration(),
        "name" => String.t() | atom(),
        "privateEndpoint" => list(),
        "privateEndpointManagedResources" => list(managed_resource_details()),
        "protocolType" => list(any()),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "targetConfiguration" => list(),
        "targetId" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type create_gateway_target_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_harness_endpoint_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("tags") => map(),
        optional("targetVersion") => String.t() | atom(),
        required("endpointName") => String.t() | atom()
      }

  """
  @type create_harness_endpoint_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_harness_endpoint_response() :: %{
        "endpoint" => harness_endpoint()
      }

  """
  @type create_harness_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_harness_request() :: %{
        optional("allowedTools") => list(String.t() | atom()),
        optional("authorizerConfiguration") => list(),
        optional("clientToken") => String.t() | atom(),
        optional("environment") => list(),
        optional("environmentArtifact") => list(),
        optional("environmentVariables") => map(),
        optional("hooks") => list(list()),
        optional("maxIterations") => [integer()],
        optional("maxTokens") => [integer()],
        optional("memory") => list(),
        optional("model") => list(),
        optional("skills") => list(list()),
        optional("systemPrompt") => list(list()),
        optional("tags") => map(),
        optional("timeoutSeconds") => [integer()],
        optional("tools") => list(harness_tool()),
        optional("truncation") => harness_truncation_configuration(),
        required("executionRoleArn") => String.t() | atom(),
        required("harnessName") => String.t() | atom()
      }

  """
  @type create_harness_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_harness_response() :: %{
        "harness" => harness()
      }

  """
  @type create_harness_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_memory_input() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("encryptionKeyArn") => String.t() | atom(),
        optional("indexedKeys") => list(indexed_key()),
        optional("memoryExecutionRoleArn") => String.t() | atom(),
        optional("memoryStrategies") => list(list()),
        optional("namespaceKeys") => list(namespace_key_entry()),
        optional("streamDeliveryResources") => stream_delivery_resources(),
        optional("tags") => map(),
        required("eventExpiryDuration") => [integer()],
        required("name") => String.t() | atom()
      }

  """
  @type create_memory_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_memory_output() :: %{
        "memory" => memory()
      }

  """
  @type create_memory_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_oauth2_credential_provider_request() :: %{
        optional("tags") => map(),
        required("credentialProviderVendor") => list(any()),
        required("name") => String.t() | atom(),
        required("oauth2ProviderConfigInput") => list()
      }

  """
  @type create_oauth2_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_oauth2_credential_provider_response() :: %{
        "callbackUrl" => [String.t() | atom()],
        "clientSecretArn" => secret(),
        "clientSecretJsonKey" => String.t() | atom(),
        "clientSecretSource" => list(any()),
        "credentialProviderArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "oauth2ProviderConfigOutput" => list(),
        "status" => list(any())
      }

  """
  @type create_oauth2_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_online_evaluation_config_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("clusteringConfig") => clustering_config(),
        optional("description") => String.t() | atom(),
        optional("evaluators") => list(list()),
        optional("insights") => list(insight()),
        optional("outputConfig") => output_config(),
        optional("tags") => map(),
        required("dataSourceConfig") => list(),
        required("enableOnCreate") => [boolean()],
        required("evaluationExecutionRoleArn") => String.t() | atom(),
        required("onlineEvaluationConfigName") => String.t() | atom(),
        required("rule") => rule()
      }

  """
  @type create_online_evaluation_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_online_evaluation_config_response() :: %{
        "createdAt" => [non_neg_integer()],
        "executionStatus" => list(any()),
        "failureReason" => [String.t() | atom()],
        "onlineEvaluationConfigArn" => String.t() | atom(),
        "onlineEvaluationConfigId" => String.t() | atom(),
        "outputConfig" => output_config(),
        "status" => list(any())
      }

  """
  @type create_online_evaluation_config_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_payment_connector_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("credentialProviderConfigurations") => list(list()),
        optional("description") => String.t() | atom(),
        optional("provisionMode") => list(any()),
        required("name") => String.t() | atom(),
        required("type") => list(any())
      }

  """
  @type create_payment_connector_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_payment_connector_response() :: %{
        "authorizationUrl" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "credentialProviderConfigurations" => list(list()),
        "name" => String.t() | atom(),
        "paymentConnectorId" => String.t() | atom(),
        "paymentManagerId" => String.t() | atom(),
        "status" => list(any()),
        "type" => list(any())
      }

  """
  @type create_payment_connector_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_payment_credential_provider_request() :: %{
        optional("tags") => map(),
        required("credentialProviderVendor") => list(any()),
        required("name") => String.t() | atom(),
        required("providerConfigurationInput") => list()
      }

  """
  @type create_payment_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_payment_credential_provider_response() :: %{
        "credentialProviderArn" => String.t() | atom(),
        "credentialProviderVendor" => list(any()),
        "name" => String.t() | atom(),
        "providerConfigurationOutput" => list()
      }

  """
  @type create_payment_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_payment_manager_request() :: %{
        optional("authorizerConfiguration") => list(),
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("kmsKeyArn") => String.t() | atom(),
        optional("tags") => map(),
        required("authorizerType") => list(any()),
        required("name") => String.t() | atom(),
        required("roleArn") => String.t() | atom()
      }

  """
  @type create_payment_manager_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_payment_manager_response() :: %{
        "authorizerConfiguration" => list(),
        "authorizerType" => list(any()),
        "createdAt" => non_neg_integer(),
        "kmsKeyArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "paymentManagerArn" => String.t() | atom(),
        "paymentManagerId" => String.t() | atom(),
        "roleArn" => String.t() | atom(),
        "status" => list(any()),
        "tags" => map(),
        "workloadIdentityDetails" => workload_identity_details()
      }

  """
  @type create_payment_manager_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_policy_engine_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("encryptionKeyArn") => String.t() | atom(),
        optional("policyInformationProviderConfiguration") => map(),
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_policy_engine_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_policy_engine_response() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "encryptionKeyArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyInformationProviderConfiguration" => map(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type create_policy_engine_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_policy_information_provider_configuration() :: %{
        "credentialProvider" => list(),
        "url" => String.t() | atom()
      }

  """
  @type create_policy_information_provider_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_policy_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("enforcementMode") => list(any()),
        optional("validationMode") => list(any()),
        required("definition") => list(),
        required("name") => String.t() | atom()
      }

  """
  @type create_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_policy_response() :: %{
        "createdAt" => non_neg_integer(),
        "definition" => list(),
        "description" => String.t() | atom(),
        "enforcementMode" => list(any()),
        "name" => String.t() | atom(),
        "policyArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyId" => String.t() | atom(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type create_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_registry_record_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("descriptors") => descriptors(),
        optional("recordVersion") => String.t() | atom(),
        optional("synchronizationConfiguration") => synchronization_configuration(),
        optional("synchronizationType") => list(any()),
        required("descriptorType") => list(any()),
        required("name") => String.t() | atom()
      }

  """
  @type create_registry_record_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_registry_record_response() :: %{
        "recordArn" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type create_registry_record_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_registry_request() :: %{
        optional("approvalConfiguration") => approval_configuration(),
        optional("authorizerConfiguration") => list(),
        optional("authorizerType") => list(any()),
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        required("name") => String.t() | atom()
      }

  """
  @type create_registry_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_registry_response() :: %{
        "registryArn" => String.t() | atom()
      }

  """
  @type create_registry_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_workload_identity_request() :: %{
        optional("allowedResourceOauth2ReturnUrls") => list(String.t() | atom()),
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_workload_identity_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_workload_identity_response() :: %{
        "allowedResourceOauth2ReturnUrls" => list(String.t() | atom()),
        "name" => String.t() | atom(),
        "workloadIdentityArn" => String.t() | atom()
      }

  """
  @type create_workload_identity_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      credential_provider_configuration() :: %{
        "credentialProvider" => list(),
        "credentialProviderType" => list(any())
      }

  """
  @type credential_provider_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_claim_validation_type() :: %{
        "authorizingClaimMatchValue" => authorizing_claim_match_value_type(),
        "inboundTokenClaimName" => String.t() | atom(),
        "inboundTokenClaimValueType" => list(any())
      }

  """
  @type custom_claim_validation_type() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_descriptor() :: %{
        "inlineContent" => String.t() | atom()
      }

  """
  @type custom_descriptor() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_j_w_t_authorizer_configuration() :: %{
        "advertisedScopeMapping" => map(),
        "allowedAudience" => list(String.t() | atom()),
        "allowedClients" => list(String.t() | atom()),
        "allowedScopes" => list(String.t() | atom()),
        "allowedWorkloadConfiguration" => allowed_workload_configuration(),
        "certificateConfigurations" => list(list()),
        "customClaims" => list(custom_claim_validation_type()),
        "discoveryUrl" => String.t() | atom(),
        "privateEndpoint" => list(),
        "privateEndpointOverrides" => list(private_endpoint_override())
      }

  """
  @type custom_j_w_t_authorizer_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_memory_strategy_input() :: %{
        "configuration" => list(),
        "description" => String.t() | atom(),
        "memoryRecordSchema" => memory_record_schema(),
        "name" => String.t() | atom(),
        "namespaceTemplates" => list(String.t() | atom()),
        "namespaces" => list(String.t() | atom()),
        "recordExpirySpecification" => list()
      }

  """
  @type custom_memory_strategy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_oauth2_provider_config_input() :: %{
        "certificateConfigurations" => list(list()),
        "clientAuthenticationMethod" => list(any()),
        "clientId" => String.t() | atom(),
        "clientSecret" => String.t() | atom(),
        "clientSecretConfig" => secret_reference(),
        "clientSecretSource" => list(any()),
        "oauthDiscovery" => list(),
        "onBehalfOfTokenExchangeConfig" => on_behalf_of_token_exchange_config_type(),
        "privateEndpoint" => list(),
        "privateEndpointOverrides" => list(private_endpoint_override()),
        "privateKeyJwtConfig" => private_key_jwt_config(),
        "tokenRefreshConfig" => token_refresh_config_type()
      }

  """
  @type custom_oauth2_provider_config_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_oauth2_provider_config_output() :: %{
        "certificateConfigurations" => list(list()),
        "clientAuthenticationMethod" => list(any()),
        "clientId" => String.t() | atom(),
        "oauthDiscovery" => list(),
        "onBehalfOfTokenExchangeConfig" => on_behalf_of_token_exchange_config_type(),
        "privateEndpoint" => list(),
        "privateEndpointOverrides" => list(private_endpoint_override()),
        "privateKeyJwtConfig" => private_key_jwt_config(),
        "tokenRefreshConfig" => token_refresh_config_type()
      }

  """
  @type custom_oauth2_provider_config_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_transform_configuration() :: %{
        "lambda" => lambda_transform_configuration()
      }

  """
  @type custom_transform_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dataset_summary() :: %{
        "createdAt" => [non_neg_integer()],
        "datasetArn" => String.t() | atom(),
        "datasetId" => String.t() | atom(),
        "datasetName" => String.t() | atom(),
        "description" => [String.t() | atom()],
        "draftStatus" => list(any()),
        "exampleCount" => [float()],
        "exampleCountByField" => example_count_by_field(),
        "schemaType" => list(any()),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type dataset_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dataset_version_summary() :: %{
        "createdAt" => [non_neg_integer()],
        "datasetVersion" => String.t() | atom(),
        "exampleCount" => [float()],
        "exampleCountByField" => example_count_by_field()
      }

  """
  @type dataset_version_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      decryption_failure() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type decryption_failure() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_agent_runtime_endpoint_request() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_agent_runtime_endpoint_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_agent_runtime_endpoint_response() :: %{
        "agentRuntimeId" => String.t() | atom(),
        "endpointName" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_agent_runtime_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_agent_runtime_request() :: %{
        optional("agentRuntimeVersion") => String.t() | atom(),
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_agent_runtime_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_agent_runtime_response() :: %{
        "agentRuntimeId" => String.t() | atom(),
        "agentRuntimeVersion" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_agent_runtime_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_api_key_credential_provider_request() :: %{
        required("name") => String.t() | atom()
      }

  """
  @type delete_api_key_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_api_key_credential_provider_response() :: %{}

  """
  @type delete_api_key_credential_provider_response() :: %{}

  @typedoc """

  ## Example:

      delete_browser_profile_request() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_browser_profile_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_browser_profile_response() :: %{
        "lastSavedAt" => non_neg_integer(),
        "lastUpdatedAt" => non_neg_integer(),
        "profileArn" => String.t() | atom(),
        "profileId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_browser_profile_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_browser_request() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_browser_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_browser_response() :: %{
        "browserId" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "status" => list(any())
      }

  """
  @type delete_browser_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_capacity_provider_input() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_capacity_provider_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_capacity_provider_output() :: %{
        "capacityProviderId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_capacity_provider_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_code_interpreter_request() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_code_interpreter_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_code_interpreter_response() :: %{
        "codeInterpreterId" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "status" => list(any())
      }

  """
  @type delete_code_interpreter_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_configuration_bundle_request() :: %{}

  """
  @type delete_configuration_bundle_request() :: %{}

  @typedoc """

  ## Example:

      delete_configuration_bundle_response() :: %{
        "bundleArn" => String.t() | atom(),
        "bundleId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_configuration_bundle_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_consent_portal_request() :: %{
        required("consentPortalIdentifier") => String.t() | atom()
      }

  """
  @type delete_consent_portal_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_consent_portal_response() :: %{}

  """
  @type delete_consent_portal_response() :: %{}

  @typedoc """

  ## Example:

      delete_dataset_examples_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("exampleIds") => list(String.t() | atom())
      }

  """
  @type delete_dataset_examples_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_dataset_examples_response() :: %{
        "datasetArn" => String.t() | atom(),
        "datasetId" => String.t() | atom(),
        "deletedCount" => [float()],
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type delete_dataset_examples_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_dataset_request() :: %{
        optional("datasetVersion") => String.t() | atom()
      }

  """
  @type delete_dataset_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_dataset_response() :: %{
        "datasetArn" => String.t() | atom(),
        "datasetId" => String.t() | atom(),
        "datasetVersion" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type delete_dataset_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_evaluator_request() :: %{}

  """
  @type delete_evaluator_request() :: %{}

  @typedoc """

  ## Example:

      delete_evaluator_response() :: %{
        "evaluatorArn" => String.t() | atom(),
        "evaluatorId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_evaluator_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_gateway_rate_limit_request() :: %{}

  """
  @type delete_gateway_rate_limit_request() :: %{}

  @typedoc """

  ## Example:

      delete_gateway_rate_limit_response() :: %{
        "rateLimitId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_gateway_rate_limit_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_gateway_request() :: %{}

  """
  @type delete_gateway_request() :: %{}

  @typedoc """

  ## Example:

      delete_gateway_response() :: %{
        "gatewayId" => String.t() | atom(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom())
      }

  """
  @type delete_gateway_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_gateway_rule_request() :: %{}

  """
  @type delete_gateway_rule_request() :: %{}

  @typedoc """

  ## Example:

      delete_gateway_rule_response() :: %{
        "ruleId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_gateway_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_gateway_target_request() :: %{}

  """
  @type delete_gateway_target_request() :: %{}

  @typedoc """

  ## Example:

      delete_gateway_target_response() :: %{
        "gatewayArn" => String.t() | atom(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "targetId" => String.t() | atom()
      }

  """
  @type delete_gateway_target_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_harness_endpoint_request() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_harness_endpoint_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_harness_endpoint_response() :: %{
        "endpoint" => harness_endpoint()
      }

  """
  @type delete_harness_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_harness_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("deleteManagedMemory") => [boolean()]
      }

  """
  @type delete_harness_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_harness_response() :: %{
        "harness" => harness()
      }

  """
  @type delete_harness_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_memory_input() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_memory_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_memory_output() :: %{
        "memoryId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_memory_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_memory_strategy_input() :: %{
        "memoryStrategyId" => [String.t() | atom()]
      }

  """
  @type delete_memory_strategy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_oauth2_credential_provider_request() :: %{
        required("name") => String.t() | atom()
      }

  """
  @type delete_oauth2_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_oauth2_credential_provider_response() :: %{}

  """
  @type delete_oauth2_credential_provider_response() :: %{}

  @typedoc """

  ## Example:

      delete_online_evaluation_config_request() :: %{}

  """
  @type delete_online_evaluation_config_request() :: %{}

  @typedoc """

  ## Example:

      delete_online_evaluation_config_response() :: %{
        "onlineEvaluationConfigArn" => String.t() | atom(),
        "onlineEvaluationConfigId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_online_evaluation_config_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_payment_connector_request() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_payment_connector_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_payment_connector_response() :: %{
        "paymentConnectorId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_payment_connector_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_payment_credential_provider_request() :: %{
        required("name") => String.t() | atom()
      }

  """
  @type delete_payment_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_payment_credential_provider_response() :: %{}

  """
  @type delete_payment_credential_provider_response() :: %{}

  @typedoc """

  ## Example:

      delete_payment_manager_request() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_payment_manager_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_payment_manager_response() :: %{
        "paymentManagerId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_payment_manager_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_policy_engine_request() :: %{}

  """
  @type delete_policy_engine_request() :: %{}

  @typedoc """

  ## Example:

      delete_policy_engine_response() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "encryptionKeyArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyInformationProviderConfiguration" => map(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type delete_policy_engine_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_policy_request() :: %{}

  """
  @type delete_policy_request() :: %{}

  @typedoc """

  ## Example:

      delete_policy_response() :: %{
        "createdAt" => non_neg_integer(),
        "definition" => list(),
        "description" => String.t() | atom(),
        "enforcementMode" => list(any()),
        "name" => String.t() | atom(),
        "policyArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyId" => String.t() | atom(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type delete_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_registry_record_request() :: %{}

  """
  @type delete_registry_record_request() :: %{}

  @typedoc """

  ## Example:

      delete_registry_record_response() :: %{}

  """
  @type delete_registry_record_response() :: %{}

  @typedoc """

  ## Example:

      delete_registry_request() :: %{}

  """
  @type delete_registry_request() :: %{}

  @typedoc """

  ## Example:

      delete_registry_response() :: %{
        "status" => list(any())
      }

  """
  @type delete_registry_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_resource_policy_request() :: %{}

  """
  @type delete_resource_policy_request() :: %{}

  @typedoc """

  ## Example:

      delete_resource_policy_response() :: %{}

  """
  @type delete_resource_policy_response() :: %{}

  @typedoc """

  ## Example:

      delete_workload_identity_request() :: %{
        required("name") => String.t() | atom()
      }

  """
  @type delete_workload_identity_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_workload_identity_response() :: %{}

  """
  @type delete_workload_identity_response() :: %{}

  @typedoc """

  ## Example:

      derived_evaluator_config() :: %{
        "baseEvaluatorId" => String.t() | atom(),
        "modelConfig" => list()
      }

  """
  @type derived_evaluator_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      descriptors() :: %{
        "a2a" => a2a_descriptor(),
        "agentSkills" => agent_skills_descriptor(),
        "custom" => custom_descriptor(),
        "mcp" => mcp_descriptor()
      }

  """
  @type descriptors() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_override() :: %{
        "alternateDomains" => list(String.t() | atom()),
        "defaultDomain" => String.t() | atom()
      }

  """
  @type domain_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ebs_volume_configuration() :: %{
        "encrypted" => [boolean()],
        "iops" => integer(),
        "kmsKeyId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "sizeGiB" => integer(),
        "snapshotId" => String.t() | atom(),
        "throughput" => integer(),
        "volumeType" => list(any())
      }

  """
  @type ebs_volume_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ec2_configuration() :: %{
        "launchTemplateSource" => list(),
        "lifecycleConfiguration" => instance_lifecycle_configuration(),
        "rootVolume" => root_volume_configuration(),
        "volumes" => list(list()),
        "vpcConfiguration" => vpc_configuration()
      }

  """
  @type ec2_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      efs_access_point_configuration() :: %{
        "accessPointArn" => String.t() | atom(),
        "mountPath" => String.t() | atom()
      }

  """
  @type efs_access_point_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      efs_configuration() :: %{
        "accessPointArn" => String.t() | atom(),
        "fileSystemArn" => String.t() | atom(),
        "mountPath" => String.t() | atom()
      }

  """
  @type efs_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      encryption_failure() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type encryption_failure() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ephemeral_block_device_mapping() :: %{
        "deviceName" => String.t() | atom(),
        "ebs" => ephemeral_ebs_volume_configuration(),
        "virtualName" => String.t() | atom()
      }

  """
  @type ephemeral_block_device_mapping() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ephemeral_ebs_volume_configuration() :: %{
        "ebsCardIndex" => integer(),
        "encrypted" => [boolean()],
        "iops" => integer(),
        "kmsKeyId" => String.t() | atom(),
        "snapshotId" => String.t() | atom(),
        "throughput" => integer(),
        "volumeInitializationRate" => integer(),
        "volumeSize" => integer(),
        "volumeType" => list(any())
      }

  """
  @type ephemeral_ebs_volume_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      episodic_consolidation_override() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type episodic_consolidation_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      episodic_extraction_override() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type episodic_extraction_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      episodic_memory_strategy_input() :: %{
        "description" => String.t() | atom(),
        "memoryRecordSchema" => memory_record_schema(),
        "name" => String.t() | atom(),
        "namespaceTemplates" => list(String.t() | atom()),
        "namespaces" => list(String.t() | atom()),
        "recordExpirySpecification" => list(),
        "reflectionConfiguration" => episodic_reflection_configuration_input()
      }

  """
  @type episodic_memory_strategy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      episodic_override_configuration_input() :: %{
        "consolidation" => episodic_override_consolidation_configuration_input(),
        "extraction" => episodic_override_extraction_configuration_input(),
        "reflection" => episodic_override_reflection_configuration_input()
      }

  """
  @type episodic_override_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      episodic_override_consolidation_configuration_input() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type episodic_override_consolidation_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      episodic_override_extraction_configuration_input() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type episodic_override_extraction_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      episodic_override_reflection_configuration_input() :: %{
        "appendToPrompt" => String.t() | atom(),
        "memoryRecordSchema" => memory_record_schema(),
        "modelId" => [String.t() | atom()],
        "namespaceTemplates" => list(String.t() | atom()),
        "namespaces" => list(String.t() | atom())
      }

  """
  @type episodic_override_reflection_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      episodic_reflection_configuration() :: %{
        "memoryRecordSchema" => memory_record_schema(),
        "namespaceTemplates" => list(String.t() | atom()),
        "namespaces" => list(String.t() | atom())
      }

  """
  @type episodic_reflection_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      episodic_reflection_configuration_input() :: %{
        "memoryRecordSchema" => memory_record_schema(),
        "namespaceTemplates" => list(String.t() | atom()),
        "namespaces" => list(String.t() | atom())
      }

  """
  @type episodic_reflection_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      episodic_reflection_override() :: %{
        "appendToPrompt" => String.t() | atom(),
        "memoryRecordSchema" => memory_record_schema(),
        "modelId" => [String.t() | atom()],
        "namespaceTemplates" => list(String.t() | atom()),
        "namespaces" => list(String.t() | atom())
      }

  """
  @type episodic_reflection_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      evaluation_dimension() :: %{
        "dimensionInstruction" => String.t() | atom(),
        "dimensionName" => String.t() | atom(),
        "dimensionRatingScale" => list()
      }

  """
  @type evaluation_dimension() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      evaluator_summary() :: %{
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "evaluatorArn" => String.t() | atom(),
        "evaluatorId" => String.t() | atom(),
        "evaluatorName" => String.t() | atom(),
        "evaluatorType" => list(any()),
        "kmsKeyArn" => String.t() | atom(),
        "level" => list(any()),
        "lockedForModification" => [boolean()],
        "provider" => list(any()),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type evaluator_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      example_count_by_field() :: %{
        "actorProfile" => [float()],
        "input" => [float()],
        "turns" => [float()]
      }

  """
  @type example_count_by_field() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      example_count_by_field_condition() :: %{
        "anyOf" => list(list(any())()),
        "max" => [float()],
        "min" => [float()]
      }

  """
  @type example_count_by_field_condition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      example_field_condition() :: %{
        "anyOf" => list(list(any())())
      }

  """
  @type example_field_condition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      fallback() :: %{
        "circuitBreaker" => circuit_breaker_configuration(),
        "firstByteTimeoutMilliseconds" => [integer()],
        "targetFallback" => list(fallback_target()),
        "triggerOn" => fallback_triggers()
      }

  """
  @type fallback() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      fallback_target() :: %{
        "firstByteTimeoutMilliseconds" => [integer()],
        "model" => String.t() | atom(),
        "targetName" => String.t() | atom(),
        "triggerOn" => fallback_triggers()
      }

  """
  @type fallback_target() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      fallback_triggers() :: %{
        "errors" => list(list(any())()),
        "statusCodes" => list(String.t() | atom())
      }

  """
  @type fallback_triggers() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      filter() :: %{
        "key" => [String.t() | atom()],
        "operator" => list(any()),
        "value" => list()
      }

  """
  @type filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      finding() :: %{
        "description" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type finding() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      from_url_synchronization_configuration() :: %{
        "credentialProviderConfigurations" => list(registry_record_credential_provider_configuration()),
        "url" => String.t() | atom()
      }

  """
  @type from_url_synchronization_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      gateway_api_key_credential_provider() :: %{
        "credentialLocation" => list(any()),
        "credentialParameterName" => String.t() | atom(),
        "credentialPrefix" => String.t() | atom(),
        "providerArn" => String.t() | atom()
      }

  """
  @type gateway_api_key_credential_provider() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      gateway_interceptor_configuration() :: %{
        "inputConfiguration" => interceptor_input_configuration(),
        "interceptionPoints" => list(list(any())()),
        "interceptor" => list(),
        "responseInterceptionMode" => list(any()),
        "responseStreamingConfiguration" => response_streaming_configuration()
      }

  """
  @type gateway_interceptor_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      gateway_policy_engine_configuration() :: %{
        "arn" => String.t() | atom(),
        "mode" => list(any())
      }

  """
  @type gateway_policy_engine_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      gateway_rate_limit_detail() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "dimensionKeys" => list(String.t() | atom()),
        "entries" => list(limit_entry()),
        "gatewayIdentifier" => String.t() | atom(),
        "rateLimitId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type gateway_rate_limit_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      gateway_rule_detail() :: %{
        "actions" => list(list()),
        "conditions" => list(list()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "gatewayArn" => String.t() | atom(),
        "priority" => integer(),
        "ruleId" => String.t() | atom(),
        "status" => list(any()),
        "system" => system_managed_block(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type gateway_rule_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      gateway_summary() :: %{
        "authorizerType" => list(any()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "gatewayId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "protocolType" => list(any()),
        "status" => list(any()),
        "updatedAt" => non_neg_integer(),
        "workloadIdentityTemplateArn" => String.t() | atom()
      }

  """
  @type gateway_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      gateway_target() :: %{
        "authorizationData" => list(),
        "certificateConfigurations" => list(list()),
        "createdAt" => non_neg_integer(),
        "credentialProviderConfigurations" => list(credential_provider_configuration()),
        "description" => String.t() | atom(),
        "gatewayArn" => String.t() | atom(),
        "lastSynchronizedAt" => non_neg_integer(),
        "metadataConfiguration" => metadata_configuration(),
        "name" => String.t() | atom(),
        "privateEndpoint" => list(),
        "privateEndpointManagedResources" => list(managed_resource_details()),
        "protocolType" => list(any()),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "targetConfiguration" => list(),
        "targetId" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type gateway_target() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_insight_store_request() :: %{}

  """
  @type get_agent_insight_store_request() :: %{}

  @typedoc """

  ## Example:

      get_agent_insight_store_response() :: %{
        "agentInsightStoreArn" => String.t() | atom(),
        "agentInsightStoreId" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "enablementStatus" => list(any()),
        "encryptionConfiguration" => agent_insight_store_encryption_configuration(),
        "failureReason" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type get_agent_insight_store_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_runtime_endpoint_request() :: %{}

  """
  @type get_agent_runtime_endpoint_request() :: %{}

  @typedoc """

  ## Example:

      get_agent_runtime_endpoint_response() :: %{
        "agentRuntimeArn" => String.t() | atom(),
        "agentRuntimeEndpointArn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "failureReason" => [String.t() | atom()],
        "id" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "liveVersion" => String.t() | atom(),
        "name" => String.t() | atom(),
        "quarantineStatus" => list(any()),
        "status" => list(any()),
        "targetVersion" => String.t() | atom()
      }

  """
  @type get_agent_runtime_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_runtime_request() :: %{
        optional("agentRuntimeVersion") => String.t() | atom()
      }

  """
  @type get_agent_runtime_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_runtime_response() :: %{
        "agentRuntimeArn" => String.t() | atom(),
        "agentRuntimeArtifact" => list(),
        "agentRuntimeId" => String.t() | atom(),
        "agentRuntimeName" => String.t() | atom(),
        "agentRuntimeVersion" => String.t() | atom(),
        "allowedPorts" => list(list()),
        "authorizerConfiguration" => list(),
        "capacityProviderConfiguration" => capacity_provider_configuration(),
        "cpuConfigurations" => list(cpu_configuration()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "environmentVariables" => map(),
        "failureReason" => [String.t() | atom()],
        "filesystemConfigurations" => list(list()),
        "hooksConfiguration" => runtime_hooks_configuration(),
        "lastUpdatedAt" => non_neg_integer(),
        "lifecycleConfiguration" => lifecycle_configuration(),
        "metadataConfiguration" => runtime_metadata_configuration(),
        "networkConfiguration" => network_configuration(),
        "platformVersion" => String.t() | atom(),
        "protocolConfiguration" => protocol_configuration(),
        "quarantineStatus" => list(any()),
        "requestHeaderConfiguration" => list(),
        "resourceConfigurations" => list(resource_configuration()),
        "roleArn" => String.t() | atom(),
        "status" => list(any()),
        "workloadIdentityDetails" => workload_identity_details(),
        "workloadIdentityTemplateArn" => String.t() | atom()
      }

  """
  @type get_agent_runtime_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_api_key_credential_provider_request() :: %{
        required("name") => String.t() | atom()
      }

  """
  @type get_api_key_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_api_key_credential_provider_response() :: %{
        "apiKeySecretArn" => secret(),
        "apiKeySecretJsonKey" => String.t() | atom(),
        "apiKeySecretSource" => list(any()),
        "createdTime" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "lastUpdatedTime" => [non_neg_integer()],
        "name" => String.t() | atom()
      }

  """
  @type get_api_key_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_browser_profile_request() :: %{}

  """
  @type get_browser_profile_request() :: %{}

  @typedoc """

  ## Example:

      get_browser_profile_response() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "lastSavedAt" => non_neg_integer(),
        "lastSavedBrowserId" => String.t() | atom(),
        "lastSavedBrowserSessionId" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "profileArn" => String.t() | atom(),
        "profileId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type get_browser_profile_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_browser_request() :: %{}

  """
  @type get_browser_request() :: %{}

  @typedoc """

  ## Example:

      get_browser_response() :: %{
        "browserArn" => String.t() | atom(),
        "browserId" => String.t() | atom(),
        "browserSigning" => browser_signing_config_output(),
        "certificates" => list(certificate()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "enterprisePolicies" => list(browser_enterprise_policy()),
        "executionRoleArn" => String.t() | atom(),
        "failureReason" => [String.t() | atom()],
        "filesystemConfigurations" => list(list()),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "networkConfiguration" => browser_network_configuration(),
        "recording" => recording_config(),
        "status" => list(any())
      }

  """
  @type get_browser_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_capacity_provider_input() :: %{}

  """
  @type get_capacity_provider_input() :: %{}

  @typedoc """

  ## Example:

      get_capacity_provider_output() :: %{
        "capacityProviderArn" => String.t() | atom(),
        "capacityProviderId" => String.t() | atom(),
        "computeConfiguration" => list(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "permissionsConfiguration" => permissions_configuration(),
        "status" => list(any()),
        "statusCode" => list(any()),
        "statusReason" => [String.t() | atom()]
      }

  """
  @type get_capacity_provider_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_code_interpreter_request() :: %{}

  """
  @type get_code_interpreter_request() :: %{}

  @typedoc """

  ## Example:

      get_code_interpreter_response() :: %{
        "certificates" => list(certificate()),
        "codeInterpreterArn" => String.t() | atom(),
        "codeInterpreterId" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "executionRoleArn" => String.t() | atom(),
        "failureReason" => [String.t() | atom()],
        "filesystemConfigurations" => list(list()),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "networkConfiguration" => code_interpreter_network_configuration(),
        "status" => list(any())
      }

  """
  @type get_code_interpreter_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_configuration_bundle_request() :: %{
        optional("branchName") => String.t() | atom()
      }

  """
  @type get_configuration_bundle_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_configuration_bundle_response() :: %{
        "bundleArn" => String.t() | atom(),
        "bundleId" => String.t() | atom(),
        "bundleName" => String.t() | atom(),
        "components" => map(),
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "kmsKeyArn" => String.t() | atom(),
        "lineageMetadata" => version_lineage_metadata(),
        "updatedAt" => [non_neg_integer()],
        "versionId" => String.t() | atom()
      }

  """
  @type get_configuration_bundle_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_configuration_bundle_version_request() :: %{}

  """
  @type get_configuration_bundle_version_request() :: %{}

  @typedoc """

  ## Example:

      get_configuration_bundle_version_response() :: %{
        "bundleArn" => String.t() | atom(),
        "bundleId" => String.t() | atom(),
        "bundleName" => String.t() | atom(),
        "components" => map(),
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "kmsKeyArn" => String.t() | atom(),
        "lineageMetadata" => version_lineage_metadata(),
        "versionCreatedAt" => [non_neg_integer()],
        "versionId" => String.t() | atom()
      }

  """
  @type get_configuration_bundle_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_consent_portal_request() :: %{
        required("consentPortalIdentifier") => String.t() | atom()
      }

  """
  @type get_consent_portal_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_consent_portal_response() :: %{
        "consentPortalArn" => String.t() | atom(),
        "consentPortalId" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "executionRoleArn" => String.t() | atom(),
        "idpConfig" => consent_portal_idp_config(),
        "name" => String.t() | atom(),
        "portalUrl" => String.t() | atom(),
        "sources" => list(consent_portal_source()),
        "status" => list(any()),
        "statusReason" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type get_consent_portal_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_dataset_request() :: %{
        optional("datasetVersion") => String.t() | atom()
      }

  """
  @type get_dataset_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_dataset_response() :: %{
        "createdAt" => [non_neg_integer()],
        "datasetArn" => String.t() | atom(),
        "datasetId" => String.t() | atom(),
        "datasetName" => String.t() | atom(),
        "datasetVersion" => String.t() | atom(),
        "description" => [String.t() | atom()],
        "downloadUrl" => String.t() | atom(),
        "downloadUrlExpiresAt" => [non_neg_integer()],
        "draftStatus" => list(any()),
        "exampleCount" => [float()],
        "exampleCountByField" => example_count_by_field(),
        "failureReason" => [String.t() | atom()],
        "kmsKeyArn" => String.t() | atom(),
        "schemaType" => list(any()),
        "status" => list(any()),
        "tags" => map(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type get_dataset_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_evaluator_request() :: %{
        optional("includedData") => list(any())
      }

  """
  @type get_evaluator_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_evaluator_response() :: %{
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "evaluatorArn" => String.t() | atom(),
        "evaluatorConfig" => list(),
        "evaluatorId" => String.t() | atom(),
        "evaluatorName" => String.t() | atom(),
        "evaluatorType" => list(any()),
        "kmsKeyArn" => String.t() | atom(),
        "level" => list(any()),
        "lockedForModification" => [boolean()],
        "provider" => list(any()),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type get_evaluator_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_gateway_rate_limit_request() :: %{}

  """
  @type get_gateway_rate_limit_request() :: %{}

  @typedoc """

  ## Example:

      get_gateway_rate_limit_response() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "dimensionKeys" => list(String.t() | atom()),
        "entries" => list(limit_entry()),
        "gatewayIdentifier" => String.t() | atom(),
        "rateLimitId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_gateway_rate_limit_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_gateway_request() :: %{}

  """
  @type get_gateway_request() :: %{}

  @typedoc """

  ## Example:

      get_gateway_response() :: %{
        "authorizerConfiguration" => list(),
        "authorizerType" => list(any()),
        "createdAt" => non_neg_integer(),
        "customTransformConfiguration" => custom_transform_configuration(),
        "description" => String.t() | atom(),
        "domainOverride" => domain_override(),
        "exceptionLevel" => list(any()),
        "gatewayArn" => String.t() | atom(),
        "gatewayId" => String.t() | atom(),
        "gatewayUrl" => String.t() | atom(),
        "interceptorConfigurations" => list(gateway_interceptor_configuration()),
        "kmsKeyArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineConfiguration" => gateway_policy_engine_configuration(),
        "protocolConfiguration" => list(),
        "protocolType" => list(any()),
        "roleArn" => String.t() | atom(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer(),
        "wafConfiguration" => waf_configuration(),
        "webAclArn" => String.t() | atom(),
        "workloadIdentityDetails" => workload_identity_details(),
        "workloadIdentityTemplateArn" => String.t() | atom()
      }

  """
  @type get_gateway_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_gateway_rule_request() :: %{}

  """
  @type get_gateway_rule_request() :: %{}

  @typedoc """

  ## Example:

      get_gateway_rule_response() :: %{
        "actions" => list(list()),
        "conditions" => list(list()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "gatewayArn" => String.t() | atom(),
        "priority" => integer(),
        "ruleId" => String.t() | atom(),
        "status" => list(any()),
        "system" => system_managed_block(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_gateway_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_gateway_target_request() :: %{}

  """
  @type get_gateway_target_request() :: %{}

  @typedoc """

  ## Example:

      get_gateway_target_response() :: %{
        "authorizationData" => list(),
        "certificateConfigurations" => list(list()),
        "createdAt" => non_neg_integer(),
        "credentialProviderConfigurations" => list(credential_provider_configuration()),
        "description" => String.t() | atom(),
        "gatewayArn" => String.t() | atom(),
        "lastSynchronizedAt" => non_neg_integer(),
        "metadataConfiguration" => metadata_configuration(),
        "name" => String.t() | atom(),
        "privateEndpoint" => list(),
        "privateEndpointManagedResources" => list(managed_resource_details()),
        "protocolType" => list(any()),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "targetConfiguration" => list(),
        "targetId" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_gateway_target_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_harness_endpoint_request() :: %{}

  """
  @type get_harness_endpoint_request() :: %{}

  @typedoc """

  ## Example:

      get_harness_endpoint_response() :: %{
        "endpoint" => harness_endpoint()
      }

  """
  @type get_harness_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_harness_request() :: %{
        optional("harnessVersion") => String.t() | atom()
      }

  """
  @type get_harness_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_harness_response() :: %{
        "harness" => harness()
      }

  """
  @type get_harness_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_memory_input() :: %{
        optional("view") => list(any())
      }

  """
  @type get_memory_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_memory_output() :: %{
        "memory" => memory()
      }

  """
  @type get_memory_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_oauth2_credential_provider_request() :: %{
        required("name") => String.t() | atom()
      }

  """
  @type get_oauth2_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_oauth2_credential_provider_response() :: %{
        "callbackUrl" => [String.t() | atom()],
        "clientSecretArn" => secret(),
        "clientSecretJsonKey" => String.t() | atom(),
        "clientSecretSource" => list(any()),
        "createdTime" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "credentialProviderVendor" => list(any()),
        "failureReason" => [String.t() | atom()],
        "lastUpdatedTime" => [non_neg_integer()],
        "name" => String.t() | atom(),
        "oauth2ProviderConfigOutput" => list(),
        "status" => list(any())
      }

  """
  @type get_oauth2_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_online_evaluation_config_request() :: %{}

  """
  @type get_online_evaluation_config_request() :: %{}

  @typedoc """

  ## Example:

      get_online_evaluation_config_response() :: %{
        "clusteringConfig" => clustering_config(),
        "createdAt" => [non_neg_integer()],
        "dataSourceConfig" => list(),
        "description" => String.t() | atom(),
        "evaluationExecutionRoleArn" => String.t() | atom(),
        "evaluators" => list(list()),
        "executionStatus" => list(any()),
        "failureReason" => [String.t() | atom()],
        "insights" => list(insight()),
        "onlineEvaluationConfigArn" => String.t() | atom(),
        "onlineEvaluationConfigId" => String.t() | atom(),
        "onlineEvaluationConfigName" => String.t() | atom(),
        "outputConfig" => output_config(),
        "rule" => rule(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type get_online_evaluation_config_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_payment_connector_request() :: %{}

  """
  @type get_payment_connector_request() :: %{}

  @typedoc """

  ## Example:

      get_payment_connector_response() :: %{
        "authorizationUrl" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "credentialProviderConfigurations" => list(list()),
        "credentialsUpdatedAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "paymentConnectorId" => String.t() | atom(),
        "provisionMode" => list(any()),
        "status" => list(any()),
        "type" => list(any())
      }

  """
  @type get_payment_connector_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_payment_credential_provider_request() :: %{
        required("name") => String.t() | atom()
      }

  """
  @type get_payment_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_payment_credential_provider_response() :: %{
        "createdTime" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "credentialProviderVendor" => list(any()),
        "lastUpdatedTime" => [non_neg_integer()],
        "name" => String.t() | atom(),
        "providerConfigurationOutput" => list(),
        "tags" => map()
      }

  """
  @type get_payment_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_payment_manager_request() :: %{}

  """
  @type get_payment_manager_request() :: %{}

  @typedoc """

  ## Example:

      get_payment_manager_response() :: %{
        "authorizerConfiguration" => list(),
        "authorizerType" => list(any()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "kmsKeyArn" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "paymentManagerArn" => String.t() | atom(),
        "paymentManagerId" => String.t() | atom(),
        "roleArn" => String.t() | atom(),
        "status" => list(any()),
        "tags" => map(),
        "workloadIdentityDetails" => workload_identity_details()
      }

  """
  @type get_payment_manager_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_policy_engine_request() :: %{}

  """
  @type get_policy_engine_request() :: %{}

  @typedoc """

  ## Example:

      get_policy_engine_response() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "encryptionKeyArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyInformationProviderConfiguration" => map(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_policy_engine_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_policy_engine_summary_request() :: %{}

  """
  @type get_policy_engine_summary_request() :: %{}

  @typedoc """

  ## Example:

      get_policy_engine_summary_response() :: %{
        "createdAt" => non_neg_integer(),
        "encryptionKeyArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_policy_engine_summary_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_policy_generation_request() :: %{}

  """
  @type get_policy_generation_request() :: %{}

  @typedoc """

  ## Example:

      get_policy_generation_response() :: %{
        "createdAt" => non_neg_integer(),
        "findings" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyGenerationArn" => String.t() | atom(),
        "policyGenerationId" => String.t() | atom(),
        "resource" => list(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_policy_generation_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_policy_generation_summary_request() :: %{}

  """
  @type get_policy_generation_summary_request() :: %{}

  @typedoc """

  ## Example:

      get_policy_generation_summary_response() :: %{
        "createdAt" => non_neg_integer(),
        "findings" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyGenerationArn" => String.t() | atom(),
        "policyGenerationId" => String.t() | atom(),
        "resource" => list(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_policy_generation_summary_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_policy_request() :: %{}

  """
  @type get_policy_request() :: %{}

  @typedoc """

  ## Example:

      get_policy_response() :: %{
        "createdAt" => non_neg_integer(),
        "definition" => list(),
        "description" => String.t() | atom(),
        "enforcementMode" => list(any()),
        "name" => String.t() | atom(),
        "policyArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyId" => String.t() | atom(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_policy_summary_request() :: %{}

  """
  @type get_policy_summary_request() :: %{}

  @typedoc """

  ## Example:

      get_policy_summary_response() :: %{
        "createdAt" => non_neg_integer(),
        "enforcementMode" => list(any()),
        "name" => String.t() | atom(),
        "policyArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_policy_summary_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_registry_record_request() :: %{}

  """
  @type get_registry_record_request() :: %{}

  @typedoc """

  ## Example:

      get_registry_record_response() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "descriptorType" => list(any()),
        "descriptors" => descriptors(),
        "name" => String.t() | atom(),
        "recordArn" => String.t() | atom(),
        "recordId" => String.t() | atom(),
        "recordVersion" => String.t() | atom(),
        "registryArn" => String.t() | atom(),
        "status" => list(any()),
        "statusReason" => [String.t() | atom()],
        "synchronizationConfiguration" => synchronization_configuration(),
        "synchronizationType" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_registry_record_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_registry_request() :: %{}

  """
  @type get_registry_request() :: %{}

  @typedoc """

  ## Example:

      get_registry_response() :: %{
        "approvalConfiguration" => approval_configuration(),
        "authorizerConfiguration" => list(),
        "authorizerType" => list(any()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "name" => String.t() | atom(),
        "registryArn" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "status" => list(any()),
        "statusReason" => [String.t() | atom()],
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_registry_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resource_policy_request() :: %{}

  """
  @type get_resource_policy_request() :: %{}

  @typedoc """

  ## Example:

      get_resource_policy_response() :: %{
        "policy" => String.t() | atom()
      }

  """
  @type get_resource_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_token_vault_request() :: %{
        optional("tokenVaultId") => String.t() | atom()
      }

  """
  @type get_token_vault_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_token_vault_response() :: %{
        "kmsConfiguration" => kms_configuration(),
        "lastModifiedDate" => [non_neg_integer()],
        "tokenVaultId" => String.t() | atom()
      }

  """
  @type get_token_vault_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_workload_identity_request() :: %{
        required("name") => String.t() | atom()
      }

  """
  @type get_workload_identity_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_workload_identity_response() :: %{
        "allowedResourceOauth2ReturnUrls" => list(String.t() | atom()),
        "createdTime" => [non_neg_integer()],
        "lastUpdatedTime" => [non_neg_integer()],
        "name" => String.t() | atom(),
        "workloadIdentityArn" => String.t() | atom()
      }

  """
  @type get_workload_identity_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      github_oauth2_provider_config_input() :: %{
        "clientId" => String.t() | atom(),
        "clientSecret" => String.t() | atom(),
        "clientSecretConfig" => secret_reference(),
        "clientSecretSource" => list(any())
      }

  """
  @type github_oauth2_provider_config_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      github_oauth2_provider_config_output() :: %{
        "clientId" => String.t() | atom(),
        "oauthDiscovery" => list()
      }

  """
  @type github_oauth2_provider_config_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      google_oauth2_provider_config_input() :: %{
        "clientId" => String.t() | atom(),
        "clientSecret" => String.t() | atom(),
        "clientSecretConfig" => secret_reference(),
        "clientSecretSource" => list(any())
      }

  """
  @type google_oauth2_provider_config_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      google_oauth2_provider_config_output() :: %{
        "clientId" => String.t() | atom(),
        "oauthDiscovery" => list()
      }

  """
  @type google_oauth2_provider_config_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness() :: %{
        "allowedTools" => list(String.t() | atom()),
        "arn" => String.t() | atom(),
        "authorizerConfiguration" => list(),
        "createdAt" => non_neg_integer(),
        "environment" => list(),
        "environmentArtifact" => list(),
        "environmentVariables" => map(),
        "executionRoleArn" => String.t() | atom(),
        "failureReason" => [String.t() | atom()],
        "harnessId" => String.t() | atom(),
        "harnessName" => String.t() | atom(),
        "harnessVersion" => String.t() | atom(),
        "hooks" => list(list()),
        "maxIterations" => [integer()],
        "maxTokens" => [integer()],
        "memory" => list(),
        "model" => list(),
        "skills" => list(list()),
        "status" => list(any()),
        "systemPrompt" => list(list()),
        "timeoutSeconds" => [integer()],
        "tools" => list(harness_tool()),
        "truncation" => harness_truncation_configuration(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type harness() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_after_invocation_hook() :: %{
        "name" => String.t() | atom(),
        "target" => list()
      }

  """
  @type harness_after_invocation_hook() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_after_tool_call_hook() :: %{
        "name" => String.t() | atom(),
        "target" => list()
      }

  """
  @type harness_after_tool_call_hook() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_agent_core_browser_config() :: %{
        "browserArn" => String.t() | atom()
      }

  """
  @type harness_agent_core_browser_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_agent_core_code_interpreter_config() :: %{
        "codeInterpreterArn" => String.t() | atom()
      }

  """
  @type harness_agent_core_code_interpreter_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_agent_core_gateway_config() :: %{
        "gatewayArn" => String.t() | atom(),
        "outboundAuth" => list()
      }

  """
  @type harness_agent_core_gateway_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_agent_core_memory_configuration() :: %{
        "actorId" => [String.t() | atom()],
        "arn" => String.t() | atom(),
        "messagesCount" => [integer()],
        "retrievalConfig" => map()
      }

  """
  @type harness_agent_core_memory_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_agent_core_memory_retrieval_config() :: %{
        "relevanceScore" => [float()],
        "strategyId" => [String.t() | atom()],
        "topK" => [integer()]
      }

  """
  @type harness_agent_core_memory_retrieval_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_agent_core_runtime_environment() :: %{
        "agentRuntimeArn" => String.t() | atom(),
        "agentRuntimeId" => [String.t() | atom()],
        "agentRuntimeName" => [String.t() | atom()],
        "filesystemConfigurations" => list(list()),
        "lifecycleConfiguration" => lifecycle_configuration(),
        "networkConfiguration" => network_configuration()
      }

  """
  @type harness_agent_core_runtime_environment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_agent_core_runtime_environment_request() :: %{
        "filesystemConfigurations" => list(list()),
        "lifecycleConfiguration" => lifecycle_configuration(),
        "networkConfiguration" => network_configuration()
      }

  """
  @type harness_agent_core_runtime_environment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_bedrock_model_config() :: %{
        "additionalParams" => [any()],
        "apiFormat" => list(any()),
        "maxTokens" => integer(),
        "modelId" => String.t() | atom(),
        "temperature" => float(),
        "topP" => float()
      }

  """
  @type harness_bedrock_model_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_before_invocation_hook() :: %{
        "name" => String.t() | atom(),
        "target" => list()
      }

  """
  @type harness_before_invocation_hook() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_before_tool_call_hook() :: %{
        "name" => String.t() | atom(),
        "target" => list()
      }

  """
  @type harness_before_tool_call_hook() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_disabled_memory_configuration() :: %{}

  """
  @type harness_disabled_memory_configuration() :: %{}

  @typedoc """

  ## Example:

      harness_endpoint() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "endpointName" => String.t() | atom(),
        "failureReason" => [String.t() | atom()],
        "harnessId" => String.t() | atom(),
        "harnessName" => String.t() | atom(),
        "liveVersion" => String.t() | atom(),
        "status" => list(any()),
        "targetVersion" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type harness_endpoint() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_gemini_model_config() :: %{
        "additionalParams" => [any()],
        "apiKeyArn" => String.t() | atom(),
        "maxTokens" => integer(),
        "modelId" => String.t() | atom(),
        "temperature" => float(),
        "topK" => integer(),
        "topP" => float()
      }

  """
  @type harness_gemini_model_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_hook_event_bridge_target() :: %{
        "arn" => String.t() | atom()
      }

  """
  @type harness_hook_event_bridge_target() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_hook_lambda_target() :: %{
        "arn" => String.t() | atom(),
        "failureMode" => list(any()),
        "timeoutSeconds" => [integer()]
      }

  """
  @type harness_hook_lambda_target() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_hook_sns_target() :: %{
        "arn" => String.t() | atom()
      }

  """
  @type harness_hook_sns_target() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_inline_function_config() :: %{
        "description" => String.t() | atom(),
        "inputSchema" => any()
      }

  """
  @type harness_inline_function_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_lite_llm_model_config() :: %{
        "additionalParams" => [any()],
        "apiBase" => String.t() | atom(),
        "apiKeyArn" => String.t() | atom(),
        "maxTokens" => integer(),
        "modelId" => String.t() | atom(),
        "temperature" => float(),
        "topP" => float()
      }

  """
  @type harness_lite_llm_model_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_managed_memory_configuration() :: %{
        "arn" => String.t() | atom(),
        "encryptionKeyArn" => String.t() | atom(),
        "eventExpiryDuration" => [integer()],
        "strategies" => list(list(any())())
      }

  """
  @type harness_managed_memory_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_open_ai_model_config() :: %{
        "additionalParams" => [any()],
        "apiBase" => String.t() | atom(),
        "apiFormat" => list(any()),
        "apiKeyArn" => String.t() | atom(),
        "maxTokens" => integer(),
        "modelId" => String.t() | atom(),
        "temperature" => float(),
        "topP" => float()
      }

  """
  @type harness_open_ai_model_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_remote_mcp_config() :: %{
        "headers" => map(),
        "outboundAuth" => list(),
        "url" => String.t() | atom()
      }

  """
  @type harness_remote_mcp_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_skill_aws_skills_source() :: %{
        "paths" => list(String.t() | atom())
      }

  """
  @type harness_skill_aws_skills_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_skill_git_auth() :: %{
        "credentialArn" => String.t() | atom(),
        "username" => [String.t() | atom()]
      }

  """
  @type harness_skill_git_auth() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_skill_git_source() :: %{
        "auth" => harness_skill_git_auth(),
        "path" => [String.t() | atom()],
        "url" => String.t() | atom()
      }

  """
  @type harness_skill_git_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_skill_s3_source() :: %{
        "uri" => String.t() | atom()
      }

  """
  @type harness_skill_s3_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_sliding_window_configuration() :: %{
        "messagesCount" => [integer()]
      }

  """
  @type harness_sliding_window_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_summarization_configuration() :: %{
        "preserveRecentMessages" => [integer()],
        "summarizationSystemPrompt" => [String.t() | atom()],
        "summaryRatio" => [float()]
      }

  """
  @type harness_summarization_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "harnessId" => String.t() | atom(),
        "harnessName" => String.t() | atom(),
        "harnessVersion" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type harness_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_tool() :: %{
        "config" => list(),
        "name" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type harness_tool() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_truncation_configuration() :: %{
        "config" => list(),
        "strategy" => list(any())
      }

  """
  @type harness_truncation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      harness_version_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "failureReason" => [String.t() | atom()],
        "harnessId" => String.t() | atom(),
        "harnessName" => String.t() | atom(),
        "harnessVersion" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type harness_version_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      hosting_environment() :: %{
        "arn" => String.t() | atom()
      }

  """
  @type hosting_environment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      http_api_schema_configuration() :: %{
        "source" => list()
      }

  """
  @type http_api_schema_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      http_connector_source() :: %{
        "connectorId" => String.t() | atom()
      }

  """
  @type http_connector_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      http_connector_target_configuration() :: %{
        "parameters" => map(),
        "source" => http_connector_source()
      }

  """
  @type http_connector_target_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      http_post_lifecycle_hook_action() :: %{
        "path" => String.t() | atom(),
        "port" => integer()
      }

  """
  @type http_post_lifecycle_hook_action() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iam_credential_provider() :: %{
        "region" => [String.t() | atom()],
        "service" => [String.t() | atom()]
      }

  """
  @type iam_credential_provider() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iam_principal() :: %{
        "arn" => String.t() | atom(),
        "operator" => list(any())
      }

  """
  @type iam_principal() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      included_oauth2_provider_config_input() :: %{
        "authorizationEndpoint" => String.t() | atom(),
        "clientId" => String.t() | atom(),
        "clientSecret" => String.t() | atom(),
        "clientSecretConfig" => secret_reference(),
        "clientSecretSource" => list(any()),
        "issuer" => String.t() | atom(),
        "tokenEndpoint" => String.t() | atom()
      }

  """
  @type included_oauth2_provider_config_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      included_oauth2_provider_config_output() :: %{
        "clientId" => String.t() | atom(),
        "oauthDiscovery" => list()
      }

  """
  @type included_oauth2_provider_config_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      indexed_key() :: %{
        "key" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type indexed_key() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      inference_configuration() :: %{
        "maxTokens" => [integer()],
        "stopSequences" => list(String.t() | atom()),
        "temperature" => [float()],
        "topP" => [float()]
      }

  """
  @type inference_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      inference_connector_source() :: %{
        "connectorId" => String.t() | atom()
      }

  """
  @type inference_connector_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      inference_connector_target_configuration() :: %{
        "source" => inference_connector_source()
      }

  """
  @type inference_connector_target_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      inference_operation_configuration() :: %{
        "models" => list(model_entry()),
        "path" => String.t() | atom(),
        "providerPath" => String.t() | atom()
      }

  """
  @type inference_operation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      inference_provider_target_configuration() :: %{
        "endpoint" => String.t() | atom(),
        "modelMapping" => model_mapping(),
        "operations" => list(inference_operation_configuration())
      }

  """
  @type inference_provider_target_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      inline_examples_source() :: %{
        "examples" => list(any())
      }

  """
  @type inline_examples_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      insight() :: %{
        "insightId" => String.t() | atom()
      }

  """
  @type insight() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      instance_lifecycle_configuration() :: %{
        "idleInstanceTimeout" => [integer()],
        "maxLifetime" => [integer()]
      }

  """
  @type instance_lifecycle_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      instance_requirements() :: %{
        "allowedInstanceTypes" => list(String.t() | atom())
      }

  """
  @type instance_requirements() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      interceptor_input_configuration() :: %{
        "passRequestHeaders" => [boolean()],
        "payloadFilter" => interceptor_payload_filter()
      }

  """
  @type interceptor_input_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      interceptor_payload_filter() :: %{
        "exclude" => list(list())
      }

  """
  @type interceptor_payload_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      invocation_configuration() :: %{
        "payloadDeliveryBucketName" => [String.t() | atom()],
        "topicArn" => String.t() | atom()
      }

  """
  @type invocation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      invocation_configuration_input() :: %{
        "payloadDeliveryBucketName" => [String.t() | atom()],
        "topicArn" => String.t() | atom()
      }

  """
  @type invocation_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      kinesis_resource() :: %{
        "contentConfigurations" => list(content_configuration()),
        "dataStreamArn" => String.t() | atom()
      }

  """
  @type kinesis_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      kms_configuration() :: %{
        "keyType" => list(any()),
        "kmsKeyArn" => String.t() | atom()
      }

  """
  @type kms_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      kms_key_source_type() :: %{
        "kmsKeyArn" => String.t() | atom()
      }

  """
  @type kms_key_source_type() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      lambda_evaluator_config() :: %{
        "lambdaArn" => String.t() | atom(),
        "lambdaTimeoutInSeconds" => [integer()]
      }

  """
  @type lambda_evaluator_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      lambda_interceptor_configuration() :: %{
        "arn" => String.t() | atom()
      }

  """
  @type lambda_interceptor_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      lambda_transform_configuration() :: %{
        "arn" => String.t() | atom()
      }

  """
  @type lambda_transform_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      launch_parameters() :: %{
        "capacityReservationSpecification" => capacity_reservation_specification(),
        "cpuOptions" => cpu_options(),
        "ephemeralVolumes" => list(ephemeral_block_device_mapping()),
        "instanceProfileArn" => String.t() | atom(),
        "instanceRequirements" => instance_requirements(),
        "licenseSpecifications" => list(license_specification()),
        "monitoring" => list(any()),
        "operatingSystem" => list(any()),
        "propagatedTags" => map(),
        "sshKeyName" => String.t() | atom()
      }

  """
  @type launch_parameters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      license_specification() :: %{
        "licenseConfigurationArn" => String.t() | atom()
      }

  """
  @type license_specification() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      lifecycle_configuration() :: %{
        "idleRuntimeSessionTimeout" => [integer()],
        "maxLifetime" => [integer()]
      }

  """
  @type lifecycle_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      lifecycle_hook() :: %{
        "action" => list()
      }

  """
  @type lifecycle_hook() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      limit_entry() :: %{
        "connections" => list(rate_config()),
        "dimensions" => map(),
        "requests" => list(rate_config()),
        "tokens" => list(rate_config())
      }

  """
  @type limit_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      linkedin_oauth2_provider_config_input() :: %{
        "clientId" => String.t() | atom(),
        "clientSecret" => String.t() | atom(),
        "clientSecretConfig" => secret_reference(),
        "clientSecretSource" => list(any())
      }

  """
  @type linkedin_oauth2_provider_config_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      linkedin_oauth2_provider_config_output() :: %{
        "clientId" => String.t() | atom(),
        "oauthDiscovery" => list()
      }

  """
  @type linkedin_oauth2_provider_config_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      linux_operating_system_configuration() :: %{
        "privilegeMode" => list(any())
      }

  """
  @type linux_operating_system_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_insight_stores_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_agent_insight_stores_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_insight_stores_response() :: %{
        "agentInsightStores" => list(agent_insight_store_summary()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_agent_insight_stores_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_runtime_endpoints_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_agent_runtime_endpoints_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_runtime_endpoints_response() :: %{
        "nextToken" => String.t() | atom(),
        "runtimeEndpoints" => list(agent_runtime_endpoint())
      }

  """
  @type list_agent_runtime_endpoints_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_runtime_versions_by_capacity_provider_input() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_agent_runtime_versions_by_capacity_provider_input() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      list_agent_runtime_versions_by_capacity_provider_output() :: %{
        "agentRuntimes" => list(agent_runtime_version_summary()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_agent_runtime_versions_by_capacity_provider_output() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      list_agent_runtime_versions_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_agent_runtime_versions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_runtime_versions_response() :: %{
        "agentRuntimes" => list(agent_runtime()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_agent_runtime_versions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_runtimes_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_agent_runtimes_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_runtimes_response() :: %{
        "agentRuntimes" => list(agent_runtime()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_agent_runtimes_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_api_key_credential_providers_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_api_key_credential_providers_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_api_key_credential_providers_response() :: %{
        "credentialProviders" => list(api_key_credential_provider_item()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_api_key_credential_providers_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_browser_profiles_request() :: %{
        optional("maxResults") => integer(),
        optional("name") => String.t() | atom(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_browser_profiles_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_browser_profiles_response() :: %{
        "nextToken" => String.t() | atom(),
        "profileSummaries" => list(browser_profile_summary())
      }

  """
  @type list_browser_profiles_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_browsers_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("type") => list(any())
      }

  """
  @type list_browsers_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_browsers_response() :: %{
        "browserSummaries" => list(browser_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_browsers_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_capacity_providers_input() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_capacity_providers_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_capacity_providers_output() :: %{
        "capacityProviders" => list(capacity_provider_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_capacity_providers_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_code_interpreters_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("type") => list(any())
      }

  """
  @type list_code_interpreters_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_code_interpreters_response() :: %{
        "codeInterpreterSummaries" => list(code_interpreter_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_code_interpreters_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_configuration_bundle_versions_request() :: %{
        optional("filter") => version_filter(),
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_configuration_bundle_versions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_configuration_bundle_versions_response() :: %{
        "nextToken" => [String.t() | atom()],
        "versions" => list(configuration_bundle_version_summary())
      }

  """
  @type list_configuration_bundle_versions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_configuration_bundles_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_configuration_bundles_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_configuration_bundles_response() :: %{
        "bundles" => list(configuration_bundle_summary()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_configuration_bundles_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_consent_portals_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_consent_portals_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_consent_portals_response() :: %{
        "consentPortals" => list(consent_portal_summary()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_consent_portals_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_dataset_examples_filter() :: %{
        "exampleFields" => list(example_field_condition()),
        "generationIds" => list(String.t() | atom())
      }

  """
  @type list_dataset_examples_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_dataset_examples_request() :: %{
        optional("datasetVersion") => String.t() | atom(),
        optional("filter") => list_dataset_examples_filter(),
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_dataset_examples_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_dataset_examples_response() :: %{
        "datasetArn" => String.t() | atom(),
        "datasetId" => String.t() | atom(),
        "datasetVersion" => String.t() | atom(),
        "examples" => list(any()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_dataset_examples_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_dataset_versions_filter() :: %{
        "exampleCountByField" => list(example_count_by_field_condition())
      }

  """
  @type list_dataset_versions_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_dataset_versions_request() :: %{
        optional("filter") => list_dataset_versions_filter(),
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_dataset_versions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_dataset_versions_response() :: %{
        "nextToken" => [String.t() | atom()],
        "versions" => list(dataset_version_summary())
      }

  """
  @type list_dataset_versions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_datasets_filter() :: %{
        "exampleCountByField" => list(example_count_by_field_condition())
      }

  """
  @type list_datasets_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_datasets_request() :: %{
        optional("filter") => list_datasets_filter(),
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_datasets_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_datasets_response() :: %{
        "datasets" => list(dataset_summary()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_datasets_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_evaluators_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_evaluators_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_evaluators_response() :: %{
        "evaluators" => list(evaluator_summary()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_evaluators_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_gateway_rate_limits_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_gateway_rate_limits_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_gateway_rate_limits_response() :: %{
        "nextToken" => String.t() | atom(),
        "rateLimits" => list(gateway_rate_limit_detail())
      }

  """
  @type list_gateway_rate_limits_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_gateway_rules_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_gateway_rules_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_gateway_rules_response() :: %{
        "gatewayRules" => list(gateway_rule_detail()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_gateway_rules_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_gateway_targets_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_gateway_targets_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_gateway_targets_response() :: %{
        "items" => list(target_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_gateway_targets_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_gateways_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_gateways_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_gateways_response() :: %{
        "items" => list(gateway_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_gateways_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_harness_endpoints_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_harness_endpoints_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_harness_endpoints_response() :: %{
        "endpoints" => list(harness_endpoint()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_harness_endpoints_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_harness_versions_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_harness_versions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_harness_versions_response() :: %{
        "harnessVersions" => list(harness_version_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_harness_versions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_harnesses_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_harnesses_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_harnesses_response() :: %{
        "harnesses" => list(harness_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_harnesses_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_memories_input() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_memories_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_memories_output() :: %{
        "memories" => list(memory_summary()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_memories_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_oauth2_credential_providers_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_oauth2_credential_providers_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_oauth2_credential_providers_response() :: %{
        "credentialProviders" => list(oauth2_credential_provider_item()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_oauth2_credential_providers_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_online_evaluation_configs_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_online_evaluation_configs_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_online_evaluation_configs_response() :: %{
        "nextToken" => [String.t() | atom()],
        "onlineEvaluationConfigs" => list(online_evaluation_config_summary())
      }

  """
  @type list_online_evaluation_configs_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_payment_connectors_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_payment_connectors_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_payment_connectors_response() :: %{
        "nextToken" => String.t() | atom(),
        "paymentConnectors" => list(payment_connector_summary())
      }

  """
  @type list_payment_connectors_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_payment_credential_providers_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_payment_credential_providers_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_payment_credential_providers_response() :: %{
        "credentialProviders" => list(payment_credential_provider_item()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_payment_credential_providers_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_payment_managers_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_payment_managers_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_payment_managers_response() :: %{
        "nextToken" => String.t() | atom(),
        "paymentManagers" => list(payment_manager_summary())
      }

  """
  @type list_payment_managers_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policies_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("targetResourceScope") => String.t() | atom()
      }

  """
  @type list_policies_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policies_response() :: %{
        "nextToken" => String.t() | atom(),
        "policies" => list(policy())
      }

  """
  @type list_policies_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_engine_summaries_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_policy_engine_summaries_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_engine_summaries_response() :: %{
        "nextToken" => String.t() | atom(),
        "policyEngines" => list(policy_engine_summary())
      }

  """
  @type list_policy_engine_summaries_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_engines_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_policy_engines_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_engines_response() :: %{
        "nextToken" => String.t() | atom(),
        "policyEngines" => list(policy_engine())
      }

  """
  @type list_policy_engines_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_generation_assets_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_policy_generation_assets_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_generation_assets_response() :: %{
        "nextToken" => String.t() | atom(),
        "policyGenerationAssets" => list(policy_generation_asset())
      }

  """
  @type list_policy_generation_assets_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_generation_summaries_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_policy_generation_summaries_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_generation_summaries_response() :: %{
        "nextToken" => String.t() | atom(),
        "policyGenerations" => list(policy_generation_summary())
      }

  """
  @type list_policy_generation_summaries_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_generations_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_policy_generations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_generations_response() :: %{
        "nextToken" => String.t() | atom(),
        "policyGenerations" => list(policy_generation())
      }

  """
  @type list_policy_generations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_summaries_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("targetResourceScope") => String.t() | atom()
      }

  """
  @type list_policy_summaries_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_policy_summaries_response() :: %{
        "nextToken" => String.t() | atom(),
        "policies" => list(policy_summary())
      }

  """
  @type list_policy_summaries_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_registries_request() :: %{
        optional("authorizerType") => list(any()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("status") => list(any())
      }

  """
  @type list_registries_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_registries_response() :: %{
        "nextToken" => String.t() | atom(),
        "registries" => list(registry_summary())
      }

  """
  @type list_registries_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_registry_records_request() :: %{
        optional("descriptorType") => list(any()),
        optional("maxResults") => integer(),
        optional("name") => String.t() | atom(),
        optional("nextToken") => String.t() | atom(),
        optional("status") => list(any())
      }

  """
  @type list_registry_records_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_registry_records_response() :: %{
        "nextToken" => String.t() | atom(),
        "registryRecords" => list(registry_record_summary())
      }

  """
  @type list_registry_records_response() :: %{(String.t() | atom()) => any()}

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

      list_workload_identities_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_workload_identities_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_workload_identities_response() :: %{
        "nextToken" => [String.t() | atom()],
        "workloadIdentities" => list(workload_identity_type())
      }

  """
  @type list_workload_identities_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      llm_as_a_judge_evaluator_config() :: %{
        "instructions" => String.t() | atom(),
        "modelConfig" => list(),
        "ratingScale" => list()
      }

  """
  @type llm_as_a_judge_evaluator_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      llm_extraction_config() :: %{
        "definition" => String.t() | atom(),
        "llmExtractionInstruction" => String.t() | atom(),
        "validation" => list()
      }

  """
  @type llm_extraction_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      m_c_p_gateway_configuration() :: %{
        "disableMcpListToolsPagination" => [boolean()],
        "instructions" => String.t() | atom(),
        "listingFailureMode" => list(any()),
        "searchType" => list(any()),
        "sessionConfiguration" => session_configuration(),
        "streamingConfiguration" => streaming_configuration(),
        "supportedVersions" => list(String.t() | atom())
      }

  """
  @type m_c_p_gateway_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      managed_resource_details() :: %{
        "domain" => String.t() | atom(),
        "resourceAssociationArn" => String.t() | atom(),
        "resourceGatewayArn" => String.t() | atom()
      }

  """
  @type managed_resource_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      managed_vpc_resource() :: %{
        "endpointIpAddressType" => list(any()),
        "routingDomain" => String.t() | atom(),
        "securityGroupIds" => list(String.t() | atom()),
        "subnetIds" => list(String.t() | atom()),
        "tags" => map(),
        "vpcIdentifier" => String.t() | atom()
      }

  """
  @type managed_vpc_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      match_model_entry() :: %{
        "operator" => list(any()),
        "value" => String.t() | atom()
      }

  """
  @type match_model_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      match_models() :: %{
        "anyOf" => list(match_model_entry())
      }

  """
  @type match_models() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      match_paths() :: %{
        "anyOf" => list(String.t() | atom())
      }

  """
  @type match_paths() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      match_principals() :: %{
        "anyOf" => list(list())
      }

  """
  @type match_principals() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      mcp_descriptor() :: %{
        "server" => server_definition(),
        "tools" => tools_definition()
      }

  """
  @type mcp_descriptor() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      mcp_lambda_target_configuration() :: %{
        "lambdaArn" => String.t() | atom(),
        "propagatedHeadersEncoding" => list(any()),
        "toolSchema" => list()
      }

  """
  @type mcp_lambda_target_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      mcp_server_target_configuration() :: %{
        "endpoint" => [String.t() | atom()],
        "listingMode" => list(any()),
        "mcpToolSchema" => list(),
        "resourcePriority" => integer()
      }

  """
  @type mcp_server_target_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      memory() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "encryptionKeyArn" => String.t() | atom(),
        "eventExpiryDuration" => [integer()],
        "failureReason" => [String.t() | atom()],
        "id" => String.t() | atom(),
        "indexedKeys" => list(indexed_key()),
        "managedByResourceArn" => String.t() | atom(),
        "memoryExecutionRoleArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "namespaceKeys" => list(namespace_key_entry()),
        "status" => list(any()),
        "strategies" => list(memory_strategy()),
        "streamDeliveryResources" => stream_delivery_resources(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type memory() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      memory_record_schema() :: %{
        "metadataSchema" => list(metadata_schema_entry())
      }

  """
  @type memory_record_schema() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      memory_strategy() :: %{
        "configuration" => strategy_configuration(),
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "memoryRecordSchema" => memory_record_schema(),
        "name" => String.t() | atom(),
        "namespaceTemplates" => list(String.t() | atom()),
        "namespaces" => list(String.t() | atom()),
        "recordExpiryDurationDays" => integer(),
        "status" => list(any()),
        "strategyId" => String.t() | atom(),
        "type" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type memory_strategy() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      memory_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "id" => String.t() | atom(),
        "managedByResourceArn" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type memory_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      message_based_trigger() :: %{
        "messageCount" => [integer()]
      }

  """
  @type message_based_trigger() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      message_based_trigger_input() :: %{
        "messageCount" => [integer()]
      }

  """
  @type message_based_trigger_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metadata_configuration() :: %{
        "allowedQueryParameters" => list(String.t() | atom()),
        "allowedRequestHeaders" => list(String.t() | atom()),
        "allowedResponseHeaders" => list(String.t() | atom())
      }

  """
  @type metadata_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metadata_schema_entry() :: %{
        "extractionConfig" => list(),
        "extractionType" => list(any()),
        "key" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type metadata_schema_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      microsoft_oauth2_provider_config_input() :: %{
        "clientId" => String.t() | atom(),
        "clientSecret" => String.t() | atom(),
        "clientSecretConfig" => secret_reference(),
        "clientSecretSource" => list(any()),
        "tenantId" => String.t() | atom()
      }

  """
  @type microsoft_oauth2_provider_config_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      microsoft_oauth2_provider_config_output() :: %{
        "clientId" => String.t() | atom(),
        "oauthDiscovery" => list()
      }

  """
  @type microsoft_oauth2_provider_config_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      model_entry() :: %{
        "model" => String.t() | atom()
      }

  """
  @type model_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      model_mapping() :: %{
        "providerPrefix" => provider_prefix()
      }

  """
  @type model_mapping() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      modify_invocation_configuration_input() :: %{
        "payloadDeliveryBucketName" => [String.t() | atom()],
        "topicArn" => String.t() | atom()
      }

  """
  @type modify_invocation_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      modify_memory_strategies() :: %{
        "addMemoryStrategies" => list(list()),
        "deleteMemoryStrategies" => list(delete_memory_strategy_input()),
        "modifyMemoryStrategies" => list(modify_memory_strategy_input())
      }

  """
  @type modify_memory_strategies() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      modify_memory_strategy_input() :: %{
        "configuration" => modify_strategy_configuration(),
        "description" => String.t() | atom(),
        "memoryRecordSchema" => memory_record_schema(),
        "memoryStrategyId" => [String.t() | atom()],
        "namespaceTemplates" => list(String.t() | atom()),
        "namespaces" => list(String.t() | atom()),
        "recordExpirySpecification" => list()
      }

  """
  @type modify_memory_strategy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      modify_self_managed_configuration() :: %{
        "historicalContextWindowSize" => [integer()],
        "invocationConfiguration" => modify_invocation_configuration_input(),
        "triggerConditions" => list(list())
      }

  """
  @type modify_self_managed_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      modify_strategy_configuration() :: %{
        "consolidation" => list(),
        "extraction" => list(),
        "reflection" => list(),
        "selfManagedConfiguration" => modify_self_managed_configuration()
      }

  """
  @type modify_strategy_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      namespace_key_entry() :: %{
        "key" => String.t() | atom(),
        "validation" => namespace_key_validation()
      }

  """
  @type namespace_key_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      namespace_key_validation() :: %{
        "allowedValues" => list(String.t() | atom()),
        "regexPattern" => String.t() | atom()
      }

  """
  @type namespace_key_validation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_configuration() :: %{
        "networkMode" => list(any()),
        "networkModeConfig" => vpc_config()
      }

  """
  @type network_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      number_validation() :: %{
        "maxValue" => [float()],
        "minValue" => [float()]
      }

  """
  @type number_validation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      numerical_scale_definition() :: %{
        "definition" => [String.t() | atom()],
        "label" => [String.t() | atom()],
        "value" => [float()]
      }

  """
  @type numerical_scale_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      o_auth2_authorization_data() :: %{
        "authorizationUrl" => [String.t() | atom()],
        "userId" => [String.t() | atom()]
      }

  """
  @type o_auth2_authorization_data() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      o_auth_credential_provider() :: %{
        "customParameters" => map(),
        "defaultReturnUrl" => String.t() | atom(),
        "enableScopeDiscovery" => boolean(),
        "grantType" => list(any()),
        "providerArn" => String.t() | atom(),
        "scopes" => list(String.t() | atom())
      }

  """
  @type o_auth_credential_provider() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      oauth2_authorization_server_metadata() :: %{
        "authorizationEndpoint" => String.t() | atom(),
        "issuer" => String.t() | atom(),
        "responseTypes" => list(String.t() | atom()),
        "tokenEndpoint" => String.t() | atom(),
        "tokenEndpointAuthMethods" => list(String.t() | atom())
      }

  """
  @type oauth2_authorization_server_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      oauth2_credential_provider_item() :: %{
        "createdTime" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "credentialProviderVendor" => list(any()),
        "lastUpdatedTime" => [non_neg_integer()],
        "name" => String.t() | atom()
      }

  """
  @type oauth2_credential_provider_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      on_behalf_of_authentication_config() :: %{
        "clientAuthenticationMethod" => list(any())
      }

  """
  @type on_behalf_of_authentication_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      on_behalf_of_token_exchange_config_type() :: %{
        "grantType" => list(any()),
        "onBehalfOfAuthenticationConfig" => on_behalf_of_authentication_config(),
        "tokenExchangeGrantTypeConfig" => token_exchange_grant_type_config_type()
      }

  """
  @type on_behalf_of_token_exchange_config_type() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      online_evaluation_config_summary() :: %{
        "clusteringConfig" => clustering_config(),
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "executionStatus" => list(any()),
        "failureReason" => [String.t() | atom()],
        "insights" => list(insight()),
        "onlineEvaluationConfigArn" => String.t() | atom(),
        "onlineEvaluationConfigId" => String.t() | atom(),
        "onlineEvaluationConfigName" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type online_evaluation_config_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      open_responses_evaluator_model_config() :: %{
        "maxOutputTokens" => [integer()],
        "modelId" => String.t() | atom(),
        "promptCachingConfig" => prompt_caching_configuration(),
        "reasoning" => reasoning_configuration(),
        "temperature" => [float()],
        "topP" => [float()]
      }

  """
  @type open_responses_evaluator_model_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      output_config() :: %{
        "cloudWatchConfig" => cloud_watch_output_config()
      }

  """
  @type output_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      passthrough_target_configuration() :: %{
        "endpoint" => String.t() | atom(),
        "protocolType" => list(any()),
        "schema" => http_api_schema_configuration(),
        "staticQueryParameterConflictResolution" => list(any()),
        "staticQueryParameters" => map(),
        "stickinessConfiguration" => stickiness_configuration()
      }

  """
  @type passthrough_target_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      pay_pal_configuration_input() :: %{
        "clientId" => String.t() | atom(),
        "clientSecret" => String.t() | atom(),
        "clientSecretConfig" => secret_reference(),
        "clientSecretSource" => list(any()),
        "environment" => list(any())
      }

  """
  @type pay_pal_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      pay_pal_configuration_output() :: %{
        "clientId" => String.t() | atom(),
        "clientSecretArn" => secret(),
        "clientSecretJsonKey" => String.t() | atom(),
        "clientSecretSource" => list(any()),
        "environment" => list(any())
      }

  """
  @type pay_pal_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      payment_connector_summary() :: %{
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "paymentConnectorId" => String.t() | atom(),
        "provisionMode" => list(any()),
        "status" => list(any()),
        "type" => list(any())
      }

  """
  @type payment_connector_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      payment_credential_provider_configuration() :: %{
        "credentialProviderArn" => String.t() | atom()
      }

  """
  @type payment_credential_provider_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      payment_credential_provider_item() :: %{
        "createdTime" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "credentialProviderVendor" => list(any()),
        "lastUpdatedTime" => [non_neg_integer()],
        "name" => String.t() | atom()
      }

  """
  @type payment_credential_provider_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      payment_manager_summary() :: %{
        "authorizerType" => list(any()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "kmsKeyArn" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "paymentManagerArn" => String.t() | atom(),
        "paymentManagerId" => String.t() | atom(),
        "roleArn" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type payment_manager_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      permissions_configuration() :: %{
        "capacityProviderOperatorRoleArn" => String.t() | atom()
      }

  """
  @type permissions_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy() :: %{
        "createdAt" => non_neg_integer(),
        "definition" => list(),
        "description" => String.t() | atom(),
        "enforcementMode" => list(any()),
        "name" => String.t() | atom(),
        "policyArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyId" => String.t() | atom(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type policy() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_engine() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "encryptionKeyArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyInformationProviderConfiguration" => map(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type policy_engine() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_engine_summary() :: %{
        "createdAt" => non_neg_integer(),
        "encryptionKeyArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type policy_engine_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_generation() :: %{
        "createdAt" => non_neg_integer(),
        "findings" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyGenerationArn" => String.t() | atom(),
        "policyGenerationId" => String.t() | atom(),
        "resource" => list(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type policy_generation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_generation_asset() :: %{
        "definition" => list(),
        "findings" => list(finding()),
        "policyGenerationAssetId" => String.t() | atom(),
        "rawTextFragment" => String.t() | atom()
      }

  """
  @type policy_generation_asset() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_generation_details() :: %{
        "policyGenerationAssetId" => String.t() | atom(),
        "policyGenerationId" => String.t() | atom()
      }

  """
  @type policy_generation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_generation_summary() :: %{
        "createdAt" => non_neg_integer(),
        "findings" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyGenerationArn" => String.t() | atom(),
        "policyGenerationId" => String.t() | atom(),
        "resource" => list(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type policy_generation_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_information_provider_api_key_credential_provider() :: %{
        "arn" => String.t() | atom()
      }

  """
  @type policy_information_provider_api_key_credential_provider() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      policy_information_provider_capability() :: %{
        "argumentTypes" => list(policy_information_provider_parameter_type()),
        "availableMethods" => map(),
        "outputType" => policy_information_provider_parameter_type()
      }

  """
  @type policy_information_provider_capability() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_information_provider_configuration() :: %{
        "credentialProvider" => list(),
        "providerCapabilities" => map(),
        "settings" => map(),
        "url" => String.t() | atom()
      }

  """
  @type policy_information_provider_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_information_provider_iam_credentials() :: %{}

  """
  @type policy_information_provider_iam_credentials() :: %{}

  @typedoc """

  ## Example:

      policy_information_provider_method() :: %{
        "argumentTypes" => list(policy_information_provider_parameter_type()),
        "inputType" => policy_information_provider_parameter_type(),
        "outputType" => policy_information_provider_parameter_type()
      }

  """
  @type policy_information_provider_method() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_information_provider_parameter_type() :: %{
        "fields" => map(),
        "items" => policy_information_provider_parameter_type(),
        "parameterType" => list(any()),
        "required" => list(String.t() | atom())
      }

  """
  @type policy_information_provider_parameter_type() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_statement() :: %{
        "statement" => String.t() | atom()
      }

  """
  @type policy_statement() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_summary() :: %{
        "createdAt" => non_neg_integer(),
        "enforcementMode" => list(any()),
        "name" => String.t() | atom(),
        "policyArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type policy_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      port_range() :: %{
        "from" => integer(),
        "to" => integer()
      }

  """
  @type port_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      private_endpoint_override() :: %{
        "domain" => String.t() | atom(),
        "privateEndpoint" => list()
      }

  """
  @type private_endpoint_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      private_key_jwt_config() :: %{
        "additionalHeaderClaims" => map(),
        "additionalPayloadClaims" => map(),
        "privateKeySource" => list(),
        "signingAlgorithm" => list(any())
      }

  """
  @type private_key_jwt_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prompt_caching_configuration() :: %{
        "mode" => list(any())
      }

  """
  @type prompt_caching_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      protocol_configuration() :: %{
        "path" => String.t() | atom(),
        "port" => integer(),
        "serverProtocol" => list(any())
      }

  """
  @type protocol_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      provider_prefix() :: %{
        "separator" => [String.t() | atom()],
        "strip" => [boolean()]
      }

  """
  @type provider_prefix() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_resource_policy_request() :: %{
        required("policy") => String.t() | atom()
      }

  """
  @type put_resource_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_resource_policy_response() :: %{
        "policy" => String.t() | atom()
      }

  """
  @type put_resource_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rate_config() :: %{
        "period" => list(any()),
        "rate" => [float()]
      }

  """
  @type rate_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      reasoning_configuration() :: %{
        "effort" => [String.t() | atom()]
      }

  """
  @type reasoning_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      recording_config() :: %{
        "enabled" => [boolean()],
        "s3Location" => s3_location()
      }

  """
  @type recording_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      registry_record_credential_provider_configuration() :: %{
        "credentialProvider" => list(),
        "credentialProviderType" => list(any())
      }

  """
  @type registry_record_credential_provider_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      registry_record_iam_credential_provider() :: %{
        "region" => String.t() | atom(),
        "roleArn" => String.t() | atom(),
        "service" => String.t() | atom()
      }

  """
  @type registry_record_iam_credential_provider() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      registry_record_o_auth_credential_provider() :: %{
        "customParameters" => map(),
        "grantType" => list(any()),
        "providerArn" => String.t() | atom(),
        "scopes" => list([String.t() | atom()]())
      }

  """
  @type registry_record_o_auth_credential_provider() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      registry_record_summary() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "descriptorType" => list(any()),
        "name" => String.t() | atom(),
        "recordArn" => String.t() | atom(),
        "recordId" => String.t() | atom(),
        "recordVersion" => String.t() | atom(),
        "registryArn" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type registry_record_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      registry_summary() :: %{
        "authorizerType" => list(any()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "name" => String.t() | atom(),
        "registryArn" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "status" => list(any()),
        "statusReason" => [String.t() | atom()],
        "updatedAt" => non_neg_integer()
      }

  """
  @type registry_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      reset_token_vault_key_material_request() :: %{
        required("tokenVaultId") => String.t() | atom()
      }

  """
  @type reset_token_vault_key_material_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      reset_token_vault_key_material_response() :: %{
        "kmsConfiguration" => kms_configuration(),
        "lastModifiedDate" => [non_neg_integer()],
        "tokenVaultId" => String.t() | atom()
      }

  """
  @type reset_token_vault_key_material_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_configuration() :: %{
        "minimumMemoryInMiB" => [integer()]
      }

  """
  @type resource_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_limit_exceeded_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type resource_limit_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      response_streaming_configuration() :: %{
        "maxEventsPerInvocation" => integer()
      }

  """
  @type response_streaming_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      retryable_conflict_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type retryable_conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      root_volume_configuration() :: %{
        "encrypted" => [boolean()],
        "freeSpaceGiB" => integer(),
        "iops" => integer(),
        "kmsKeyId" => String.t() | atom(),
        "throughput" => integer(),
        "volumeType" => list(any())
      }

  """
  @type root_volume_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rotate_payment_connector_credentials_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("credentialsToRotate") => list()
      }

  """
  @type rotate_payment_connector_credentials_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rotate_payment_connector_credentials_response() :: %{
        "lastUpdatedAt" => non_neg_integer(),
        "paymentConnectorId" => String.t() | atom(),
        "paymentManagerId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type rotate_payment_connector_credentials_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rule() :: %{
        "filters" => list(filter()),
        "samplingConfig" => sampling_config(),
        "sessionConfig" => session_config()
      }

  """
  @type rule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      runtime_hooks_configuration() :: %{
        "build" => build_lifecycle_hooks()
      }

  """
  @type runtime_hooks_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      runtime_metadata_configuration() :: %{
        "requireMMDSV2" => [boolean()]
      }

  """
  @type runtime_metadata_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      runtime_target_configuration() :: %{
        "arn" => String.t() | atom(),
        "qualifier" => String.t() | atom(),
        "schema" => http_api_schema_configuration()
      }

  """
  @type runtime_target_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_bucket_mount_configuration() :: %{
        "bucket" => [String.t() | atom()],
        "mountPath" => String.t() | atom(),
        "prefix" => [String.t() | atom()],
        "s3BucketOwner" => [String.t() | atom()],
        "s3BucketRegion" => [String.t() | atom()]
      }

  """
  @type s3_bucket_mount_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_certificate_configuration() :: %{
        "bucketOwnerAccountId" => String.t() | atom(),
        "uri" => String.t() | atom()
      }

  """
  @type s3_certificate_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_configuration() :: %{
        "bucketOwnerAccountId" => String.t() | atom(),
        "uri" => String.t() | atom()
      }

  """
  @type s3_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_files_access_point_configuration() :: %{
        "accessPointArn" => String.t() | atom(),
        "mountPath" => String.t() | atom()
      }

  """
  @type s3_files_access_point_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_files_configuration() :: %{
        "accessPointArn" => String.t() | atom(),
        "fileSystemArn" => String.t() | atom(),
        "mountPath" => String.t() | atom()
      }

  """
  @type s3_files_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_location() :: %{
        "bucket" => [String.t() | atom()],
        "prefix" => [String.t() | atom()],
        "versionId" => [String.t() | atom()]
      }

  """
  @type s3_location() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_source() :: %{
        "s3Uri" => String.t() | atom()
      }

  """
  @type s3_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      salesforce_oauth2_provider_config_input() :: %{
        "clientId" => String.t() | atom(),
        "clientSecret" => String.t() | atom(),
        "clientSecretConfig" => secret_reference(),
        "clientSecretSource" => list(any())
      }

  """
  @type salesforce_oauth2_provider_config_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      salesforce_oauth2_provider_config_output() :: %{
        "clientId" => String.t() | atom(),
        "oauthDiscovery" => list()
      }

  """
  @type salesforce_oauth2_provider_config_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sampling_config() :: %{
        "samplingPercentage" => float()
      }

  """
  @type sampling_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      schema_definition() :: %{
        "description" => [String.t() | atom()],
        "items" => schema_definition(),
        "properties" => map(),
        "required" => list([String.t() | atom()]()),
        "type" => list(any())
      }

  """
  @type schema_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      secret() :: %{
        "secretArn" => String.t() | atom()
      }

  """
  @type secret() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      secret_reference() :: %{
        "jsonKey" => String.t() | atom(),
        "secretId" => String.t() | atom()
      }

  """
  @type secret_reference() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      secrets_manager_certificate_configuration() :: %{
        "secretArn" => String.t() | atom()
      }

  """
  @type secrets_manager_certificate_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      secrets_manager_location() :: %{
        "secretArn" => String.t() | atom()
      }

  """
  @type secrets_manager_location() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      self_managed_configuration() :: %{
        "historicalContextWindowSize" => [integer()],
        "invocationConfiguration" => invocation_configuration(),
        "triggerConditions" => list(list())
      }

  """
  @type self_managed_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      self_managed_configuration_input() :: %{
        "historicalContextWindowSize" => [integer()],
        "invocationConfiguration" => invocation_configuration_input(),
        "triggerConditions" => list(list())
      }

  """
  @type self_managed_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      semantic_consolidation_override() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type semantic_consolidation_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      semantic_extraction_override() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type semantic_extraction_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      semantic_memory_strategy_input() :: %{
        "description" => String.t() | atom(),
        "memoryRecordSchema" => memory_record_schema(),
        "name" => String.t() | atom(),
        "namespaceTemplates" => list(String.t() | atom()),
        "namespaces" => list(String.t() | atom()),
        "recordExpirySpecification" => list()
      }

  """
  @type semantic_memory_strategy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      semantic_override_configuration_input() :: %{
        "consolidation" => semantic_override_consolidation_configuration_input(),
        "extraction" => semantic_override_extraction_configuration_input()
      }

  """
  @type semantic_override_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      semantic_override_consolidation_configuration_input() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type semantic_override_consolidation_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      semantic_override_extraction_configuration_input() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type semantic_override_extraction_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      server_definition() :: %{
        "inlineContent" => String.t() | atom(),
        "schemaVersion" => String.t() | atom()
      }

  """
  @type server_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type service_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      session_config() :: %{
        "sessionTimeoutMinutes" => [integer()]
      }

  """
  @type session_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      session_configuration() :: %{
        "sessionTimeoutInSeconds" => [integer()]
      }

  """
  @type session_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      session_storage_configuration() :: %{
        "mountPath" => String.t() | atom()
      }

  """
  @type session_storage_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      set_token_vault_cm_k_request() :: %{
        optional("tokenVaultId") => String.t() | atom(),
        required("kmsConfiguration") => kms_configuration()
      }

  """
  @type set_token_vault_cm_k_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      set_token_vault_cm_k_response() :: %{
        "kmsConfiguration" => kms_configuration(),
        "lastModifiedDate" => [non_neg_integer()],
        "tokenVaultId" => String.t() | atom()
      }

  """
  @type set_token_vault_cm_k_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      skill_definition() :: %{
        "inlineContent" => String.t() | atom(),
        "schemaVersion" => String.t() | atom()
      }

  """
  @type skill_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      skill_md_definition() :: %{
        "inlineContent" => String.t() | atom()
      }

  """
  @type skill_md_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      slack_oauth2_provider_config_input() :: %{
        "clientId" => String.t() | atom(),
        "clientSecret" => String.t() | atom(),
        "clientSecretConfig" => secret_reference(),
        "clientSecretSource" => list(any())
      }

  """
  @type slack_oauth2_provider_config_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      slack_oauth2_provider_config_output() :: %{
        "clientId" => String.t() | atom(),
        "oauthDiscovery" => list()
      }

  """
  @type slack_oauth2_provider_config_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_policy_generation_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("content") => list(),
        required("name") => String.t() | atom(),
        required("resource") => list()
      }

  """
  @type start_policy_generation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_policy_generation_response() :: %{
        "createdAt" => non_neg_integer(),
        "findings" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyGenerationArn" => String.t() | atom(),
        "policyGenerationId" => String.t() | atom(),
        "resource" => list(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type start_policy_generation_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      static_override() :: %{
        "bundleArn" => String.t() | atom(),
        "bundleVersion" => [String.t() | atom()]
      }

  """
  @type static_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      static_route() :: %{
        "fallback" => fallback(),
        "model" => String.t() | atom(),
        "targetName" => String.t() | atom()
      }

  """
  @type static_route() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stickiness_configuration() :: %{
        "compositeIdentifier" => list(String.t() | atom()),
        "identifier" => [String.t() | atom()],
        "timeout" => integer()
      }

  """
  @type stickiness_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      strategy_configuration() :: %{
        "consolidation" => list(),
        "extraction" => list(),
        "reflection" => list(),
        "selfManagedConfiguration" => self_managed_configuration(),
        "type" => list(any())
      }

  """
  @type strategy_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stream_delivery_resources() :: %{
        "resources" => list(list())
      }

  """
  @type stream_delivery_resources() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      streaming_configuration() :: %{
        "enableResponseStreaming" => [boolean()]
      }

  """
  @type streaming_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      string_list_validation() :: %{
        "allowedValues" => list(String.t() | atom()),
        "maxItems" => [integer()]
      }

  """
  @type string_list_validation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      string_validation() :: %{
        "allowedValues" => list(String.t() | atom())
      }

  """
  @type string_validation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stripe_configuration_input() :: %{
        "publishableKey" => String.t() | atom(),
        "restrictedKey" => String.t() | atom(),
        "restrictedKeyConfig" => secret_reference(),
        "restrictedKeySource" => list(any())
      }

  """
  @type stripe_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stripe_configuration_output() :: %{
        "connectedAccountId" => String.t() | atom(),
        "publishableKey" => String.t() | atom(),
        "restrictedKeyArn" => secret(),
        "restrictedKeyJsonKey" => String.t() | atom(),
        "restrictedKeySource" => list(any())
      }

  """
  @type stripe_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stripe_privy_configuration_input() :: %{
        "appId" => String.t() | atom(),
        "appSecret" => String.t() | atom(),
        "appSecretConfig" => secret_reference(),
        "appSecretSource" => list(any()),
        "authorizationId" => String.t() | atom(),
        "authorizationPrivateKey" => String.t() | atom(),
        "authorizationPrivateKeyConfig" => secret_reference(),
        "authorizationPrivateKeySource" => list(any())
      }

  """
  @type stripe_privy_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stripe_privy_configuration_output() :: %{
        "appId" => String.t() | atom(),
        "appSecretArn" => secret(),
        "appSecretJsonKey" => String.t() | atom(),
        "appSecretSource" => list(any()),
        "authorizationId" => String.t() | atom(),
        "authorizationPrivateKeyArn" => secret(),
        "authorizationPrivateKeyJsonKey" => String.t() | atom(),
        "authorizationPrivateKeySource" => list(any())
      }

  """
  @type stripe_privy_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      submit_registry_record_for_approval_request() :: %{}

  """
  @type submit_registry_record_for_approval_request() :: %{}

  @typedoc """

  ## Example:

      submit_registry_record_for_approval_response() :: %{
        "recordArn" => String.t() | atom(),
        "recordId" => String.t() | atom(),
        "registryArn" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type submit_registry_record_for_approval_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subscription_required_exception() :: %{
        "message" => [String.t() | atom()],
        "productName" => [String.t() | atom()],
        "subscriptionUrl" => [String.t() | atom()]
      }

  """
  @type subscription_required_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      summary_consolidation_override() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type summary_consolidation_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      summary_memory_strategy_input() :: %{
        "description" => String.t() | atom(),
        "memoryRecordSchema" => memory_record_schema(),
        "name" => String.t() | atom(),
        "namespaceTemplates" => list(String.t() | atom()),
        "namespaces" => list(String.t() | atom()),
        "recordExpirySpecification" => list()
      }

  """
  @type summary_memory_strategy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      summary_override_configuration_input() :: %{
        "consolidation" => summary_override_consolidation_configuration_input()
      }

  """
  @type summary_override_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      summary_override_consolidation_configuration_input() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type summary_override_consolidation_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      svid_credential_provider() :: %{
        "audiences" => list(String.t() | atom()),
        "signingAlgorithm" => list(any())
      }

  """
  @type svid_credential_provider() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      synchronization_configuration() :: %{
        "fromUrl" => from_url_synchronization_configuration()
      }

  """
  @type synchronization_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      synchronize_gateway_targets_request() :: %{
        required("targetIdList") => list(String.t() | atom())
      }

  """
  @type synchronize_gateway_targets_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      synchronize_gateway_targets_response() :: %{
        "targets" => list(gateway_target())
      }

  """
  @type synchronize_gateway_targets_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      system_managed_block() :: %{
        "managedBy" => [String.t() | atom()]
      }

  """
  @type system_managed_block() :: %{(String.t() | atom()) => any()}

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

      target_summary() :: %{
        "authorizationData" => list(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "lastSynchronizedAt" => non_neg_integer(),
        "listingMode" => list(any()),
        "name" => String.t() | atom(),
        "resourcePriority" => integer(),
        "status" => list(any()),
        "targetId" => String.t() | atom(),
        "targetType" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type target_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      target_traffic_split_entry() :: %{
        "description" => [String.t() | atom()],
        "fallback" => fallback(),
        "metadata" => map(),
        "model" => String.t() | atom(),
        "name" => [String.t() | atom()],
        "targetName" => String.t() | atom(),
        "weight" => [integer()]
      }

  """
  @type target_traffic_split_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      throttled_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type throttled_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      throttling_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      time_based_trigger() :: %{
        "idleSessionTimeout" => [integer()]
      }

  """
  @type time_based_trigger() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      time_based_trigger_input() :: %{
        "idleSessionTimeout" => [integer()]
      }

  """
  @type time_based_trigger_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      token_based_trigger() :: %{
        "tokenCount" => [integer()]
      }

  """
  @type token_based_trigger() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      token_based_trigger_input() :: %{
        "tokenCount" => [integer()]
      }

  """
  @type token_based_trigger_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      token_exchange_grant_type_config_type() :: %{
        "actorTokenContent" => list(any()),
        "actorTokenScopes" => list(String.t() | atom())
      }

  """
  @type token_exchange_grant_type_config_type() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      token_refresh_config_type() :: %{
        "refreshBeforeExpirySeconds" => integer()
      }

  """
  @type token_refresh_config_type() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tool_definition() :: %{
        "description" => [String.t() | atom()],
        "inputSchema" => schema_definition(),
        "name" => [String.t() | atom()],
        "outputSchema" => schema_definition()
      }

  """
  @type tool_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tools_definition() :: %{
        "inlineContent" => String.t() | atom(),
        "protocolVersion" => String.t() | atom()
      }

  """
  @type tools_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      traffic_split_entry() :: %{
        "configurationBundle" => configuration_bundle_reference(),
        "description" => [String.t() | atom()],
        "metadata" => map(),
        "name" => [String.t() | atom()],
        "weight" => [integer()]
      }

  """
  @type traffic_split_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unauthorized_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type unauthorized_exception() :: %{(String.t() | atom()) => any()}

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

      update_agent_insight_store_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("enablementStatus") => list(any()),
        optional("encryptionConfiguration") => agent_insight_store_encryption_configuration()
      }

  """
  @type update_agent_insight_store_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_insight_store_response() :: %{
        "agentInsightStoreArn" => String.t() | atom(),
        "agentInsightStoreId" => String.t() | atom(),
        "enablementStatus" => list(any()),
        "failureReason" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type update_agent_insight_store_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_runtime_endpoint_request() :: %{
        optional("agentRuntimeVersion") => String.t() | atom(),
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom()
      }

  """
  @type update_agent_runtime_endpoint_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_runtime_endpoint_response() :: %{
        "agentRuntimeArn" => String.t() | atom(),
        "agentRuntimeEndpointArn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "lastUpdatedAt" => non_neg_integer(),
        "liveVersion" => String.t() | atom(),
        "status" => list(any()),
        "targetVersion" => String.t() | atom()
      }

  """
  @type update_agent_runtime_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_runtime_request() :: %{
        optional("allowedPorts") => list(list()),
        optional("authorizerConfiguration") => list(),
        optional("capacityProviderConfiguration") => capacity_provider_configuration(),
        optional("clientToken") => String.t() | atom(),
        optional("cpuConfigurations") => list(cpu_configuration()),
        optional("description") => String.t() | atom(),
        optional("environmentVariables") => map(),
        optional("filesystemConfigurations") => list(list()),
        optional("hooksConfiguration") => runtime_hooks_configuration(),
        optional("lifecycleConfiguration") => lifecycle_configuration(),
        optional("metadataConfiguration") => runtime_metadata_configuration(),
        optional("networkConfiguration") => network_configuration(),
        optional("platformVersion") => String.t() | atom(),
        optional("protocolConfiguration") => protocol_configuration(),
        optional("requestHeaderConfiguration") => list(),
        optional("resourceConfigurations") => list(resource_configuration()),
        optional("workloadIdentityTemplateArn") => String.t() | atom(),
        required("agentRuntimeArtifact") => list(),
        required("roleArn") => String.t() | atom()
      }

  """
  @type update_agent_runtime_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_runtime_response() :: %{
        "agentRuntimeArn" => String.t() | atom(),
        "agentRuntimeId" => String.t() | atom(),
        "agentRuntimeVersion" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "lastUpdatedAt" => non_neg_integer(),
        "status" => list(any()),
        "workloadIdentityDetails" => workload_identity_details(),
        "workloadIdentityTemplateArn" => String.t() | atom()
      }

  """
  @type update_agent_runtime_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_api_key_credential_provider_request() :: %{
        optional("apiKey") => String.t() | atom(),
        optional("apiKeySecretConfig") => secret_reference(),
        optional("apiKeySecretSource") => list(any()),
        required("name") => String.t() | atom()
      }

  """
  @type update_api_key_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_api_key_credential_provider_response() :: %{
        "apiKeySecretArn" => secret(),
        "apiKeySecretJsonKey" => String.t() | atom(),
        "apiKeySecretSource" => list(any()),
        "createdTime" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "lastUpdatedTime" => [non_neg_integer()],
        "name" => String.t() | atom()
      }

  """
  @type update_api_key_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_capacity_provider_input() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => updated_description()
      }

  """
  @type update_capacity_provider_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_capacity_provider_output() :: %{
        "capacityProviderArn" => String.t() | atom(),
        "capacityProviderId" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type update_capacity_provider_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_configuration_bundle_request() :: %{
        optional("branchName") => String.t() | atom(),
        optional("bundleName") => String.t() | atom(),
        optional("clientToken") => String.t() | atom(),
        optional("components") => map(),
        optional("createdBy") => version_created_by_source(),
        optional("description") => String.t() | atom(),
        optional("kmsKeyArn") => String.t() | atom(),
        required("commitMessage") => [String.t() | atom()],
        required("parentVersionIds") => list(String.t() | atom())
      }

  """
  @type update_configuration_bundle_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_configuration_bundle_response() :: %{
        "bundleArn" => String.t() | atom(),
        "bundleId" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()],
        "versionId" => String.t() | atom()
      }

  """
  @type update_configuration_bundle_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_consent_portal_request() :: %{
        optional("description") => String.t() | atom(),
        optional("executionRoleArn") => String.t() | atom(),
        optional("idpConfig") => consent_portal_idp_config(),
        required("consentPortalIdentifier") => String.t() | atom()
      }

  """
  @type update_consent_portal_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_consent_portal_response() :: %{
        "consentPortalArn" => String.t() | atom(),
        "consentPortalId" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "description" => String.t() | atom(),
        "executionRoleArn" => String.t() | atom(),
        "idpConfig" => consent_portal_idp_config(),
        "name" => String.t() | atom(),
        "portalUrl" => String.t() | atom(),
        "sources" => list(consent_portal_source()),
        "status" => list(any()),
        "statusReason" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type update_consent_portal_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_dataset_examples_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("examples") => list(any())
      }

  """
  @type update_dataset_examples_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_dataset_examples_response() :: %{
        "datasetArn" => String.t() | atom(),
        "datasetId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()],
        "updatedCount" => [float()]
      }

  """
  @type update_dataset_examples_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_dataset_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => [String.t() | atom()]
      }

  """
  @type update_dataset_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_dataset_response() :: %{
        "datasetArn" => String.t() | atom(),
        "datasetId" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type update_dataset_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_evaluator_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("evaluatorConfig") => list(),
        optional("kmsKeyArn") => String.t() | atom(),
        optional("level") => list(any())
      }

  """
  @type update_evaluator_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_evaluator_response() :: %{
        "evaluatorArn" => String.t() | atom(),
        "evaluatorId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type update_evaluator_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_gateway_rate_limit_request() :: %{
        optional("description") => String.t() | atom(),
        required("entries") => list(limit_entry())
      }

  """
  @type update_gateway_rate_limit_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_gateway_rate_limit_response() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "dimensionKeys" => list(String.t() | atom()),
        "entries" => list(limit_entry()),
        "gatewayIdentifier" => String.t() | atom(),
        "rateLimitId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type update_gateway_rate_limit_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_gateway_request() :: %{
        optional("authorizerConfiguration") => list(),
        optional("customTransformConfiguration") => custom_transform_configuration(),
        optional("description") => String.t() | atom(),
        optional("domainOverride") => domain_override(),
        optional("exceptionLevel") => list(any()),
        optional("interceptorConfigurations") => list(gateway_interceptor_configuration()),
        optional("kmsKeyArn") => String.t() | atom(),
        optional("policyEngineConfiguration") => gateway_policy_engine_configuration(),
        optional("protocolConfiguration") => list(),
        optional("protocolType") => list(any()),
        optional("wafConfiguration") => waf_configuration(),
        optional("workloadIdentityTemplateArn") => String.t() | atom(),
        required("authorizerType") => list(any()),
        required("name") => String.t() | atom(),
        required("roleArn") => String.t() | atom()
      }

  """
  @type update_gateway_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_gateway_response() :: %{
        "authorizerConfiguration" => list(),
        "authorizerType" => list(any()),
        "createdAt" => non_neg_integer(),
        "customTransformConfiguration" => custom_transform_configuration(),
        "description" => String.t() | atom(),
        "domainOverride" => domain_override(),
        "exceptionLevel" => list(any()),
        "gatewayArn" => String.t() | atom(),
        "gatewayId" => String.t() | atom(),
        "gatewayUrl" => String.t() | atom(),
        "interceptorConfigurations" => list(gateway_interceptor_configuration()),
        "kmsKeyArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineConfiguration" => gateway_policy_engine_configuration(),
        "protocolConfiguration" => list(),
        "protocolType" => list(any()),
        "roleArn" => String.t() | atom(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer(),
        "wafConfiguration" => waf_configuration(),
        "webAclArn" => String.t() | atom(),
        "workloadIdentityDetails" => workload_identity_details(),
        "workloadIdentityTemplateArn" => String.t() | atom()
      }

  """
  @type update_gateway_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_gateway_rule_request() :: %{
        optional("actions") => list(list()),
        optional("conditions") => list(list()),
        optional("description") => String.t() | atom(),
        optional("priority") => integer()
      }

  """
  @type update_gateway_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_gateway_rule_response() :: %{
        "actions" => list(list()),
        "conditions" => list(list()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "gatewayArn" => String.t() | atom(),
        "priority" => integer(),
        "ruleId" => String.t() | atom(),
        "status" => list(any()),
        "system" => system_managed_block(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type update_gateway_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_gateway_target_request() :: %{
        optional("certificateConfigurations") => list(list()),
        optional("credentialProviderConfigurations") => list(credential_provider_configuration()),
        optional("description") => String.t() | atom(),
        optional("metadataConfiguration") => metadata_configuration(),
        optional("name") => String.t() | atom(),
        optional("privateEndpoint") => list(),
        required("targetConfiguration") => list()
      }

  """
  @type update_gateway_target_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_gateway_target_response() :: %{
        "authorizationData" => list(),
        "certificateConfigurations" => list(list()),
        "createdAt" => non_neg_integer(),
        "credentialProviderConfigurations" => list(credential_provider_configuration()),
        "description" => String.t() | atom(),
        "gatewayArn" => String.t() | atom(),
        "lastSynchronizedAt" => non_neg_integer(),
        "metadataConfiguration" => metadata_configuration(),
        "name" => String.t() | atom(),
        "privateEndpoint" => list(),
        "privateEndpointManagedResources" => list(managed_resource_details()),
        "protocolType" => list(any()),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "targetConfiguration" => list(),
        "targetId" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type update_gateway_target_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_harness_endpoint_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("targetVersion") => String.t() | atom()
      }

  """
  @type update_harness_endpoint_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_harness_endpoint_response() :: %{
        "endpoint" => harness_endpoint()
      }

  """
  @type update_harness_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_harness_request() :: %{
        optional("allowedTools") => list(String.t() | atom()),
        optional("authorizerConfiguration") => updated_authorizer_configuration(),
        optional("clientToken") => String.t() | atom(),
        optional("environment") => list(),
        optional("environmentArtifact") => updated_harness_environment_artifact(),
        optional("environmentVariables") => map(),
        optional("executionRoleArn") => String.t() | atom(),
        optional("hooks") => list(list()),
        optional("maxIterations") => [integer()],
        optional("maxTokens") => [integer()],
        optional("memory") => updated_harness_memory_configuration(),
        optional("model") => list(),
        optional("skills") => list(list()),
        optional("systemPrompt") => list(list()),
        optional("timeoutSeconds") => [integer()],
        optional("tools") => list(harness_tool()),
        optional("truncation") => harness_truncation_configuration()
      }

  """
  @type update_harness_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_harness_response() :: %{
        "harness" => harness()
      }

  """
  @type update_harness_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_memory_input() :: %{
        optional("addIndexedKeys") => list(indexed_key()),
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("eventExpiryDuration") => [integer()],
        optional("memoryExecutionRoleArn") => String.t() | atom(),
        optional("memoryStrategies") => modify_memory_strategies(),
        optional("namespaceKeys") => list(namespace_key_entry()),
        optional("streamDeliveryResources") => stream_delivery_resources()
      }

  """
  @type update_memory_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_memory_output() :: %{
        "memory" => memory()
      }

  """
  @type update_memory_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_oauth2_credential_provider_request() :: %{
        required("credentialProviderVendor") => list(any()),
        required("name") => String.t() | atom(),
        required("oauth2ProviderConfigInput") => list()
      }

  """
  @type update_oauth2_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_oauth2_credential_provider_response() :: %{
        "callbackUrl" => [String.t() | atom()],
        "clientSecretArn" => secret(),
        "clientSecretJsonKey" => String.t() | atom(),
        "clientSecretSource" => list(any()),
        "createdTime" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "credentialProviderVendor" => list(any()),
        "lastUpdatedTime" => [non_neg_integer()],
        "name" => String.t() | atom(),
        "oauth2ProviderConfigOutput" => list(),
        "status" => list(any())
      }

  """
  @type update_oauth2_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_online_evaluation_config_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("clusteringConfig") => clustering_config(),
        optional("dataSourceConfig") => list(),
        optional("description") => String.t() | atom(),
        optional("evaluationExecutionRoleArn") => String.t() | atom(),
        optional("evaluators") => list(list()),
        optional("executionStatus") => list(any()),
        optional("insights") => list(insight()),
        optional("outputConfig") => output_config(),
        optional("rule") => rule()
      }

  """
  @type update_online_evaluation_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_online_evaluation_config_response() :: %{
        "executionStatus" => list(any()),
        "failureReason" => [String.t() | atom()],
        "onlineEvaluationConfigArn" => String.t() | atom(),
        "onlineEvaluationConfigId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type update_online_evaluation_config_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_payment_connector_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("credentialProviderConfigurations") => list(list()),
        optional("description") => String.t() | atom(),
        optional("type") => list(any())
      }

  """
  @type update_payment_connector_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_payment_connector_response() :: %{
        "authorizationUrl" => String.t() | atom(),
        "credentialProviderConfigurations" => list(list()),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "paymentConnectorId" => String.t() | atom(),
        "paymentManagerId" => String.t() | atom(),
        "status" => list(any()),
        "type" => list(any())
      }

  """
  @type update_payment_connector_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_payment_credential_provider_request() :: %{
        required("credentialProviderVendor") => list(any()),
        required("name") => String.t() | atom(),
        required("providerConfigurationInput") => list()
      }

  """
  @type update_payment_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_payment_credential_provider_response() :: %{
        "createdTime" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "credentialProviderVendor" => list(any()),
        "lastUpdatedTime" => [non_neg_integer()],
        "name" => String.t() | atom(),
        "providerConfigurationOutput" => list()
      }

  """
  @type update_payment_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_payment_manager_request() :: %{
        optional("authorizerConfiguration") => list(),
        optional("authorizerType") => list(any()),
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("kmsKeyArn") => String.t() | atom(),
        optional("roleArn") => String.t() | atom()
      }

  """
  @type update_payment_manager_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_payment_manager_response() :: %{
        "authorizerType" => list(any()),
        "kmsKeyArn" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "paymentManagerArn" => String.t() | atom(),
        "paymentManagerId" => String.t() | atom(),
        "roleArn" => String.t() | atom(),
        "status" => list(any()),
        "workloadIdentityDetails" => workload_identity_details()
      }

  """
  @type update_payment_manager_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_policy_engine_request() :: %{
        optional("description") => updated_description(),
        optional("policyInformationProviderConfiguration") => map()
      }

  """
  @type update_policy_engine_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_policy_engine_response() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "encryptionKeyArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "policyEngineArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyInformationProviderConfiguration" => map(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type update_policy_engine_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_policy_information_provider_configuration() :: %{
        "credentialProvider" => list(),
        "url" => updated_policy_information_provider_url()
      }

  """
  @type update_policy_information_provider_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_policy_request() :: %{
        optional("definition") => list(),
        optional("description") => updated_description(),
        optional("enforcementMode") => list(any()),
        optional("validationMode") => list(any())
      }

  """
  @type update_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_policy_response() :: %{
        "createdAt" => non_neg_integer(),
        "definition" => list(),
        "description" => String.t() | atom(),
        "enforcementMode" => list(any()),
        "name" => String.t() | atom(),
        "policyArn" => String.t() | atom(),
        "policyEngineId" => String.t() | atom(),
        "policyId" => String.t() | atom(),
        "status" => list(any()),
        "statusReasons" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type update_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_registry_record_request() :: %{
        optional("description") => updated_description(),
        optional("descriptorType") => list(any()),
        optional("descriptors") => updated_descriptors(),
        optional("name") => String.t() | atom(),
        optional("recordVersion") => String.t() | atom(),
        optional("synchronizationConfiguration") => updated_synchronization_configuration(),
        optional("synchronizationType") => updated_synchronization_type(),
        optional("triggerSynchronization") => [boolean()]
      }

  """
  @type update_registry_record_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_registry_record_response() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "descriptorType" => list(any()),
        "descriptors" => descriptors(),
        "name" => String.t() | atom(),
        "recordArn" => String.t() | atom(),
        "recordId" => String.t() | atom(),
        "recordVersion" => String.t() | atom(),
        "registryArn" => String.t() | atom(),
        "status" => list(any()),
        "statusReason" => [String.t() | atom()],
        "synchronizationConfiguration" => synchronization_configuration(),
        "synchronizationType" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type update_registry_record_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_registry_record_status_request() :: %{
        required("status") => list(any()),
        required("statusReason") => [String.t() | atom()]
      }

  """
  @type update_registry_record_status_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_registry_record_status_response() :: %{
        "recordArn" => String.t() | atom(),
        "recordId" => String.t() | atom(),
        "registryArn" => String.t() | atom(),
        "status" => list(any()),
        "statusReason" => [String.t() | atom()],
        "updatedAt" => non_neg_integer()
      }

  """
  @type update_registry_record_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_registry_request() :: %{
        optional("approvalConfiguration") => updated_approval_configuration(),
        optional("authorizerConfiguration") => updated_authorizer_configuration(),
        optional("description") => updated_description(),
        optional("name") => String.t() | atom()
      }

  """
  @type update_registry_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_registry_response() :: %{
        "approvalConfiguration" => approval_configuration(),
        "authorizerConfiguration" => list(),
        "authorizerType" => list(any()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "name" => String.t() | atom(),
        "registryArn" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "status" => list(any()),
        "statusReason" => [String.t() | atom()],
        "updatedAt" => non_neg_integer()
      }

  """
  @type update_registry_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_workload_identity_request() :: %{
        optional("allowedResourceOauth2ReturnUrls") => list(String.t() | atom()),
        required("name") => String.t() | atom()
      }

  """
  @type update_workload_identity_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_workload_identity_response() :: %{
        "allowedResourceOauth2ReturnUrls" => list(String.t() | atom()),
        "createdTime" => [non_neg_integer()],
        "lastUpdatedTime" => [non_neg_integer()],
        "name" => String.t() | atom(),
        "workloadIdentityArn" => String.t() | atom()
      }

  """
  @type update_workload_identity_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_a2a_descriptor() :: %{
        "optionalValue" => a2a_descriptor()
      }

  """
  @type updated_a2a_descriptor() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_agent_skills_descriptor() :: %{
        "optionalValue" => updated_agent_skills_descriptor_fields()
      }

  """
  @type updated_agent_skills_descriptor() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_agent_skills_descriptor_fields() :: %{
        "skillDefinition" => updated_skill_definition(),
        "skillMd" => updated_skill_md_definition()
      }

  """
  @type updated_agent_skills_descriptor_fields() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_approval_configuration() :: %{
        "optionalValue" => approval_configuration()
      }

  """
  @type updated_approval_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_authorizer_configuration() :: %{
        "optionalValue" => list()
      }

  """
  @type updated_authorizer_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_custom_descriptor() :: %{
        "optionalValue" => custom_descriptor()
      }

  """
  @type updated_custom_descriptor() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_description() :: %{
        "optionalValue" => String.t() | atom()
      }

  """
  @type updated_description() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_descriptors() :: %{
        "optionalValue" => updated_descriptors_union()
      }

  """
  @type updated_descriptors() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_descriptors_union() :: %{
        "a2a" => updated_a2a_descriptor(),
        "agentSkills" => updated_agent_skills_descriptor(),
        "custom" => updated_custom_descriptor(),
        "mcp" => updated_mcp_descriptor()
      }

  """
  @type updated_descriptors_union() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_harness_environment_artifact() :: %{
        "optionalValue" => list()
      }

  """
  @type updated_harness_environment_artifact() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_harness_memory_configuration() :: %{
        "optionalValue" => list()
      }

  """
  @type updated_harness_memory_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_mcp_descriptor() :: %{
        "optionalValue" => updated_mcp_descriptor_fields()
      }

  """
  @type updated_mcp_descriptor() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_mcp_descriptor_fields() :: %{
        "server" => updated_server_definition(),
        "tools" => updated_tools_definition()
      }

  """
  @type updated_mcp_descriptor_fields() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_policy_information_provider_configuration() :: %{
        "providerConfiguration" => update_policy_information_provider_configuration()
      }

  """
  @type updated_policy_information_provider_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_policy_information_provider_url() :: %{
        "optionalValue" => String.t() | atom()
      }

  """
  @type updated_policy_information_provider_url() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_server_definition() :: %{
        "optionalValue" => server_definition()
      }

  """
  @type updated_server_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_skill_definition() :: %{
        "optionalValue" => skill_definition()
      }

  """
  @type updated_skill_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_skill_md_definition() :: %{
        "optionalValue" => skill_md_definition()
      }

  """
  @type updated_skill_md_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_synchronization_configuration() :: %{
        "optionalValue" => synchronization_configuration()
      }

  """
  @type updated_synchronization_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_synchronization_type() :: %{
        "optionalValue" => list(any())
      }

  """
  @type updated_synchronization_type() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      updated_tools_definition() :: %{
        "optionalValue" => tools_definition()
      }

  """
  @type updated_tools_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      user_preference_consolidation_override() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type user_preference_consolidation_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      user_preference_extraction_override() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type user_preference_extraction_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      user_preference_memory_strategy_input() :: %{
        "description" => String.t() | atom(),
        "memoryRecordSchema" => memory_record_schema(),
        "name" => String.t() | atom(),
        "namespaceTemplates" => list(String.t() | atom()),
        "namespaces" => list(String.t() | atom()),
        "recordExpirySpecification" => list()
      }

  """
  @type user_preference_memory_strategy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      user_preference_override_configuration_input() :: %{
        "consolidation" => user_preference_override_consolidation_configuration_input(),
        "extraction" => user_preference_override_extraction_configuration_input()
      }

  """
  @type user_preference_override_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      user_preference_override_consolidation_configuration_input() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type user_preference_override_consolidation_configuration_input() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      user_preference_override_extraction_configuration_input() :: %{
        "appendToPrompt" => String.t() | atom(),
        "modelId" => [String.t() | atom()]
      }

  """
  @type user_preference_override_extraction_configuration_input() :: %{
          (String.t() | atom()) => any()
        }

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

  @typedoc """

  ## Example:

      version_created_by_source() :: %{
        "arn" => [String.t() | atom()],
        "name" => [String.t() | atom()]
      }

  """
  @type version_created_by_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      version_filter() :: %{
        "branchName" => String.t() | atom(),
        "createdByName" => [String.t() | atom()],
        "latestPerBranch" => [boolean()]
      }

  """
  @type version_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      version_lineage_metadata() :: %{
        "branchName" => String.t() | atom(),
        "commitMessage" => [String.t() | atom()],
        "createdBy" => version_created_by_source(),
        "parentVersionIds" => list(String.t() | atom())
      }

  """
  @type version_lineage_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vpc_config() :: %{
        "requireServiceS3Endpoint" => [boolean()],
        "securityGroups" => list(String.t() | atom()),
        "subnets" => list(String.t() | atom())
      }

  """
  @type vpc_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vpc_configuration() :: %{
        "securityGroups" => list(String.t() | atom()),
        "subnets" => list(String.t() | atom())
      }

  """
  @type vpc_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      waf_configuration() :: %{
        "failureMode" => list(any())
      }

  """
  @type waf_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      weighted_override() :: %{
        "trafficSplit" => list(traffic_split_entry())
      }

  """
  @type weighted_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      weighted_route() :: %{
        "trafficSplit" => list(target_traffic_split_entry())
      }

  """
  @type weighted_route() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      workload_identity_details() :: %{
        "workloadIdentityArn" => String.t() | atom()
      }

  """
  @type workload_identity_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      workload_identity_type() :: %{
        "name" => String.t() | atom(),
        "workloadIdentityArn" => String.t() | atom()
      }

  """
  @type workload_identity_type() :: %{(String.t() | atom()) => any()}

  @type add_dataset_examples_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type batch_put_gateway_rate_limits_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_agent_runtime_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_agent_runtime_endpoint_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_api_key_credential_provider_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | resource_limit_exceeded_exception()
          | internal_server_exception()
          | encryption_failure()
          | decryption_failure()
          | conflict_exception()
          | access_denied_exception()

  @type create_browser_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_browser_profile_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_capacity_provider_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | retryable_conflict_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_code_interpreter_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_configuration_bundle_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_consent_portal_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_dataset_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_dataset_version_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_evaluator_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_gateway_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_gateway_rate_limit_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_gateway_rule_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_gateway_target_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_harness_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_harness_endpoint_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_memory_errors() ::
          validation_exception()
          | throttled_exception()
          | service_quota_exceeded_exception()
          | service_exception()
          | resource_not_found_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_oauth2_credential_provider_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | resource_limit_exceeded_exception()
          | internal_server_exception()
          | encryption_failure()
          | decryption_failure()
          | conflict_exception()
          | access_denied_exception()

  @type create_online_evaluation_config_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_payment_connector_errors() ::
          validation_exception()
          | throttling_exception()
          | subscription_required_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_payment_credential_provider_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | resource_limit_exceeded_exception()
          | internal_server_exception()
          | encryption_failure()
          | decryption_failure()
          | conflict_exception()
          | access_denied_exception()

  @type create_payment_manager_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_policy_engine_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_registry_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_registry_record_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_workload_identity_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_agent_runtime_errors() ::
          throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_agent_runtime_endpoint_errors() ::
          throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_api_key_credential_provider_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_browser_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_browser_profile_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_capacity_provider_errors() ::
          validation_exception()
          | throttling_exception()
          | retryable_conflict_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_code_interpreter_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_configuration_bundle_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_consent_portal_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_dataset_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_dataset_examples_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_evaluator_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_gateway_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_gateway_rate_limit_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_gateway_rule_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_gateway_target_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_harness_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_harness_endpoint_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_memory_errors() ::
          validation_exception()
          | throttled_exception()
          | service_exception()
          | resource_not_found_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_oauth2_credential_provider_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_online_evaluation_config_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_payment_connector_errors() ::
          throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_payment_credential_provider_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_payment_manager_errors() ::
          throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_policy_engine_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_registry_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_registry_record_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_workload_identity_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_agent_insight_store_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_agent_runtime_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_agent_runtime_endpoint_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_api_key_credential_provider_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | decryption_failure()
          | access_denied_exception()

  @type get_browser_errors() ::
          throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_browser_profile_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_capacity_provider_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_code_interpreter_errors() ::
          throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_configuration_bundle_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_configuration_bundle_version_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_consent_portal_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_dataset_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_evaluator_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_gateway_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_gateway_rate_limit_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_gateway_rule_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_gateway_target_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_harness_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_harness_endpoint_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_memory_errors() ::
          validation_exception()
          | throttled_exception()
          | service_exception()
          | resource_not_found_exception()
          | access_denied_exception()

  @type get_oauth2_credential_provider_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | decryption_failure()
          | access_denied_exception()

  @type get_online_evaluation_config_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_payment_connector_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_payment_credential_provider_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | decryption_failure()
          | access_denied_exception()

  @type get_payment_manager_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_policy_engine_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_policy_engine_summary_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_policy_generation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_policy_generation_summary_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_policy_summary_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_registry_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_registry_record_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_token_vault_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_workload_identity_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_agent_insight_stores_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_agent_runtime_endpoints_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_agent_runtime_versions_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_agent_runtime_versions_by_capacity_provider_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_agent_runtimes_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_api_key_credential_providers_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_browser_profiles_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_browsers_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_capacity_providers_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_code_interpreters_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_configuration_bundle_versions_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_configuration_bundles_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_consent_portals_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_dataset_examples_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type list_dataset_versions_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_datasets_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_evaluators_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_gateway_rate_limits_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_gateway_rules_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_gateway_targets_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_gateways_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_harness_endpoints_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_harness_versions_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_harnesses_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_memories_errors() ::
          validation_exception()
          | throttled_exception()
          | service_exception()
          | resource_not_found_exception()
          | access_denied_exception()

  @type list_oauth2_credential_providers_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_online_evaluation_configs_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_payment_connectors_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_payment_credential_providers_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_payment_managers_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_policies_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_policy_engine_summaries_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_policy_engines_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_policy_generation_assets_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_policy_generation_summaries_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_policy_generations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_policy_summaries_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_registries_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_registry_records_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type list_tags_for_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_workload_identities_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type put_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type reset_token_vault_key_material_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type rotate_payment_connector_credentials_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type set_token_vault_cm_k_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | concurrent_modification_exception()
          | access_denied_exception()

  @type start_policy_generation_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type submit_registry_record_for_approval_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type synchronize_gateway_targets_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type tag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type untag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type update_agent_insight_store_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_agent_runtime_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_agent_runtime_endpoint_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_api_key_credential_provider_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | encryption_failure()
          | decryption_failure()
          | conflict_exception()
          | access_denied_exception()

  @type update_capacity_provider_errors() ::
          validation_exception()
          | throttling_exception()
          | retryable_conflict_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_configuration_bundle_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_consent_portal_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_dataset_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_dataset_examples_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_evaluator_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_gateway_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_gateway_rate_limit_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_gateway_rule_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_gateway_target_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_harness_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_harness_endpoint_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_memory_errors() ::
          validation_exception()
          | throttled_exception()
          | service_quota_exceeded_exception()
          | service_exception()
          | resource_not_found_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_oauth2_credential_provider_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | encryption_failure()
          | decryption_failure()
          | conflict_exception()
          | access_denied_exception()

  @type update_online_evaluation_config_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_payment_connector_errors() ::
          validation_exception()
          | throttling_exception()
          | subscription_required_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_payment_credential_provider_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | encryption_failure()
          | decryption_failure()
          | conflict_exception()
          | access_denied_exception()

  @type update_payment_manager_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_policy_engine_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_registry_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_registry_record_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_registry_record_status_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_workload_identity_errors() ::
          validation_exception()
          | unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2023-06-05",
      content_type: "application/json",
      credential_scope: nil,
      endpoint_prefix: "bedrock-agentcore-control",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "Bedrock AgentCore Control",
      signature_version: "v4",
      signing_name: "bedrock-agentcore",
      target_prefix: nil
    }
  end

  @doc """
  Adds examples to the dataset's DRAFT.

  All examples are validated against the dataset's schema type before any writes
  occur. If any example fails validation, the entire batch is rejected
  (all-or-nothing semantics).
  """
  @spec add_dataset_examples(map(), String.t() | atom(), add_dataset_examples_request(), list()) ::
          {:ok, add_dataset_examples_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, add_dataset_examples_errors()}
  def add_dataset_examples(%Client{} = client, dataset_id, input, options \\ []) do
    url_path = "/datasets/#{AWS.Util.encode_uri(dataset_id)}/examples/add"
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
  Atomically creates or updates multiple rate limits for a gateway.

  The operation updates existing limits with matching keys and creates new limits
  for new keys. If the operation fails, the service applies no changes. Retry the
  request after resolving the issue.
  """
  @spec batch_put_gateway_rate_limits(
          map(),
          String.t() | atom(),
          batch_put_gateway_rate_limits_request(),
          list()
        ) ::
          {:ok, batch_put_gateway_rate_limits_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_put_gateway_rate_limits_errors()}
  def batch_put_gateway_rate_limits(%Client{} = client, gateway_identifier, input, options \\ []) do
    url_path = "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/rate-limits/batch"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Creates an Amazon Bedrock AgentCore Runtime.
  """
  @spec create_agent_runtime(map(), create_agent_runtime_request(), list()) ::
          {:ok, create_agent_runtime_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_agent_runtime_errors()}
  def create_agent_runtime(%Client{} = client, input, options \\ []) do
    url_path = "/runtimes/"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Creates an AgentCore Runtime endpoint.
  """
  @spec create_agent_runtime_endpoint(
          map(),
          String.t() | atom(),
          create_agent_runtime_endpoint_request(),
          list()
        ) ::
          {:ok, create_agent_runtime_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_agent_runtime_endpoint_errors()}
  def create_agent_runtime_endpoint(%Client{} = client, agent_runtime_id, input, options \\ []) do
    url_path = "/runtimes/#{AWS.Util.encode_uri(agent_runtime_id)}/runtime-endpoints/"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Creates a new API key credential provider.
  """
  @spec create_api_key_credential_provider(
          map(),
          create_api_key_credential_provider_request(),
          list()
        ) ::
          {:ok, create_api_key_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_api_key_credential_provider_errors()}
  def create_api_key_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/identities/CreateApiKeyCredentialProvider"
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
      201
    )
  end

  @doc """
  Creates a custom browser.
  """
  @spec create_browser(map(), create_browser_request(), list()) ::
          {:ok, create_browser_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_browser_errors()}
  def create_browser(%Client{} = client, input, options \\ []) do
    url_path = "/browsers"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Creates a browser profile in Amazon Bedrock AgentCore.

  A browser profile stores persistent browser data such as cookies, local storage,
  session storage, and browsing history that can be saved from browser sessions
  and reused in subsequent sessions.
  """
  @spec create_browser_profile(map(), create_browser_profile_request(), list()) ::
          {:ok, create_browser_profile_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_browser_profile_errors()}
  def create_browser_profile(%Client{} = client, input, options \\ []) do
    url_path = "/browser-profiles"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Creates a capacity provider.

  A capacity provider defines the Amazon EC2 infrastructure for AgentCore Runtime,
  including the operating system, allowed instance types, networking, and storage.
  It also specifies the IAM permissions that AgentCore uses to manage those
  instances.

  The capacity provider name must be unique within your account. After you create
  the capacity provider, it enters a `CREATING` state and transitions to `READY`
  when it is available for use.
  """
  @spec create_capacity_provider(map(), create_capacity_provider_input(), list()) ::
          {:ok, create_capacity_provider_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_capacity_provider_errors()}
  def create_capacity_provider(%Client{} = client, input, options \\ []) do
    url_path = "/capacity-providers"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Creates a custom code interpreter.
  """
  @spec create_code_interpreter(map(), create_code_interpreter_request(), list()) ::
          {:ok, create_code_interpreter_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_code_interpreter_errors()}
  def create_code_interpreter(%Client{} = client, input, options \\ []) do
    url_path = "/code-interpreters"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Creates a new configuration bundle resource.

  A configuration bundle stores versioned component configurations for agent
  evaluation workflows.
  """
  @spec create_configuration_bundle(map(), create_configuration_bundle_request(), list()) ::
          {:ok, create_configuration_bundle_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_configuration_bundle_errors()}
  def create_configuration_bundle(%Client{} = client, input, options \\ []) do
    url_path = "/configuration-bundles/create"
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
      201
    )
  end

  @doc """
  Creates a new consent portal.
  """
  @spec create_consent_portal(map(), create_consent_portal_request(), list()) ::
          {:ok, create_consent_portal_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_consent_portal_errors()}
  def create_consent_portal(%Client{} = client, input, options \\ []) do
    url_path = "/identities/CreateConsentPortal"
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
  Creates a new dataset resource asynchronously.

  Returns immediately with status CREATING. Poll `GetDataset` until status
  transitions to ACTIVE or CREATE_FAILED.
  """
  @spec create_dataset(map(), create_dataset_request(), list()) ::
          {:ok, create_dataset_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_dataset_errors()}
  def create_dataset(%Client{} = client, input, options \\ []) do
    url_path = "/datasets"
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
  Publishes the current DRAFT as a new numbered version.

  The DRAFT is preserved and remains editable after publishing. Returns
  immediately with status UPDATING. Poll `GetDataset` until status transitions to
  ACTIVE or UPDATE_FAILED.
  """
  @spec create_dataset_version(
          map(),
          String.t() | atom(),
          create_dataset_version_request(),
          list()
        ) ::
          {:ok, create_dataset_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_dataset_version_errors()}
  def create_dataset_version(%Client{} = client, dataset_id, input, options \\ []) do
    url_path = "/datasets/#{AWS.Util.encode_uri(dataset_id)}/versions"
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
  Creates a custom evaluator for agent quality assessment.

  Custom evaluators can use either LLM-as-a-Judge configurations with user-defined
  prompts, rating scales, and model settings, or code-based configurations with
  customer-managed Lambda functions to evaluate agent performance at tool call,
  trace, or session levels.
  """
  @spec create_evaluator(map(), create_evaluator_request(), list()) ::
          {:ok, create_evaluator_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_evaluator_errors()}
  def create_evaluator(%Client{} = client, input, options \\ []) do
    url_path = "/evaluators/create"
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
  Creates a gateway for Amazon Bedrock Agent.

  A gateway serves as an integration point between your agent and external
  services.

  If you specify `CUSTOM_JWT` as the `authorizerType`, you must provide an
  `authorizerConfiguration`.
  """
  @spec create_gateway(map(), create_gateway_request(), list()) ::
          {:ok, create_gateway_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_gateway_errors()}
  def create_gateway(%Client{} = client, input, options \\ []) do
    url_path = "/gateways/"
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
  Creates a rate limit for a gateway.

  Rate limits define throttling rules for each dimension that control request
  rates, token consumption rates, and concurrent connections through the gateway.
  """
  @spec create_gateway_rate_limit(
          map(),
          String.t() | atom(),
          create_gateway_rate_limit_request(),
          list()
        ) ::
          {:ok, create_gateway_rate_limit_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_gateway_rate_limit_errors()}
  def create_gateway_rate_limit(%Client{} = client, gateway_identifier, input, options \\ []) do
    url_path = "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/rate-limits"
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
      201
    )
  end

  @doc """
  Creates a rule for a gateway.

  Rules define conditions and actions that control how requests are routed and
  processed through the gateway, including principal-based access control and
  path-based routing.
  """
  @spec create_gateway_rule(map(), String.t() | atom(), create_gateway_rule_request(), list()) ::
          {:ok, create_gateway_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_gateway_rule_errors()}
  def create_gateway_rule(%Client{} = client, gateway_identifier, input, options \\ []) do
    url_path = "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/rules"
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
  Creates a target for a gateway.

  A target defines an endpoint that the gateway can connect to.
  """
  @spec create_gateway_target(map(), String.t() | atom(), create_gateway_target_request(), list()) ::
          {:ok, create_gateway_target_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_gateway_target_errors()}
  def create_gateway_target(%Client{} = client, gateway_identifier, input, options \\ []) do
    url_path = "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/targets/"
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
  Operation to create a harness.
  """
  @spec create_harness(map(), create_harness_request(), list()) ::
          {:ok, create_harness_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_harness_errors()}
  def create_harness(%Client{} = client, input, options \\ []) do
    url_path = "/harnesses"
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
      201
    )
  end

  @doc """
  Operation to create a harness endpoint.
  """
  @spec create_harness_endpoint(
          map(),
          String.t() | atom(),
          create_harness_endpoint_request(),
          list()
        ) ::
          {:ok, create_harness_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_harness_endpoint_errors()}
  def create_harness_endpoint(%Client{} = client, harness_id, input, options \\ []) do
    url_path = "/harnesses/#{AWS.Util.encode_uri(harness_id)}/endpoints"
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
      201
    )
  end

  @doc """
  Creates a new Amazon Bedrock AgentCore Memory resource.
  """
  @spec create_memory(map(), create_memory_input(), list()) ::
          {:ok, create_memory_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_memory_errors()}
  def create_memory(%Client{} = client, input, options \\ []) do
    url_path = "/memories/create"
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
  Creates a new OAuth2 credential provider.
  """
  @spec create_oauth2_credential_provider(
          map(),
          create_oauth2_credential_provider_request(),
          list()
        ) ::
          {:ok, create_oauth2_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_oauth2_credential_provider_errors()}
  def create_oauth2_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/identities/CreateOauth2CredentialProvider"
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
      201
    )
  end

  @doc """
  Creates an online evaluation configuration for continuous monitoring of agent
  performance.

  Online evaluation automatically samples live traffic from CloudWatch logs at
  specified rates and applies evaluators to assess agent quality in production.
  """
  @spec create_online_evaluation_config(map(), create_online_evaluation_config_request(), list()) ::
          {:ok, create_online_evaluation_config_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_online_evaluation_config_errors()}
  def create_online_evaluation_config(%Client{} = client, input, options \\ []) do
    url_path = "/online-evaluation-configs/create"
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
  Creates a new payment connector for a payment manager.

  A payment connector integrates with a supported payment provider to enable
  payment processing capabilities.
  """
  @spec create_payment_connector(
          map(),
          String.t() | atom(),
          create_payment_connector_request(),
          list()
        ) ::
          {:ok, create_payment_connector_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_payment_connector_errors()}
  def create_payment_connector(%Client{} = client, payment_manager_id, input, options \\ []) do
    url_path = "/payments/managers/#{AWS.Util.encode_uri(payment_manager_id)}/connectors"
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
  Creates a new payment credential provider for storing authentication credentials
  used by payment connectors to communicate with external payment providers.
  """
  @spec create_payment_credential_provider(
          map(),
          create_payment_credential_provider_request(),
          list()
        ) ::
          {:ok, create_payment_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_payment_credential_provider_errors()}
  def create_payment_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/identities/CreatePaymentCredentialProvider"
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
      201
    )
  end

  @doc """
  Creates a new payment manager in your Amazon Web Services account.

  A payment manager serves as the top-level resource for managing payment
  processing capabilities, including payment connectors that integrate with
  supported payment providers.

  If you specify `CUSTOM_JWT` as the `authorizerType`, you must provide an
  `authorizerConfiguration`.
  """
  @spec create_payment_manager(map(), create_payment_manager_request(), list()) ::
          {:ok, create_payment_manager_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_payment_manager_errors()}
  def create_payment_manager(%Client{} = client, input, options \\ []) do
    url_path = "/payments/managers"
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
  Creates a policy within the AgentCore Policy system.

  Policies provide real-time, deterministic control over agentic interactions with
  AgentCore Gateway. Using Cedar or Dogwood, you can define fine-grained policies
  that specify which interactions with Gateway tools are permitted based on input
  parameters and OAuth claims, ensuring agents operate within defined boundaries
  and business rules. The policy is validated during creation against the Cedar
  schema generated from the Gateway's tools' input schemas, which defines the
  available tools, their parameters, and expected data types. This is an
  asynchronous operation. Use the
  [GetPolicy](https://docs.aws.amazon.com/bedrock-agentcore-control/latest/APIReference/API_GetPolicy.html) operation to poll the `status` field to track completion.

  If the new policy is a temporal policy, creating it invalidates the policy
  engine's active temporal sessions. For more information about temporal policy
  sessions, see [session-based temporal
  policies](https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/policy-session-based-temporal.html).
  The policy engine returns an HTTP 409 `ConflictException` to in-flight sessions.
  To resume, you must start a new session with a new session ID.
  """
  @spec create_policy(map(), String.t() | atom(), create_policy_request(), list()) ::
          {:ok, create_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_policy_errors()}
  def create_policy(%Client{} = client, policy_engine_id, input, options \\ []) do
    url_path = "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policies"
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
  Creates a new policy engine within the AgentCore Policy system.

  A policy engine is a collection of policies that evaluates and authorizes agent
  tool calls. When associated with Gateways (each Gateway can be associated with
  at most one policy engine, but multiple Gateways can be associated with the same
  engine), the policy engine intercepts all agent requests and determines whether
  to allow or deny each action based on the defined policies. This is an
  asynchronous operation. Use the
  [GetPolicyEngine](https://docs.aws.amazon.com/bedrock-agentcore-control/latest/APIReference/API_GetPolicyEngine.html)
  operation to poll the `status` field to track completion.
  """
  @spec create_policy_engine(map(), create_policy_engine_request(), list()) ::
          {:ok, create_policy_engine_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_policy_engine_errors()}
  def create_policy_engine(%Client{} = client, input, options \\ []) do
    url_path = "/policy-engines"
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
  Creates a new registry in your Amazon Web Services account.

  A registry serves as a centralized catalog for organizing and managing registry
  records, including MCP servers, A2A agents, agent skills, and custom resource
  types.

  If you specify `CUSTOM_JWT` as the `authorizerType`, you must provide an
  `authorizerConfiguration`.
  """
  @spec create_registry(map(), create_registry_request(), list()) ::
          {:ok, create_registry_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_registry_errors()}
  def create_registry(%Client{} = client, input, options \\ []) do
    url_path = "/registries"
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
  Creates a new registry record within the specified registry.

  A registry record represents an individual AI resource's metadata in the
  registry. This could be an MCP server (and associated tools), A2A agent, agent
  skill, or a custom resource with a custom schema.

  The record is processed asynchronously and returns HTTP 202 Accepted.
  """
  @spec create_registry_record(
          map(),
          String.t() | atom(),
          create_registry_record_request(),
          list()
        ) ::
          {:ok, create_registry_record_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_registry_record_errors()}
  def create_registry_record(%Client{} = client, registry_id, input, options \\ []) do
    url_path = "/registries/#{AWS.Util.encode_uri(registry_id)}/records"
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
  Creates a new workload identity.
  """
  @spec create_workload_identity(map(), create_workload_identity_request(), list()) ::
          {:ok, create_workload_identity_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_workload_identity_errors()}
  def create_workload_identity(%Client{} = client, input, options \\ []) do
    url_path = "/identities/CreateWorkloadIdentity"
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
      201
    )
  end

  @doc """
  Deletes an Amazon Bedrock AgentCore Runtime, or a single version of an AgentCore
  Runtime when you provide the version qualifier.
  """
  @spec delete_agent_runtime(map(), String.t() | atom(), delete_agent_runtime_request(), list()) ::
          {:ok, delete_agent_runtime_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_agent_runtime_errors()}
  def delete_agent_runtime(%Client{} = client, agent_runtime_id, input, options \\ []) do
    url_path = "/runtimes/#{AWS.Util.encode_uri(agent_runtime_id)}/"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"agentRuntimeVersion", "version"},
        {"clientToken", "clientToken"}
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
      202
    )
  end

  @doc """
  Deletes an AgentCore Runtime endpoint.
  """
  @spec delete_agent_runtime_endpoint(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_agent_runtime_endpoint_request(),
          list()
        ) ::
          {:ok, delete_agent_runtime_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_agent_runtime_endpoint_errors()}
  def delete_agent_runtime_endpoint(
        %Client{} = client,
        agent_runtime_id,
        endpoint_name,
        input,
        options \\ []
      ) do
    url_path =
      "/runtimes/#{AWS.Util.encode_uri(agent_runtime_id)}/runtime-endpoints/#{AWS.Util.encode_uri(endpoint_name)}/"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "clientToken"}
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
      202
    )
  end

  @doc """
  Deletes an API key credential provider.
  """
  @spec delete_api_key_credential_provider(
          map(),
          delete_api_key_credential_provider_request(),
          list()
        ) ::
          {:ok, delete_api_key_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_api_key_credential_provider_errors()}
  def delete_api_key_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/identities/DeleteApiKeyCredentialProvider"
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
      204
    )
  end

  @doc """
  Deletes a custom browser.
  """
  @spec delete_browser(map(), String.t() | atom(), delete_browser_request(), list()) ::
          {:ok, delete_browser_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_browser_errors()}
  def delete_browser(%Client{} = client, browser_id, input, options \\ []) do
    url_path = "/browsers/#{AWS.Util.encode_uri(browser_id)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "clientToken"}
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
      202
    )
  end

  @doc """
  Deletes a browser profile.
  """
  @spec delete_browser_profile(
          map(),
          String.t() | atom(),
          delete_browser_profile_request(),
          list()
        ) ::
          {:ok, delete_browser_profile_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_browser_profile_errors()}
  def delete_browser_profile(%Client{} = client, profile_id, input, options \\ []) do
    url_path = "/browser-profiles/#{AWS.Util.encode_uri(profile_id)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "clientToken"}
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
  Deletes a capacity provider.

  Before you delete a capacity provider, disassociate all agent runtimes and
  runtime versions that reference it. If any references remain, the operation
  fails.
  """
  @spec delete_capacity_provider(
          map(),
          String.t() | atom(),
          delete_capacity_provider_input(),
          list()
        ) ::
          {:ok, delete_capacity_provider_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_capacity_provider_errors()}
  def delete_capacity_provider(%Client{} = client, capacity_provider_id, input, options \\ []) do
    url_path = "/capacity-providers/#{AWS.Util.encode_uri(capacity_provider_id)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "clientToken"}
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
      202
    )
  end

  @doc """
  Deletes a custom code interpreter.
  """
  @spec delete_code_interpreter(
          map(),
          String.t() | atom(),
          delete_code_interpreter_request(),
          list()
        ) ::
          {:ok, delete_code_interpreter_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_code_interpreter_errors()}
  def delete_code_interpreter(%Client{} = client, code_interpreter_id, input, options \\ []) do
    url_path = "/code-interpreters/#{AWS.Util.encode_uri(code_interpreter_id)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "clientToken"}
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
      202
    )
  end

  @doc """
  Deletes a configuration bundle and all of its versions.
  """
  @spec delete_configuration_bundle(
          map(),
          String.t() | atom(),
          delete_configuration_bundle_request(),
          list()
        ) ::
          {:ok, delete_configuration_bundle_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_configuration_bundle_errors()}
  def delete_configuration_bundle(%Client{} = client, bundle_id, input, options \\ []) do
    url_path = "/configuration-bundles/#{AWS.Util.encode_uri(bundle_id)}"
    headers = []
    custom_headers = []
    query_params = []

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
      202
    )
  end

  @doc """
  Deletes a consent portal.
  """
  @spec delete_consent_portal(map(), delete_consent_portal_request(), list()) ::
          {:ok, delete_consent_portal_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_consent_portal_errors()}
  def delete_consent_portal(%Client{} = client, input, options \\ []) do
    url_path = "/identities/DeleteConsentPortal"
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
      204
    )
  end

  @doc """
  Deletes a dataset version or an entire dataset asynchronously.

  If `datasetVersion` is absent, deletes all versions and the dataset record
  itself. If provided, deletes only that specific version.
  """
  @spec delete_dataset(map(), String.t() | atom(), delete_dataset_request(), list()) ::
          {:ok, delete_dataset_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_dataset_errors()}
  def delete_dataset(%Client{} = client, dataset_id, input, options \\ []) do
    url_path = "/datasets/#{AWS.Util.encode_uri(dataset_id)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"datasetVersion", "datasetVersion"}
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
      202
    )
  end

  @doc """
  Deletes specific examples by ID from DRAFT.

  All example IDs are validated before any deletes occur. If any ID does not exist
  in DRAFT, the entire batch is rejected (all-or-nothing semantics).
  """
  @spec delete_dataset_examples(
          map(),
          String.t() | atom(),
          delete_dataset_examples_request(),
          list()
        ) ::
          {:ok, delete_dataset_examples_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_dataset_examples_errors()}
  def delete_dataset_examples(%Client{} = client, dataset_id, input, options \\ []) do
    url_path = "/datasets/#{AWS.Util.encode_uri(dataset_id)}/examples/delete"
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
  Deletes a custom evaluator.

  Builtin evaluators cannot be deleted. The evaluator must not be referenced by
  any active online evaluation configurations.
  """
  @spec delete_evaluator(map(), String.t() | atom(), delete_evaluator_request(), list()) ::
          {:ok, delete_evaluator_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_evaluator_errors()}
  def delete_evaluator(%Client{} = client, evaluator_id, input, options \\ []) do
    url_path = "/evaluators/#{AWS.Util.encode_uri(evaluator_id)}"
    headers = []
    custom_headers = []
    query_params = []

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
      202
    )
  end

  @doc """
  Deletes a gateway.
  """
  @spec delete_gateway(map(), String.t() | atom(), delete_gateway_request(), list()) ::
          {:ok, delete_gateway_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_gateway_errors()}
  def delete_gateway(%Client{} = client, gateway_identifier, input, options \\ []) do
    url_path = "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/"
    headers = []
    custom_headers = []
    query_params = []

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
      202
    )
  end

  @doc """
  Deletes a gateway rate limit.
  """
  @spec delete_gateway_rate_limit(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_gateway_rate_limit_request(),
          list()
        ) ::
          {:ok, delete_gateway_rate_limit_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_gateway_rate_limit_errors()}
  def delete_gateway_rate_limit(
        %Client{} = client,
        gateway_identifier,
        rate_limit_id,
        input,
        options \\ []
      ) do
    url_path =
      "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/rate-limits/#{AWS.Util.encode_uri(rate_limit_id)}"

    headers = []
    custom_headers = []
    query_params = []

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
  Deletes a gateway rule.
  """
  @spec delete_gateway_rule(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_gateway_rule_request(),
          list()
        ) ::
          {:ok, delete_gateway_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_gateway_rule_errors()}
  def delete_gateway_rule(%Client{} = client, gateway_identifier, rule_id, input, options \\ []) do
    url_path =
      "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/rules/#{AWS.Util.encode_uri(rule_id)}"

    headers = []
    custom_headers = []
    query_params = []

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
      202
    )
  end

  @doc """
  Deletes a gateway target.

  You cannot delete a target that is in a pending authorization state
  (`CREATE_PENDING_AUTH`, `UPDATE_PENDING_AUTH`, or `SYNCHRONIZE_PENDING_AUTH`).
  Wait for the authorization to complete or fail before deleting the target.
  """
  @spec delete_gateway_target(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_gateway_target_request(),
          list()
        ) ::
          {:ok, delete_gateway_target_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_gateway_target_errors()}
  def delete_gateway_target(
        %Client{} = client,
        gateway_identifier,
        target_id,
        input,
        options \\ []
      ) do
    url_path =
      "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/targets/#{AWS.Util.encode_uri(target_id)}/"

    headers = []
    custom_headers = []
    query_params = []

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
      202
    )
  end

  @doc """
  Operation to delete a Harness.
  """
  @spec delete_harness(map(), String.t() | atom(), delete_harness_request(), list()) ::
          {:ok, delete_harness_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_harness_errors()}
  def delete_harness(%Client{} = client, harness_id, input, options \\ []) do
    url_path = "/harnesses/#{AWS.Util.encode_uri(harness_id)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "clientToken"},
        {"deleteManagedMemory", "deleteManagedMemory"}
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
  Operation to delete a harness endpoint.
  """
  @spec delete_harness_endpoint(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_harness_endpoint_request(),
          list()
        ) ::
          {:ok, delete_harness_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_harness_endpoint_errors()}
  def delete_harness_endpoint(%Client{} = client, endpoint_name, harness_id, input, options \\ []) do
    url_path =
      "/harnesses/#{AWS.Util.encode_uri(harness_id)}/endpoints/#{AWS.Util.encode_uri(endpoint_name)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "clientToken"}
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
  Deletes an Amazon Bedrock AgentCore Memory resource.

  When you delete a memory resource, it is permanently removed.
  """
  @spec delete_memory(map(), String.t() | atom(), delete_memory_input(), list()) ::
          {:ok, delete_memory_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_memory_errors()}
  def delete_memory(%Client{} = client, memory_id, input, options \\ []) do
    url_path = "/memories/#{AWS.Util.encode_uri(memory_id)}/delete"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "clientToken"}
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
      202
    )
  end

  @doc """
  Deletes an OAuth2 credential provider.
  """
  @spec delete_oauth2_credential_provider(
          map(),
          delete_oauth2_credential_provider_request(),
          list()
        ) ::
          {:ok, delete_oauth2_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_oauth2_credential_provider_errors()}
  def delete_oauth2_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/identities/DeleteOauth2CredentialProvider"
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
      204
    )
  end

  @doc """
  Deletes an online evaluation configuration and stops any ongoing evaluation
  processes associated with it.
  """
  @spec delete_online_evaluation_config(
          map(),
          String.t() | atom(),
          delete_online_evaluation_config_request(),
          list()
        ) ::
          {:ok, delete_online_evaluation_config_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_online_evaluation_config_errors()}
  def delete_online_evaluation_config(
        %Client{} = client,
        online_evaluation_config_id,
        input,
        options \\ []
      ) do
    url_path = "/online-evaluation-configs/#{AWS.Util.encode_uri(online_evaluation_config_id)}"
    headers = []
    custom_headers = []
    query_params = []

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
      202
    )
  end

  @doc """
  Deletes a payment connector.
  """
  @spec delete_payment_connector(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_payment_connector_request(),
          list()
        ) ::
          {:ok, delete_payment_connector_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_payment_connector_errors()}
  def delete_payment_connector(
        %Client{} = client,
        payment_connector_id,
        payment_manager_id,
        input,
        options \\ []
      ) do
    url_path =
      "/payments/managers/#{AWS.Util.encode_uri(payment_manager_id)}/connectors/#{AWS.Util.encode_uri(payment_connector_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "clientToken"}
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
      202
    )
  end

  @doc """
  Deletes a payment credential provider and its associated stored credentials.
  """
  @spec delete_payment_credential_provider(
          map(),
          delete_payment_credential_provider_request(),
          list()
        ) ::
          {:ok, delete_payment_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_payment_credential_provider_errors()}
  def delete_payment_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/identities/DeletePaymentCredentialProvider"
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
      204
    )
  end

  @doc """
  Deletes a payment manager.

  All payment connectors associated with the payment manager must be deleted
  before the payment manager can be deleted. This operation initiates the deletion
  process asynchronously.
  """
  @spec delete_payment_manager(
          map(),
          String.t() | atom(),
          delete_payment_manager_request(),
          list()
        ) ::
          {:ok, delete_payment_manager_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_payment_manager_errors()}
  def delete_payment_manager(%Client{} = client, payment_manager_id, input, options \\ []) do
    url_path = "/payments/managers/#{AWS.Util.encode_uri(payment_manager_id)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "clientToken"}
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
      202
    )
  end

  @doc """
  Deletes an existing policy from the AgentCore Policy system.

  Once deleted, the policy can no longer be used for agent behavior control and
  all references to it become invalid. This is an asynchronous operation. Use the
  `GetPolicy` operation to poll the `status` field to track completion.
  """
  @spec delete_policy(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_policy_request(),
          list()
        ) ::
          {:ok, delete_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_policy_errors()}
  def delete_policy(%Client{} = client, policy_engine_id, policy_id, input, options \\ []) do
    url_path =
      "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policies/#{AWS.Util.encode_uri(policy_id)}"

    headers = []
    custom_headers = []
    query_params = []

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
      202
    )
  end

  @doc """
  Deletes an existing policy engine from the AgentCore Policy system.

  The policy engine must not have any associated policies before deletion. Once
  deleted, the policy engine and all its configurations become unavailable for
  policy management and evaluation. This is an asynchronous operation. Use the
  `GetPolicyEngine` operation to poll the `status` field to track completion.
  """
  @spec delete_policy_engine(map(), String.t() | atom(), delete_policy_engine_request(), list()) ::
          {:ok, delete_policy_engine_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_policy_engine_errors()}
  def delete_policy_engine(%Client{} = client, policy_engine_id, input, options \\ []) do
    url_path = "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}"
    headers = []
    custom_headers = []
    query_params = []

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
      202
    )
  end

  @doc """
  Deletes a registry.

  The registry must contain zero records before it can be deleted. This operation
  initiates the deletion process asynchronously.
  """
  @spec delete_registry(map(), String.t() | atom(), delete_registry_request(), list()) ::
          {:ok, delete_registry_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_registry_errors()}
  def delete_registry(%Client{} = client, registry_id, input, options \\ []) do
    url_path = "/registries/#{AWS.Util.encode_uri(registry_id)}"
    headers = []
    custom_headers = []
    query_params = []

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
      202
    )
  end

  @doc """
  Deletes a registry record.

  The record's status transitions to `DELETING` and the record is removed
  asynchronously.
  """
  @spec delete_registry_record(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_registry_record_request(),
          list()
        ) ::
          {:ok, delete_registry_record_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_registry_record_errors()}
  def delete_registry_record(%Client{} = client, record_id, registry_id, input, options \\ []) do
    url_path =
      "/registries/#{AWS.Util.encode_uri(registry_id)}/records/#{AWS.Util.encode_uri(record_id)}"

    headers = []
    custom_headers = []
    query_params = []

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
  Deletes the resource-based policy for a specified resource.

  This feature is currently available only for AgentCore Runtime and Gateway.
  """
  @spec delete_resource_policy(
          map(),
          String.t() | atom(),
          delete_resource_policy_request(),
          list()
        ) ::
          {:ok, delete_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_resource_policy_errors()}
  def delete_resource_policy(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/resourcepolicy/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    custom_headers = []
    query_params = []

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
      204
    )
  end

  @doc """
  Deletes a workload identity.
  """
  @spec delete_workload_identity(map(), delete_workload_identity_request(), list()) ::
          {:ok, delete_workload_identity_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_workload_identity_errors()}
  def delete_workload_identity(%Client{} = client, input, options \\ []) do
    url_path = "/identities/DeleteWorkloadIdentity"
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
      204
    )
  end

  @doc """
  Gets the default Agent Insight Store for your account.

  AgentCore provides one Agent Insight Store for each account, so you don't create
  it yourself.
  """
  @spec get_agent_insight_store(map(), String.t() | atom(), list()) ::
          {:ok, get_agent_insight_store_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_agent_insight_store_errors()}
  def get_agent_insight_store(%Client{} = client, agent_insight_store_id, options \\ []) do
    url_path = "/agent-insight-stores/#{AWS.Util.encode_uri(agent_insight_store_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets an Amazon Bedrock AgentCore Runtime.
  """
  @spec get_agent_runtime(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_agent_runtime_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_agent_runtime_errors()}
  def get_agent_runtime(
        %Client{} = client,
        agent_runtime_id,
        agent_runtime_version \\ nil,
        options \\ []
      ) do
    url_path = "/runtimes/#{AWS.Util.encode_uri(agent_runtime_id)}/"
    headers = []
    query_params = []

    query_params =
      if !is_nil(agent_runtime_version) do
        [{"version", agent_runtime_version} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about an Amazon Secure AgentEndpoint.
  """
  @spec get_agent_runtime_endpoint(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_agent_runtime_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_agent_runtime_endpoint_errors()}
  def get_agent_runtime_endpoint(
        %Client{} = client,
        agent_runtime_id,
        endpoint_name,
        options \\ []
      ) do
    url_path =
      "/runtimes/#{AWS.Util.encode_uri(agent_runtime_id)}/runtime-endpoints/#{AWS.Util.encode_uri(endpoint_name)}/"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about an API key credential provider.
  """
  @spec get_api_key_credential_provider(map(), get_api_key_credential_provider_request(), list()) ::
          {:ok, get_api_key_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_api_key_credential_provider_errors()}
  def get_api_key_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/identities/GetApiKeyCredentialProvider"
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
  Gets information about a custom browser.
  """
  @spec get_browser(map(), String.t() | atom(), list()) ::
          {:ok, get_browser_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_browser_errors()}
  def get_browser(%Client{} = client, browser_id, options \\ []) do
    url_path = "/browsers/#{AWS.Util.encode_uri(browser_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about a browser profile.
  """
  @spec get_browser_profile(map(), String.t() | atom(), list()) ::
          {:ok, get_browser_profile_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_browser_profile_errors()}
  def get_browser_profile(%Client{} = client, profile_id, options \\ []) do
    url_path = "/browser-profiles/#{AWS.Util.encode_uri(profile_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a capacity provider, including its status,
  permissions configuration, and compute configuration.
  """
  @spec get_capacity_provider(map(), String.t() | atom(), list()) ::
          {:ok, get_capacity_provider_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_capacity_provider_errors()}
  def get_capacity_provider(%Client{} = client, capacity_provider_id, options \\ []) do
    url_path = "/capacity-providers/#{AWS.Util.encode_uri(capacity_provider_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about a custom code interpreter.
  """
  @spec get_code_interpreter(map(), String.t() | atom(), list()) ::
          {:ok, get_code_interpreter_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_code_interpreter_errors()}
  def get_code_interpreter(%Client{} = client, code_interpreter_id, options \\ []) do
    url_path = "/code-interpreters/#{AWS.Util.encode_uri(code_interpreter_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the latest version of a configuration bundle.

  By default, returns the latest version on the mainline branch. Use
  `GetConfigurationBundleVersion` to retrieve a specific historical version.
  """
  @spec get_configuration_bundle(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_configuration_bundle_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_configuration_bundle_errors()}
  def get_configuration_bundle(%Client{} = client, bundle_id, branch_name \\ nil, options \\ []) do
    url_path = "/configuration-bundles/#{AWS.Util.encode_uri(bundle_id)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(branch_name) do
        [{"branchName", branch_name} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets a specific version of a configuration bundle by its version identifier.
  """
  @spec get_configuration_bundle_version(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_configuration_bundle_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_configuration_bundle_version_errors()}
  def get_configuration_bundle_version(%Client{} = client, bundle_id, version_id, options \\ []) do
    url_path =
      "/configuration-bundles/#{AWS.Util.encode_uri(bundle_id)}/versions/#{AWS.Util.encode_uri(version_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a consent portal.
  """
  @spec get_consent_portal(map(), get_consent_portal_request(), list()) ::
          {:ok, get_consent_portal_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_consent_portal_errors()}
  def get_consent_portal(%Client{} = client, input, options \\ []) do
    url_path = "/identities/GetConsentPortal"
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
  Retrieves dataset metadata.

  Use the `datasetVersion` query parameter to retrieve a specific version's
  metadata. If absent, defaults to DRAFT. For paginated example content, use
  `ListDatasetExamples`.
  """
  @spec get_dataset(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_dataset_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_dataset_errors()}
  def get_dataset(%Client{} = client, dataset_id, dataset_version \\ nil, options \\ []) do
    url_path = "/datasets/#{AWS.Util.encode_uri(dataset_id)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(dataset_version) do
        [{"datasetVersion", dataset_version} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves detailed information about an evaluator, including its configuration,
  status, and metadata.

  Works with both built-in and custom evaluators.
  """
  @spec get_evaluator(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_evaluator_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_evaluator_errors()}
  def get_evaluator(%Client{} = client, evaluator_id, included_data \\ nil, options \\ []) do
    url_path = "/evaluators/#{AWS.Util.encode_uri(evaluator_id)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(included_data) do
        [{"includedData", included_data} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a specific Gateway.
  """
  @spec get_gateway(map(), String.t() | atom(), list()) ::
          {:ok, get_gateway_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_gateway_errors()}
  def get_gateway(%Client{} = client, gateway_identifier, options \\ []) do
    url_path = "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a gateway rate limit.
  """
  @spec get_gateway_rate_limit(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_gateway_rate_limit_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_gateway_rate_limit_errors()}
  def get_gateway_rate_limit(%Client{} = client, gateway_identifier, rate_limit_id, options \\ []) do
    url_path =
      "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/rate-limits/#{AWS.Util.encode_uri(rate_limit_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves detailed information about a specific gateway rule.
  """
  @spec get_gateway_rule(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_gateway_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_gateway_rule_errors()}
  def get_gateway_rule(%Client{} = client, gateway_identifier, rule_id, options \\ []) do
    url_path =
      "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/rules/#{AWS.Util.encode_uri(rule_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a specific gateway target.
  """
  @spec get_gateway_target(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_gateway_target_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_gateway_target_errors()}
  def get_gateway_target(%Client{} = client, gateway_identifier, target_id, options \\ []) do
    url_path =
      "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/targets/#{AWS.Util.encode_uri(target_id)}/"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Operation to get a single harness.
  """
  @spec get_harness(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_harness_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_harness_errors()}
  def get_harness(%Client{} = client, harness_id, harness_version \\ nil, options \\ []) do
    url_path = "/harnesses/#{AWS.Util.encode_uri(harness_id)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(harness_version) do
        [{"harnessVersion", harness_version} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Operation to get a single harness endpoint.
  """
  @spec get_harness_endpoint(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_harness_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_harness_endpoint_errors()}
  def get_harness_endpoint(%Client{} = client, endpoint_name, harness_id, options \\ []) do
    url_path =
      "/harnesses/#{AWS.Util.encode_uri(harness_id)}/endpoints/#{AWS.Util.encode_uri(endpoint_name)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieve an existing Amazon Bedrock AgentCore Memory resource.
  """
  @spec get_memory(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_memory_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_memory_errors()}
  def get_memory(%Client{} = client, memory_id, view \\ nil, options \\ []) do
    url_path = "/memories/#{AWS.Util.encode_uri(memory_id)}/details"
    headers = []
    query_params = []

    query_params =
      if !is_nil(view) do
        [{"view", view} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about an OAuth2 credential provider.
  """
  @spec get_oauth2_credential_provider(map(), get_oauth2_credential_provider_request(), list()) ::
          {:ok, get_oauth2_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_oauth2_credential_provider_errors()}
  def get_oauth2_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/identities/GetOauth2CredentialProvider"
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
  Retrieves detailed information about an online evaluation configuration,
  including its rules, data sources, evaluators, and execution status.
  """
  @spec get_online_evaluation_config(map(), String.t() | atom(), list()) ::
          {:ok, get_online_evaluation_config_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_online_evaluation_config_errors()}
  def get_online_evaluation_config(%Client{} = client, online_evaluation_config_id, options \\ []) do
    url_path = "/online-evaluation-configs/#{AWS.Util.encode_uri(online_evaluation_config_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a specific payment connector.
  """
  @spec get_payment_connector(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_payment_connector_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_payment_connector_errors()}
  def get_payment_connector(
        %Client{} = client,
        payment_connector_id,
        payment_manager_id,
        options \\ []
      ) do
    url_path =
      "/payments/managers/#{AWS.Util.encode_uri(payment_manager_id)}/connectors/#{AWS.Util.encode_uri(payment_connector_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a specific payment credential provider.
  """
  @spec get_payment_credential_provider(map(), get_payment_credential_provider_request(), list()) ::
          {:ok, get_payment_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_payment_credential_provider_errors()}
  def get_payment_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/identities/GetPaymentCredentialProvider"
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
  Retrieves information about a specific payment manager.
  """
  @spec get_payment_manager(map(), String.t() | atom(), list()) ::
          {:ok, get_payment_manager_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_payment_manager_errors()}
  def get_payment_manager(%Client{} = client, payment_manager_id, options \\ []) do
    url_path = "/payments/managers/#{AWS.Util.encode_uri(payment_manager_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves detailed information about a specific policy within the AgentCore
  Policy system.

  This operation returns the complete policy definition, metadata, and current
  status, allowing administrators to review and manage policy configurations.
  """
  @spec get_policy(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_policy_errors()}
  def get_policy(%Client{} = client, policy_engine_id, policy_id, options \\ []) do
    url_path =
      "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policies/#{AWS.Util.encode_uri(policy_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves detailed information about a specific policy engine within the
  AgentCore Policy system.

  This operation returns the complete policy engine configuration, metadata, and
  current status, allowing administrators to review and manage policy engine
  settings.
  """
  @spec get_policy_engine(map(), String.t() | atom(), list()) ::
          {:ok, get_policy_engine_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_policy_engine_errors()}
  def get_policy_engine(%Client{} = client, policy_engine_id, options \\ []) do
    url_path = "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a metadata-only summary of a specific policy engine without decrypting
  customer content.

  This lightweight read operation returns resource identifiers, status,
  timestamps, and the encryption key ARN, but does not include the description or
  status reasons. Because this operation does not require access to the customer's
  KMS key, it is suitable for resource discovery, inventory, and integration
  scenarios where only metadata is needed.
  """
  @spec get_policy_engine_summary(map(), String.t() | atom(), list()) ::
          {:ok, get_policy_engine_summary_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_policy_engine_summary_errors()}
  def get_policy_engine_summary(%Client{} = client, policy_engine_id, options \\ []) do
    url_path = "/policy-engine-summaries/#{AWS.Util.encode_uri(policy_engine_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a policy generation request within the AgentCore
  Policy system.

  Policy generation converts natural language descriptions into Dogwood policy
  statements using AI-powered translation, enabling non-technical users to create
  policies.
  """
  @spec get_policy_generation(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_policy_generation_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_policy_generation_errors()}
  def get_policy_generation(
        %Client{} = client,
        policy_engine_id,
        policy_generation_id,
        options \\ []
      ) do
    url_path =
      "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policy-generations/#{AWS.Util.encode_uri(policy_generation_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a metadata-only summary of a specific policy generation request
  without decrypting customer content.

  This lightweight read operation returns resource identifiers, status,
  timestamps, and findings, but does not include status reasons. Because this
  operation does not require access to the customer's KMS key, it is suitable for
  resource discovery, inventory, and integration scenarios where only metadata is
  needed.
  """
  @spec get_policy_generation_summary(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_policy_generation_summary_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_policy_generation_summary_errors()}
  def get_policy_generation_summary(
        %Client{} = client,
        policy_engine_id,
        policy_generation_id,
        options \\ []
      ) do
    url_path =
      "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policy-generation-summaries/#{AWS.Util.encode_uri(policy_generation_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a metadata-only summary of a specific policy without decrypting
  customer content.

  This lightweight read operation returns resource identifiers, status, and
  timestamps, but does not include the policy definition, description, or status
  reasons. Because this operation does not require access to the customer's KMS
  key, it is suitable for resource discovery, inventory, and integration scenarios
  where only metadata is needed.
  """
  @spec get_policy_summary(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_policy_summary_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_policy_summary_errors()}
  def get_policy_summary(%Client{} = client, policy_engine_id, policy_id, options \\ []) do
    url_path =
      "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policy-summaries/#{AWS.Util.encode_uri(policy_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a specific registry.
  """
  @spec get_registry(map(), String.t() | atom(), list()) ::
          {:ok, get_registry_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_registry_errors()}
  def get_registry(%Client{} = client, registry_id, options \\ []) do
    url_path = "/registries/#{AWS.Util.encode_uri(registry_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a specific registry record.
  """
  @spec get_registry_record(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_registry_record_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_registry_record_errors()}
  def get_registry_record(%Client{} = client, record_id, registry_id, options \\ []) do
    url_path =
      "/registries/#{AWS.Util.encode_uri(registry_id)}/records/#{AWS.Util.encode_uri(record_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the resource-based policy for a specified resource.

  This feature is currently available only for AgentCore Runtime and Gateway.
  """
  @spec get_resource_policy(map(), String.t() | atom(), list()) ::
          {:ok, get_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_resource_policy_errors()}
  def get_resource_policy(%Client{} = client, resource_arn, options \\ []) do
    url_path = "/resourcepolicy/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a token vault.
  """
  @spec get_token_vault(map(), get_token_vault_request(), list()) ::
          {:ok, get_token_vault_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_token_vault_errors()}
  def get_token_vault(%Client{} = client, input, options \\ []) do
    url_path = "/identities/get-token-vault"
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
  Retrieves information about a workload identity.
  """
  @spec get_workload_identity(map(), get_workload_identity_request(), list()) ::
          {:ok, get_workload_identity_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_workload_identity_errors()}
  def get_workload_identity(%Client{} = client, input, options \\ []) do
    url_path = "/identities/GetWorkloadIdentity"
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
  Lists the Agent Insight Stores in your account.

  Each account has one default Agent Insight Store, so the response contains at
  most one store.
  """
  @spec list_agent_insight_stores(map(), list_agent_insight_stores_request(), list()) ::
          {:ok, list_agent_insight_stores_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_agent_insight_stores_errors()}
  def list_agent_insight_stores(%Client{} = client, input, options \\ []) do
    url_path = "/agent-insight-stores"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all endpoints for a specific Amazon Secure Agent.
  """
  @spec list_agent_runtime_endpoints(
          map(),
          String.t() | atom(),
          list_agent_runtime_endpoints_request(),
          list()
        ) ::
          {:ok, list_agent_runtime_endpoints_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_agent_runtime_endpoints_errors()}
  def list_agent_runtime_endpoints(%Client{} = client, agent_runtime_id, input, options \\ []) do
    url_path = "/runtimes/#{AWS.Util.encode_uri(agent_runtime_id)}/runtime-endpoints/"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all versions of a specific Amazon Secure Agent.
  """
  @spec list_agent_runtime_versions(
          map(),
          String.t() | atom(),
          list_agent_runtime_versions_request(),
          list()
        ) ::
          {:ok, list_agent_runtime_versions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_agent_runtime_versions_errors()}
  def list_agent_runtime_versions(%Client{} = client, agent_runtime_id, input, options \\ []) do
    url_path = "/runtimes/#{AWS.Util.encode_uri(agent_runtime_id)}/versions/"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists the agent runtime versions that are associated with a capacity provider.

  Use this operation to identify the runtimes you must disassociate before you can
  delete the capacity provider. Results are paginated; use the `nextToken`
  parameter to retrieve additional results.
  """
  @spec list_agent_runtime_versions_by_capacity_provider(
          map(),
          String.t() | atom(),
          list_agent_runtime_versions_by_capacity_provider_input(),
          list()
        ) ::
          {:ok, list_agent_runtime_versions_by_capacity_provider_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_agent_runtime_versions_by_capacity_provider_errors()}
  def list_agent_runtime_versions_by_capacity_provider(
        %Client{} = client,
        capacity_provider_id,
        input,
        options \\ []
      ) do
    url_path = "/capacity-providers/#{AWS.Util.encode_uri(capacity_provider_id)}/runtime-versions"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all Amazon Secure Agents in your account.
  """
  @spec list_agent_runtimes(map(), list_agent_runtimes_request(), list()) ::
          {:ok, list_agent_runtimes_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_agent_runtimes_errors()}
  def list_agent_runtimes(%Client{} = client, input, options \\ []) do
    url_path = "/runtimes/"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all API key credential providers in your account.
  """
  @spec list_api_key_credential_providers(
          map(),
          list_api_key_credential_providers_request(),
          list()
        ) ::
          {:ok, list_api_key_credential_providers_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_api_key_credential_providers_errors()}
  def list_api_key_credential_providers(%Client{} = client, input, options \\ []) do
    url_path = "/identities/ListApiKeyCredentialProviders"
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
  Lists all browser profiles in your account.
  """
  @spec list_browser_profiles(map(), list_browser_profiles_request(), list()) ::
          {:ok, list_browser_profiles_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_browser_profiles_errors()}
  def list_browser_profiles(%Client{} = client, input, options \\ []) do
    url_path = "/browser-profiles"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all custom browsers in your account.
  """
  @spec list_browsers(map(), list_browsers_request(), list()) ::
          {:ok, list_browsers_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_browsers_errors()}
  def list_browsers(%Client{} = client, input, options \\ []) do
    url_path = "/browsers"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"},
        {"type", "type"}
      ]
      |> Request.build_params(input)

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
  Lists the capacity providers in your account and returns summary information for
  each one.

  To retrieve the full configuration for a specific capacity provider, use
  `GetCapacityProvider`. Results are paginated; use the `nextToken` parameter to
  retrieve additional results.
  """
  @spec list_capacity_providers(map(), list_capacity_providers_input(), list()) ::
          {:ok, list_capacity_providers_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_capacity_providers_errors()}
  def list_capacity_providers(%Client{} = client, input, options \\ []) do
    url_path = "/capacity-providers"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all custom code interpreters in your account.
  """
  @spec list_code_interpreters(map(), list_code_interpreters_request(), list()) ::
          {:ok, list_code_interpreters_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_code_interpreters_errors()}
  def list_code_interpreters(%Client{} = client, input, options \\ []) do
    url_path = "/code-interpreters"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"},
        {"type", "type"}
      ]
      |> Request.build_params(input)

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
  Lists all versions of a configuration bundle, with optional filtering by branch
  name or creation source.
  """
  @spec list_configuration_bundle_versions(
          map(),
          String.t() | atom(),
          list_configuration_bundle_versions_request(),
          list()
        ) ::
          {:ok, list_configuration_bundle_versions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_configuration_bundle_versions_errors()}
  def list_configuration_bundle_versions(%Client{} = client, bundle_id, input, options \\ []) do
    url_path = "/configuration-bundles/#{AWS.Util.encode_uri(bundle_id)}/versions"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all configuration bundles in the account.
  """
  @spec list_configuration_bundles(map(), list_configuration_bundles_request(), list()) ::
          {:ok, list_configuration_bundles_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_configuration_bundles_errors()}
  def list_configuration_bundles(%Client{} = client, input, options \\ []) do
    url_path = "/configuration-bundles"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all of the consent portals in your account.
  """
  @spec list_consent_portals(map(), list_consent_portals_request(), list()) ::
          {:ok, list_consent_portals_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_consent_portals_errors()}
  def list_consent_portals(%Client{} = client, input, options \\ []) do
    url_path = "/identities/ListConsentPortals"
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
  Returns paginated examples from the dataset.

  The server embeds the resolved version in the pagination token. Once pagination
  begins, all subsequent pages are pinned to that version regardless of concurrent
  mutations. A request with a pagination token can omit `datasetVersion`. If it
  sets a version that differs from the token's version, the request fails with a
  `ValidationException`.
  """
  @spec list_dataset_examples(map(), String.t() | atom(), list_dataset_examples_request(), list()) ::
          {:ok, list_dataset_examples_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_dataset_examples_errors()}
  def list_dataset_examples(%Client{} = client, dataset_id, input, options \\ []) do
    url_path = "/datasets/#{AWS.Util.encode_uri(dataset_id)}/examples/list"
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
  Lists all published versions of a dataset, sorted by version number descending
  (newest first).

  Does not include the DRAFT working copy.
  """
  @spec list_dataset_versions(map(), String.t() | atom(), list_dataset_versions_request(), list()) ::
          {:ok, list_dataset_versions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_dataset_versions_errors()}
  def list_dataset_versions(%Client{} = client, dataset_id, input, options \\ []) do
    url_path = "/datasets/#{AWS.Util.encode_uri(dataset_id)}/versions/list"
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
  Lists all datasets in the caller's account, paginated.
  """
  @spec list_datasets(map(), list_datasets_request(), list()) ::
          {:ok, list_datasets_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_datasets_errors()}
  def list_datasets(%Client{} = client, input, options \\ []) do
    url_path = "/datasets/list"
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
  Lists all available evaluators, including both builtin evaluators provided by
  the service and custom evaluators created by the user.
  """
  @spec list_evaluators(map(), list_evaluators_request(), list()) ::
          {:ok, list_evaluators_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_evaluators_errors()}
  def list_evaluators(%Client{} = client, input, options \\ []) do
    url_path = "/evaluators"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all rate limits for a gateway.

  Results are paginated. Use the `nextToken` parameter to retrieve additional
  results.
  """
  @spec list_gateway_rate_limits(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_gateway_rate_limits_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_gateway_rate_limits_errors()}
  def list_gateway_rate_limits(
        %Client{} = client,
        gateway_identifier,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/rate-limits"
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

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists all rules for a gateway.
  """
  @spec list_gateway_rules(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_gateway_rules_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_gateway_rules_errors()}
  def list_gateway_rules(
        %Client{} = client,
        gateway_identifier,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/rules"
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

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists all targets for a specific gateway.
  """
  @spec list_gateway_targets(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_gateway_targets_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_gateway_targets_errors()}
  def list_gateway_targets(
        %Client{} = client,
        gateway_identifier,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/targets/"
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

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists all gateways in the account.
  """
  @spec list_gateways(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_gateways_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_gateways_errors()}
  def list_gateways(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/gateways/"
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

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Operation to list the endpoints of a harness.
  """
  @spec list_harness_endpoints(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_harness_endpoints_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_harness_endpoints_errors()}
  def list_harness_endpoints(
        %Client{} = client,
        harness_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/harnesses/#{AWS.Util.encode_uri(harness_id)}/endpoints"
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

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Operation to list the versions of a Harness.
  """
  @spec list_harness_versions(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_harness_versions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_harness_versions_errors()}
  def list_harness_versions(
        %Client{} = client,
        harness_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/harnesses/#{AWS.Util.encode_uri(harness_id)}/versions"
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

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Operation to list harnesses.
  """
  @spec list_harnesses(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_harnesses_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_harnesses_errors()}
  def list_harnesses(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/harnesses"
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

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the available Amazon Bedrock AgentCore Memory resources in the current
  Amazon Web Services Region.
  """
  @spec list_memories(map(), list_memories_input(), list()) ::
          {:ok, list_memories_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_memories_errors()}
  def list_memories(%Client{} = client, input, options \\ []) do
    url_path = "/memories/"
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
  Lists all OAuth2 credential providers in your account.
  """
  @spec list_oauth2_credential_providers(
          map(),
          list_oauth2_credential_providers_request(),
          list()
        ) ::
          {:ok, list_oauth2_credential_providers_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_oauth2_credential_providers_errors()}
  def list_oauth2_credential_providers(%Client{} = client, input, options \\ []) do
    url_path = "/identities/ListOauth2CredentialProviders"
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
  Lists all online evaluation configurations in the account, providing summary
  information about each configuration's status and settings.
  """
  @spec list_online_evaluation_configs(map(), list_online_evaluation_configs_request(), list()) ::
          {:ok, list_online_evaluation_configs_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_online_evaluation_configs_errors()}
  def list_online_evaluation_configs(%Client{} = client, input, options \\ []) do
    url_path = "/online-evaluation-configs"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all payment connectors for a specified payment manager.
  """
  @spec list_payment_connectors(
          map(),
          String.t() | atom(),
          list_payment_connectors_request(),
          list()
        ) ::
          {:ok, list_payment_connectors_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_payment_connectors_errors()}
  def list_payment_connectors(%Client{} = client, payment_manager_id, input, options \\ []) do
    url_path = "/payments/managers/#{AWS.Util.encode_uri(payment_manager_id)}/connectors-list"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all payment credential providers in the account.
  """
  @spec list_payment_credential_providers(
          map(),
          list_payment_credential_providers_request(),
          list()
        ) ::
          {:ok, list_payment_credential_providers_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_payment_credential_providers_errors()}
  def list_payment_credential_providers(%Client{} = client, input, options \\ []) do
    url_path = "/identities/ListPaymentCredentialProviders"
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
  Lists all payment managers in the account.
  """
  @spec list_payment_managers(map(), list_payment_managers_request(), list()) ::
          {:ok, list_payment_managers_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_payment_managers_errors()}
  def list_payment_managers(%Client{} = client, input, options \\ []) do
    url_path = "/payments/managers-list"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Retrieves a list of policies within the AgentCore Policy engine.

  This operation supports pagination and filtering to help administrators manage
  and discover policies across policy engines. Results can be filtered by policy
  engine or resource associations.
  """
  @spec list_policies(
          map(),
          String.t() | atom(),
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
        policy_engine_id,
        max_results \\ nil,
        next_token \\ nil,
        target_resource_scope \\ nil,
        options \\ []
      ) do
    url_path = "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policies"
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
      if !is_nil(target_resource_scope) do
        [{"targetResourceScope", target_resource_scope} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a paginated list of metadata-only policy engine summaries without
  decrypting customer content.

  This lightweight read operation returns resource identifiers, status, and
  timestamps for each policy engine, but does not include descriptions or status
  reasons. Because this operation does not require access to the customer's KMS
  key, it is suitable for resource discovery, inventory, and integration scenarios
  where only metadata is needed.
  """
  @spec list_policy_engine_summaries(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_policy_engine_summaries_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_policy_engine_summaries_errors()}
  def list_policy_engine_summaries(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/policy-engine-summaries"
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

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a list of policy engines within the AgentCore Policy system.

  This operation supports pagination to help administrators discover and manage
  policy engines across their account. Each policy engine serves as a container
  for related policies.
  """
  @spec list_policy_engines(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_policy_engines_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_policy_engines_errors()}
  def list_policy_engines(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/policy-engines"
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

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a list of generated policy assets from a policy generation request
  within the AgentCore Policy system.

  This operation returns the actual Dogwood policies and related artifacts
  produced by the AI-powered policy generation process, allowing users to review
  and select from multiple generated policy options.
  """
  @spec list_policy_generation_assets(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_policy_generation_assets_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_policy_generation_assets_errors()}
  def list_policy_generation_assets(
        %Client{} = client,
        policy_engine_id,
        policy_generation_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policy-generations/#{AWS.Util.encode_uri(policy_generation_id)}/assets"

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

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a paginated list of metadata-only policy generation summaries within a
  policy engine without decrypting customer content.

  This lightweight read operation returns resource identifiers, status,
  timestamps, and findings for each policy generation, but does not include status
  reasons. Because this operation does not require access to the customer's KMS
  key, it is suitable for resource discovery, inventory, and integration scenarios
  where only metadata is needed.
  """
  @spec list_policy_generation_summaries(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_policy_generation_summaries_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_policy_generation_summaries_errors()}
  def list_policy_generation_summaries(
        %Client{} = client,
        policy_engine_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policy-generation-summaries"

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

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a list of policy generation requests within the AgentCore Policy
  system.

  This operation supports pagination and filtering to help track and manage
  AI-powered policy generation operations.
  """
  @spec list_policy_generations(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_policy_generations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_policy_generations_errors()}
  def list_policy_generations(
        %Client{} = client,
        policy_engine_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policy-generations"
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

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a paginated list of metadata-only policy summaries within a policy
  engine without decrypting customer content.

  This lightweight read operation returns resource identifiers, status, and
  timestamps for each policy, but does not include policy definitions,
  descriptions, or status reasons. Because this operation does not require access
  to the customer's KMS key, it is suitable for resource discovery, inventory, and
  integration scenarios where only metadata is needed.
  """
  @spec list_policy_summaries(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_policy_summaries_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_policy_summaries_errors()}
  def list_policy_summaries(
        %Client{} = client,
        policy_engine_id,
        max_results \\ nil,
        next_token \\ nil,
        target_resource_scope \\ nil,
        options \\ []
      ) do
    url_path = "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policy-summaries"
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
      if !is_nil(target_resource_scope) do
        [{"targetResourceScope", target_resource_scope} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists all registries in the account.

  You can optionally filter results by status using the `status` parameter, or by
  authorizer type using the `authorizerType` parameter.
  """
  @spec list_registries(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_registries_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_registries_errors()}
  def list_registries(
        %Client{} = client,
        authorizer_type \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        status \\ nil,
        options \\ []
      ) do
    url_path = "/registries"
    headers = []
    query_params = []

    query_params =
      if !is_nil(authorizer_type) do
        [{"authorizerType", authorizer_type} | query_params]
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
      if !is_nil(status) do
        [{"status", status} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists registry records within a registry.

  You can optionally filter results using the `name`, `status`, and
  `descriptorType` parameters. When multiple filters are specified, they are
  combined using AND logic.
  """
  @spec list_registry_records(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_registry_records_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_registry_records_errors()}
  def list_registry_records(
        %Client{} = client,
        registry_id,
        descriptor_type \\ nil,
        max_results \\ nil,
        name \\ nil,
        next_token \\ nil,
        status \\ nil,
        options \\ []
      ) do
    url_path = "/registries/#{AWS.Util.encode_uri(registry_id)}/records"
    headers = []
    query_params = []

    query_params =
      if !is_nil(descriptor_type) do
        [{"descriptorType", descriptor_type} | query_params]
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
      if !is_nil(name) do
        [{"name", name} | query_params]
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
      if !is_nil(status) do
        [{"status", status} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the tags associated with the specified resource.

  This feature is currently available only for AgentCore Runtime, Browser, Browser
  Profile, Code Interpreter tool, and Gateway.
  """
  @spec list_tags_for_resource(map(), String.t() | atom(), list()) ::
          {:ok, list_tags_for_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_for_resource_errors()}
  def list_tags_for_resource(%Client{} = client, resource_arn, options \\ []) do
    url_path = "/tags/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists all workload identities in your account.
  """
  @spec list_workload_identities(map(), list_workload_identities_request(), list()) ::
          {:ok, list_workload_identities_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_workload_identities_errors()}
  def list_workload_identities(%Client{} = client, input, options \\ []) do
    url_path = "/identities/ListWorkloadIdentities"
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
  Creates or updates a resource-based policy for a resource with the specified
  resourceArn.

  This feature is currently available only for AgentCore Runtime and Gateway.
  """
  @spec put_resource_policy(map(), String.t() | atom(), put_resource_policy_request(), list()) ::
          {:ok, put_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_resource_policy_errors()}
  def put_resource_policy(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/resourcepolicy/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      201
    )
  end

  @doc """
  Resets the key material for a token vault whose customer managed KMS key has
  been deleted, and re-encrypts the token vault with an Amazon Web Services
  managed key so that you can use the token vault again.

  This operation can't be undone. The reset permanently deletes the OAuth2 access
  tokens and refresh tokens stored in the token vault, including tokens obtained
  through all supported flows. After the reset, your agents must complete these
  flows again to get new tokens, and for user-delegated flows your users must
  authorize access again. The reset doesn't delete your credential providers or
  their configuration.

  You can reset a token vault only if its customer managed key has been deleted.
  If the key still exists, including when it's disabled or scheduled for deletion,
  this operation returns a `ValidationException`. To use the token vault again,
  enable the key or cancel its scheduled deletion in KMS. To switch to a different
  key, use `SetTokenVaultCMK`.
  """
  @spec reset_token_vault_key_material(map(), reset_token_vault_key_material_request(), list()) ::
          {:ok, reset_token_vault_key_material_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, reset_token_vault_key_material_errors()}
  def reset_token_vault_key_material(%Client{} = client, input, options \\ []) do
    url_path = "/identities/reset-token-vault-key-material"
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
  Replaces the service-managed credentials of a payment connector with newly
  issued credentials.

  Use this operation only for payment connectors with a `provisionMode` of
  `QUICK_CREATE`. For payment connectors with a `provisionMode` of `MANUAL`, call
  `UpdatePaymentCredentialProvider` instead after rotating credentials with the
  payment provider directly.

  The rotation finishes before the response is returned, and only one rotation
  runs at a time for a given payment connector. When it succeeds, the new
  credential is in effect and the payment connector stays in the `READY` state.
  When it fails, an error is returned, the payment connector and its existing
  credential are left unchanged, and you can retry the request.

  Rotation replaces the credential on the connector's credential provider, so
  every payment connector that uses that provider is affected. Replace any copy of
  the previous credential that you use outside AgentCore.
  """
  @spec rotate_payment_connector_credentials(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          rotate_payment_connector_credentials_request(),
          list()
        ) ::
          {:ok, rotate_payment_connector_credentials_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, rotate_payment_connector_credentials_errors()}
  def rotate_payment_connector_credentials(
        %Client{} = client,
        payment_connector_id,
        payment_manager_id,
        input,
        options \\ []
      ) do
    url_path =
      "/payments/managers/#{AWS.Util.encode_uri(payment_manager_id)}/connectors/#{AWS.Util.encode_uri(payment_connector_id)}/rotate-credentials"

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
  Sets the customer master key (CMK) for a token vault.
  """
  @spec set_token_vault_cm_k(map(), set_token_vault_cm_k_request(), list()) ::
          {:ok, set_token_vault_cm_k_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, set_token_vault_cm_k_errors()}
  def set_token_vault_cm_k(%Client{} = client, input, options \\ []) do
    url_path = "/identities/set-token-vault-cmk"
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
  Initiates the AI-powered generation of Dogwood policies from natural language
  descriptions within the AgentCore Policy system.

  This feature enables both technical and non-technical users to create policies
  by describing their authorization requirements in plain English, which is then
  automatically translated into formal Dogwood policy statements. The generation
  process analyzes the natural language input along with the Gateway's tool
  context to produce validated policy options. Generated policy assets are
  automatically deleted after 7 days, so you should review and create policies
  from the generated assets within this timeframe. Once created, policies are
  permanent and not subject to this expiration. Generated policies should be
  reviewed and tested in log-only mode before deploying to production. Use this
  when you want to describe policy intent naturally rather than learning Dogwood
  syntax, though generated policies may require refinement for complex scenarios.
  """
  @spec start_policy_generation(
          map(),
          String.t() | atom(),
          start_policy_generation_request(),
          list()
        ) ::
          {:ok, start_policy_generation_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_policy_generation_errors()}
  def start_policy_generation(%Client{} = client, policy_engine_id, input, options \\ []) do
    url_path = "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policy-generations"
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
  Submits a registry record for approval.

  This transitions the record from `DRAFT` status to `PENDING_APPROVAL` status. If
  the registry has auto-approval enabled, the record is automatically approved.
  """
  @spec submit_registry_record_for_approval(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          submit_registry_record_for_approval_request(),
          list()
        ) ::
          {:ok, submit_registry_record_for_approval_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, submit_registry_record_for_approval_errors()}
  def submit_registry_record_for_approval(
        %Client{} = client,
        record_id,
        registry_id,
        input,
        options \\ []
      ) do
    url_path =
      "/registries/#{AWS.Util.encode_uri(registry_id)}/records/#{AWS.Util.encode_uri(record_id)}/submit-for-approval"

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
  Synchronizes the gateway targets by fetching the latest tool definitions from
  the target endpoints.

  You cannot synchronize a target that is in a pending authorization state
  (`CREATE_PENDING_AUTH`, `UPDATE_PENDING_AUTH`, or `SYNCHRONIZE_PENDING_AUTH`).
  Wait for the authorization to complete or fail before synchronizing.

  You cannot synchronize a target that has a static tool schema (`mcpToolSchema`)
  configured. Remove the static schema through an `UpdateGatewayTarget` call to
  enable dynamic tool synchronization.
  """
  @spec synchronize_gateway_targets(
          map(),
          String.t() | atom(),
          synchronize_gateway_targets_request(),
          list()
        ) ::
          {:ok, synchronize_gateway_targets_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, synchronize_gateway_targets_errors()}
  def synchronize_gateway_targets(%Client{} = client, gateway_identifier, input, options \\ []) do
    url_path = "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/synchronizeTargets"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Associates the specified tags to a resource with the specified resourceArn.

  If existing tags on a resource are not specified in the request parameters, they
  are not changed. When a resource is deleted, the tags associated with that
  resource are also deleted.

  This feature is currently available only for AgentCore Runtime, Browser, Browser
  Profile, Code Interpreter tool, and Gateway.
  """
  @spec tag_resource(map(), String.t() | atom(), tag_resource_request(), list()) ::
          {:ok, tag_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, tag_resource_errors()}
  def tag_resource(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/tags/#{AWS.Util.encode_uri(resource_arn)}"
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
      204
    )
  end

  @doc """
  Removes the specified tags from the specified resource.

  This feature is currently available only for AgentCore Runtime, Browser, Browser
  Profile, Code Interpreter tool, and Gateway.
  """
  @spec untag_resource(map(), String.t() | atom(), untag_resource_request(), list()) ::
          {:ok, untag_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, untag_resource_errors()}
  def untag_resource(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/tags/#{AWS.Util.encode_uri(resource_arn)}"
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
      204
    )
  end

  @doc """
  Updates the enablement status or encryption configuration of an Agent Insight
  Store.
  """
  @spec update_agent_insight_store(
          map(),
          String.t() | atom(),
          update_agent_insight_store_request(),
          list()
        ) ::
          {:ok, update_agent_insight_store_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_agent_insight_store_errors()}
  def update_agent_insight_store(%Client{} = client, agent_insight_store_id, input, options \\ []) do
    url_path = "/agent-insight-stores/#{AWS.Util.encode_uri(agent_insight_store_id)}"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing Amazon Secure Agent.
  """
  @spec update_agent_runtime(map(), String.t() | atom(), update_agent_runtime_request(), list()) ::
          {:ok, update_agent_runtime_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_agent_runtime_errors()}
  def update_agent_runtime(%Client{} = client, agent_runtime_id, input, options \\ []) do
    url_path = "/runtimes/#{AWS.Util.encode_uri(agent_runtime_id)}/"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing Amazon Bedrock AgentCore Runtime endpoint.
  """
  @spec update_agent_runtime_endpoint(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_agent_runtime_endpoint_request(),
          list()
        ) ::
          {:ok, update_agent_runtime_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_agent_runtime_endpoint_errors()}
  def update_agent_runtime_endpoint(
        %Client{} = client,
        agent_runtime_id,
        endpoint_name,
        input,
        options \\ []
      ) do
    url_path =
      "/runtimes/#{AWS.Util.encode_uri(agent_runtime_id)}/runtime-endpoints/#{AWS.Util.encode_uri(endpoint_name)}/"

    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing API key credential provider.
  """
  @spec update_api_key_credential_provider(
          map(),
          update_api_key_credential_provider_request(),
          list()
        ) ::
          {:ok, update_api_key_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_api_key_credential_provider_errors()}
  def update_api_key_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/identities/UpdateApiKeyCredentialProvider"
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
  Updates a capacity provider.

  Only the description can be changed. To change other configuration, such as
  instance types, networking, or storage, create a new capacity provider.
  """
  @spec update_capacity_provider(
          map(),
          String.t() | atom(),
          update_capacity_provider_input(),
          list()
        ) ::
          {:ok, update_capacity_provider_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_capacity_provider_errors()}
  def update_capacity_provider(%Client{} = client, capacity_provider_id, input, options \\ []) do
    url_path = "/capacity-providers/#{AWS.Util.encode_uri(capacity_provider_id)}"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates a configuration bundle by creating a new version with the specified
  changes.

  Each update creates a new version in the version history.
  """
  @spec update_configuration_bundle(
          map(),
          String.t() | atom(),
          update_configuration_bundle_request(),
          list()
        ) ::
          {:ok, update_configuration_bundle_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_configuration_bundle_errors()}
  def update_configuration_bundle(%Client{} = client, bundle_id, input, options \\ []) do
    url_path = "/configuration-bundles/#{AWS.Util.encode_uri(bundle_id)}"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates an existing consent portal.
  """
  @spec update_consent_portal(map(), update_consent_portal_request(), list()) ::
          {:ok, update_consent_portal_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_consent_portal_errors()}
  def update_consent_portal(%Client{} = client, input, options \\ []) do
    url_path = "/identities/UpdateConsentPortal"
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
  Updates a dataset's metadata.

  Synchronous operation. Only provided fields are updated; omitted fields remain
  unchanged. To modify dataset content, use `AddDatasetExamples`,
  `UpdateDatasetExamples`, or `DeleteDatasetExamples`.
  """
  @spec update_dataset(map(), String.t() | atom(), update_dataset_request(), list()) ::
          {:ok, update_dataset_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_dataset_errors()}
  def update_dataset(%Client{} = client, dataset_id, input, options \\ []) do
    url_path = "/datasets/#{AWS.Util.encode_uri(dataset_id)}"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates multiple existing examples in-place on DRAFT.

  All examples are validated against the dataset's schema type before any writes
  occur. If any example fails validation, the entire batch is rejected
  (all-or-nothing semantics).
  """
  @spec update_dataset_examples(
          map(),
          String.t() | atom(),
          update_dataset_examples_request(),
          list()
        ) ::
          {:ok, update_dataset_examples_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_dataset_examples_errors()}
  def update_dataset_examples(%Client{} = client, dataset_id, input, options \\ []) do
    url_path = "/datasets/#{AWS.Util.encode_uri(dataset_id)}/examples/update"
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
  Updates a custom evaluator's configuration, description, or evaluation level.

  Built-in evaluators cannot be updated. The evaluator must not be locked for
  modification.
  """
  @spec update_evaluator(map(), String.t() | atom(), update_evaluator_request(), list()) ::
          {:ok, update_evaluator_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_evaluator_errors()}
  def update_evaluator(%Client{} = client, evaluator_id, input, options \\ []) do
    url_path = "/evaluators/#{AWS.Util.encode_uri(evaluator_id)}"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing gateway.

  Replaces the entire gateway configuration. Any optional field that you omit,
  including fields in `protocolConfiguration`, is reset. For information about
  retrieving the current configuration, see
  [GetGateway](https://docs.aws.amazon.com/bedrock-agentcore-control/latest/APIReference/API_GetGateway.html).
  """
  @spec update_gateway(map(), String.t() | atom(), update_gateway_request(), list()) ::
          {:ok, update_gateway_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_gateway_errors()}
  def update_gateway(%Client{} = client, gateway_identifier, input, options \\ []) do
    url_path = "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates the entries of a gateway rate limit.

  The dimension keys are immutable after creation.
  """
  @spec update_gateway_rate_limit(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_gateway_rate_limit_request(),
          list()
        ) ::
          {:ok, update_gateway_rate_limit_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_gateway_rate_limit_errors()}
  def update_gateway_rate_limit(
        %Client{} = client,
        gateway_identifier,
        rate_limit_id,
        input,
        options \\ []
      ) do
    url_path =
      "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/rate-limits/#{AWS.Util.encode_uri(rate_limit_id)}"

    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :patch,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates a gateway rule's priority, conditions, actions, or description.
  """
  @spec update_gateway_rule(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_gateway_rule_request(),
          list()
        ) ::
          {:ok, update_gateway_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_gateway_rule_errors()}
  def update_gateway_rule(%Client{} = client, gateway_identifier, rule_id, input, options \\ []) do
    url_path =
      "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/rules/#{AWS.Util.encode_uri(rule_id)}"

    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :patch,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing gateway target.

  You cannot update a target that is in a pending authorization state
  (`CREATE_PENDING_AUTH`, `UPDATE_PENDING_AUTH`, or `SYNCHRONIZE_PENDING_AUTH`).
  Wait for the authorization to complete or fail before updating the target.
  """
  @spec update_gateway_target(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_gateway_target_request(),
          list()
        ) ::
          {:ok, update_gateway_target_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_gateway_target_errors()}
  def update_gateway_target(
        %Client{} = client,
        gateway_identifier,
        target_id,
        input,
        options \\ []
      ) do
    url_path =
      "/gateways/#{AWS.Util.encode_uri(gateway_identifier)}/targets/#{AWS.Util.encode_uri(target_id)}/"

    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Operation to update a harness.
  """
  @spec update_harness(map(), String.t() | atom(), update_harness_request(), list()) ::
          {:ok, update_harness_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_harness_errors()}
  def update_harness(%Client{} = client, harness_id, input, options \\ []) do
    url_path = "/harnesses/#{AWS.Util.encode_uri(harness_id)}"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :patch,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Operation to update a harness endpoint.
  """
  @spec update_harness_endpoint(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_harness_endpoint_request(),
          list()
        ) ::
          {:ok, update_harness_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_harness_endpoint_errors()}
  def update_harness_endpoint(%Client{} = client, endpoint_name, harness_id, input, options \\ []) do
    url_path =
      "/harnesses/#{AWS.Util.encode_uri(harness_id)}/endpoints/#{AWS.Util.encode_uri(endpoint_name)}"

    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :patch,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Update an Amazon Bedrock AgentCore Memory resource memory.
  """
  @spec update_memory(map(), String.t() | atom(), update_memory_input(), list()) ::
          {:ok, update_memory_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_memory_errors()}
  def update_memory(%Client{} = client, memory_id, input, options \\ []) do
    url_path = "/memories/#{AWS.Util.encode_uri(memory_id)}/update"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing OAuth2 credential provider.
  """
  @spec update_oauth2_credential_provider(
          map(),
          update_oauth2_credential_provider_request(),
          list()
        ) ::
          {:ok, update_oauth2_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_oauth2_credential_provider_errors()}
  def update_oauth2_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/identities/UpdateOauth2CredentialProvider"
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
  Updates an online evaluation configuration's settings, including rules, data
  sources, evaluators, and execution status.

  Changes take effect immediately for ongoing evaluations.
  """
  @spec update_online_evaluation_config(
          map(),
          String.t() | atom(),
          update_online_evaluation_config_request(),
          list()
        ) ::
          {:ok, update_online_evaluation_config_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_online_evaluation_config_errors()}
  def update_online_evaluation_config(
        %Client{} = client,
        online_evaluation_config_id,
        input,
        options \\ []
      ) do
    url_path = "/online-evaluation-configs/#{AWS.Util.encode_uri(online_evaluation_config_id)}"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing payment connector.

  This operation uses PATCH semantics, so you only need to specify the fields you
  want to change.
  """
  @spec update_payment_connector(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_payment_connector_request(),
          list()
        ) ::
          {:ok, update_payment_connector_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_payment_connector_errors()}
  def update_payment_connector(
        %Client{} = client,
        payment_connector_id,
        payment_manager_id,
        input,
        options \\ []
      ) do
    url_path =
      "/payments/managers/#{AWS.Util.encode_uri(payment_manager_id)}/connectors/#{AWS.Util.encode_uri(payment_connector_id)}"

    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :patch,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing payment credential provider with new authentication
  credentials.
  """
  @spec update_payment_credential_provider(
          map(),
          update_payment_credential_provider_request(),
          list()
        ) ::
          {:ok, update_payment_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_payment_credential_provider_errors()}
  def update_payment_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/identities/UpdatePaymentCredentialProvider"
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
  Updates an existing payment manager.

  This operation uses PATCH semantics, so you only need to specify the fields you
  want to change.
  """
  @spec update_payment_manager(
          map(),
          String.t() | atom(),
          update_payment_manager_request(),
          list()
        ) ::
          {:ok, update_payment_manager_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_payment_manager_errors()}
  def update_payment_manager(%Client{} = client, payment_manager_id, input, options \\ []) do
    url_path = "/payments/managers/#{AWS.Util.encode_uri(payment_manager_id)}"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :patch,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing policy within the AgentCore Policy system.

  This operation allows modification of the policy description and definition
  while maintaining the policy's identity. The updated policy is validated against
  the Cedar schema before being applied. This is an asynchronous operation. Use
  the `GetPolicy` operation to poll the `status` field to track completion.

  If the updated policy is a temporal policy, the policy engine invalidates all
  active temporal sessions. If the update adds or removes temporal operators, the
  policy engine also invalidates active temporal sessions. For more information
  about temporal policy sessions, see [session-based temporal policies](https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/policy-session-based-temporal.html).
  The policy engine returns an HTTP 409 `ConflictException` to in-flight sessions.
  To resume, you must start a new session with a new session ID.
  """
  @spec update_policy(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_policy_request(),
          list()
        ) ::
          {:ok, update_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_policy_errors()}
  def update_policy(%Client{} = client, policy_engine_id, policy_id, input, options \\ []) do
    url_path =
      "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}/policies/#{AWS.Util.encode_uri(policy_id)}"

    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :patch,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing policy engine within the AgentCore Policy system.

  This operation allows modification of the policy engine description while
  maintaining its identity. This is an asynchronous operation. Use the
  `GetPolicyEngine` operation to poll the `status` field to track completion.
  """
  @spec update_policy_engine(map(), String.t() | atom(), update_policy_engine_request(), list()) ::
          {:ok, update_policy_engine_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_policy_engine_errors()}
  def update_policy_engine(%Client{} = client, policy_engine_id, input, options \\ []) do
    url_path = "/policy-engines/#{AWS.Util.encode_uri(policy_engine_id)}"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :patch,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing registry.

  This operation uses PATCH semantics, so you only need to specify the fields you
  want to change.
  """
  @spec update_registry(map(), String.t() | atom(), update_registry_request(), list()) ::
          {:ok, update_registry_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_registry_errors()}
  def update_registry(%Client{} = client, registry_id, input, options \\ []) do
    url_path = "/registries/#{AWS.Util.encode_uri(registry_id)}"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :patch,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing registry record.

  This operation uses PATCH semantics, so you only need to specify the fields you
  want to change. The update is processed asynchronously and returns HTTP 202
  Accepted.
  """
  @spec update_registry_record(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_registry_record_request(),
          list()
        ) ::
          {:ok, update_registry_record_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_registry_record_errors()}
  def update_registry_record(%Client{} = client, record_id, registry_id, input, options \\ []) do
    url_path =
      "/registries/#{AWS.Util.encode_uri(registry_id)}/records/#{AWS.Util.encode_uri(record_id)}"

    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :patch,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates the status of a registry record.

  Use this operation to approve, reject, or deprecate a registry record.
  """
  @spec update_registry_record_status(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_registry_record_status_request(),
          list()
        ) ::
          {:ok, update_registry_record_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_registry_record_status_errors()}
  def update_registry_record_status(
        %Client{} = client,
        record_id,
        registry_id,
        input,
        options \\ []
      ) do
    url_path =
      "/registries/#{AWS.Util.encode_uri(registry_id)}/records/#{AWS.Util.encode_uri(record_id)}/status"

    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :patch,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      202
    )
  end

  @doc """
  Updates an existing workload identity.
  """
  @spec update_workload_identity(map(), update_workload_identity_request(), list()) ::
          {:ok, update_workload_identity_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_workload_identity_errors()}
  def update_workload_identity(%Client{} = client, input, options \\ []) do
    url_path = "/identities/UpdateWorkloadIdentity"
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
