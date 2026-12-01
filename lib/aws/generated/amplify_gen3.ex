# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.AmplifyGen3 do
  @moduledoc """
  Provides API operations to create and manage Amplify Gen 3 apps, environments,
  deployments, custom domains, integrations, and related resources.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:

      accept_fork_pull_request_deployment_request() :: %{
        optional("PullRequestNumber") => String.t() | atom(),
        required("CommitSha") => String.t() | atom(),
        required("EnvironmentName") => String.t() | atom()
      }

  """
  @type accept_fork_pull_request_deployment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      accept_fork_pull_request_deployment_response() :: %{
        "Outcome" => list(any())
      }

  """
  @type accept_fork_pull_request_deployment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      access_control_summary() :: %{
        "EnabledAt" => [non_neg_integer()],
        "EnvironmentName" => String.t() | atom(),
        "ProviderType" => list(any()),
        "Rule" => list(),
        "Scope" => list(any()),
        "Status" => list(any())
      }

  """
  @type access_control_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      access_denied_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      access_log_config() :: %{
        "CloudWatchLogsConfig" => cloud_watch_logs_delivery_config(),
        "S3Config" => s3_delivery_config()
      }

  """
  @type access_log_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      access_log_config_request() :: %{
        "CloudWatchLogsConfig" => cloud_watch_logs_delivery_config_request(),
        "S3Config" => s3_delivery_config_request()
      }

  """
  @type access_log_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      access_rule_condition() :: %{
        "Key" => [String.t() | atom()],
        "Operator" => list(any()),
        "Value" => [String.t() | atom()]
      }

  """
  @type access_rule_condition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      alias_routing() :: %{
        "AliasArn" => String.t() | atom()
      }

  """
  @type alias_routing() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      alias_summary() :: %{
        "AliasArn" => String.t() | atom(),
        "AliasName" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "RoutingConfig" => list(routing_config_entry()),
        "Type" => list(any()),
        "UpdatedAt" => [non_neg_integer()],
        "Url" => String.t() | atom()
      }

  """
  @type alias_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      api_key_summary() :: %{
        "ApiKeyId" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "Status" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type api_key_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_backend() :: %{
        "DatabaseUsage" => backend_database_usage(),
        "MigrationsDirectory" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type app_backend() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_backend_request() :: %{
        "MigrationsDirectory" => String.t() | atom()
      }

  """
  @type app_backend_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_build_config() :: %{
        "BuildCommand" => [String.t() | atom()],
        "InstallCommand" => [String.t() | atom()],
        "OutputDirectory" => [String.t() | atom()],
        "RootDirectory" => [String.t() | atom()]
      }

  """
  @type app_build_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_build_config_request() :: %{
        "BuildCommand" => [String.t() | atom()],
        "InstallCommand" => [String.t() | atom()],
        "OutputDirectory" => [String.t() | atom()],
        "RootDirectory" => [String.t() | atom()]
      }

  """
  @type app_build_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_git_hub_source() :: %{
        "RepositoryUrl" => [String.t() | atom()]
      }

  """
  @type app_git_hub_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_git_hub_source_request() :: %{
        "ProductionBranch" => [String.t() | atom()],
        "RepositoryUrl" => [String.t() | atom()]
      }

  """
  @type app_git_hub_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_git_lab_source() :: %{
        "Owner" => [String.t() | atom()],
        "RepositoryUrl" => [String.t() | atom()]
      }

  """
  @type app_git_lab_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_git_lab_source_request() :: %{
        "Owner" => [String.t() | atom()],
        "ProductionBranch" => [String.t() | atom()],
        "RepositoryUrl" => [String.t() | atom()]
      }

  """
  @type app_git_lab_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_limit() :: %{
        "Arn" => String.t() | atom(),
        "Current" => [integer()],
        "Region" => [String.t() | atom()],
        "TargetLimit" => [integer()]
      }

  """
  @type app_limit() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_summary() :: %{
        "AppArn" => String.t() | atom(),
        "AppName" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "SourceConfig" => list(),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type app_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_update_build_config_request() :: %{
        "BuildCommand" => [String.t() | atom()],
        "InstallCommand" => [String.t() | atom()],
        "OutputDirectory" => [String.t() | atom()],
        "RootDirectory" => [String.t() | atom()]
      }

  """
  @type app_update_build_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_update_git_hub_source_request() :: %{
        "RepositoryUrl" => [String.t() | atom()]
      }

  """
  @type app_update_git_hub_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_update_git_lab_source_request() :: %{
        "Owner" => [String.t() | atom()],
        "RepositoryUrl" => [String.t() | atom()]
      }

  """
  @type app_update_git_lab_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_update_web_config_request() :: %{
        "BuildConfig" => app_update_build_config_request()
      }

  """
  @type app_update_web_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_web_config() :: %{
        "BuildConfig" => app_build_config()
      }

  """
  @type app_web_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_web_config_request() :: %{
        "BuildConfig" => app_build_config_request()
      }

  """
  @type app_web_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      backend_database_usage() :: %{
        "LastUsedAt" => [non_neg_integer()],
        "MonthlyBackendCapacityUnitHours" => [float()]
      }

  """
  @type backend_database_usage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      bedrock_configuration() :: %{
        "ModelId" => [String.t() | atom()],
        "RegionName" => [String.t() | atom()]
      }

  """
  @type bedrock_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      branch_backend() :: %{
        "Auth" => String.t() | atom(),
        "DatabaseConfig" => branch_database_configuration(),
        "DatabaseConnection" => branch_database_connection(),
        "DatabaseUsage" => branch_database_usage(),
        "Status" => list(any()),
        "Url" => String.t() | atom()
      }

  """
  @type branch_backend() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      branch_database_configuration() :: %{
        "BackupRetentionDays" => [integer()],
        "MaxBackendCapacityUnits" => [integer()]
      }

  """
  @type branch_database_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      branch_database_connection() :: %{
        "DatabaseName" => [String.t() | atom()],
        "Host" => [String.t() | atom()],
        "Port" => [integer()],
        "Username" => [String.t() | atom()]
      }

  """
  @type branch_database_connection() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      branch_database_usage() :: %{
        "Connections" => [integer()],
        "LastUsedAt" => [non_neg_integer()],
        "MonthlyBackendCapacityUnitHours" => [float()],
        "SampledAt" => [non_neg_integer()],
        "StorageBytes" => [float()]
      }

  """
  @type branch_database_usage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      branch_summary() :: %{
        "BranchArn" => String.t() | atom(),
        "BranchName" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "GitBranchName" => String.t() | atom(),
        "SourceBranch" => restore_source_branch()
      }

  """
  @type branch_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      build_step() :: %{
        "EndedAt" => [non_neg_integer()],
        "StartedAt" => [non_neg_integer()],
        "Status" => list(any())
      }

  """
  @type build_step() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cancel_gradual_rollout_request() :: %{}

  """
  @type cancel_gradual_rollout_request() :: %{}

  @typedoc """

  ## Example:

      cancel_gradual_rollout_response() :: %{}

  """
  @type cancel_gradual_rollout_response() :: %{}

  @typedoc """

  ## Example:

      cloud_watch_logs_delivery_config() :: %{
        "LogGroupArn" => [String.t() | atom()],
        "SamplingRate" => integer(),
        "Status" => list(any())
      }

  """
  @type cloud_watch_logs_delivery_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cloud_watch_logs_delivery_config_request() :: %{
        "SamplingRate" => integer(),
        "Status" => list(any())
      }

  """
  @type cloud_watch_logs_delivery_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connector_reference_summary() :: %{
        "AppArn" => String.t() | atom(),
        "AppName" => String.t() | atom(),
        "ConnectionTypes" => list(list(any())()),
        "EnvironmentArn" => String.t() | atom(),
        "EnvironmentName" => String.t() | atom()
      }

  """
  @type connector_reference_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_app_request() :: %{
        optional("Backend") => app_backend_request(),
        optional("SourceConfig") => list(),
        optional("Tags") => map(),
        optional("Web") => app_web_config_request(),
        required("AppName") => String.t() | atom(),
        required("DefaultEnvironmentsConfiguration") => list(default_environment_configuration())
      }

  """
  @type create_app_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_app_response() :: %{
        "AppArn" => String.t() | atom()
      }

  """
  @type create_app_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_deployment_request() :: %{
        optional("BranchArn") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("PublishableKeyAction") => list(any()),
        optional("SourceConfig") => list(),
        optional("Tags") => map()
      }

  """
  @type create_deployment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_deployment_response() :: %{
        "DeploymentArn" => String.t() | atom(),
        "DeploymentId" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type create_deployment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_domain_association_request() :: %{
        optional("Tags") => map(),
        required("DnsManagementType") => list(any()),
        required("DomainName") => String.t() | atom(),
        required("Routing") => list()
      }

  """
  @type create_domain_association_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_domain_association_response() :: %{
        "DnsRecords" => list(dns_record()),
        "DomainAssociationArn" => String.t() | atom(),
        "DomainStatus" => list(any())
      }

  """
  @type create_domain_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_environment_request() :: %{
        optional("Backend") => environment_backend_config_request(),
        optional("EnvironmentRolePermissionMode") => list(any()),
        optional("GradualRolloutConfig") => list(),
        optional("NetworkConfig") => environment_network_config_request(),
        optional("SourceConfig") => list(),
        optional("Tags") => map(),
        optional("Web") => environment_web_config_request(),
        required("EnvironmentName") => String.t() | atom(),
        required("EnvironmentRoleArn") => String.t() | atom()
      }

  """
  @type create_environment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_environment_response() :: %{
        "EnvironmentArn" => String.t() | atom()
      }

  """
  @type create_environment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_integration_configuration_request() :: %{
        optional("EnvironmentVariables") => list(integration_environment_variable_input()),
        optional("ResourceConfiguration") => list(),
        optional("Tags") => map(),
        required("IntegrationName") => String.t() | atom(),
        required("IntegrationTypeId") => String.t() | atom()
      }

  """
  @type create_integration_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_integration_configuration_response() :: %{
        "IntegrationArn" => String.t() | atom()
      }

  """
  @type create_integration_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_integration_connection_request() :: %{
        required("EnvironmentArn") => String.t() | atom(),
        required("IntegrationArn") => String.t() | atom()
      }

  """
  @type create_integration_connection_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_integration_connection_response() :: %{
        "ConnectionId" => String.t() | atom(),
        "IntegrationName" => String.t() | atom()
      }

  """
  @type create_integration_connection_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_network_connector_request() :: %{
        optional("Tags") => map(),
        required("NetworkConnectorName") => String.t() | atom(),
        required("NetworkConnectorRoleArn") => String.t() | atom(),
        required("SecurityGroupIds") => list(String.t() | atom()),
        required("SubnetIds") => list(String.t() | atom())
      }

  """
  @type create_network_connector_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_network_connector_response() :: %{
        "Status" => list(any())
      }

  """
  @type create_network_connector_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_source_upload_request() :: %{
        required("ZipUpload") => zip_upload_request()
      }

  """
  @type create_source_upload_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_source_upload_response() :: %{
        "SourceUploadId" => String.t() | atom(),
        "UploadExpiresAt" => [non_neg_integer()],
        "ZipUpload" => zip_upload()
      }

  """
  @type create_source_upload_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_configuration() :: %{
        "ResourceArn" => [String.t() | atom()]
      }

  """
  @type custom_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      database_cloud_watch_logs_delivery_config() :: %{
        "LogGroupArn" => [String.t() | atom()],
        "SamplingRate" => integer(),
        "Status" => list(any())
      }

  """
  @type database_cloud_watch_logs_delivery_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      database_cloud_watch_logs_delivery_config_request() :: %{
        "SamplingRate" => integer(),
        "Status" => list(any())
      }

  """
  @type database_cloud_watch_logs_delivery_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      database_config() :: %{
        "BackupRetentionDays" => [integer()],
        "MaxBackendCapacityUnits" => [integer()]
      }

  """
  @type database_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      database_config_request() :: %{
        "BackupRetentionDays" => [integer()],
        "MaxBackendCapacityUnits" => [integer()]
      }

  """
  @type database_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      database_log_config() :: %{
        "CloudWatchLogsConfig" => database_cloud_watch_logs_delivery_config(),
        "S3Config" => database_s3_delivery_config()
      }

  """
  @type database_log_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      database_log_config_request() :: %{
        "CloudWatchLogsConfig" => database_cloud_watch_logs_delivery_config_request(),
        "S3Config" => database_s3_delivery_config_request()
      }

  """
  @type database_log_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      database_s3_delivery_config() :: %{
        "BucketArn" => [String.t() | atom()],
        "SamplingRate" => integer(),
        "Status" => list(any())
      }

  """
  @type database_s3_delivery_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      database_s3_delivery_config_request() :: %{
        "BucketArn" => [String.t() | atom()],
        "SamplingRate" => integer(),
        "Status" => list(any())
      }

  """
  @type database_s3_delivery_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      default_environment_configuration() :: %{
        "Backend" => environment_backend_config_request(),
        "EnvironmentNetworkConfig" => environment_network_config_request(),
        "EnvironmentPermissionsConfig" => environment_permissions_config_request(),
        "EnvironmentType" => list(any())
      }

  """
  @type default_environment_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_alias_request() :: %{}

  """
  @type delete_alias_request() :: %{}

  @typedoc """

  ## Example:

      delete_alias_response() :: %{}

  """
  @type delete_alias_response() :: %{}

  @typedoc """

  ## Example:

      delete_app_request() :: %{}

  """
  @type delete_app_request() :: %{}

  @typedoc """

  ## Example:

      delete_app_response() :: %{}

  """
  @type delete_app_response() :: %{}

  @typedoc """

  ## Example:

      delete_backend_from_app_request() :: %{}

  """
  @type delete_backend_from_app_request() :: %{}

  @typedoc """

  ## Example:

      delete_backend_from_app_response() :: %{}

  """
  @type delete_backend_from_app_response() :: %{}

  @typedoc """

  ## Example:

      delete_branch_request() :: %{}

  """
  @type delete_branch_request() :: %{}

  @typedoc """

  ## Example:

      delete_branch_response() :: %{}

  """
  @type delete_branch_response() :: %{}

  @typedoc """

  ## Example:

      delete_deployment_request() :: %{}

  """
  @type delete_deployment_request() :: %{}

  @typedoc """

  ## Example:

      delete_deployment_response() :: %{}

  """
  @type delete_deployment_response() :: %{}

  @typedoc """

  ## Example:

      delete_domain_association_request() :: %{}

  """
  @type delete_domain_association_request() :: %{}

  @typedoc """

  ## Example:

      delete_domain_association_response() :: %{
        "DomainStatus" => list(any())
      }

  """
  @type delete_domain_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_environment_request() :: %{}

  """
  @type delete_environment_request() :: %{}

  @typedoc """

  ## Example:

      delete_environment_response() :: %{}

  """
  @type delete_environment_response() :: %{}

  @typedoc """

  ## Example:

      delete_environment_variables_request() :: %{
        required("Keys") => list(String.t() | atom())
      }

  """
  @type delete_environment_variables_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_environment_variables_response() :: %{}

  """
  @type delete_environment_variables_response() :: %{}

  @typedoc """

  ## Example:

      delete_git_connection_request() :: %{
        required("Owner") => String.t() | atom(),
        required("Provider") => list(any())
      }

  """
  @type delete_git_connection_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_identity_provider_config_request() :: %{}

  """
  @type delete_identity_provider_config_request() :: %{}

  @typedoc """

  ## Example:

      delete_identity_provider_config_response() :: %{}

  """
  @type delete_identity_provider_config_response() :: %{}

  @typedoc """

  ## Example:

      delete_integration_configuration_request() :: %{}

  """
  @type delete_integration_configuration_request() :: %{}

  @typedoc """

  ## Example:

      delete_integration_configuration_response() :: %{}

  """
  @type delete_integration_configuration_response() :: %{}

  @typedoc """

  ## Example:

      delete_integration_connection_request() :: %{}

  """
  @type delete_integration_connection_request() :: %{}

  @typedoc """

  ## Example:

      delete_integration_connection_response() :: %{}

  """
  @type delete_integration_connection_response() :: %{}

  @typedoc """

  ## Example:

      delete_network_connector_request() :: %{}

  """
  @type delete_network_connector_request() :: %{}

  @typedoc """

  ## Example:

      delete_network_connector_response() :: %{
        "Status" => list(any())
      }

  """
  @type delete_network_connector_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_source_upload_request() :: %{}

  """
  @type delete_source_upload_request() :: %{}

  @typedoc """

  ## Example:

      deploy_step() :: %{
        "EndedAt" => [non_neg_integer()],
        "StartedAt" => [non_neg_integer()],
        "Status" => list(any())
      }

  """
  @type deploy_step() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deployment_backend() :: %{
        "Auth" => String.t() | atom(),
        "Database" => database_config(),
        "MigrationsDirectory" => String.t() | atom()
      }

  """
  @type deployment_backend() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deployment_branch() :: %{
        "Backend" => deployment_branch_backend(),
        "BranchArn" => String.t() | atom(),
        "BranchName" => String.t() | atom()
      }

  """
  @type deployment_branch() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deployment_branch_backend() :: %{
        "PublishableKeyId" => String.t() | atom(),
        "Url" => String.t() | atom()
      }

  """
  @type deployment_branch_backend() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deployment_git_source() :: %{
        "Author" => [String.t() | atom()],
        "CommitId" => [String.t() | atom()],
        "CommitMessage" => [String.t() | atom()],
        "GitRef" => [String.t() | atom()],
        "RepositoryUrl" => [String.t() | atom()]
      }

  """
  @type deployment_git_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deployment_git_source_request() :: %{
        "GitRef" => [String.t() | atom()]
      }

  """
  @type deployment_git_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deployment_manual_upload_source() :: %{
        "SourceType" => list(any()),
        "SourceUploadId" => String.t() | atom()
      }

  """
  @type deployment_manual_upload_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deployment_manual_upload_source_request() :: %{
        "SourceType" => list(any()),
        "SourceUploadId" => String.t() | atom()
      }

  """
  @type deployment_manual_upload_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deployment_steps() :: %{
        "Build" => build_step(),
        "Deploy" => deploy_step(),
        "Migration" => migration_step()
      }

  """
  @type deployment_steps() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deployment_summary() :: %{
        "AppName" => String.t() | atom(),
        "BranchArn" => String.t() | atom(),
        "BranchName" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "DeploymentArn" => String.t() | atom(),
        "DeploymentId" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "DomainName" => String.t() | atom(),
        "EndedAt" => [non_neg_integer()],
        "EnvironmentName" => String.t() | atom(),
        "ExpiredAt" => [non_neg_integer()],
        "SourceConfig" => list(),
        "StartedAt" => [non_neg_integer()],
        "Status" => list(any()),
        "StatusReason" => String.t() | atom(),
        "StatusReasonCode" => list(any())
      }

  """
  @type deployment_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disable_access_control_request() :: %{}

  """
  @type disable_access_control_request() :: %{}

  @typedoc """

  ## Example:

      disable_access_control_response() :: %{}

  """
  @type disable_access_control_response() :: %{}

  @typedoc """

  ## Example:

      dns_record() :: %{
        "Name" => [String.t() | atom()],
        "Purpose" => list(any()),
        "Type" => list(any()),
        "Value" => [String.t() | atom()]
      }

  """
  @type dns_record() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_association_account_summary() :: %{
        "AppName" => String.t() | atom(),
        "DomainName" => String.t() | atom(),
        "DomainStatus" => list(any()),
        "Routing" => list()
      }

  """
  @type domain_association_account_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_association_summary() :: %{
        "DomainAssociationArn" => String.t() | atom(),
        "DomainName" => String.t() | atom(),
        "DomainStatus" => list(any()),
        "Routing" => list()
      }

  """
  @type domain_association_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dsql_configuration() :: %{
        "ClusterArn" => [String.t() | atom()],
        "DatabaseUser" => [String.t() | atom()]
      }

  """
  @type dsql_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      enable_access_control_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Rule") => list(),
        optional("Scope") => list(any())
      }

  """
  @type enable_access_control_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      enable_access_control_response() :: %{
        "Status" => list(any()),
        "StatusReason" => [String.t() | atom()]
      }

  """
  @type enable_access_control_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_alias_config() :: %{
        "RoutingMode" => list(any())
      }

  """
  @type environment_alias_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_backend() :: %{
        "Auth" => String.t() | atom(),
        "Database" => database_config(),
        "DatabaseLogConfig" => database_log_config()
      }

  """
  @type environment_backend() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_backend_config_request() :: %{
        "Auth" => String.t() | atom(),
        "Database" => database_config_request()
      }

  """
  @type environment_backend_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_backend_summary() :: %{
        "DatabaseLogConfig" => database_log_config()
      }

  """
  @type environment_backend_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_git_source() :: %{
        "BranchMatchPatterns" => list([String.t() | atom()]()),
        "DeploymentTriggerEvents" => list(list(any())())
      }

  """
  @type environment_git_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_git_source_request() :: %{
        "BranchMatchPatterns" => list([String.t() | atom()]()),
        "DeploymentTriggerEvents" => list(list(any())())
      }

  """
  @type environment_git_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_network_config() :: %{
        "BuildNetworkConnectorArn" => String.t() | atom(),
        "ComputeNetworkConnectorArn" => String.t() | atom()
      }

  """
  @type environment_network_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_network_config_request() :: %{
        "BuildNetworkConnectorArn" => String.t() | atom(),
        "ComputeNetworkConnectorArn" => String.t() | atom()
      }

  """
  @type environment_network_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_permissions_config_request() :: %{
        "ExecutionRoleArn" => String.t() | atom(),
        "PermissionMode" => list(any())
      }

  """
  @type environment_permissions_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_summary() :: %{
        "AppName" => String.t() | atom(),
        "Backend" => environment_backend_summary(),
        "CreatedAt" => [non_neg_integer()],
        "EnvironmentArn" => String.t() | atom(),
        "EnvironmentName" => String.t() | atom(),
        "SourceConfig" => list(),
        "Type" => list(any()),
        "UpdatedAt" => [non_neg_integer()],
        "WafLogConfigs" => list(waf_log_config()),
        "Web" => environment_web_config_summary()
      }

  """
  @type environment_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_update_backend_request() :: %{
        "Auth" => String.t() | atom(),
        "Database" => database_config_request(),
        "DatabaseLogConfig" => database_log_config_request()
      }

  """
  @type environment_update_backend_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_update_network_config_request() :: %{
        "BuildNetworkConnectorArn" => String.t() | atom(),
        "ComputeNetworkConnectorArn" => String.t() | atom()
      }

  """
  @type environment_update_network_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_update_web_config_request() :: %{
        "AccessLogConfig" => access_log_config_request(),
        "EnvironmentAliasConfig" => environment_alias_config(),
        "SkewProtectionConfig" => skew_protection_config()
      }

  """
  @type environment_update_web_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_variable_input() :: %{
        "Comment" => String.t() | atom(),
        "Key" => String.t() | atom(),
        "Scope" => list(any()),
        "Type" => list(any()),
        "Value" => String.t() | atom()
      }

  """
  @type environment_variable_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_variable_output() :: %{
        "Comment" => String.t() | atom(),
        "Key" => String.t() | atom(),
        "Scope" => list(any()),
        "SourceIntegrationArn" => String.t() | atom(),
        "Type" => list(any()),
        "Value" => String.t() | atom()
      }

  """
  @type environment_variable_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_web_config() :: %{
        "AccessLogConfig" => access_log_config(),
        "EnvironmentAliasConfig" => environment_alias_config(),
        "SkewProtectionConfig" => skew_protection_config()
      }

  """
  @type environment_web_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_web_config_request() :: %{
        "EnvironmentAliasConfig" => environment_alias_config(),
        "SkewProtectionConfig" => skew_protection_config()
      }

  """
  @type environment_web_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_web_config_summary() :: %{
        "AccessLogConfig" => access_log_config()
      }

  """
  @type environment_web_config_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      file_reference() :: %{
        "AbsolutePath" => [String.t() | atom()],
        "RelativePath" => [String.t() | atom()]
      }

  """
  @type file_reference() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      folder_reference() :: %{
        "AbsolutePath" => [String.t() | atom()],
        "RelativePath" => [String.t() | atom()]
      }

  """
  @type folder_reference() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_access_control_request() :: %{}

  """
  @type get_access_control_request() :: %{}

  @typedoc """

  ## Example:

      get_access_control_response() :: %{
        "AppName" => String.t() | atom(),
        "EnabledAt" => [non_neg_integer()],
        "EnvironmentName" => String.t() | atom(),
        "ProviderType" => list(any()),
        "Rule" => list(),
        "Scope" => list(any()),
        "Status" => list(any()),
        "StatusReason" => [String.t() | atom()],
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type get_access_control_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_alias_request() :: %{}

  """
  @type get_alias_request() :: %{}

  @typedoc """

  ## Example:

      get_alias_response() :: %{
        "AliasArn" => String.t() | atom(),
        "AliasName" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "GradualRolloutConfig" => list(),
        "GradualRolloutState" => gradual_rollout_state(),
        "RoutingConfig" => list(routing_config_entry()),
        "Type" => list(any()),
        "UpdatedAt" => [non_neg_integer()],
        "Url" => String.t() | atom()
      }

  """
  @type get_alias_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_api_key_request() :: %{
        required("BranchArn") => String.t() | atom()
      }

  """
  @type get_api_key_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_api_key_response() :: %{
        "ApiKey" => String.t() | atom(),
        "ApiKeyId" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "Status" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type get_api_key_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_request() :: %{}

  """
  @type get_app_request() :: %{}

  @typedoc """

  ## Example:

      get_app_response() :: %{
        "AppArn" => String.t() | atom(),
        "AppName" => String.t() | atom(),
        "Backend" => app_backend(),
        "CreatedAt" => [non_neg_integer()],
        "SourceConfig" => list(),
        "UpdatedAt" => [non_neg_integer()],
        "WafConfigs" => list(waf_config()),
        "Web" => app_web_config()
      }

  """
  @type get_app_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_branch_request() :: %{}

  """
  @type get_branch_request() :: %{}

  @typedoc """

  ## Example:

      get_branch_response() :: %{
        "AppName" => String.t() | atom(),
        "Backend" => branch_backend(),
        "BranchArn" => String.t() | atom(),
        "BranchName" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "EnvironmentName" => String.t() | atom(),
        "GitBranchName" => String.t() | atom(),
        "SourceBranch" => restore_source_branch()
      }

  """
  @type get_branch_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_deployment_request() :: %{}

  """
  @type get_deployment_request() :: %{}

  @typedoc """

  ## Example:

      get_deployment_response() :: %{
        "Aliases" => list(alias_summary()),
        "AppName" => String.t() | atom(),
        "Backend" => deployment_backend(),
        "Branch" => deployment_branch(),
        "CreatedAt" => [non_neg_integer()],
        "DeploymentArn" => String.t() | atom(),
        "DeploymentId" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "DomainName" => String.t() | atom(),
        "EndedAt" => [non_neg_integer()],
        "EnvironmentName" => String.t() | atom(),
        "EnvironmentVariables" => list(environment_variable_output()),
        "ExpiredAt" => [non_neg_integer()],
        "SessionPolicy" => String.t() | atom(),
        "SourceConfig" => list(),
        "StartedAt" => [non_neg_integer()],
        "Status" => list(any()),
        "StatusReason" => String.t() | atom(),
        "StatusReasonCode" => list(any()),
        "Steps" => deployment_steps()
      }

  """
  @type get_deployment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_domain_association_request() :: %{}

  """
  @type get_domain_association_request() :: %{}

  @typedoc """

  ## Example:

      get_domain_association_response() :: %{
        "AppName" => String.t() | atom(),
        "CertificateStatus" => list(any()),
        "CreatedAt" => [non_neg_integer()],
        "DnsManagementType" => list(any()),
        "DnsRecords" => list(dns_record()),
        "DomainAssociationArn" => String.t() | atom(),
        "DomainName" => String.t() | atom(),
        "DomainStatus" => list(any()),
        "OwnershipVerificationStatus" => list(any()),
        "Routing" => list(),
        "StatusMessage" => [String.t() | atom()],
        "StatusReasonCode" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type get_domain_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_domain_connect_url_request() :: %{
        optional("CallbackUrl") => String.t() | atom()
      }

  """
  @type get_domain_connect_url_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_domain_connect_url_response() :: %{
        "ProviderDisplayName" => String.t() | atom(),
        "ProviderId" => String.t() | atom(),
        "SignedRedirectUrl" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type get_domain_connect_url_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_environment_request() :: %{}

  """
  @type get_environment_request() :: %{}

  @typedoc """

  ## Example:

      get_environment_response() :: %{
        "AppName" => String.t() | atom(),
        "Backend" => environment_backend(),
        "CreatedAt" => [non_neg_integer()],
        "EnvironmentArn" => String.t() | atom(),
        "EnvironmentName" => String.t() | atom(),
        "EnvironmentRoleArn" => String.t() | atom(),
        "EnvironmentRolePermissionMode" => list(any()),
        "GradualRolloutConfig" => list(),
        "NetworkConfig" => environment_network_config(),
        "SourceConfig" => list(),
        "Type" => list(any()),
        "UpdatedAt" => [non_neg_integer()],
        "WafLogConfigs" => list(waf_log_config()),
        "Web" => environment_web_config()
      }

  """
  @type get_environment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_environments_for_network_connector_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type get_environments_for_network_connector_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_environments_for_network_connector_response() :: %{
        "ConnectorReferences" => list(connector_reference_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type get_environments_for_network_connector_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_file_request() :: %{
        optional("RepositoryName") => String.t() | atom(),
        required("Branch") => String.t() | atom(),
        required("FilePath") => String.t() | atom(),
        required("Owner") => String.t() | atom(),
        required("Provider") => list(any()),
        required("RepositoryPath") => String.t() | atom()
      }

  """
  @type get_file_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_file_response() :: %{
        "Content" => [binary()],
        "FilePath" => [String.t() | atom()],
        "Sha" => [String.t() | atom()],
        "Size" => [float()]
      }

  """
  @type get_file_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_folder_request() :: %{
        optional("RepositoryName") => String.t() | atom(),
        required("Branch") => String.t() | atom(),
        required("FolderPath") => String.t() | atom(),
        required("Owner") => String.t() | atom(),
        required("Provider") => list(any()),
        required("RepositoryPath") => String.t() | atom()
      }

  """
  @type get_folder_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_folder_response() :: %{
        "Files" => list(file_reference()),
        "FolderPath" => [String.t() | atom()],
        "SubFolders" => list(folder_reference())
      }

  """
  @type get_folder_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_identity_provider_config_request() :: %{}

  """
  @type get_identity_provider_config_request() :: %{}

  @typedoc """

  ## Example:

      get_identity_provider_config_response() :: %{
        "AppName" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "IdentityProviderConfig" => list(),
        "IdentityProviderName" => String.t() | atom(),
        "Status" => list(any()),
        "StatusReason" => [String.t() | atom()],
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type get_identity_provider_config_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_integration_configuration_request() :: %{}

  """
  @type get_integration_configuration_request() :: %{}

  @typedoc """

  ## Example:

      get_integration_configuration_response() :: %{
        "CreatedAt" => [non_neg_integer()],
        "EnvironmentVariables" => list(integration_environment_variable()),
        "IntegrationArn" => String.t() | atom(),
        "IntegrationName" => String.t() | atom(),
        "IntegrationTypeId" => String.t() | atom(),
        "ResourceConfiguration" => list(),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type get_integration_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_integration_connection_request() :: %{}

  """
  @type get_integration_connection_request() :: %{}

  @typedoc """

  ## Example:

      get_integration_connection_response() :: %{
        "ConnectionId" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "EnvironmentArn" => String.t() | atom(),
        "IntegrationArn" => String.t() | atom(),
        "IntegrationName" => String.t() | atom(),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type get_integration_connection_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_network_connector_request() :: %{}

  """
  @type get_network_connector_request() :: %{}

  @typedoc """

  ## Example:

      get_network_connector_response() :: %{
        "CreatedAt" => [non_neg_integer()],
        "NetworkConnectorArn" => String.t() | atom(),
        "NetworkConnectorName" => String.t() | atom(),
        "NetworkConnectorRoleArn" => String.t() | atom(),
        "SecurityGroupIds" => list(String.t() | atom()),
        "Status" => list(any()),
        "StatusReason" => [String.t() | atom()],
        "SubnetIds" => list(String.t() | atom()),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type get_network_connector_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_restore_window_request() :: %{
        required("BranchArn") => String.t() | atom()
      }

  """
  @type get_restore_window_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_restore_window_response() :: %{
        "EarliestRestorableTime" => [non_neg_integer()],
        "LatestRestorableTime" => [non_neg_integer()]
      }

  """
  @type get_restore_window_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_source_upload_request() :: %{}

  """
  @type get_source_upload_request() :: %{}

  @typedoc """

  ## Example:

      get_source_upload_response() :: %{
        "CreatedAt" => [non_neg_integer()],
        "SizeInBytes" => float(),
        "SourceUploadId" => String.t() | atom(),
        "UploadExpiresAt" => [non_neg_integer()],
        "ZipUpload" => zip_upload()
      }

  """
  @type get_source_upload_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      git_branch_summary() :: %{
        "Name" => [String.t() | atom()]
      }

  """
  @type git_branch_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      git_connection_disconnected_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type git_connection_disconnected_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      git_connection_summary() :: %{
        "Owner" => [String.t() | atom()],
        "Provider" => list(any())
      }

  """
  @type git_connection_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      gradual_rollout_state() :: %{
        "CurrentStageIndex" => [integer()],
        "EndedAt" => [non_neg_integer()],
        "Schedule" => list(rollout_stage()),
        "SourceRoutingConfig" => list(routing_config_entry()),
        "StartedAt" => [non_neg_integer()],
        "Status" => list(any()),
        "TargetRoutingConfig" => list(routing_config_entry())
      }

  """
  @type gradual_rollout_state() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iam_identity_center_config() :: %{
        "GroupId" => [String.t() | atom()],
        "InstanceArn" => [String.t() | atom()]
      }

  """
  @type iam_identity_center_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      integration_configuration_summary() :: %{
        "CreatedAt" => [non_neg_integer()],
        "EnvironmentVariables" => list(integration_environment_variable()),
        "IntegrationArn" => String.t() | atom(),
        "IntegrationName" => String.t() | atom(),
        "IntegrationTypeId" => String.t() | atom(),
        "ResourceConfiguration" => list(),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type integration_configuration_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      integration_connection_summary() :: %{
        "ConnectionId" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "EnvironmentArn" => String.t() | atom(),
        "IntegrationArn" => String.t() | atom(),
        "IntegrationName" => String.t() | atom(),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type integration_connection_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      integration_environment_variable() :: %{
        "Key" => String.t() | atom(),
        "KeyOverride" => String.t() | atom(),
        "Type" => list(any()),
        "Value" => String.t() | atom()
      }

  """
  @type integration_environment_variable() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      integration_environment_variable_descriptor() :: %{
        "Key" => String.t() | atom()
      }

  """
  @type integration_environment_variable_descriptor() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      integration_environment_variable_input() :: %{
        "Key" => String.t() | atom(),
        "KeyOverride" => String.t() | atom(),
        "Type" => list(any()),
        "Value" => String.t() | atom()
      }

  """
  @type integration_environment_variable_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      integration_type() :: %{
        "EnvironmentVariables" => list(integration_environment_variable_descriptor()),
        "Id" => String.t() | atom(),
        "Name" => [String.t() | atom()]
      }

  """
  @type integration_type() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_exception() :: %{
        "message" => [String.t() | atom()],
        "retryAfterSeconds" => [integer()]
      }

  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_access_controls_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_access_controls_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_access_controls_response() :: %{
        "AccessControls" => list(access_control_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_access_controls_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_aliases_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_aliases_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_aliases_response() :: %{
        "Aliases" => list(alias_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_aliases_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_api_keys_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("Status") => list(any()),
        required("BranchArn") => String.t() | atom()
      }

  """
  @type list_api_keys_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_api_keys_response() :: %{
        "ApiKeys" => list(api_key_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_api_keys_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_apps_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_apps_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_apps_response() :: %{
        "Apps" => list(app_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_apps_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_branches_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_branches_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_branches_response() :: %{
        "Branches" => list(branch_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_branches_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_deployments_for_app_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_deployments_for_app_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_deployments_for_app_response() :: %{
        "Deployments" => list(deployment_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_deployments_for_app_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_deployments_for_environment_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_deployments_for_environment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_deployments_for_environment_response() :: %{
        "Deployments" => list(deployment_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_deployments_for_environment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domain_associations_for_account_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_domain_associations_for_account_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domain_associations_for_account_response() :: %{
        "DomainAssociations" => list(domain_association_account_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_domain_associations_for_account_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domain_associations_for_app_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_domain_associations_for_app_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domain_associations_for_app_response() :: %{
        "DomainAssociations" => list(domain_association_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_domain_associations_for_app_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_environment_variables_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_environment_variables_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_environment_variables_response() :: %{
        "EnvironmentVariables" => list(environment_variable_output()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_environment_variables_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_environments_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_environments_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_environments_response() :: %{
        "Environments" => list(environment_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_environments_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_git_branches_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("RepositoryName") => String.t() | atom(),
        required("Owner") => String.t() | atom(),
        required("Provider") => list(any()),
        required("RepositoryPath") => String.t() | atom()
      }

  """
  @type list_git_branches_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_git_branches_response() :: %{
        "Branches" => list(git_branch_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_git_branches_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_git_connections_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_git_connections_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_git_connections_response() :: %{
        "GitConnections" => list(git_connection_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_git_connections_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_integration_configurations_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_integration_configurations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_integration_configurations_response() :: %{
        "IntegrationConfigurations" => list(integration_configuration_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_integration_configurations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_integration_connections_request() :: %{
        optional("EnvironmentArn") => String.t() | atom(),
        optional("IntegrationArn") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_integration_connections_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_integration_connections_response() :: %{
        "IntegrationConnections" => list(integration_connection_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_integration_connections_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_integration_types_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_integration_types_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_integration_types_response() :: %{
        "IntegrationTypes" => list(integration_type()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_integration_types_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_network_connectors_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("StatusFilter") => list(any())
      }

  """
  @type list_network_connectors_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_network_connectors_response() :: %{
        "NetworkConnectors" => list(network_connector_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_network_connectors_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_plan_violations_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("TargetPlan") => list(any())
      }

  """
  @type list_plan_violations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_plan_violations_response() :: %{
        "NextToken" => String.t() | atom(),
        "Violations" => list(plan_violation())
      }

  """
  @type list_plan_violations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_repositories_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("Owner") => String.t() | atom(),
        required("Provider") => list(any())
      }

  """
  @type list_repositories_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_repositories_response() :: %{
        "NextToken" => String.t() | atom(),
        "Repositories" => list(repository_summary())
      }

  """
  @type list_repositories_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_source_uploads_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_source_uploads_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_source_uploads_response() :: %{
        "NextToken" => String.t() | atom(),
        "SourceUploads" => list(source_upload_summary())
      }

  """
  @type list_source_uploads_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_request() :: %{}

  """
  @type list_tags_for_resource_request() :: %{}

  @typedoc """

  ## Example:

      list_tags_for_resource_response() :: %{
        "Tags" => map()
      }

  """
  @type list_tags_for_resource_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_step() :: %{
        "AppliedMigrationNames" => list(String.t() | atom()),
        "EndedAt" => [non_neg_integer()],
        "SkippedMigrationNames" => list(String.t() | atom()),
        "StartedAt" => [non_neg_integer()],
        "Status" => list(any())
      }

  """
  @type migration_step() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_connector_summary() :: %{
        "NetworkConnectorArn" => String.t() | atom(),
        "NetworkConnectorName" => String.t() | atom(),
        "Status" => list(any()),
        "StatusReason" => [String.t() | atom()]
      }

  """
  @type network_connector_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      no_source() :: %{}

  """
  @type no_source() :: %{}

  @typedoc """

  ## Example:

      oidc_config() :: %{
        "AuthorizationEndpoint" => [String.t() | atom()],
        "AuthorizeRequestParams" => map(),
        "ClientId" => [String.t() | atom()],
        "ClientSecret" => String.t() | atom(),
        "GrantType" => list(any()),
        "IssuerUrl" => [String.t() | atom()],
        "RefreshTokenStrategy" => list(any()),
        "TokenEndpoint" => [String.t() | atom()],
        "TokenRequestParams" => map(),
        "TokenType" => list(any()),
        "TokenValidations" => list([String.t() | atom()]())
      }

  """
  @type oidc_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      oidc_config_output() :: %{
        "AuthorizationEndpoint" => [String.t() | atom()],
        "AuthorizeRequestParams" => map(),
        "ClientId" => [String.t() | atom()],
        "GrantType" => list(any()),
        "IssuerUrl" => [String.t() | atom()],
        "RefreshTokenStrategy" => list(any()),
        "TokenEndpoint" => [String.t() | atom()],
        "TokenRequestParams" => map(),
        "TokenType" => list(any()),
        "TokenValidations" => list([String.t() | atom()]())
      }

  """
  @type oidc_config_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      plan_violation() :: %{
        "AppLimits" => list(app_limit()),
        "Code" => list(any()),
        "Message" => [String.t() | atom()],
        "RegionLimits" => list(region_limit()),
        "Resources" => list(violation_resource())
      }

  """
  @type plan_violation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      preset_config() :: %{
        "Preset" => list(any())
      }

  """
  @type preset_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_environment_variables_request() :: %{
        required("EnvironmentVariables") => list(environment_variable_input())
      }

  """
  @type put_environment_variables_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_environment_variables_response() :: %{}

  """
  @type put_environment_variables_response() :: %{}

  @typedoc """

  ## Example:

      put_identity_provider_config_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("IdentityProviderConfig") => list(),
        required("IdentityProviderName") => String.t() | atom()
      }

  """
  @type put_identity_provider_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_identity_provider_config_response() :: %{
        "Status" => list(any()),
        "StatusReason" => [String.t() | atom()]
      }

  """
  @type put_identity_provider_config_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      redirect_routing() :: %{
        "StatusCode" => list(any()),
        "TargetUrl" => String.t() | atom()
      }

  """
  @type redirect_routing() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      region_limit() :: %{
        "Current" => [integer()],
        "Region" => [String.t() | atom()],
        "TargetLimit" => [integer()]
      }

  """
  @type region_limit() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      repository_summary() :: %{
        "CloneUrl" => [String.t() | atom()],
        "DefaultBranch" => [String.t() | atom()],
        "Name" => [String.t() | atom()],
        "Owner" => [String.t() | atom()],
        "Provider" => list(any()),
        "RepositoryPath" => [String.t() | atom()],
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type repository_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      reset_cache_input() :: %{
        required("AppName") => String.t() | atom(),
        required("CacheTags") => list(String.t() | atom()),
        required("DeploymentId") => String.t() | atom(),
        required("EnvironmentName") => String.t() | atom()
      }

  """
  @type reset_cache_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      reset_cache_output() :: %{}

  """
  @type reset_cache_output() :: %{}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      restore_branch_request() :: %{
        required("BranchArn") => String.t() | atom(),
        required("RestoreToTime") => [non_neg_integer()]
      }

  """
  @type restore_branch_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      restore_branch_response() :: %{
        "BranchArn" => String.t() | atom()
      }

  """
  @type restore_branch_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      restore_source_branch() :: %{
        "BranchArn" => String.t() | atom(),
        "BranchName" => String.t() | atom(),
        "RestoreToTime" => [non_neg_integer()]
      }

  """
  @type restore_source_branch() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resume_backend_request() :: %{}

  """
  @type resume_backend_request() :: %{}

  @typedoc """

  ## Example:

      resume_backend_response() :: %{
        "Status" => list(any())
      }

  """
  @type resume_backend_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      revoke_api_key_request() :: %{
        required("BranchArn") => String.t() | atom()
      }

  """
  @type revoke_api_key_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      revoke_api_key_response() :: %{
        "ApiKeyId" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type revoke_api_key_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      role_not_assumable_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type role_not_assumable_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rollout_stage() :: %{
        "EffectiveAt" => [non_neg_integer()],
        "Weight" => [integer()]
      }

  """
  @type rollout_stage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rotate_identity_provider_secret_request() :: %{
        required("ClientSecret") => String.t() | atom()
      }

  """
  @type rotate_identity_provider_secret_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rotate_identity_provider_secret_response() :: %{}

  """
  @type rotate_identity_provider_secret_response() :: %{}

  @typedoc """

  ## Example:

      routing_config_entry() :: %{
        "DeploymentId" => String.t() | atom(),
        "Weight" => [integer()]
      }

  """
  @type routing_config_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_configuration() :: %{
        "BucketArn" => [String.t() | atom()]
      }

  """
  @type s3_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_delivery_config() :: %{
        "BucketArn" => [String.t() | atom()],
        "SamplingRate" => integer(),
        "Status" => list(any())
      }

  """
  @type s3_delivery_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_delivery_config_request() :: %{
        "BucketArn" => [String.t() | atom()],
        "SamplingRate" => integer(),
        "Status" => list(any())
      }

  """
  @type s3_delivery_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "message" => [String.t() | atom()],
        "quotaCode" => [String.t() | atom()],
        "serviceCode" => [String.t() | atom()]
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      skew_protection_config() :: %{
        "CookieMaxAgeSeconds" => integer(),
        "Status" => list(any())
      }

  """
  @type skew_protection_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      source_upload_summary() :: %{
        "CreatedAt" => [non_neg_integer()],
        "SizeInBytes" => float(),
        "SourceUploadId" => String.t() | atom(),
        "UploadExpiresAt" => [non_neg_integer()]
      }

  """
  @type source_upload_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_authorization_flow_request() :: %{
        required("Provider") => list(any()),
        required("RedirectUrl") => [String.t() | atom()]
      }

  """
  @type start_authorization_flow_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_authorization_flow_response() :: %{
        "GitProviderAuthorizationUrl" => [String.t() | atom()]
      }

  """
  @type start_authorization_flow_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_cache_revalidation_input() :: %{
        optional("ExpirationPeriodSeconds") => integer(),
        required("AppName") => String.t() | atom(),
        required("CacheTags") => list(String.t() | atom()),
        required("DeploymentId") => String.t() | atom(),
        required("EnvironmentName") => String.t() | atom()
      }

  """
  @type start_cache_revalidation_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_cache_revalidation_output() :: %{}

  """
  @type start_cache_revalidation_output() :: %{}

  @typedoc """

  ## Example:

      tag_resource_request() :: %{
        required("Tags") => map()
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

      throttling_exception() :: %{
        "message" => [String.t() | atom()],
        "quotaCode" => [String.t() | atom()],
        "retryAfterSeconds" => [integer()],
        "serviceCode" => [String.t() | atom()]
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_request() :: %{
        required("TagKeys") => list(String.t() | atom())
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

      update_access_control_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Rule") => list(),
        optional("Scope") => list(any())
      }

  """
  @type update_access_control_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_access_control_response() :: %{
        "Status" => list(any()),
        "StatusReason" => [String.t() | atom()]
      }

  """
  @type update_access_control_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_alias_routing_request() :: %{
        optional("GradualRolloutConfig") => list(),
        required("RoutingConfig") => list(routing_config_entry())
      }

  """
  @type update_alias_routing_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_alias_routing_response() :: %{
        "GradualRolloutState" => gradual_rollout_state()
      }

  """
  @type update_alias_routing_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_app_request() :: %{
        optional("Backend") => app_backend_request(),
        optional("SourceConfig") => list(),
        optional("Web") => app_update_web_config_request()
      }

  """
  @type update_app_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_app_response() :: %{}

  """
  @type update_app_response() :: %{}

  @typedoc """

  ## Example:

      update_domain_association_request() :: %{
        optional("Routing") => list()
      }

  """
  @type update_domain_association_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_domain_association_response() :: %{
        "DomainStatus" => list(any())
      }

  """
  @type update_domain_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_environment_request() :: %{
        optional("Backend") => environment_update_backend_request(),
        optional("EnvironmentRoleArn") => String.t() | atom(),
        optional("EnvironmentRolePermissionMode") => list(any()),
        optional("GradualRolloutConfig") => list(),
        optional("NetworkConfig") => environment_update_network_config_request(),
        optional("SourceConfig") => list(),
        optional("WafLogConfigs") => list(waf_log_config_request()),
        optional("Web") => environment_update_web_config_request()
      }

  """
  @type update_environment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_environment_response() :: %{}

  """
  @type update_environment_response() :: %{}

  @typedoc """

  ## Example:

      update_integration_configuration_request() :: %{
        optional("EnvironmentVariables") => list(integration_environment_variable_input()),
        optional("IntegrationTypeId") => String.t() | atom(),
        optional("RemoveEnvironmentVariableKeys") => list(String.t() | atom()),
        optional("ResourceConfiguration") => list()
      }

  """
  @type update_integration_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_integration_configuration_response() :: %{}

  """
  @type update_integration_configuration_response() :: %{}

  @typedoc """

  ## Example:

      update_network_connector_request() :: %{
        optional("NetworkConnectorRoleArn") => String.t() | atom(),
        optional("SecurityGroupIds") => list(String.t() | atom()),
        optional("SubnetIds") => list(String.t() | atom())
      }

  """
  @type update_network_connector_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_network_connector_response() :: %{
        "Status" => list(any())
      }

  """
  @type update_network_connector_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      violation_resource() :: %{
        "Arn" => String.t() | atom()
      }

  """
  @type violation_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      waf_cloud_watch_logs_delivery_config() :: %{
        "LogGroupArn" => [String.t() | atom()],
        "SamplingRate" => integer(),
        "Scope" => list(any()),
        "Status" => list(any())
      }

  """
  @type waf_cloud_watch_logs_delivery_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      waf_cloud_watch_logs_delivery_config_request() :: %{
        "SamplingRate" => integer(),
        "Scope" => list(any()),
        "Status" => list(any())
      }

  """
  @type waf_cloud_watch_logs_delivery_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      waf_config() :: %{
        "StatusReason" => [String.t() | atom()],
        "StatusReasonCode" => list(any()),
        "WafStatus" => list(any()),
        "WebAclArn" => String.t() | atom()
      }

  """
  @type waf_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      waf_log_config() :: %{
        "CloudWatchLogsConfig" => waf_cloud_watch_logs_delivery_config(),
        "S3Config" => waf_s3_delivery_config()
      }

  """
  @type waf_log_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      waf_log_config_request() :: %{
        "CloudWatchLogsConfig" => waf_cloud_watch_logs_delivery_config_request(),
        "S3Config" => waf_s3_delivery_config_request()
      }

  """
  @type waf_log_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      waf_s3_delivery_config() :: %{
        "BucketArn" => [String.t() | atom()],
        "SamplingRate" => integer(),
        "Scope" => list(any()),
        "Status" => list(any())
      }

  """
  @type waf_s3_delivery_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      waf_s3_delivery_config_request() :: %{
        "BucketArn" => [String.t() | atom()],
        "SamplingRate" => integer(),
        "Scope" => list(any()),
        "Status" => list(any())
      }

  """
  @type waf_s3_delivery_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      zip_upload() :: %{
        "Digest" => String.t() | atom(),
        "UploadUrl" => String.t() | atom(),
        "UrlExpiresAt" => [non_neg_integer()]
      }

  """
  @type zip_upload() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      zip_upload_request() :: %{
        "Digest" => String.t() | atom()
      }

  """
  @type zip_upload_request() :: %{(String.t() | atom()) => any()}

  @type accept_fork_pull_request_deployment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type cancel_gradual_rollout_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_app_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_deployment_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | role_not_assumable_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type create_domain_association_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_environment_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_integration_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_integration_connection_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_network_connector_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_source_upload_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_alias_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_app_errors() ::
          throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_backend_from_app_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_branch_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_deployment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_domain_association_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_environment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_environment_variables_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_git_connection_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_identity_provider_config_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_integration_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_integration_connection_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_network_connector_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_source_upload_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type disable_access_control_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type enable_access_control_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_access_control_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_alias_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_api_key_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_app_errors() ::
          throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_branch_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_deployment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_domain_association_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_domain_connect_url_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_environment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_environments_for_network_connector_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_file_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | git_connection_disconnected_exception()
          | access_denied_exception()

  @type get_folder_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | git_connection_disconnected_exception()
          | access_denied_exception()

  @type get_identity_provider_config_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_integration_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_integration_connection_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_network_connector_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_restore_window_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_source_upload_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_access_controls_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_aliases_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_api_keys_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_apps_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_branches_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_deployments_for_app_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_deployments_for_environment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_domain_associations_for_account_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_domain_associations_for_app_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_environment_variables_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_environments_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_git_branches_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | git_connection_disconnected_exception()
          | access_denied_exception()

  @type list_git_connections_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_integration_configurations_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_integration_connections_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_integration_types_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_network_connectors_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_plan_violations_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_repositories_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | git_connection_disconnected_exception()
          | access_denied_exception()

  @type list_source_uploads_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_tags_for_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type put_environment_variables_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type put_identity_provider_config_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type reset_cache_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type restore_branch_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type resume_backend_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type revoke_api_key_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type rotate_identity_provider_secret_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type start_authorization_flow_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type start_cache_revalidation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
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

  @type update_access_control_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_alias_routing_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_app_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_domain_association_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_environment_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_integration_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type update_network_connector_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2025-09-18",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "amplifygen3",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "AmplifyGen3",
      signature_version: "v4",
      signing_name: "amplifygen3",
      target_prefix: nil
    }
  end

  @doc """
  Accepts a deployment for a specific commit from a forked-repository pull
  request.

  Each commit must be accepted before it can be deployed to a preview environment.
  """
  @spec accept_fork_pull_request_deployment(
          map(),
          String.t() | atom(),
          accept_fork_pull_request_deployment_request(),
          list()
        ) ::
          {:ok, accept_fork_pull_request_deployment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, accept_fork_pull_request_deployment_errors()}
  def accept_fork_pull_request_deployment(%Client{} = client, app_name, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/fork-pr-authorizations"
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
  Cancels an in-progress gradual rollout for an alias of an environment and
  returns traffic to the previous deployment.
  """
  @spec cancel_gradual_rollout(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          cancel_gradual_rollout_request(),
          list()
        ) ::
          {:ok, cancel_gradual_rollout_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_gradual_rollout_errors()}
  def cancel_gradual_rollout(
        %Client{} = client,
        alias_name,
        app_name,
        environment_name,
        input,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/aliases/#{AWS.Util.encode_uri(alias_name)}/rollout/cancel"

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
  Creates a new Amplify Gen 3 app.
  """
  @spec create_app(map(), create_app_request(), list()) ::
          {:ok, create_app_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_app_errors()}
  def create_app(%Client{} = client, input, options \\ []) do
    url_path = "/apps"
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
  Creates a deployment for an environment of a Gen 3 app.
  """
  @spec create_deployment(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          create_deployment_request(),
          list()
        ) ::
          {:ok, create_deployment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_deployment_errors()}
  def create_deployment(%Client{} = client, app_name, environment_name, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/deployments"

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
  Creates a domain association that connects a custom domain to a Gen 3 app.
  """
  @spec create_domain_association(
          map(),
          String.t() | atom(),
          create_domain_association_request(),
          list()
        ) ::
          {:ok, create_domain_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_domain_association_errors()}
  def create_domain_association(%Client{} = client, app_name, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/domains"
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
  Creates an environment for a Gen 3 app.
  """
  @spec create_environment(map(), String.t() | atom(), create_environment_request(), list()) ::
          {:ok, create_environment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_environment_errors()}
  def create_environment(%Client{} = client, app_name, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/environments"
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
  Creates an integration configuration that makes an external resource available
  to app environments.

  Amplify Gen 3 handles IAM permissions and credential management automatically,
  so there are no role assumptions in your application code.
  """
  @spec create_integration_configuration(
          map(),
          create_integration_configuration_request(),
          list()
        ) ::
          {:ok, create_integration_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_integration_configuration_errors()}
  def create_integration_configuration(%Client{} = client, input, options \\ []) do
    url_path = "/integration-configurations"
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
  Creates a connection between an integration configuration and an environment.
  """
  @spec create_integration_connection(map(), create_integration_connection_request(), list()) ::
          {:ok, create_integration_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_integration_connection_errors()}
  def create_integration_connection(%Client{} = client, input, options \\ []) do
    url_path = "/integration-connections"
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
  Creates a network connector that provides a Gen 3 app with access to a virtual
  private cloud (VPC).
  """
  @spec create_network_connector(map(), create_network_connector_request(), list()) ::
          {:ok, create_network_connector_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_network_connector_errors()}
  def create_network_connector(%Client{} = client, input, options \\ []) do
    url_path = "/network-connectors"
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
  Creates a source upload and returns a presigned URL for uploading application
  source artifacts from .zip files.
  """
  @spec create_source_upload(map(), create_source_upload_request(), list()) ::
          {:ok, create_source_upload_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_source_upload_errors()}
  def create_source_upload(%Client{} = client, input, options \\ []) do
    url_path = "/source-uploads"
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
  Deletes an alias for an environment of a Gen 3 app.
  """
  @spec delete_alias(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          delete_alias_request(),
          list()
        ) ::
          {:ok, delete_alias_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_alias_errors()}
  def delete_alias(
        %Client{} = client,
        alias_name,
        app_name,
        environment_name,
        input,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/aliases/#{AWS.Util.encode_uri(alias_name)}"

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
  Deletes a Gen 3 app.
  """
  @spec delete_app(map(), String.t() | atom(), delete_app_request(), list()) ::
          {:ok, delete_app_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_app_errors()}
  def delete_app(%Client{} = client, app_name, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}"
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
  Removes the backend from an app.

  The app remains as a frontend-only app. The request returns after the backend is
  detached from the app, and the backend and its branches are deleted
  asynchronously. This permanently deletes the backend's data. If the app has no
  backend, the request succeeds.
  """
  @spec delete_backend_from_app(
          map(),
          String.t() | atom(),
          delete_backend_from_app_request(),
          list()
        ) ::
          {:ok, delete_backend_from_app_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_backend_from_app_errors()}
  def delete_backend_from_app(%Client{} = client, app_name, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/backend"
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
  Deletes a branch of an environment and its data.

  The deletion happens asynchronously. You can't delete the production branch. You
  can delete other branches even while deployments use them.
  """
  @spec delete_branch(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          delete_branch_request(),
          list()
        ) ::
          {:ok, delete_branch_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_branch_errors()}
  def delete_branch(
        %Client{} = client,
        app_name,
        branch_name,
        environment_name,
        input,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/branches/#{AWS.Util.encode_uri(branch_name)}"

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
  Deletes a deployment for an environment of a Gen 3 app.
  """
  @spec delete_deployment(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          delete_deployment_request(),
          list()
        ) ::
          {:ok, delete_deployment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_deployment_errors()}
  def delete_deployment(
        %Client{} = client,
        app_name,
        deployment_id,
        environment_name,
        input,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/deployments/#{AWS.Util.encode_uri(deployment_id)}"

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
  Deletes a domain association for a Gen 3 app.
  """
  @spec delete_domain_association(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_domain_association_request(),
          list()
        ) ::
          {:ok, delete_domain_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_domain_association_errors()}
  def delete_domain_association(%Client{} = client, app_name, domain_name, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/domains/#{AWS.Util.encode_uri(domain_name)}"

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
  Deletes an environment for a Gen 3 app.
  """
  @spec delete_environment(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_environment_request(),
          list()
        ) ::
          {:ok, delete_environment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_environment_errors()}
  def delete_environment(%Client{} = client, app_name, environment_name, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}"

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
  Deletes environment variables for an environment of a Gen 3 app.
  """
  @spec delete_environment_variables(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_environment_variables_request(),
          list()
        ) ::
          {:ok, delete_environment_variables_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_environment_variables_errors()}
  def delete_environment_variables(
        %Client{} = client,
        app_name,
        environment_name,
        input,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/environment-variables"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"Keys", "keys"}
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
  Deletes a Git connection, so that the service can no longer access repositories
  through it.

  This operation doesn't remove the app installation or authorization from your
  Git provider account. To remove them, use your Git provider's settings. If the
  connection doesn't exist, the operation succeeds and does nothing.
  """
  @spec delete_git_connection(map(), delete_git_connection_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_git_connection_errors()}
  def delete_git_connection(%Client{} = client, input, options \\ []) do
    url_path = "/git-connections/connections"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"Owner", "owner"},
        {"Provider", "provider"}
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
  Deletes the identity provider configuration for a Gen 3 app.
  """
  @spec delete_identity_provider_config(
          map(),
          String.t() | atom(),
          delete_identity_provider_config_request(),
          list()
        ) ::
          {:ok, delete_identity_provider_config_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_identity_provider_config_errors()}
  def delete_identity_provider_config(%Client{} = client, app_name, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/identity-provider-config"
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
  Deletes an integration configuration.
  """
  @spec delete_integration_configuration(
          map(),
          String.t() | atom(),
          delete_integration_configuration_request(),
          list()
        ) ::
          {:ok, delete_integration_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_integration_configuration_errors()}
  def delete_integration_configuration(%Client{} = client, integration_name, input, options \\ []) do
    url_path = "/integration-configurations/#{AWS.Util.encode_uri(integration_name)}"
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
  Deletes an integration connection.
  """
  @spec delete_integration_connection(
          map(),
          String.t() | atom(),
          delete_integration_connection_request(),
          list()
        ) ::
          {:ok, delete_integration_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_integration_connection_errors()}
  def delete_integration_connection(%Client{} = client, connection_id, input, options \\ []) do
    url_path = "/integration-connections/#{AWS.Util.encode_uri(connection_id)}"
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
  Deletes a network connector.
  """
  @spec delete_network_connector(
          map(),
          String.t() | atom(),
          delete_network_connector_request(),
          list()
        ) ::
          {:ok, delete_network_connector_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_network_connector_errors()}
  def delete_network_connector(%Client{} = client, network_connector_name, input, options \\ []) do
    url_path = "/network-connectors/#{AWS.Util.encode_uri(network_connector_name)}"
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
  Deletes a source upload.
  """
  @spec delete_source_upload(map(), String.t() | atom(), delete_source_upload_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_source_upload_errors()}
  def delete_source_upload(%Client{} = client, source_upload_id, input, options \\ []) do
    url_path = "/source-uploads/#{AWS.Util.encode_uri(source_upload_id)}"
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
  Disables access control for an environment of a Gen 3 app.
  """
  @spec disable_access_control(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          disable_access_control_request(),
          list()
        ) ::
          {:ok, disable_access_control_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disable_access_control_errors()}
  def disable_access_control(%Client{} = client, app_name, environment_name, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/access-control"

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
  Enables access control for an environment of a Gen 3 app so that only authorized
  users can access it.
  """
  @spec enable_access_control(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          enable_access_control_request(),
          list()
        ) ::
          {:ok, enable_access_control_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, enable_access_control_errors()}
  def enable_access_control(%Client{} = client, app_name, environment_name, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/access-control"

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
  Retrieves the access control configuration for an environment of a Gen 3 app.
  """
  @spec get_access_control(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_access_control_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_access_control_errors()}
  def get_access_control(%Client{} = client, app_name, environment_name, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/access-control"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves an alias for an environment of a Gen 3 app.
  """
  @spec get_alias(map(), String.t() | atom(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_alias_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_alias_errors()}
  def get_alias(%Client{} = client, alias_name, app_name, environment_name, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/aliases/#{AWS.Util.encode_uri(alias_name)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns an API key for a branch, including the key value.

  The key value is a credential. Store it securely and don't log it.
  """
  @spec get_api_key(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_api_key_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_api_key_errors()}
  def get_api_key(%Client{} = client, api_key_id, branch_arn, options \\ []) do
    url_path = "/branches/api-keys/#{AWS.Util.encode_uri(api_key_id)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(branch_arn) do
        [{"branchArn", branch_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a Gen 3 app.
  """
  @spec get_app(map(), String.t() | atom(), list()) ::
          {:ok, get_app_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_app_errors()}
  def get_app(%Client{} = client, app_name, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about a branch of an environment.
  """
  @spec get_branch(map(), String.t() | atom(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_branch_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_branch_errors()}
  def get_branch(%Client{} = client, app_name, branch_name, environment_name, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/branches/#{AWS.Util.encode_uri(branch_name)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a deployment for an environment of a Gen 3 app.
  """
  @spec get_deployment(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_deployment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_deployment_errors()}
  def get_deployment(%Client{} = client, app_name, deployment_id, environment_name, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/deployments/#{AWS.Util.encode_uri(deployment_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a domain association for a Gen 3 app.
  """
  @spec get_domain_association(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_domain_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_domain_association_errors()}
  def get_domain_association(%Client{} = client, app_name, domain_name, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/domains/#{AWS.Util.encode_uri(domain_name)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a signed URL you can use to configure DNS for a custom domain through
  a supported registrar.
  """
  @spec get_domain_connect_url(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_domain_connect_url_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_domain_connect_url_errors()}
  def get_domain_connect_url(
        %Client{} = client,
        app_name,
        domain_name,
        callback_url \\ nil,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/domains/#{AWS.Util.encode_uri(domain_name)}/domain-connect"

    headers = []
    query_params = []

    query_params =
      if !is_nil(callback_url) do
        [{"callbackUrl", callback_url} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves an environment for a Gen 3 app.
  """
  @spec get_environment(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_environment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_environment_errors()}
  def get_environment(%Client{} = client, app_name, environment_name, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a list of the environments that have a network connector.
  """
  @spec get_environments_for_network_connector(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_environments_for_network_connector_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_environments_for_network_connector_errors()}
  def get_environments_for_network_connector(
        %Client{} = client,
        network_connector_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/network-connectors/#{AWS.Util.encode_uri(network_connector_name)}/environments"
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
  Gets the contents of a file from a repository branch.

  Files can be up to 1 MiB. The AWS Management Console uses this operation when
  you create an app from a repository. To view files in detail, use your Git
  provider.
  """
  @spec get_file(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_file_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_file_errors()}
  def get_file(
        %Client{} = client,
        branch,
        file_path,
        owner,
        provider,
        repository_name \\ nil,
        repository_path,
        options \\ []
      ) do
    url_path = "/git-connections/file"
    headers = []
    query_params = []

    query_params =
      if !is_nil(branch) do
        [{"branch", branch} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(file_path) do
        [{"filePath", file_path} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(owner) do
        [{"owner", owner} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(provider) do
        [{"provider", provider} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(repository_name) do
        [{"repositoryName", repository_name} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(repository_path) do
        [{"repositoryPath", repository_path} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the files and subfolders directly inside a folder of a repository branch.

  The AWS Management Console uses this operation when you create an app from a
  repository. To browse a repository in detail, use your Git provider.
  """
  @spec get_folder(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_folder_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_folder_errors()}
  def get_folder(
        %Client{} = client,
        branch,
        folder_path,
        owner,
        provider,
        repository_name \\ nil,
        repository_path,
        options \\ []
      ) do
    url_path = "/git-connections/folder"
    headers = []
    query_params = []

    query_params =
      if !is_nil(branch) do
        [{"branch", branch} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(folder_path) do
        [{"folderPath", folder_path} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(owner) do
        [{"owner", owner} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(provider) do
        [{"provider", provider} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(repository_name) do
        [{"repositoryName", repository_name} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(repository_path) do
        [{"repositoryPath", repository_path} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the identity provider configuration for a Gen 3 app.
  """
  @spec get_identity_provider_config(map(), String.t() | atom(), list()) ::
          {:ok, get_identity_provider_config_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_identity_provider_config_errors()}
  def get_identity_provider_config(%Client{} = client, app_name, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/identity-provider-config"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves an integration configuration.
  """
  @spec get_integration_configuration(map(), String.t() | atom(), list()) ::
          {:ok, get_integration_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_integration_configuration_errors()}
  def get_integration_configuration(%Client{} = client, integration_name, options \\ []) do
    url_path = "/integration-configurations/#{AWS.Util.encode_uri(integration_name)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves an integration connection.
  """
  @spec get_integration_connection(map(), String.t() | atom(), list()) ::
          {:ok, get_integration_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_integration_connection_errors()}
  def get_integration_connection(%Client{} = client, connection_id, options \\ []) do
    url_path = "/integration-connections/#{AWS.Util.encode_uri(connection_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a network connector.
  """
  @spec get_network_connector(map(), String.t() | atom(), list()) ::
          {:ok, get_network_connector_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_network_connector_errors()}
  def get_network_connector(%Client{} = client, network_connector_name, options \\ []) do
    url_path = "/network-connectors/#{AWS.Util.encode_uri(network_connector_name)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the point-in-time restore window for the production branch.

  The window is the range of times that you can specify in a RestoreBranch
  request. The latest restorable time advances continuously. If no restore window
  is available yet, for example because the production branch has no completed
  deployment, the response omits both times.
  """
  @spec get_restore_window(map(), String.t() | atom(), list()) ::
          {:ok, get_restore_window_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_restore_window_errors()}
  def get_restore_window(%Client{} = client, branch_arn, options \\ []) do
    url_path = "/branches/restore-window"
    headers = []
    query_params = []

    query_params =
      if !is_nil(branch_arn) do
        [{"branchArn", branch_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a source upload.
  """
  @spec get_source_upload(map(), String.t() | atom(), list()) ::
          {:ok, get_source_upload_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_source_upload_errors()}
  def get_source_upload(%Client{} = client, source_upload_id, options \\ []) do
    url_path = "/source-uploads/#{AWS.Util.encode_uri(source_upload_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a list of the access control configurations for a Gen 3 app.
  """
  @spec list_access_controls(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_access_controls_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_access_controls_errors()}
  def list_access_controls(
        %Client{} = client,
        app_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/access-controls"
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
  Returns a list of the aliases for an environment of a Gen 3 app.
  """
  @spec list_aliases(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_aliases_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_aliases_errors()}
  def list_aliases(
        %Client{} = client,
        app_name,
        environment_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/aliases"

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
  Returns a list of the API keys for a branch.

  The response includes only the metadata for each key, not the key value. To get
  the value of a key, use GetApiKey.
  """
  @spec list_api_keys(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_api_keys_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_api_keys_errors()}
  def list_api_keys(
        %Client{} = client,
        branch_arn,
        max_results \\ nil,
        next_token \\ nil,
        status \\ nil,
        options \\ []
      ) do
    url_path = "/branches/api-keys"
    headers = []
    query_params = []

    query_params =
      if !is_nil(branch_arn) do
        [{"branchArn", branch_arn} | query_params]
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
  Returns a list of the existing Gen 3 apps.
  """
  @spec list_apps(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_apps_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_apps_errors()}
  def list_apps(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/apps"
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
  Returns a list of the branches for an environment.
  """
  @spec list_branches(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_branches_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_branches_errors()}
  def list_branches(
        %Client{} = client,
        app_name,
        environment_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/branches"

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
  Returns a list of the deployments for a Gen 3 app.
  """
  @spec list_deployments_for_app(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_deployments_for_app_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_deployments_for_app_errors()}
  def list_deployments_for_app(
        %Client{} = client,
        app_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/deployments"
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
  Returns a list of the deployments for an environment of a Gen 3 app.
  """
  @spec list_deployments_for_environment(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_deployments_for_environment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_deployments_for_environment_errors()}
  def list_deployments_for_environment(
        %Client{} = client,
        app_name,
        environment_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/deployments"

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
  Returns a list of the domain associations for all Gen 3 apps in the account.
  """
  @spec list_domain_associations_for_account(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_domain_associations_for_account_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_domain_associations_for_account_errors()}
  def list_domain_associations_for_account(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/domains"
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
  Returns a list of the domain associations for a Gen 3 app.
  """
  @spec list_domain_associations_for_app(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_domain_associations_for_app_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_domain_associations_for_app_errors()}
  def list_domain_associations_for_app(
        %Client{} = client,
        app_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/domains"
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
  Returns a list of the environment variables for an environment of a Gen 3 app.
  """
  @spec list_environment_variables(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_environment_variables_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_environment_variables_errors()}
  def list_environment_variables(
        %Client{} = client,
        app_name,
        environment_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/environment-variables"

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
  Returns a list of the environments for a Gen 3 app.
  """
  @spec list_environments(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_environments_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_environments_errors()}
  def list_environments(
        %Client{} = client,
        app_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/environments"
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
  Lists the branches of a repository.

  The AWS Management Console uses this operation to show the branches that you can
  choose from when you create an app.
  """
  @spec list_git_branches(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_git_branches_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_git_branches_errors()}
  def list_git_branches(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        owner,
        provider,
        repository_name \\ nil,
        repository_path,
        options \\ []
      ) do
    url_path = "/git-connections/git-branches"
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
      if !is_nil(owner) do
        [{"owner", owner} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(provider) do
        [{"provider", provider} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(repository_name) do
        [{"repositoryName", repository_name} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(repository_path) do
        [{"repositoryPath", repository_path} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the GitHub and GitLab accounts that are connected to your AWS account in
  this Region.
  """
  @spec list_git_connections(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_git_connections_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_git_connections_errors()}
  def list_git_connections(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/git-connections/connections"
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
  Returns a list of the integration configurations in the account.
  """
  @spec list_integration_configurations(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_integration_configurations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_integration_configurations_errors()}
  def list_integration_configurations(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/integration-configurations"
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
  Returns a list of the integration connections.
  """
  @spec list_integration_connections(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_integration_connections_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_integration_connections_errors()}
  def list_integration_connections(
        %Client{} = client,
        environment_arn \\ nil,
        integration_arn \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/integration-connections"
    headers = []
    query_params = []

    query_params =
      if !is_nil(environment_arn) do
        [{"environmentArn", environment_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(integration_arn) do
        [{"integrationArn", integration_arn} | query_params]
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
  Returns a list of the available integrations.
  """
  @spec list_integration_types(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_integration_types_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_integration_types_errors()}
  def list_integration_types(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/integration-types"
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
  Returns a list of the network connectors.
  """
  @spec list_network_connectors(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_network_connectors_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_network_connectors_errors()}
  def list_network_connectors(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        status_filter \\ nil,
        options \\ []
      ) do
    url_path = "/network-connectors"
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
      if !is_nil(status_filter) do
        [{"status", status_filter} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  List the violations preventing an account to change flat rate plans.

  An empty list means the account already fits the target plan. If you allow the
  ListPlanViolations permission for your account, any requestor can see all
  project names that violate a downgrade from all Regions.
  """
  @spec list_plan_violations(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_plan_violations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_plan_violations_errors()}
  def list_plan_violations(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        target_plan,
        options \\ []
      ) do
    url_path = "/violations"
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
      if !is_nil(target_plan) do
        [{"targetPlan", target_plan} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the repositories that a Git connection can access.

  For GitHub, these are the repositories that you granted to the app installation.
  For GitLab, these are the projects that you're a member of, with the most
  recently active first. The AWS Management Console uses this operation to show
  the repositories that you can choose from when you create an app.
  """
  @spec list_repositories(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_repositories_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_repositories_errors()}
  def list_repositories(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        owner,
        provider,
        options \\ []
      ) do
    url_path = "/git-connections/repositories"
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
      if !is_nil(owner) do
        [{"owner", owner} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(provider) do
        [{"provider", provider} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a list of the source uploads in the account.
  """
  @spec list_source_uploads(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_source_uploads_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_source_uploads_errors()}
  def list_source_uploads(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/source-uploads"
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
  Returns the tags for an Amplify resource.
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
  Updates environment variables for an environment of a Gen 3 app.
  """
  @spec put_environment_variables(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          put_environment_variables_request(),
          list()
        ) ::
          {:ok, put_environment_variables_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_environment_variables_errors()}
  def put_environment_variables(
        %Client{} = client,
        app_name,
        environment_name,
        input,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/environment-variables"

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
  Updates the identity provider configuration for a Gen 3 app.
  """
  @spec put_identity_provider_config(
          map(),
          String.t() | atom(),
          put_identity_provider_config_request(),
          list()
        ) ::
          {:ok, put_identity_provider_config_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_identity_provider_config_errors()}
  def put_identity_provider_config(%Client{} = client, app_name, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/identity-provider-config"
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
  Removes cached content for a deployment of an environment by cache tag.
  """
  @spec reset_cache(map(), reset_cache_input(), list()) ::
          {:ok, reset_cache_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, reset_cache_errors()}
  def reset_cache(%Client{} = client, input, options \\ []) do
    url_path = "/runtime/reset-cache"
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
  Restores the data of the production branch to a point in time in a new branch of
  the Production environment.

  The production branch isn't changed, and no deployment uses the new branch. The
  name of the new branch is production- followed by the restore time in seconds
  since the epoch. The restore runs asynchronously. To connect to the new branch,
  call GetBranch with the returned branch ARN until it returns a
  DatabaseConnection. When you no longer need the branch, delete it with
  DeleteBranch. A request to restore to the same time as an earlier request
  returns the branch that the earlier request created.
  """
  @spec restore_branch(map(), restore_branch_request(), list()) ::
          {:ok, restore_branch_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, restore_branch_errors()}
  def restore_branch(%Client{} = client, input, options \\ []) do
    url_path = "/branches/restore"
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
  Resumes the paused backend of an app by restoring its database from a snapshot.

  The resume runs asynchronously. Call GetApp until the backend status is READY.
  You can resume only a backend that is PAUSED or PAUSING. For any other status,
  the request fails with a ConflictException. The operation isn't idempotent:
  repeating the request after the backend is RESUMING or READY fails with a
  ConflictException. A backend that was paused because a database reached its
  storage limit can't be resumed until the plan covers the size of the database or
  the database is deleted. A backend that used its plan's monthly allowance can't
  be resumed until the plan is upgraded or the allowance resets at the start of
  the next month (UTC). In both cases, the request fails with a ConflictException.
  If the account already has the maximum number of backends and the resume needs a
  new backend, the request fails with a ServiceQuotaExceededException.
  """
  @spec resume_backend(map(), String.t() | atom(), resume_backend_request(), list()) ::
          {:ok, resume_backend_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, resume_backend_errors()}
  def resume_backend(%Client{} = client, app_name, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/backend/resume"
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
  Revokes an API key for a branch.

  A revoked key has a status of INACTIVE and is rejected. You can't reactivate a
  revoked key, and Amplify doesn't create a replacement key. Revoking a key that
  is already revoked succeeds and leaves the key INACTIVE.
  """
  @spec revoke_api_key(map(), String.t() | atom(), revoke_api_key_request(), list()) ::
          {:ok, revoke_api_key_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, revoke_api_key_errors()}
  def revoke_api_key(%Client{} = client, api_key_id, input, options \\ []) do
    url_path = "/branches/api-keys/#{AWS.Util.encode_uri(api_key_id)}/revoke"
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
  Rotates the client secret for the identity provider configuration of a Gen 3
  app.
  """
  @spec rotate_identity_provider_secret(
          map(),
          String.t() | atom(),
          rotate_identity_provider_secret_request(),
          list()
        ) ::
          {:ok, rotate_identity_provider_secret_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, rotate_identity_provider_secret_errors()}
  def rotate_identity_provider_secret(%Client{} = client, app_name, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}/identity-provider-config/secret"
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
  Starts connecting a GitHub or GitLab account to your AWS account.

  The returned URL opens the Git provider page where you sign in and grant access.
  The AWS Management Console uses this operation when you connect a Git provider
  account.
  """
  @spec start_authorization_flow(map(), start_authorization_flow_request(), list()) ::
          {:ok, start_authorization_flow_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_authorization_flow_errors()}
  def start_authorization_flow(%Client{} = client, input, options \\ []) do
    url_path = "/git-connections/authorization/start"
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
  Revalidates cached content for a deployment of an environment by cache tag.
  """
  @spec start_cache_revalidation(map(), start_cache_revalidation_input(), list()) ::
          {:ok, start_cache_revalidation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_cache_revalidation_errors()}
  def start_cache_revalidation(%Client{} = client, input, options \\ []) do
    url_path = "/runtime/start-cache-revalidation"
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
  Adds tags to an Amplify resource.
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
      200
    )
  end

  @doc """
  Removes tags from an Amplify resource.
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
        {"TagKeys", "tagKeys"}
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
  Updates the access control configuration for an environment of a Gen 3 app.
  """
  @spec update_access_control(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_access_control_request(),
          list()
        ) ::
          {:ok, update_access_control_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_access_control_errors()}
  def update_access_control(%Client{} = client, app_name, environment_name, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/access-control"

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
  Updates the traffic routing for an alias of an environment.
  """
  @spec update_alias_routing(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          update_alias_routing_request(),
          list()
        ) ::
          {:ok, update_alias_routing_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_alias_routing_errors()}
  def update_alias_routing(
        %Client{} = client,
        alias_name,
        app_name,
        environment_name,
        input,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}/aliases/#{AWS.Util.encode_uri(alias_name)}"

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
  Updates a Gen 3 app.
  """
  @spec update_app(map(), String.t() | atom(), update_app_request(), list()) ::
          {:ok, update_app_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_app_errors()}
  def update_app(%Client{} = client, app_name, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_name)}"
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
  Updates a domain association for a Gen 3 app.
  """
  @spec update_domain_association(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_domain_association_request(),
          list()
        ) ::
          {:ok, update_domain_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_domain_association_errors()}
  def update_domain_association(%Client{} = client, app_name, domain_name, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/domains/#{AWS.Util.encode_uri(domain_name)}"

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
  Updates an environment for a Gen 3 app.
  """
  @spec update_environment(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_environment_request(),
          list()
        ) ::
          {:ok, update_environment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_environment_errors()}
  def update_environment(%Client{} = client, app_name, environment_name, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_name)}/environments/#{AWS.Util.encode_uri(environment_name)}"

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
  Updates an integration configuration.
  """
  @spec update_integration_configuration(
          map(),
          String.t() | atom(),
          update_integration_configuration_request(),
          list()
        ) ::
          {:ok, update_integration_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_integration_configuration_errors()}
  def update_integration_configuration(%Client{} = client, integration_name, input, options \\ []) do
    url_path = "/integration-configurations/#{AWS.Util.encode_uri(integration_name)}"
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
  Updates a network connector.
  """
  @spec update_network_connector(
          map(),
          String.t() | atom(),
          update_network_connector_request(),
          list()
        ) ::
          {:ok, update_network_connector_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_network_connector_errors()}
  def update_network_connector(%Client{} = client, network_connector_name, input, options \\ []) do
    url_path = "/network-connectors/#{AWS.Util.encode_uri(network_connector_name)}"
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
end
