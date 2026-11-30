# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.BackupExternal do
  @moduledoc """
  Provides operations to manage appliances, resource providers, and resource
  targets in AWS Backup External.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:

      access_denied_exception() :: %{
        "Message" => [String.t() | atom()]
      }

  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      appliance_list_member() :: %{
        "ApplianceArn" => String.t() | atom(),
        "ApplianceManagementStatus" => list(any()),
        "ApplianceName" => [String.t() | atom()],
        "ApplianceOperationMode" => list(any()),
        "CreatedAt" => [non_neg_integer()],
        "DeletedAt" => [non_neg_integer()],
        "EnvironmentType" => list(any()),
        "HealthStatus" => list(any()),
        "Notifications" => list(notification()),
        "PatchedAt" => [non_neg_integer()]
      }

  """
  @type appliance_list_member() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      appliance_network_configuration_for_create() :: %{
        "DnsServers" => list([String.t() | atom()]()),
        "DomainName" => [String.t() | atom()],
        "NtpServers" => list([String.t() | atom()]()),
        "SearchDomains" => list([String.t() | atom()]()),
        "SubnetGateway" => [String.t() | atom()],
        "SubnetMask" => [String.t() | atom()]
      }

  """
  @type appliance_network_configuration_for_create() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      appliance_network_configuration_for_get_appliance() :: %{
        "DnsServers" => list([String.t() | atom()]()),
        "DomainName" => [String.t() | atom()],
        "NtpServers" => list([String.t() | atom()]()),
        "SearchDomains" => list([String.t() | atom()]()),
        "SubnetGateway" => [String.t() | atom()],
        "SubnetMask" => [String.t() | atom()]
      }

  """
  @type appliance_network_configuration_for_get_appliance() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      appliance_network_configuration_for_update() :: %{
        "DnsServers" => list([String.t() | atom()]()),
        "DomainName" => [String.t() | atom()],
        "NtpServers" => list([String.t() | atom()]()),
        "SearchDomains" => list([String.t() | atom()]())
      }

  """
  @type appliance_network_configuration_for_update() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      appliance_node_list_member() :: %{
        "ApplianceArn" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "DeletedAt" => [non_neg_integer()],
        "EnvironmentType" => list(any()),
        "HealthStatus" => list(any()),
        "IpAddress" => [String.t() | atom()],
        "NodeArn" => String.t() | atom(),
        "NodeManagementStatus" => list(any()),
        "Notifications" => list(notification()),
        "SoftwareVersion" => [String.t() | atom()]
      }

  """
  @type appliance_node_list_member() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_disk_input() :: %{
        required("DiskIdentifier") => [String.t() | atom()],
        required("DiskType") => list(any())
      }

  """
  @type associate_disk_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_disk_output() :: %{}

  """
  @type associate_disk_output() :: %{}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "Message" => [String.t() | atom()]
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_appliance_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Tags") => map(),
        required("ApplianceIamRoleArn") => String.t() | atom(),
        required("ApplianceName") => [String.t() | atom()],
        required("EnvironmentType") => list(any()),
        required("NetworkConfiguration") => appliance_network_configuration_for_create(),
        required("NodeFaultTolerance") => [integer()]
      }

  """
  @type create_appliance_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_appliance_output() :: %{
        "ActivationToken" => String.t() | atom(),
        "ActivationTokenExpiresAt" => [non_neg_integer()],
        "ApplianceArn" => String.t() | atom(),
        "AwsOvaImageRootCertificateDownloadUrl" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "Image" => String.t() | atom()
      }

  """
  @type create_appliance_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_resource_provider_input() :: %{
        optional("AutoDeleteNotFoundTargetsAfterDays") => [integer()],
        optional("ClientToken") => String.t() | atom(),
        optional("Name") => String.t() | atom(),
        optional("SecretConfigurationArn") => String.t() | atom(),
        optional("Tags") => map(),
        optional("TargetTagKeysToSync") => list(String.t() | atom()),
        optional("TargetTagsOnCreate") => map(),
        required("ApplianceArn") => String.t() | atom(),
        required("ProviderConfiguration") => list(),
        required("ProviderType") => list(any()),
        required("TargetConfiguration") => resource_target_configurations()
      }

  """
  @type create_resource_provider_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_resource_provider_output() :: %{
        "Arn" => String.t() | atom()
      }

  """
  @type create_resource_provider_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_appliance_input() :: %{
        optional("Force") => [boolean()]
      }

  """
  @type delete_appliance_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_appliance_output() :: %{
        "ApplianceArn" => String.t() | atom(),
        "ApplianceManagementStatus" => list(any())
      }

  """
  @type delete_appliance_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_node_input() :: %{}

  """
  @type delete_node_input() :: %{}

  @typedoc """

  ## Example:

      delete_node_output() :: %{
        "ApplianceArn" => String.t() | atom(),
        "NodeArn" => String.t() | atom(),
        "NodeManagementStatus" => list(any())
      }

  """
  @type delete_node_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_resource_provider_input() :: %{}

  """
  @type delete_resource_provider_input() :: %{}

  @typedoc """

  ## Example:

      delete_resource_provider_output() :: %{}

  """
  @type delete_resource_provider_output() :: %{}

  @typedoc """

  ## Example:

      delete_resource_target_input() :: %{}

  """
  @type delete_resource_target_input() :: %{}

  @typedoc """

  ## Example:

      delete_resource_target_output() :: %{}

  """
  @type delete_resource_target_output() :: %{}

  @typedoc """

  ## Example:

      get_activation_credentials_input() :: %{}

  """
  @type get_activation_credentials_input() :: %{}

  @typedoc """

  ## Example:

      get_activation_credentials_output() :: %{
        "ActivationToken" => String.t() | atom(),
        "ActivationTokenExpiresAt" => [non_neg_integer()],
        "AwsOvaImageRootCertificateDownloadUrl" => String.t() | atom(),
        "Image" => String.t() | atom()
      }

  """
  @type get_activation_credentials_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_download_input() :: %{
        required("Platform") => list(any())
      }

  """
  @type get_agent_download_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_download_output() :: %{
        "AgentCertificateBundleDownloadUrl" => String.t() | atom(),
        "AgentDownloadUrl" => String.t() | atom(),
        "AgentVersion" => [String.t() | atom()],
        "SigningCertificateDownloadUrl" => String.t() | atom()
      }

  """
  @type get_agent_download_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_upgrade_settings_input() :: %{}

  """
  @type get_agent_upgrade_settings_input() :: %{}

  @typedoc """

  ## Example:

      get_agent_upgrade_settings_output() :: %{
        "EnableAutoUpgrade" => [boolean()],
        "EndHourUtc" => integer(),
        "StartHourUtc" => integer()
      }

  """
  @type get_agent_upgrade_settings_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_appliance_input() :: %{}

  """
  @type get_appliance_input() :: %{}

  @typedoc """

  ## Example:

      get_appliance_output() :: %{
        "ApplianceArn" => String.t() | atom(),
        "ApplianceIamRoleArn" => String.t() | atom(),
        "ApplianceManagementStatus" => list(any()),
        "ApplianceName" => [String.t() | atom()],
        "ApplianceOperationMode" => list(any()),
        "CreatedAt" => [non_neg_integer()],
        "DeletedAt" => [non_neg_integer()],
        "EnvironmentType" => list(any()),
        "HealthStatus" => list(any()),
        "NetworkConfiguration" => appliance_network_configuration_for_get_appliance(),
        "NodeFaultTolerance" => [integer()],
        "Notifications" => list(notification()),
        "PatchedAt" => [non_neg_integer()],
        "SoftwareVersion" => [String.t() | atom()],
        "Tags" => map()
      }

  """
  @type get_appliance_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_appliance_sizing_recommendation_input() :: %{
        optional("NodeFaultTolerance") => [integer()],
        required("NodeType") => list(any()),
        required("ProjectionYears") => [integer()],
        required("Workloads") => list(sizing_workload())
      }

  """
  @type get_appliance_sizing_recommendation_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_appliance_sizing_recommendation_output() :: %{
        "Projections" => list(sizing_projection())
      }

  """
  @type get_appliance_sizing_recommendation_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_node_input() :: %{}

  """
  @type get_node_input() :: %{}

  @typedoc """

  ## Example:

      get_node_output() :: %{
        "ApplianceArn" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "DeletedAt" => [non_neg_integer()],
        "EnvironmentType" => list(any()),
        "HealthStatus" => list(any()),
        "IpAddress" => [String.t() | atom()],
        "NodeArn" => String.t() | atom(),
        "NodeManagementStatus" => list(any()),
        "Notifications" => list(notification()),
        "SoftwareVersion" => [String.t() | atom()],
        "Tags" => map()
      }

  """
  @type get_node_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resource_provider_input() :: %{}

  """
  @type get_resource_provider_input() :: %{}

  @typedoc """

  ## Example:

      get_resource_provider_output() :: %{
        "AgentComplianceStatus" => list(any()),
        "AgentUpgradeStatus" => list(any()),
        "AgentUpgradeStatusMessage" => [String.t() | atom()],
        "AgentVersionCurrent" => [String.t() | atom()],
        "AgentVersionLatest" => [String.t() | atom()],
        "ApplianceArn" => String.t() | atom(),
        "Arn" => String.t() | atom(),
        "AutoDeleteNotFoundTargetsAfterDays" => [integer()],
        "CreatedAt" => [non_neg_integer()],
        "LastSyncCompletedAt" => [non_neg_integer()],
        "LastSyncStartedAt" => [non_neg_integer()],
        "Name" => String.t() | atom(),
        "ProviderConfiguration" => list(),
        "ProviderMetadata" => list(),
        "ProviderType" => list(any()),
        "SecretConfigurationArn" => String.t() | atom(),
        "Status" => list(any()),
        "StatusMessage" => [String.t() | atom()],
        "TargetConfiguration" => resource_target_configurations(),
        "TargetTagKeysToSync" => list(String.t() | atom()),
        "TargetTagsOnCreate" => map(),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type get_resource_provider_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resource_target_input() :: %{}

  """
  @type get_resource_target_input() :: %{}

  @typedoc """

  ## Example:

      get_resource_target_output() :: %{
        "Arn" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "ExternalIdentifier" => [String.t() | atom()],
        "ExternalName" => [String.t() | atom()],
        "LastSyncedAt" => [non_neg_integer()],
        "Name" => [String.t() | atom()],
        "ProviderArn" => String.t() | atom(),
        "ProviderType" => list(any()),
        "Status" => list(any()),
        "StatusMessage" => [String.t() | atom()],
        "TargetConfiguration" => list(),
        "TargetConfigurationSource" => list(any()),
        "TargetMetadata" => list(),
        "TargetType" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type get_resource_target_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_exception() :: %{
        "Message" => [String.t() | atom()]
      }

  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_appliances_input() :: %{
        optional("MaxResults") => [integer()],
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_appliances_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_appliances_output() :: %{
        "Appliances" => list(appliance_list_member()),
        "NextToken" => [String.t() | atom()]
      }

  """
  @type list_appliances_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_disks_disk_summary() :: %{
        "AssociatedAt" => [non_neg_integer()],
        "DevicePath" => [String.t() | atom()],
        "DiskIdentifier" => [String.t() | atom()],
        "DiskType" => list(any()),
        "SizeInBytes" => [float()],
        "Status" => list(any())
      }

  """
  @type list_disks_disk_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_disks_input() :: %{
        optional("MaxResults") => [integer()],
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_disks_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_disks_output() :: %{
        "Disks" => list(list_disks_disk_summary()),
        "NextToken" => [String.t() | atom()]
      }

  """
  @type list_disks_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_nodes_input() :: %{
        optional("MaxResults") => [integer()],
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_nodes_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_nodes_output() :: %{
        "NextToken" => [String.t() | atom()],
        "Nodes" => list(appliance_node_list_member())
      }

  """
  @type list_nodes_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resource_providers_input() :: %{
        optional("ApplianceArn") => String.t() | atom(),
        optional("MaxResults") => [integer()],
        optional("NextToken") => String.t() | atom(),
        optional("ResourceProviderType") => list(any())
      }

  """
  @type list_resource_providers_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resource_providers_output() :: %{
        "Items" => list(resource_provider_list_item()),
        "NextToken" => [String.t() | atom()]
      }

  """
  @type list_resource_providers_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resource_targets_input() :: %{
        optional("MaxResults") => [integer()],
        optional("NextToken") => String.t() | atom(),
        optional("ResourceProviderArn") => String.t() | atom(),
        optional("ResourceTargetType") => list(any())
      }

  """
  @type list_resource_targets_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resource_targets_output() :: %{
        "Items" => list(resource_target_list_item()),
        "NextToken" => [String.t() | atom()]
      }

  """
  @type list_resource_targets_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_input() :: %{}

  """
  @type list_tags_input() :: %{}

  @typedoc """

  ## Example:

      list_tags_output() :: %{
        "Tags" => map()
      }

  """
  @type list_tags_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      notification() :: %{
        "Message" => [String.t() | atom()]
      }

  """
  @type notification() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_agent_upgrade_settings_input() :: %{
        optional("EndHourUtc") => integer(),
        optional("StartHourUtc") => integer(),
        required("EnableAutoUpgrade") => [boolean()]
      }

  """
  @type put_agent_upgrade_settings_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_agent_upgrade_settings_output() :: %{}

  """
  @type put_agent_upgrade_settings_output() :: %{}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "Message" => [String.t() | atom()]
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_provider_configuration_for_mssql_server() :: %{
        "Endpoint" => String.t() | atom()
      }

  """
  @type resource_provider_configuration_for_mssql_server() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_provider_configuration_for_nas_share() :: %{
        "Protocol" => list(any()),
        "SharePath" => [String.t() | atom()]
      }

  """
  @type resource_provider_configuration_for_nas_share() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_provider_configuration_for_oracledb_cluster() :: %{
        "AlternativeEndpoint" => String.t() | atom(),
        "Endpoint" => String.t() | atom()
      }

  """
  @type resource_provider_configuration_for_oracledb_cluster() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      resource_provider_configuration_for_oracledb_server() :: %{
        "Endpoint" => String.t() | atom()
      }

  """
  @type resource_provider_configuration_for_oracledb_server() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_provider_configuration_for_server_host() :: %{
        "Endpoint" => String.t() | atom()
      }

  """
  @type resource_provider_configuration_for_server_host() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_provider_configuration_for_vmware_esxi() :: %{
        "Endpoint" => String.t() | atom(),
        "MaxConcurrentStreamsPerDatastore" => [integer()],
        "MinFreeDatastoreSpaceForBackupGB" => [float()],
        "MinFreeDatastoreSpaceForBackupPercentage" => [float()]
      }

  """
  @type resource_provider_configuration_for_vmware_esxi() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_provider_configuration_for_vmware_vcenter() :: %{
        "Endpoint" => String.t() | atom(),
        "MaxConcurrentStreamsPerDatastore" => [integer()],
        "MaxConcurrentVmBackups" => [integer()],
        "MinFreeDatastoreSpaceForBackupGB" => [float()],
        "MinFreeDatastoreSpaceForBackupPercentage" => [float()]
      }

  """
  @type resource_provider_configuration_for_vmware_vcenter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_provider_list_item() :: %{
        "AgentComplianceStatus" => list(any()),
        "AgentUpgradeStatus" => list(any()),
        "AgentUpgradeStatusMessage" => [String.t() | atom()],
        "AgentVersionCurrent" => [String.t() | atom()],
        "AgentVersionLatest" => [String.t() | atom()],
        "ApplianceArn" => String.t() | atom(),
        "Arn" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "LastSyncCompletedAt" => [non_neg_integer()],
        "LastSyncStartedAt" => [non_neg_integer()],
        "Name" => String.t() | atom(),
        "ProviderType" => list(any()),
        "SecretConfigurationArn" => String.t() | atom(),
        "Status" => list(any()),
        "StatusMessage" => [String.t() | atom()],
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type resource_provider_list_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_provider_metadata_for_mssql_server() :: %{
        "DatabaseCount" => [integer()],
        "InstanceCount" => [integer()],
        "OsName" => [String.t() | atom()],
        "OsType" => [String.t() | atom()]
      }

  """
  @type resource_provider_metadata_for_mssql_server() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_provider_metadata_for_nas_share() :: %{}

  """
  @type resource_provider_metadata_for_nas_share() :: %{}

  @typedoc """

  ## Example:

      resource_provider_metadata_for_oracledb_cluster() :: %{
        "ClusterNodeCount" => [integer()],
        "DatabaseCount" => [integer()]
      }

  """
  @type resource_provider_metadata_for_oracledb_cluster() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_provider_metadata_for_oracledb_server() :: %{
        "DatabaseCount" => [integer()],
        "OsName" => [String.t() | atom()],
        "SoftwareVersion" => [String.t() | atom()]
      }

  """
  @type resource_provider_metadata_for_oracledb_server() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_provider_metadata_for_server_host() :: %{
        "LogicalSizeInBytes" => [float()],
        "OsName" => [String.t() | atom()],
        "OsType" => [String.t() | atom()]
      }

  """
  @type resource_provider_metadata_for_server_host() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_provider_metadata_for_vmware_esxi() :: %{}

  """
  @type resource_provider_metadata_for_vmware_esxi() :: %{}

  @typedoc """

  ## Example:

      resource_provider_metadata_for_vmware_vcenter() :: %{}

  """
  @type resource_provider_metadata_for_vmware_vcenter() :: %{}

  @typedoc """

  ## Example:

      resource_target_configuration_for_mssql_database() :: %{
        "BackupStreamCount" => [integer()],
        "FullBackupAfterDays" => [integer()],
        "FullBackupAfterScheduleExpression" => [String.t() | atom()],
        "IsCopyOnlyFull" => [boolean()],
        "LogBackupFrequencyInMinutes" => [integer()]
      }

  """
  @type resource_target_configuration_for_mssql_database() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_target_configuration_for_nas_filesystem() :: %{
        "AllowUnencryptedDataTransfer" => [boolean()]
      }

  """
  @type resource_target_configuration_for_nas_filesystem() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_target_configuration_for_oracledb_database() :: %{
        "BackupChannelCount" => [integer()],
        "BackupNodeHostName" => String.t() | atom(),
        "FullBackupAfterDays" => [integer()],
        "FullBackupAfterScheduleExpression" => [String.t() | atom()],
        "LogBackupFrequencyInMinutes" => [integer()],
        "LogRetentionOnHostInHours" => [integer()]
      }

  """
  @type resource_target_configuration_for_oracledb_database() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_target_configuration_for_server_filesystem() :: %{
        "BackupConsistency" => list(any()),
        "PostBackupScript" => server_filesystem_post_backup_script(),
        "PreBackupScript" => server_filesystem_pre_backup_script()
      }

  """
  @type resource_target_configuration_for_server_filesystem() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_target_configuration_for_vmware_vm() :: %{
        "BackupConsistency" => list(any())
      }

  """
  @type resource_target_configuration_for_vmware_vm() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_target_configurations() :: %{
        "MssqlDatabase" => resource_target_configuration_for_mssql_database(),
        "NasFilesystem" => resource_target_configuration_for_nas_filesystem(),
        "OracledbDatabase" => resource_target_configuration_for_oracledb_database(),
        "ServerFilesystem" => resource_target_configuration_for_server_filesystem(),
        "VmwareVm" => resource_target_configuration_for_vmware_vm()
      }

  """
  @type resource_target_configurations() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_target_list_item() :: %{
        "Arn" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "ExternalIdentifier" => [String.t() | atom()],
        "ExternalName" => [String.t() | atom()],
        "LastSyncedAt" => [non_neg_integer()],
        "Name" => [String.t() | atom()],
        "ProviderArn" => String.t() | atom(),
        "ProviderType" => list(any()),
        "Status" => list(any()),
        "StatusMessage" => [String.t() | atom()],
        "TargetType" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type resource_target_list_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_target_metadata_for_mssql_database() :: %{
        "CompatibilityLevel" => [String.t() | atom()],
        "DatabaseIdentifier" => [String.t() | atom()],
        "DatabaseName" => [String.t() | atom()],
        "FilestreamStatus" => [String.t() | atom()],
        "InstanceName" => [String.t() | atom()],
        "IsSystemDb" => [boolean()],
        "LogicalSizeInBytes" => [float()],
        "RecoveryModel" => list(any()),
        "SoftwareVersion" => [String.t() | atom()],
        "TransparentDataEncryptionEnabled" => [boolean()]
      }

  """
  @type resource_target_metadata_for_mssql_database() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_target_metadata_for_nas_filesystem() :: %{}

  """
  @type resource_target_metadata_for_nas_filesystem() :: %{}

  @typedoc """

  ## Example:

      resource_target_metadata_for_oracledb_database() :: %{
        "DatabaseIdentifier" => [String.t() | atom()],
        "DatabaseName" => [String.t() | atom()],
        "LogicalSizeInBytes" => [float()],
        "SoftwareVersion" => [String.t() | atom()],
        "TransparentDataEncryptionEnabled" => [boolean()]
      }

  """
  @type resource_target_metadata_for_oracledb_database() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_target_metadata_for_server_filesystem() :: %{}

  """
  @type resource_target_metadata_for_server_filesystem() :: %{}

  @typedoc """

  ## Example:

      resource_target_metadata_for_vmware_vm() :: %{
        "GuestOsType" => [String.t() | atom()],
        "IpAddress" => [String.t() | atom()],
        "LogicalSizeInBytes" => [float()],
        "ResourcePoolPath" => [String.t() | atom()],
        "VirtualHardwareVersion" => [String.t() | atom()],
        "VmFolderPath" => [String.t() | atom()],
        "VmMoId" => String.t() | atom(),
        "VmName" => [String.t() | atom()],
        "VmwareToolsStatus" => [String.t() | atom()]
      }

  """
  @type resource_target_metadata_for_vmware_vm() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      server_filesystem_post_backup_script() :: %{
        "ScriptParams" => String.t() | atom(),
        "ScriptPath" => String.t() | atom(),
        "TimeoutInMinutes" => [integer()]
      }

  """
  @type server_filesystem_post_backup_script() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      server_filesystem_pre_backup_script() :: %{
        "ContinueBackupOnScriptFailure" => [boolean()],
        "ScriptParams" => String.t() | atom(),
        "ScriptPath" => String.t() | atom(),
        "TimeoutInMinutes" => [integer()]
      }

  """
  @type server_filesystem_pre_backup_script() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "Message" => [String.t() | atom()],
        "ResourceId" => [String.t() | atom()],
        "ResourceType" => list(any()),
        "ServiceCode" => [String.t() | atom()]
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sizing_backup_rule() :: %{
        "DeleteAfterDays" => [float()],
        "EnableContinuousBackup" => [boolean()],
        "Frequency" => [integer()],
        "FrequencyUnit" => list(any()),
        "LogBackupFrequencyInMinutes" => [integer()]
      }

  """
  @type sizing_backup_rule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sizing_database_backup_configuration() :: %{
        "BackupRules" => list(sizing_backup_rule()),
        "FullBackupAfterDays" => [integer()],
        "LogChangeRatePercent" => [float()]
      }

  """
  @type sizing_database_backup_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sizing_nas_backup_configuration() :: %{
        "BackupRules" => list(sizing_backup_rule()),
        "DataProfile" => list(any()),
        "InitialFileCountInMillions" => [float()]
      }

  """
  @type sizing_nas_backup_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sizing_projection() :: %{
        "DataStorageSizeTiBPerNode" => [float()],
        "MetadataStorageSizeTiBPerNode" => [float()],
        "RequiredNodeCount" => [float()],
        "Year" => [integer()]
      }

  """
  @type sizing_projection() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sizing_standard_backup_configuration() :: %{
        "BackupRules" => list(sizing_backup_rule())
      }

  """
  @type sizing_standard_backup_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sizing_workload() :: %{
        "AnnualGrowthRatePercent" => [float()],
        "BackupConfiguration" => list(),
        "ChangeRatePercent" => [float()],
        "CompletionWindowMinutes" => [integer()],
        "EnableCopyToCloud" => [boolean()],
        "InitialSizeTiB" => [float()]
      }

  """
  @type sizing_workload() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_resource_provider_agent_upgrade_input() :: %{}

  """
  @type start_resource_provider_agent_upgrade_input() :: %{}

  @typedoc """

  ## Example:

      start_resource_provider_agent_upgrade_output() :: %{
        "UpgradeStartedAt" => [non_neg_integer()]
      }

  """
  @type start_resource_provider_agent_upgrade_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_resource_provider_migration_input() :: %{
        required("DestinationApplianceArn") => String.t() | atom()
      }

  """
  @type start_resource_provider_migration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_resource_provider_migration_output() :: %{
        "MigrationStartedAt" => [non_neg_integer()]
      }

  """
  @type start_resource_provider_migration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_resource_provider_sync_input() :: %{}

  """
  @type start_resource_provider_sync_input() :: %{}

  @typedoc """

  ## Example:

      start_resource_provider_sync_output() :: %{
        "SyncStartedAt" => [non_neg_integer()]
      }

  """
  @type start_resource_provider_sync_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_input() :: %{
        required("Tags") => map()
      }

  """
  @type tag_resource_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_output() :: %{}

  """
  @type tag_resource_output() :: %{}

  @typedoc """

  ## Example:

      throttling_exception() :: %{
        "Message" => [String.t() | atom()]
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_input() :: %{
        required("TagKeys") => list(String.t() | atom())
      }

  """
  @type untag_resource_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_output() :: %{}

  """
  @type untag_resource_output() :: %{}

  @typedoc """

  ## Example:

      update_appliance_input() :: %{
        optional("ApplianceIamRoleArn") => String.t() | atom(),
        optional("ApplianceName") => [String.t() | atom()],
        optional("ApplianceOperationMode") => list(any()),
        optional("NetworkConfiguration") => appliance_network_configuration_for_update(),
        optional("NodeFaultTolerance") => [integer()]
      }

  """
  @type update_appliance_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_appliance_output() :: %{
        "ApplianceArn" => String.t() | atom(),
        "ApplianceName" => [String.t() | atom()],
        "ApplianceOperationMode" => list(any())
      }

  """
  @type update_appliance_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_resource_provider_input() :: %{
        optional("AutoDeleteNotFoundTargetsAfterDays") => [integer()],
        optional("Name") => String.t() | atom(),
        optional("ProviderConfiguration") => list(),
        optional("SecretConfigurationArn") => String.t() | atom(),
        optional("TargetConfiguration") => resource_target_configurations(),
        optional("TargetTagKeysToSync") => list(String.t() | atom()),
        optional("TargetTagsOnCreate") => map()
      }

  """
  @type update_resource_provider_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_resource_provider_output() :: %{}

  """
  @type update_resource_provider_output() :: %{}

  @typedoc """

  ## Example:

      update_resource_target_input() :: %{
        optional("Name") => String.t() | atom(),
        optional("TargetConfiguration") => list(),
        optional("TargetConfigurationSource") => list(any())
      }

  """
  @type update_resource_target_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_resource_target_output() :: %{}

  """
  @type update_resource_target_output() :: %{}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "Message" => [String.t() | atom()]
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      verified_appliance_node_list_member() :: %{
        "NodeArn" => String.t() | atom(),
        "NodeManagementStatus" => list(any())
      }

  """
  @type verified_appliance_node_list_member() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      verify_nodes_input() :: %{
        required("ApplianceArn") => String.t() | atom(),
        required("NodeArns") => list(String.t() | atom())
      }

  """
  @type verify_nodes_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      verify_nodes_output() :: %{
        "VerifiedNodes" => list(verified_appliance_node_list_member())
      }

  """
  @type verify_nodes_output() :: %{(String.t() | atom()) => any()}

  @type create_appliance_errors() :: service_quota_exceeded_exception()

  @type create_resource_provider_errors() :: service_quota_exceeded_exception()

  @type tag_resource_errors() :: service_quota_exceeded_exception()

  def metadata do
    %{
      api_version: "2026-01-01",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "backup-external",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "Backup External",
      signature_version: "v4",
      signing_name: "backup-external",
      target_prefix: nil
    }
  end

  @doc """
  Associates a disk with the specified appliance node for data or metadata
  storage.
  """
  @spec associate_disk(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          associate_disk_input(),
          list()
        ) ::
          {:ok, associate_disk_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def associate_disk(%Client{} = client, appliance_arn, node_arn, input, options \\ []) do
    url_path =
      "/appliances/appliance/#{AWS.Util.encode_uri(appliance_arn)}/node/#{AWS.Util.encode_uri(node_arn)}/associate-disk"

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
  Creates an appliance with the specified network configuration and returns its
  activation information.
  """
  @spec create_appliance(map(), create_appliance_input(), list()) ::
          {:ok, create_appliance_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_appliance_errors()}
  def create_appliance(%Client{} = client, input, options \\ []) do
    url_path = "/appliances/appliance"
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
  Creates a resource provider on the specified appliance with configuration for
  the provider and its resource
  targets.
  """
  @spec create_resource_provider(map(), create_resource_provider_input(), list()) ::
          {:ok, create_resource_provider_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_resource_provider_errors()}
  def create_resource_provider(%Client{} = client, input, options \\ []) do
    url_path = "/resources/providers"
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
  Deletes the specified appliance.
  """
  @spec delete_appliance(map(), String.t() | atom(), delete_appliance_input(), list()) ::
          {:ok, delete_appliance_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def delete_appliance(%Client{} = client, appliance_arn, input, options \\ []) do
    url_path = "/appliances/appliance/#{AWS.Util.encode_uri(appliance_arn)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"Force", "force"}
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
  Deletes the specified node from an appliance.
  """
  @spec delete_node(map(), String.t() | atom(), String.t() | atom(), delete_node_input(), list()) ::
          {:ok, delete_node_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def delete_node(%Client{} = client, appliance_arn, node_arn, input, options \\ []) do
    url_path =
      "/appliances/appliance/#{AWS.Util.encode_uri(appliance_arn)}/node/#{AWS.Util.encode_uri(node_arn)}"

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
  Deletes the specified resource provider.
  """
  @spec delete_resource_provider(
          map(),
          String.t() | atom(),
          delete_resource_provider_input(),
          list()
        ) ::
          {:ok, delete_resource_provider_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def delete_resource_provider(%Client{} = client, arn, input, options \\ []) do
    url_path = "/resources/providers/#{AWS.Util.encode_uri(arn)}"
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
  Deletes the specified resource target.
  """
  @spec delete_resource_target(map(), String.t() | atom(), delete_resource_target_input(), list()) ::
          {:ok, delete_resource_target_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def delete_resource_target(%Client{} = client, arn, input, options \\ []) do
    url_path = "/resources/targets/#{AWS.Util.encode_uri(arn)}"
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
  Returns activation credentials and image information for the specified
  appliance.
  """
  @spec get_activation_credentials(map(), String.t() | atom(), list()) ::
          {:ok, get_activation_credentials_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def get_activation_credentials(%Client{} = client, appliance_arn, options \\ []) do
    url_path = "/appliances/activation-credentials/#{AWS.Util.encode_uri(appliance_arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the agent installer download URL and version for the specified appliance
  and platform.
  """
  @spec get_agent_download(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_agent_download_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def get_agent_download(%Client{} = client, appliance_arn, platform, options \\ []) do
    url_path = "/appliances/appliance/#{AWS.Util.encode_uri(appliance_arn)}/agent"
    headers = []
    query_params = []

    query_params =
      if !is_nil(platform) do
        [{"platform", platform} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the current auto-upgrade settings for an appliance.
  """
  @spec get_agent_upgrade_settings(map(), String.t() | atom(), list()) ::
          {:ok, get_agent_upgrade_settings_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def get_agent_upgrade_settings(%Client{} = client, appliance_arn, options \\ []) do
    url_path =
      "/appliances/appliance/#{AWS.Util.encode_uri(appliance_arn)}/agent-upgrade-settings"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the configuration and status of the specified appliance.

  To retrieve the nodes belonging to the
  appliance, use ListNodes.
  """
  @spec get_appliance(map(), String.t() | atom(), list()) ::
          {:ok, get_appliance_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def get_appliance(%Client{} = client, appliance_arn, options \\ []) do
    url_path = "/appliances/appliance/#{AWS.Util.encode_uri(appliance_arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns appliance sizing recommendations for the specified workloads and
  projection period.
  """
  @spec get_appliance_sizing_recommendation(
          map(),
          get_appliance_sizing_recommendation_input(),
          list()
        ) ::
          {:ok, get_appliance_sizing_recommendation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def get_appliance_sizing_recommendation(%Client{} = client, input, options \\ []) do
    url_path = "/appliances/sizing-recommendation"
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
  Returns information about the specified appliance node.
  """
  @spec get_node(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_node_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def get_node(%Client{} = client, appliance_arn, node_arn, options \\ []) do
    url_path =
      "/appliances/appliance/#{AWS.Util.encode_uri(appliance_arn)}/node/#{AWS.Util.encode_uri(node_arn)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns configuration, metadata, and status information for the specified
  resource provider.
  """
  @spec get_resource_provider(map(), String.t() | atom(), list()) ::
          {:ok, get_resource_provider_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def get_resource_provider(%Client{} = client, arn, options \\ []) do
    url_path = "/resources/providers/#{AWS.Util.encode_uri(arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns configuration, metadata, and status information for the specified
  resource target.
  """
  @spec get_resource_target(map(), String.t() | atom(), list()) ::
          {:ok, get_resource_target_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def get_resource_target(%Client{} = client, arn, options \\ []) do
    url_path = "/resources/targets/#{AWS.Util.encode_uri(arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a list of appliances.

  Use the pagination token to retrieve additional results.
  """
  @spec list_appliances(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_appliances_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def list_appliances(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/appliances/appliance"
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
  Returns a list of disks attached to the specified appliance node.

  Use the pagination token to retrieve
  additional results.
  """
  @spec list_disks(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_disks_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def list_disks(
        %Client{} = client,
        appliance_arn,
        node_arn,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/appliances/appliance/#{AWS.Util.encode_uri(appliance_arn)}/node/#{AWS.Util.encode_uri(node_arn)}/disks"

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
  Returns a list of nodes belonging to the specified appliance.

  Use the pagination token to retrieve
  additional results.
  """
  @spec list_nodes(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_nodes_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def list_nodes(
        %Client{} = client,
        appliance_arn,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/appliances/appliance/#{AWS.Util.encode_uri(appliance_arn)}/nodes"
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
  Returns a list of resource providers, optionally filtered by appliance or
  provider type.

  Use the pagination
  token to retrieve additional results.
  """
  @spec list_resource_providers(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_resource_providers_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def list_resource_providers(
        %Client{} = client,
        appliance_arn \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        resource_provider_type \\ nil,
        options \\ []
      ) do
    url_path = "/resources/providers"
    headers = []
    query_params = []

    query_params =
      if !is_nil(appliance_arn) do
        [{"applianceArn", appliance_arn} | query_params]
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
      if !is_nil(resource_provider_type) do
        [{"resourceProviderType", resource_provider_type} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a list of resource targets, optionally filtered by resource provider or
  target type.

  Use the pagination
  token to retrieve additional results.
  """
  @spec list_resource_targets(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_resource_targets_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def list_resource_targets(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        resource_provider_arn \\ nil,
        resource_target_type \\ nil,
        options \\ []
      ) do
    url_path = "/resources/targets"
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
      if !is_nil(resource_provider_arn) do
        [{"resourceProviderArn", resource_provider_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(resource_target_type) do
        [{"resourceTargetType", resource_target_type} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the tags associated with the specified resource.
  """
  @spec list_tags(map(), String.t() | atom(), list()) ::
          {:ok, list_tags_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def list_tags(%Client{} = client, resource_arn, options \\ []) do
    url_path = "/tags/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Configures per-appliance daily auto-upgrade settings.

  When `EnableAutoUpgrade` is true, `StartHourUtc` and `EndHourUtc` are required
  and define
  the daily UTC window during which the appliance may be upgraded automatically.
  The upgrade fires once daily at a random time within the configured window.

  Validation rules:
  - If EnableAutoUpgrade=true, StartHourUtc and EndHourUtc MUST both be provided.
  - If EnableAutoUpgrade=false, StartHourUtc and EndHourUtc are ignored.
  - Wrap-around is supported (e.g., StartHourUtc=22, EndHourUtc=4 means 10pm-4am
  UTC).
  - Window must be ≥1 hour (StartHourUtc != EndHourUtc).
  """
  @spec put_agent_upgrade_settings(
          map(),
          String.t() | atom(),
          put_agent_upgrade_settings_input(),
          list()
        ) ::
          {:ok, put_agent_upgrade_settings_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def put_agent_upgrade_settings(%Client{} = client, appliance_arn, input, options \\ []) do
    url_path =
      "/appliances/appliance/#{AWS.Util.encode_uri(appliance_arn)}/agent-upgrade-settings"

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
  Starts an agent upgrade for the specified resource provider.

  Returns the date and time that the upgrade
  started.
  """
  @spec start_resource_provider_agent_upgrade(
          map(),
          String.t() | atom(),
          start_resource_provider_agent_upgrade_input(),
          list()
        ) ::
          {:ok, start_resource_provider_agent_upgrade_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def start_resource_provider_agent_upgrade(%Client{} = client, arn, input, options \\ []) do
    url_path = "/resources/providers/#{AWS.Util.encode_uri(arn)}/agent-upgrade"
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
  Starts migration of the specified resource provider to another appliance.

  Returns the date and time that
  migration started.
  """
  @spec start_resource_provider_migration(
          map(),
          String.t() | atom(),
          start_resource_provider_migration_input(),
          list()
        ) ::
          {:ok, start_resource_provider_migration_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def start_resource_provider_migration(%Client{} = client, arn, input, options \\ []) do
    url_path = "/resources/providers/#{AWS.Util.encode_uri(arn)}/migrate"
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
  Starts synchronization of the resource targets for the specified resource
  provider.

  Returns the date and time
  that synchronization started.
  """
  @spec start_resource_provider_sync(
          map(),
          String.t() | atom(),
          start_resource_provider_sync_input(),
          list()
        ) ::
          {:ok, start_resource_provider_sync_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def start_resource_provider_sync(%Client{} = client, arn, input, options \\ []) do
    url_path = "/resources/providers/#{AWS.Util.encode_uri(arn)}/sync"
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
  Adds or updates tags on the specified resource.
  """
  @spec tag_resource(map(), String.t() | atom(), tag_resource_input(), list()) ::
          {:ok, tag_resource_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, tag_resource_errors()}
  def tag_resource(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/tags/#{AWS.Util.encode_uri(resource_arn)}/add"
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
  Removes the specified tags from a resource.
  """
  @spec untag_resource(map(), String.t() | atom(), untag_resource_input(), list()) ::
          {:ok, untag_resource_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def untag_resource(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/tags/#{AWS.Util.encode_uri(resource_arn)}/remove"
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
  Updates the name, configuration, or operation mode of the specified appliance.
  """
  @spec update_appliance(map(), String.t() | atom(), update_appliance_input(), list()) ::
          {:ok, update_appliance_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def update_appliance(%Client{} = client, appliance_arn, input, options \\ []) do
    url_path = "/appliances/appliance/#{AWS.Util.encode_uri(appliance_arn)}"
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
  Updates the configuration of the specified resource provider.
  """
  @spec update_resource_provider(
          map(),
          String.t() | atom(),
          update_resource_provider_input(),
          list()
        ) ::
          {:ok, update_resource_provider_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def update_resource_provider(%Client{} = client, arn, input, options \\ []) do
    url_path = "/resources/providers/#{AWS.Util.encode_uri(arn)}"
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
  Updates the name or backup configuration of the specified resource target.
  """
  @spec update_resource_target(map(), String.t() | atom(), update_resource_target_input(), list()) ::
          {:ok, update_resource_target_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def update_resource_target(%Client{} = client, arn, input, options \\ []) do
    url_path = "/resources/targets/#{AWS.Util.encode_uri(arn)}"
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
  Verifies the specified nodes, which must have a status of
  `PENDING_VERIFICATION`, so that they can be
  added to the appliance.

  Returns the updated management status of each node.
  """
  @spec verify_nodes(map(), verify_nodes_input(), list()) ::
          {:ok, verify_nodes_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def verify_nodes(%Client{} = client, input, options \\ []) do
    url_path = "/appliances/node/verify-nodes"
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
