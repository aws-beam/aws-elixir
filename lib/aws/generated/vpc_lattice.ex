# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.VPCLattice do
  @moduledoc """
  Amazon VPC Lattice is a fully managed application networking service that you
  use to connect, secure, and monitor all of your services across multiple
  accounts and virtual private clouds (VPCs).

  Amazon VPC Lattice interconnects your microservices and legacy services within a
  logical boundary, so that you can discover and manage them more efficiently. For
  more information, see the [Amazon VPC Lattice User Guide](https://docs.aws.amazon.com/vpc-lattice/latest/ug/)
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

      access_log_subscription_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "destinationArn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "resourceArn" => String.t() | atom(),
        "resourceId" => String.t() | atom(),
        "serviceNetworkLogType" => String.t() | atom()
      }

  """
  @type access_log_subscription_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      arn_resource() :: %{
        "arn" => String.t() | atom()
      }

  """
  @type arn_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_update_rule_request() :: %{
        required("rules") => list(rule_update())
      }

  """
  @type batch_update_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_update_rule_response() :: %{
        optional("successful") => list(rule_update_success()),
        optional("unsuccessful") => list(rule_update_failure())
      }

  """
  @type batch_update_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cidr_resource() :: %{
        "cidrRanges" => list(String.t() | atom())
      }

  """
  @type cidr_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => [String.t() | atom()],
        "resourceId" => [String.t() | atom()],
        "resourceType" => [String.t() | atom()]
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_access_log_subscription_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("serviceNetworkLogType") => String.t() | atom(),
        optional("tags") => map(),
        required("destinationArn") => String.t() | atom(),
        required("resourceIdentifier") => String.t() | atom()
      }

  """
  @type create_access_log_subscription_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_access_log_subscription_response() :: %{
        optional("serviceNetworkLogType") => String.t() | atom(),
        required("arn") => String.t() | atom(),
        required("destinationArn") => String.t() | atom(),
        required("id") => String.t() | atom(),
        required("resourceArn") => String.t() | atom(),
        required("resourceId") => String.t() | atom()
      }

  """
  @type create_access_log_subscription_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_listener_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("port") => integer(),
        optional("tags") => map(),
        required("defaultAction") => list(),
        required("name") => String.t() | atom(),
        required("protocol") => String.t() | atom()
      }

  """
  @type create_listener_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_listener_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("defaultAction") => list(),
        optional("id") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        optional("port") => integer(),
        optional("protocol") => String.t() | atom(),
        optional("serviceArn") => String.t() | atom(),
        optional("serviceId") => String.t() | atom()
      }

  """
  @type create_listener_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_resource_configuration_request() :: %{
        optional("allowAssociationToShareableServiceNetwork") => boolean(),
        optional("clientToken") => String.t() | atom(),
        optional("customDomainName") => String.t() | atom(),
        optional("domainVerificationIdentifier") => String.t() | atom(),
        optional("groupDomain") => String.t() | atom(),
        optional("portRanges") => list(String.t() | atom()),
        optional("protocol") => list(any()),
        optional("resourceConfigurationDefinition") => list(),
        optional("resourceConfigurationGroupIdentifier") => String.t() | atom(),
        optional("resourceGatewayIdentifier") => String.t() | atom(),
        optional("tags") => map(),
        required("name") => String.t() | atom(),
        required("type") => list(any())
      }

  """
  @type create_resource_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_resource_configuration_response() :: %{
        "allowAssociationToShareableServiceNetwork" => boolean(),
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customDomainName" => String.t() | atom(),
        "domainVerificationArn" => String.t() | atom(),
        "domainVerificationId" => String.t() | atom(),
        "failureReason" => [String.t() | atom()],
        "groupDomain" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "portRanges" => list(String.t() | atom()),
        "protocol" => list(any()),
        "resourceConfigurationDefinition" => list(),
        "resourceConfigurationGroupId" => String.t() | atom(),
        "resourceGatewayId" => String.t() | atom(),
        "status" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type create_resource_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_resource_gateway_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("ipAddressType") => String.t() | atom(),
        optional("ipv4AddressesPerEni") => integer(),
        optional("resourceConfigDnsResolution") => String.t() | atom(),
        optional("securityGroupIds") => list(String.t() | atom()),
        optional("subnetIds") => list(String.t() | atom()),
        optional("tags") => map(),
        optional("vpcIdentifier") => String.t() | atom(),
        required("name") => String.t() | atom()
      }

  """
  @type create_resource_gateway_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_resource_gateway_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "ipAddressType" => String.t() | atom(),
        "ipv4AddressesPerEni" => integer(),
        "name" => String.t() | atom(),
        "resourceConfigDnsResolution" => String.t() | atom(),
        "securityGroupIds" => list(String.t() | atom()),
        "status" => String.t() | atom(),
        "subnetIds" => list(String.t() | atom()),
        "vpcIdentifier" => String.t() | atom()
      }

  """
  @type create_resource_gateway_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_rule_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("tags") => map(),
        required("action") => list(),
        required("match") => list(),
        required("name") => String.t() | atom(),
        required("priority") => integer()
      }

  """
  @type create_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_rule_response() :: %{
        optional("action") => list(),
        optional("arn") => String.t() | atom(),
        optional("id") => String.t() | atom(),
        optional("match") => list(),
        optional("name") => String.t() | atom(),
        optional("priority") => integer()
      }

  """
  @type create_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_network_request() :: %{
        optional("authType") => String.t() | atom(),
        optional("clientToken") => String.t() | atom(),
        optional("sharingConfig") => sharing_config(),
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_service_network_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_network_resource_association_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("privateDnsEnabled") => boolean(),
        optional("tags") => map(),
        required("resourceConfigurationIdentifier") => String.t() | atom(),
        required("serviceNetworkIdentifier") => String.t() | atom()
      }

  """
  @type create_service_network_resource_association_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_network_resource_association_response() :: %{
        "arn" => String.t() | atom(),
        "createdBy" => String.t() | atom(),
        "id" => String.t() | atom(),
        "privateDnsEnabled" => boolean(),
        "status" => String.t() | atom()
      }

  """
  @type create_service_network_resource_association_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      create_service_network_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("authType") => String.t() | atom(),
        optional("id") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        optional("sharingConfig") => sharing_config()
      }

  """
  @type create_service_network_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_network_service_association_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("tags") => map(),
        required("serviceIdentifier") => String.t() | atom(),
        required("serviceNetworkIdentifier") => String.t() | atom()
      }

  """
  @type create_service_network_service_association_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_network_service_association_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("createdBy") => String.t() | atom(),
        optional("customDomainName") => String.t() | atom(),
        optional("dnsEntry") => dns_entry(),
        optional("id") => String.t() | atom(),
        optional("status") => String.t() | atom()
      }

  """
  @type create_service_network_service_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_network_vpc_association_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("dnsOptions") => dns_options(),
        optional("privateDnsEnabled") => boolean(),
        optional("securityGroupIds") => list(String.t() | atom()),
        optional("tags") => map(),
        required("serviceNetworkIdentifier") => String.t() | atom(),
        required("vpcIdentifier") => String.t() | atom()
      }

  """
  @type create_service_network_vpc_association_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_network_vpc_association_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("createdBy") => String.t() | atom(),
        optional("dnsOptions") => dns_options(),
        optional("id") => String.t() | atom(),
        optional("privateDnsEnabled") => boolean(),
        optional("securityGroupIds") => list(String.t() | atom()),
        optional("status") => String.t() | atom()
      }

  """
  @type create_service_network_vpc_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_request() :: %{
        optional("authType") => String.t() | atom(),
        optional("certificateArn") => String.t() | atom(),
        optional("clientToken") => String.t() | atom(),
        optional("customDomainName") => String.t() | atom(),
        optional("idleTimeoutSeconds") => integer(),
        optional("maxRequestDurationSeconds") => integer(),
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_service_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_service_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("authType") => String.t() | atom(),
        optional("certificateArn") => String.t() | atom(),
        optional("customDomainName") => String.t() | atom(),
        optional("dnsEntry") => dns_entry(),
        optional("id") => String.t() | atom(),
        optional("idleTimeoutSeconds") => integer(),
        optional("maxRequestDurationSeconds") => integer(),
        optional("name") => String.t() | atom(),
        optional("status") => String.t() | atom()
      }

  """
  @type create_service_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_target_group_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("config") => target_group_config(),
        optional("tags") => map(),
        required("name") => String.t() | atom(),
        required("type") => String.t() | atom()
      }

  """
  @type create_target_group_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_target_group_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("config") => target_group_config(),
        optional("id") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        optional("status") => String.t() | atom(),
        optional("type") => String.t() | atom()
      }

  """
  @type create_target_group_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_access_log_subscription_request() :: %{}

  """
  @type delete_access_log_subscription_request() :: %{}

  @typedoc """

  ## Example:

      delete_access_log_subscription_response() :: %{}

  """
  @type delete_access_log_subscription_response() :: %{}

  @typedoc """

  ## Example:

      delete_auth_policy_request() :: %{}

  """
  @type delete_auth_policy_request() :: %{}

  @typedoc """

  ## Example:

      delete_auth_policy_response() :: %{}

  """
  @type delete_auth_policy_response() :: %{}

  @typedoc """

  ## Example:

      delete_domain_verification_request() :: %{}

  """
  @type delete_domain_verification_request() :: %{}

  @typedoc """

  ## Example:

      delete_domain_verification_response() :: %{}

  """
  @type delete_domain_verification_response() :: %{}

  @typedoc """

  ## Example:

      delete_listener_request() :: %{}

  """
  @type delete_listener_request() :: %{}

  @typedoc """

  ## Example:

      delete_listener_response() :: %{}

  """
  @type delete_listener_response() :: %{}

  @typedoc """

  ## Example:

      delete_resource_configuration_request() :: %{}

  """
  @type delete_resource_configuration_request() :: %{}

  @typedoc """

  ## Example:

      delete_resource_configuration_response() :: %{}

  """
  @type delete_resource_configuration_response() :: %{}

  @typedoc """

  ## Example:

      delete_resource_endpoint_association_request() :: %{}

  """
  @type delete_resource_endpoint_association_request() :: %{}

  @typedoc """

  ## Example:

      delete_resource_endpoint_association_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "resourceConfigurationArn" => String.t() | atom(),
        "resourceConfigurationId" => String.t() | atom(),
        "vpcEndpointId" => String.t() | atom()
      }

  """
  @type delete_resource_endpoint_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_resource_gateway_request() :: %{}

  """
  @type delete_resource_gateway_request() :: %{}

  @typedoc """

  ## Example:

      delete_resource_gateway_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => String.t() | atom()
      }

  """
  @type delete_resource_gateway_response() :: %{(String.t() | atom()) => any()}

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

      delete_rule_request() :: %{}

  """
  @type delete_rule_request() :: %{}

  @typedoc """

  ## Example:

      delete_rule_response() :: %{}

  """
  @type delete_rule_response() :: %{}

  @typedoc """

  ## Example:

      delete_service_network_request() :: %{}

  """
  @type delete_service_network_request() :: %{}

  @typedoc """

  ## Example:

      delete_service_network_resource_association_request() :: %{}

  """
  @type delete_service_network_resource_association_request() :: %{}

  @typedoc """

  ## Example:

      delete_service_network_resource_association_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "status" => String.t() | atom()
      }

  """
  @type delete_service_network_resource_association_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      delete_service_network_response() :: %{}

  """
  @type delete_service_network_response() :: %{}

  @typedoc """

  ## Example:

      delete_service_network_service_association_request() :: %{}

  """
  @type delete_service_network_service_association_request() :: %{}

  @typedoc """

  ## Example:

      delete_service_network_service_association_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("id") => String.t() | atom(),
        optional("status") => String.t() | atom()
      }

  """
  @type delete_service_network_service_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_service_network_vpc_association_request() :: %{}

  """
  @type delete_service_network_vpc_association_request() :: %{}

  @typedoc """

  ## Example:

      delete_service_network_vpc_association_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("id") => String.t() | atom(),
        optional("status") => String.t() | atom()
      }

  """
  @type delete_service_network_vpc_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_service_request() :: %{}

  """
  @type delete_service_request() :: %{}

  @typedoc """

  ## Example:

      delete_service_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("id") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        optional("status") => String.t() | atom()
      }

  """
  @type delete_service_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_target_group_request() :: %{}

  """
  @type delete_target_group_request() :: %{}

  @typedoc """

  ## Example:

      delete_target_group_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("id") => String.t() | atom(),
        optional("status") => String.t() | atom()
      }

  """
  @type delete_target_group_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deregister_targets_request() :: %{
        required("targets") => list(target())
      }

  """
  @type deregister_targets_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deregister_targets_response() :: %{
        optional("successful") => list(target()),
        optional("unsuccessful") => list(target_failure())
      }

  """
  @type deregister_targets_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dns_entry() :: %{
        "domainName" => [String.t() | atom()],
        "hostedZoneId" => [String.t() | atom()]
      }

  """
  @type dns_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dns_options() :: %{
        "privateDnsPreference" => String.t() | atom(),
        "privateDnsSpecifiedDomains" => list(String.t() | atom())
      }

  """
  @type dns_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dns_resource() :: %{
        "domainName" => String.t() | atom(),
        "ipAddressType" => String.t() | atom()
      }

  """
  @type dns_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      domain_verification_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "domainName" => String.t() | atom(),
        "id" => String.t() | atom(),
        "lastVerifiedTime" => non_neg_integer(),
        "status" => String.t() | atom(),
        "tags" => map(),
        "txtMethodConfig" => txt_method_config()
      }

  """
  @type domain_verification_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      fixed_response_action() :: %{
        "statusCode" => integer()
      }

  """
  @type fixed_response_action() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      forward_action() :: %{
        "targetGroups" => list(weighted_target_group())
      }

  """
  @type forward_action() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_access_log_subscription_request() :: %{}

  """
  @type get_access_log_subscription_request() :: %{}

  @typedoc """

  ## Example:

      get_access_log_subscription_response() :: %{
        optional("serviceNetworkLogType") => String.t() | atom(),
        required("arn") => String.t() | atom(),
        required("createdAt") => non_neg_integer(),
        required("destinationArn") => String.t() | atom(),
        required("id") => String.t() | atom(),
        required("lastUpdatedAt") => non_neg_integer(),
        required("resourceArn") => String.t() | atom(),
        required("resourceId") => String.t() | atom()
      }

  """
  @type get_access_log_subscription_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_auth_policy_request() :: %{}

  """
  @type get_auth_policy_request() :: %{}

  @typedoc """

  ## Example:

      get_auth_policy_response() :: %{
        optional("createdAt") => non_neg_integer(),
        optional("lastUpdatedAt") => non_neg_integer(),
        optional("policy") => String.t() | atom(),
        optional("state") => String.t() | atom()
      }

  """
  @type get_auth_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_domain_verification_request() :: %{}

  """
  @type get_domain_verification_request() :: %{}

  @typedoc """

  ## Example:

      get_domain_verification_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "domainName" => String.t() | atom(),
        "id" => String.t() | atom(),
        "lastVerifiedTime" => non_neg_integer(),
        "status" => String.t() | atom(),
        "tags" => map(),
        "txtMethodConfig" => txt_method_config()
      }

  """
  @type get_domain_verification_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_listener_request() :: %{}

  """
  @type get_listener_request() :: %{}

  @typedoc """

  ## Example:

      get_listener_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("createdAt") => non_neg_integer(),
        optional("defaultAction") => list(),
        optional("id") => String.t() | atom(),
        optional("lastUpdatedAt") => non_neg_integer(),
        optional("name") => String.t() | atom(),
        optional("port") => integer(),
        optional("protocol") => String.t() | atom(),
        optional("serviceArn") => String.t() | atom(),
        optional("serviceId") => String.t() | atom()
      }

  """
  @type get_listener_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resource_configuration_request() :: %{}

  """
  @type get_resource_configuration_request() :: %{}

  @typedoc """

  ## Example:

      get_resource_configuration_response() :: %{
        "allowAssociationToShareableServiceNetwork" => boolean(),
        "amazonManaged" => boolean(),
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customDomainName" => String.t() | atom(),
        "domainVerificationArn" => String.t() | atom(),
        "domainVerificationId" => String.t() | atom(),
        "domainVerificationStatus" => String.t() | atom(),
        "failureReason" => [String.t() | atom()],
        "groupDomain" => String.t() | atom(),
        "id" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "portRanges" => list(String.t() | atom()),
        "protocol" => list(any()),
        "resourceConfigurationDefinition" => list(),
        "resourceConfigurationGroupId" => String.t() | atom(),
        "resourceGatewayId" => String.t() | atom(),
        "status" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type get_resource_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resource_gateway_request() :: %{}

  """
  @type get_resource_gateway_request() :: %{}

  @typedoc """

  ## Example:

      get_resource_gateway_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "id" => String.t() | atom(),
        "ipAddressType" => String.t() | atom(),
        "ipv4AddressesPerEni" => integer(),
        "lastUpdatedAt" => non_neg_integer(),
        "managedBy" => [String.t() | atom()],
        "name" => String.t() | atom(),
        "resourceConfigDnsResolution" => String.t() | atom(),
        "securityGroupIds" => list(String.t() | atom()),
        "serviceManaged" => [boolean()],
        "status" => String.t() | atom(),
        "subnetIds" => list(String.t() | atom()),
        "vpcId" => String.t() | atom()
      }

  """
  @type get_resource_gateway_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resource_policy_request() :: %{}

  """
  @type get_resource_policy_request() :: %{}

  @typedoc """

  ## Example:

      get_resource_policy_response() :: %{
        optional("policy") => String.t() | atom()
      }

  """
  @type get_resource_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_rule_request() :: %{}

  """
  @type get_rule_request() :: %{}

  @typedoc """

  ## Example:

      get_rule_response() :: %{
        optional("action") => list(),
        optional("arn") => String.t() | atom(),
        optional("createdAt") => non_neg_integer(),
        optional("id") => String.t() | atom(),
        optional("isDefault") => boolean(),
        optional("lastUpdatedAt") => non_neg_integer(),
        optional("match") => list(),
        optional("name") => String.t() | atom(),
        optional("priority") => integer()
      }

  """
  @type get_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_service_network_request() :: %{}

  """
  @type get_service_network_request() :: %{}

  @typedoc """

  ## Example:

      get_service_network_resource_association_request() :: %{}

  """
  @type get_service_network_resource_association_request() :: %{}

  @typedoc """

  ## Example:

      get_service_network_resource_association_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "createdBy" => String.t() | atom(),
        "dnsEntry" => dns_entry(),
        "domainVerificationStatus" => String.t() | atom(),
        "failureCode" => [String.t() | atom()],
        "failureReason" => [String.t() | atom()],
        "id" => String.t() | atom(),
        "isManagedAssociation" => boolean(),
        "lastUpdatedAt" => non_neg_integer(),
        "privateDnsEnabled" => boolean(),
        "privateDnsEntry" => dns_entry(),
        "resourceConfigurationArn" => String.t() | atom(),
        "resourceConfigurationId" => String.t() | atom(),
        "resourceConfigurationName" => String.t() | atom(),
        "serviceNetworkArn" => String.t() | atom(),
        "serviceNetworkId" => String.t() | atom(),
        "serviceNetworkName" => String.t() | atom(),
        "status" => String.t() | atom()
      }

  """
  @type get_service_network_resource_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_service_network_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("authType") => String.t() | atom(),
        optional("createdAt") => non_neg_integer(),
        optional("id") => String.t() | atom(),
        optional("lastUpdatedAt") => non_neg_integer(),
        optional("name") => String.t() | atom(),
        optional("numberOfAssociatedServices") => [float()],
        optional("numberOfAssociatedVPCs") => [float()],
        optional("sharingConfig") => sharing_config()
      }

  """
  @type get_service_network_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_service_network_service_association_request() :: %{}

  """
  @type get_service_network_service_association_request() :: %{}

  @typedoc """

  ## Example:

      get_service_network_service_association_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("createdAt") => non_neg_integer(),
        optional("createdBy") => String.t() | atom(),
        optional("customDomainName") => String.t() | atom(),
        optional("dnsEntry") => dns_entry(),
        optional("failureCode") => [String.t() | atom()],
        optional("failureMessage") => [String.t() | atom()],
        optional("id") => String.t() | atom(),
        optional("serviceArn") => String.t() | atom(),
        optional("serviceId") => String.t() | atom(),
        optional("serviceName") => String.t() | atom(),
        optional("serviceNetworkArn") => String.t() | atom(),
        optional("serviceNetworkId") => String.t() | atom(),
        optional("serviceNetworkName") => String.t() | atom(),
        optional("status") => String.t() | atom()
      }

  """
  @type get_service_network_service_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_service_network_vpc_association_request() :: %{}

  """
  @type get_service_network_vpc_association_request() :: %{}

  @typedoc """

  ## Example:

      get_service_network_vpc_association_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("createdAt") => non_neg_integer(),
        optional("createdBy") => String.t() | atom(),
        optional("dnsOptions") => dns_options(),
        optional("failureCode") => [String.t() | atom()],
        optional("failureMessage") => [String.t() | atom()],
        optional("id") => String.t() | atom(),
        optional("lastUpdatedAt") => non_neg_integer(),
        optional("privateDnsEnabled") => boolean(),
        optional("securityGroupIds") => list(String.t() | atom()),
        optional("serviceNetworkArn") => String.t() | atom(),
        optional("serviceNetworkId") => String.t() | atom(),
        optional("serviceNetworkName") => String.t() | atom(),
        optional("status") => String.t() | atom(),
        optional("vpcId") => String.t() | atom()
      }

  """
  @type get_service_network_vpc_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_service_request() :: %{}

  """
  @type get_service_request() :: %{}

  @typedoc """

  ## Example:

      get_service_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("authType") => String.t() | atom(),
        optional("certificateArn") => String.t() | atom(),
        optional("createdAt") => non_neg_integer(),
        optional("customDomainName") => String.t() | atom(),
        optional("dnsEntry") => dns_entry(),
        optional("failureCode") => String.t() | atom(),
        optional("failureMessage") => String.t() | atom(),
        optional("id") => String.t() | atom(),
        optional("idleTimeoutSeconds") => integer(),
        optional("lastUpdatedAt") => non_neg_integer(),
        optional("maxRequestDurationSeconds") => integer(),
        optional("name") => String.t() | atom(),
        optional("status") => String.t() | atom()
      }

  """
  @type get_service_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_target_group_request() :: %{}

  """
  @type get_target_group_request() :: %{}

  @typedoc """

  ## Example:

      get_target_group_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("config") => target_group_config(),
        optional("createdAt") => non_neg_integer(),
        optional("failureCode") => [String.t() | atom()],
        optional("failureMessage") => [String.t() | atom()],
        optional("id") => String.t() | atom(),
        optional("lastUpdatedAt") => non_neg_integer(),
        optional("name") => String.t() | atom(),
        optional("serviceArns") => list(String.t() | atom()),
        optional("status") => String.t() | atom(),
        optional("type") => String.t() | atom()
      }

  """
  @type get_target_group_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      header_match() :: %{
        "caseSensitive" => boolean(),
        "match" => list(),
        "name" => String.t() | atom()
      }

  """
  @type header_match() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      health_check_config() :: %{
        "enabled" => boolean(),
        "healthCheckIntervalSeconds" => integer(),
        "healthCheckTimeoutSeconds" => integer(),
        "healthyThresholdCount" => integer(),
        "matcher" => list(),
        "path" => String.t() | atom(),
        "port" => integer(),
        "protocol" => String.t() | atom(),
        "protocolVersion" => String.t() | atom(),
        "unhealthyThresholdCount" => integer()
      }

  """
  @type health_check_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      http_match() :: %{
        "headerMatches" => list(header_match()),
        "method" => String.t() | atom(),
        "pathMatch" => path_match()
      }

  """
  @type http_match() :: %{(String.t() | atom()) => any()}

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

      ip_resource() :: %{
        "ipAddress" => String.t() | atom()
      }

  """
  @type ip_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_access_log_subscriptions_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("resourceIdentifier") => String.t() | atom()
      }

  """
  @type list_access_log_subscriptions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_access_log_subscriptions_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("items") => list(access_log_subscription_summary())
      }

  """
  @type list_access_log_subscriptions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domain_verifications_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_domain_verifications_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domain_verifications_response() :: %{
        "items" => list(domain_verification_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_domain_verifications_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_listeners_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_listeners_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_listeners_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("items") => list(listener_summary())
      }

  """
  @type list_listeners_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resource_configurations_request() :: %{
        optional("domainVerificationIdentifier") => String.t() | atom(),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("resourceConfigurationGroupIdentifier") => String.t() | atom(),
        optional("resourceGatewayIdentifier") => String.t() | atom()
      }

  """
  @type list_resource_configurations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resource_configurations_response() :: %{
        "items" => list(resource_configuration_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_resource_configurations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resource_endpoint_associations_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("resourceEndpointAssociationIdentifier") => String.t() | atom(),
        optional("vpcEndpointId") => String.t() | atom(),
        optional("vpcEndpointOwner") => String.t() | atom(),
        required("resourceConfigurationIdentifier") => String.t() | atom()
      }

  """
  @type list_resource_endpoint_associations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resource_endpoint_associations_response() :: %{
        "items" => list(resource_endpoint_association_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_resource_endpoint_associations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resource_gateways_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_resource_gateways_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_resource_gateways_response() :: %{
        "items" => list(resource_gateway_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_resource_gateways_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_rules_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_rules_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_rules_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("items") => list(rule_summary())
      }

  """
  @type list_rules_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_network_resource_associations_request() :: %{
        optional("includeChildren") => [boolean()],
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("resourceConfigurationIdentifier") => String.t() | atom(),
        optional("serviceNetworkIdentifier") => String.t() | atom()
      }

  """
  @type list_service_network_resource_associations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_network_resource_associations_response() :: %{
        "items" => list(service_network_resource_association_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_service_network_resource_associations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_network_service_associations_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("serviceIdentifier") => String.t() | atom(),
        optional("serviceNetworkIdentifier") => String.t() | atom()
      }

  """
  @type list_service_network_service_associations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_network_service_associations_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("items") => list(service_network_service_association_summary())
      }

  """
  @type list_service_network_service_associations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_network_vpc_associations_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("serviceNetworkIdentifier") => String.t() | atom(),
        optional("vpcIdentifier") => String.t() | atom()
      }

  """
  @type list_service_network_vpc_associations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_network_vpc_associations_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("items") => list(service_network_vpc_association_summary())
      }

  """
  @type list_service_network_vpc_associations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_network_vpc_endpoint_associations_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("serviceNetworkIdentifier") => String.t() | atom()
      }

  """
  @type list_service_network_vpc_endpoint_associations_request() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      list_service_network_vpc_endpoint_associations_response() :: %{
        "items" => list(service_network_endpoint_association()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_service_network_vpc_endpoint_associations_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      list_service_networks_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_service_networks_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_service_networks_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("items") => list(service_network_summary())
      }

  """
  @type list_service_networks_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_services_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_services_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_services_response() :: %{
        optional("items") => list(service_summary()),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_services_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_request() :: %{}

  """
  @type list_tags_for_resource_request() :: %{}

  @typedoc """

  ## Example:

      list_tags_for_resource_response() :: %{
        optional("tags") => map()
      }

  """
  @type list_tags_for_resource_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_target_groups_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("targetGroupType") => String.t() | atom(),
        optional("vpcIdentifier") => String.t() | atom()
      }

  """
  @type list_target_groups_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_target_groups_response() :: %{
        optional("items") => list(target_group_summary()),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_target_groups_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_targets_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("targets") => list(target())
      }

  """
  @type list_targets_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_targets_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("items") => list(target_summary())
      }

  """
  @type list_targets_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      listener_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "id" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "port" => integer(),
        "protocol" => String.t() | atom()
      }

  """
  @type listener_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      path_match() :: %{
        "caseSensitive" => boolean(),
        "match" => list()
      }

  """
  @type path_match() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      payer_responsibility_entry() :: %{
        "payerResponsibilityType" => list(any()),
        "scope" => list(any())
      }

  """
  @type payer_responsibility_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_auth_policy_request() :: %{
        required("policy") => String.t() | atom()
      }

  """
  @type put_auth_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_auth_policy_response() :: %{
        optional("policy") => String.t() | atom(),
        optional("state") => String.t() | atom()
      }

  """
  @type put_auth_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_resource_policy_request() :: %{
        required("policy") => String.t() | atom()
      }

  """
  @type put_resource_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_resource_policy_response() :: %{}

  """
  @type put_resource_policy_response() :: %{}

  @typedoc """

  ## Example:

      register_targets_request() :: %{
        required("targets") => list(target())
      }

  """
  @type register_targets_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      register_targets_response() :: %{
        optional("successful") => list(target()),
        optional("unsuccessful") => list(target_failure())
      }

  """
  @type register_targets_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_configuration_summary() :: %{
        "amazonManaged" => boolean(),
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customDomainName" => String.t() | atom(),
        "domainVerificationId" => String.t() | atom(),
        "groupDomain" => String.t() | atom(),
        "id" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "resourceConfigurationGroupId" => String.t() | atom(),
        "resourceGatewayId" => String.t() | atom(),
        "status" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type resource_configuration_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_endpoint_association_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "createdBy" => String.t() | atom(),
        "id" => String.t() | atom(),
        "payerResponsibility" => list(payer_responsibility_entry()),
        "resourceConfigurationArn" => String.t() | atom(),
        "resourceConfigurationId" => String.t() | atom(),
        "resourceConfigurationName" => String.t() | atom(),
        "vpcEndpointId" => String.t() | atom(),
        "vpcEndpointOwner" => String.t() | atom()
      }

  """
  @type resource_endpoint_association_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_gateway_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "id" => String.t() | atom(),
        "ipAddressType" => String.t() | atom(),
        "ipv4AddressesPerEni" => integer(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "resourceConfigDnsResolution" => String.t() | atom(),
        "securityGroupIds" => list(String.t() | atom()),
        "status" => String.t() | atom(),
        "subnetIds" => list(String.t() | atom()),
        "vpcIdentifier" => String.t() | atom()
      }

  """
  @type resource_gateway_summary() :: %{(String.t() | atom()) => any()}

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

      rule_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "id" => String.t() | atom(),
        "isDefault" => boolean(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "priority" => integer()
      }

  """
  @type rule_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rule_update() :: %{
        "action" => list(),
        "match" => list(),
        "priority" => integer(),
        "ruleIdentifier" => String.t() | atom()
      }

  """
  @type rule_update() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rule_update_failure() :: %{
        "failureCode" => String.t() | atom(),
        "failureMessage" => String.t() | atom(),
        "ruleIdentifier" => String.t() | atom()
      }

  """
  @type rule_update_failure() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rule_update_success() :: %{
        "action" => list(),
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "isDefault" => boolean(),
        "match" => list(),
        "name" => String.t() | atom(),
        "priority" => integer()
      }

  """
  @type rule_update_success() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_network_endpoint_association() :: %{
        "createdAt" => non_neg_integer(),
        "id" => [String.t() | atom()],
        "serviceNetworkArn" => String.t() | atom(),
        "state" => [String.t() | atom()],
        "vpcEndpointId" => [String.t() | atom()],
        "vpcEndpointOwnerId" => [String.t() | atom()],
        "vpcId" => [String.t() | atom()]
      }

  """
  @type service_network_endpoint_association() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_network_resource_association_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "createdBy" => String.t() | atom(),
        "dnsEntry" => dns_entry(),
        "failureCode" => [String.t() | atom()],
        "id" => String.t() | atom(),
        "isManagedAssociation" => boolean(),
        "privateDnsEnabled" => boolean(),
        "privateDnsEntry" => dns_entry(),
        "resourceConfigurationArn" => String.t() | atom(),
        "resourceConfigurationId" => String.t() | atom(),
        "resourceConfigurationName" => String.t() | atom(),
        "serviceNetworkArn" => String.t() | atom(),
        "serviceNetworkId" => String.t() | atom(),
        "serviceNetworkName" => String.t() | atom(),
        "status" => String.t() | atom()
      }

  """
  @type service_network_resource_association_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_network_service_association_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "createdBy" => String.t() | atom(),
        "customDomainName" => String.t() | atom(),
        "dnsEntry" => dns_entry(),
        "id" => String.t() | atom(),
        "serviceArn" => String.t() | atom(),
        "serviceId" => String.t() | atom(),
        "serviceName" => String.t() | atom(),
        "serviceNetworkArn" => String.t() | atom(),
        "serviceNetworkId" => String.t() | atom(),
        "serviceNetworkName" => String.t() | atom(),
        "status" => String.t() | atom()
      }

  """
  @type service_network_service_association_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_network_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "id" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "numberOfAssociatedResourceConfigurations" => [float()],
        "numberOfAssociatedServices" => [float()],
        "numberOfAssociatedVPCs" => [float()]
      }

  """
  @type service_network_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_network_vpc_association_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "createdBy" => String.t() | atom(),
        "dnsOptions" => dns_options(),
        "id" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "privateDnsEnabled" => boolean(),
        "serviceNetworkArn" => String.t() | atom(),
        "serviceNetworkId" => String.t() | atom(),
        "serviceNetworkName" => String.t() | atom(),
        "status" => String.t() | atom(),
        "vpcId" => String.t() | atom()
      }

  """
  @type service_network_vpc_association_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "message" => [String.t() | atom()],
        "quotaCode" => [String.t() | atom()],
        "resourceId" => [String.t() | atom()],
        "resourceType" => [String.t() | atom()],
        "serviceCode" => [String.t() | atom()]
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customDomainName" => String.t() | atom(),
        "dnsEntry" => dns_entry(),
        "id" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "status" => String.t() | atom()
      }

  """
  @type service_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sharing_config() :: %{
        "enabled" => boolean()
      }

  """
  @type sharing_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_domain_verification_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("tags") => map(),
        required("domainName") => String.t() | atom()
      }

  """
  @type start_domain_verification_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_domain_verification_response() :: %{
        "arn" => String.t() | atom(),
        "domainName" => String.t() | atom(),
        "id" => String.t() | atom(),
        "status" => String.t() | atom(),
        "txtMethodConfig" => txt_method_config()
      }

  """
  @type start_domain_verification_response() :: %{(String.t() | atom()) => any()}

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

      target() :: %{
        "id" => [String.t() | atom()],
        "port" => integer()
      }

  """
  @type target() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      target_failure() :: %{
        "failureCode" => [String.t() | atom()],
        "failureMessage" => [String.t() | atom()],
        "id" => [String.t() | atom()],
        "port" => integer()
      }

  """
  @type target_failure() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      target_group_config() :: %{
        "healthCheck" => health_check_config(),
        "ipAddressType" => String.t() | atom(),
        "lambdaEventStructureVersion" => String.t() | atom(),
        "port" => integer(),
        "protocol" => String.t() | atom(),
        "protocolVersion" => String.t() | atom(),
        "vpcIdentifier" => String.t() | atom()
      }

  """
  @type target_group_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      target_group_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "id" => String.t() | atom(),
        "ipAddressType" => String.t() | atom(),
        "lambdaEventStructureVersion" => String.t() | atom(),
        "lastUpdatedAt" => non_neg_integer(),
        "name" => String.t() | atom(),
        "port" => integer(),
        "protocol" => String.t() | atom(),
        "serviceArns" => list(String.t() | atom()),
        "status" => String.t() | atom(),
        "type" => String.t() | atom(),
        "vpcIdentifier" => String.t() | atom()
      }

  """
  @type target_group_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      target_summary() :: %{
        "id" => [String.t() | atom()],
        "port" => integer(),
        "reasonCode" => [String.t() | atom()],
        "status" => String.t() | atom()
      }

  """
  @type target_summary() :: %{(String.t() | atom()) => any()}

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

      txt_method_config() :: %{
        "name" => [String.t() | atom()],
        "value" => [String.t() | atom()]
      }

  """
  @type txt_method_config() :: %{(String.t() | atom()) => any()}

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

      update_access_log_subscription_request() :: %{
        required("destinationArn") => String.t() | atom()
      }

  """
  @type update_access_log_subscription_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_access_log_subscription_response() :: %{
        required("arn") => String.t() | atom(),
        required("destinationArn") => String.t() | atom(),
        required("id") => String.t() | atom(),
        required("resourceArn") => String.t() | atom(),
        required("resourceId") => String.t() | atom()
      }

  """
  @type update_access_log_subscription_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_listener_request() :: %{
        required("defaultAction") => list()
      }

  """
  @type update_listener_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_listener_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("defaultAction") => list(),
        optional("id") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        optional("port") => integer(),
        optional("protocol") => String.t() | atom(),
        optional("serviceArn") => String.t() | atom(),
        optional("serviceId") => String.t() | atom()
      }

  """
  @type update_listener_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_resource_configuration_request() :: %{
        optional("allowAssociationToShareableServiceNetwork") => boolean(),
        optional("portRanges") => list(String.t() | atom()),
        optional("resourceConfigurationDefinition") => list()
      }

  """
  @type update_resource_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_resource_configuration_response() :: %{
        "allowAssociationToShareableServiceNetwork" => boolean(),
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "portRanges" => list(String.t() | atom()),
        "protocol" => list(any()),
        "resourceConfigurationDefinition" => list(),
        "resourceConfigurationGroupId" => String.t() | atom(),
        "resourceGatewayId" => String.t() | atom(),
        "status" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type update_resource_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_resource_gateway_request() :: %{
        optional("resourceConfigDnsResolution") => String.t() | atom(),
        optional("securityGroupIds") => list(String.t() | atom())
      }

  """
  @type update_resource_gateway_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_resource_gateway_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "ipAddressType" => String.t() | atom(),
        "name" => String.t() | atom(),
        "resourceConfigDnsResolution" => String.t() | atom(),
        "securityGroupIds" => list(String.t() | atom()),
        "status" => String.t() | atom(),
        "subnetIds" => list(String.t() | atom()),
        "vpcId" => String.t() | atom()
      }

  """
  @type update_resource_gateway_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_rule_request() :: %{
        optional("action") => list(),
        optional("match") => list(),
        optional("priority") => integer()
      }

  """
  @type update_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_rule_response() :: %{
        optional("action") => list(),
        optional("arn") => String.t() | atom(),
        optional("id") => String.t() | atom(),
        optional("isDefault") => boolean(),
        optional("match") => list(),
        optional("name") => String.t() | atom(),
        optional("priority") => integer()
      }

  """
  @type update_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_service_network_request() :: %{
        required("authType") => String.t() | atom()
      }

  """
  @type update_service_network_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_service_network_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("authType") => String.t() | atom(),
        optional("id") => String.t() | atom(),
        optional("name") => String.t() | atom()
      }

  """
  @type update_service_network_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_service_network_vpc_association_request() :: %{
        optional("dnsOptions") => dns_options(),
        optional("privateDnsEnabled") => boolean(),
        optional("securityGroupIds") => list(String.t() | atom())
      }

  """
  @type update_service_network_vpc_association_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_service_network_vpc_association_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("createdBy") => String.t() | atom(),
        optional("dnsOptions") => dns_options(),
        optional("id") => String.t() | atom(),
        optional("privateDnsEnabled") => boolean(),
        optional("securityGroupIds") => list(String.t() | atom()),
        optional("status") => String.t() | atom()
      }

  """
  @type update_service_network_vpc_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_service_request() :: %{
        optional("authType") => String.t() | atom(),
        optional("certificateArn") => String.t() | atom(),
        optional("idleTimeoutSeconds") => integer(),
        optional("maxRequestDurationSeconds") => integer()
      }

  """
  @type update_service_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_service_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("authType") => String.t() | atom(),
        optional("certificateArn") => String.t() | atom(),
        optional("customDomainName") => String.t() | atom(),
        optional("id") => String.t() | atom(),
        optional("idleTimeoutSeconds") => integer(),
        optional("maxRequestDurationSeconds") => integer(),
        optional("name") => String.t() | atom()
      }

  """
  @type update_service_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_target_group_request() :: %{
        required("healthCheck") => health_check_config()
      }

  """
  @type update_target_group_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_target_group_response() :: %{
        optional("arn") => String.t() | atom(),
        optional("config") => target_group_config(),
        optional("id") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        optional("status") => String.t() | atom(),
        optional("type") => String.t() | atom()
      }

  """
  @type update_target_group_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "fieldList" => list(validation_exception_field()),
        "message" => [String.t() | atom()],
        "reason" => String.t() | atom()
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

      weighted_target_group() :: %{
        "targetGroupIdentifier" => String.t() | atom(),
        "weight" => integer()
      }

  """
  @type weighted_target_group() :: %{(String.t() | atom()) => any()}

  @type batch_update_rule_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_access_log_subscription_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_listener_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_resource_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_resource_gateway_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_rule_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_service_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_service_network_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_service_network_resource_association_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_service_network_service_association_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_service_network_vpc_association_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_target_group_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_access_log_subscription_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_auth_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_domain_verification_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_listener_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_resource_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_resource_endpoint_association_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_resource_gateway_errors() ::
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

  @type delete_rule_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_service_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_service_network_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_service_network_resource_association_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_service_network_service_association_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_service_network_vpc_association_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_target_group_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()

  @type deregister_targets_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_access_log_subscription_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_auth_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_domain_verification_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_listener_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_resource_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_resource_gateway_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_rule_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_service_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_service_network_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_service_network_resource_association_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_service_network_service_association_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_service_network_vpc_association_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_target_group_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_access_log_subscriptions_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_domain_verifications_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_listeners_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_resource_configurations_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_resource_endpoint_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_resource_gateways_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_rules_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_service_network_resource_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_service_network_service_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_service_network_vpc_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_service_network_vpc_endpoint_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_service_networks_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_services_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_tags_for_resource_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_target_groups_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_targets_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type put_auth_policy_errors() ::
          validation_exception()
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

  @type register_targets_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_domain_verification_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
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
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type update_access_log_subscription_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_listener_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_resource_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_resource_gateway_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_rule_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_service_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_service_network_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_service_network_vpc_association_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_target_group_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2022-11-30",
      content_type: "application/json",
      credential_scope: nil,
      endpoint_prefix: "vpc-lattice",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "VPC Lattice",
      signature_version: "v4",
      signing_name: "vpc-lattice",
      target_prefix: nil
    }
  end

  @doc """
  Updates the listener rules in a batch.

  You can use this operation to change the priority of listener rules. This can be
  useful when bulk updating or swapping rule priority.

  **Required permissions:** `vpc-lattice:UpdateRule`

  For more information, see [How Amazon VPC Lattice works with IAM](https://docs.aws.amazon.com/vpc-lattice/latest/ug/security_iam_service-with-iam.html)
  in the *Amazon VPC Lattice User Guide*.
  """
  @spec batch_update_rule(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          batch_update_rule_request(),
          list()
        ) ::
          {:ok, batch_update_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_update_rule_errors()}
  def batch_update_rule(
        %Client{} = client,
        listener_identifier,
        service_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/services/#{AWS.Util.encode_uri(service_identifier)}/listeners/#{AWS.Util.encode_uri(listener_identifier)}/rules"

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
  Enables access logs to be sent to Amazon CloudWatch, Amazon S3, and Amazon
  Kinesis Data Firehose.

  The service network owner can use the access logs to audit the services in the
  network. The service network owner can only see access logs from clients and
  services that are associated with their service network. Access log entries
  represent traffic originated from VPCs associated with that network. For more
  information, see [Access logs](https://docs.aws.amazon.com/vpc-lattice/latest/ug/monitoring-access-logs.html)
  in the *Amazon VPC Lattice User Guide*.
  """
  @spec create_access_log_subscription(map(), create_access_log_subscription_request(), list()) ::
          {:ok, create_access_log_subscription_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_access_log_subscription_errors()}
  def create_access_log_subscription(%Client{} = client, input, options \\ []) do
    url_path = "/accesslogsubscriptions"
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
  Creates a listener for a service.

  Before you start using your Amazon VPC Lattice service, you must add one or more
  listeners. A listener is a process that checks for connection requests to your
  services. For more information, see
  [Listeners](https://docs.aws.amazon.com/vpc-lattice/latest/ug/listeners.html) in
  the *Amazon VPC Lattice User Guide*.
  """
  @spec create_listener(map(), String.t() | atom(), create_listener_request(), list()) ::
          {:ok, create_listener_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_listener_errors()}
  def create_listener(%Client{} = client, service_identifier, input, options \\ []) do
    url_path = "/services/#{AWS.Util.encode_uri(service_identifier)}/listeners"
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
  Creates a resource configuration.

  A resource configuration defines a specific resource. You can associate a
  resource configuration with a service network or a VPC endpoint.
  """
  @spec create_resource_configuration(map(), create_resource_configuration_request(), list()) ::
          {:ok, create_resource_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_resource_configuration_errors()}
  def create_resource_configuration(%Client{} = client, input, options \\ []) do
    url_path = "/resourceconfigurations"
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
  A resource gateway is a point of ingress into the VPC where a resource resides.

  It spans multiple Availability Zones. For your resource to be accessible from
  all Availability Zones, you should create your resource gateways to span as many
  Availability Zones as possible. A VPC can have multiple resource gateways.
  """
  @spec create_resource_gateway(map(), create_resource_gateway_request(), list()) ::
          {:ok, create_resource_gateway_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_resource_gateway_errors()}
  def create_resource_gateway(%Client{} = client, input, options \\ []) do
    url_path = "/resourcegateways"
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
  Creates a listener rule.

  Each listener has a default rule for checking connection requests, but you can
  define additional rules. Each rule consists of a priority, one or more actions,
  and one or more conditions. For more information, see [Listener rules](https://docs.aws.amazon.com/vpc-lattice/latest/ug/listeners.html#listener-rules)
  in the *Amazon VPC Lattice User Guide*.
  """
  @spec create_rule(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          create_rule_request(),
          list()
        ) ::
          {:ok, create_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_rule_errors()}
  def create_rule(
        %Client{} = client,
        listener_identifier,
        service_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/services/#{AWS.Util.encode_uri(service_identifier)}/listeners/#{AWS.Util.encode_uri(listener_identifier)}/rules"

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
  Creates a service.

  A service is any software application that can run on instances containers, or
  serverless functions within an account or virtual private cloud (VPC).

  For more information, see
  [Services](https://docs.aws.amazon.com/vpc-lattice/latest/ug/services.html) in
  the *Amazon VPC Lattice User Guide*.
  """
  @spec create_service(map(), create_service_request(), list()) ::
          {:ok, create_service_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_service_errors()}
  def create_service(%Client{} = client, input, options \\ []) do
    url_path = "/services"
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
  Creates a service network.

  A service network is a logical boundary for a collection of services. You can
  associate services and VPCs with a service network.

  For more information, see [Service networks](https://docs.aws.amazon.com/vpc-lattice/latest/ug/service-networks.html)
  in the *Amazon VPC Lattice User Guide*.
  """
  @spec create_service_network(map(), create_service_network_request(), list()) ::
          {:ok, create_service_network_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_service_network_errors()}
  def create_service_network(%Client{} = client, input, options \\ []) do
    url_path = "/servicenetworks"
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
  Associates the specified service network with the specified resource
  configuration.

  This allows the resource configuration to receive connections through the
  service network, including through a service network VPC endpoint.
  """
  @spec create_service_network_resource_association(
          map(),
          create_service_network_resource_association_request(),
          list()
        ) ::
          {:ok, create_service_network_resource_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_service_network_resource_association_errors()}
  def create_service_network_resource_association(%Client{} = client, input, options \\ []) do
    url_path = "/servicenetworkresourceassociations"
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
  Associates the specified service with the specified service network.

  For more information, see [Manage service associations](https://docs.aws.amazon.com/vpc-lattice/latest/ug/service-network-associations.html#service-network-service-associations)
  in the *Amazon VPC Lattice User Guide*.

  You can't use this operation if the service and service network are already
  associated or if there is a disassociation or deletion in progress. If the
  association fails, you can retry the operation by deleting the association and
  recreating it.

  You cannot associate a service and service network that are shared with a
  caller. The caller must own either the service or the service network.

  As a result of this operation, the association is created in the service network
  account and the association owner account.
  """
  @spec create_service_network_service_association(
          map(),
          create_service_network_service_association_request(),
          list()
        ) ::
          {:ok, create_service_network_service_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_service_network_service_association_errors()}
  def create_service_network_service_association(%Client{} = client, input, options \\ []) do
    url_path = "/servicenetworkserviceassociations"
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
  Associates a VPC with a service network.

  When you associate a VPC with the service network, it enables all the resources
  within that VPC to be clients and communicate with other services in the service
  network. For more information, see [Manage VPC associations](https://docs.aws.amazon.com/vpc-lattice/latest/ug/service-network-associations.html#service-network-vpc-associations)
  in the *Amazon VPC Lattice User Guide*.

  You can't use this operation if there is a disassociation in progress. If the
  association fails, retry by deleting the association and recreating it.

  As a result of this operation, the association gets created in the service
  network account and the VPC owner account.

  If you add a security group to the service network and VPC association, the
  association must continue to always have at least one security group. You can
  add or edit security groups at any time. However, to remove all security groups,
  you must first delete the association and recreate it without security groups.
  """
  @spec create_service_network_vpc_association(
          map(),
          create_service_network_vpc_association_request(),
          list()
        ) ::
          {:ok, create_service_network_vpc_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_service_network_vpc_association_errors()}
  def create_service_network_vpc_association(%Client{} = client, input, options \\ []) do
    url_path = "/servicenetworkvpcassociations"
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
  Creates a target group.

  A target group is a collection of targets, or compute resources, that run your
  application or service. A target group can only be used by a single service.

  For more information, see [Target groups](https://docs.aws.amazon.com/vpc-lattice/latest/ug/target-groups.html) in
  the *Amazon VPC Lattice User Guide*.
  """
  @spec create_target_group(map(), create_target_group_request(), list()) ::
          {:ok, create_target_group_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_target_group_errors()}
  def create_target_group(%Client{} = client, input, options \\ []) do
    url_path = "/targetgroups"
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
  Deletes the specified access log subscription.
  """
  @spec delete_access_log_subscription(
          map(),
          String.t() | atom(),
          delete_access_log_subscription_request(),
          list()
        ) ::
          {:ok, delete_access_log_subscription_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_access_log_subscription_errors()}
  def delete_access_log_subscription(
        %Client{} = client,
        access_log_subscription_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/accesslogsubscriptions/#{AWS.Util.encode_uri(access_log_subscription_identifier)}"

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
  Deletes the specified auth policy.

  If an auth is set to `AWS_IAM` and the auth policy is deleted, all requests are
  denied. If you are trying to remove the auth policy completely, you must set the
  auth type to `NONE`. If auth is enabled on the resource, but no auth policy is
  set, all requests are denied.
  """
  @spec delete_auth_policy(map(), String.t() | atom(), delete_auth_policy_request(), list()) ::
          {:ok, delete_auth_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_auth_policy_errors()}
  def delete_auth_policy(%Client{} = client, resource_identifier, input, options \\ []) do
    url_path = "/authpolicy/#{AWS.Util.encode_uri(resource_identifier)}"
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
  Deletes the specified domain verification.
  """
  @spec delete_domain_verification(
          map(),
          String.t() | atom(),
          delete_domain_verification_request(),
          list()
        ) ::
          {:ok, delete_domain_verification_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_domain_verification_errors()}
  def delete_domain_verification(
        %Client{} = client,
        domain_verification_identifier,
        input,
        options \\ []
      ) do
    url_path = "/domainverifications/#{AWS.Util.encode_uri(domain_verification_identifier)}"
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
  Deletes the specified listener.
  """
  @spec delete_listener(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_listener_request(),
          list()
        ) ::
          {:ok, delete_listener_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_listener_errors()}
  def delete_listener(
        %Client{} = client,
        listener_identifier,
        service_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/services/#{AWS.Util.encode_uri(service_identifier)}/listeners/#{AWS.Util.encode_uri(listener_identifier)}"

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
  Deletes the specified resource configuration.
  """
  @spec delete_resource_configuration(
          map(),
          String.t() | atom(),
          delete_resource_configuration_request(),
          list()
        ) ::
          {:ok, delete_resource_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_resource_configuration_errors()}
  def delete_resource_configuration(
        %Client{} = client,
        resource_configuration_identifier,
        input,
        options \\ []
      ) do
    url_path = "/resourceconfigurations/#{AWS.Util.encode_uri(resource_configuration_identifier)}"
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
  Disassociates the resource configuration from the resource VPC endpoint.
  """
  @spec delete_resource_endpoint_association(
          map(),
          String.t() | atom(),
          delete_resource_endpoint_association_request(),
          list()
        ) ::
          {:ok, delete_resource_endpoint_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_resource_endpoint_association_errors()}
  def delete_resource_endpoint_association(
        %Client{} = client,
        resource_endpoint_association_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/resourceendpointassociations/#{AWS.Util.encode_uri(resource_endpoint_association_identifier)}"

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
  Deletes the specified resource gateway.
  """
  @spec delete_resource_gateway(
          map(),
          String.t() | atom(),
          delete_resource_gateway_request(),
          list()
        ) ::
          {:ok, delete_resource_gateway_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_resource_gateway_errors()}
  def delete_resource_gateway(
        %Client{} = client,
        resource_gateway_identifier,
        input,
        options \\ []
      ) do
    url_path = "/resourcegateways/#{AWS.Util.encode_uri(resource_gateway_identifier)}"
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
  Deletes the specified resource policy.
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
  Deletes a listener rule.

  Each listener has a default rule for checking connection requests, but you can
  define additional rules. Each rule consists of a priority, one or more actions,
  and one or more conditions. You can delete additional listener rules, but you
  cannot delete the default rule.

  For more information, see [Listener rules](https://docs.aws.amazon.com/vpc-lattice/latest/ug/listeners.html#listener-rules)
  in the *Amazon VPC Lattice User Guide*.
  """
  @spec delete_rule(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          delete_rule_request(),
          list()
        ) ::
          {:ok, delete_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_rule_errors()}
  def delete_rule(
        %Client{} = client,
        listener_identifier,
        rule_identifier,
        service_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/services/#{AWS.Util.encode_uri(service_identifier)}/listeners/#{AWS.Util.encode_uri(listener_identifier)}/rules/#{AWS.Util.encode_uri(rule_identifier)}"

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
  Deletes a service.

  A service can't be deleted if it's associated with a service network. If you
  delete a service, all resources related to the service, such as the resource
  policy, auth policy, listeners, listener rules, and access log subscriptions,
  are also deleted. For more information, see [Delete a service](https://docs.aws.amazon.com/vpc-lattice/latest/ug/services.html#delete-service)
  in the *Amazon VPC Lattice User Guide*.
  """
  @spec delete_service(map(), String.t() | atom(), delete_service_request(), list()) ::
          {:ok, delete_service_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_service_errors()}
  def delete_service(%Client{} = client, service_identifier, input, options \\ []) do
    url_path = "/services/#{AWS.Util.encode_uri(service_identifier)}"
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
  Deletes a service network.

  You can only delete the service network if there are no services, VPCs, resource
  configurations, or service network endpoints associated with it. Only the owner
  of a service network endpoint can remove it from the service network, by
  deleting the endpoint. If you delete a service network, all resources related to
  the service network, such as the resource policy, auth policy, and access log
  subscriptions, are also deleted. For more information, see [Delete a service network](https://docs.aws.amazon.com/vpc-lattice/latest/ug/service-networks.html#delete-service-network)
  in the *Amazon VPC Lattice User Guide*.
  """
  @spec delete_service_network(
          map(),
          String.t() | atom(),
          delete_service_network_request(),
          list()
        ) ::
          {:ok, delete_service_network_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_service_network_errors()}
  def delete_service_network(%Client{} = client, service_network_identifier, input, options \\ []) do
    url_path = "/servicenetworks/#{AWS.Util.encode_uri(service_network_identifier)}"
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
  Deletes the association between a service network and a resource configuration.
  """
  @spec delete_service_network_resource_association(
          map(),
          String.t() | atom(),
          delete_service_network_resource_association_request(),
          list()
        ) ::
          {:ok, delete_service_network_resource_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_service_network_resource_association_errors()}
  def delete_service_network_resource_association(
        %Client{} = client,
        service_network_resource_association_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/servicenetworkresourceassociations/#{AWS.Util.encode_uri(service_network_resource_association_identifier)}"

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
  Deletes the association between a service and a service network.

  This operation fails if an association is still in progress.
  """
  @spec delete_service_network_service_association(
          map(),
          String.t() | atom(),
          delete_service_network_service_association_request(),
          list()
        ) ::
          {:ok, delete_service_network_service_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_service_network_service_association_errors()}
  def delete_service_network_service_association(
        %Client{} = client,
        service_network_service_association_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/servicenetworkserviceassociations/#{AWS.Util.encode_uri(service_network_service_association_identifier)}"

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
  Disassociates the VPC from the service network.

  You can't disassociate the VPC if there is a create or update association in
  progress.
  """
  @spec delete_service_network_vpc_association(
          map(),
          String.t() | atom(),
          delete_service_network_vpc_association_request(),
          list()
        ) ::
          {:ok, delete_service_network_vpc_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_service_network_vpc_association_errors()}
  def delete_service_network_vpc_association(
        %Client{} = client,
        service_network_vpc_association_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/servicenetworkvpcassociations/#{AWS.Util.encode_uri(service_network_vpc_association_identifier)}"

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
  Deletes a target group.

  You can't delete a target group if it is used in a listener rule or if the
  target group creation is in progress.
  """
  @spec delete_target_group(map(), String.t() | atom(), delete_target_group_request(), list()) ::
          {:ok, delete_target_group_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_target_group_errors()}
  def delete_target_group(%Client{} = client, target_group_identifier, input, options \\ []) do
    url_path = "/targetgroups/#{AWS.Util.encode_uri(target_group_identifier)}"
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
  Deregisters the specified targets from the specified target group.
  """
  @spec deregister_targets(map(), String.t() | atom(), deregister_targets_request(), list()) ::
          {:ok, deregister_targets_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, deregister_targets_errors()}
  def deregister_targets(%Client{} = client, target_group_identifier, input, options \\ []) do
    url_path = "/targetgroups/#{AWS.Util.encode_uri(target_group_identifier)}/deregistertargets"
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
  Retrieves information about the specified access log subscription.
  """
  @spec get_access_log_subscription(map(), String.t() | atom(), list()) ::
          {:ok, get_access_log_subscription_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_access_log_subscription_errors()}
  def get_access_log_subscription(
        %Client{} = client,
        access_log_subscription_identifier,
        options \\ []
      ) do
    url_path =
      "/accesslogsubscriptions/#{AWS.Util.encode_uri(access_log_subscription_identifier)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the auth policy for the specified service or service
  network.
  """
  @spec get_auth_policy(map(), String.t() | atom(), list()) ::
          {:ok, get_auth_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_auth_policy_errors()}
  def get_auth_policy(%Client{} = client, resource_identifier, options \\ []) do
    url_path = "/authpolicy/#{AWS.Util.encode_uri(resource_identifier)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a domain verification.ß
  """
  @spec get_domain_verification(map(), String.t() | atom(), list()) ::
          {:ok, get_domain_verification_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_domain_verification_errors()}
  def get_domain_verification(%Client{} = client, domain_verification_identifier, options \\ []) do
    url_path = "/domainverifications/#{AWS.Util.encode_uri(domain_verification_identifier)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified listener for the specified service.
  """
  @spec get_listener(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_listener_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_listener_errors()}
  def get_listener(%Client{} = client, listener_identifier, service_identifier, options \\ []) do
    url_path =
      "/services/#{AWS.Util.encode_uri(service_identifier)}/listeners/#{AWS.Util.encode_uri(listener_identifier)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified resource configuration.
  """
  @spec get_resource_configuration(map(), String.t() | atom(), list()) ::
          {:ok, get_resource_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_resource_configuration_errors()}
  def get_resource_configuration(
        %Client{} = client,
        resource_configuration_identifier,
        options \\ []
      ) do
    url_path = "/resourceconfigurations/#{AWS.Util.encode_uri(resource_configuration_identifier)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified resource gateway.
  """
  @spec get_resource_gateway(map(), String.t() | atom(), list()) ::
          {:ok, get_resource_gateway_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_resource_gateway_errors()}
  def get_resource_gateway(%Client{} = client, resource_gateway_identifier, options \\ []) do
    url_path = "/resourcegateways/#{AWS.Util.encode_uri(resource_gateway_identifier)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified resource policy.

  The resource policy is an IAM policy created on behalf of the resource owner
  when they share a resource.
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
  Retrieves information about the specified listener rules.

  You can also retrieve information about the default listener rule. For more
  information, see [Listener rules](https://docs.aws.amazon.com/vpc-lattice/latest/ug/listeners.html#listener-rules)
  in the *Amazon VPC Lattice User Guide*.
  """
  @spec get_rule(map(), String.t() | atom(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_rule_errors()}
  def get_rule(
        %Client{} = client,
        listener_identifier,
        rule_identifier,
        service_identifier,
        options \\ []
      ) do
    url_path =
      "/services/#{AWS.Util.encode_uri(service_identifier)}/listeners/#{AWS.Util.encode_uri(listener_identifier)}/rules/#{AWS.Util.encode_uri(rule_identifier)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified service.
  """
  @spec get_service(map(), String.t() | atom(), list()) ::
          {:ok, get_service_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_service_errors()}
  def get_service(%Client{} = client, service_identifier, options \\ []) do
    url_path = "/services/#{AWS.Util.encode_uri(service_identifier)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified service network.
  """
  @spec get_service_network(map(), String.t() | atom(), list()) ::
          {:ok, get_service_network_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_service_network_errors()}
  def get_service_network(%Client{} = client, service_network_identifier, options \\ []) do
    url_path = "/servicenetworks/#{AWS.Util.encode_uri(service_network_identifier)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified association between a service network
  and a resource configuration.
  """
  @spec get_service_network_resource_association(map(), String.t() | atom(), list()) ::
          {:ok, get_service_network_resource_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_service_network_resource_association_errors()}
  def get_service_network_resource_association(
        %Client{} = client,
        service_network_resource_association_identifier,
        options \\ []
      ) do
    url_path =
      "/servicenetworkresourceassociations/#{AWS.Util.encode_uri(service_network_resource_association_identifier)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified association between a service network
  and a service.
  """
  @spec get_service_network_service_association(map(), String.t() | atom(), list()) ::
          {:ok, get_service_network_service_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_service_network_service_association_errors()}
  def get_service_network_service_association(
        %Client{} = client,
        service_network_service_association_identifier,
        options \\ []
      ) do
    url_path =
      "/servicenetworkserviceassociations/#{AWS.Util.encode_uri(service_network_service_association_identifier)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified association between a service network
  and a VPC.
  """
  @spec get_service_network_vpc_association(map(), String.t() | atom(), list()) ::
          {:ok, get_service_network_vpc_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_service_network_vpc_association_errors()}
  def get_service_network_vpc_association(
        %Client{} = client,
        service_network_vpc_association_identifier,
        options \\ []
      ) do
    url_path =
      "/servicenetworkvpcassociations/#{AWS.Util.encode_uri(service_network_vpc_association_identifier)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified target group.
  """
  @spec get_target_group(map(), String.t() | atom(), list()) ::
          {:ok, get_target_group_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_target_group_errors()}
  def get_target_group(%Client{} = client, target_group_identifier, options \\ []) do
    url_path = "/targetgroups/#{AWS.Util.encode_uri(target_group_identifier)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the access log subscriptions for the specified service network or service.
  """
  @spec list_access_log_subscriptions(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_access_log_subscriptions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_access_log_subscriptions_errors()}
  def list_access_log_subscriptions(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        resource_identifier,
        options \\ []
      ) do
    url_path = "/accesslogsubscriptions"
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
      if !is_nil(resource_identifier) do
        [{"resourceIdentifier", resource_identifier} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the domain verifications.
  """
  @spec list_domain_verifications(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_domain_verifications_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_domain_verifications_errors()}
  def list_domain_verifications(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/domainverifications"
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
  Lists the listeners for the specified service.
  """
  @spec list_listeners(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_listeners_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_listeners_errors()}
  def list_listeners(
        %Client{} = client,
        service_identifier,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/services/#{AWS.Util.encode_uri(service_identifier)}/listeners"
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
  Lists the resource configurations owned by or shared with this account.
  """
  @spec list_resource_configurations(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_resource_configurations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_resource_configurations_errors()}
  def list_resource_configurations(
        %Client{} = client,
        domain_verification_identifier \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        resource_configuration_group_identifier \\ nil,
        resource_gateway_identifier \\ nil,
        options \\ []
      ) do
    url_path = "/resourceconfigurations"
    headers = []
    query_params = []

    query_params =
      if !is_nil(domain_verification_identifier) do
        [{"domainVerificationIdentifier", domain_verification_identifier} | query_params]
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
      if !is_nil(resource_configuration_group_identifier) do
        [
          {"resourceConfigurationGroupIdentifier", resource_configuration_group_identifier}
          | query_params
        ]
      else
        query_params
      end

    query_params =
      if !is_nil(resource_gateway_identifier) do
        [{"resourceGatewayIdentifier", resource_gateway_identifier} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the associations for the specified VPC endpoint.
  """
  @spec list_resource_endpoint_associations(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_resource_endpoint_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_resource_endpoint_associations_errors()}
  def list_resource_endpoint_associations(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        resource_configuration_identifier,
        resource_endpoint_association_identifier \\ nil,
        vpc_endpoint_id \\ nil,
        vpc_endpoint_owner \\ nil,
        options \\ []
      ) do
    url_path = "/resourceendpointassociations"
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
      if !is_nil(resource_configuration_identifier) do
        [{"resourceConfigurationIdentifier", resource_configuration_identifier} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(resource_endpoint_association_identifier) do
        [
          {"resourceEndpointAssociationIdentifier", resource_endpoint_association_identifier}
          | query_params
        ]
      else
        query_params
      end

    query_params =
      if !is_nil(vpc_endpoint_id) do
        [{"vpcEndpointId", vpc_endpoint_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(vpc_endpoint_owner) do
        [{"vpcEndpointOwner", vpc_endpoint_owner} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the resource gateways that you own or that were shared with you.
  """
  @spec list_resource_gateways(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_resource_gateways_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_resource_gateways_errors()}
  def list_resource_gateways(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/resourcegateways"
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
  Lists the rules for the specified listener.
  """
  @spec list_rules(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_rules_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_rules_errors()}
  def list_rules(
        %Client{} = client,
        listener_identifier,
        service_identifier,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/services/#{AWS.Util.encode_uri(service_identifier)}/listeners/#{AWS.Util.encode_uri(listener_identifier)}/rules"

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
  Lists the associations between a service network and a resource configuration.
  """
  @spec list_service_network_resource_associations(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_service_network_resource_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_service_network_resource_associations_errors()}
  def list_service_network_resource_associations(
        %Client{} = client,
        include_children \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        resource_configuration_identifier \\ nil,
        service_network_identifier \\ nil,
        options \\ []
      ) do
    url_path = "/servicenetworkresourceassociations"
    headers = []
    query_params = []

    query_params =
      if !is_nil(include_children) do
        [{"includeChildren", include_children} | query_params]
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
      if !is_nil(resource_configuration_identifier) do
        [{"resourceConfigurationIdentifier", resource_configuration_identifier} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_network_identifier) do
        [{"serviceNetworkIdentifier", service_network_identifier} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the associations between a service network and a service.

  You can filter the list either by service or service network. You must provide
  either the service network identifier or the service identifier.

  Every association in Amazon VPC Lattice has a unique Amazon Resource Name (ARN),
  such as when a service network is associated with a VPC or when a service is
  associated with a service network. If the association is for a resource is
  shared with another account, the association includes the local account ID as
  the prefix in the ARN.
  """
  @spec list_service_network_service_associations(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_service_network_service_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_service_network_service_associations_errors()}
  def list_service_network_service_associations(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        service_identifier \\ nil,
        service_network_identifier \\ nil,
        options \\ []
      ) do
    url_path = "/servicenetworkserviceassociations"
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
      if !is_nil(service_identifier) do
        [{"serviceIdentifier", service_identifier} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(service_network_identifier) do
        [{"serviceNetworkIdentifier", service_network_identifier} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the associations between a service network and a VPC.

  You can filter the list either by VPC or service network. You must provide
  either the ID of the service network identifier or the ID of the VPC.
  """
  @spec list_service_network_vpc_associations(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_service_network_vpc_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_service_network_vpc_associations_errors()}
  def list_service_network_vpc_associations(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        service_network_identifier \\ nil,
        vpc_identifier \\ nil,
        options \\ []
      ) do
    url_path = "/servicenetworkvpcassociations"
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
      if !is_nil(service_network_identifier) do
        [{"serviceNetworkIdentifier", service_network_identifier} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(vpc_identifier) do
        [{"vpcIdentifier", vpc_identifier} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the associations between a service network and a VPC endpoint.
  """
  @spec list_service_network_vpc_endpoint_associations(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_service_network_vpc_endpoint_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_service_network_vpc_endpoint_associations_errors()}
  def list_service_network_vpc_endpoint_associations(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        service_network_identifier,
        options \\ []
      ) do
    url_path = "/servicenetworkvpcendpointassociations"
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
      if !is_nil(service_network_identifier) do
        [{"serviceNetworkIdentifier", service_network_identifier} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the service networks owned by or shared with this account.

  The account ID in the ARN shows which account owns the service network.
  """
  @spec list_service_networks(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_service_networks_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_service_networks_errors()}
  def list_service_networks(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/servicenetworks"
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
  Lists the services owned by the caller account or shared with the caller
  account.
  """
  @spec list_services(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_services_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_services_errors()}
  def list_services(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/services"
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
  Lists the tags for the specified resource.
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
  Lists your target groups.

  You can narrow your search by using the filters below in your request.
  """
  @spec list_target_groups(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_target_groups_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_target_groups_errors()}
  def list_target_groups(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        target_group_type \\ nil,
        vpc_identifier \\ nil,
        options \\ []
      ) do
    url_path = "/targetgroups"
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
      if !is_nil(target_group_type) do
        [{"targetGroupType", target_group_type} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(vpc_identifier) do
        [{"vpcIdentifier", vpc_identifier} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the targets for the target group.

  By default, all targets are included. You can use this API to check the health
  status of targets. You can also ﬁlter the results by target.
  """
  @spec list_targets(map(), String.t() | atom(), list_targets_request(), list()) ::
          {:ok, list_targets_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_targets_errors()}
  def list_targets(%Client{} = client, target_group_identifier, input, options \\ []) do
    url_path = "/targetgroups/#{AWS.Util.encode_uri(target_group_identifier)}/listtargets"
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
  Creates or updates the auth policy.

  The policy string in JSON must not contain newlines or blank lines.

  For more information, see [Auth policies](https://docs.aws.amazon.com/vpc-lattice/latest/ug/auth-policies.html)
  in the *Amazon VPC Lattice User Guide*.
  """
  @spec put_auth_policy(map(), String.t() | atom(), put_auth_policy_request(), list()) ::
          {:ok, put_auth_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_auth_policy_errors()}
  def put_auth_policy(%Client{} = client, resource_identifier, input, options \\ []) do
    url_path = "/authpolicy/#{AWS.Util.encode_uri(resource_identifier)}"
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
  Attaches a resource-based permission policy to a service or service network.

  The policy must contain the same actions and condition statements as the Amazon
  Web Services Resource Access Manager permission for sharing services and service
  networks.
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
      200
    )
  end

  @doc """
  Registers the targets with the target group.

  If it's a Lambda target, you can only have one target in a target group.
  """
  @spec register_targets(map(), String.t() | atom(), register_targets_request(), list()) ::
          {:ok, register_targets_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, register_targets_errors()}
  def register_targets(%Client{} = client, target_group_identifier, input, options \\ []) do
    url_path = "/targetgroups/#{AWS.Util.encode_uri(target_group_identifier)}/registertargets"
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
  Starts the domain verification process for a custom domain name.
  """
  @spec start_domain_verification(map(), start_domain_verification_request(), list()) ::
          {:ok, start_domain_verification_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_domain_verification_errors()}
  def start_domain_verification(%Client{} = client, input, options \\ []) do
    url_path = "/domainverifications"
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
  Adds the specified tags to the specified resource.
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
  Removes the specified tags from the specified resource.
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
      200
    )
  end

  @doc """
  Updates the specified access log subscription.
  """
  @spec update_access_log_subscription(
          map(),
          String.t() | atom(),
          update_access_log_subscription_request(),
          list()
        ) ::
          {:ok, update_access_log_subscription_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_access_log_subscription_errors()}
  def update_access_log_subscription(
        %Client{} = client,
        access_log_subscription_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/accesslogsubscriptions/#{AWS.Util.encode_uri(access_log_subscription_identifier)}"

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
  Updates the specified listener for the specified service.
  """
  @spec update_listener(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_listener_request(),
          list()
        ) ::
          {:ok, update_listener_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_listener_errors()}
  def update_listener(
        %Client{} = client,
        listener_identifier,
        service_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/services/#{AWS.Util.encode_uri(service_identifier)}/listeners/#{AWS.Util.encode_uri(listener_identifier)}"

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
  Updates the specified resource configuration.
  """
  @spec update_resource_configuration(
          map(),
          String.t() | atom(),
          update_resource_configuration_request(),
          list()
        ) ::
          {:ok, update_resource_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_resource_configuration_errors()}
  def update_resource_configuration(
        %Client{} = client,
        resource_configuration_identifier,
        input,
        options \\ []
      ) do
    url_path = "/resourceconfigurations/#{AWS.Util.encode_uri(resource_configuration_identifier)}"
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
  Updates the specified resource gateway.
  """
  @spec update_resource_gateway(
          map(),
          String.t() | atom(),
          update_resource_gateway_request(),
          list()
        ) ::
          {:ok, update_resource_gateway_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_resource_gateway_errors()}
  def update_resource_gateway(
        %Client{} = client,
        resource_gateway_identifier,
        input,
        options \\ []
      ) do
    url_path = "/resourcegateways/#{AWS.Util.encode_uri(resource_gateway_identifier)}"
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
  Updates a specified rule for the listener.

  You can't modify a default listener rule. To modify a default listener rule, use
  `UpdateListener`.
  """
  @spec update_rule(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          update_rule_request(),
          list()
        ) ::
          {:ok, update_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_rule_errors()}
  def update_rule(
        %Client{} = client,
        listener_identifier,
        rule_identifier,
        service_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/services/#{AWS.Util.encode_uri(service_identifier)}/listeners/#{AWS.Util.encode_uri(listener_identifier)}/rules/#{AWS.Util.encode_uri(rule_identifier)}"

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
  Updates the specified service.
  """
  @spec update_service(map(), String.t() | atom(), update_service_request(), list()) ::
          {:ok, update_service_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_service_errors()}
  def update_service(%Client{} = client, service_identifier, input, options \\ []) do
    url_path = "/services/#{AWS.Util.encode_uri(service_identifier)}"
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
  Updates the specified service network.
  """
  @spec update_service_network(
          map(),
          String.t() | atom(),
          update_service_network_request(),
          list()
        ) ::
          {:ok, update_service_network_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_service_network_errors()}
  def update_service_network(%Client{} = client, service_network_identifier, input, options \\ []) do
    url_path = "/servicenetworks/#{AWS.Util.encode_uri(service_network_identifier)}"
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
  Updates the service network and VPC association.

  If you add a security group to the service network and VPC association, the
  association must continue to have at least one security group. You can add or
  edit security groups at any time. However, to remove all security groups, you
  must first delete the association and then recreate it without security groups.
  """
  @spec update_service_network_vpc_association(
          map(),
          String.t() | atom(),
          update_service_network_vpc_association_request(),
          list()
        ) ::
          {:ok, update_service_network_vpc_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_service_network_vpc_association_errors()}
  def update_service_network_vpc_association(
        %Client{} = client,
        service_network_vpc_association_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/servicenetworkvpcassociations/#{AWS.Util.encode_uri(service_network_vpc_association_identifier)}"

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
  Updates the specified target group.
  """
  @spec update_target_group(map(), String.t() | atom(), update_target_group_request(), list()) ::
          {:ok, update_target_group_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_target_group_errors()}
  def update_target_group(%Client{} = client, target_group_identifier, input, options \\ []) do
    url_path = "/targetgroups/#{AWS.Util.encode_uri(target_group_identifier)}"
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
