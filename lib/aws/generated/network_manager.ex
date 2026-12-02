# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.NetworkManager do
  @moduledoc """
  Amazon Web Services enables you to centrally manage your Amazon Web Services
  Cloud WAN core network and your Transit Gateway network across Amazon Web
  Services accounts, Regions, and on-premises locations.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:

      accept_attachment_request() :: %{}

  """
  @type accept_attachment_request() :: %{}

  @typedoc """

  ## Example:

      accept_attachment_response() :: %{
        "Attachment" => attachment()
      }

  """
  @type accept_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      access_denied_exception() :: %{
        "Message" => String.t() | atom(),
        "ReasonCode" => list(any())
      }

  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      account_status() :: %{
        "AccountId" => String.t() | atom(),
        "SLRDeploymentStatus" => String.t() | atom()
      }

  """
  @type account_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_connect_peer_request() :: %{
        optional("LinkId") => String.t() | atom(),
        required("ConnectPeerId") => String.t() | atom(),
        required("DeviceId") => String.t() | atom()
      }

  """
  @type associate_connect_peer_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_connect_peer_response() :: %{
        "ConnectPeerAssociation" => connect_peer_association()
      }

  """
  @type associate_connect_peer_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_context_store_request() :: %{
        optional("TransitGatewayArn") => String.t() | atom()
      }

  """
  @type associate_context_store_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_context_store_response() :: %{
        "ContextStoreAssociation" => context_store_association()
      }

  """
  @type associate_context_store_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_customer_gateway_request() :: %{
        optional("LinkId") => String.t() | atom(),
        required("CustomerGatewayArn") => String.t() | atom(),
        required("DeviceId") => String.t() | atom()
      }

  """
  @type associate_customer_gateway_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_customer_gateway_response() :: %{
        "CustomerGatewayAssociation" => customer_gateway_association()
      }

  """
  @type associate_customer_gateway_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_link_request() :: %{
        required("DeviceId") => String.t() | atom(),
        required("LinkId") => String.t() | atom()
      }

  """
  @type associate_link_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_link_response() :: %{
        "LinkAssociation" => link_association()
      }

  """
  @type associate_link_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_network_scope_principal_request() :: %{
        required("Principal") => String.t() | atom()
      }

  """
  @type associate_network_scope_principal_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_network_scope_principal_response() :: %{
        "NetworkScopeId" => String.t() | atom(),
        "Principal" => String.t() | atom(),
        "PrincipalRegions" => list(String.t() | atom()),
        "State" => list(any()),
        "StateReason" => network_scope_principal_state_reason()
      }

  """
  @type associate_network_scope_principal_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_transit_gateway_connect_peer_request() :: %{
        optional("LinkId") => String.t() | atom(),
        required("DeviceId") => String.t() | atom(),
        required("TransitGatewayConnectPeerArn") => String.t() | atom()
      }

  """
  @type associate_transit_gateway_connect_peer_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_transit_gateway_connect_peer_response() :: %{
        "TransitGatewayConnectPeerAssociation" => transit_gateway_connect_peer_association()
      }

  """
  @type associate_transit_gateway_connect_peer_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      attachment() :: %{
        "AttachmentId" => String.t() | atom(),
        "AttachmentPolicyRuleNumber" => integer(),
        "AttachmentType" => list(any()),
        "CoreNetworkArn" => String.t() | atom(),
        "CoreNetworkId" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "EdgeLocation" => String.t() | atom(),
        "EdgeLocations" => list(String.t() | atom()),
        "LastModificationErrors" => list(attachment_error()),
        "NatGatewaySupport" => list(any()),
        "NatSystemRouteSupport" => boolean(),
        "NetworkFunctionGroupName" => String.t() | atom(),
        "OwnerAccountId" => String.t() | atom(),
        "ProposedNetworkFunctionGroupChange" => proposed_network_function_group_change(),
        "ProposedSegmentChange" => proposed_segment_change(),
        "ResourceArn" => String.t() | atom(),
        "SegmentName" => String.t() | atom(),
        "State" => list(any()),
        "Tags" => list(tag()),
        "UpdatedAt" => non_neg_integer()
      }

  """
  @type attachment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      attachment_error() :: %{
        "Code" => list(any()),
        "Message" => String.t() | atom(),
        "RequestId" => String.t() | atom(),
        "ResourceArn" => String.t() | atom()
      }

  """
  @type attachment_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      attachment_nat_configuration() :: %{
        "AttachmentId" => String.t() | atom(),
        "NatGatewayRules" => list(nat_rule()),
        "NatGatewaySupport" => list(any()),
        "NatSystemRouteSupport" => boolean()
      }

  """
  @type attachment_nat_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      attachment_routing_policy_association_summary() :: %{
        "AssociatedRoutingPolicies" => list(String.t() | atom()),
        "AttachmentId" => String.t() | atom(),
        "PendingRoutingPolicies" => list(String.t() | atom()),
        "RoutingPolicyLabel" => String.t() | atom()
      }

  """
  @type attachment_routing_policy_association_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      aws_location() :: %{
        "SubnetArn" => String.t() | atom(),
        "Zone" => String.t() | atom()
      }

  """
  @type aws_location() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      bandwidth() :: %{
        "DownloadSpeed" => integer(),
        "UploadSpeed" => integer()
      }

  """
  @type bandwidth() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      bgp_options() :: %{
        "PeerAsn" => float()
      }

  """
  @type bgp_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "Message" => String.t() | atom(),
        "ResourceId" => String.t() | atom(),
        "ResourceType" => String.t() | atom()
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connect_attachment() :: %{
        "Attachment" => attachment(),
        "Options" => connect_attachment_options(),
        "TransportAttachmentId" => String.t() | atom()
      }

  """
  @type connect_attachment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connect_attachment_options() :: %{
        "Protocol" => list(any())
      }

  """
  @type connect_attachment_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connect_peer() :: %{
        "Configuration" => connect_peer_configuration(),
        "ConnectAttachmentId" => String.t() | atom(),
        "ConnectPeerId" => String.t() | atom(),
        "CoreNetworkId" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "EdgeLocation" => String.t() | atom(),
        "LastModificationErrors" => list(connect_peer_error()),
        "State" => list(any()),
        "SubnetArn" => String.t() | atom(),
        "Tags" => list(tag())
      }

  """
  @type connect_peer() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connect_peer_association() :: %{
        "ConnectPeerId" => String.t() | atom(),
        "DeviceId" => String.t() | atom(),
        "GlobalNetworkId" => String.t() | atom(),
        "LinkId" => String.t() | atom(),
        "State" => list(any())
      }

  """
  @type connect_peer_association() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connect_peer_bgp_configuration() :: %{
        "CoreNetworkAddress" => String.t() | atom(),
        "CoreNetworkAsn" => float(),
        "PeerAddress" => String.t() | atom(),
        "PeerAsn" => float()
      }

  """
  @type connect_peer_bgp_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connect_peer_configuration() :: %{
        "BgpConfigurations" => list(connect_peer_bgp_configuration()),
        "CoreNetworkAddress" => String.t() | atom(),
        "InsideCidrBlocks" => list(String.t() | atom()),
        "PeerAddress" => String.t() | atom(),
        "Protocol" => list(any())
      }

  """
  @type connect_peer_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connect_peer_error() :: %{
        "Code" => list(any()),
        "Message" => String.t() | atom(),
        "RequestId" => String.t() | atom(),
        "ResourceArn" => String.t() | atom()
      }

  """
  @type connect_peer_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connect_peer_summary() :: %{
        "ConnectAttachmentId" => String.t() | atom(),
        "ConnectPeerId" => String.t() | atom(),
        "ConnectPeerState" => list(any()),
        "CoreNetworkId" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "EdgeLocation" => String.t() | atom(),
        "SubnetArn" => String.t() | atom(),
        "Tags" => list(tag())
      }

  """
  @type connect_peer_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connection() :: %{
        "ConnectedDeviceId" => String.t() | atom(),
        "ConnectedLinkId" => String.t() | atom(),
        "ConnectionArn" => String.t() | atom(),
        "ConnectionId" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "DeviceId" => String.t() | atom(),
        "GlobalNetworkId" => String.t() | atom(),
        "LinkId" => String.t() | atom(),
        "State" => list(any()),
        "Tags" => list(tag())
      }

  """
  @type connection() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connection_health() :: %{
        "Status" => list(any()),
        "Timestamp" => non_neg_integer(),
        "Type" => list(any())
      }

  """
  @type connection_health() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      context_change() :: %{
        "ChangeType" => list(any()),
        "Context" => context_entry()
      }

  """
  @type context_change() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      context_entry() :: %{
        "AttachmentType" => String.t() | atom(),
        "AvailabilityZone" => String.t() | atom(),
        "ContextId" => String.t() | atom(),
        "ContextType" => String.t() | atom(),
        "PublicId" => String.t() | atom(),
        "Region" => String.t() | atom(),
        "SegmentType" => String.t() | atom()
      }

  """
  @type context_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      context_store() :: %{
        "ContextStoreArn" => String.t() | atom(),
        "ContextStoreId" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "GlobalNetworkId" => String.t() | atom(),
        "State" => list(any()),
        "Tags" => list(tag())
      }

  """
  @type context_store() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      context_store_association() :: %{
        "ContextStoreId" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "State" => list(any()),
        "TransitGatewayArn" => String.t() | atom()
      }

  """
  @type context_store_association() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network() :: %{
        "CoreNetworkArn" => String.t() | atom(),
        "CoreNetworkId" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "Edges" => list(core_network_edge()),
        "GlobalNetworkId" => String.t() | atom(),
        "NetworkFunctionGroups" => list(core_network_network_function_group()),
        "Segments" => list(core_network_segment()),
        "State" => list(any()),
        "Tags" => list(tag())
      }

  """
  @type core_network() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_change() :: %{
        "Action" => list(any()),
        "Identifier" => String.t() | atom(),
        "IdentifierPath" => String.t() | atom(),
        "NewValues" => core_network_change_values(),
        "PreviousValues" => core_network_change_values(),
        "Type" => list(any())
      }

  """
  @type core_network_change() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_change_event() :: %{
        "Action" => list(any()),
        "EventTime" => non_neg_integer(),
        "IdentifierPath" => String.t() | atom(),
        "Status" => list(any()),
        "Type" => list(any()),
        "Values" => core_network_change_event_values()
      }

  """
  @type core_network_change_event() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_change_event_values() :: %{
        "AttachmentId" => String.t() | atom(),
        "Cidr" => String.t() | atom(),
        "EdgeLocation" => String.t() | atom(),
        "NetworkFunctionGroupName" => String.t() | atom(),
        "PeerEdgeLocation" => String.t() | atom(),
        "RoutingPolicyAssociationDetails" => list(routing_policy_association_detail()),
        "RoutingPolicyDirection" => list(any()),
        "SegmentName" => String.t() | atom()
      }

  """
  @type core_network_change_event_values() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_change_values() :: %{
        "Asn" => float(),
        "AttachmentId" => String.t() | atom(),
        "Cidr" => String.t() | atom(),
        "DestinationIdentifier" => String.t() | atom(),
        "DnsSupport" => boolean(),
        "EdgeLocations" => list(String.t() | atom()),
        "InsideCidrBlocks" => list(String.t() | atom()),
        "MultipathResilience" => multipath_resilience_change_values(),
        "NetworkFunctionGroupName" => String.t() | atom(),
        "PeerEdgeLocations" => list(String.t() | atom()),
        "RoutingPolicy" => String.t() | atom(),
        "RoutingPolicyAssociationDetails" => list(routing_policy_association_detail()),
        "RoutingPolicyDirection" => list(any()),
        "SecurityGroupReferencingSupport" => boolean(),
        "SegmentName" => String.t() | atom(),
        "ServiceInsertionActions" => list(service_insertion_action()),
        "SharedSegments" => list(String.t() | atom()),
        "VpnEcmpSupport" => boolean()
      }

  """
  @type core_network_change_values() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_edge() :: %{
        "Asn" => float(),
        "EdgeLocation" => String.t() | atom(),
        "InsideCidrBlocks" => list(String.t() | atom())
      }

  """
  @type core_network_edge() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_network_function_group() :: %{
        "EdgeLocations" => list(String.t() | atom()),
        "Name" => String.t() | atom(),
        "Segments" => service_insertion_segments()
      }

  """
  @type core_network_network_function_group() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_network_function_group_identifier() :: %{
        "CoreNetworkId" => String.t() | atom(),
        "EdgeLocation" => String.t() | atom(),
        "NetworkFunctionGroupName" => String.t() | atom()
      }

  """
  @type core_network_network_function_group_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_policy() :: %{
        "Alias" => list(any()),
        "ChangeSetState" => list(any()),
        "CoreNetworkId" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "DryRunFailureReason" => String.t() | atom(),
        "DryRunState" => list(any()),
        "DryRunUpdatedAt" => non_neg_integer(),
        "PolicyDocument" => String.t() | atom(),
        "PolicyErrors" => list(core_network_policy_error()),
        "PolicyVersionId" => integer()
      }

  """
  @type core_network_policy() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_policy_error() :: %{
        "ErrorCode" => String.t() | atom(),
        "Message" => String.t() | atom(),
        "Path" => String.t() | atom()
      }

  """
  @type core_network_policy_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_policy_exception() :: %{
        "Errors" => list(core_network_policy_error()),
        "Message" => String.t() | atom()
      }

  """
  @type core_network_policy_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_policy_version() :: %{
        "Alias" => list(any()),
        "ChangeSetState" => list(any()),
        "CoreNetworkId" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "PolicyVersionId" => integer()
      }

  """
  @type core_network_policy_version() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_routing_information() :: %{
        "AsPath" => list(String.t() | atom()),
        "Communities" => list(String.t() | atom()),
        "LocalPreference" => String.t() | atom(),
        "Med" => String.t() | atom(),
        "NextHop" => routing_information_next_hop(),
        "Prefix" => String.t() | atom()
      }

  """
  @type core_network_routing_information() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_segment() :: %{
        "EdgeLocations" => list(String.t() | atom()),
        "Name" => String.t() | atom(),
        "SharedSegments" => list(String.t() | atom())
      }

  """
  @type core_network_segment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_segment_edge_identifier() :: %{
        "CoreNetworkId" => String.t() | atom(),
        "EdgeLocation" => String.t() | atom(),
        "SegmentName" => String.t() | atom()
      }

  """
  @type core_network_segment_edge_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      core_network_summary() :: %{
        "CoreNetworkArn" => String.t() | atom(),
        "CoreNetworkId" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "GlobalNetworkId" => String.t() | atom(),
        "OwnerAccountId" => String.t() | atom(),
        "State" => list(any()),
        "Tags" => list(tag())
      }

  """
  @type core_network_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_connect_attachment_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("NatGatewayRules") => list(nat_rule_request()),
        optional("NatGatewaySupport") => list(any()),
        optional("RoutingPolicyLabel") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("CoreNetworkId") => String.t() | atom(),
        required("EdgeLocation") => String.t() | atom(),
        required("Options") => connect_attachment_options(),
        required("TransportAttachmentId") => String.t() | atom()
      }

  """
  @type create_connect_attachment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_connect_attachment_response() :: %{
        "ConnectAttachment" => connect_attachment()
      }

  """
  @type create_connect_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_connect_peer_request() :: %{
        optional("BgpOptions") => bgp_options(),
        optional("ClientToken") => String.t() | atom(),
        optional("CoreNetworkAddress") => String.t() | atom(),
        optional("InsideCidrBlocks") => list(String.t() | atom()),
        optional("SubnetArn") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("ConnectAttachmentId") => String.t() | atom(),
        required("PeerAddress") => String.t() | atom()
      }

  """
  @type create_connect_peer_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_connect_peer_response() :: %{
        "ConnectPeer" => connect_peer()
      }

  """
  @type create_connect_peer_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_connection_request() :: %{
        optional("ConnectedLinkId") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("LinkId") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("ConnectedDeviceId") => String.t() | atom(),
        required("DeviceId") => String.t() | atom()
      }

  """
  @type create_connection_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_connection_response() :: %{
        "Connection" => connection()
      }

  """
  @type create_connection_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_context_store_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("Tags") => list(tag())
      }

  """
  @type create_context_store_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_context_store_response() :: %{
        "ContextStore" => context_store()
      }

  """
  @type create_context_store_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_core_network_prefix_list_association_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("CoreNetworkId") => String.t() | atom(),
        required("PrefixListAlias") => String.t() | atom(),
        required("PrefixListArn") => String.t() | atom()
      }

  """
  @type create_core_network_prefix_list_association_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_core_network_prefix_list_association_response() :: %{
        "CoreNetworkId" => String.t() | atom(),
        "PrefixListAlias" => String.t() | atom(),
        "PrefixListArn" => String.t() | atom()
      }

  """
  @type create_core_network_prefix_list_association_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      create_core_network_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("PolicyDocument") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("GlobalNetworkId") => String.t() | atom()
      }

  """
  @type create_core_network_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_core_network_response() :: %{
        "CoreNetwork" => core_network()
      }

  """
  @type create_core_network_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_device_request() :: %{
        optional("AWSLocation") => aws_location(),
        optional("Description") => String.t() | atom(),
        optional("Location") => location(),
        optional("Model") => String.t() | atom(),
        optional("SerialNumber") => String.t() | atom(),
        optional("SiteId") => String.t() | atom(),
        optional("Tags") => list(tag()),
        optional("Type") => String.t() | atom(),
        optional("Vendor") => String.t() | atom()
      }

  """
  @type create_device_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_device_response() :: %{
        "Device" => device()
      }

  """
  @type create_device_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_direct_connect_gateway_attachment_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("NatGatewayRules") => list(nat_rule_request()),
        optional("NatGatewaySupport") => list(any()),
        optional("NatSystemRouteSupport") => boolean(),
        optional("RoutingPolicyLabel") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("CoreNetworkId") => String.t() | atom(),
        required("DirectConnectGatewayArn") => String.t() | atom(),
        required("EdgeLocations") => list(String.t() | atom())
      }

  """
  @type create_direct_connect_gateway_attachment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_direct_connect_gateway_attachment_response() :: %{
        "DirectConnectGatewayAttachment" => direct_connect_gateway_attachment()
      }

  """
  @type create_direct_connect_gateway_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_global_network_request() :: %{
        optional("Description") => String.t() | atom(),
        optional("Tags") => list(tag())
      }

  """
  @type create_global_network_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_global_network_response() :: %{
        "GlobalNetwork" => global_network()
      }

  """
  @type create_global_network_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_link_request() :: %{
        optional("Description") => String.t() | atom(),
        optional("Provider") => String.t() | atom(),
        optional("Tags") => list(tag()),
        optional("Type") => String.t() | atom(),
        required("Bandwidth") => bandwidth(),
        required("SiteId") => String.t() | atom()
      }

  """
  @type create_link_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_link_response() :: %{
        "Link" => link()
      }

  """
  @type create_link_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_network_scope_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("AccessMode") => list(any()),
        required("Name") => String.t() | atom(),
        required("NetworkScopeRegions") => list(String.t() | atom())
      }

  """
  @type create_network_scope_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_network_scope_response() :: %{
        "NetworkScope" => network_scope()
      }

  """
  @type create_network_scope_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_site_request() :: %{
        optional("Description") => String.t() | atom(),
        optional("Location") => location(),
        optional("Tags") => list(tag())
      }

  """
  @type create_site_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_site_response() :: %{
        "Site" => site()
      }

  """
  @type create_site_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_site_to_site_vpn_attachment_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("NatGatewayRules") => list(nat_rule_request()),
        optional("NatGatewaySupport") => list(any()),
        optional("NatSystemRouteSupport") => boolean(),
        optional("RoutingPolicyLabel") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("CoreNetworkId") => String.t() | atom(),
        required("VpnConnectionArn") => String.t() | atom()
      }

  """
  @type create_site_to_site_vpn_attachment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_site_to_site_vpn_attachment_response() :: %{
        "SiteToSiteVpnAttachment" => site_to_site_vpn_attachment()
      }

  """
  @type create_site_to_site_vpn_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_sse_connect_attachment_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("CoreNetworkId") => String.t() | atom(),
        required("SseConnectArn") => String.t() | atom()
      }

  """
  @type create_sse_connect_attachment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_sse_connect_attachment_response() :: %{
        "SseConnectAttachment" => sse_connect_attachment()
      }

  """
  @type create_sse_connect_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_sse_connect_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("DryRun") => boolean(),
        optional("SseLicenseModel") => list(any()),
        optional("Tags") => list(tag()),
        required("SseRegions") => list(String.t() | atom()),
        required("SseVendor") => String.t() | atom()
      }

  """
  @type create_sse_connect_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_sse_connect_response() :: %{
        "SseConnect" => sse_connect()
      }

  """
  @type create_sse_connect_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_sse_connect_transit_gateway_attachment_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("DryRun") => boolean(),
        optional("Tags") => list(tag()),
        required("SseConnectId") => String.t() | atom(),
        required("TransitGatewayArn") => String.t() | atom()
      }

  """
  @type create_sse_connect_transit_gateway_attachment_request() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      create_sse_connect_transit_gateway_attachment_response() :: %{
        "SseConnectTransitGatewayAttachment" => sse_connect_transit_gateway_attachment()
      }

  """
  @type create_sse_connect_transit_gateway_attachment_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      create_transit_gateway_peering_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("CoreNetworkId") => String.t() | atom(),
        required("TransitGatewayArn") => String.t() | atom()
      }

  """
  @type create_transit_gateway_peering_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_transit_gateway_peering_response() :: %{
        "TransitGatewayPeering" => transit_gateway_peering()
      }

  """
  @type create_transit_gateway_peering_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_transit_gateway_route_table_attachment_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("RoutingPolicyLabel") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("PeeringId") => String.t() | atom(),
        required("TransitGatewayRouteTableArn") => String.t() | atom()
      }

  """
  @type create_transit_gateway_route_table_attachment_request() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      create_transit_gateway_route_table_attachment_response() :: %{
        "TransitGatewayRouteTableAttachment" => transit_gateway_route_table_attachment()
      }

  """
  @type create_transit_gateway_route_table_attachment_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      create_vpc_attachment_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("NatGatewayRules") => list(nat_rule_request()),
        optional("NatGatewaySupport") => list(any()),
        optional("Options") => vpc_options(),
        optional("RoutingPolicyLabel") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("CoreNetworkId") => String.t() | atom(),
        required("SubnetArns") => list(String.t() | atom()),
        required("VpcArn") => String.t() | atom()
      }

  """
  @type create_vpc_attachment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_vpc_attachment_response() :: %{
        "VpcAttachment" => vpc_attachment()
      }

  """
  @type create_vpc_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      customer_gateway_association() :: %{
        "CustomerGatewayArn" => String.t() | atom(),
        "DeviceId" => String.t() | atom(),
        "GlobalNetworkId" => String.t() | atom(),
        "LinkId" => String.t() | atom(),
        "State" => list(any())
      }

  """
  @type customer_gateway_association() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_attachment_request() :: %{}

  """
  @type delete_attachment_request() :: %{}

  @typedoc """

  ## Example:

      delete_attachment_response() :: %{
        "Attachment" => attachment()
      }

  """
  @type delete_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_connect_peer_request() :: %{}

  """
  @type delete_connect_peer_request() :: %{}

  @typedoc """

  ## Example:

      delete_connect_peer_response() :: %{
        "ConnectPeer" => connect_peer()
      }

  """
  @type delete_connect_peer_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_connection_request() :: %{}

  """
  @type delete_connection_request() :: %{}

  @typedoc """

  ## Example:

      delete_connection_response() :: %{
        "Connection" => connection()
      }

  """
  @type delete_connection_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_context_store_request() :: %{}

  """
  @type delete_context_store_request() :: %{}

  @typedoc """

  ## Example:

      delete_context_store_response() :: %{
        "ContextStore" => context_store()
      }

  """
  @type delete_context_store_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_core_network_policy_version_request() :: %{}

  """
  @type delete_core_network_policy_version_request() :: %{}

  @typedoc """

  ## Example:

      delete_core_network_policy_version_response() :: %{
        "CoreNetworkPolicy" => core_network_policy()
      }

  """
  @type delete_core_network_policy_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_core_network_prefix_list_association_request() :: %{}

  """
  @type delete_core_network_prefix_list_association_request() :: %{}

  @typedoc """

  ## Example:

      delete_core_network_prefix_list_association_response() :: %{
        "CoreNetworkId" => String.t() | atom(),
        "PrefixListArn" => String.t() | atom()
      }

  """
  @type delete_core_network_prefix_list_association_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      delete_core_network_request() :: %{}

  """
  @type delete_core_network_request() :: %{}

  @typedoc """

  ## Example:

      delete_core_network_response() :: %{
        "CoreNetwork" => core_network()
      }

  """
  @type delete_core_network_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_device_request() :: %{}

  """
  @type delete_device_request() :: %{}

  @typedoc """

  ## Example:

      delete_device_response() :: %{
        "Device" => device()
      }

  """
  @type delete_device_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_global_network_request() :: %{}

  """
  @type delete_global_network_request() :: %{}

  @typedoc """

  ## Example:

      delete_global_network_response() :: %{
        "GlobalNetwork" => global_network()
      }

  """
  @type delete_global_network_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_link_request() :: %{}

  """
  @type delete_link_request() :: %{}

  @typedoc """

  ## Example:

      delete_link_response() :: %{
        "Link" => link()
      }

  """
  @type delete_link_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_network_scope_request() :: %{}

  """
  @type delete_network_scope_request() :: %{}

  @typedoc """

  ## Example:

      delete_network_scope_response() :: %{
        "NetworkScope" => network_scope()
      }

  """
  @type delete_network_scope_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_peering_request() :: %{}

  """
  @type delete_peering_request() :: %{}

  @typedoc """

  ## Example:

      delete_peering_response() :: %{
        "Peering" => peering()
      }

  """
  @type delete_peering_response() :: %{(String.t() | atom()) => any()}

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

      delete_site_request() :: %{}

  """
  @type delete_site_request() :: %{}

  @typedoc """

  ## Example:

      delete_site_response() :: %{
        "Site" => site()
      }

  """
  @type delete_site_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_sse_connect_request() :: %{
        optional("DryRun") => boolean()
      }

  """
  @type delete_sse_connect_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_sse_connect_response() :: %{
        "SseConnect" => sse_connect()
      }

  """
  @type delete_sse_connect_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_sse_connect_transit_gateway_attachment_request() :: %{
        optional("DryRun") => boolean()
      }

  """
  @type delete_sse_connect_transit_gateway_attachment_request() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      delete_sse_connect_transit_gateway_attachment_response() :: %{
        "SseConnectTransitGatewayAttachment" => sse_connect_transit_gateway_attachment()
      }

  """
  @type delete_sse_connect_transit_gateway_attachment_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      deregister_transit_gateway_request() :: %{}

  """
  @type deregister_transit_gateway_request() :: %{}

  @typedoc """

  ## Example:

      deregister_transit_gateway_response() :: %{
        "TransitGatewayRegistration" => transit_gateway_registration()
      }

  """
  @type deregister_transit_gateway_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_global_networks_request() :: %{
        optional("GlobalNetworkIds") => list(String.t() | atom()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type describe_global_networks_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_global_networks_response() :: %{
        "GlobalNetworks" => list(global_network()),
        "NextToken" => String.t() | atom()
      }

  """
  @type describe_global_networks_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      device() :: %{
        "AWSLocation" => aws_location(),
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "DeviceArn" => String.t() | atom(),
        "DeviceId" => String.t() | atom(),
        "GlobalNetworkId" => String.t() | atom(),
        "Location" => location(),
        "Model" => String.t() | atom(),
        "SerialNumber" => String.t() | atom(),
        "SiteId" => String.t() | atom(),
        "State" => list(any()),
        "Tags" => list(tag()),
        "Type" => String.t() | atom(),
        "Vendor" => String.t() | atom()
      }

  """
  @type device() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      direct_connect_gateway_attachment() :: %{
        "Attachment" => attachment(),
        "DirectConnectGatewayArn" => String.t() | atom()
      }

  """
  @type direct_connect_gateway_attachment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disassociate_connect_peer_request() :: %{}

  """
  @type disassociate_connect_peer_request() :: %{}

  @typedoc """

  ## Example:

      disassociate_connect_peer_response() :: %{
        "ConnectPeerAssociation" => connect_peer_association()
      }

  """
  @type disassociate_connect_peer_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disassociate_context_store_request() :: %{}

  """
  @type disassociate_context_store_request() :: %{}

  @typedoc """

  ## Example:

      disassociate_context_store_response() :: %{
        "ContextStoreAssociation" => context_store_association()
      }

  """
  @type disassociate_context_store_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disassociate_customer_gateway_request() :: %{}

  """
  @type disassociate_customer_gateway_request() :: %{}

  @typedoc """

  ## Example:

      disassociate_customer_gateway_response() :: %{
        "CustomerGatewayAssociation" => customer_gateway_association()
      }

  """
  @type disassociate_customer_gateway_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disassociate_link_request() :: %{
        required("DeviceId") => String.t() | atom(),
        required("LinkId") => String.t() | atom()
      }

  """
  @type disassociate_link_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disassociate_link_response() :: %{
        "LinkAssociation" => link_association()
      }

  """
  @type disassociate_link_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disassociate_network_scope_principal_request() :: %{}

  """
  @type disassociate_network_scope_principal_request() :: %{}

  @typedoc """

  ## Example:

      disassociate_network_scope_principal_response() :: %{
        "NetworkScopeId" => String.t() | atom(),
        "Principal" => String.t() | atom(),
        "State" => list(any()),
        "StateReason" => network_scope_principal_state_reason()
      }

  """
  @type disassociate_network_scope_principal_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disassociate_transit_gateway_connect_peer_request() :: %{}

  """
  @type disassociate_transit_gateway_connect_peer_request() :: %{}

  @typedoc """

  ## Example:

      disassociate_transit_gateway_connect_peer_response() :: %{
        "TransitGatewayConnectPeerAssociation" => transit_gateway_connect_peer_association()
      }

  """
  @type disassociate_transit_gateway_connect_peer_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dry_run_operation() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type dry_run_operation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      edge_override() :: %{
        "EdgeSets" => list(list(String.t() | atom())()),
        "UseEdge" => String.t() | atom()
      }

  """
  @type edge_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      execute_core_network_change_set_request() :: %{}

  """
  @type execute_core_network_change_set_request() :: %{}

  @typedoc """

  ## Example:

      execute_core_network_change_set_response() :: %{}

  """
  @type execute_core_network_change_set_response() :: %{}

  @typedoc """

  ## Example:

      get_connect_attachment_request() :: %{}

  """
  @type get_connect_attachment_request() :: %{}

  @typedoc """

  ## Example:

      get_connect_attachment_response() :: %{
        "ConnectAttachment" => connect_attachment()
      }

  """
  @type get_connect_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_connect_peer_associations_request() :: %{
        optional("ConnectPeerIds") => list(String.t() | atom()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type get_connect_peer_associations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_connect_peer_associations_response() :: %{
        "ConnectPeerAssociations" => list(connect_peer_association()),
        "NextToken" => String.t() | atom()
      }

  """
  @type get_connect_peer_associations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_connect_peer_request() :: %{}

  """
  @type get_connect_peer_request() :: %{}

  @typedoc """

  ## Example:

      get_connect_peer_response() :: %{
        "ConnectPeer" => connect_peer()
      }

  """
  @type get_connect_peer_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_connections_request() :: %{
        optional("ConnectionIds") => list(String.t() | atom()),
        optional("DeviceId") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type get_connections_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_connections_response() :: %{
        "Connections" => list(connection()),
        "NextToken" => String.t() | atom()
      }

  """
  @type get_connections_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_context_store_association_request() :: %{}

  """
  @type get_context_store_association_request() :: %{}

  @typedoc """

  ## Example:

      get_context_store_association_response() :: %{
        "ContextStoreAssociation" => context_store_association()
      }

  """
  @type get_context_store_association_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_context_store_request() :: %{}

  """
  @type get_context_store_request() :: %{}

  @typedoc """

  ## Example:

      get_context_store_response() :: %{
        "ContextStore" => context_store()
      }

  """
  @type get_context_store_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_context_version_request() :: %{}

  """
  @type get_context_version_request() :: %{}

  @typedoc """

  ## Example:

      get_context_version_response() :: %{
        "VersionId" => String.t() | atom()
      }

  """
  @type get_context_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_core_network_change_events_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type get_core_network_change_events_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_core_network_change_events_response() :: %{
        "CoreNetworkChangeEvents" => list(core_network_change_event()),
        "NextToken" => String.t() | atom()
      }

  """
  @type get_core_network_change_events_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_core_network_change_set_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type get_core_network_change_set_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_core_network_change_set_response() :: %{
        "CoreNetworkChanges" => list(core_network_change()),
        "NextToken" => String.t() | atom()
      }

  """
  @type get_core_network_change_set_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_core_network_policy_request() :: %{
        optional("Alias") => list(any()),
        optional("PolicyVersionId") => integer()
      }

  """
  @type get_core_network_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_core_network_policy_response() :: %{
        "CoreNetworkPolicy" => core_network_policy()
      }

  """
  @type get_core_network_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_core_network_request() :: %{}

  """
  @type get_core_network_request() :: %{}

  @typedoc """

  ## Example:

      get_core_network_response() :: %{
        "CoreNetwork" => core_network()
      }

  """
  @type get_core_network_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_customer_gateway_associations_request() :: %{
        optional("CustomerGatewayArns") => list(String.t() | atom()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type get_customer_gateway_associations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_customer_gateway_associations_response() :: %{
        "CustomerGatewayAssociations" => list(customer_gateway_association()),
        "NextToken" => String.t() | atom()
      }

  """
  @type get_customer_gateway_associations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_devices_request() :: %{
        optional("DeviceIds") => list(String.t() | atom()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("SiteId") => String.t() | atom()
      }

  """
  @type get_devices_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_devices_response() :: %{
        "Devices" => list(device()),
        "NextToken" => String.t() | atom()
      }

  """
  @type get_devices_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_direct_connect_gateway_attachment_request() :: %{}

  """
  @type get_direct_connect_gateway_attachment_request() :: %{}

  @typedoc """

  ## Example:

      get_direct_connect_gateway_attachment_response() :: %{
        "DirectConnectGatewayAttachment" => direct_connect_gateway_attachment()
      }

  """
  @type get_direct_connect_gateway_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_link_associations_request() :: %{
        optional("DeviceId") => String.t() | atom(),
        optional("LinkId") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type get_link_associations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_link_associations_response() :: %{
        "LinkAssociations" => list(link_association()),
        "NextToken" => String.t() | atom()
      }

  """
  @type get_link_associations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_links_request() :: %{
        optional("LinkIds") => list(String.t() | atom()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("Provider") => String.t() | atom(),
        optional("SiteId") => String.t() | atom(),
        optional("Type") => String.t() | atom()
      }

  """
  @type get_links_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_links_response() :: %{
        "Links" => list(link()),
        "NextToken" => String.t() | atom()
      }

  """
  @type get_links_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_network_resource_counts_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("ResourceType") => String.t() | atom()
      }

  """
  @type get_network_resource_counts_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_network_resource_counts_response() :: %{
        "NetworkResourceCounts" => list(network_resource_count()),
        "NextToken" => String.t() | atom()
      }

  """
  @type get_network_resource_counts_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_network_resource_relationships_request() :: %{
        optional("AccountId") => String.t() | atom(),
        optional("AwsRegion") => String.t() | atom(),
        optional("CoreNetworkId") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("RegisteredGatewayArn") => String.t() | atom(),
        optional("ResourceArn") => String.t() | atom(),
        optional("ResourceType") => String.t() | atom()
      }

  """
  @type get_network_resource_relationships_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_network_resource_relationships_response() :: %{
        "NextToken" => String.t() | atom(),
        "Relationships" => list(relationship())
      }

  """
  @type get_network_resource_relationships_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_network_resources_request() :: %{
        optional("AccountId") => String.t() | atom(),
        optional("AwsRegion") => String.t() | atom(),
        optional("CoreNetworkId") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("RegisteredGatewayArn") => String.t() | atom(),
        optional("ResourceArn") => String.t() | atom(),
        optional("ResourceType") => String.t() | atom()
      }

  """
  @type get_network_resources_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_network_resources_response() :: %{
        "NetworkResources" => list(network_resource()),
        "NextToken" => String.t() | atom()
      }

  """
  @type get_network_resources_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_network_routes_request() :: %{
        optional("DestinationFilters") => map(),
        optional("ExactCidrMatches") => list(String.t() | atom()),
        optional("LongestPrefixMatches") => list(String.t() | atom()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("PrefixListIds") => list(String.t() | atom()),
        optional("States") => list(list(any())()),
        optional("SubnetOfMatches") => list(String.t() | atom()),
        optional("SupernetOfMatches") => list(String.t() | atom()),
        optional("Types") => list(list(any())()),
        required("RouteTableIdentifier") => route_table_identifier()
      }

  """
  @type get_network_routes_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_network_routes_response() :: %{
        "CoreNetworkNetworkFunctionGroup" => core_network_network_function_group_identifier(),
        "CoreNetworkSegmentEdge" => core_network_segment_edge_identifier(),
        "NetworkRoutes" => list(network_route()),
        "NextToken" => String.t() | atom(),
        "RouteTableArn" => String.t() | atom(),
        "RouteTableTimestamp" => non_neg_integer(),
        "RouteTableType" => list(any())
      }

  """
  @type get_network_routes_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_network_scope_request() :: %{}

  """
  @type get_network_scope_request() :: %{}

  @typedoc """

  ## Example:

      get_network_scope_response() :: %{
        "NetworkScope" => network_scope()
      }

  """
  @type get_network_scope_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_network_telemetry_request() :: %{
        optional("AccountId") => String.t() | atom(),
        optional("AwsRegion") => String.t() | atom(),
        optional("CoreNetworkId") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("RegisteredGatewayArn") => String.t() | atom(),
        optional("ResourceArn") => String.t() | atom(),
        optional("ResourceType") => String.t() | atom()
      }

  """
  @type get_network_telemetry_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_network_telemetry_response() :: %{
        "NetworkTelemetry" => list(network_telemetry()),
        "NextToken" => String.t() | atom()
      }

  """
  @type get_network_telemetry_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resource_policy_request() :: %{}

  """
  @type get_resource_policy_request() :: %{}

  @typedoc """

  ## Example:

      get_resource_policy_response() :: %{
        "PolicyDocument" => String.t() | atom()
      }

  """
  @type get_resource_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_route_analysis_request() :: %{}

  """
  @type get_route_analysis_request() :: %{}

  @typedoc """

  ## Example:

      get_route_analysis_response() :: %{
        "RouteAnalysis" => route_analysis()
      }

  """
  @type get_route_analysis_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_site_to_site_vpn_attachment_request() :: %{}

  """
  @type get_site_to_site_vpn_attachment_request() :: %{}

  @typedoc """

  ## Example:

      get_site_to_site_vpn_attachment_response() :: %{
        "SiteToSiteVpnAttachment" => site_to_site_vpn_attachment()
      }

  """
  @type get_site_to_site_vpn_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_sites_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("SiteIds") => list(String.t() | atom())
      }

  """
  @type get_sites_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_sites_response() :: %{
        "NextToken" => String.t() | atom(),
        "Sites" => list(site())
      }

  """
  @type get_sites_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_sse_connect_attachment_request() :: %{}

  """
  @type get_sse_connect_attachment_request() :: %{}

  @typedoc """

  ## Example:

      get_sse_connect_attachment_response() :: %{
        "SseConnectAttachment" => sse_connect_attachment()
      }

  """
  @type get_sse_connect_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_sse_connect_request() :: %{}

  """
  @type get_sse_connect_request() :: %{}

  @typedoc """

  ## Example:

      get_sse_connect_response() :: %{
        "SseConnect" => sse_connect()
      }

  """
  @type get_sse_connect_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_sse_connect_routes_request() :: %{
        optional("DestinationFilters") => map(),
        optional("ExactCidrMatches") => list(String.t() | atom()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("RegionName") => String.t() | atom()
      }

  """
  @type get_sse_connect_routes_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_sse_connect_routes_response() :: %{
        "NextToken" => String.t() | atom(),
        "Routes" => list(sse_connect_route())
      }

  """
  @type get_sse_connect_routes_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_sse_connect_transit_gateway_attachment_request() :: %{}

  """
  @type get_sse_connect_transit_gateway_attachment_request() :: %{}

  @typedoc """

  ## Example:

      get_sse_connect_transit_gateway_attachment_response() :: %{
        "SseConnectTransitGatewayAttachment" => sse_connect_transit_gateway_attachment()
      }

  """
  @type get_sse_connect_transit_gateway_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_transit_gateway_connect_peer_associations_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("TransitGatewayConnectPeerArns") => list(String.t() | atom())
      }

  """
  @type get_transit_gateway_connect_peer_associations_request() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      get_transit_gateway_connect_peer_associations_response() :: %{
        "NextToken" => String.t() | atom(),
        "TransitGatewayConnectPeerAssociations" => list(transit_gateway_connect_peer_association())
      }

  """
  @type get_transit_gateway_connect_peer_associations_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      get_transit_gateway_peering_request() :: %{}

  """
  @type get_transit_gateway_peering_request() :: %{}

  @typedoc """

  ## Example:

      get_transit_gateway_peering_response() :: %{
        "TransitGatewayPeering" => transit_gateway_peering()
      }

  """
  @type get_transit_gateway_peering_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_transit_gateway_registrations_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("TransitGatewayArns") => list(String.t() | atom())
      }

  """
  @type get_transit_gateway_registrations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_transit_gateway_registrations_response() :: %{
        "NextToken" => String.t() | atom(),
        "TransitGatewayRegistrations" => list(transit_gateway_registration())
      }

  """
  @type get_transit_gateway_registrations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_transit_gateway_route_table_attachment_request() :: %{}

  """
  @type get_transit_gateway_route_table_attachment_request() :: %{}

  @typedoc """

  ## Example:

      get_transit_gateway_route_table_attachment_response() :: %{
        "TransitGatewayRouteTableAttachment" => transit_gateway_route_table_attachment()
      }

  """
  @type get_transit_gateway_route_table_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_vpc_attachment_request() :: %{}

  """
  @type get_vpc_attachment_request() :: %{}

  @typedoc """

  ## Example:

      get_vpc_attachment_response() :: %{
        "VpcAttachment" => vpc_attachment()
      }

  """
  @type get_vpc_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      global_network() :: %{
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "GlobalNetworkArn" => String.t() | atom(),
        "GlobalNetworkId" => String.t() | atom(),
        "State" => list(any()),
        "Tags" => list(tag())
      }

  """
  @type global_network() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_exception() :: %{
        "Message" => String.t() | atom(),
        "RetryAfterSeconds" => integer()
      }

  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      link() :: %{
        "Bandwidth" => bandwidth(),
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "GlobalNetworkId" => String.t() | atom(),
        "LinkArn" => String.t() | atom(),
        "LinkId" => String.t() | atom(),
        "Provider" => String.t() | atom(),
        "SiteId" => String.t() | atom(),
        "State" => list(any()),
        "Tags" => list(tag()),
        "Type" => String.t() | atom()
      }

  """
  @type link() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      link_association() :: %{
        "DeviceId" => String.t() | atom(),
        "GlobalNetworkId" => String.t() | atom(),
        "LinkAssociationState" => list(any()),
        "LinkId" => String.t() | atom()
      }

  """
  @type link_association() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_attachment_nat_configurations_request() :: %{
        optional("AttachmentId") => String.t() | atom(),
        optional("CoreNetworkId") => String.t() | atom(),
        optional("Filters") => map(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_attachment_nat_configurations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_attachment_nat_configurations_response() :: %{
        "AttachmentNatConfigurations" => list(attachment_nat_configuration()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_attachment_nat_configurations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_attachment_routing_policy_associations_request() :: %{
        optional("AttachmentId") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_attachment_routing_policy_associations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_attachment_routing_policy_associations_response() :: %{
        "AttachmentRoutingPolicyAssociations" => list(attachment_routing_policy_association_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_attachment_routing_policy_associations_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      list_attachments_request() :: %{
        optional("AttachmentType") => list(any()),
        optional("CoreNetworkId") => String.t() | atom(),
        optional("EdgeLocation") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("State") => list(any())
      }

  """
  @type list_attachments_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_attachments_response() :: %{
        "Attachments" => list(attachment()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_attachments_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_connect_peers_request() :: %{
        optional("ConnectAttachmentId") => String.t() | atom(),
        optional("CoreNetworkId") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_connect_peers_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_connect_peers_response() :: %{
        "ConnectPeers" => list(connect_peer_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_connect_peers_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_context_changes_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("FromVersionId") => String.t() | atom()
      }

  """
  @type list_context_changes_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_context_changes_response() :: %{
        "ContextChanges" => list(context_change()),
        "FromVersionId" => String.t() | atom(),
        "NextToken" => String.t() | atom(),
        "ToVersionId" => String.t() | atom()
      }

  """
  @type list_context_changes_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_context_store_associations_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_context_store_associations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_context_store_associations_response() :: %{
        "ContextStoreAssociations" => list(context_store_association()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_context_store_associations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_context_stores_request() :: %{
        optional("GlobalNetworkId") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_context_stores_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_context_stores_response() :: %{
        "ContextStores" => list(context_store()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_context_stores_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_contexts_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_contexts_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_contexts_response() :: %{
        "Contexts" => list(context_entry()),
        "NextToken" => String.t() | atom(),
        "VersionId" => String.t() | atom()
      }

  """
  @type list_contexts_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_core_network_dry_run_routes_request() :: %{
        optional("DestinationFilters") => map(),
        optional("DryRunChangeStates") => list(list(any())()),
        optional("ExactCidrMatches") => list(String.t() | atom()),
        optional("IsOverlappingRoute") => boolean(),
        optional("LongestPrefixMatches") => list(String.t() | atom()),
        optional("MaxResults") => integer(),
        optional("NetworkFunctionGroupName") => String.t() | atom(),
        optional("NextToken") => String.t() | atom(),
        optional("PrefixListIds") => list(String.t() | atom()),
        optional("SegmentName") => String.t() | atom(),
        optional("States") => list(list(any())()),
        optional("SubnetOfMatches") => list(String.t() | atom()),
        optional("SupernetOfMatches") => list(String.t() | atom()),
        optional("Types") => list(list(any())()),
        required("EdgeLocation") => String.t() | atom(),
        required("PolicyVersionId") => integer()
      }

  """
  @type list_core_network_dry_run_routes_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_core_network_dry_run_routes_response() :: %{
        "NetworkRoutes" => list(network_route()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_core_network_dry_run_routes_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_core_network_policy_versions_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_core_network_policy_versions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_core_network_policy_versions_response() :: %{
        "CoreNetworkPolicyVersions" => list(core_network_policy_version()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_core_network_policy_versions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_core_network_prefix_list_associations_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("PrefixListArn") => String.t() | atom()
      }

  """
  @type list_core_network_prefix_list_associations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_core_network_prefix_list_associations_response() :: %{
        "NextToken" => String.t() | atom(),
        "PrefixListAssociations" => list(prefix_list_association())
      }

  """
  @type list_core_network_prefix_list_associations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_core_network_routing_information_request() :: %{
        optional("CommunityMatches") => list(String.t() | atom()),
        optional("ExactAsPathMatches") => list(String.t() | atom()),
        optional("ExactPrefixMatches") => list(String.t() | atom()),
        optional("LocalPreferenceMatches") => list(String.t() | atom()),
        optional("LongestPrefixMatches") => list(String.t() | atom()),
        optional("MaxResults") => integer(),
        optional("MedMatches") => list(String.t() | atom()),
        optional("NextHopFilters") => map(),
        optional("NextToken") => String.t() | atom(),
        optional("SubnetOfMatches") => list(String.t() | atom()),
        optional("SupernetOfMatches") => list(String.t() | atom()),
        required("EdgeLocation") => String.t() | atom(),
        required("SegmentName") => String.t() | atom()
      }

  """
  @type list_core_network_routing_information_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_core_network_routing_information_response() :: %{
        "CoreNetworkRoutingInformation" => list(core_network_routing_information()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_core_network_routing_information_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_core_networks_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_core_networks_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_core_networks_response() :: %{
        "CoreNetworks" => list(core_network_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_core_networks_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_network_scope_principals_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("Principals") => list(String.t() | atom())
      }

  """
  @type list_network_scope_principals_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_network_scope_principals_response() :: %{
        "NetworkScopePrincipals" => list(network_scope_principal()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_network_scope_principals_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_network_scopes_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_network_scopes_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_network_scopes_response() :: %{
        "NetworkScopes" => list(network_scope_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_network_scopes_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_organization_service_access_status_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_organization_service_access_status_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_organization_service_access_status_response() :: %{
        "NextToken" => String.t() | atom(),
        "OrganizationStatus" => organization_status()
      }

  """
  @type list_organization_service_access_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_peerings_request() :: %{
        optional("CoreNetworkId") => String.t() | atom(),
        optional("EdgeLocation") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("PeeringType") => list(any()),
        optional("State") => list(any())
      }

  """
  @type list_peerings_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_peerings_response() :: %{
        "NextToken" => String.t() | atom(),
        "Peerings" => list(peering())
      }

  """
  @type list_peerings_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_sse_connect_transit_gateway_attachments_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("SseConnectId") => String.t() | atom()
      }

  """
  @type list_sse_connect_transit_gateway_attachments_request() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      list_sse_connect_transit_gateway_attachments_response() :: %{
        "NextToken" => String.t() | atom(),
        "SseConnectTransitGatewayAttachments" => list(sse_connect_transit_gateway_attachment())
      }

  """
  @type list_sse_connect_transit_gateway_attachments_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      list_sse_connects_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_sse_connects_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_sse_connects_response() :: %{
        "NextToken" => String.t() | atom(),
        "SseConnects" => list(sse_connect())
      }

  """
  @type list_sse_connects_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_sse_regions_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("SseVendor") => String.t() | atom()
      }

  """
  @type list_sse_regions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_sse_regions_response() :: %{
        "NextToken" => String.t() | atom(),
        "Regions" => list(String.t() | atom())
      }

  """
  @type list_sse_regions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_request() :: %{}

  """
  @type list_tags_for_resource_request() :: %{}

  @typedoc """

  ## Example:

      list_tags_for_resource_response() :: %{
        "TagList" => list(tag())
      }

  """
  @type list_tags_for_resource_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      location() :: %{
        "Address" => String.t() | atom(),
        "Latitude" => String.t() | atom(),
        "Longitude" => String.t() | atom()
      }

  """
  @type location() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      multipath_resilience_change_values() :: %{
        "EdgeSets" => list(list(String.t() | atom())()),
        "Mode" => list(any())
      }

  """
  @type multipath_resilience_change_values() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      nat_rule() :: %{
        "MatchSourceCidr" => String.t() | atom(),
        "NatCidr" => String.t() | atom(),
        "RuleNumber" => integer(),
        "State" => list(any())
      }

  """
  @type nat_rule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      nat_rule_request() :: %{
        "MatchSourceCidr" => String.t() | atom(),
        "NatCidr" => String.t() | atom(),
        "RuleNumber" => integer()
      }

  """
  @type nat_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_function_group() :: %{
        "Name" => String.t() | atom()
      }

  """
  @type network_function_group() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_resource() :: %{
        "AccountId" => String.t() | atom(),
        "AwsRegion" => String.t() | atom(),
        "CoreNetworkId" => String.t() | atom(),
        "Definition" => String.t() | atom(),
        "DefinitionTimestamp" => non_neg_integer(),
        "Metadata" => map(),
        "RegisteredGatewayArn" => String.t() | atom(),
        "ResourceArn" => String.t() | atom(),
        "ResourceId" => String.t() | atom(),
        "ResourceType" => String.t() | atom(),
        "Tags" => list(tag())
      }

  """
  @type network_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_resource_count() :: %{
        "Count" => integer(),
        "ResourceType" => String.t() | atom()
      }

  """
  @type network_resource_count() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_resource_summary() :: %{
        "Definition" => String.t() | atom(),
        "IsMiddlebox" => boolean(),
        "NameTag" => String.t() | atom(),
        "RegisteredGatewayArn" => String.t() | atom(),
        "ResourceArn" => String.t() | atom(),
        "ResourceType" => String.t() | atom()
      }

  """
  @type network_resource_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_route() :: %{
        "DestinationCidrBlock" => String.t() | atom(),
        "Destinations" => list(network_route_destination()),
        "DryRunChangeState" => list(any()),
        "IsOverlappingRoute" => boolean(),
        "PrefixListId" => String.t() | atom(),
        "State" => list(any()),
        "Type" => list(any())
      }

  """
  @type network_route() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_route_destination() :: %{
        "CoreNetworkAttachmentId" => String.t() | atom(),
        "EdgeLocation" => String.t() | atom(),
        "NetworkFunctionGroupName" => String.t() | atom(),
        "ResourceId" => String.t() | atom(),
        "ResourceType" => String.t() | atom(),
        "SegmentName" => String.t() | atom(),
        "TransitGatewayAttachmentId" => String.t() | atom()
      }

  """
  @type network_route_destination() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_scope() :: %{
        "AccessMode" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "Name" => String.t() | atom(),
        "NetworkScopeArn" => String.t() | atom(),
        "NetworkScopeId" => String.t() | atom(),
        "NetworkScopeRegions" => list(String.t() | atom()),
        "State" => list(any()),
        "StateReason" => network_scope_state_reason()
      }

  """
  @type network_scope() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_scope_principal() :: %{
        "NetworkScopeId" => String.t() | atom(),
        "Principal" => String.t() | atom(),
        "PrincipalRegions" => list(String.t() | atom()),
        "State" => list(any()),
        "StateReason" => network_scope_principal_state_reason()
      }

  """
  @type network_scope_principal() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_scope_principal_state_reason() :: %{
        "Code" => list(any()),
        "Message" => String.t() | atom()
      }

  """
  @type network_scope_principal_state_reason() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_scope_state_reason() :: %{
        "Code" => list(any()),
        "Message" => String.t() | atom()
      }

  """
  @type network_scope_state_reason() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_scope_summary() :: %{
        "AccessMode" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "Name" => String.t() | atom(),
        "NetworkScopeArn" => String.t() | atom(),
        "NetworkScopeId" => String.t() | atom(),
        "State" => list(any()),
        "StateReason" => network_scope_state_reason()
      }

  """
  @type network_scope_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      network_telemetry() :: %{
        "AccountId" => String.t() | atom(),
        "Address" => String.t() | atom(),
        "AwsRegion" => String.t() | atom(),
        "CoreNetworkId" => String.t() | atom(),
        "Health" => connection_health(),
        "RegisteredGatewayArn" => String.t() | atom(),
        "ResourceArn" => String.t() | atom(),
        "ResourceId" => String.t() | atom(),
        "ResourceType" => String.t() | atom()
      }

  """
  @type network_telemetry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      organization_status() :: %{
        "AccountStatusList" => list(account_status()),
        "OrganizationAwsServiceAccessStatus" => String.t() | atom(),
        "OrganizationId" => String.t() | atom(),
        "SLRDeploymentStatus" => String.t() | atom()
      }

  """
  @type organization_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      path_component() :: %{
        "DestinationCidrBlock" => String.t() | atom(),
        "Resource" => network_resource_summary(),
        "Sequence" => integer()
      }

  """
  @type path_component() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      peering() :: %{
        "CoreNetworkArn" => String.t() | atom(),
        "CoreNetworkId" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "EdgeLocation" => String.t() | atom(),
        "LastModificationErrors" => list(peering_error()),
        "OwnerAccountId" => String.t() | atom(),
        "PeeringId" => String.t() | atom(),
        "PeeringType" => list(any()),
        "ResourceArn" => String.t() | atom(),
        "State" => list(any()),
        "Tags" => list(tag())
      }

  """
  @type peering() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      peering_error() :: %{
        "Code" => list(any()),
        "Message" => String.t() | atom(),
        "MissingPermissionsContext" => permissions_error_context(),
        "RequestId" => String.t() | atom(),
        "ResourceArn" => String.t() | atom()
      }

  """
  @type peering_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      permissions_error_context() :: %{
        "MissingPermission" => String.t() | atom()
      }

  """
  @type permissions_error_context() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prefix_list_association() :: %{
        "CoreNetworkId" => String.t() | atom(),
        "PrefixListAlias" => String.t() | atom(),
        "PrefixListArn" => String.t() | atom()
      }

  """
  @type prefix_list_association() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      proposed_network_function_group_change() :: %{
        "AttachmentPolicyRuleNumber" => integer(),
        "NetworkFunctionGroupName" => String.t() | atom(),
        "Tags" => list(tag())
      }

  """
  @type proposed_network_function_group_change() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      proposed_segment_change() :: %{
        "AttachmentPolicyRuleNumber" => integer(),
        "SegmentName" => String.t() | atom(),
        "Tags" => list(tag())
      }

  """
  @type proposed_segment_change() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_attachment_routing_policy_label_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("AttachmentId") => String.t() | atom(),
        required("CoreNetworkId") => String.t() | atom(),
        required("RoutingPolicyLabel") => String.t() | atom()
      }

  """
  @type put_attachment_routing_policy_label_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_attachment_routing_policy_label_response() :: %{
        "AttachmentId" => String.t() | atom(),
        "CoreNetworkId" => String.t() | atom(),
        "RoutingPolicyLabel" => String.t() | atom()
      }

  """
  @type put_attachment_routing_policy_label_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_core_network_policy_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("LatestVersionId") => integer(),
        required("PolicyDocument") => String.t() | atom()
      }

  """
  @type put_core_network_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_core_network_policy_response() :: %{
        "CoreNetworkPolicy" => core_network_policy()
      }

  """
  @type put_core_network_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_resource_policy_request() :: %{
        required("PolicyDocument") => String.t() | atom()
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

      register_transit_gateway_request() :: %{
        required("TransitGatewayArn") => String.t() | atom()
      }

  """
  @type register_transit_gateway_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      register_transit_gateway_response() :: %{
        "TransitGatewayRegistration" => transit_gateway_registration()
      }

  """
  @type register_transit_gateway_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      reject_attachment_request() :: %{}

  """
  @type reject_attachment_request() :: %{}

  @typedoc """

  ## Example:

      reject_attachment_response() :: %{
        "Attachment" => attachment()
      }

  """
  @type reject_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      relationship() :: %{
        "From" => String.t() | atom(),
        "To" => String.t() | atom()
      }

  """
  @type relationship() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      remove_attachment_routing_policy_label_request() :: %{}

  """
  @type remove_attachment_routing_policy_label_request() :: %{}

  @typedoc """

  ## Example:

      remove_attachment_routing_policy_label_response() :: %{
        "AttachmentId" => String.t() | atom(),
        "CoreNetworkId" => String.t() | atom(),
        "RoutingPolicyLabel" => String.t() | atom()
      }

  """
  @type remove_attachment_routing_policy_label_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "Context" => map(),
        "Message" => String.t() | atom(),
        "ResourceId" => String.t() | atom(),
        "ResourceType" => String.t() | atom()
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      restore_core_network_policy_version_request() :: %{}

  """
  @type restore_core_network_policy_version_request() :: %{}

  @typedoc """

  ## Example:

      restore_core_network_policy_version_response() :: %{
        "CoreNetworkPolicy" => core_network_policy()
      }

  """
  @type restore_core_network_policy_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      route_analysis() :: %{
        "Destination" => route_analysis_endpoint_options(),
        "ForwardPath" => route_analysis_path(),
        "GlobalNetworkId" => String.t() | atom(),
        "IncludeReturnPath" => boolean(),
        "OwnerAccountId" => String.t() | atom(),
        "ReturnPath" => route_analysis_path(),
        "RouteAnalysisId" => String.t() | atom(),
        "Source" => route_analysis_endpoint_options(),
        "StartTimestamp" => non_neg_integer(),
        "Status" => list(any()),
        "UseMiddleboxes" => boolean()
      }

  """
  @type route_analysis() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      route_analysis_completion() :: %{
        "ReasonCode" => list(any()),
        "ReasonContext" => map(),
        "ResultCode" => list(any())
      }

  """
  @type route_analysis_completion() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      route_analysis_endpoint_options() :: %{
        "IpAddress" => String.t() | atom(),
        "TransitGatewayArn" => String.t() | atom(),
        "TransitGatewayAttachmentArn" => String.t() | atom()
      }

  """
  @type route_analysis_endpoint_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      route_analysis_endpoint_options_specification() :: %{
        "IpAddress" => String.t() | atom(),
        "TransitGatewayAttachmentArn" => String.t() | atom()
      }

  """
  @type route_analysis_endpoint_options_specification() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      route_analysis_path() :: %{
        "CompletionStatus" => route_analysis_completion(),
        "Path" => list(path_component())
      }

  """
  @type route_analysis_path() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      route_table_identifier() :: %{
        "CoreNetworkNetworkFunctionGroup" => core_network_network_function_group_identifier(),
        "CoreNetworkSegmentEdge" => core_network_segment_edge_identifier(),
        "TransitGatewayRouteTableArn" => String.t() | atom()
      }

  """
  @type route_table_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      routing_information_next_hop() :: %{
        "CoreNetworkAttachmentId" => String.t() | atom(),
        "EdgeLocation" => String.t() | atom(),
        "IpAddress" => String.t() | atom(),
        "ResourceId" => String.t() | atom(),
        "ResourceType" => String.t() | atom(),
        "SegmentName" => String.t() | atom()
      }

  """
  @type routing_information_next_hop() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      routing_policy_association_detail() :: %{
        "RoutingPolicyNames" => list(String.t() | atom()),
        "SharedSegments" => list(String.t() | atom())
      }

  """
  @type routing_policy_association_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_insertion_action() :: %{
        "Action" => list(any()),
        "Mode" => list(any()),
        "Via" => via(),
        "WhenSentTo" => when_sent_to()
      }

  """
  @type service_insertion_action() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_insertion_segments() :: %{
        "SendTo" => list(String.t() | atom()),
        "SendVia" => list(String.t() | atom())
      }

  """
  @type service_insertion_segments() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "LimitCode" => String.t() | atom(),
        "Message" => String.t() | atom(),
        "ResourceId" => String.t() | atom(),
        "ResourceType" => String.t() | atom(),
        "ServiceCode" => String.t() | atom()
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      site() :: %{
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "GlobalNetworkId" => String.t() | atom(),
        "Location" => location(),
        "SiteArn" => String.t() | atom(),
        "SiteId" => String.t() | atom(),
        "State" => list(any()),
        "Tags" => list(tag())
      }

  """
  @type site() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      site_to_site_vpn_attachment() :: %{
        "Attachment" => attachment(),
        "VpnConnectionArn" => String.t() | atom()
      }

  """
  @type site_to_site_vpn_attachment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sse_connect() :: %{
        "AttachmentRegions" => list(sse_connect_attachment_region()),
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "PartnerLinkStatus" => list(any()),
        "SseConnectArn" => String.t() | atom(),
        "SseConnectId" => String.t() | atom(),
        "SseRegions" => list(sse_connect_sse_region()),
        "SseVendor" => String.t() | atom(),
        "State" => list(any()),
        "Tags" => list(tag()),
        "UpdatedAt" => non_neg_integer()
      }

  """
  @type sse_connect() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sse_connect_attachment() :: %{
        "Attachment" => attachment(),
        "SseConnectArn" => String.t() | atom()
      }

  """
  @type sse_connect_attachment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sse_connect_attachment_region() :: %{
        "RegionName" => String.t() | atom()
      }

  """
  @type sse_connect_attachment_region() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sse_connect_route() :: %{
        "DestinationCidrBlock" => String.t() | atom(),
        "Destinations" => list(sse_connect_route_destination()),
        "Source" => list(any())
      }

  """
  @type sse_connect_route() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sse_connect_route_destination() :: %{
        "CoreNetworkDestination" => sse_route_core_network_destination(),
        "SseDestination" => sse_route_sse_destination(),
        "TransitGatewayDestination" => sse_route_transit_gateway_destination()
      }

  """
  @type sse_connect_route_destination() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sse_connect_sse_region() :: %{
        "PeerHealthStatus" => list(any()),
        "RegionName" => String.t() | atom()
      }

  """
  @type sse_connect_sse_region() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sse_connect_transit_gateway_attachment() :: %{
        "CreatedAt" => non_neg_integer(),
        "OwnerAccountId" => String.t() | atom(),
        "SseConnectId" => String.t() | atom(),
        "SseConnectTransitGatewayAttachmentArn" => String.t() | atom(),
        "SseConnectTransitGatewayAttachmentId" => String.t() | atom(),
        "State" => list(any()),
        "StateReason" => sse_connect_transit_gateway_attachment_state_reason(),
        "Tags" => list(tag()),
        "TransitGatewayArn" => String.t() | atom(),
        "TransitGatewayAttachmentId" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }

  """
  @type sse_connect_transit_gateway_attachment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sse_connect_transit_gateway_attachment_state_reason() :: %{
        "Code" => list(any()),
        "Message" => String.t() | atom()
      }

  """
  @type sse_connect_transit_gateway_attachment_state_reason() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sse_route_core_network_destination() :: %{
        "SseConnectCoreNetworkAttachmentId" => String.t() | atom()
      }

  """
  @type sse_route_core_network_destination() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sse_route_sse_destination() :: %{
        "SseRegion" => String.t() | atom(),
        "SseRouteType" => list(any()),
        "SseVendor" => String.t() | atom()
      }

  """
  @type sse_route_sse_destination() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sse_route_transit_gateway_destination() :: %{
        "SseConnectTransitGatewayAttachmentId" => String.t() | atom()
      }

  """
  @type sse_route_transit_gateway_destination() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_core_network_policy_dry_run_request() :: %{
        optional("ClientToken") => String.t() | atom()
      }

  """
  @type start_core_network_policy_dry_run_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_core_network_policy_dry_run_response() :: %{
        "CoreNetworkId" => String.t() | atom(),
        "DryRunState" => list(any()),
        "PolicyVersionId" => integer()
      }

  """
  @type start_core_network_policy_dry_run_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_organization_service_access_update_request() :: %{
        required("Action") => String.t() | atom()
      }

  """
  @type start_organization_service_access_update_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_organization_service_access_update_response() :: %{
        "OrganizationStatus" => organization_status()
      }

  """
  @type start_organization_service_access_update_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_route_analysis_request() :: %{
        optional("IncludeReturnPath") => boolean(),
        optional("UseMiddleboxes") => boolean(),
        required("Destination") => route_analysis_endpoint_options_specification(),
        required("Source") => route_analysis_endpoint_options_specification()
      }

  """
  @type start_route_analysis_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_route_analysis_response() :: %{
        "RouteAnalysis" => route_analysis()
      }

  """
  @type start_route_analysis_response() :: %{(String.t() | atom()) => any()}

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

      tag_resource_request() :: %{
        required("Tags") => list(tag())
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
        "Message" => String.t() | atom(),
        "RetryAfterSeconds" => integer()
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      transit_gateway_connect_peer_association() :: %{
        "DeviceId" => String.t() | atom(),
        "GlobalNetworkId" => String.t() | atom(),
        "LinkId" => String.t() | atom(),
        "State" => list(any()),
        "TransitGatewayConnectPeerArn" => String.t() | atom()
      }

  """
  @type transit_gateway_connect_peer_association() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      transit_gateway_peering() :: %{
        "Peering" => peering(),
        "TransitGatewayArn" => String.t() | atom(),
        "TransitGatewayPeeringAttachmentId" => String.t() | atom()
      }

  """
  @type transit_gateway_peering() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      transit_gateway_registration() :: %{
        "GlobalNetworkId" => String.t() | atom(),
        "State" => transit_gateway_registration_state_reason(),
        "TransitGatewayArn" => String.t() | atom()
      }

  """
  @type transit_gateway_registration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      transit_gateway_registration_state_reason() :: %{
        "Code" => list(any()),
        "Message" => String.t() | atom()
      }

  """
  @type transit_gateway_registration_state_reason() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      transit_gateway_route_table_attachment() :: %{
        "Attachment" => attachment(),
        "PeeringId" => String.t() | atom(),
        "TransitGatewayRouteTableArn" => String.t() | atom()
      }

  """
  @type transit_gateway_route_table_attachment() :: %{(String.t() | atom()) => any()}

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

      update_attachment_nat_configuration_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("NatGatewayRules") => list(nat_rule_request()),
        optional("NatGatewaySupport") => list(any()),
        optional("NatSystemRouteSupport") => boolean()
      }

  """
  @type update_attachment_nat_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_attachment_nat_configuration_response() :: %{
        "AttachmentId" => String.t() | atom(),
        "NatGatewayRules" => list(nat_rule()),
        "NatGatewaySupport" => list(any()),
        "NatSystemRouteSupport" => boolean()
      }

  """
  @type update_attachment_nat_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_connection_request() :: %{
        optional("ConnectedLinkId") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("LinkId") => String.t() | atom()
      }

  """
  @type update_connection_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_connection_response() :: %{
        "Connection" => connection()
      }

  """
  @type update_connection_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_context_store_request() :: %{
        optional("Description") => String.t() | atom()
      }

  """
  @type update_context_store_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_context_store_response() :: %{
        "ContextStore" => context_store()
      }

  """
  @type update_context_store_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_core_network_request() :: %{
        optional("Description") => String.t() | atom()
      }

  """
  @type update_core_network_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_core_network_response() :: %{
        "CoreNetwork" => core_network()
      }

  """
  @type update_core_network_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_device_request() :: %{
        optional("AWSLocation") => aws_location(),
        optional("Description") => String.t() | atom(),
        optional("Location") => location(),
        optional("Model") => String.t() | atom(),
        optional("SerialNumber") => String.t() | atom(),
        optional("SiteId") => String.t() | atom(),
        optional("Type") => String.t() | atom(),
        optional("Vendor") => String.t() | atom()
      }

  """
  @type update_device_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_device_response() :: %{
        "Device" => device()
      }

  """
  @type update_device_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_direct_connect_gateway_attachment_request() :: %{
        optional("EdgeLocations") => list(String.t() | atom())
      }

  """
  @type update_direct_connect_gateway_attachment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_direct_connect_gateway_attachment_response() :: %{
        "DirectConnectGatewayAttachment" => direct_connect_gateway_attachment()
      }

  """
  @type update_direct_connect_gateway_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_global_network_request() :: %{
        optional("Description") => String.t() | atom()
      }

  """
  @type update_global_network_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_global_network_response() :: %{
        "GlobalNetwork" => global_network()
      }

  """
  @type update_global_network_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_link_request() :: %{
        optional("Bandwidth") => bandwidth(),
        optional("Description") => String.t() | atom(),
        optional("Provider") => String.t() | atom(),
        optional("Type") => String.t() | atom()
      }

  """
  @type update_link_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_link_response() :: %{
        "Link" => link()
      }

  """
  @type update_link_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_network_resource_metadata_request() :: %{
        required("Metadata") => map()
      }

  """
  @type update_network_resource_metadata_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_network_resource_metadata_response() :: %{
        "Metadata" => map(),
        "ResourceArn" => String.t() | atom()
      }

  """
  @type update_network_resource_metadata_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_network_scope_request() :: %{
        optional("Name") => String.t() | atom(),
        optional("NetworkScopeRegions") => list(String.t() | atom())
      }

  """
  @type update_network_scope_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_network_scope_response() :: %{
        "NetworkScope" => network_scope()
      }

  """
  @type update_network_scope_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_site_request() :: %{
        optional("Description") => String.t() | atom(),
        optional("Location") => location()
      }

  """
  @type update_site_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_site_response() :: %{
        "Site" => site()
      }

  """
  @type update_site_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_sse_connect_request() :: %{
        optional("Description") => String.t() | atom(),
        optional("DryRun") => boolean(),
        optional("SseRegions") => list(String.t() | atom())
      }

  """
  @type update_sse_connect_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_sse_connect_response() :: %{
        "SseConnect" => sse_connect()
      }

  """
  @type update_sse_connect_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_vpc_attachment_request() :: %{
        optional("AddSubnetArns") => list(String.t() | atom()),
        optional("Options") => vpc_options(),
        optional("RemoveSubnetArns") => list(String.t() | atom())
      }

  """
  @type update_vpc_attachment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_vpc_attachment_response() :: %{
        "VpcAttachment" => vpc_attachment()
      }

  """
  @type update_vpc_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "Fields" => list(validation_exception_field()),
        "Message" => String.t() | atom(),
        "Reason" => list(any()),
        "ReasonCode" => list(any())
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception_field() :: %{
        "Message" => String.t() | atom(),
        "Name" => String.t() | atom()
      }

  """
  @type validation_exception_field() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      via() :: %{
        "NetworkFunctionGroups" => list(network_function_group()),
        "WithEdgeOverrides" => list(edge_override())
      }

  """
  @type via() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vpc_attachment() :: %{
        "Attachment" => attachment(),
        "Options" => vpc_options(),
        "SubnetArns" => list(String.t() | atom())
      }

  """
  @type vpc_attachment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vpc_options() :: %{
        "ApplianceModeSupport" => boolean(),
        "DnsSupport" => boolean(),
        "Ipv6Support" => boolean(),
        "SecurityGroupReferencingSupport" => boolean()
      }

  """
  @type vpc_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      when_sent_to() :: %{
        "WhenSentToSegmentsList" => list(String.t() | atom())
      }

  """
  @type when_sent_to() :: %{(String.t() | atom()) => any()}

  @type accept_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type associate_connect_peer_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type associate_context_store_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type associate_customer_gateway_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type associate_link_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type associate_network_scope_principal_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type associate_transit_gateway_connect_peer_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_connect_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_connect_peer_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_connection_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_context_store_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_core_network_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | core_network_policy_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_core_network_prefix_list_association_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_device_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_direct_connect_gateway_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_global_network_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_link_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_network_scope_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_site_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_site_to_site_vpn_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_sse_connect_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | dry_run_operation()
          | conflict_exception()
          | access_denied_exception()

  @type create_sse_connect_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_sse_connect_transit_gateway_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | dry_run_operation()
          | conflict_exception()
          | access_denied_exception()

  @type create_transit_gateway_peering_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_transit_gateway_route_table_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_vpc_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_connect_peer_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_connection_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_context_store_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_core_network_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_core_network_policy_version_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_core_network_prefix_list_association_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_device_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_global_network_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_link_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_network_scope_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_peering_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_site_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_sse_connect_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | dry_run_operation()
          | conflict_exception()
          | access_denied_exception()

  @type delete_sse_connect_transit_gateway_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | dry_run_operation()
          | conflict_exception()
          | access_denied_exception()

  @type deregister_transit_gateway_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type describe_global_networks_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type disassociate_connect_peer_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disassociate_context_store_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disassociate_customer_gateway_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disassociate_link_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disassociate_network_scope_principal_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disassociate_transit_gateway_connect_peer_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type execute_core_network_change_set_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_connect_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_connect_peer_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_connect_peer_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_connections_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_context_store_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_context_store_association_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_context_version_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_core_network_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_core_network_change_events_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_core_network_change_set_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_core_network_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_customer_gateway_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_devices_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_direct_connect_gateway_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_link_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_links_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_network_resource_counts_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_network_resource_relationships_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_network_resources_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_network_routes_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_network_scope_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_network_telemetry_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_route_analysis_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_site_to_site_vpn_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_sites_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_sse_connect_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_sse_connect_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_sse_connect_routes_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_sse_connect_transit_gateway_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_transit_gateway_connect_peer_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_transit_gateway_peering_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_transit_gateway_registrations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_transit_gateway_route_table_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_vpc_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_attachment_nat_configurations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_attachment_routing_policy_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_attachments_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_connect_peers_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_context_changes_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_context_store_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_context_stores_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_contexts_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_core_network_dry_run_routes_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_core_network_policy_versions_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_core_network_prefix_list_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_core_network_routing_information_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_core_networks_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_network_scope_principals_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_network_scopes_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_peerings_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_sse_connect_transit_gateway_attachments_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_sse_connects_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_sse_regions_errors() ::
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

  @type put_attachment_routing_policy_label_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type put_core_network_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | core_network_policy_exception()
          | conflict_exception()
          | access_denied_exception()

  @type put_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type register_transit_gateway_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type reject_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type remove_attachment_routing_policy_label_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type restore_core_network_policy_version_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_core_network_policy_dry_run_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_organization_service_access_update_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_route_analysis_errors() ::
          validation_exception()
          | throttling_exception()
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
          | conflict_exception()
          | access_denied_exception()

  @type untag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_attachment_nat_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_connection_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_context_store_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_core_network_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_device_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_direct_connect_gateway_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_global_network_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_link_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_network_resource_metadata_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_network_scope_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_site_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_sse_connect_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | dry_run_operation()
          | conflict_exception()
          | access_denied_exception()

  @type update_vpc_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2019-07-05",
      content_type: "application/x-amz-json-1.1",
      credential_scope: "us-west-2",
      endpoint_prefix: "networkmanager",
      global?: true,
      hostname: "networkmanager.us-west-2.amazonaws.com",
      protocol: "rest-json",
      service_id: "NetworkManager",
      signature_version: "v4",
      signing_name: "networkmanager",
      target_prefix: nil
    }
  end

  @doc """
  Accepts a core network attachment request.

  Once the attachment request is accepted by a core network owner, the attachment
  is
  created and connected to a core network.
  """
  @spec accept_attachment(map(), String.t() | atom(), accept_attachment_request(), list()) ::
          {:ok, accept_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, accept_attachment_errors()}
  def accept_attachment(%Client{} = client, attachment_id, input, options \\ []) do
    url_path = "/attachments/#{AWS.Util.encode_uri(attachment_id)}/accept"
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
  Associates a core network Connect peer with a device and optionally, with a
  link.

  If you specify a link, it must be associated with the specified device. You can
  only
  associate core network Connect peers that have been created on a core network
  Connect
  attachment on a core network.
  """
  @spec associate_connect_peer(
          map(),
          String.t() | atom(),
          associate_connect_peer_request(),
          list()
        ) ::
          {:ok, associate_connect_peer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_connect_peer_errors()}
  def associate_connect_peer(%Client{} = client, global_network_id, input, options \\ []) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/connect-peer-associations"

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
  Associates a transit gateway with a context store.

  The transit gateway must be registered with the global network of the context
  store, and can't be associated with more than one context store. The context
  store must be in the `AVAILABLE` state.

  The association is in the `ASSOCIATING` state when it's created, and changes to
  `ASSOCIATED` when it's complete.
  """
  @spec associate_context_store(
          map(),
          String.t() | atom(),
          associate_context_store_request(),
          list()
        ) ::
          {:ok, associate_context_store_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_context_store_errors()}
  def associate_context_store(%Client{} = client, context_store_id, input, options \\ []) do
    url_path = "/context-stores/#{AWS.Util.encode_uri(context_store_id)}/associations"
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
  Associates a customer gateway with a device and optionally, with a link.

  If you
  specify a link, it must be associated with the specified device.

  You can only associate customer gateways that are connected to a VPN attachment
  on a
  transit gateway or core network registered in your global network. When you
  register a
  transit gateway or core network, customer gateways that are connected to the
  transit
  gateway are automatically included in the global network. To list customer
  gateways
  that are connected to a transit gateway, use the
  [DescribeVpnConnections](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeVpnConnections.html)
  EC2 API and filter by
  `transit-gateway-id`.

  You cannot associate a customer gateway with more than one device and link.
  """
  @spec associate_customer_gateway(
          map(),
          String.t() | atom(),
          associate_customer_gateway_request(),
          list()
        ) ::
          {:ok, associate_customer_gateway_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_customer_gateway_errors()}
  def associate_customer_gateway(%Client{} = client, global_network_id, input, options \\ []) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/customer-gateway-associations"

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
  Associates a link to a device.

  A device can be associated to multiple links and a link can be associated to
  multiple devices. The device and link must be in the same global network and the
  same site.
  """
  @spec associate_link(map(), String.t() | atom(), associate_link_request(), list()) ::
          {:ok, associate_link_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_link_errors()}
  def associate_link(%Client{} = client, global_network_id, input, options \\ []) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/link-associations"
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
  Associates an AWS account with a network scope as a principal.

  The network scope must be in the `AVAILABLE` state, and the account can't
  already be a principal of the network scope in any state. To associate a
  principal again, disassociate it and wait until `ListNetworkScopePrincipals` no
  longer returns it. The principal is returned in a transitional state. To track
  it, call `ListNetworkScopePrincipals`. An association becomes `ASSOCIATED` or
  `FAILED`. A disassociated principal is removed and is no longer returned.
  """
  @spec associate_network_scope_principal(
          map(),
          String.t() | atom(),
          associate_network_scope_principal_request(),
          list()
        ) ::
          {:ok, associate_network_scope_principal_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_network_scope_principal_errors()}
  def associate_network_scope_principal(
        %Client{} = client,
        network_scope_id,
        input,
        options \\ []
      ) do
    url_path = "/network-scopes/#{AWS.Util.encode_uri(network_scope_id)}/principals"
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
  Associates a transit gateway Connect peer with a device, and optionally, with a
  link.

  If you
  specify a link, it must be associated with the specified device.

  You can only associate transit gateway Connect peers that have been created on a
  transit gateway that's registered in your global network.

  You cannot associate a transit gateway Connect peer with more than one device
  and link.
  """
  @spec associate_transit_gateway_connect_peer(
          map(),
          String.t() | atom(),
          associate_transit_gateway_connect_peer_request(),
          list()
        ) ::
          {:ok, associate_transit_gateway_connect_peer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_transit_gateway_connect_peer_errors()}
  def associate_transit_gateway_connect_peer(
        %Client{} = client,
        global_network_id,
        input,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/transit-gateway-connect-peer-associations"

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
  Creates a core network Connect attachment from a specified core network
  attachment.

  A core network Connect attachment is a GRE-based tunnel attachment that you can
  use to
  establish a connection between a core network and an appliance. A core network
  Connect
  attachment uses an existing VPC attachment as the underlying transport
  mechanism.
  """
  @spec create_connect_attachment(map(), create_connect_attachment_request(), list()) ::
          {:ok, create_connect_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_connect_attachment_errors()}
  def create_connect_attachment(%Client{} = client, input, options \\ []) do
    url_path = "/connect-attachments"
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
  Creates a core network Connect peer for a specified core network connect
  attachment between a core network and an appliance.

  The peer address and transit gateway address must be the same IP address family
  (IPv4 or IPv6).
  """
  @spec create_connect_peer(map(), create_connect_peer_request(), list()) ::
          {:ok, create_connect_peer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_connect_peer_errors()}
  def create_connect_peer(%Client{} = client, input, options \\ []) do
    url_path = "/connect-peers"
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
  Creates a connection between two devices.

  The devices can be a physical or virtual appliance that connects to a
  third-party appliance in a VPC, or a physical appliance that connects to another
  physical appliance in an on-premises network.
  """
  @spec create_connection(map(), String.t() | atom(), create_connection_request(), list()) ::
          {:ok, create_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_connection_errors()}
  def create_connection(%Client{} = client, global_network_id, input, options \\ []) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/connections"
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
  Creates a context store in a global network.

  A context store maintains context entries, such as security groups, subnets, and
  attachments, for the resources connected to the transit gateways that you
  associate with it.

  The context store is in the `PENDING` state when it's created, and changes to
  `AVAILABLE` when it's ready to use.
  """
  @spec create_context_store(map(), String.t() | atom(), create_context_store_request(), list()) ::
          {:ok, create_context_store_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_context_store_errors()}
  def create_context_store(%Client{} = client, global_network_id, input, options \\ []) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/context-stores"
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
  Creates a core network as part of your global network, and optionally, with a
  core network policy.
  """
  @spec create_core_network(map(), create_core_network_request(), list()) ::
          {:ok, create_core_network_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_core_network_errors()}
  def create_core_network(%Client{} = client, input, options \\ []) do
    url_path = "/core-networks"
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
  Creates an association between a core network and a prefix list for routing
  control.
  """
  @spec create_core_network_prefix_list_association(
          map(),
          create_core_network_prefix_list_association_request(),
          list()
        ) ::
          {:ok, create_core_network_prefix_list_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_core_network_prefix_list_association_errors()}
  def create_core_network_prefix_list_association(%Client{} = client, input, options \\ []) do
    url_path = "/prefix-list"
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
  Creates a new device in a global network.

  If you specify both a site ID and a
  location, the location of the site is used for visualization in the Network
  Manager console.
  """
  @spec create_device(map(), String.t() | atom(), create_device_request(), list()) ::
          {:ok, create_device_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_device_errors()}
  def create_device(%Client{} = client, global_network_id, input, options \\ []) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/devices"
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
  Creates an Amazon Web Services Direct Connect gateway attachment
  """
  @spec create_direct_connect_gateway_attachment(
          map(),
          create_direct_connect_gateway_attachment_request(),
          list()
        ) ::
          {:ok, create_direct_connect_gateway_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_direct_connect_gateway_attachment_errors()}
  def create_direct_connect_gateway_attachment(%Client{} = client, input, options \\ []) do
    url_path = "/direct-connect-gateway-attachments"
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
  Creates a new, empty global network.
  """
  @spec create_global_network(map(), create_global_network_request(), list()) ::
          {:ok, create_global_network_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_global_network_errors()}
  def create_global_network(%Client{} = client, input, options \\ []) do
    url_path = "/global-networks"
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
  Creates a new link for a specified site.
  """
  @spec create_link(map(), String.t() | atom(), create_link_request(), list()) ::
          {:ok, create_link_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_link_errors()}
  def create_link(%Client{} = client, global_network_id, input, options \\ []) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/links"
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
  Creates a network scope for AWS Ops Agent for networking.

  A network scope defines the AWS accounts and Regions that AWS Ops Agent for
  networking analyzes.

  The network scope starts in the `PENDING` state and moves to `AVAILABLE` when
  it's ready, or to `FAILED` if a prerequisite is missing. To associate accounts
  with it, call `AssociateNetworkScopePrincipal`.
  """
  @spec create_network_scope(map(), create_network_scope_request(), list()) ::
          {:ok, create_network_scope_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_network_scope_errors()}
  def create_network_scope(%Client{} = client, input, options \\ []) do
    url_path = "/network-scopes"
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
  Creates a new site in a global network.
  """
  @spec create_site(map(), String.t() | atom(), create_site_request(), list()) ::
          {:ok, create_site_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_site_errors()}
  def create_site(%Client{} = client, global_network_id, input, options \\ []) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/sites"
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
  Creates an Amazon Web Services site-to-site VPN attachment on an edge location
  of a core network.
  """
  @spec create_site_to_site_vpn_attachment(
          map(),
          create_site_to_site_vpn_attachment_request(),
          list()
        ) ::
          {:ok, create_site_to_site_vpn_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_site_to_site_vpn_attachment_errors()}
  def create_site_to_site_vpn_attachment(%Client{} = client, input, options \\ []) do
    url_path = "/site-to-site-vpn-attachments"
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
  Creates an Amazon VPC SSE connect (SSE connect).

  An SSE connect sends traffic from your Amazon Web Services Transit Gateway or
  Amazon Web Services Cloud WAN network through a third-party Security Service
  Edge (SSE) provider for inspection, policy enforcement, and internet egress.

  You can create one SSE connect for each SSE provider in your account. The SSE
  provider must be available in each Amazon Web Services Region that you specify.
  To find these Regions, use `ListSSERegions`.
  """
  @spec create_sse_connect(map(), create_sse_connect_request(), list()) ::
          {:ok, create_sse_connect_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_sse_connect_errors()}
  def create_sse_connect(%Client{} = client, input, options \\ []) do
    url_path = "/sse-connects"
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
  Creates an attachment between an SSE connect and a Cloud WAN core network.

  A core network uses a single attachment to an SSE connect for all Regions, so
  you don't specify an edge location. The SSE connect must be in the `AVAILABLE`
  state.

  The attachment propagates default routes (`0.0.0.0/0` and `::/0`) toward your
  core network. To send traffic to the SSE provider, place the attachment in a
  network function group and use a `send-to` segment action in your core network
  policy.
  """
  @spec create_sse_connect_attachment(map(), create_sse_connect_attachment_request(), list()) ::
          {:ok, create_sse_connect_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_sse_connect_attachment_errors()}
  def create_sse_connect_attachment(%Client{} = client, input, options \\ []) do
    url_path = "/sse-connect-attachments"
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
  Creates an attachment between an SSE connect and a transit gateway.

  The attachment is in the Region of the transit gateway, which doesn't need to be
  one of the Regions of the SSE connect. The SSE connect must be in the
  `AVAILABLE` state.

  If another account owns the transit gateway, the attachment is in the
  `PENDING_ATTACHMENT_ACCEPTANCE` state until the transit gateway owner accepts
  it. You can't change the transit gateway of an attachment.
  """
  @spec create_sse_connect_transit_gateway_attachment(
          map(),
          create_sse_connect_transit_gateway_attachment_request(),
          list()
        ) ::
          {:ok, create_sse_connect_transit_gateway_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_sse_connect_transit_gateway_attachment_errors()}
  def create_sse_connect_transit_gateway_attachment(%Client{} = client, input, options \\ []) do
    url_path = "/sse-connect-tgw-attachments"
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
  Creates a transit gateway peering connection.
  """
  @spec create_transit_gateway_peering(map(), create_transit_gateway_peering_request(), list()) ::
          {:ok, create_transit_gateway_peering_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_transit_gateway_peering_errors()}
  def create_transit_gateway_peering(%Client{} = client, input, options \\ []) do
    url_path = "/transit-gateway-peerings"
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
  Creates a transit gateway route table attachment.
  """
  @spec create_transit_gateway_route_table_attachment(
          map(),
          create_transit_gateway_route_table_attachment_request(),
          list()
        ) ::
          {:ok, create_transit_gateway_route_table_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_transit_gateway_route_table_attachment_errors()}
  def create_transit_gateway_route_table_attachment(%Client{} = client, input, options \\ []) do
    url_path = "/transit-gateway-route-table-attachments"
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
  Creates a VPC attachment on an edge location of a core network.
  """
  @spec create_vpc_attachment(map(), create_vpc_attachment_request(), list()) ::
          {:ok, create_vpc_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_vpc_attachment_errors()}
  def create_vpc_attachment(%Client{} = client, input, options \\ []) do
    url_path = "/vpc-attachments"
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
  Deletes an attachment.

  Supports all attachment types.
  """
  @spec delete_attachment(map(), String.t() | atom(), delete_attachment_request(), list()) ::
          {:ok, delete_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_attachment_errors()}
  def delete_attachment(%Client{} = client, attachment_id, input, options \\ []) do
    url_path = "/attachments/#{AWS.Util.encode_uri(attachment_id)}"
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
  Deletes a Connect peer.
  """
  @spec delete_connect_peer(map(), String.t() | atom(), delete_connect_peer_request(), list()) ::
          {:ok, delete_connect_peer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_connect_peer_errors()}
  def delete_connect_peer(%Client{} = client, connect_peer_id, input, options \\ []) do
    url_path = "/connect-peers/#{AWS.Util.encode_uri(connect_peer_id)}"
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
  Deletes the specified connection in your global network.
  """
  @spec delete_connection(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_connection_request(),
          list()
        ) ::
          {:ok, delete_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_connection_errors()}
  def delete_connection(
        %Client{} = client,
        connection_id,
        global_network_id,
        input,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/connections/#{AWS.Util.encode_uri(connection_id)}"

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
  Deletes a context store.

  The context store must be in the `AVAILABLE` state. You must disassociate all
  transit gateways from the context store before you can delete it.
  """
  @spec delete_context_store(map(), String.t() | atom(), delete_context_store_request(), list()) ::
          {:ok, delete_context_store_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_context_store_errors()}
  def delete_context_store(%Client{} = client, context_store_id, input, options \\ []) do
    url_path = "/context-stores/#{AWS.Util.encode_uri(context_store_id)}"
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
  Deletes a core network along with all core network policies.

  This can only be done if there are no attachments on a core network.
  """
  @spec delete_core_network(map(), String.t() | atom(), delete_core_network_request(), list()) ::
          {:ok, delete_core_network_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_core_network_errors()}
  def delete_core_network(%Client{} = client, core_network_id, input, options \\ []) do
    url_path = "/core-networks/#{AWS.Util.encode_uri(core_network_id)}"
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
  Deletes a policy version from a core network.

  You can't delete the current LIVE policy.
  """
  @spec delete_core_network_policy_version(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_core_network_policy_version_request(),
          list()
        ) ::
          {:ok, delete_core_network_policy_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_core_network_policy_version_errors()}
  def delete_core_network_policy_version(
        %Client{} = client,
        core_network_id,
        policy_version_id,
        input,
        options \\ []
      ) do
    url_path =
      "/core-networks/#{AWS.Util.encode_uri(core_network_id)}/core-network-policy-versions/#{AWS.Util.encode_uri(policy_version_id)}"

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
  Deletes an association between a core network and a prefix list.
  """
  @spec delete_core_network_prefix_list_association(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_core_network_prefix_list_association_request(),
          list()
        ) ::
          {:ok, delete_core_network_prefix_list_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_core_network_prefix_list_association_errors()}
  def delete_core_network_prefix_list_association(
        %Client{} = client,
        core_network_id,
        prefix_list_arn,
        input,
        options \\ []
      ) do
    url_path =
      "/prefix-list/#{AWS.Util.encode_uri(prefix_list_arn)}/core-network/#{AWS.Util.encode_uri(core_network_id)}"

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
  Deletes an existing device.

  You must first disassociate the device from any links and
  customer gateways.
  """
  @spec delete_device(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_device_request(),
          list()
        ) ::
          {:ok, delete_device_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_device_errors()}
  def delete_device(%Client{} = client, device_id, global_network_id, input, options \\ []) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/devices/#{AWS.Util.encode_uri(device_id)}"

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
  Deletes an existing global network.

  You must first delete all global network objects
  (devices, links, and sites), deregister all transit gateways, and delete any
  core networks.
  """
  @spec delete_global_network(map(), String.t() | atom(), delete_global_network_request(), list()) ::
          {:ok, delete_global_network_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_global_network_errors()}
  def delete_global_network(%Client{} = client, global_network_id, input, options \\ []) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}"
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
  Deletes an existing link.

  You must first disassociate the link from any devices and
  customer gateways.
  """
  @spec delete_link(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_link_request(),
          list()
        ) ::
          {:ok, delete_link_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_link_errors()}
  def delete_link(%Client{} = client, global_network_id, link_id, input, options \\ []) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/links/#{AWS.Util.encode_uri(link_id)}"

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
  Deletes a network scope.

  You can delete a network scope that is in the `AVAILABLE`, `UPDATING`, or
  `FAILED` state. The response returns the network scope in the `DELETING` state.
  `GetNetworkScope` and `ListNetworkScopes` return the network scope while it's
  being deleted and for 2 hours after it's deleted. This operation is idempotent:
  if the network scope is already `DELETING`, or it became `DELETED` less than 2
  hours ago, the operation returns it unchanged. After that, the operation returns
  `ResourceNotFoundException`.
  """
  @spec delete_network_scope(map(), String.t() | atom(), delete_network_scope_request(), list()) ::
          {:ok, delete_network_scope_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_network_scope_errors()}
  def delete_network_scope(%Client{} = client, network_scope_id, input, options \\ []) do
    url_path = "/network-scopes/#{AWS.Util.encode_uri(network_scope_id)}"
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
  Deletes an existing peering connection.
  """
  @spec delete_peering(map(), String.t() | atom(), delete_peering_request(), list()) ::
          {:ok, delete_peering_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_peering_errors()}
  def delete_peering(%Client{} = client, peering_id, input, options \\ []) do
    url_path = "/peerings/#{AWS.Util.encode_uri(peering_id)}"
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
  Deletes a resource policy for the specified resource.

  This revokes the access of the principals specified in the resource policy.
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
    url_path = "/resource-policy/#{AWS.Util.encode_uri(resource_arn)}"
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
  Deletes an existing site.

  The site cannot be associated with any device or link.
  """
  @spec delete_site(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_site_request(),
          list()
        ) ::
          {:ok, delete_site_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_site_errors()}
  def delete_site(%Client{} = client, global_network_id, site_id, input, options \\ []) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/sites/#{AWS.Util.encode_uri(site_id)}"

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
  Deletes an SSE connect.

  You must delete all attachments of the SSE connect before you delete it.
  Deleting an SSE connect doesn't cancel your subscription with the SSE provider.
  """
  @spec delete_sse_connect(map(), String.t() | atom(), delete_sse_connect_request(), list()) ::
          {:ok, delete_sse_connect_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_sse_connect_errors()}
  def delete_sse_connect(%Client{} = client, sse_connect_id, input, options \\ []) do
    url_path = "/sse-connects/#{AWS.Util.encode_uri(sse_connect_id)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"DryRun", "dryRun"}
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
  Deletes an SSE connect transit gateway attachment.

  Before you delete the attachment, update the transit gateway route tables that
  direct traffic to it.
  """
  @spec delete_sse_connect_transit_gateway_attachment(
          map(),
          String.t() | atom(),
          delete_sse_connect_transit_gateway_attachment_request(),
          list()
        ) ::
          {:ok, delete_sse_connect_transit_gateway_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_sse_connect_transit_gateway_attachment_errors()}
  def delete_sse_connect_transit_gateway_attachment(
        %Client{} = client,
        sse_connect_transit_gateway_attachment_id,
        input,
        options \\ []
      ) do
    url_path =
      "/sse-connect-tgw-attachments/#{AWS.Util.encode_uri(sse_connect_transit_gateway_attachment_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"DryRun", "dryRun"}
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
  Deregisters a transit gateway from your global network.

  This action does not delete
  your transit gateway, or modify any of its attachments. This action removes any
  customer gateway associations.
  """
  @spec deregister_transit_gateway(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          deregister_transit_gateway_request(),
          list()
        ) ::
          {:ok, deregister_transit_gateway_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, deregister_transit_gateway_errors()}
  def deregister_transit_gateway(
        %Client{} = client,
        global_network_id,
        transit_gateway_arn,
        input,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/transit-gateway-registrations/#{AWS.Util.encode_uri(transit_gateway_arn)}"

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
  Describes one or more global networks.

  By default, all global networks are
  described. To describe the objects in your global network, you must use the
  appropriate
  `Get*` action. For example, to list the transit gateways in your global
  network, use `GetTransitGatewayRegistrations`.
  """
  @spec describe_global_networks(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, describe_global_networks_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_global_networks_errors()}
  def describe_global_networks(
        %Client{} = client,
        global_network_ids \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/global-networks"
    headers = []
    query_params = []

    query_params =
      if !is_nil(global_network_ids) do
        [{"globalNetworkIds", global_network_ids} | query_params]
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
  Disassociates a core network Connect peer from a device and a link.
  """
  @spec disassociate_connect_peer(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          disassociate_connect_peer_request(),
          list()
        ) ::
          {:ok, disassociate_connect_peer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_connect_peer_errors()}
  def disassociate_connect_peer(
        %Client{} = client,
        connect_peer_id,
        global_network_id,
        input,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/connect-peer-associations/#{AWS.Util.encode_uri(connect_peer_id)}"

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
  Disassociates a transit gateway from a context store.

  The association must be in the `ASSOCIATED` or `FAILED` state. The association
  stays in the `DISASSOCIATING` state until the disassociation completes.
  """
  @spec disassociate_context_store(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          disassociate_context_store_request(),
          list()
        ) ::
          {:ok, disassociate_context_store_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_context_store_errors()}
  def disassociate_context_store(
        %Client{} = client,
        context_store_id,
        transit_gateway_arn,
        input,
        options \\ []
      ) do
    url_path =
      "/context-stores/#{AWS.Util.encode_uri(context_store_id)}/associations/#{AWS.Util.encode_uri(transit_gateway_arn)}"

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
  Disassociates a customer gateway from a device and a link.
  """
  @spec disassociate_customer_gateway(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          disassociate_customer_gateway_request(),
          list()
        ) ::
          {:ok, disassociate_customer_gateway_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_customer_gateway_errors()}
  def disassociate_customer_gateway(
        %Client{} = client,
        customer_gateway_arn,
        global_network_id,
        input,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/customer-gateway-associations/#{AWS.Util.encode_uri(customer_gateway_arn)}"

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
  Disassociates an existing device from a link.

  You must first disassociate any customer
  gateways that are associated with the link.
  """
  @spec disassociate_link(map(), String.t() | atom(), disassociate_link_request(), list()) ::
          {:ok, disassociate_link_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_link_errors()}
  def disassociate_link(%Client{} = client, global_network_id, input, options \\ []) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/link-associations"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"DeviceId", "deviceId"},
        {"LinkId", "linkId"}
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
  Disassociates a principal from a network scope.

  The network scope must be in the `AVAILABLE` state. This operation is
  idempotent: if the principal is already `DISASSOCIATING`, the operation returns
  it unchanged. When the removal is complete, the principal is deleted, and later
  requests return `ResourceNotFoundException`. The principal is returned in a
  transitional state. To track it, call `ListNetworkScopePrincipals`. An
  association becomes `ASSOCIATED` or `FAILED`. A disassociated principal is
  removed and is no longer returned.
  """
  @spec disassociate_network_scope_principal(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          disassociate_network_scope_principal_request(),
          list()
        ) ::
          {:ok, disassociate_network_scope_principal_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_network_scope_principal_errors()}
  def disassociate_network_scope_principal(
        %Client{} = client,
        network_scope_id,
        principal,
        input,
        options \\ []
      ) do
    url_path =
      "/network-scopes/#{AWS.Util.encode_uri(network_scope_id)}/principals/#{AWS.Util.encode_uri(principal)}"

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
  Disassociates a transit gateway Connect peer from a device and link.
  """
  @spec disassociate_transit_gateway_connect_peer(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          disassociate_transit_gateway_connect_peer_request(),
          list()
        ) ::
          {:ok, disassociate_transit_gateway_connect_peer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_transit_gateway_connect_peer_errors()}
  def disassociate_transit_gateway_connect_peer(
        %Client{} = client,
        global_network_id,
        transit_gateway_connect_peer_arn,
        input,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/transit-gateway-connect-peer-associations/#{AWS.Util.encode_uri(transit_gateway_connect_peer_arn)}"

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
  Executes a change set on your core network.

  Deploys changes globally based on the policy submitted..
  """
  @spec execute_core_network_change_set(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          execute_core_network_change_set_request(),
          list()
        ) ::
          {:ok, execute_core_network_change_set_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, execute_core_network_change_set_errors()}
  def execute_core_network_change_set(
        %Client{} = client,
        core_network_id,
        policy_version_id,
        input,
        options \\ []
      ) do
    url_path =
      "/core-networks/#{AWS.Util.encode_uri(core_network_id)}/core-network-change-sets/#{AWS.Util.encode_uri(policy_version_id)}/execute"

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
  Returns information about a core network Connect attachment.
  """
  @spec get_connect_attachment(map(), String.t() | atom(), list()) ::
          {:ok, get_connect_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_connect_attachment_errors()}
  def get_connect_attachment(%Client{} = client, attachment_id, options \\ []) do
    url_path = "/connect-attachments/#{AWS.Util.encode_uri(attachment_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about a core network Connect peer.
  """
  @spec get_connect_peer(map(), String.t() | atom(), list()) ::
          {:ok, get_connect_peer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_connect_peer_errors()}
  def get_connect_peer(%Client{} = client, connect_peer_id, options \\ []) do
    url_path = "/connect-peers/#{AWS.Util.encode_uri(connect_peer_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about a core network Connect peer associations.
  """
  @spec get_connect_peer_associations(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_connect_peer_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_connect_peer_associations_errors()}
  def get_connect_peer_associations(
        %Client{} = client,
        global_network_id,
        connect_peer_ids \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/connect-peer-associations"

    headers = []
    query_params = []

    query_params =
      if !is_nil(connect_peer_ids) do
        [{"connectPeerIds", connect_peer_ids} | query_params]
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
  Gets information about one or more of your connections in a global network.
  """
  @spec get_connections(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_connections_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_connections_errors()}
  def get_connections(
        %Client{} = client,
        global_network_id,
        connection_ids \\ nil,
        device_id \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/connections"
    headers = []
    query_params = []

    query_params =
      if !is_nil(connection_ids) do
        [{"connectionIds", connection_ids} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(device_id) do
        [{"deviceId", device_id} | query_params]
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
  Returns information about a context store.
  """
  @spec get_context_store(map(), String.t() | atom(), list()) ::
          {:ok, get_context_store_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_context_store_errors()}
  def get_context_store(%Client{} = client, context_store_id, options \\ []) do
    url_path = "/context-stores/#{AWS.Util.encode_uri(context_store_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about the association between a context store and a transit
  gateway.
  """
  @spec get_context_store_association(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_context_store_association_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_context_store_association_errors()}
  def get_context_store_association(
        %Client{} = client,
        context_store_id,
        transit_gateway_arn,
        options \\ []
      ) do
    url_path =
      "/context-stores/#{AWS.Util.encode_uri(context_store_id)}/associations/#{AWS.Util.encode_uri(transit_gateway_arn)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the current version of the context entries of a context store.

  The context store must be in the `AVAILABLE` state.
  """
  @spec get_context_version(map(), String.t() | atom(), list()) ::
          {:ok, get_context_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_context_version_errors()}
  def get_context_version(%Client{} = client, context_store_id, options \\ []) do
    url_path = "/context-stores/#{AWS.Util.encode_uri(context_store_id)}/context-version"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about the LIVE policy for a core network.
  """
  @spec get_core_network(map(), String.t() | atom(), list()) ::
          {:ok, get_core_network_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_core_network_errors()}
  def get_core_network(%Client{} = client, core_network_id, options \\ []) do
    url_path = "/core-networks/#{AWS.Util.encode_uri(core_network_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about a core network change event.
  """
  @spec get_core_network_change_events(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_core_network_change_events_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_core_network_change_events_errors()}
  def get_core_network_change_events(
        %Client{} = client,
        core_network_id,
        policy_version_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/core-networks/#{AWS.Util.encode_uri(core_network_id)}/core-network-change-events/#{AWS.Util.encode_uri(policy_version_id)}"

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
  Returns a change set between the LIVE core network policy and a submitted
  policy.
  """
  @spec get_core_network_change_set(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_core_network_change_set_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_core_network_change_set_errors()}
  def get_core_network_change_set(
        %Client{} = client,
        core_network_id,
        policy_version_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/core-networks/#{AWS.Util.encode_uri(core_network_id)}/core-network-change-sets/#{AWS.Util.encode_uri(policy_version_id)}"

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
  Returns details about a core network policy.

  You can get details about your current live policy or any previous policy
  version.
  """
  @spec get_core_network_policy(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_core_network_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_core_network_policy_errors()}
  def get_core_network_policy(
        %Client{} = client,
        core_network_id,
        alias \\ nil,
        policy_version_id \\ nil,
        options \\ []
      ) do
    url_path = "/core-networks/#{AWS.Util.encode_uri(core_network_id)}/core-network-policy"
    headers = []
    query_params = []

    query_params =
      if !is_nil(alias) do
        [{"alias", alias} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(policy_version_id) do
        [{"policyVersionId", policy_version_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the association information for customer gateways that are associated with
  devices and links in your global network.
  """
  @spec get_customer_gateway_associations(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_customer_gateway_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_customer_gateway_associations_errors()}
  def get_customer_gateway_associations(
        %Client{} = client,
        global_network_id,
        customer_gateway_arns \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/customer-gateway-associations"

    headers = []
    query_params = []

    query_params =
      if !is_nil(customer_gateway_arns) do
        [{"customerGatewayArns", customer_gateway_arns} | query_params]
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
  Gets information about one or more of your devices in a global network.
  """
  @spec get_devices(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_devices_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_devices_errors()}
  def get_devices(
        %Client{} = client,
        global_network_id,
        device_ids \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        site_id \\ nil,
        options \\ []
      ) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/devices"
    headers = []
    query_params = []

    query_params =
      if !is_nil(device_ids) do
        [{"deviceIds", device_ids} | query_params]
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
      if !is_nil(site_id) do
        [{"siteId", site_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about a specific Amazon Web Services Direct Connect gateway
  attachment.
  """
  @spec get_direct_connect_gateway_attachment(map(), String.t() | atom(), list()) ::
          {:ok, get_direct_connect_gateway_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_direct_connect_gateway_attachment_errors()}
  def get_direct_connect_gateway_attachment(%Client{} = client, attachment_id, options \\ []) do
    url_path = "/direct-connect-gateway-attachments/#{AWS.Util.encode_uri(attachment_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the link associations for a device or a link.

  Either the device ID or the link ID
  must be specified.
  """
  @spec get_link_associations(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_link_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_link_associations_errors()}
  def get_link_associations(
        %Client{} = client,
        global_network_id,
        device_id \\ nil,
        link_id \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/link-associations"
    headers = []
    query_params = []

    query_params =
      if !is_nil(device_id) do
        [{"deviceId", device_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(link_id) do
        [{"linkId", link_id} | query_params]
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
  Gets information about one or more links in a specified global network.

  If you specify the site ID, you cannot specify the type or provider in the same
  request. You can specify the type and provider in the same request.
  """
  @spec get_links(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_links_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_links_errors()}
  def get_links(
        %Client{} = client,
        global_network_id,
        link_ids \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        provider \\ nil,
        site_id \\ nil,
        type \\ nil,
        options \\ []
      ) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/links"
    headers = []
    query_params = []

    query_params =
      if !is_nil(link_ids) do
        [{"linkIds", link_ids} | query_params]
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
      if !is_nil(provider) do
        [{"provider", provider} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(site_id) do
        [{"siteId", site_id} | query_params]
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
  Gets the count of network resources, by resource type, for the specified global
  network.
  """
  @spec get_network_resource_counts(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_network_resource_counts_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_network_resource_counts_errors()}
  def get_network_resource_counts(
        %Client{} = client,
        global_network_id,
        max_results \\ nil,
        next_token \\ nil,
        resource_type \\ nil,
        options \\ []
      ) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/network-resource-count"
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
      if !is_nil(resource_type) do
        [{"resourceType", resource_type} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the network resource relationships for the specified global network.
  """
  @spec get_network_resource_relationships(
          map(),
          String.t() | atom(),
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
          {:ok, get_network_resource_relationships_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_network_resource_relationships_errors()}
  def get_network_resource_relationships(
        %Client{} = client,
        global_network_id,
        account_id \\ nil,
        aws_region \\ nil,
        core_network_id \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        registered_gateway_arn \\ nil,
        resource_arn \\ nil,
        resource_type \\ nil,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/network-resource-relationships"

    headers = []
    query_params = []

    query_params =
      if !is_nil(account_id) do
        [{"accountId", account_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(aws_region) do
        [{"awsRegion", aws_region} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(core_network_id) do
        [{"coreNetworkId", core_network_id} | query_params]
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
      if !is_nil(registered_gateway_arn) do
        [{"registeredGatewayArn", registered_gateway_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(resource_arn) do
        [{"resourceArn", resource_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(resource_type) do
        [{"resourceType", resource_type} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Describes the network resources for the specified global network.

  The results include information from the corresponding Describe call for the
  resource, minus any sensitive information such as pre-shared keys.
  """
  @spec get_network_resources(
          map(),
          String.t() | atom(),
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
          {:ok, get_network_resources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_network_resources_errors()}
  def get_network_resources(
        %Client{} = client,
        global_network_id,
        account_id \\ nil,
        aws_region \\ nil,
        core_network_id \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        registered_gateway_arn \\ nil,
        resource_arn \\ nil,
        resource_type \\ nil,
        options \\ []
      ) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/network-resources"
    headers = []
    query_params = []

    query_params =
      if !is_nil(account_id) do
        [{"accountId", account_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(aws_region) do
        [{"awsRegion", aws_region} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(core_network_id) do
        [{"coreNetworkId", core_network_id} | query_params]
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
      if !is_nil(registered_gateway_arn) do
        [{"registeredGatewayArn", registered_gateway_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(resource_arn) do
        [{"resourceArn", resource_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(resource_type) do
        [{"resourceType", resource_type} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the network routes of the specified global network.
  """
  @spec get_network_routes(map(), String.t() | atom(), get_network_routes_request(), list()) ::
          {:ok, get_network_routes_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_network_routes_errors()}
  def get_network_routes(%Client{} = client, global_network_id, input, options \\ []) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/network-routes"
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
  Returns information about a network scope.
  """
  @spec get_network_scope(map(), String.t() | atom(), list()) ::
          {:ok, get_network_scope_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_network_scope_errors()}
  def get_network_scope(%Client{} = client, network_scope_id, options \\ []) do
    url_path = "/network-scopes/#{AWS.Util.encode_uri(network_scope_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the network telemetry of the specified global network.
  """
  @spec get_network_telemetry(
          map(),
          String.t() | atom(),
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
          {:ok, get_network_telemetry_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_network_telemetry_errors()}
  def get_network_telemetry(
        %Client{} = client,
        global_network_id,
        account_id \\ nil,
        aws_region \\ nil,
        core_network_id \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        registered_gateway_arn \\ nil,
        resource_arn \\ nil,
        resource_type \\ nil,
        options \\ []
      ) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/network-telemetry"
    headers = []
    query_params = []

    query_params =
      if !is_nil(account_id) do
        [{"accountId", account_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(aws_region) do
        [{"awsRegion", aws_region} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(core_network_id) do
        [{"coreNetworkId", core_network_id} | query_params]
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
      if !is_nil(registered_gateway_arn) do
        [{"registeredGatewayArn", registered_gateway_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(resource_arn) do
        [{"resourceArn", resource_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(resource_type) do
        [{"resourceType", resource_type} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about a resource policy.
  """
  @spec get_resource_policy(map(), String.t() | atom(), list()) ::
          {:ok, get_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_resource_policy_errors()}
  def get_resource_policy(%Client{} = client, resource_arn, options \\ []) do
    url_path = "/resource-policy/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about the specified route analysis.
  """
  @spec get_route_analysis(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_route_analysis_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_route_analysis_errors()}
  def get_route_analysis(%Client{} = client, global_network_id, route_analysis_id, options \\ []) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/route-analyses/#{AWS.Util.encode_uri(route_analysis_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about a site-to-site VPN attachment.
  """
  @spec get_site_to_site_vpn_attachment(map(), String.t() | atom(), list()) ::
          {:ok, get_site_to_site_vpn_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_site_to_site_vpn_attachment_errors()}
  def get_site_to_site_vpn_attachment(%Client{} = client, attachment_id, options \\ []) do
    url_path = "/site-to-site-vpn-attachments/#{AWS.Util.encode_uri(attachment_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about one or more of your sites in a global network.
  """
  @spec get_sites(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_sites_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_sites_errors()}
  def get_sites(
        %Client{} = client,
        global_network_id,
        max_results \\ nil,
        next_token \\ nil,
        site_ids \\ nil,
        options \\ []
      ) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/sites"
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
      if !is_nil(site_ids) do
        [{"siteIds", site_ids} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about an SSE connect, including its state, link status,
  Regions, and peer health.
  """
  @spec get_sse_connect(map(), String.t() | atom(), list()) ::
          {:ok, get_sse_connect_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_sse_connect_errors()}
  def get_sse_connect(%Client{} = client, sse_connect_id, options \\ []) do
    url_path = "/sse-connects/#{AWS.Util.encode_uri(sse_connect_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about an attachment between an SSE connect and a Cloud WAN
  core network.
  """
  @spec get_sse_connect_attachment(map(), String.t() | atom(), list()) ::
          {:ok, get_sse_connect_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_sse_connect_attachment_errors()}
  def get_sse_connect_attachment(%Client{} = client, attachment_id, options \\ []) do
    url_path = "/sse-connect-attachments/#{AWS.Util.encode_uri(attachment_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the routes of an SSE connect in a Region.

  You can filter the routes by destination CIDR block or by route destination.
  Results are paginated. Use the `NextToken` parameter to retrieve additional
  results.
  """
  @spec get_sse_connect_routes(
          map(),
          String.t() | atom(),
          get_sse_connect_routes_request(),
          list()
        ) ::
          {:ok, get_sse_connect_routes_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_sse_connect_routes_errors()}
  def get_sse_connect_routes(%Client{} = client, sse_connect_id, input, options \\ []) do
    url_path = "/sse-connects/#{AWS.Util.encode_uri(sse_connect_id)}/routes"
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
  Returns information about an SSE connect transit gateway attachment, including
  the ID of the underlying transit gateway attachment.
  """
  @spec get_sse_connect_transit_gateway_attachment(map(), String.t() | atom(), list()) ::
          {:ok, get_sse_connect_transit_gateway_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_sse_connect_transit_gateway_attachment_errors()}
  def get_sse_connect_transit_gateway_attachment(
        %Client{} = client,
        sse_connect_transit_gateway_attachment_id,
        options \\ []
      ) do
    url_path =
      "/sse-connect-tgw-attachments/#{AWS.Util.encode_uri(sse_connect_transit_gateway_attachment_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about one or more of your transit gateway Connect peer
  associations in a global network.
  """
  @spec get_transit_gateway_connect_peer_associations(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_transit_gateway_connect_peer_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_transit_gateway_connect_peer_associations_errors()}
  def get_transit_gateway_connect_peer_associations(
        %Client{} = client,
        global_network_id,
        max_results \\ nil,
        next_token \\ nil,
        transit_gateway_connect_peer_arns \\ nil,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/transit-gateway-connect-peer-associations"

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
      if !is_nil(transit_gateway_connect_peer_arns) do
        [{"transitGatewayConnectPeerArns", transit_gateway_connect_peer_arns} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about a transit gateway peer.
  """
  @spec get_transit_gateway_peering(map(), String.t() | atom(), list()) ::
          {:ok, get_transit_gateway_peering_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_transit_gateway_peering_errors()}
  def get_transit_gateway_peering(%Client{} = client, peering_id, options \\ []) do
    url_path = "/transit-gateway-peerings/#{AWS.Util.encode_uri(peering_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about the transit gateway registrations in a specified
  global network.
  """
  @spec get_transit_gateway_registrations(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_transit_gateway_registrations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_transit_gateway_registrations_errors()}
  def get_transit_gateway_registrations(
        %Client{} = client,
        global_network_id,
        max_results \\ nil,
        next_token \\ nil,
        transit_gateway_arns \\ nil,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/transit-gateway-registrations"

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
      if !is_nil(transit_gateway_arns) do
        [{"transitGatewayArns", transit_gateway_arns} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about a transit gateway route table attachment.
  """
  @spec get_transit_gateway_route_table_attachment(map(), String.t() | atom(), list()) ::
          {:ok, get_transit_gateway_route_table_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_transit_gateway_route_table_attachment_errors()}
  def get_transit_gateway_route_table_attachment(%Client{} = client, attachment_id, options \\ []) do
    url_path = "/transit-gateway-route-table-attachments/#{AWS.Util.encode_uri(attachment_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about a VPC attachment.
  """
  @spec get_vpc_attachment(map(), String.t() | atom(), list()) ::
          {:ok, get_vpc_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_vpc_attachment_errors()}
  def get_vpc_attachment(%Client{} = client, attachment_id, options \\ []) do
    url_path = "/vpc-attachments/#{AWS.Util.encode_uri(attachment_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the NAT configurations of core network attachments.

  You must specify either a core network ID or an attachment ID. Only the core
  network owner can list NAT configurations.
  """
  @spec list_attachment_nat_configurations(
          map(),
          list_attachment_nat_configurations_request(),
          list()
        ) ::
          {:ok, list_attachment_nat_configurations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_attachment_nat_configurations_errors()}
  def list_attachment_nat_configurations(%Client{} = client, input, options \\ []) do
    url_path = "/nat-configurations"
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
  Lists the routing policy associations for attachments in a core network.
  """
  @spec list_attachment_routing_policy_associations(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_attachment_routing_policy_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_attachment_routing_policy_associations_errors()}
  def list_attachment_routing_policy_associations(
        %Client{} = client,
        core_network_id,
        attachment_id \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/routing-policy-label/core-network/#{AWS.Util.encode_uri(core_network_id)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(attachment_id) do
        [{"attachmentId", attachment_id} | query_params]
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
  Returns a list of core network attachments.
  """
  @spec list_attachments(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_attachments_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_attachments_errors()}
  def list_attachments(
        %Client{} = client,
        attachment_type \\ nil,
        core_network_id \\ nil,
        edge_location \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        state \\ nil,
        options \\ []
      ) do
    url_path = "/attachments"
    headers = []
    query_params = []

    query_params =
      if !is_nil(attachment_type) do
        [{"attachmentType", attachment_type} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(core_network_id) do
        [{"coreNetworkId", core_network_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(edge_location) do
        [{"edgeLocation", edge_location} | query_params]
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
      if !is_nil(state) do
        [{"state", state} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a list of core network Connect peers.
  """
  @spec list_connect_peers(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_connect_peers_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_connect_peers_errors()}
  def list_connect_peers(
        %Client{} = client,
        connect_attachment_id \\ nil,
        core_network_id \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/connect-peers"
    headers = []
    query_params = []

    query_params =
      if !is_nil(connect_attachment_id) do
        [{"connectAttachmentId", connect_attachment_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(core_network_id) do
        [{"coreNetworkId", core_network_id} | query_params]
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
  Returns the context entries that were added to or removed from a context store
  after the specified version.

  The context store must be in the `AVAILABLE` state.
  """
  @spec list_context_changes(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_context_changes_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_context_changes_errors()}
  def list_context_changes(
        %Client{} = client,
        context_store_id,
        from_version_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/context-stores/#{AWS.Util.encode_uri(context_store_id)}/context-changes"
    headers = []
    query_params = []

    query_params =
      if !is_nil(from_version_id) do
        [{"fromVersionId", from_version_id} | query_params]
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
  Returns the transit gateway associations of a context store.
  """
  @spec list_context_store_associations(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_context_store_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_context_store_associations_errors()}
  def list_context_store_associations(
        %Client{} = client,
        context_store_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/context-stores/#{AWS.Util.encode_uri(context_store_id)}/associations"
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
  Returns the context stores in your account.

  You can optionally return only the context stores in a specific global network.
  """
  @spec list_context_stores(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_context_stores_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_context_stores_errors()}
  def list_context_stores(
        %Client{} = client,
        global_network_id \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/context-stores"
    headers = []
    query_params = []

    query_params =
      if !is_nil(global_network_id) do
        [{"globalNetworkId", global_network_id} | query_params]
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
  Returns the context entries of a context store, and the version of the context
  entries.

  To get the context entries that were added or removed after this version,
  specify the returned `VersionId` in a `ListContextChanges` request. The context
  store must be in the `AVAILABLE` state.
  """
  @spec list_contexts(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_contexts_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_contexts_errors()}
  def list_contexts(
        %Client{} = client,
        context_store_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/context-stores/#{AWS.Util.encode_uri(context_store_id)}/contexts"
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
  Returns the routes that a core network policy version produces in a segment or
  network function group at an edge location.

  Each route shows how it changes compared to the current routes of the core
  network.

  Before you call this operation, use `StartCoreNetworkPolicyDryRun` to start a
  dry run of the policy version, and wait for the dry run to reach the `AVAILABLE`
  state.
  """
  @spec list_core_network_dry_run_routes(
          map(),
          String.t() | atom(),
          list_core_network_dry_run_routes_request(),
          list()
        ) ::
          {:ok, list_core_network_dry_run_routes_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_core_network_dry_run_routes_errors()}
  def list_core_network_dry_run_routes(%Client{} = client, core_network_id, input, options \\ []) do
    url_path =
      "/core-networks/#{AWS.Util.encode_uri(core_network_id)}/core-network-dry-run-routes"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"MaxResults", "maxResults"},
        {"NextToken", "nextToken"}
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
  Returns a list of core network policy versions.
  """
  @spec list_core_network_policy_versions(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_core_network_policy_versions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_core_network_policy_versions_errors()}
  def list_core_network_policy_versions(
        %Client{} = client,
        core_network_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path =
      "/core-networks/#{AWS.Util.encode_uri(core_network_id)}/core-network-policy-versions"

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
  Lists the prefix list associations for a core network.
  """
  @spec list_core_network_prefix_list_associations(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_core_network_prefix_list_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_core_network_prefix_list_associations_errors()}
  def list_core_network_prefix_list_associations(
        %Client{} = client,
        core_network_id,
        max_results \\ nil,
        next_token \\ nil,
        prefix_list_arn \\ nil,
        options \\ []
      ) do
    url_path = "/prefix-list/core-network/#{AWS.Util.encode_uri(core_network_id)}"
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
      if !is_nil(prefix_list_arn) do
        [{"prefixListArn", prefix_list_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists routing information for a core network, including routes and their
  attributes.
  """
  @spec list_core_network_routing_information(
          map(),
          String.t() | atom(),
          list_core_network_routing_information_request(),
          list()
        ) ::
          {:ok, list_core_network_routing_information_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_core_network_routing_information_errors()}
  def list_core_network_routing_information(
        %Client{} = client,
        core_network_id,
        input,
        options \\ []
      ) do
    url_path =
      "/core-networks/#{AWS.Util.encode_uri(core_network_id)}/core-network-routing-information"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"MaxResults", "maxResults"},
        {"NextToken", "nextToken"}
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
  Returns a list of owned and shared core networks.
  """
  @spec list_core_networks(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_core_networks_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_core_networks_errors()}
  def list_core_networks(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/core-networks"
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
  Lists the principals associated with a network scope.

  Results are paginated. To get the next page of results, use `NextToken`.
  """
  @spec list_network_scope_principals(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_network_scope_principals_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_network_scope_principals_errors()}
  def list_network_scope_principals(
        %Client{} = client,
        network_scope_id,
        max_results \\ nil,
        next_token \\ nil,
        principals \\ nil,
        options \\ []
      ) do
    url_path = "/network-scopes/#{AWS.Util.encode_uri(network_scope_id)}/principals"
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
      if !is_nil(principals) do
        [{"principals", principals} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the network scopes owned by your AWS account in the current Region.

  Results are paginated. To get the next page of results, use `NextToken`.
  """
  @spec list_network_scopes(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_network_scopes_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_network_scopes_errors()}
  def list_network_scopes(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/network-scopes"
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
  Gets the status of the Service Linked Role (SLR) deployment for the accounts in
  a given Amazon Web Services Organization.
  """
  @spec list_organization_service_access_status(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_organization_service_access_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def list_organization_service_access_status(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/organizations/service-access"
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
  Lists the peerings for a core network.
  """
  @spec list_peerings(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_peerings_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_peerings_errors()}
  def list_peerings(
        %Client{} = client,
        core_network_id \\ nil,
        edge_location \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        peering_type \\ nil,
        state \\ nil,
        options \\ []
      ) do
    url_path = "/peerings"
    headers = []
    query_params = []

    query_params =
      if !is_nil(core_network_id) do
        [{"coreNetworkId", core_network_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(edge_location) do
        [{"edgeLocation", edge_location} | query_params]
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
      if !is_nil(peering_type) do
        [{"peeringType", peering_type} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(state) do
        [{"state", state} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the SSE connect transit gateway attachments in your account.

  You can return only the attachments of a specific SSE connect. Results are
  paginated. Use the `NextToken` parameter to retrieve additional results.
  """
  @spec list_sse_connect_transit_gateway_attachments(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_sse_connect_transit_gateway_attachments_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_sse_connect_transit_gateway_attachments_errors()}
  def list_sse_connect_transit_gateway_attachments(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        sse_connect_id \\ nil,
        options \\ []
      ) do
    url_path = "/sse-connect-tgw-attachments"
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
      if !is_nil(sse_connect_id) do
        [{"sseConnectId", sse_connect_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the SSE connects in your account.

  Results are paginated. Use the `NextToken` parameter to retrieve additional
  results.
  """
  @spec list_sse_connects(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_sse_connects_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_sse_connects_errors()}
  def list_sse_connects(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/sse-connects"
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
  Lists the Regions where an SSE provider is available.

  You can specify these Regions when you create or update an SSE connect. Results
  are paginated. Use the `NextToken` parameter to retrieve additional results.
  """
  @spec list_sse_regions(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_sse_regions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_sse_regions_errors()}
  def list_sse_regions(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        sse_vendor,
        options \\ []
      ) do
    url_path = "/sse-regions"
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
      if !is_nil(sse_vendor) do
        [{"sseVendor", sse_vendor} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the tags for a specified resource.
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
  Applies a routing policy label to an attachment for traffic routing decisions.
  """
  @spec put_attachment_routing_policy_label(
          map(),
          put_attachment_routing_policy_label_request(),
          list()
        ) ::
          {:ok, put_attachment_routing_policy_label_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_attachment_routing_policy_label_errors()}
  def put_attachment_routing_policy_label(%Client{} = client, input, options \\ []) do
    url_path = "/routing-policy-label"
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
  Creates a new, immutable version of a core network policy.

  A subsequent change set is created showing the differences between the LIVE
  policy and the submitted policy.
  """
  @spec put_core_network_policy(
          map(),
          String.t() | atom(),
          put_core_network_policy_request(),
          list()
        ) ::
          {:ok, put_core_network_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_core_network_policy_errors()}
  def put_core_network_policy(%Client{} = client, core_network_id, input, options \\ []) do
    url_path = "/core-networks/#{AWS.Util.encode_uri(core_network_id)}/core-network-policy"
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
  Creates or updates a resource policy.
  """
  @spec put_resource_policy(map(), String.t() | atom(), put_resource_policy_request(), list()) ::
          {:ok, put_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_resource_policy_errors()}
  def put_resource_policy(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/resource-policy/#{AWS.Util.encode_uri(resource_arn)}"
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
  Registers a transit gateway in your global network.

  Not all Regions support transit
  gateways for global networks. For a list of the supported Regions, see [Region Availability](https://docs.aws.amazon.com/network-manager/latest/tgwnm/what-are-global-networks.html#nm-available-regions)
  in the *Amazon Web Services Transit Gateways for Global
  Networks User Guide*. The transit gateway can be in any of the supported
  Amazon Web Services Regions, but it must be owned by the same Amazon Web
  Services account that owns the global
  network. You cannot register a transit gateway in more than one global network.
  """
  @spec register_transit_gateway(
          map(),
          String.t() | atom(),
          register_transit_gateway_request(),
          list()
        ) ::
          {:ok, register_transit_gateway_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, register_transit_gateway_errors()}
  def register_transit_gateway(%Client{} = client, global_network_id, input, options \\ []) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/transit-gateway-registrations"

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
  Rejects a core network attachment request.
  """
  @spec reject_attachment(map(), String.t() | atom(), reject_attachment_request(), list()) ::
          {:ok, reject_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, reject_attachment_errors()}
  def reject_attachment(%Client{} = client, attachment_id, input, options \\ []) do
    url_path = "/attachments/#{AWS.Util.encode_uri(attachment_id)}/reject"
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
  Removes a routing policy label from an attachment.
  """
  @spec remove_attachment_routing_policy_label(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          remove_attachment_routing_policy_label_request(),
          list()
        ) ::
          {:ok, remove_attachment_routing_policy_label_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, remove_attachment_routing_policy_label_errors()}
  def remove_attachment_routing_policy_label(
        %Client{} = client,
        attachment_id,
        core_network_id,
        input,
        options \\ []
      ) do
    url_path =
      "/routing-policy-label/core-network/#{AWS.Util.encode_uri(core_network_id)}/attachment/#{AWS.Util.encode_uri(attachment_id)}"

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
  Restores a previous policy version as a new, immutable version of a core network
  policy.

  A subsequent change set is created showing the differences between the LIVE
  policy and restored policy.
  """
  @spec restore_core_network_policy_version(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          restore_core_network_policy_version_request(),
          list()
        ) ::
          {:ok, restore_core_network_policy_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, restore_core_network_policy_version_errors()}
  def restore_core_network_policy_version(
        %Client{} = client,
        core_network_id,
        policy_version_id,
        input,
        options \\ []
      ) do
    url_path =
      "/core-networks/#{AWS.Util.encode_uri(core_network_id)}/core-network-policy-versions/#{AWS.Util.encode_uri(policy_version_id)}/restore"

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
  Starts a dry run of a core network policy version.

  A dry run calculates the routes that the policy version produces, without
  applying the policy version to your core network. Use
  `ListCoreNetworkDryRunRoutes` to compare these routes to the current routes of
  your core network.

  The dry run is in the `PENDING` state when it starts, and changes to `AVAILABLE`
  when its results are ready. To check the state of a dry run, call
  `GetCoreNetworkPolicy` and check the `DryRunState` of the policy version.
  """
  @spec start_core_network_policy_dry_run(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          start_core_network_policy_dry_run_request(),
          list()
        ) ::
          {:ok, start_core_network_policy_dry_run_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_core_network_policy_dry_run_errors()}
  def start_core_network_policy_dry_run(
        %Client{} = client,
        core_network_id,
        policy_version_id,
        input,
        options \\ []
      ) do
    url_path =
      "/core-networks/#{AWS.Util.encode_uri(core_network_id)}/core-network-policy-versions/#{AWS.Util.encode_uri(policy_version_id)}/dry-run"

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
  Enables the Network Manager service for an Amazon Web Services Organization.

  This can only be called by a management account within the organization.
  """
  @spec start_organization_service_access_update(
          map(),
          start_organization_service_access_update_request(),
          list()
        ) ::
          {:ok, start_organization_service_access_update_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_organization_service_access_update_errors()}
  def start_organization_service_access_update(%Client{} = client, input, options \\ []) do
    url_path = "/organizations/service-access"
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
  Starts analyzing the routing path between the specified source and destination.

  For more information,
  see [Route Analyzer](https://docs.aws.amazon.com/vpc/latest/tgw/route-analyzer.html).
  """
  @spec start_route_analysis(map(), String.t() | atom(), start_route_analysis_request(), list()) ::
          {:ok, start_route_analysis_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_route_analysis_errors()}
  def start_route_analysis(%Client{} = client, global_network_id, input, options \\ []) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/route-analyses"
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
  Tags a specified resource.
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
  Removes tags from a specified resource.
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
  Updates the NAT configuration of a core network attachment.

  You can enable or disable NAT gateway support, specify whether the core network
  installs system routes for the NAT CIDR blocks, and replace the NAT rules of the
  attachment. Specify at least one of `NatGatewaySupport`,
  `NatSystemRouteSupport`, or `NatGatewayRules`.

  Only the core network owner can update the NAT configuration of an attachment.
  The attachment must be in the `AVAILABLE`, `PENDING_ATTACHMENT_ACCEPTANCE`, or
  `PENDING_TAG_ACCEPTANCE` state. Changes are applied asynchronously, and the
  attachment is in the `UPDATING` state while they are applied. If the attachment
  is pending acceptance, the NAT configuration is stored and is applied after the
  attachment is accepted.
  """
  @spec update_attachment_nat_configuration(
          map(),
          String.t() | atom(),
          update_attachment_nat_configuration_request(),
          list()
        ) ::
          {:ok, update_attachment_nat_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_attachment_nat_configuration_errors()}
  def update_attachment_nat_configuration(%Client{} = client, attachment_id, input, options \\ []) do
    url_path = "/attachments/#{AWS.Util.encode_uri(attachment_id)}/nat-configuration"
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
  Updates the information for an existing connection.

  To remove information for any of the parameters,
  specify an empty string.
  """
  @spec update_connection(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_connection_request(),
          list()
        ) ::
          {:ok, update_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_connection_errors()}
  def update_connection(
        %Client{} = client,
        connection_id,
        global_network_id,
        input,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/connections/#{AWS.Util.encode_uri(connection_id)}"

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
  Updates the description of a context store.

  The context store must be in the `AVAILABLE` state.
  """
  @spec update_context_store(map(), String.t() | atom(), update_context_store_request(), list()) ::
          {:ok, update_context_store_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_context_store_errors()}
  def update_context_store(%Client{} = client, context_store_id, input, options \\ []) do
    url_path = "/context-stores/#{AWS.Util.encode_uri(context_store_id)}"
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
  Updates the description of a core network.
  """
  @spec update_core_network(map(), String.t() | atom(), update_core_network_request(), list()) ::
          {:ok, update_core_network_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_core_network_errors()}
  def update_core_network(%Client{} = client, core_network_id, input, options \\ []) do
    url_path = "/core-networks/#{AWS.Util.encode_uri(core_network_id)}"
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
  Updates the details for an existing device.

  To remove information for any of the
  parameters, specify an empty string.
  """
  @spec update_device(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_device_request(),
          list()
        ) ::
          {:ok, update_device_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_device_errors()}
  def update_device(%Client{} = client, device_id, global_network_id, input, options \\ []) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/devices/#{AWS.Util.encode_uri(device_id)}"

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
  Updates the edge locations associated with an Amazon Web Services Direct Connect
  gateway attachment.
  """
  @spec update_direct_connect_gateway_attachment(
          map(),
          String.t() | atom(),
          update_direct_connect_gateway_attachment_request(),
          list()
        ) ::
          {:ok, update_direct_connect_gateway_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_direct_connect_gateway_attachment_errors()}
  def update_direct_connect_gateway_attachment(
        %Client{} = client,
        attachment_id,
        input,
        options \\ []
      ) do
    url_path = "/direct-connect-gateway-attachments/#{AWS.Util.encode_uri(attachment_id)}"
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
  Updates an existing global network.

  To remove information for any of the parameters,
  specify an empty string.
  """
  @spec update_global_network(map(), String.t() | atom(), update_global_network_request(), list()) ::
          {:ok, update_global_network_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_global_network_errors()}
  def update_global_network(%Client{} = client, global_network_id, input, options \\ []) do
    url_path = "/global-networks/#{AWS.Util.encode_uri(global_network_id)}"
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
  Updates the details for an existing link.

  To remove information for any of the
  parameters, specify an empty string.
  """
  @spec update_link(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_link_request(),
          list()
        ) ::
          {:ok, update_link_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_link_errors()}
  def update_link(%Client{} = client, global_network_id, link_id, input, options \\ []) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/links/#{AWS.Util.encode_uri(link_id)}"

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
  Updates the resource metadata for the specified global network.
  """
  @spec update_network_resource_metadata(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_network_resource_metadata_request(),
          list()
        ) ::
          {:ok, update_network_resource_metadata_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_network_resource_metadata_errors()}
  def update_network_resource_metadata(
        %Client{} = client,
        global_network_id,
        resource_arn,
        input,
        options \\ []
      ) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/network-resources/#{AWS.Util.encode_uri(resource_arn)}/metadata"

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
  Updates the name or the Regions of a network scope.

  You must specify at least one of `Name` or `NetworkScopeRegions`. The network
  scope must be in the `AVAILABLE` state. You can't change the access mode of a
  network scope.

  A change to the Regions takes effect asynchronously, and the network scope is in
  the `UPDATING` state until the change is complete. A change to the name only
  takes effect immediately.
  """
  @spec update_network_scope(map(), String.t() | atom(), update_network_scope_request(), list()) ::
          {:ok, update_network_scope_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_network_scope_errors()}
  def update_network_scope(%Client{} = client, network_scope_id, input, options \\ []) do
    url_path = "/network-scopes/#{AWS.Util.encode_uri(network_scope_id)}"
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
  Updates the information for an existing site.

  To remove information for any of the
  parameters, specify an empty string.
  """
  @spec update_site(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_site_request(),
          list()
        ) ::
          {:ok, update_site_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_site_errors()}
  def update_site(%Client{} = client, global_network_id, site_id, input, options \\ []) do
    url_path =
      "/global-networks/#{AWS.Util.encode_uri(global_network_id)}/sites/#{AWS.Util.encode_uri(site_id)}"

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
  Updates the description or the Regions of an SSE connect.

  Specify at least one of `Description` or `SseRegions`. You can't change the SSE
  provider. The SSE connect must be in the `AVAILABLE` state.

  You can't remove a Region while a core network is attached to the SSE connect in
  that Region. Update the core network attachment first.
  """
  @spec update_sse_connect(map(), String.t() | atom(), update_sse_connect_request(), list()) ::
          {:ok, update_sse_connect_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_sse_connect_errors()}
  def update_sse_connect(%Client{} = client, sse_connect_id, input, options \\ []) do
    url_path = "/sse-connects/#{AWS.Util.encode_uri(sse_connect_id)}"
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
  Updates a VPC attachment.
  """
  @spec update_vpc_attachment(map(), String.t() | atom(), update_vpc_attachment_request(), list()) ::
          {:ok, update_vpc_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_vpc_attachment_errors()}
  def update_vpc_attachment(%Client{} = client, attachment_id, input, options \\ []) do
    url_path = "/vpc-attachments/#{AWS.Util.encode_uri(attachment_id)}"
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
