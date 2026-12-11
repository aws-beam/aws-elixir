# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.OpenSearch do
  @moduledoc """
  Use the Amazon OpenSearch Service configuration API to create, configure, and
  manage
  OpenSearch Service domains.

  The endpoint for configuration service requests is Region
  specific: es.*region*.amazonaws.com. For example,
  es.us-east-1.amazonaws.com. For a current list of supported Regions and
  endpoints, see
  [Amazon Web Services service endpoints](https://docs.aws.amazon.com/general/latest/gr/rande.html#service-regions).
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:

      a_i_config() :: %{}

  """
  @type a_i_config() :: %{}

  @typedoc """

  ## Example:

      a_i_ml_options_input() :: %{
        "NaturalLanguageQueryGenerationOptions" => natural_language_query_generation_options_input(),
        "S3VectorsEngine" => s3_vectors_engine(),
        "ServerlessVectorAcceleration" => serverless_vector_acceleration()
      }

  """
  @type a_i_ml_options_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      a_i_ml_options_output() :: %{
        "NaturalLanguageQueryGenerationOptions" => natural_language_query_generation_options_output(),
        "S3VectorsEngine" => s3_vectors_engine(),
        "ServerlessVectorAcceleration" => serverless_vector_acceleration()
      }

  """
  @type a_i_ml_options_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      a_i_ml_options_status() :: %{
        "Options" => a_i_ml_options_output(),
        "Status" => option_status()
      }

  """
  @type a_i_ml_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      accept_inbound_connection_request() :: %{}

  """
  @type accept_inbound_connection_request() :: %{}

  @typedoc """

  ## Example:

      accept_inbound_connection_response() :: %{
        "Connection" => inbound_connection()
      }

  """
  @type accept_inbound_connection_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      access_denied_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      access_policies_status() :: %{
        "Options" => String.t() | atom(),
        "Status" => option_status()
      }

  """
  @type access_policies_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      add_data_source_request() :: %{
        optional("Description") => String.t() | atom(),
        required("DataSourceType") => list(),
        required("Name") => String.t() | atom()
      }

  """
  @type add_data_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      add_data_source_response() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type add_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      add_direct_query_data_source_request() :: %{
        optional("DataSourceAccessPolicy") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("OpenSearchArns") => list(String.t() | atom()),
        optional("TagList") => list(tag()),
        required("DataSourceName") => String.t() | atom(),
        required("DataSourceType") => list()
      }

  """
  @type add_direct_query_data_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      add_direct_query_data_source_response() :: %{
        "DataSourceArn" => String.t() | atom()
      }

  """
  @type add_direct_query_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      add_replication_peer_request() :: %{
        optional("DryRun") => boolean(),
        required("PeerDomainArn") => String.t() | atom()
      }

  """
  @type add_replication_peer_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      add_replication_peer_response() :: %{
        "DomainArn" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type add_replication_peer_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      add_tags_request() :: %{
        required("ARN") => String.t() | atom(),
        required("TagList") => list(tag())
      }

  """
  @type add_tags_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      additional_limit() :: %{
        "LimitName" => String.t() | atom(),
        "LimitValues" => list(String.t() | atom())
      }

  """
  @type additional_limit() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      advanced_options_status() :: %{
        "Options" => map(),
        "Status" => option_status()
      }

  """
  @type advanced_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      advanced_security_options() :: %{
        "AnonymousAuthDisableDate" => non_neg_integer(),
        "AnonymousAuthEnabled" => boolean(),
        "Enabled" => boolean(),
        "IAMFederationOptions" => iam_federation_options_output(),
        "InternalUserDatabaseEnabled" => boolean(),
        "JWTOptions" => j_w_t_options_output(),
        "SAMLOptions" => saml_options_output()
      }

  """
  @type advanced_security_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      advanced_security_options_input() :: %{
        "AnonymousAuthEnabled" => boolean(),
        "Enabled" => boolean(),
        "IAMFederationOptions" => iam_federation_options_input(),
        "InternalUserDatabaseEnabled" => boolean(),
        "JWTOptions" => j_w_t_options_input(),
        "MasterUserOptions" => master_user_options(),
        "SAMLOptions" => saml_options_input()
      }

  """
  @type advanced_security_options_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      advanced_security_options_status() :: %{
        "Options" => advanced_security_options(),
        "Status" => option_status()
      }

  """
  @type advanced_security_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_config() :: %{
        "key" => list(any()),
        "value" => String.t() | atom()
      }

  """
  @type app_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      application_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "endpoint" => String.t() | atom(),
        "id" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type application_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_package_request() :: %{
        optional("AssociationConfiguration") => package_association_configuration(),
        optional("PrerequisitePackageIDList") => list(String.t() | atom())
      }

  """
  @type associate_package_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_package_response() :: %{
        "DomainPackageDetails" => domain_package_details()
      }

  """
  @type associate_package_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_packages_request() :: %{
        required("DomainName") => String.t() | atom(),
        required("PackageList") => list(package_details_for_association())
      }

  """
  @type associate_packages_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_packages_response() :: %{
        "DomainPackageDetailsList" => list(domain_package_details())
      }

  """
  @type associate_packages_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      attach_data_source_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("workspaceConfiguration") => workspace_configuration_input(),
        optional("workspaceId") => String.t() | atom(),
        required("dataSourceArn") => String.t() | atom()
      }

  """
  @type attach_data_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      attach_data_source_response() :: %{
        "arn" => String.t() | atom(),
        "attachmentId" => String.t() | atom(),
        "dataSourceArn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type attach_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      authorize_vpc_endpoint_access_request() :: %{
        optional("Account") => String.t() | atom(),
        optional("Service") => list(any()),
        optional("ServiceOptions") => service_options()
      }

  """
  @type authorize_vpc_endpoint_access_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      authorize_vpc_endpoint_access_response() :: %{
        "AuthorizedPrincipal" => authorized_principal()
      }

  """
  @type authorize_vpc_endpoint_access_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      authorized_principal() :: %{
        "Principal" => String.t() | atom(),
        "PrincipalType" => list(any()),
        "ServiceOptions" => service_options()
      }

  """
  @type authorized_principal() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      auto_tune() :: %{
        "AutoTuneDetails" => auto_tune_details(),
        "AutoTuneType" => list(any())
      }

  """
  @type auto_tune() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      auto_tune_details() :: %{
        "ScheduledAutoTuneDetails" => scheduled_auto_tune_details()
      }

  """
  @type auto_tune_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      auto_tune_maintenance_schedule() :: %{
        "CronExpressionForRecurrence" => String.t() | atom(),
        "Duration" => duration(),
        "StartAt" => non_neg_integer()
      }

  """
  @type auto_tune_maintenance_schedule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      auto_tune_options() :: %{
        "DesiredState" => list(any()),
        "MaintenanceSchedules" => list(auto_tune_maintenance_schedule()),
        "RollbackOnDisable" => list(any()),
        "UseOffPeakWindow" => boolean()
      }

  """
  @type auto_tune_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      auto_tune_options_input() :: %{
        "DesiredState" => list(any()),
        "MaintenanceSchedules" => list(auto_tune_maintenance_schedule()),
        "UseOffPeakWindow" => boolean()
      }

  """
  @type auto_tune_options_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      auto_tune_options_output() :: %{
        "ErrorMessage" => String.t() | atom(),
        "State" => list(any()),
        "UseOffPeakWindow" => boolean()
      }

  """
  @type auto_tune_options_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      auto_tune_options_status() :: %{
        "Options" => auto_tune_options(),
        "Status" => auto_tune_status()
      }

  """
  @type auto_tune_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      auto_tune_status() :: %{
        "CreationDate" => non_neg_integer(),
        "ErrorMessage" => String.t() | atom(),
        "PendingDeletion" => boolean(),
        "State" => list(any()),
        "UpdateDate" => non_neg_integer(),
        "UpdateVersion" => integer()
      }

  """
  @type auto_tune_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      automated_snapshot_pause_options() :: %{
        "Enabled" => boolean(),
        "EndTime" => non_neg_integer(),
        "StartTime" => non_neg_integer(),
        "State" => list(any())
      }

  """
  @type automated_snapshot_pause_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      automated_snapshot_pause_options_status() :: %{
        "Options" => automated_snapshot_pause_options(),
        "Status" => option_status()
      }

  """
  @type automated_snapshot_pause_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      automated_snapshot_pause_request_options() :: %{
        "Enabled" => boolean(),
        "EndTime" => non_neg_integer(),
        "StartTime" => non_neg_integer()
      }

  """
  @type automated_snapshot_pause_request_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      availability_zone_info() :: %{
        "AvailabilityZoneName" => String.t() | atom(),
        "AvailableDataNodeCount" => String.t() | atom(),
        "ConfiguredDataNodeCount" => String.t() | atom(),
        "TotalShards" => String.t() | atom(),
        "TotalUnAssignedShards" => String.t() | atom(),
        "ZoneStatus" => list(any())
      }

  """
  @type availability_zone_info() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      aws_domain_information() :: %{
        "DomainName" => String.t() | atom(),
        "OwnerId" => String.t() | atom(),
        "Region" => String.t() | atom()
      }

  """
  @type aws_domain_information() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      base_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type base_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cancel_domain_config_change_request() :: %{
        optional("DryRun") => boolean()
      }

  """
  @type cancel_domain_config_change_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cancel_domain_config_change_response() :: %{
        "CancelledChangeIds" => list(String.t() | atom()),
        "CancelledChangeProperties" => list(cancelled_change_property()),
        "DryRun" => boolean()
      }

  """
  @type cancel_domain_config_change_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cancel_ingestion_job_request() :: %{}

  """
  @type cancel_ingestion_job_request() :: %{}

  @typedoc """

  ## Example:

      cancel_ingestion_job_response() :: %{
        "DomainName" => String.t() | atom(),
        "IngestionJobId" => String.t() | atom(),
        "IngestionJobName" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type cancel_ingestion_job_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cancel_service_software_update_request() :: %{
        required("DomainName") => String.t() | atom()
      }

  """
  @type cancel_service_software_update_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cancel_service_software_update_response() :: %{
        "ServiceSoftwareOptions" => service_software_options()
      }

  """
  @type cancel_service_software_update_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cancelled_change_property() :: %{
        "ActiveValue" => String.t() | atom(),
        "CancelledValue" => String.t() | atom(),
        "PropertyName" => String.t() | atom()
      }

  """
  @type cancelled_change_property() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      capability_failure() :: %{
        "details" => String.t() | atom(),
        "reason" => list(any())
      }

  """
  @type capability_failure() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      catalog_options() :: %{
        "Catalog" => list(),
        "Enabled" => boolean()
      }

  """
  @type catalog_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      catalog_options_status() :: %{
        "Options" => catalog_options(),
        "Status" => option_status()
      }

  """
  @type catalog_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      category_diff_result() :: %{
        "Diverged" => integer(),
        "InSync" => integer(),
        "Items" => diff_items(),
        "SourceOnly" => integer(),
        "Status" => list(any()),
        "TargetOnly" => integer(),
        "Truncated" => boolean()
      }

  """
  @type category_diff_result() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      change_progress_details() :: %{
        "ChangeId" => String.t() | atom(),
        "ConfigChangeStatus" => list(any()),
        "InitiatedBy" => list(any()),
        "LastUpdatedTime" => non_neg_integer(),
        "Message" => String.t() | atom(),
        "StartTime" => non_neg_integer()
      }

  """
  @type change_progress_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      change_progress_stage() :: %{
        "Description" => String.t() | atom(),
        "LastUpdated" => non_neg_integer(),
        "Name" => String.t() | atom(),
        "Status" => String.t() | atom()
      }

  """
  @type change_progress_stage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      change_progress_status_details() :: %{
        "AcceptedWarnings" => list(String.t() | atom()),
        "ChangeId" => String.t() | atom(),
        "ChangeProgressStages" => list(change_progress_stage()),
        "ClonedBlueGreenUpgradeDetails" => cloned_blue_green_upgrade_details(),
        "CompletedProperties" => list(String.t() | atom()),
        "ConfigChangeStatus" => list(any()),
        "InitiatedBy" => list(any()),
        "LastUpdatedTime" => non_neg_integer(),
        "PendingProperties" => list(String.t() | atom()),
        "StartTime" => non_neg_integer(),
        "Status" => list(any()),
        "TotalNumberOfStages" => integer(),
        "ValidationFailures" => list(validation_failure())
      }

  """
  @type change_progress_status_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cloned_blue_green_options() :: %{
        "RetentionOptions" => list()
      }

  """
  @type cloned_blue_green_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cloned_blue_green_scheduled_action() :: %{
        "Action" => list(any()),
        "ScheduledTime" => non_neg_integer()
      }

  """
  @type cloned_blue_green_scheduled_action() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cloned_blue_green_upgrade_details() :: %{
        "RetentionInHours" => integer(),
        "ScheduledAction" => cloned_blue_green_scheduled_action(),
        "TrafficSplit" => traffic_percents()
      }

  """
  @type cloned_blue_green_upgrade_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cloud_watch_direct_query_data_source() :: %{
        "RoleArn" => String.t() | atom()
      }

  """
  @type cloud_watch_direct_query_data_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cluster_config() :: %{
        "ColdStorageOptions" => cold_storage_options(),
        "DedicatedMasterCount" => integer(),
        "DedicatedMasterEnabled" => boolean(),
        "DedicatedMasterType" => list(any()),
        "InstanceCount" => integer(),
        "InstanceType" => list(any()),
        "MultiAZWithStandbyEnabled" => boolean(),
        "NodeOptions" => list(node_option()),
        "WarmCount" => integer(),
        "WarmEnabled" => boolean(),
        "WarmType" => list(any()),
        "ZoneAwarenessConfig" => zone_awareness_config(),
        "ZoneAwarenessEnabled" => boolean()
      }

  """
  @type cluster_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cluster_config_status() :: %{
        "Options" => cluster_config(),
        "Status" => option_status()
      }

  """
  @type cluster_config_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cognito_options() :: %{
        "Enabled" => boolean(),
        "IdentityPoolId" => String.t() | atom(),
        "RoleArn" => String.t() | atom(),
        "UserPoolId" => String.t() | atom()
      }

  """
  @type cognito_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cognito_options_status() :: %{
        "Options" => cognito_options(),
        "Status" => option_status()
      }

  """
  @type cognito_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cold_storage_options() :: %{
        "Enabled" => boolean()
      }

  """
  @type cold_storage_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      compare_domain_configuration_request() :: %{
        required("Categories") => list(String.t() | atom()),
        required("SourceDomainArn") => String.t() | atom(),
        required("TargetDomainArn") => String.t() | atom()
      }

  """
  @type compare_domain_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      compare_domain_configuration_response() :: %{
        "Categories" => map(),
        "SourceDomainArn" => String.t() | atom(),
        "TargetDomainArn" => String.t() | atom()
      }

  """
  @type compare_domain_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      compatible_versions_map() :: %{
        "SourceVersion" => String.t() | atom(),
        "TargetVersions" => list(String.t() | atom())
      }

  """
  @type compatible_versions_map() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connection_properties() :: %{
        "CrossClusterSearch" => cross_cluster_search_connection_properties(),
        "Endpoint" => String.t() | atom()
      }

  """
  @type connection_properties() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_application_request() :: %{
        optional("appConfigs") => list(app_config()),
        optional("clientToken") => String.t() | atom(),
        optional("dataSources") => list(data_source()),
        optional("iamIdentityCenterOptions") => iam_identity_center_options_input(),
        optional("kmsKeyArn") => String.t() | atom(),
        optional("tagList") => list(tag()),
        required("name") => String.t() | atom()
      }

  """
  @type create_application_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_application_response() :: %{
        "appConfigs" => list(app_config()),
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "dataSources" => list(data_source()),
        "iamIdentityCenterOptions" => iam_identity_center_options(),
        "id" => String.t() | atom(),
        "kmsKeyArn" => String.t() | atom(),
        "name" => String.t() | atom(),
        "tagList" => list(tag())
      }

  """
  @type create_application_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_domain_request() :: %{
        optional("AIMLOptions") => a_i_ml_options_input(),
        optional("AccessPolicies") => String.t() | atom(),
        optional("AdvancedOptions") => map(),
        optional("AdvancedSecurityOptions") => advanced_security_options_input(),
        optional("AutoTuneOptions") => auto_tune_options_input(),
        optional("AutomatedSnapshotPauseOptions") => automated_snapshot_pause_request_options(),
        optional("CatalogOptions") => catalog_options(),
        optional("ClusterConfig") => cluster_config(),
        optional("CognitoOptions") => cognito_options(),
        optional("DeploymentStrategyOptions") => deployment_strategy_options(),
        optional("DomainEndpointOptions") => domain_endpoint_options(),
        optional("EBSOptions") => ebs_options(),
        optional("EncryptionAtRestOptions") => encryption_at_rest_options(),
        optional("EngineMode") => list(any()),
        optional("EngineVersion") => String.t() | atom(),
        optional("IPAddressType") => list(any()),
        optional("IdentityCenterOptions") => identity_center_options_input(),
        optional("LogPublishingOptions") => map(),
        optional("NodeToNodeEncryptionOptions") => node_to_node_encryption_options(),
        optional("OffPeakWindowOptions") => off_peak_window_options(),
        optional("SnapshotOptions") => snapshot_options(),
        optional("SoftwareUpdateOptions") => software_update_options(),
        optional("TagList") => list(tag()),
        optional("UseCase") => list(any()),
        optional("VPCOptions") => vpc_options(),
        required("DomainName") => String.t() | atom()
      }

  """
  @type create_domain_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_domain_response() :: %{
        "DomainStatus" => domain_status()
      }

  """
  @type create_domain_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_index_request() :: %{
        required("IndexName") => String.t() | atom(),
        required("IndexSchema") => any()
      }

  """
  @type create_index_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_index_response() :: %{
        "Status" => list(any())
      }

  """
  @type create_index_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_ingestion_job_request() :: %{
        optional("FailureIndexName") => String.t() | atom(),
        optional("TagList") => list(tag()),
        required("IndexName") => String.t() | atom(),
        required("IngestionJobName") => String.t() | atom(),
        required("Source") => ingestion_job_source()
      }

  """
  @type create_ingestion_job_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_ingestion_job_response() :: %{
        "IngestionJobDetail" => ingestion_job_detail()
      }

  """
  @type create_ingestion_job_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_ingestion_stream_request() :: %{
        optional("FailureIndexName") => String.t() | atom(),
        optional("TagList") => list(tag()),
        required("IndexName") => String.t() | atom(),
        required("IngestionStreamName") => String.t() | atom(),
        required("RoleArn") => String.t() | atom(),
        required("Source") => ingestion_stream_source()
      }

  """
  @type create_ingestion_stream_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_ingestion_stream_response() :: %{
        "IngestionStreamDetail" => ingestion_stream_detail()
      }

  """
  @type create_ingestion_stream_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_outbound_connection_request() :: %{
        optional("ConnectionMode") => list(any()),
        optional("ConnectionProperties") => connection_properties(),
        required("ConnectionAlias") => String.t() | atom(),
        required("LocalDomainInfo") => domain_information_container(),
        required("RemoteDomainInfo") => domain_information_container()
      }

  """
  @type create_outbound_connection_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_outbound_connection_response() :: %{
        "ConnectionAlias" => String.t() | atom(),
        "ConnectionId" => String.t() | atom(),
        "ConnectionMode" => list(any()),
        "ConnectionProperties" => connection_properties(),
        "ConnectionStatus" => outbound_connection_status(),
        "LocalDomainInfo" => domain_information_container(),
        "RemoteDomainInfo" => domain_information_container()
      }

  """
  @type create_outbound_connection_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_package_request() :: %{
        optional("EngineVersion") => String.t() | atom(),
        optional("PackageConfiguration") => package_configuration(),
        optional("PackageDescription") => String.t() | atom(),
        optional("PackageEncryptionOptions") => package_encryption_options(),
        optional("PackageVendingOptions") => package_vending_options(),
        required("PackageName") => String.t() | atom(),
        required("PackageSource") => package_source(),
        required("PackageType") => list(any())
      }

  """
  @type create_package_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_package_response() :: %{
        "PackageDetails" => package_details()
      }

  """
  @type create_package_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_vpc_endpoint_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("DomainArn") => String.t() | atom(),
        required("VpcOptions") => vpc_options()
      }

  """
  @type create_vpc_endpoint_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_vpc_endpoint_response() :: %{
        "VpcEndpoint" => vpc_endpoint()
      }

  """
  @type create_vpc_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cross_cluster_search_connection_properties() :: %{
        "SkipUnavailable" => list(any())
      }

  """
  @type cross_cluster_search_connection_properties() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cutover_options() :: %{
        "Status" => list(any()),
        "Target" => list(any())
      }

  """
  @type cutover_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cutover_request_options() :: %{
        "Target" => list(any())
      }

  """
  @type cutover_request_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_source() :: %{
        "dataSourceArn" => String.t() | atom(),
        "dataSourceDescription" => String.t() | atom(),
        "iamRoleForDataSourceArn" => String.t() | atom()
      }

  """
  @type data_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_source_attachment_summary() :: %{
        "attachmentId" => String.t() | atom(),
        "dataSourceArn" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type data_source_attachment_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_source_details() :: %{
        "DataSourceType" => list(),
        "Description" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type data_source_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_application_request() :: %{}

  """
  @type delete_application_request() :: %{}

  @typedoc """

  ## Example:

      delete_application_response() :: %{}

  """
  @type delete_application_response() :: %{}

  @typedoc """

  ## Example:

      delete_data_source_request() :: %{}

  """
  @type delete_data_source_request() :: %{}

  @typedoc """

  ## Example:

      delete_data_source_response() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type delete_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_direct_query_data_source_request() :: %{}

  """
  @type delete_direct_query_data_source_request() :: %{}

  @typedoc """

  ## Example:

      delete_domain_request() :: %{}

  """
  @type delete_domain_request() :: %{}

  @typedoc """

  ## Example:

      delete_domain_response() :: %{
        "DomainStatus" => domain_status()
      }

  """
  @type delete_domain_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_inbound_connection_request() :: %{}

  """
  @type delete_inbound_connection_request() :: %{}

  @typedoc """

  ## Example:

      delete_inbound_connection_response() :: %{
        "Connection" => inbound_connection()
      }

  """
  @type delete_inbound_connection_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_index_request() :: %{}

  """
  @type delete_index_request() :: %{}

  @typedoc """

  ## Example:

      delete_index_response() :: %{
        "Status" => list(any())
      }

  """
  @type delete_index_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_ingestion_stream_request() :: %{}

  """
  @type delete_ingestion_stream_request() :: %{}

  @typedoc """

  ## Example:

      delete_ingestion_stream_response() :: %{
        "DomainName" => String.t() | atom(),
        "IngestionStreamId" => String.t() | atom(),
        "IngestionStreamName" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type delete_ingestion_stream_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_outbound_connection_request() :: %{}

  """
  @type delete_outbound_connection_request() :: %{}

  @typedoc """

  ## Example:

      delete_outbound_connection_response() :: %{
        "Connection" => outbound_connection()
      }

  """
  @type delete_outbound_connection_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_package_request() :: %{}

  """
  @type delete_package_request() :: %{}

  @typedoc """

  ## Example:

      delete_package_response() :: %{
        "PackageDetails" => package_details()
      }

  """
  @type delete_package_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_vpc_endpoint_request() :: %{}

  """
  @type delete_vpc_endpoint_request() :: %{}

  @typedoc """

  ## Example:

      delete_vpc_endpoint_response() :: %{
        "VpcEndpointSummary" => vpc_endpoint_summary()
      }

  """
  @type delete_vpc_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dependency_failure_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type dependency_failure_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deployment_strategy_options() :: %{
        "DeploymentStrategy" => list(any())
      }

  """
  @type deployment_strategy_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deployment_strategy_options_status() :: %{
        "Options" => deployment_strategy_options(),
        "Status" => option_status()
      }

  """
  @type deployment_strategy_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deployment_strategy_override_options() :: %{
        "ClonedBlueGreenOptions" => cloned_blue_green_options(),
        "DeploymentStrategy" => list(any())
      }

  """
  @type deployment_strategy_override_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deregister_capability_request() :: %{}

  """
  @type deregister_capability_request() :: %{}

  @typedoc """

  ## Example:

      deregister_capability_response() :: %{
        "status" => list(any())
      }

  """
  @type deregister_capability_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_data_source_attachment_request() :: %{
        required("dataSourceArn") => String.t() | atom()
      }

  """
  @type describe_data_source_attachment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_data_source_attachment_response() :: %{
        "arn" => String.t() | atom(),
        "attachmentId" => String.t() | atom(),
        "dataSourceArn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type describe_data_source_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_domain_auto_tunes_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type describe_domain_auto_tunes_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_domain_auto_tunes_response() :: %{
        "AutoTunes" => list(auto_tune()),
        "NextToken" => String.t() | atom()
      }

  """
  @type describe_domain_auto_tunes_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_domain_change_progress_request() :: %{
        optional("ChangeId") => String.t() | atom()
      }

  """
  @type describe_domain_change_progress_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_domain_change_progress_response() :: %{
        "ChangeProgressStatus" => change_progress_status_details()
      }

  """
  @type describe_domain_change_progress_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_domain_config_request() :: %{}

  """
  @type describe_domain_config_request() :: %{}

  @typedoc """

  ## Example:

      describe_domain_config_response() :: %{
        "DomainConfig" => domain_config()
      }

  """
  @type describe_domain_config_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_domain_health_request() :: %{}

  """
  @type describe_domain_health_request() :: %{}

  @typedoc """

  ## Example:

      describe_domain_health_response() :: %{
        "ActiveAvailabilityZoneCount" => String.t() | atom(),
        "AvailabilityZoneCount" => String.t() | atom(),
        "ClusterHealth" => list(any()),
        "DataNodeCount" => String.t() | atom(),
        "DedicatedMaster" => boolean(),
        "DomainState" => list(any()),
        "EnvironmentInformation" => list(environment_info()),
        "MasterEligibleNodeCount" => String.t() | atom(),
        "MasterNode" => list(any()),
        "StandByAvailabilityZoneCount" => String.t() | atom(),
        "TotalShards" => String.t() | atom(),
        "TotalUnAssignedShards" => String.t() | atom(),
        "WarmNodeCount" => String.t() | atom()
      }

  """
  @type describe_domain_health_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_domain_nodes_request() :: %{}

  """
  @type describe_domain_nodes_request() :: %{}

  @typedoc """

  ## Example:

      describe_domain_nodes_response() :: %{
        "DomainNodesStatusList" => list(domain_nodes_status())
      }

  """
  @type describe_domain_nodes_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_domain_replication_request() :: %{}

  """
  @type describe_domain_replication_request() :: %{}

  @typedoc """

  ## Example:

      describe_domain_replication_response() :: %{
        "DomainArn" => String.t() | atom(),
        "Peers" => list(replication_peer()),
        "Role" => list(any())
      }

  """
  @type describe_domain_replication_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_domain_request() :: %{}

  """
  @type describe_domain_request() :: %{}

  @typedoc """

  ## Example:

      describe_domain_response() :: %{
        "DomainStatus" => domain_status()
      }

  """
  @type describe_domain_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_domains_request() :: %{
        required("DomainNames") => list(String.t() | atom())
      }

  """
  @type describe_domains_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_domains_response() :: %{
        "DomainStatusList" => list(domain_status())
      }

  """
  @type describe_domains_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_dry_run_progress_request() :: %{
        optional("DryRunId") => String.t() | atom(),
        optional("LoadDryRunConfig") => boolean()
      }

  """
  @type describe_dry_run_progress_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_dry_run_progress_response() :: %{
        "DryRunConfig" => domain_status(),
        "DryRunProgressStatus" => dry_run_progress_status(),
        "DryRunResults" => dry_run_results()
      }

  """
  @type describe_dry_run_progress_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_inbound_connections_request() :: %{
        optional("Filters") => list(filter()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type describe_inbound_connections_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_inbound_connections_response() :: %{
        "Connections" => list(inbound_connection()),
        "NextToken" => String.t() | atom()
      }

  """
  @type describe_inbound_connections_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_insight_details_request() :: %{
        optional("ShowHtmlContent") => boolean(),
        required("Entity") => insight_entity(),
        required("InsightId") => String.t() | atom()
      }

  """
  @type describe_insight_details_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_insight_details_response() :: %{
        "Fields" => list(insight_field())
      }

  """
  @type describe_insight_details_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_instance_type_limits_request() :: %{
        optional("DomainName") => String.t() | atom()
      }

  """
  @type describe_instance_type_limits_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_instance_type_limits_response() :: %{
        "LimitsByRole" => map()
      }

  """
  @type describe_instance_type_limits_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_outbound_connections_request() :: %{
        optional("Filters") => list(filter()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type describe_outbound_connections_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_outbound_connections_response() :: %{
        "Connections" => list(outbound_connection()),
        "NextToken" => String.t() | atom()
      }

  """
  @type describe_outbound_connections_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_packages_filter() :: %{
        "Name" => list(any()),
        "Value" => list(String.t() | atom())
      }

  """
  @type describe_packages_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_packages_request() :: %{
        optional("Filters") => list(describe_packages_filter()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type describe_packages_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_packages_response() :: %{
        "NextToken" => String.t() | atom(),
        "PackageDetailsList" => list(package_details())
      }

  """
  @type describe_packages_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_reserved_instance_offerings_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("ReservedInstanceOfferingId") => String.t() | atom()
      }

  """
  @type describe_reserved_instance_offerings_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_reserved_instance_offerings_response() :: %{
        "NextToken" => String.t() | atom(),
        "ReservedInstanceOfferings" => list(reserved_instance_offering())
      }

  """
  @type describe_reserved_instance_offerings_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_reserved_instances_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("ReservedInstanceId") => String.t() | atom()
      }

  """
  @type describe_reserved_instances_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_reserved_instances_response() :: %{
        "NextToken" => String.t() | atom(),
        "ReservedInstances" => list(reserved_instance())
      }

  """
  @type describe_reserved_instances_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_vpc_endpoints_request() :: %{
        required("VpcEndpointIds") => list(String.t() | atom())
      }

  """
  @type describe_vpc_endpoints_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_vpc_endpoints_response() :: %{
        "VpcEndpointErrors" => list(vpc_endpoint_error()),
        "VpcEndpoints" => list(vpc_endpoint())
      }

  """
  @type describe_vpc_endpoints_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      detach_data_source_request() :: %{
        required("dataSourceArn") => String.t() | atom()
      }

  """
  @type detach_data_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      detach_data_source_response() :: %{
        "arn" => String.t() | atom(),
        "dataSourceArn" => String.t() | atom(),
        "id" => String.t() | atom()
      }

  """
  @type detach_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      diff_items() :: %{
        "Diverged" => list(divergent_item()),
        "SourceOnly" => list(String.t() | atom()),
        "TargetOnly" => list(String.t() | atom())
      }

  """
  @type diff_items() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      direct_query_data_source() :: %{
        "DataSourceArn" => String.t() | atom(),
        "DataSourceName" => String.t() | atom(),
        "DataSourceType" => list(),
        "Description" => String.t() | atom(),
        "OpenSearchArns" => list(String.t() | atom()),
        "TagList" => list(tag())
      }

  """
  @type direct_query_data_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disabled_operation_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type disabled_operation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dissociate_package_request() :: %{}

  """
  @type dissociate_package_request() :: %{}

  @typedoc """

  ## Example:

      dissociate_package_response() :: %{
        "DomainPackageDetails" => domain_package_details()
      }

  """
  @type dissociate_package_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dissociate_packages_request() :: %{
        required("DomainName") => String.t() | atom(),
        required("PackageList") => list(String.t() | atom())
      }

  """
  @type dissociate_packages_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dissociate_packages_response() :: %{
        "DomainPackageDetailsList" => list(domain_package_details())
      }

  """
  @type dissociate_packages_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      divergent_field() :: %{
        "Path" => String.t() | atom(),
        "Policy" => list(any()),
        "SourceValue" => String.t() | atom(),
        "TargetValue" => String.t() | atom()
      }

  """
  @type divergent_field() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      divergent_item() :: %{
        "Fields" => list(divergent_field()),
        "Name" => String.t() | atom()
      }

  """
  @type divergent_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_config() :: %{
        "AIMLOptions" => a_i_ml_options_status(),
        "AccessPolicies" => access_policies_status(),
        "AdvancedOptions" => advanced_options_status(),
        "AdvancedSecurityOptions" => advanced_security_options_status(),
        "AutoTuneOptions" => auto_tune_options_status(),
        "AutomatedSnapshotPauseOptions" => automated_snapshot_pause_options_status(),
        "CatalogOptions" => catalog_options_status(),
        "ChangeProgressDetails" => change_progress_details(),
        "ClusterConfig" => cluster_config_status(),
        "CognitoOptions" => cognito_options_status(),
        "DeploymentStrategyOptions" => deployment_strategy_options_status(),
        "DomainEndpointOptions" => domain_endpoint_options_status(),
        "EBSOptions" => ebs_options_status(),
        "EncryptionAtRestOptions" => encryption_at_rest_options_status(),
        "EngineMode" => engine_mode_status(),
        "EngineVersion" => version_status(),
        "IPAddressType" => ip_address_type_status(),
        "IdentityCenterOptions" => identity_center_options_status(),
        "LogPublishingOptions" => log_publishing_options_status(),
        "ModifyingProperties" => list(modifying_properties()),
        "NodeToNodeEncryptionOptions" => node_to_node_encryption_options_status(),
        "OffPeakWindowOptions" => off_peak_window_options_status(),
        "SnapshotOptions" => snapshot_options_status(),
        "SoftwareUpdateOptions" => software_update_options_status(),
        "UseCase" => use_case_status(),
        "VPCOptions" => vpc_derived_info_status()
      }

  """
  @type domain_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_endpoint_options() :: %{
        "CustomEndpoint" => String.t() | atom(),
        "CustomEndpointCertificateArn" => String.t() | atom(),
        "CustomEndpointEnabled" => boolean(),
        "EnforceHTTPS" => boolean(),
        "TLSSecurityPolicy" => list(any())
      }

  """
  @type domain_endpoint_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_endpoint_options_status() :: %{
        "Options" => domain_endpoint_options(),
        "Status" => option_status()
      }

  """
  @type domain_endpoint_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_info() :: %{
        "DomainName" => String.t() | atom(),
        "EngineType" => list(any())
      }

  """
  @type domain_info() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_information_container() :: %{
        "AWSDomainInformation" => aws_domain_information()
      }

  """
  @type domain_information_container() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_maintenance_details() :: %{
        "Action" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "DomainName" => String.t() | atom(),
        "MaintenanceId" => String.t() | atom(),
        "NodeId" => String.t() | atom(),
        "Status" => list(any()),
        "StatusMessage" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }

  """
  @type domain_maintenance_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_nodes_status() :: %{
        "AvailabilityZone" => String.t() | atom(),
        "InstanceType" => list(any()),
        "NodeId" => String.t() | atom(),
        "NodeStatus" => list(any()),
        "NodeType" => list(any()),
        "StorageSize" => String.t() | atom(),
        "StorageType" => String.t() | atom(),
        "StorageVolumeType" => list(any())
      }

  """
  @type domain_nodes_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_package_details() :: %{
        "AssociationConfiguration" => package_association_configuration(),
        "DomainName" => String.t() | atom(),
        "DomainPackageStatus" => list(any()),
        "ErrorDetails" => error_details(),
        "LastUpdated" => non_neg_integer(),
        "PackageID" => String.t() | atom(),
        "PackageName" => String.t() | atom(),
        "PackageType" => list(any()),
        "PackageVersion" => String.t() | atom(),
        "PrerequisitePackageIDList" => list(String.t() | atom()),
        "ReferencePath" => String.t() | atom()
      }

  """
  @type domain_package_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_status() :: %{
        "AIMLOptions" => a_i_ml_options_output(),
        "ARN" => String.t() | atom(),
        "AccessPolicies" => String.t() | atom(),
        "AdvancedOptions" => map(),
        "AdvancedSecurityOptions" => advanced_security_options(),
        "AutoTuneOptions" => auto_tune_options_output(),
        "AutomatedSnapshotPauseOptions" => automated_snapshot_pause_options(),
        "CatalogOptions" => catalog_options(),
        "ChangeProgressDetails" => change_progress_details(),
        "ClusterConfig" => cluster_config(),
        "CognitoOptions" => cognito_options(),
        "Created" => boolean(),
        "Deleted" => boolean(),
        "DeploymentStrategyOptions" => deployment_strategy_options(),
        "DomainEndpointOptions" => domain_endpoint_options(),
        "DomainEndpointV2HostedZoneId" => String.t() | atom(),
        "DomainId" => String.t() | atom(),
        "DomainName" => String.t() | atom(),
        "DomainProcessingStatus" => list(any()),
        "EBSOptions" => ebs_options(),
        "EncryptionAtRestOptions" => encryption_at_rest_options(),
        "Endpoint" => String.t() | atom(),
        "EndpointV2" => String.t() | atom(),
        "Endpoints" => map(),
        "EngineMode" => list(any()),
        "EngineVersion" => String.t() | atom(),
        "IPAddressType" => list(any()),
        "IdentityCenterOptions" => identity_center_options(),
        "LogPublishingOptions" => map(),
        "ModifyingProperties" => list(modifying_properties()),
        "NodeToNodeEncryptionOptions" => node_to_node_encryption_options(),
        "OffPeakWindowOptions" => off_peak_window_options(),
        "Processing" => boolean(),
        "ServiceSoftwareOptions" => service_software_options(),
        "SnapshotOptions" => snapshot_options(),
        "SoftwareUpdateOptions" => software_update_options(),
        "UpgradeProcessing" => boolean(),
        "UseCase" => list(any()),
        "VPCOptions" => vpc_derived_info()
      }

  """
  @type domain_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dry_run_progress_status() :: %{
        "AcceptedWarnings" => list(String.t() | atom()),
        "CreationDate" => String.t() | atom(),
        "DryRunId" => String.t() | atom(),
        "DryRunStatus" => String.t() | atom(),
        "UpdateDate" => String.t() | atom(),
        "ValidationFailures" => list(validation_failure())
      }

  """
  @type dry_run_progress_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dry_run_results() :: %{
        "DeploymentType" => String.t() | atom(),
        "Message" => String.t() | atom()
      }

  """
  @type dry_run_results() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      duration() :: %{
        "Unit" => list(any()),
        "Value" => float()
      }

  """
  @type duration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ebs_options() :: %{
        "EBSEnabled" => boolean(),
        "Iops" => integer(),
        "Throughput" => integer(),
        "VolumeSize" => integer(),
        "VolumeType" => list(any())
      }

  """
  @type ebs_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ebs_options_status() :: %{
        "Options" => ebs_options(),
        "Status" => option_status()
      }

  """
  @type ebs_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      encryption_at_rest_options() :: %{
        "Enabled" => boolean(),
        "EncryptionMode" => list(any()),
        "KmsKeyId" => String.t() | atom()
      }

  """
  @type encryption_at_rest_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      encryption_at_rest_options_status() :: %{
        "Options" => encryption_at_rest_options(),
        "Status" => option_status()
      }

  """
  @type encryption_at_rest_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      engine_mode_status() :: %{
        "Options" => list(any()),
        "Status" => option_status()
      }

  """
  @type engine_mode_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      environment_info() :: %{
        "AvailabilityZoneInformation" => list(availability_zone_info())
      }

  """
  @type environment_info() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      error_details() :: %{
        "ErrorMessage" => String.t() | atom(),
        "ErrorType" => String.t() | atom()
      }

  """
  @type error_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      export_options() :: %{
        "includeReferencesDeep" => boolean(),
        "objects" => list(saved_object_identifier()),
        "types" => list(String.t() | atom())
      }

  """
  @type export_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      failover_replication_request() :: %{
        required("AllowDataLoss") => boolean(),
        required("PeerDomainArn") => String.t() | atom()
      }

  """
  @type failover_replication_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      failover_replication_response() :: %{
        "DomainArn" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type failover_replication_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      filter() :: %{
        "Name" => String.t() | atom(),
        "Values" => list(String.t() | atom())
      }

  """
  @type filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_application_request() :: %{}

  """
  @type get_application_request() :: %{}

  @typedoc """

  ## Example:

      get_application_response() :: %{
        "appConfigs" => list(app_config()),
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "dataSources" => list(data_source()),
        "endpoint" => String.t() | atom(),
        "iamIdentityCenterOptions" => iam_identity_center_options(),
        "id" => String.t() | atom(),
        "kmsKeyArn" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type get_application_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_capability_request() :: %{}

  """
  @type get_capability_request() :: %{}

  @typedoc """

  ## Example:

      get_capability_response() :: %{
        "applicationId" => String.t() | atom(),
        "capabilityConfig" => list(),
        "capabilityName" => String.t() | atom(),
        "failures" => list(capability_failure()),
        "status" => list(any())
      }

  """
  @type get_capability_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_compatible_versions_request() :: %{
        optional("DomainName") => String.t() | atom()
      }

  """
  @type get_compatible_versions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_compatible_versions_response() :: %{
        "CompatibleVersions" => list(compatible_versions_map())
      }

  """
  @type get_compatible_versions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_data_source_request() :: %{}

  """
  @type get_data_source_request() :: %{}

  @typedoc """

  ## Example:

      get_data_source_response() :: %{
        "DataSourceType" => list(),
        "Description" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type get_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_default_application_setting_request() :: %{}

  """
  @type get_default_application_setting_request() :: %{}

  @typedoc """

  ## Example:

      get_default_application_setting_response() :: %{
        "applicationArn" => String.t() | atom()
      }

  """
  @type get_default_application_setting_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_direct_query_data_source_request() :: %{}

  """
  @type get_direct_query_data_source_request() :: %{}

  @typedoc """

  ## Example:

      get_direct_query_data_source_response() :: %{
        "DataSourceAccessPolicy" => String.t() | atom(),
        "DataSourceArn" => String.t() | atom(),
        "DataSourceName" => String.t() | atom(),
        "DataSourceType" => list(),
        "Description" => String.t() | atom(),
        "OpenSearchArns" => list(String.t() | atom())
      }

  """
  @type get_direct_query_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_domain_maintenance_status_request() :: %{
        required("MaintenanceId") => String.t() | atom()
      }

  """
  @type get_domain_maintenance_status_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_domain_maintenance_status_response() :: %{
        "Action" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "NodeId" => String.t() | atom(),
        "Status" => list(any()),
        "StatusMessage" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }

  """
  @type get_domain_maintenance_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_index_request() :: %{}

  """
  @type get_index_request() :: %{}

  @typedoc """

  ## Example:

      get_index_response() :: %{
        "IndexSchema" => any()
      }

  """
  @type get_index_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_ingestion_job_request() :: %{}

  """
  @type get_ingestion_job_request() :: %{}

  @typedoc """

  ## Example:

      get_ingestion_job_response() :: %{
        "IngestionJobDetail" => ingestion_job_detail()
      }

  """
  @type get_ingestion_job_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_ingestion_stream_request() :: %{}

  """
  @type get_ingestion_stream_request() :: %{}

  @typedoc """

  ## Example:

      get_ingestion_stream_response() :: %{
        "IngestionStreamDetail" => ingestion_stream_detail()
      }

  """
  @type get_ingestion_stream_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_migration_request() :: %{}

  """
  @type get_migration_request() :: %{}

  @typedoc """

  ## Example:

      get_migration_response() :: %{
        "applicationId" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "error" => migration_error(),
        "exportedCount" => integer(),
        "importedCount" => integer(),
        "migrationId" => String.t() | atom(),
        "source" => migration_source(),
        "status" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_migration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_package_version_history_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type get_package_version_history_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_package_version_history_response() :: %{
        "NextToken" => String.t() | atom(),
        "PackageID" => String.t() | atom(),
        "PackageVersionHistoryList" => list(package_version_history())
      }

  """
  @type get_package_version_history_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_upgrade_history_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type get_upgrade_history_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_upgrade_history_response() :: %{
        "NextToken" => String.t() | atom(),
        "UpgradeHistories" => list(upgrade_history())
      }

  """
  @type get_upgrade_history_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_upgrade_status_request() :: %{}

  """
  @type get_upgrade_status_request() :: %{}

  @typedoc """

  ## Example:

      get_upgrade_status_response() :: %{
        "StepStatus" => list(any()),
        "UpgradeName" => String.t() | atom(),
        "UpgradeStep" => list(any())
      }

  """
  @type get_upgrade_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iam_federation_options_input() :: %{
        "Enabled" => boolean(),
        "RolesKey" => String.t() | atom(),
        "SubjectKey" => String.t() | atom()
      }

  """
  @type iam_federation_options_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iam_federation_options_output() :: %{
        "Enabled" => boolean(),
        "RolesKey" => String.t() | atom(),
        "SubjectKey" => String.t() | atom()
      }

  """
  @type iam_federation_options_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iam_identity_center_options() :: %{
        "enabled" => boolean(),
        "iamIdentityCenterApplicationArn" => String.t() | atom(),
        "iamIdentityCenterInstanceArn" => String.t() | atom(),
        "iamRoleForIdentityCenterApplicationArn" => String.t() | atom()
      }

  """
  @type iam_identity_center_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iam_identity_center_options_input() :: %{
        "enabled" => boolean(),
        "iamIdentityCenterInstanceArn" => String.t() | atom(),
        "iamRoleForIdentityCenterApplicationArn" => String.t() | atom()
      }

  """
  @type iam_identity_center_options_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      identity_center_options() :: %{
        "EnabledAPIAccess" => boolean(),
        "IdentityCenterApplicationARN" => String.t() | atom(),
        "IdentityCenterInstanceARN" => String.t() | atom(),
        "IdentityCenterInstanceRegion" => String.t() | atom(),
        "IdentityStoreId" => String.t() | atom(),
        "RolesKey" => list(any()),
        "SubjectKey" => list(any())
      }

  """
  @type identity_center_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      identity_center_options_input() :: %{
        "EnabledAPIAccess" => boolean(),
        "IdentityCenterInstanceARN" => String.t() | atom(),
        "IdentityCenterInstanceRegion" => String.t() | atom(),
        "RolesKey" => list(any()),
        "SubjectKey" => list(any())
      }

  """
  @type identity_center_options_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      identity_center_options_status() :: %{
        "Options" => identity_center_options(),
        "Status" => option_status()
      }

  """
  @type identity_center_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      inbound_connection() :: %{
        "ConnectionId" => String.t() | atom(),
        "ConnectionMode" => list(any()),
        "ConnectionStatus" => inbound_connection_status(),
        "LocalDomainInfo" => domain_information_container(),
        "RemoteDomainInfo" => domain_information_container()
      }

  """
  @type inbound_connection() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      inbound_connection_status() :: %{
        "Message" => String.t() | atom(),
        "StatusCode" => list(any())
      }

  """
  @type inbound_connection_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_issue() :: %{
        "Code" => list(any()),
        "Message" => String.t() | atom()
      }

  """
  @type ingestion_issue() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_job_detail() :: %{
        "ActiveAlerts" => list(ingestion_issue()),
        "Arn" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "DomainArn" => String.t() | atom(),
        "DomainName" => String.t() | atom(),
        "FailureIndexName" => String.t() | atom(),
        "FailureReasons" => list(ingestion_issue()),
        "IndexName" => String.t() | atom(),
        "IngestionJobId" => String.t() | atom(),
        "IngestionJobName" => String.t() | atom(),
        "Source" => ingestion_job_source(),
        "State" => list(any()),
        "Statistics" => ingestion_statistics(),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }

  """
  @type ingestion_job_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_job_s3_source() :: %{
        "Bucket" => String.t() | atom(),
        "BucketOwnerAccountId" => String.t() | atom(),
        "KeyPrefix" => String.t() | atom()
      }

  """
  @type ingestion_job_s3_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_job_source() :: %{
        "S3" => ingestion_job_s3_source()
      }

  """
  @type ingestion_job_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_job_summary() :: %{
        "Arn" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "IndexName" => String.t() | atom(),
        "IngestionJobId" => String.t() | atom(),
        "IngestionJobName" => String.t() | atom(),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }

  """
  @type ingestion_job_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_s3_statistics() :: %{
        "ObjectsDiscovered" => float(),
        "ObjectsFailed" => float(),
        "ObjectsIngested" => float()
      }

  """
  @type ingestion_s3_statistics() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_statistics() :: %{
        "S3" => ingestion_s3_statistics()
      }

  """
  @type ingestion_statistics() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_stream_bucket_config() :: %{
        "Bucket" => String.t() | atom(),
        "BucketOwnerAccountId" => String.t() | atom(),
        "InitialScan" => list(any())
      }

  """
  @type ingestion_stream_bucket_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_stream_detail() :: %{
        "ActiveAlerts" => list(ingestion_issue()),
        "Arn" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "DomainArn" => String.t() | atom(),
        "DomainName" => String.t() | atom(),
        "FailureIndexName" => String.t() | atom(),
        "FailureReasons" => list(ingestion_issue()),
        "IndexName" => String.t() | atom(),
        "IngestionStreamId" => String.t() | atom(),
        "IngestionStreamName" => String.t() | atom(),
        "RoleArn" => String.t() | atom(),
        "Source" => ingestion_stream_source(),
        "State" => list(any()),
        "Statistics" => ingestion_statistics(),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }

  """
  @type ingestion_stream_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_stream_s3_source() :: %{
        "Buckets" => list(ingestion_stream_bucket_config()),
        "SqsArn" => String.t() | atom()
      }

  """
  @type ingestion_stream_s3_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_stream_source() :: %{
        "S3" => ingestion_stream_s3_source()
      }

  """
  @type ingestion_stream_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_stream_summary() :: %{
        "Arn" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "IndexName" => String.t() | atom(),
        "IngestionStreamId" => String.t() | atom(),
        "IngestionStreamName" => String.t() | atom(),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }

  """
  @type ingestion_stream_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      insight() :: %{
        "CreationTime" => non_neg_integer(),
        "DisplayName" => String.t() | atom(),
        "InsightId" => String.t() | atom(),
        "IsExperimental" => boolean(),
        "Priority" => list(any()),
        "Status" => list(any()),
        "Type" => list(any()),
        "UpdateTime" => non_neg_integer()
      }

  """
  @type insight() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      insight_entity() :: %{
        "Type" => list(any()),
        "Value" => String.t() | atom()
      }

  """
  @type insight_entity() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      insight_feedback_entity() :: %{
        "Type" => list(any()),
        "Value" => String.t() | atom()
      }

  """
  @type insight_feedback_entity() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      insight_feedback_request() :: %{
        optional("FeedbackText") => String.t() | atom(),
        required("Entity") => insight_feedback_entity(),
        required("InsightId") => String.t() | atom(),
        required("Thumbs") => list(any())
      }

  """
  @type insight_feedback_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      insight_feedback_response() :: %{
        "Status" => list(any())
      }

  """
  @type insight_feedback_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      insight_field() :: %{
        "Name" => String.t() | atom(),
        "Type" => list(any()),
        "Value" => String.t() | atom()
      }

  """
  @type insight_field() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      insight_time_range() :: %{
        "From" => float(),
        "To" => float()
      }

  """
  @type insight_time_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      instance_count_limits() :: %{
        "MaximumInstanceCount" => integer(),
        "MinimumInstanceCount" => integer()
      }

  """
  @type instance_count_limits() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      instance_limits() :: %{
        "InstanceCountLimits" => instance_count_limits()
      }

  """
  @type instance_limits() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      instance_type_details() :: %{
        "AdvancedSecurityEnabled" => boolean(),
        "AppLogsEnabled" => boolean(),
        "AvailabilityZones" => list(String.t() | atom()),
        "CognitoEnabled" => boolean(),
        "EncryptionEnabled" => boolean(),
        "InstanceRole" => list(String.t() | atom()),
        "InstanceType" => list(any()),
        "WarmEnabled" => boolean()
      }

  """
  @type instance_type_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type internal_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      invalid_pagination_token_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type invalid_pagination_token_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      invalid_type_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type invalid_type_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ip_address_type_status() :: %{
        "Options" => list(any()),
        "Status" => option_status()
      }

  """
  @type ip_address_type_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      j_w_t_options_input() :: %{
        "Enabled" => boolean(),
        "JwksUrl" => String.t() | atom(),
        "PublicKey" => String.t() | atom(),
        "RolesKey" => String.t() | atom(),
        "SubjectKey" => String.t() | atom()
      }

  """
  @type j_w_t_options_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      j_w_t_options_output() :: %{
        "Enabled" => boolean(),
        "JwksUrl" => String.t() | atom(),
        "PublicKey" => String.t() | atom(),
        "RolesKey" => String.t() | atom(),
        "SubjectKey" => String.t() | atom()
      }

  """
  @type j_w_t_options_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      key_store_access_option() :: %{
        "KeyAccessRoleArn" => String.t() | atom(),
        "KeyStoreAccessEnabled" => boolean()
      }

  """
  @type key_store_access_option() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      limit_exceeded_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type limit_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      limits() :: %{
        "AdditionalLimits" => list(additional_limit()),
        "InstanceLimits" => instance_limits(),
        "StorageTypes" => list(storage_type())
      }

  """
  @type limits() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_applications_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("statuses") => list(list(any())())
      }

  """
  @type list_applications_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_applications_response() :: %{
        "ApplicationSummaries" => list(application_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_applications_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_data_source_attachments_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_data_source_attachments_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_data_source_attachments_response() :: %{
        "attachments" => list(data_source_attachment_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_data_source_attachments_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_data_sources_request() :: %{}

  """
  @type list_data_sources_request() :: %{}

  @typedoc """

  ## Example:

      list_data_sources_response() :: %{
        "DataSources" => list(data_source_details())
      }

  """
  @type list_data_sources_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_direct_query_data_sources_request() :: %{
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_direct_query_data_sources_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_direct_query_data_sources_response() :: %{
        "DirectQueryDataSources" => list(direct_query_data_source()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_direct_query_data_sources_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domain_maintenances_request() :: %{
        optional("Action") => list(any()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("Status") => list(any())
      }

  """
  @type list_domain_maintenances_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domain_maintenances_response() :: %{
        "DomainMaintenances" => list(domain_maintenance_details()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_domain_maintenances_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domain_names_request() :: %{
        optional("EngineType") => list(any())
      }

  """
  @type list_domain_names_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domain_names_response() :: %{
        "DomainNames" => list(domain_info())
      }

  """
  @type list_domain_names_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domains_for_package_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_domains_for_package_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domains_for_package_response() :: %{
        "DomainPackageDetailsList" => list(domain_package_details()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_domains_for_package_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_ingestion_jobs_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_ingestion_jobs_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_ingestion_jobs_response() :: %{
        "IngestionJobSummaries" => list(ingestion_job_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_ingestion_jobs_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_ingestion_streams_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_ingestion_streams_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_ingestion_streams_response() :: %{
        "IngestionStreamSummaries" => list(ingestion_stream_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_ingestion_streams_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_insights_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("SortOrder") => list(any()),
        optional("TimeRange") => insight_time_range(),
        required("Entity") => insight_entity()
      }

  """
  @type list_insights_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_insights_response() :: %{
        "Insights" => list(insight()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_insights_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_instance_type_details_request() :: %{
        optional("DomainName") => String.t() | atom(),
        optional("InstanceType") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("RetrieveAZs") => boolean()
      }

  """
  @type list_instance_type_details_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_instance_type_details_response() :: %{
        "InstanceTypeDetails" => list(instance_type_details()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_instance_type_details_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_migrations_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("status") => String.t() | atom(),
        required("applicationId") => String.t() | atom()
      }

  """
  @type list_migrations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_migrations_response() :: %{
        "migrations" => list(migration_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_migrations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_packages_for_domain_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_packages_for_domain_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_packages_for_domain_response() :: %{
        "DomainPackageDetailsList" => list(domain_package_details()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_packages_for_domain_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_scheduled_actions_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_scheduled_actions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_scheduled_actions_response() :: %{
        "NextToken" => String.t() | atom(),
        "ScheduledActions" => list(scheduled_action())
      }

  """
  @type list_scheduled_actions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_request() :: %{
        required("ARN") => String.t() | atom()
      }

  """
  @type list_tags_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_response() :: %{
        "TagList" => list(tag())
      }

  """
  @type list_tags_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_versions_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_versions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_versions_response() :: %{
        "NextToken" => String.t() | atom(),
        "Versions" => list(String.t() | atom())
      }

  """
  @type list_versions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_vpc_endpoint_access_request() :: %{
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_vpc_endpoint_access_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_vpc_endpoint_access_response() :: %{
        "AuthorizedPrincipalList" => list(authorized_principal()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_vpc_endpoint_access_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_vpc_endpoints_for_domain_request() :: %{
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_vpc_endpoints_for_domain_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_vpc_endpoints_for_domain_response() :: %{
        "NextToken" => String.t() | atom(),
        "VpcEndpointSummaryList" => list(vpc_endpoint_summary())
      }

  """
  @type list_vpc_endpoints_for_domain_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_vpc_endpoints_request() :: %{
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_vpc_endpoints_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_vpc_endpoints_response() :: %{
        "NextToken" => String.t() | atom(),
        "VpcEndpointSummaryList" => list(vpc_endpoint_summary())
      }

  """
  @type list_vpc_endpoints_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      log_publishing_option() :: %{
        "CloudWatchLogsLogGroupArn" => String.t() | atom(),
        "Enabled" => boolean()
      }

  """
  @type log_publishing_option() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      log_publishing_options_status() :: %{
        "Options" => map(),
        "Status" => option_status()
      }

  """
  @type log_publishing_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      master_user_options() :: %{
        "MasterUserARN" => String.t() | atom(),
        "MasterUserName" => String.t() | atom(),
        "MasterUserPassword" => String.t() | atom()
      }

  """
  @type master_user_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_error() :: %{
        "code" => String.t() | atom(),
        "message" => String.t() | atom()
      }

  """
  @type migration_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_options() :: %{
        "conflictResolution" => String.t() | atom(),
        "exportOptions" => export_options(),
        "source" => migration_source(),
        "workspace" => migration_workspace()
      }

  """
  @type migration_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_source() :: %{
        "datasourceArn" => String.t() | atom()
      }

  """
  @type migration_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_summary() :: %{
        "applicationId" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "error" => migration_error(),
        "exportedCount" => integer(),
        "importedCount" => integer(),
        "migrationId" => String.t() | atom(),
        "source" => migration_source(),
        "status" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type migration_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_workspace() :: %{
        "createWorkspace" => boolean(),
        "name" => String.t() | atom(),
        "type" => String.t() | atom(),
        "workspaceId" => String.t() | atom()
      }

  """
  @type migration_workspace() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      modifying_properties() :: %{
        "ActiveValue" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "PendingValue" => String.t() | atom(),
        "ValueType" => list(any())
      }

  """
  @type modifying_properties() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      natural_language_query_generation_options_input() :: %{
        "DesiredState" => list(any())
      }

  """
  @type natural_language_query_generation_options_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      natural_language_query_generation_options_output() :: %{
        "CurrentState" => list(any()),
        "DesiredState" => list(any())
      }

  """
  @type natural_language_query_generation_options_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      node_config() :: %{
        "Count" => integer(),
        "Enabled" => boolean(),
        "Type" => list(any())
      }

  """
  @type node_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      node_option() :: %{
        "NodeConfig" => node_config(),
        "NodeType" => list(any())
      }

  """
  @type node_option() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      node_to_node_encryption_options() :: %{
        "Enabled" => boolean()
      }

  """
  @type node_to_node_encryption_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      node_to_node_encryption_options_status() :: %{
        "Options" => node_to_node_encryption_options(),
        "Status" => option_status()
      }

  """
  @type node_to_node_encryption_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      off_peak_window() :: %{
        "WindowStartTime" => window_start_time()
      }

  """
  @type off_peak_window() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      off_peak_window_options() :: %{
        "Enabled" => boolean(),
        "OffPeakWindow" => off_peak_window()
      }

  """
  @type off_peak_window_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      off_peak_window_options_status() :: %{
        "Options" => off_peak_window_options(),
        "Status" => option_status()
      }

  """
  @type off_peak_window_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      option_status() :: %{
        "CreationDate" => non_neg_integer(),
        "PendingDeletion" => boolean(),
        "State" => list(any()),
        "UpdateDate" => non_neg_integer(),
        "UpdateVersion" => integer()
      }

  """
  @type option_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      outbound_connection() :: %{
        "ConnectionAlias" => String.t() | atom(),
        "ConnectionId" => String.t() | atom(),
        "ConnectionMode" => list(any()),
        "ConnectionProperties" => connection_properties(),
        "ConnectionStatus" => outbound_connection_status(),
        "LocalDomainInfo" => domain_information_container(),
        "RemoteDomainInfo" => domain_information_container()
      }

  """
  @type outbound_connection() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      outbound_connection_status() :: %{
        "Message" => String.t() | atom(),
        "StatusCode" => list(any())
      }

  """
  @type outbound_connection_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      package_association_configuration() :: %{
        "KeyStoreAccessOption" => key_store_access_option()
      }

  """
  @type package_association_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      package_configuration() :: %{
        "ConfigurationRequirement" => list(any()),
        "LicenseFilepath" => String.t() | atom(),
        "LicenseRequirement" => list(any()),
        "RequiresRestartForConfigurationUpdate" => boolean()
      }

  """
  @type package_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      package_details() :: %{
        "AllowListedUserList" => list(String.t() | atom()),
        "AvailablePackageConfiguration" => package_configuration(),
        "AvailablePackageVersion" => String.t() | atom(),
        "AvailablePluginProperties" => plugin_properties(),
        "CreatedAt" => non_neg_integer(),
        "EngineVersion" => String.t() | atom(),
        "ErrorDetails" => error_details(),
        "LastUpdatedAt" => non_neg_integer(),
        "PackageDescription" => String.t() | atom(),
        "PackageEncryptionOptions" => package_encryption_options(),
        "PackageID" => String.t() | atom(),
        "PackageName" => String.t() | atom(),
        "PackageOwner" => String.t() | atom(),
        "PackageStatus" => list(any()),
        "PackageType" => list(any()),
        "PackageVendingOptions" => package_vending_options()
      }

  """
  @type package_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      package_details_for_association() :: %{
        "AssociationConfiguration" => package_association_configuration(),
        "PackageID" => String.t() | atom(),
        "PrerequisitePackageIDList" => list(String.t() | atom())
      }

  """
  @type package_details_for_association() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      package_encryption_options() :: %{
        "EncryptionEnabled" => boolean(),
        "KmsKeyIdentifier" => String.t() | atom()
      }

  """
  @type package_encryption_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      package_source() :: %{
        "S3BucketName" => String.t() | atom(),
        "S3Key" => String.t() | atom()
      }

  """
  @type package_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      package_vending_options() :: %{
        "VendingEnabled" => boolean()
      }

  """
  @type package_vending_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      package_version_history() :: %{
        "CommitMessage" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "PackageConfiguration" => package_configuration(),
        "PackageVersion" => String.t() | atom(),
        "PluginProperties" => plugin_properties()
      }

  """
  @type package_version_history() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      plugin_properties() :: %{
        "ClassName" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "UncompressedSizeInBytes" => float(),
        "Version" => String.t() | atom()
      }

  """
  @type plugin_properties() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prometheus_direct_query_data_source() :: %{
        "RoleArn" => String.t() | atom(),
        "WorkspaceArn" => String.t() | atom()
      }

  """
  @type prometheus_direct_query_data_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      purchase_reserved_instance_offering_request() :: %{
        optional("InstanceCount") => integer(),
        required("ReservationName") => String.t() | atom(),
        required("ReservedInstanceOfferingId") => String.t() | atom()
      }

  """
  @type purchase_reserved_instance_offering_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      purchase_reserved_instance_offering_response() :: %{
        "ReservationName" => String.t() | atom(),
        "ReservedInstanceId" => String.t() | atom()
      }

  """
  @type purchase_reserved_instance_offering_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_default_application_setting_request() :: %{
        required("applicationArn") => String.t() | atom(),
        required("setAsDefault") => boolean()
      }

  """
  @type put_default_application_setting_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_default_application_setting_response() :: %{
        "applicationArn" => String.t() | atom()
      }

  """
  @type put_default_application_setting_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      recurring_charge() :: %{
        "RecurringChargeAmount" => float(),
        "RecurringChargeFrequency" => String.t() | atom()
      }

  """
  @type recurring_charge() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      register_capability_request() :: %{
        required("capabilityConfig") => list(),
        required("capabilityName") => String.t() | atom()
      }

  """
  @type register_capability_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      register_capability_response() :: %{
        "applicationId" => String.t() | atom(),
        "capabilityConfig" => list(),
        "capabilityName" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type register_capability_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      reject_inbound_connection_request() :: %{}

  """
  @type reject_inbound_connection_request() :: %{}

  @typedoc """

  ## Example:

      reject_inbound_connection_response() :: %{
        "Connection" => inbound_connection()
      }

  """
  @type reject_inbound_connection_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      remove_replication_peer_request() :: %{
        required("PeerDomainArn") => String.t() | atom()
      }

  """
  @type remove_replication_peer_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      remove_replication_peer_response() :: %{
        "DomainArn" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type remove_replication_peer_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      remove_tags_request() :: %{
        required("ARN") => String.t() | atom(),
        required("TagKeys") => list(String.t() | atom())
      }

  """
  @type remove_tags_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      replication_peer() :: %{
        "PeerDomainArn" => String.t() | atom(),
        "PeerRole" => list(any()),
        "Status" => list(any()),
        "StatusMessage" => String.t() | atom()
      }

  """
  @type replication_peer() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      reserved_instance() :: %{
        "BillingSubscriptionId" => float(),
        "CurrencyCode" => String.t() | atom(),
        "Duration" => integer(),
        "FixedPrice" => float(),
        "InstanceCount" => integer(),
        "InstanceType" => list(any()),
        "PaymentOption" => list(any()),
        "RecurringCharges" => list(recurring_charge()),
        "ReservationName" => String.t() | atom(),
        "ReservedInstanceId" => String.t() | atom(),
        "ReservedInstanceOfferingId" => String.t() | atom(),
        "StartTime" => non_neg_integer(),
        "State" => String.t() | atom(),
        "UsagePrice" => float()
      }

  """
  @type reserved_instance() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      reserved_instance_offering() :: %{
        "CurrencyCode" => String.t() | atom(),
        "Duration" => integer(),
        "FixedPrice" => float(),
        "InstanceType" => list(any()),
        "PaymentOption" => list(any()),
        "RecurringCharges" => list(recurring_charge()),
        "ReservedInstanceOfferingId" => String.t() | atom(),
        "UsagePrice" => float()
      }

  """
  @type reserved_instance_offering() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_already_exists_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type resource_already_exists_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      revoke_vpc_endpoint_access_request() :: %{
        optional("Account") => String.t() | atom(),
        optional("Service") => list(any()),
        optional("ServiceOptions") => service_options()
      }

  """
  @type revoke_vpc_endpoint_access_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      revoke_vpc_endpoint_access_response() :: %{}

  """
  @type revoke_vpc_endpoint_access_response() :: %{}

  @typedoc """

  ## Example:

      rollback_service_software_options() :: %{
        "CurrentVersion" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "NewVersion" => String.t() | atom(),
        "RollbackAvailable" => boolean()
      }

  """
  @type rollback_service_software_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rollback_service_software_update_request() :: %{
        required("DomainName") => String.t() | atom()
      }

  """
  @type rollback_service_software_update_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rollback_service_software_update_response() :: %{
        "RollbackServiceSoftwareOptions" => rollback_service_software_options()
      }

  """
  @type rollback_service_software_update_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_glue_data_catalog() :: %{
        "RoleArn" => String.t() | atom()
      }

  """
  @type s3_glue_data_catalog() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_tables_encryption_configuration() :: %{
        "Enabled" => boolean(),
        "KmsKeyArn" => String.t() | atom()
      }

  """
  @type s3_tables_encryption_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_vectors_engine() :: %{
        "Enabled" => boolean()
      }

  """
  @type s3_vectors_engine() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      saml_idp() :: %{
        "EntityId" => String.t() | atom(),
        "MetadataContent" => String.t() | atom()
      }

  """
  @type saml_idp() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      saml_options_input() :: %{
        "Enabled" => boolean(),
        "Idp" => saml_idp(),
        "MasterBackendRole" => String.t() | atom(),
        "MasterUserName" => String.t() | atom(),
        "RolesKey" => String.t() | atom(),
        "SessionTimeoutMinutes" => integer(),
        "SubjectKey" => String.t() | atom()
      }

  """
  @type saml_options_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      saml_options_output() :: %{
        "Enabled" => boolean(),
        "Idp" => saml_idp(),
        "RolesKey" => String.t() | atom(),
        "SessionTimeoutMinutes" => integer(),
        "SubjectKey" => String.t() | atom()
      }

  """
  @type saml_options_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      saved_object_identifier() :: %{
        "id" => String.t() | atom(),
        "type" => String.t() | atom()
      }

  """
  @type saved_object_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      scheduled_action() :: %{
        "Cancellable" => boolean(),
        "Description" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "Mandatory" => boolean(),
        "ScheduledBy" => list(any()),
        "ScheduledTime" => float(),
        "Severity" => list(any()),
        "Status" => list(any()),
        "Type" => list(any())
      }

  """
  @type scheduled_action() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      scheduled_auto_tune_details() :: %{
        "Action" => String.t() | atom(),
        "ActionType" => list(any()),
        "Date" => non_neg_integer(),
        "Severity" => list(any())
      }

  """
  @type scheduled_auto_tune_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      security_lake_direct_query_data_source() :: %{
        "RoleArn" => String.t() | atom()
      }

  """
  @type security_lake_direct_query_data_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      serverless_vector_acceleration() :: %{
        "Enabled" => boolean()
      }

  """
  @type serverless_vector_acceleration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_managed_s3_tables_catalog() :: %{
        "EncryptionConfiguration" => s3_tables_encryption_configuration()
      }

  """
  @type service_managed_s3_tables_catalog() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_options() :: %{
        "SupportedRegions" => list(String.t() | atom())
      }

  """
  @type service_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_software_options() :: %{
        "AutomatedUpdateDate" => non_neg_integer(),
        "Cancellable" => boolean(),
        "CurrentVersion" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "NewVersion" => String.t() | atom(),
        "OptionalDeployment" => boolean(),
        "UpdateAvailable" => boolean(),
        "UpdateStatus" => list(any())
      }

  """
  @type service_software_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      slot_not_available_exception() :: %{
        "SlotSuggestions" => list(float()),
        "message" => String.t() | atom()
      }

  """
  @type slot_not_available_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      snapshot_options() :: %{
        "AutomatedSnapshotStartHour" => integer()
      }

  """
  @type snapshot_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      snapshot_options_status() :: %{
        "Options" => snapshot_options(),
        "Status" => option_status()
      }

  """
  @type snapshot_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      software_update_options() :: %{
        "AutoSoftwareUpdateEnabled" => boolean(),
        "UseLatestServiceSoftwareForBlueGreen" => boolean()
      }

  """
  @type software_update_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      software_update_options_status() :: %{
        "Options" => software_update_options(),
        "Status" => option_status()
      }

  """
  @type software_update_options_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_domain_maintenance_request() :: %{
        optional("NodeId") => String.t() | atom(),
        required("Action") => list(any())
      }

  """
  @type start_domain_maintenance_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_domain_maintenance_response() :: %{
        "MaintenanceId" => String.t() | atom()
      }

  """
  @type start_domain_maintenance_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_migration_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("applicationId") => String.t() | atom(),
        required("migrationOptions") => migration_options()
      }

  """
  @type start_migration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_migration_response() :: %{
        "migrationId" => String.t() | atom(),
        "status" => String.t() | atom()
      }

  """
  @type start_migration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_service_software_update_request() :: %{
        optional("DesiredStartTime") => float(),
        optional("ScheduleAt") => list(any()),
        required("DomainName") => String.t() | atom()
      }

  """
  @type start_service_software_update_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_service_software_update_response() :: %{
        "ServiceSoftwareOptions" => service_software_options()
      }

  """
  @type start_service_software_update_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_type() :: %{
        "StorageSubTypeName" => String.t() | atom(),
        "StorageTypeLimits" => list(storage_type_limit()),
        "StorageTypeName" => String.t() | atom()
      }

  """
  @type storage_type() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_type_limit() :: %{
        "LimitName" => String.t() | atom(),
        "LimitValues" => list(String.t() | atom())
      }

  """
  @type storage_type_limit() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      switchover_replication_request() :: %{
        required("PeerDomainArn") => String.t() | atom()
      }

  """
  @type switchover_replication_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      switchover_replication_response() :: %{
        "DomainArn" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type switchover_replication_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag() :: %{
        "Key" => String.t() | atom(),
        "Value" => String.t() | atom()
      }

  """
  @type tag() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      throttling_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      traffic_percents() :: %{
        "CloneReadTrafficPercent" => integer(),
        "PrimaryReadTrafficPercent" => integer()
      }

  """
  @type traffic_percents() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      traffic_split_options() :: %{
        "Current" => traffic_percents(),
        "Status" => list(any()),
        "Target" => traffic_percents()
      }

  """
  @type traffic_split_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      traffic_split_request_options() :: %{
        "CloneReadTrafficPercent" => integer(),
        "Strategy" => list(any())
      }

  """
  @type traffic_split_request_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_application_request() :: %{
        optional("appConfigs") => list(app_config()),
        optional("dataSources") => list(data_source()),
        optional("iamIdentityCenterOptions") => iam_identity_center_options_input()
      }

  """
  @type update_application_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_application_response() :: %{
        "appConfigs" => list(app_config()),
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "dataSources" => list(data_source()),
        "iamIdentityCenterOptions" => iam_identity_center_options(),
        "id" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom()
      }

  """
  @type update_application_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_clone_request() :: %{
        optional("CutoverOptions") => cutover_request_options(),
        optional("RetentionOptions") => list(),
        optional("TrafficSplitOptions") => traffic_split_request_options()
      }

  """
  @type update_clone_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_clone_response() :: %{
        "ChangeId" => String.t() | atom(),
        "CutoverOptions" => cutover_options(),
        "DomainName" => String.t() | atom(),
        "RetentionOptions" => list(),
        "TrafficSplitOptions" => traffic_split_options()
      }

  """
  @type update_clone_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_data_source_request() :: %{
        optional("Description") => String.t() | atom(),
        optional("Status") => list(any()),
        required("DataSourceType") => list()
      }

  """
  @type update_data_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_data_source_response() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type update_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_direct_query_data_source_request() :: %{
        optional("DataSourceAccessPolicy") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("OpenSearchArns") => list(String.t() | atom()),
        required("DataSourceType") => list()
      }

  """
  @type update_direct_query_data_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_direct_query_data_source_response() :: %{
        "DataSourceArn" => String.t() | atom()
      }

  """
  @type update_direct_query_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_domain_config_request() :: %{
        optional("AIMLOptions") => a_i_ml_options_input(),
        optional("AcceptedWarnings") => list(String.t() | atom()),
        optional("AccessPolicies") => String.t() | atom(),
        optional("AdvancedOptions") => map(),
        optional("AdvancedSecurityOptions") => advanced_security_options_input(),
        optional("AutoTuneOptions") => auto_tune_options(),
        optional("AutomatedSnapshotPauseOptions") => automated_snapshot_pause_request_options(),
        optional("CatalogOptions") => catalog_options(),
        optional("ClusterConfig") => cluster_config(),
        optional("CognitoOptions") => cognito_options(),
        optional("DeploymentStrategyOptions") => deployment_strategy_options(),
        optional("DomainEndpointOptions") => domain_endpoint_options(),
        optional("DryRun") => boolean(),
        optional("DryRunMode") => list(any()),
        optional("EBSOptions") => ebs_options(),
        optional("EncryptionAtRestOptions") => encryption_at_rest_options(),
        optional("EngineMode") => list(any()),
        optional("IPAddressType") => list(any()),
        optional("IdentityCenterOptions") => identity_center_options_input(),
        optional("LogPublishingOptions") => map(),
        optional("NodeToNodeEncryptionOptions") => node_to_node_encryption_options(),
        optional("OffPeakWindowOptions") => off_peak_window_options(),
        optional("SnapshotOptions") => snapshot_options(),
        optional("SoftwareUpdateOptions") => software_update_options(),
        optional("UseCase") => list(any()),
        optional("VPCOptions") => vpc_options()
      }

  """
  @type update_domain_config_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_domain_config_response() :: %{
        "DomainConfig" => domain_config(),
        "DryRunProgressStatus" => dry_run_progress_status(),
        "DryRunResults" => dry_run_results()
      }

  """
  @type update_domain_config_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_index_request() :: %{
        required("IndexSchema") => any()
      }

  """
  @type update_index_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_index_response() :: %{
        "Status" => list(any())
      }

  """
  @type update_index_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_package_request() :: %{
        optional("CommitMessage") => String.t() | atom(),
        optional("PackageConfiguration") => package_configuration(),
        optional("PackageDescription") => String.t() | atom(),
        optional("PackageEncryptionOptions") => package_encryption_options(),
        required("PackageID") => String.t() | atom(),
        required("PackageSource") => package_source()
      }

  """
  @type update_package_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_package_response() :: %{
        "PackageDetails" => package_details()
      }

  """
  @type update_package_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_package_scope_request() :: %{
        required("Operation") => list(any()),
        required("PackageID") => String.t() | atom(),
        required("PackageUserList") => list(String.t() | atom())
      }

  """
  @type update_package_scope_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_package_scope_response() :: %{
        "Operation" => list(any()),
        "PackageID" => String.t() | atom(),
        "PackageUserList" => list(String.t() | atom())
      }

  """
  @type update_package_scope_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_scheduled_action_request() :: %{
        optional("DesiredStartTime") => float(),
        required("ActionID") => String.t() | atom(),
        required("ActionType") => list(any()),
        required("ScheduleAt") => list(any())
      }

  """
  @type update_scheduled_action_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_scheduled_action_response() :: %{
        "ScheduledAction" => scheduled_action()
      }

  """
  @type update_scheduled_action_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_vpc_endpoint_request() :: %{
        required("VpcEndpointId") => String.t() | atom(),
        required("VpcOptions") => vpc_options()
      }

  """
  @type update_vpc_endpoint_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_vpc_endpoint_response() :: %{
        "VpcEndpoint" => vpc_endpoint()
      }

  """
  @type update_vpc_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      upgrade_domain_request() :: %{
        optional("AdvancedOptions") => map(),
        optional("DeploymentStrategyOptions") => deployment_strategy_override_options(),
        optional("PerformCheckOnly") => boolean(),
        required("DomainName") => String.t() | atom(),
        required("TargetVersion") => String.t() | atom()
      }

  """
  @type upgrade_domain_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      upgrade_domain_response() :: %{
        "AdvancedOptions" => map(),
        "ChangeProgressDetails" => change_progress_details(),
        "DeploymentStrategyOptions" => deployment_strategy_override_options(),
        "DomainName" => String.t() | atom(),
        "PerformCheckOnly" => boolean(),
        "TargetVersion" => String.t() | atom(),
        "UpgradeId" => String.t() | atom()
      }

  """
  @type upgrade_domain_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      upgrade_history() :: %{
        "StartTimestamp" => non_neg_integer(),
        "StepsList" => list(upgrade_step_item()),
        "UpgradeName" => String.t() | atom(),
        "UpgradeStatus" => list(any())
      }

  """
  @type upgrade_history() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      upgrade_step_item() :: %{
        "Issues" => list(String.t() | atom()),
        "ProgressPercent" => float(),
        "UpgradeStep" => list(any()),
        "UpgradeStepStatus" => list(any())
      }

  """
  @type upgrade_step_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      use_case_status() :: %{
        "Options" => list(any()),
        "Status" => option_status()
      }

  """
  @type use_case_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_failure() :: %{
        "Code" => String.t() | atom(),
        "Message" => String.t() | atom(),
        "Severity" => list(any())
      }

  """
  @type validation_failure() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      version_status() :: %{
        "Options" => String.t() | atom(),
        "Status" => option_status()
      }

  """
  @type version_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vpc_derived_info() :: %{
        "AvailabilityZones" => list(String.t() | atom()),
        "EgressEnabled" => boolean(),
        "SecurityGroupIds" => list(String.t() | atom()),
        "SubnetIds" => list(String.t() | atom()),
        "VPCId" => String.t() | atom()
      }

  """
  @type vpc_derived_info() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vpc_derived_info_status() :: %{
        "Options" => vpc_derived_info(),
        "Status" => option_status()
      }

  """
  @type vpc_derived_info_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vpc_endpoint() :: %{
        "DomainArn" => String.t() | atom(),
        "Endpoint" => String.t() | atom(),
        "Status" => list(any()),
        "VpcEndpointId" => String.t() | atom(),
        "VpcEndpointOwner" => String.t() | atom(),
        "VpcOptions" => vpc_derived_info()
      }

  """
  @type vpc_endpoint() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vpc_endpoint_error() :: %{
        "ErrorCode" => list(any()),
        "ErrorMessage" => String.t() | atom(),
        "VpcEndpointId" => String.t() | atom()
      }

  """
  @type vpc_endpoint_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vpc_endpoint_summary() :: %{
        "DomainArn" => String.t() | atom(),
        "Status" => list(any()),
        "VpcEndpointId" => String.t() | atom(),
        "VpcEndpointOwner" => String.t() | atom()
      }

  """
  @type vpc_endpoint_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vpc_options() :: %{
        "EgressEnabled" => boolean(),
        "SecurityGroupIds" => list(String.t() | atom()),
        "SubnetIds" => list(String.t() | atom())
      }

  """
  @type vpc_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      window_start_time() :: %{
        "Hours" => float(),
        "Minutes" => float()
      }

  """
  @type window_start_time() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      workspace_configuration_input() :: %{
        "name" => String.t() | atom(),
        "workspaceType" => String.t() | atom()
      }

  """
  @type workspace_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      zone_awareness_config() :: %{
        "AvailabilityZoneCount" => integer()
      }

  """
  @type zone_awareness_config() :: %{(String.t() | atom()) => any()}

  @type accept_inbound_connection_errors() ::
          resource_not_found_exception()
          | limit_exceeded_exception()
          | disabled_operation_exception()

  @type add_data_source_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | disabled_operation_exception()
          | dependency_failure_exception()
          | base_exception()

  @type add_direct_query_data_source_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type add_replication_peer_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | resource_already_exists_exception()
          | internal_exception()
          | disabled_operation_exception()

  @type add_tags_errors() ::
          validation_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | base_exception()

  @type associate_package_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | conflict_exception()
          | base_exception()
          | access_denied_exception()

  @type associate_packages_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | base_exception()

  @type attach_data_source_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | access_denied_exception()

  @type authorize_vpc_endpoint_access_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type cancel_domain_config_change_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type cancel_ingestion_job_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | access_denied_exception()

  @type cancel_service_software_update_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()

  @type compare_domain_configuration_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()

  @type create_application_errors() ::
          validation_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | base_exception()
          | access_denied_exception()

  @type create_domain_errors() ::
          validation_exception()
          | resource_already_exists_exception()
          | limit_exceeded_exception()
          | invalid_type_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type create_index_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | resource_already_exists_exception()
          | internal_exception()
          | disabled_operation_exception()
          | dependency_failure_exception()
          | access_denied_exception()

  @type create_ingestion_job_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | disabled_operation_exception()
          | dependency_failure_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_ingestion_stream_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | disabled_operation_exception()
          | dependency_failure_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_outbound_connection_errors() ::
          resource_already_exists_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | disabled_operation_exception()

  @type create_package_errors() ::
          validation_exception()
          | resource_already_exists_exception()
          | limit_exceeded_exception()
          | invalid_type_exception()
          | internal_exception()
          | base_exception()
          | access_denied_exception()

  @type create_vpc_endpoint_errors() ::
          validation_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | base_exception()

  @type delete_application_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | base_exception()
          | access_denied_exception()

  @type delete_data_source_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | dependency_failure_exception()
          | base_exception()

  @type delete_direct_query_data_source_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type delete_domain_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()

  @type delete_inbound_connection_errors() ::
          resource_not_found_exception() | disabled_operation_exception()

  @type delete_index_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | dependency_failure_exception()
          | access_denied_exception()

  @type delete_ingestion_stream_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_outbound_connection_errors() ::
          resource_not_found_exception() | disabled_operation_exception()

  @type delete_package_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | conflict_exception()
          | base_exception()
          | access_denied_exception()

  @type delete_vpc_endpoint_errors() ::
          resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type deregister_capability_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | access_denied_exception()

  @type describe_data_source_attachment_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | access_denied_exception()

  @type describe_domain_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()

  @type describe_domain_auto_tunes_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()

  @type describe_domain_change_progress_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()

  @type describe_domain_config_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()

  @type describe_domain_health_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type describe_domain_nodes_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | dependency_failure_exception()
          | base_exception()

  @type describe_domain_replication_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()

  @type describe_domains_errors() ::
          validation_exception() | internal_exception() | base_exception()

  @type describe_dry_run_progress_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type describe_inbound_connections_errors() ::
          invalid_pagination_token_exception() | disabled_operation_exception()

  @type describe_insight_details_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type describe_instance_type_limits_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | invalid_type_exception()
          | internal_exception()
          | base_exception()

  @type describe_outbound_connections_errors() ::
          invalid_pagination_token_exception() | disabled_operation_exception()

  @type describe_packages_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()
          | access_denied_exception()

  @type describe_reserved_instance_offerings_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()

  @type describe_reserved_instances_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()

  @type describe_vpc_endpoints_errors() ::
          validation_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type detach_data_source_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | access_denied_exception()

  @type dissociate_package_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | conflict_exception()
          | base_exception()
          | access_denied_exception()

  @type dissociate_packages_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | base_exception()

  @type failover_replication_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()

  @type get_application_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()
          | access_denied_exception()

  @type get_capability_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | access_denied_exception()

  @type get_compatible_versions_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type get_data_source_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | dependency_failure_exception()
          | base_exception()

  @type get_default_application_setting_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | access_denied_exception()

  @type get_direct_query_data_source_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type get_domain_maintenance_status_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type get_index_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | dependency_failure_exception()
          | access_denied_exception()

  @type get_ingestion_job_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | access_denied_exception()

  @type get_ingestion_stream_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | access_denied_exception()

  @type get_migration_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | access_denied_exception()

  @type get_package_version_history_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()
          | access_denied_exception()

  @type get_upgrade_history_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type get_upgrade_status_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type insight_feedback_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type list_applications_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()
          | access_denied_exception()

  @type list_data_source_attachments_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | access_denied_exception()

  @type list_data_sources_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | dependency_failure_exception()
          | base_exception()

  @type list_direct_query_data_sources_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type list_domain_maintenances_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type list_domain_names_errors() :: validation_exception() | base_exception()

  @type list_domains_for_package_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()
          | access_denied_exception()

  @type list_ingestion_jobs_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | access_denied_exception()

  @type list_ingestion_streams_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | access_denied_exception()

  @type list_insights_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type list_instance_type_details_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()

  @type list_migrations_errors() ::
          validation_exception()
          | internal_exception()
          | disabled_operation_exception()
          | access_denied_exception()

  @type list_packages_for_domain_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()
          | access_denied_exception()

  @type list_scheduled_actions_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | invalid_pagination_token_exception()
          | internal_exception()
          | base_exception()

  @type list_tags_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()

  @type list_versions_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()

  @type list_vpc_endpoint_access_errors() ::
          resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type list_vpc_endpoints_errors() ::
          internal_exception() | disabled_operation_exception() | base_exception()

  @type list_vpc_endpoints_for_domain_errors() ::
          resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type purchase_reserved_instance_offering_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | resource_already_exists_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | disabled_operation_exception()

  @type put_default_application_setting_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | access_denied_exception()

  @type register_capability_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | access_denied_exception()

  @type reject_inbound_connection_errors() ::
          resource_not_found_exception() | disabled_operation_exception()

  @type remove_replication_peer_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()

  @type remove_tags_errors() :: validation_exception() | internal_exception() | base_exception()

  @type revoke_vpc_endpoint_access_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type rollback_service_software_update_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type start_domain_maintenance_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type start_migration_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_service_software_update_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | base_exception()

  @type switchover_replication_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()

  @type update_application_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | base_exception()
          | access_denied_exception()

  @type update_clone_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type update_data_source_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | dependency_failure_exception()
          | base_exception()

  @type update_direct_query_data_source_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type update_domain_config_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | invalid_type_exception()
          | internal_exception()
          | base_exception()

  @type update_index_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | dependency_failure_exception()
          | access_denied_exception()

  @type update_package_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | base_exception()
          | access_denied_exception()

  @type update_package_scope_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  @type update_scheduled_action_errors() ::
          validation_exception()
          | slot_not_available_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | internal_exception()
          | conflict_exception()
          | base_exception()

  @type update_vpc_endpoint_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_exception()
          | disabled_operation_exception()
          | conflict_exception()
          | base_exception()

  @type upgrade_domain_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | resource_already_exists_exception()
          | internal_exception()
          | disabled_operation_exception()
          | base_exception()

  def metadata do
    %{
      api_version: "2021-01-01",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "es",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "OpenSearch",
      signature_version: "v4",
      signing_name: "es",
      target_prefix: nil
    }
  end

  @doc """
  Allows the destination Amazon OpenSearch Service domain owner to accept an
  inbound
  cross-cluster search connection request.

  For more information, see [Cross-cluster search for Amazon OpenSearch Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
  """
  @spec accept_inbound_connection(
          map(),
          String.t() | atom(),
          accept_inbound_connection_request(),
          list()
        ) ::
          {:ok, accept_inbound_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, accept_inbound_connection_errors()}
  def accept_inbound_connection(%Client{} = client, connection_id, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/cc/inboundConnection/#{AWS.Util.encode_uri(connection_id)}/accept"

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
  Creates a new direct-query data source to the specified domain.

  For more information,
  see [Creating Amazon OpenSearch Service data source integrations with Amazon S3](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/direct-query-s3-creating.html).
  """
  @spec add_data_source(map(), String.t() | atom(), add_data_source_request(), list()) ::
          {:ok, add_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, add_data_source_errors()}
  def add_data_source(%Client{} = client, domain_name, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/dataSource"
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
  Adds a new data source in Amazon OpenSearch Service so that you can perform
  direct
  queries on external data.
  """
  @spec add_direct_query_data_source(map(), add_direct_query_data_source_request(), list()) ::
          {:ok, add_direct_query_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, add_direct_query_data_source_errors()}
  def add_direct_query_data_source(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/directQueryDataSource"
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
  Starts replicating a domain to a peer domain in another AWS Region.

  A domain can have one
  peer. The domain you call becomes the primary and the peer becomes the
  secondary, which
  receives a copy of the primary's indexes and serves read requests.

  Replication is established asynchronously. Use the `DescribeDomainReplication`
  operation to check whether the
  relationship has reached the `ACTIVE` state.
  """
  @spec add_replication_peer(map(), String.t() | atom(), add_replication_peer_request(), list()) ::
          {:ok, add_replication_peer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, add_replication_peer_errors()}
  def add_replication_peer(%Client{} = client, domain_name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/replication/addPeer"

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
  Attaches tags to an existing Amazon OpenSearch Service domain, data source, or
  application.

  Tags are a set of case-sensitive key-value pairs. A domain, data source, or
  application can have up to 10 tags. For more information, see [Tagging Amazon OpenSearch Service
  resources](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-awsresourcetagging.html).
  """
  @spec add_tags(map(), add_tags_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, add_tags_errors()}
  def add_tags(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/tags"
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
  Associates a package with an Amazon OpenSearch Service domain.

  For more information,
  see [Custom packages for Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
  """
  @spec associate_package(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          associate_package_request(),
          list()
        ) ::
          {:ok, associate_package_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_package_errors()}
  def associate_package(%Client{} = client, domain_name, package_id, input, options \\ []) do
    url_path =
      "/2021-01-01/packages/associate/#{AWS.Util.encode_uri(package_id)}/#{AWS.Util.encode_uri(domain_name)}"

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
  Operation in the Amazon OpenSearch Service API for associating multiple packages
  with
  a domain simultaneously.
  """
  @spec associate_packages(map(), associate_packages_request(), list()) ::
          {:ok, associate_packages_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_packages_errors()}
  def associate_packages(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/packages/associateMultiple"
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
  Attaches a data source to an OpenSearch application.

  The data source must be an Amazon OpenSearch Service domain. If both the
  application and the data source are active, the attachment completes immediately
  with a status of `ATTACHED`. Otherwise, the operation returns `PENDING` and
  completes the attachment automatically once both become active. If the
  attachment cannot be completed, its status becomes `FAILED`. This operation is
  idempotent: If the data source is already attached or pending, the operation
  returns the existing attachment.
  """
  @spec attach_data_source(map(), String.t() | atom(), attach_data_source_request(), list()) ::
          {:ok, attach_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, attach_data_source_errors()}
  def attach_data_source(%Client{} = client, id, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/application/#{AWS.Util.encode_uri(id)}/attachDataSource"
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
  Provides access to an Amazon OpenSearch Service domain through the use of an
  interface
  VPC endpoint.
  """
  @spec authorize_vpc_endpoint_access(
          map(),
          String.t() | atom(),
          authorize_vpc_endpoint_access_request(),
          list()
        ) ::
          {:ok, authorize_vpc_endpoint_access_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, authorize_vpc_endpoint_access_errors()}
  def authorize_vpc_endpoint_access(%Client{} = client, domain_name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/authorizeVpcEndpointAccess"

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
  Cancels a pending configuration change on an Amazon OpenSearch Service domain.
  """
  @spec cancel_domain_config_change(
          map(),
          String.t() | atom(),
          cancel_domain_config_change_request(),
          list()
        ) ::
          {:ok, cancel_domain_config_change_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_domain_config_change_errors()}
  def cancel_domain_config_change(%Client{} = client, domain_name, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/config/cancel"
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
  Cancels an in-progress ingestion job.

  Documents that were already indexed before the
  cancellation remain in the index.
  """
  @spec cancel_ingestion_job(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          cancel_ingestion_job_request(),
          list()
        ) ::
          {:ok, cancel_ingestion_job_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_ingestion_job_errors()}
  def cancel_ingestion_job(
        %Client{} = client,
        domain_name,
        ingestion_job_id,
        input,
        options \\ []
      ) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/ingestionJob/#{AWS.Util.encode_uri(ingestion_job_id)}/cancel"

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
  Cancels a scheduled service software update for an Amazon OpenSearch Service
  domain.

  You can only perform this operation before the `AutomatedUpdateDate` and when
  the domain's `UpdateStatus` is `PENDING_UPDATE`. For more
  information, see [Service software updates in Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html).
  """
  @spec cancel_service_software_update(map(), cancel_service_software_update_request(), list()) ::
          {:ok, cancel_service_software_update_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_service_software_update_errors()}
  def cancel_service_software_update(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/serviceSoftwareUpdate/cancel"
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
  Compares the metadata of two domains and reports where they differ.

  Use this operation to
  check that a secondary domain is configured consistently with its primary before
  you rely on
  it, because replication copies index data but does not copy domain metadata such
  as index
  templates, ingest pipelines, or security roles.

  You choose which categories to compare. The response reports, for each category,
  how many
  items match, how many exist on only one domain, and which fields diverge.
  """
  @spec compare_domain_configuration(map(), compare_domain_configuration_request(), list()) ::
          {:ok, compare_domain_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, compare_domain_configuration_errors()}
  def compare_domain_configuration(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/compareDomainConfiguration"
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
  Creates an OpenSearch UI application.

  For more information, see [Using the OpenSearch user interface in Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/application.html).
  """
  @spec create_application(map(), create_application_request(), list()) ::
          {:ok, create_application_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_application_errors()}
  def create_application(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/application"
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
  Creates an Amazon OpenSearch Service domain.

  For more information, see [Creating and managing Amazon OpenSearch Service
  domains](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html).
  """
  @spec create_domain(map(), create_domain_request(), list()) ::
          {:ok, create_domain_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_domain_errors()}
  def create_domain(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain"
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
  Creates an OpenSearch index with optional automatic semantic enrichment for
  specified text fields.

  Automatic semantic enrichment enables semantic search capabilities without
  requiring machine learning expertise, improving search relevance by up to 20% by
  understanding search intent and contextual meaning beyond keyword matching. The
  semantic enrichment process has zero impact on search latency as sparse
  encodings are stored directly within the index during indexing. For more
  information, see [Automatic semantic enrichment](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/opensearch-semantic-enrichment.html).
  """
  @spec create_index(map(), String.t() | atom(), create_index_request(), list()) ::
          {:ok, create_index_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_index_errors()}
  def create_index(%Client{} = client, domain_name, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/index"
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
  Creates an ingestion job that performs a one-time bulk ingestion of data from an
  Amazon S3 bucket into an index in an OpenSearch Service domain.

  An ingestion job scans
  the source bucket, indexes the documents it finds, and then completes. To
  continuously
  ingest new data as it arrives, use `CreateIngestionStream` instead.
  """
  @spec create_ingestion_job(map(), String.t() | atom(), create_ingestion_job_request(), list()) ::
          {:ok, create_ingestion_job_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_ingestion_job_errors()}
  def create_ingestion_job(%Client{} = client, domain_name, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/ingestionJob"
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
  Creates an ingestion stream that continuously ingests data from Amazon S3
  buckets
  into an index in an OpenSearch Service domain.

  An ingestion stream processes Amazon S3
  event notifications delivered to an Amazon SQS queue and ingests new objects as
  they
  arrive. The stream continues to ingest data until you delete it. To perform a
  one-time
  bulk ingestion instead, use `CreateIngestionJob`.
  """
  @spec create_ingestion_stream(
          map(),
          String.t() | atom(),
          create_ingestion_stream_request(),
          list()
        ) ::
          {:ok, create_ingestion_stream_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_ingestion_stream_errors()}
  def create_ingestion_stream(%Client{} = client, domain_name, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/ingestionStream"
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
  Creates a new cross-cluster search connection from a source Amazon OpenSearch
  Service domain
  to a destination domain.

  For more information, see [Cross-cluster search for Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
  """
  @spec create_outbound_connection(map(), create_outbound_connection_request(), list()) ::
          {:ok, create_outbound_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_outbound_connection_errors()}
  def create_outbound_connection(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/cc/outboundConnection"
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
  Creates a package for use with Amazon OpenSearch Service domains.

  For more
  information, see [Custom packages for Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
  """
  @spec create_package(map(), create_package_request(), list()) ::
          {:ok, create_package_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_package_errors()}
  def create_package(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/packages"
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
  Creates an Amazon OpenSearch Service-managed VPC endpoint.
  """
  @spec create_vpc_endpoint(map(), create_vpc_endpoint_request(), list()) ::
          {:ok, create_vpc_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_vpc_endpoint_errors()}
  def create_vpc_endpoint(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/vpcEndpoints"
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
  Deletes a specified OpenSearch application.
  """
  @spec delete_application(map(), String.t() | atom(), delete_application_request(), list()) ::
          {:ok, delete_application_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_application_errors()}
  def delete_application(%Client{} = client, id, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/application/#{AWS.Util.encode_uri(id)}"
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
  Deletes a direct-query data source.

  For more information, see [Deleting an Amazon OpenSearch Service data source with Amazon
  S3](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/direct-query-s3-delete.html).
  """
  @spec delete_data_source(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_data_source_request(),
          list()
        ) ::
          {:ok, delete_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_data_source_errors()}
  def delete_data_source(%Client{} = client, domain_name, name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/dataSource/#{AWS.Util.encode_uri(name)}"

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
  Deletes a previously configured direct query data source from Amazon OpenSearch
  Service.
  """
  @spec delete_direct_query_data_source(
          map(),
          String.t() | atom(),
          delete_direct_query_data_source_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_direct_query_data_source_errors()}
  def delete_direct_query_data_source(%Client{} = client, data_source_name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/directQueryDataSource/#{AWS.Util.encode_uri(data_source_name)}"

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
  Deletes an Amazon OpenSearch Service domain and all of its data.

  You can't recover a
  domain after you delete it.
  """
  @spec delete_domain(map(), String.t() | atom(), delete_domain_request(), list()) ::
          {:ok, delete_domain_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_domain_errors()}
  def delete_domain(%Client{} = client, domain_name, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}"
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
  Allows the destination Amazon OpenSearch Service domain owner to delete an
  existing
  inbound cross-cluster search connection.

  For more information, see [Cross-cluster search for Amazon OpenSearch Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
  """
  @spec delete_inbound_connection(
          map(),
          String.t() | atom(),
          delete_inbound_connection_request(),
          list()
        ) ::
          {:ok, delete_inbound_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_inbound_connection_errors()}
  def delete_inbound_connection(%Client{} = client, connection_id, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/cc/inboundConnection/#{AWS.Util.encode_uri(connection_id)}"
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
  Deletes an OpenSearch index.

  This operation permanently removes the index and cannot be undone.
  """
  @spec delete_index(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_index_request(),
          list()
        ) ::
          {:ok, delete_index_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_index_errors()}
  def delete_index(%Client{} = client, domain_name, index_name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/index/#{AWS.Util.encode_uri(index_name)}"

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
  Deletes an ingestion stream.

  Documents that were already indexed by the stream remain
  in the index.
  """
  @spec delete_ingestion_stream(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_ingestion_stream_request(),
          list()
        ) ::
          {:ok, delete_ingestion_stream_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_ingestion_stream_errors()}
  def delete_ingestion_stream(
        %Client{} = client,
        domain_name,
        ingestion_stream_id,
        input,
        options \\ []
      ) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/ingestionStream/#{AWS.Util.encode_uri(ingestion_stream_id)}"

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
  Allows the source Amazon OpenSearch Service domain owner to delete an existing
  outbound cross-cluster search connection.

  For more information, see [Cross-cluster search for Amazon OpenSearch Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
  """
  @spec delete_outbound_connection(
          map(),
          String.t() | atom(),
          delete_outbound_connection_request(),
          list()
        ) ::
          {:ok, delete_outbound_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_outbound_connection_errors()}
  def delete_outbound_connection(%Client{} = client, connection_id, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/cc/outboundConnection/#{AWS.Util.encode_uri(connection_id)}"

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
  Deletes an Amazon OpenSearch Service package.

  For more information, see [Custom packages for Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
  """
  @spec delete_package(map(), String.t() | atom(), delete_package_request(), list()) ::
          {:ok, delete_package_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_package_errors()}
  def delete_package(%Client{} = client, package_id, input, options \\ []) do
    url_path = "/2021-01-01/packages/#{AWS.Util.encode_uri(package_id)}"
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
  Deletes an Amazon OpenSearch Service-managed interface VPC endpoint.
  """
  @spec delete_vpc_endpoint(map(), String.t() | atom(), delete_vpc_endpoint_request(), list()) ::
          {:ok, delete_vpc_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_vpc_endpoint_errors()}
  def delete_vpc_endpoint(%Client{} = client, vpc_endpoint_id, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/vpcEndpoints/#{AWS.Util.encode_uri(vpc_endpoint_id)}"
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
  Deregisters a capability from an OpenSearch UI application.

  This operation removes the capability and its associated configuration.
  """
  @spec deregister_capability(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          deregister_capability_request(),
          list()
        ) ::
          {:ok, deregister_capability_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, deregister_capability_errors()}
  def deregister_capability(
        %Client{} = client,
        application_id,
        capability_name,
        input,
        options \\ []
      ) do
    url_path =
      "/2021-01-01/opensearch/application/#{AWS.Util.encode_uri(application_id)}/capability/deregister/#{AWS.Util.encode_uri(capability_name)}"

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
  Returns the current status and details of a specific data source attachment for
  an OpenSearch application.

  Throws a `ResourceNotFoundException` if no attachment record exists for the
  specified application and data source combination.
  """
  @spec describe_data_source_attachment(
          map(),
          String.t() | atom(),
          describe_data_source_attachment_request(),
          list()
        ) ::
          {:ok, describe_data_source_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_data_source_attachment_errors()}
  def describe_data_source_attachment(%Client{} = client, id, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/application/#{AWS.Util.encode_uri(id)}/describeDataSourceAttachment"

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
  Describes the domain configuration for the specified Amazon OpenSearch Service
  domain,
  including the domain ID, domain service endpoint, and domain ARN.
  """
  @spec describe_domain(map(), String.t() | atom(), list()) ::
          {:ok, describe_domain_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_domain_errors()}
  def describe_domain(%Client{} = client, domain_name, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the list of optimizations that Auto-Tune has made to an Amazon
  OpenSearch
  Service domain.

  For more information, see [Auto-Tune for Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html).
  """
  @spec describe_domain_auto_tunes(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, describe_domain_auto_tunes_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_domain_auto_tunes_errors()}
  def describe_domain_auto_tunes(
        %Client{} = client,
        domain_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/autoTunes"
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
  Returns information about the current blue/green deployment happening on an
  Amazon
  OpenSearch Service domain.

  For more information, see [Making configuration changes in Amazon OpenSearch Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-configuration-changes.html).
  """
  @spec describe_domain_change_progress(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, describe_domain_change_progress_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_domain_change_progress_errors()}
  def describe_domain_change_progress(
        %Client{} = client,
        domain_name,
        change_id \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/progress"
    headers = []
    query_params = []

    query_params =
      if !is_nil(change_id) do
        [{"changeid", change_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the configuration of an Amazon OpenSearch Service domain.
  """
  @spec describe_domain_config(map(), String.t() | atom(), list()) ::
          {:ok, describe_domain_config_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_domain_config_errors()}
  def describe_domain_config(%Client{} = client, domain_name, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/config"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about domain and node health, the standby Availability Zone,
  number of nodes per Availability Zone, and shard count per node.
  """
  @spec describe_domain_health(map(), String.t() | atom(), list()) ::
          {:ok, describe_domain_health_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_domain_health_errors()}
  def describe_domain_health(%Client{} = client, domain_name, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/health"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about domain and nodes, including data nodes, master nodes,
  ultrawarm nodes, Availability Zone(s), standby nodes, node configurations, and
  node
  states.
  """
  @spec describe_domain_nodes(map(), String.t() | atom(), list()) ::
          {:ok, describe_domain_nodes_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_domain_nodes_errors()}
  def describe_domain_nodes(%Client{} = client, domain_name, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/nodes"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Describes the replication arrangement that a domain participates in, including
  the domain's
  role and the state of its relationship with each peer.

  A domain that is not replicating is returned with an empty `Peers` list and no
  `Role`. Returns `ResourceNotFoundException` if the domain does not
  exist.
  """
  @spec describe_domain_replication(map(), String.t() | atom(), list()) ::
          {:ok, describe_domain_replication_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_domain_replication_errors()}
  def describe_domain_replication(%Client{} = client, domain_name, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/replication"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns domain configuration information about the specified Amazon OpenSearch
  Service
  domains.
  """
  @spec describe_domains(map(), describe_domains_request(), list()) ::
          {:ok, describe_domains_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_domains_errors()}
  def describe_domains(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain-info"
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
  Describes the progress of a pre-update dry run analysis on an Amazon OpenSearch
  Service domain.

  For more information, see [Determining whether a change will cause a blue/green deployment](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-configuration-changes#dryrun).
  """
  @spec describe_dry_run_progress(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, describe_dry_run_progress_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_dry_run_progress_errors()}
  def describe_dry_run_progress(
        %Client{} = client,
        domain_name,
        dry_run_id \\ nil,
        load_dry_run_config \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/dryRun"
    headers = []
    query_params = []

    query_params =
      if !is_nil(dry_run_id) do
        [{"dryRunId", dry_run_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(load_dry_run_config) do
        [{"loadDryRunConfig", load_dry_run_config} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists all the inbound cross-cluster search connections for a destination
  (remote)
  Amazon OpenSearch Service domain.

  For more information, see [Cross-cluster search for Amazon OpenSearch Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
  """
  @spec describe_inbound_connections(map(), describe_inbound_connections_request(), list()) ::
          {:ok, describe_inbound_connections_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_inbound_connections_errors()}
  def describe_inbound_connections(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/cc/inboundConnection/search"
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
  Describes the details of an existing insight for an Amazon OpenSearch Service
  domain.

  Returns detailed fields associated with the specified insight, such as text
  descriptions
  and metric data.
  """
  @spec describe_insight_details(map(), describe_insight_details_request(), list()) ::
          {:ok, describe_insight_details_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_insight_details_errors()}
  def describe_insight_details(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/insight-details"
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
  Describes the instance count, storage, and master node limits for a given
  OpenSearch
  or Elasticsearch version and instance type.
  """
  @spec describe_instance_type_limits(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, describe_instance_type_limits_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_instance_type_limits_errors()}
  def describe_instance_type_limits(
        %Client{} = client,
        engine_version,
        instance_type,
        domain_name \\ nil,
        options \\ []
      ) do
    url_path =
      "/2021-01-01/opensearch/instanceTypeLimits/#{AWS.Util.encode_uri(engine_version)}/#{AWS.Util.encode_uri(instance_type)}"

    headers = []
    query_params = []

    query_params =
      if !is_nil(domain_name) do
        [{"domainName", domain_name} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists all the outbound cross-cluster connections for a local (source) Amazon
  OpenSearch Service domain.

  For more information, see [Cross-cluster search for Amazon OpenSearch Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
  """
  @spec describe_outbound_connections(map(), describe_outbound_connections_request(), list()) ::
          {:ok, describe_outbound_connections_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_outbound_connections_errors()}
  def describe_outbound_connections(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/cc/outboundConnection/search"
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
  Describes all packages available to OpenSearch Service.

  For more information, see
  [Custom packages for Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
  """
  @spec describe_packages(map(), describe_packages_request(), list()) ::
          {:ok, describe_packages_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_packages_errors()}
  def describe_packages(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/packages/describe"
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
  Describes the available Amazon OpenSearch Service Reserved Instance offerings
  for a
  given Region.

  For more information, see [Reserved Instances in Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/ri.html).
  """
  @spec describe_reserved_instance_offerings(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, describe_reserved_instance_offerings_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_reserved_instance_offerings_errors()}
  def describe_reserved_instance_offerings(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        reserved_instance_offering_id \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/opensearch/reservedInstanceOfferings"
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
      if !is_nil(reserved_instance_offering_id) do
        [{"offeringId", reserved_instance_offering_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Describes the Amazon OpenSearch Service instances that you have reserved in a
  given
  Region.

  For more information, see [Reserved Instances in Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/ri.html).
  """
  @spec describe_reserved_instances(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, describe_reserved_instances_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_reserved_instances_errors()}
  def describe_reserved_instances(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        reserved_instance_id \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/opensearch/reservedInstances"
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
      if !is_nil(reserved_instance_id) do
        [{"reservationId", reserved_instance_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Describes one or more Amazon OpenSearch Service-managed VPC endpoints.
  """
  @spec describe_vpc_endpoints(map(), describe_vpc_endpoints_request(), list()) ::
          {:ok, describe_vpc_endpoints_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_vpc_endpoints_errors()}
  def describe_vpc_endpoints(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/vpcEndpoints/describe"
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
  Removes a data source from an OpenSearch application.

  The application must be in the `ACTIVE` state. This operation removes the data
  source saved object from the application and deletes the attachment record.
  Throws a `ConflictException` if the specified data source has a `PENDING`
  attachment, and a `ResourceNotFoundException` if the data source is not
  currently attached to the application.
  """
  @spec detach_data_source(map(), String.t() | atom(), detach_data_source_request(), list()) ::
          {:ok, detach_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, detach_data_source_errors()}
  def detach_data_source(%Client{} = client, id, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/application/#{AWS.Util.encode_uri(id)}/detachDataSource"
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
  Removes a package from the specified Amazon OpenSearch Service domain.

  The package
  can't be in use with any OpenSearch index for the dissociation to succeed. The
  package
  is still available in OpenSearch Service for association later. For more
  information,
  see [Custom packages for Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
  """
  @spec dissociate_package(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          dissociate_package_request(),
          list()
        ) ::
          {:ok, dissociate_package_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, dissociate_package_errors()}
  def dissociate_package(%Client{} = client, domain_name, package_id, input, options \\ []) do
    url_path =
      "/2021-01-01/packages/dissociate/#{AWS.Util.encode_uri(package_id)}/#{AWS.Util.encode_uri(domain_name)}"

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
  Dissociates multiple packages from a domain simultaneously.
  """
  @spec dissociate_packages(map(), dissociate_packages_request(), list()) ::
          {:ok, dissociate_packages_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, dissociate_packages_errors()}
  def dissociate_packages(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/packages/dissociateMultiple"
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
  Promotes a secondary domain to primary without coordinating with the current
  primary.

  Use
  this operation when the primary is unreachable and you cannot wait for it to
  recover.

  Writes that had not yet replicated when the primary became unreachable are lost.
  You must
  set `AllowDataLoss` to acknowledge this. To promote a domain without losing
  writes,
  use the `SwitchoverReplication` operation instead.

  Call this operation in the Region of the domain you want to promote.
  """
  @spec failover_replication(map(), String.t() | atom(), failover_replication_request(), list()) ::
          {:ok, failover_replication_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, failover_replication_errors()}
  def failover_replication(%Client{} = client, domain_name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/replication/failover"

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
  Retrieves the configuration and status of an existing OpenSearch application.
  """
  @spec get_application(map(), String.t() | atom(), list()) ::
          {:ok, get_application_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_application_errors()}
  def get_application(%Client{} = client, id, options \\ []) do
    url_path = "/2021-01-01/opensearch/application/#{AWS.Util.encode_uri(id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a registered capability for an OpenSearch UI
  application, including its configuration and current status.
  """
  @spec get_capability(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_capability_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_capability_errors()}
  def get_capability(%Client{} = client, application_id, capability_name, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/application/#{AWS.Util.encode_uri(application_id)}/capability/#{AWS.Util.encode_uri(capability_name)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a map of OpenSearch or Elasticsearch versions and the versions you can
  upgrade
  them to.
  """
  @spec get_compatible_versions(map(), String.t() | atom() | nil, list()) ::
          {:ok, get_compatible_versions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_compatible_versions_errors()}
  def get_compatible_versions(%Client{} = client, domain_name \\ nil, options \\ []) do
    url_path = "/2021-01-01/opensearch/compatibleVersions"
    headers = []
    query_params = []

    query_params =
      if !is_nil(domain_name) do
        [{"domainName", domain_name} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a direct query data source.
  """
  @spec get_data_source(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_data_source_errors()}
  def get_data_source(%Client{} = client, domain_name, name, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/dataSource/#{AWS.Util.encode_uri(name)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the ARN of the current default application.

  If the default application isn't set, the operation returns a resource not found
  error.
  """
  @spec get_default_application_setting(map(), list()) ::
          {:ok, get_default_application_setting_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_default_application_setting_errors()}
  def get_default_application_setting(%Client{} = client, options \\ []) do
    url_path = "/2021-01-01/opensearch/defaultApplicationSetting"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns detailed configuration information for a specific direct query data
  source in
  Amazon OpenSearch Service.
  """
  @spec get_direct_query_data_source(map(), String.t() | atom(), list()) ::
          {:ok, get_direct_query_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_direct_query_data_source_errors()}
  def get_direct_query_data_source(%Client{} = client, data_source_name, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/directQueryDataSource/#{AWS.Util.encode_uri(data_source_name)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  The status of the maintenance action.
  """
  @spec get_domain_maintenance_status(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_domain_maintenance_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_domain_maintenance_status_errors()}
  def get_domain_maintenance_status(
        %Client{} = client,
        domain_name,
        maintenance_id,
        options \\ []
      ) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/domainMaintenance"

    headers = []
    query_params = []

    query_params =
      if !is_nil(maintenance_id) do
        [{"maintenanceId", maintenance_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about an OpenSearch index including its schema and
  semantic enrichment configuration.

  Use this operation to view the current index structure and semantic search
  settings.
  """
  @spec get_index(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_index_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_index_errors()}
  def get_index(%Client{} = client, domain_name, index_name, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/index/#{AWS.Util.encode_uri(index_name)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about an ingestion job, including its configuration, status,
  and
  processing state.
  """
  @spec get_ingestion_job(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_ingestion_job_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_ingestion_job_errors()}
  def get_ingestion_job(%Client{} = client, domain_name, ingestion_job_id, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/ingestionJob/#{AWS.Util.encode_uri(ingestion_job_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about an ingestion stream, including its configuration,
  status,
  and processing state.
  """
  @spec get_ingestion_stream(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_ingestion_stream_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_ingestion_stream_errors()}
  def get_ingestion_stream(%Client{} = client, domain_name, ingestion_stream_id, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/ingestionStream/#{AWS.Util.encode_uri(ingestion_stream_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the current status and progress of a migration job, including the
  number of exported and imported objects and error details if the migration
  failed.
  """
  @spec get_migration(map(), String.t() | atom(), list()) ::
          {:ok, get_migration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_migration_errors()}
  def get_migration(%Client{} = client, migration_id, options \\ []) do
    url_path = "/2021-01-01/opensearch/app-migrations/#{AWS.Util.encode_uri(migration_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a list of Amazon OpenSearch Service package versions, along with their
  creation
  time, commit message, and plugin properties (if the package is a zip plugin
  package).

  For more
  information, see [Custom packages for Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
  """
  @spec get_package_version_history(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_package_version_history_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_package_version_history_errors()}
  def get_package_version_history(
        %Client{} = client,
        package_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/packages/#{AWS.Util.encode_uri(package_id)}/history"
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
  Retrieves the complete history of the last 10 upgrades performed on an Amazon
  OpenSearch
  Service domain.
  """
  @spec get_upgrade_history(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_upgrade_history_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_upgrade_history_errors()}
  def get_upgrade_history(
        %Client{} = client,
        domain_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/opensearch/upgradeDomain/#{AWS.Util.encode_uri(domain_name)}/history"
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
  Returns the most recent status of the last upgrade or upgrade eligibility check
  performed on
  an Amazon OpenSearch Service domain.
  """
  @spec get_upgrade_status(map(), String.t() | atom(), list()) ::
          {:ok, get_upgrade_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_upgrade_status_errors()}
  def get_upgrade_status(%Client{} = client, domain_name, options \\ []) do
    url_path = "/2021-01-01/opensearch/upgradeDomain/#{AWS.Util.encode_uri(domain_name)}/status"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Submits feedback for an existing insight in an Amazon OpenSearch Service domain.

  Allows users to provide a thumbs up or thumbs down rating and optional text
  feedback
  for a specific insight.
  """
  @spec insight_feedback(map(), insight_feedback_request(), list()) ::
          {:ok, insight_feedback_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, insight_feedback_errors()}
  def insight_feedback(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/insight-feedback"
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
  Lists all OpenSearch applications under your account.
  """
  @spec list_applications(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_applications_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_applications_errors()}
  def list_applications(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        statuses \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/opensearch/list-applications"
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
      if !is_nil(statuses) do
        [{"statuses", statuses} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a paginated list of all data source attachments for an OpenSearch
  application, including attachments in all states (`PENDING`, `ATTACHED`, and
  `FAILED`).
  """
  @spec list_data_source_attachments(
          map(),
          String.t() | atom(),
          list_data_source_attachments_request(),
          list()
        ) ::
          {:ok, list_data_source_attachments_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_data_source_attachments_errors()}
  def list_data_source_attachments(%Client{} = client, id, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/application/#{AWS.Util.encode_uri(id)}/listDataSourceAttachments"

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
  Lists direct-query data sources for a specific domain.

  For more information, see For
  more information, see [Working with Amazon OpenSearch Service direct queries with Amazon
  S3](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/direct-query-s3.html).
  """
  @spec list_data_sources(map(), String.t() | atom(), list()) ::
          {:ok, list_data_sources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_data_sources_errors()}
  def list_data_sources(%Client{} = client, domain_name, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/dataSource"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists an inventory of all the direct query data sources that you have configured
  within Amazon OpenSearch Service.
  """
  @spec list_direct_query_data_sources(map(), String.t() | atom() | nil, list()) ::
          {:ok, list_direct_query_data_sources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_direct_query_data_sources_errors()}
  def list_direct_query_data_sources(%Client{} = client, next_token \\ nil, options \\ []) do
    url_path = "/2021-01-01/opensearch/directQueryDataSource"
    headers = []
    query_params = []

    query_params =
      if !is_nil(next_token) do
        [{"nexttoken", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  A list of maintenance actions for the domain.
  """
  @spec list_domain_maintenances(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_domain_maintenances_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_domain_maintenances_errors()}
  def list_domain_maintenances(
        %Client{} = client,
        domain_name,
        action \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        status \\ nil,
        options \\ []
      ) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/domainMaintenances"

    headers = []
    query_params = []

    query_params =
      if !is_nil(action) do
        [{"action", action} | query_params]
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
  Returns the names of all Amazon OpenSearch Service domains owned by the current
  user
  in the active Region.
  """
  @spec list_domain_names(map(), String.t() | atom() | nil, list()) ::
          {:ok, list_domain_names_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_domain_names_errors()}
  def list_domain_names(%Client{} = client, engine_type \\ nil, options \\ []) do
    url_path = "/2021-01-01/domain"
    headers = []
    query_params = []

    query_params =
      if !is_nil(engine_type) do
        [{"engineType", engine_type} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists all Amazon OpenSearch Service domains associated with a given package.

  For more
  information, see [Custom packages for Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
  """
  @spec list_domains_for_package(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_domains_for_package_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_domains_for_package_errors()}
  def list_domains_for_package(
        %Client{} = client,
        package_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/packages/#{AWS.Util.encode_uri(package_id)}/domains"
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
  Returns a list of ingestion jobs in a domain.
  """
  @spec list_ingestion_jobs(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_ingestion_jobs_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_ingestion_jobs_errors()}
  def list_ingestion_jobs(
        %Client{} = client,
        domain_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/ingestionJobs"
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
  Returns a list of ingestion streams in a domain.
  """
  @spec list_ingestion_streams(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_ingestion_streams_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_ingestion_streams_errors()}
  def list_ingestion_streams(
        %Client{} = client,
        domain_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/ingestionStreams"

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
  Lists insights for an Amazon OpenSearch Service domain or Amazon Web Services
  account.

  Returns a paginated list of insights based on the specified entity, filters,
  time range,
  and sort order.
  """
  @spec list_insights(map(), list_insights_request(), list()) ::
          {:ok, list_insights_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_insights_errors()}
  def list_insights(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/insights"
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
  Lists all instance types and available features for a given OpenSearch or
  Elasticsearch version.
  """
  @spec list_instance_type_details(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_instance_type_details_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_instance_type_details_errors()}
  def list_instance_type_details(
        %Client{} = client,
        engine_version,
        domain_name \\ nil,
        instance_type \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        retrieve_a_zs \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/opensearch/instanceTypeDetails/#{AWS.Util.encode_uri(engine_version)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(domain_name) do
        [{"domainName", domain_name} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(instance_type) do
        [{"instanceType", instance_type} | query_params]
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
      if !is_nil(retrieve_a_zs) do
        [{"retrieveAZs", retrieve_a_zs} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists migration jobs for an Amazon OpenSearch Service application.

  You can filter results by migration status. Use pagination to ensure that the
  operation returns quickly and successfully.
  """
  @spec list_migrations(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_migrations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_migrations_errors()}
  def list_migrations(
        %Client{} = client,
        application_id,
        max_results \\ nil,
        next_token \\ nil,
        status \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/opensearch/app-migrations"
    headers = []
    query_params = []

    query_params =
      if !is_nil(application_id) do
        [{"applicationId", application_id} | query_params]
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
  Lists all packages associated with an Amazon OpenSearch Service domain.

  For more
  information, see [Custom packages for Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
  """
  @spec list_packages_for_domain(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_packages_for_domain_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_packages_for_domain_errors()}
  def list_packages_for_domain(
        %Client{} = client,
        domain_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/domain/#{AWS.Util.encode_uri(domain_name)}/packages"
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
  Retrieves a list of configuration changes that are scheduled for a domain.

  These
  changes can be [service software
  updates](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html)
  or [blue/green Auto-Tune enhancements](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html#auto-tune-types).
  """
  @spec list_scheduled_actions(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_scheduled_actions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_scheduled_actions_errors()}
  def list_scheduled_actions(
        %Client{} = client,
        domain_name,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/scheduledActions"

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
  Returns all resource tags for an Amazon OpenSearch Service domain, data source,
  or
  application.

  For more information, see [Tagging Amazon OpenSearch Service resources](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-awsresourcetagging.html).
  """
  @spec list_tags(map(), String.t() | atom(), list()) ::
          {:ok, list_tags_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_errors()}
  def list_tags(%Client{} = client, arn, options \\ []) do
    url_path = "/2021-01-01/tags"
    headers = []
    query_params = []

    query_params =
      if !is_nil(arn) do
        [{"arn", arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists all versions of OpenSearch and Elasticsearch that Amazon OpenSearch
  Service
  supports.
  """
  @spec list_versions(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_versions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_versions_errors()}
  def list_versions(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/2021-01-01/opensearch/versions"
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
  Retrieves information about each Amazon Web Services principal that is allowed
  to
  access a given Amazon OpenSearch Service domain through the use of an interface
  VPC
  endpoint.
  """
  @spec list_vpc_endpoint_access(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, list_vpc_endpoint_access_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_vpc_endpoint_access_errors()}
  def list_vpc_endpoint_access(%Client{} = client, domain_name, next_token \\ nil, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/listVpcEndpointAccess"

    headers = []
    query_params = []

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
  Retrieves all Amazon OpenSearch Service-managed VPC endpoints in the current
  Amazon Web Services account and Region.
  """
  @spec list_vpc_endpoints(map(), String.t() | atom() | nil, list()) ::
          {:ok, list_vpc_endpoints_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_vpc_endpoints_errors()}
  def list_vpc_endpoints(%Client{} = client, next_token \\ nil, options \\ []) do
    url_path = "/2021-01-01/opensearch/vpcEndpoints"
    headers = []
    query_params = []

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
  Retrieves all Amazon OpenSearch Service-managed VPC endpoints associated with a
  particular domain.
  """
  @spec list_vpc_endpoints_for_domain(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_vpc_endpoints_for_domain_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_vpc_endpoints_for_domain_errors()}
  def list_vpc_endpoints_for_domain(
        %Client{} = client,
        domain_name,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/vpcEndpoints"
    headers = []
    query_params = []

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
  Allows you to purchase Amazon OpenSearch Service Reserved Instances.
  """
  @spec purchase_reserved_instance_offering(
          map(),
          purchase_reserved_instance_offering_request(),
          list()
        ) ::
          {:ok, purchase_reserved_instance_offering_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, purchase_reserved_instance_offering_errors()}
  def purchase_reserved_instance_offering(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/purchaseReservedInstanceOffering"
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
  Sets the default application to the application with the specified ARN.

  To remove the default application, use the `GetDefaultApplicationSetting`
  operation to get the current default and then call the
  `PutDefaultApplicationSetting` with the current applications ARN and the
  `setAsDefault` parameter set to `false`.
  """
  @spec put_default_application_setting(map(), put_default_application_setting_request(), list()) ::
          {:ok, put_default_application_setting_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_default_application_setting_errors()}
  def put_default_application_setting(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/defaultApplicationSetting"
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
  Registers a capability for an OpenSearch UI application.

  Use this operation to enable specific capabilities, such as AI features, for a
  given application. The capability configuration defines the type and settings of
  the capability to register. For more information about the AI features, see
  [Agentic AI for OpenSearch UI](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/application-ai-assistant.html).
  """
  @spec register_capability(map(), String.t() | atom(), register_capability_request(), list()) ::
          {:ok, register_capability_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, register_capability_errors()}
  def register_capability(%Client{} = client, application_id, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/application/#{AWS.Util.encode_uri(application_id)}/capability/register"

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
  Allows the remote Amazon OpenSearch Service domain owner to reject an inbound
  cross-cluster connection request.
  """
  @spec reject_inbound_connection(
          map(),
          String.t() | atom(),
          reject_inbound_connection_request(),
          list()
        ) ::
          {:ok, reject_inbound_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, reject_inbound_connection_errors()}
  def reject_inbound_connection(%Client{} = client, connection_id, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/cc/inboundConnection/#{AWS.Util.encode_uri(connection_id)}/reject"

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
  Stops replicating a domain to its peer.

  Replication ends for both domains, and each domain
  keeps the data it holds at that point. Neither domain is deleted.
  """
  @spec remove_replication_peer(
          map(),
          String.t() | atom(),
          remove_replication_peer_request(),
          list()
        ) ::
          {:ok, remove_replication_peer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, remove_replication_peer_errors()}
  def remove_replication_peer(%Client{} = client, domain_name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/replication/removePeer"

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
  Removes the specified set of tags from an Amazon OpenSearch Service domain, data
  source, or application.

  For more information, see [ Tagging Amazon OpenSearch Service resources](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains.html#managedomains-awsresorcetagging).
  """
  @spec remove_tags(map(), remove_tags_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, remove_tags_errors()}
  def remove_tags(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/tags-removal"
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
  Revokes access to an Amazon OpenSearch Service domain that was provided through
  an
  interface VPC endpoint.
  """
  @spec revoke_vpc_endpoint_access(
          map(),
          String.t() | atom(),
          revoke_vpc_endpoint_access_request(),
          list()
        ) ::
          {:ok, revoke_vpc_endpoint_access_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, revoke_vpc_endpoint_access_errors()}
  def revoke_vpc_endpoint_access(%Client{} = client, domain_name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/revokeVpcEndpointAccess"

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
  Rolls back a service software update for a domain to the previous version.

  For more
  information, see [Service software updates in Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html).
  """
  @spec rollback_service_software_update(
          map(),
          rollback_service_software_update_request(),
          list()
        ) ::
          {:ok, rollback_service_software_update_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, rollback_service_software_update_errors()}
  def rollback_service_software_update(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/serviceSoftwareUpdate/rollback"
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
  Starts the node maintenance process on the data node.

  These processes can include a
  node reboot, an Opensearch or Elasticsearch process restart, or a Dashboard or
  Kibana
  restart.
  """
  @spec start_domain_maintenance(
          map(),
          String.t() | atom(),
          start_domain_maintenance_request(),
          list()
        ) ::
          {:ok, start_domain_maintenance_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_domain_maintenance_errors()}
  def start_domain_maintenance(%Client{} = client, domain_name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/domainMaintenance"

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
  Initiates a migration job to migrate saved objects from a data source to an
  Amazon OpenSearch Service application workspace.

  Saved objects include dashboards, visualizations, index patterns, and searches.
  You can specify export filters to control the scope of the migration and a
  conflict resolution strategy for handling existing objects in the target
  workspace.
  """
  @spec start_migration(map(), start_migration_request(), list()) ::
          {:ok, start_migration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_migration_errors()}
  def start_migration(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/app-migrations"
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
  Schedules a service software update for an Amazon OpenSearch Service domain.

  For more
  information, see [Service software updates in Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html).
  """
  @spec start_service_software_update(map(), start_service_software_update_request(), list()) ::
          {:ok, start_service_software_update_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_service_software_update_errors()}
  def start_service_software_update(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/serviceSoftwareUpdate/start"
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
  Promotes a secondary domain to primary, coordinating with the current primary so
  that no
  writes are lost.

  Use this operation for planned role changes, such as testing your recovery
  procedure or moving write traffic to another Region.

  Call this operation in the Region of the domain you want to promote. If the
  current primary
  is unreachable, use the `FailoverReplication` operation
  instead.
  """
  @spec switchover_replication(
          map(),
          String.t() | atom(),
          switchover_replication_request(),
          list()
        ) ::
          {:ok, switchover_replication_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, switchover_replication_errors()}
  def switchover_replication(%Client{} = client, domain_name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/replication/switchover"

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
  Updates the configuration and settings of an existing OpenSearch application.
  """
  @spec update_application(map(), String.t() | atom(), update_application_request(), list()) ::
          {:ok, update_application_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_application_errors()}
  def update_application(%Client{} = client, id, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/application/#{AWS.Util.encode_uri(id)}"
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
  Manages a cloned blue/green upgrade that is in progress on a domain.

  Use it to shift a percentage of search traffic to the cloned cluster, to cut
  over to the cloned cluster or back to the primary cluster, or to change the
  retention period. Specify exactly one of `TrafficSplitOptions`,
  `CutoverOptions`, or `RetentionOptions` in each request.
  """
  @spec update_clone(map(), String.t() | atom(), update_clone_request(), list()) ::
          {:ok, update_clone_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_clone_errors()}
  def update_clone(%Client{} = client, domain_name, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/clone"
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
  Updates a direct-query data source.

  For more information, see [Working with Amazon OpenSearch Service data source integrations with Amazon
  S3](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/direct-query-s3-creating.html).
  """
  @spec update_data_source(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_data_source_request(),
          list()
        ) ::
          {:ok, update_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_data_source_errors()}
  def update_data_source(%Client{} = client, domain_name, name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/dataSource/#{AWS.Util.encode_uri(name)}"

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
  Updates the configuration or properties of an existing direct query data source
  in
  Amazon OpenSearch Service.
  """
  @spec update_direct_query_data_source(
          map(),
          String.t() | atom(),
          update_direct_query_data_source_request(),
          list()
        ) ::
          {:ok, update_direct_query_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_direct_query_data_source_errors()}
  def update_direct_query_data_source(%Client{} = client, data_source_name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/directQueryDataSource/#{AWS.Util.encode_uri(data_source_name)}"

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
  Modifies the cluster configuration of the specified Amazon OpenSearch Service
  domain.
  """
  @spec update_domain_config(map(), String.t() | atom(), update_domain_config_request(), list()) ::
          {:ok, update_domain_config_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_domain_config_errors()}
  def update_domain_config(%Client{} = client, domain_name, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/config"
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
  Updates an existing OpenSearch index schema and semantic enrichment
  configuration.

  This operation allows modification of field mappings and semantic search
  settings for text fields. Changes to semantic enrichment configuration will
  apply to newly ingested documents.
  """
  @spec update_index(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_index_request(),
          list()
        ) ::
          {:ok, update_index_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_index_errors()}
  def update_index(%Client{} = client, domain_name, index_name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/index/#{AWS.Util.encode_uri(index_name)}"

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
  Updates a package for use with Amazon OpenSearch Service domains.

  For more
  information, see [Custom packages for Amazon OpenSearch
  Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
  """
  @spec update_package(map(), update_package_request(), list()) ::
          {:ok, update_package_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_package_errors()}
  def update_package(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/packages/update"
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
  Updates the scope of a package.

  Scope of the package defines users who can view and
  associate a package.
  """
  @spec update_package_scope(map(), update_package_scope_request(), list()) ::
          {:ok, update_package_scope_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_package_scope_errors()}
  def update_package_scope(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/packages/updateScope"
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
  Reschedules a planned domain configuration change for a later time.

  This change can be
  a scheduled [service software
  update](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html)
  or a [blue/green Auto-Tune enhancement](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html#auto-tune-types).
  """
  @spec update_scheduled_action(
          map(),
          String.t() | atom(),
          update_scheduled_action_request(),
          list()
        ) ::
          {:ok, update_scheduled_action_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_scheduled_action_errors()}
  def update_scheduled_action(%Client{} = client, domain_name, input, options \\ []) do
    url_path =
      "/2021-01-01/opensearch/domain/#{AWS.Util.encode_uri(domain_name)}/scheduledAction/update"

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
  Modifies an Amazon OpenSearch Service-managed interface VPC endpoint.
  """
  @spec update_vpc_endpoint(map(), update_vpc_endpoint_request(), list()) ::
          {:ok, update_vpc_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_vpc_endpoint_errors()}
  def update_vpc_endpoint(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/vpcEndpoints/update"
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
  Allows you to either upgrade your Amazon OpenSearch Service domain or perform an
  upgrade eligibility check to a compatible version of OpenSearch or
  Elasticsearch.
  """
  @spec upgrade_domain(map(), upgrade_domain_request(), list()) ::
          {:ok, upgrade_domain_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, upgrade_domain_errors()}
  def upgrade_domain(%Client{} = client, input, options \\ []) do
    url_path = "/2021-01-01/opensearch/upgradeDomain"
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
