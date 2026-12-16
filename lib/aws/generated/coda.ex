# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.CODA do
  @moduledoc """
  Amazon Web Services IAM CODA lets a service provider obtain scoped access to a
  customer's Amazon Web Services accounts with the customer's approval.

  A service provider uses this API to define capabilities (permission templates,
  or entitlements that provision no IAM role), bundle them into packages, and
  offer a package as a delegation to a customer account, or to an organization or
  organizational units (OUs) in Organizations. The customer uses the same API to
  accept or reject the delegation. After acceptance, IAM CODA creates a capability
  grant for each capability in the package in each account that the delegation
  covers (a linked account), and associates the grants with an access group. An
  operator is a principal that the access group's resource policy allows to use
  the grants. To use a grant, an operator calls the IssueGrantContext operation of
  IAM CODA Access and presents the returned grant context to the STS AssumeRole
  operation. IAM CODA does not issue credentials.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:
      
      accept_delegation_input() :: %{
        optional("CapabilityParameters") => list(delegation_capability_parameter()),
        optional("ClientToken") => String.t() | atom(),
        required("Acknowledgments") => list(list(any())()),
        required("DelegationArn") => String.t() | atom()
      }
      
  """
  @type accept_delegation_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      accept_delegation_output() :: %{
        "Delegation" => delegation_transition()
      }
      
  """
  @type accept_delegation_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      accept_delegation_renewal_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("DelegationArn") => String.t() | atom()
      }
      
  """
  @type accept_delegation_renewal_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      accept_delegation_renewal_output() :: %{
        "Delegation" => delegation_transition()
      }
      
  """
  @type accept_delegation_renewal_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      access_denied_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      access_group_detail() :: %{
        "AccessGroupArn" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "Tags" => map(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type access_group_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      access_group_summary() :: %{
        "AccessGroupArn" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "Name" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type access_group_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      associate_capability_grant_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("AccessGroupArn") => String.t() | atom(),
        required("CapabilityGrantArn") => String.t() | atom()
      }
      
  """
  @type associate_capability_grant_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      associate_capability_grant_output() :: %{}
      
  """
  @type associate_capability_grant_output() :: %{}

  @typedoc """

  ## Example:
      
      cancel_delegation_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("DelegationArn") => String.t() | atom()
      }
      
  """
  @type cancel_delegation_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_delegation_output() :: %{
        "Delegation" => delegation_detail()
      }
      
  """
  @type cancel_delegation_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      capability_detail() :: %{
        "CapabilityArn" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "DefaultRoleName" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "ManagedPolicyArns" => list(String.t() | atom()),
        "Name" => String.t() | atom(),
        "OwnerType" => list(any()),
        "ParameterDefinitions" => list(capability_parameter_definition()),
        "PolicyDocument" => String.t() | atom(),
        "Tags" => map(),
        "Type" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type capability_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      capability_grant_detail() :: %{
        "CapabilityArn" => String.t() | atom(),
        "CapabilityGrantArn" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "DelegationArn" => String.t() | atom(),
        "ExpiresAt" => non_neg_integer(),
        "LinkedAccountArn" => String.t() | atom(),
        "Parameters" => list(parameter_value()),
        "RoleArn" => String.t() | atom(),
        "Status" => list(any()),
        "Tags" => map(),
        "Type" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type capability_grant_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      capability_grant_summary() :: %{
        "CapabilityArn" => String.t() | atom(),
        "CapabilityGrantArn" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "DelegationArn" => String.t() | atom(),
        "ExpiresAt" => non_neg_integer(),
        "LinkedAccountArn" => String.t() | atom(),
        "Status" => list(any()),
        "Type" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type capability_grant_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      capability_parameter_definition() :: %{
        "Description" => String.t() | atom(),
        "IsRequired" => [boolean()],
        "Name" => String.t() | atom(),
        "Source" => list(any()),
        "Type" => list(any())
      }
      
  """
  @type capability_parameter_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      capability_summary() :: %{
        "CapabilityArn" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "DefaultRoleName" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "OwnerType" => list(any()),
        "Type" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type capability_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      capability_type_filter() :: %{
        "Comparison" => list(any()),
        "Value" => list(any())
      }
      
  """
  @type capability_type_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      conflict_exception() :: %{
        "Message" => String.t() | atom(),
        "ResourceId" => [String.t() | atom()],
        "ResourceType" => list(any())
      }
      
  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_access_group_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("Tags") => map(),
        required("Name") => String.t() | atom()
      }
      
  """
  @type create_access_group_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_access_group_output() :: %{
        "AccessGroup" => access_group_detail()
      }
      
  """
  @type create_access_group_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_capability_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("DefaultRoleName") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("ManagedPolicyArns") => list(String.t() | atom()),
        optional("ParameterDefinitions") => list(capability_parameter_definition()),
        optional("PolicyDocument") => String.t() | atom(),
        optional("Tags") => map(),
        required("Name") => String.t() | atom(),
        required("Type") => list(any())
      }
      
  """
  @type create_capability_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_capability_output() :: %{
        "Capability" => capability_detail()
      }
      
  """
  @type create_capability_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_delegation_input() :: %{
        optional("CapabilityParameters") => list(delegation_capability_parameter()),
        optional("ClientToken") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("Message") => String.t() | atom(),
        optional("RoleTags") => map(),
        optional("Tags") => map(),
        optional("TargetName") => String.t() | atom(),
        required("DefaultAccessGroupArn") => String.t() | atom(),
        required("ExpiresAt") => non_neg_integer(),
        required("PackageArn") => String.t() | atom(),
        required("Target") => list()
      }
      
  """
  @type create_delegation_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_delegation_output() :: %{
        "Delegation" => delegation_detail()
      }
      
  """
  @type create_delegation_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_delegation_renewal_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Message") => String.t() | atom(),
        required("DelegationArn") => String.t() | atom(),
        required("ProposedExpiresAt") => non_neg_integer()
      }
      
  """
  @type create_delegation_renewal_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_delegation_renewal_output() :: %{
        "Delegation" => delegation_detail()
      }
      
  """
  @type create_delegation_renewal_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_package_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("Tags") => map(),
        required("CapabilityArns") => list(String.t() | atom()),
        required("Name") => String.t() | atom()
      }
      
  """
  @type create_package_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_package_output() :: %{
        "Package" => package_detail()
      }
      
  """
  @type create_package_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delegation_capability() :: %{
        "CapabilityArn" => String.t() | atom(),
        "CapabilityName" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "GrantType" => list(any()),
        "ManagedPolicyArns" => list(String.t() | atom()),
        "Parameters" => list(parameter_value()),
        "PolicyDocument" => String.t() | atom(),
        "RoleName" => String.t() | atom()
      }
      
  """
  @type delegation_capability() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delegation_capability_parameter() :: %{
        "CapabilityArn" => String.t() | atom(),
        "Parameters" => list(parameter_value()),
        "RoleName" => String.t() | atom()
      }
      
  """
  @type delegation_capability_parameter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delegation_detail() :: %{
        "AcceptanceAcknowledgments" => list(list(any())()),
        "AcceptedAt" => non_neg_integer(),
        "CreatedAt" => non_neg_integer(),
        "DefaultAccessGroupArn" => String.t() | atom(),
        "DelegationArn" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "ExpiresAt" => non_neg_integer(),
        "Message" => String.t() | atom(),
        "PackageArn" => String.t() | atom(),
        "ProposedExpiresAt" => non_neg_integer(),
        "RenewalStatus" => list(any()),
        "RevokedAt" => non_neg_integer(),
        "RoleTags" => map(),
        "Status" => list(any()),
        "StatusReason" => String.t() | atom(),
        "Tags" => map(),
        "Target" => list(),
        "TargetAccountId" => String.t() | atom(),
        "TargetName" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type delegation_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delegation_status_filter() :: %{
        "Comparison" => list(any()),
        "Value" => list(any())
      }
      
  """
  @type delegation_status_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delegation_summary() :: %{
        "AcceptedAt" => non_neg_integer(),
        "CreatedAt" => non_neg_integer(),
        "DelegationArn" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "ExpiresAt" => non_neg_integer(),
        "PackageArn" => String.t() | atom(),
        "RenewalStatus" => list(any()),
        "RevokedAt" => non_neg_integer(),
        "Status" => list(any()),
        "StatusReason" => String.t() | atom(),
        "Tags" => map(),
        "TargetAccountId" => String.t() | atom(),
        "TargetName" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type delegation_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delegation_transition() :: %{
        "AcceptanceAcknowledgments" => list(list(any())()),
        "AcceptedAt" => non_neg_integer(),
        "CreatedAt" => non_neg_integer(),
        "DelegationArn" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "ExpiresAt" => non_neg_integer(),
        "PackageArn" => String.t() | atom(),
        "RenewalStatus" => list(any()),
        "RevokedAt" => non_neg_integer(),
        "Status" => list(any()),
        "StatusReason" => String.t() | atom(),
        "Target" => list(),
        "TargetAccountId" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type delegation_transition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_access_group_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("AccessGroupArn") => String.t() | atom()
      }
      
  """
  @type delete_access_group_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_access_group_output() :: %{}
      
  """
  @type delete_access_group_output() :: %{}

  @typedoc """

  ## Example:
      
      delete_capability_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("CapabilityArn") => String.t() | atom()
      }
      
  """
  @type delete_capability_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_capability_output() :: %{}
      
  """
  @type delete_capability_output() :: %{}

  @typedoc """

  ## Example:
      
      delete_package_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("PackageArn") => String.t() | atom()
      }
      
  """
  @type delete_package_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_package_output() :: %{}
      
  """
  @type delete_package_output() :: %{}

  @typedoc """

  ## Example:
      
      disassociate_capability_grant_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("AccessGroupArn") => String.t() | atom(),
        required("CapabilityGrantArn") => String.t() | atom()
      }
      
  """
  @type disassociate_capability_grant_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      disassociate_capability_grant_output() :: %{}
      
  """
  @type disassociate_capability_grant_output() :: %{}

  @typedoc """

  ## Example:
      
      get_access_group_input() :: %{
        required("AccessGroupArn") => String.t() | atom()
      }
      
  """
  @type get_access_group_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_access_group_output() :: %{
        "AccessGroup" => access_group_detail()
      }
      
  """
  @type get_access_group_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_access_group_policy_input() :: %{
        required("AccessGroupArn") => String.t() | atom()
      }
      
  """
  @type get_access_group_policy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_access_group_policy_output() :: %{
        "PolicyDocument" => String.t() | atom()
      }
      
  """
  @type get_access_group_policy_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_capability_grant_input() :: %{
        required("CapabilityGrantArn") => String.t() | atom()
      }
      
  """
  @type get_capability_grant_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_capability_grant_output() :: %{
        "CapabilityGrant" => capability_grant_detail()
      }
      
  """
  @type get_capability_grant_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_capability_input() :: %{
        required("CapabilityArn") => String.t() | atom()
      }
      
  """
  @type get_capability_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_capability_output() :: %{
        "Capability" => capability_detail()
      }
      
  """
  @type get_capability_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_delegation_input() :: %{
        required("DelegationArn") => String.t() | atom()
      }
      
  """
  @type get_delegation_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_delegation_output() :: %{
        "Capabilities" => list(delegation_capability()),
        "Delegation" => delegation_detail()
      }
      
  """
  @type get_delegation_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_linked_account_input() :: %{
        required("LinkedAccountArn") => String.t() | atom()
      }
      
  """
  @type get_linked_account_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_linked_account_output() :: %{
        "LinkedAccount" => linked_account_detail()
      }
      
  """
  @type get_linked_account_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_package_input() :: %{
        required("PackageArn") => String.t() | atom()
      }
      
  """
  @type get_package_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_package_output() :: %{
        "Package" => package_detail()
      }
      
  """
  @type get_package_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_settings_input() :: %{}
      
  """
  @type get_settings_input() :: %{}

  @typedoc """

  ## Example:
      
      get_settings_output() :: %{
        "Settings" => settings_detail()
      }
      
  """
  @type get_settings_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      grant_status_filter() :: %{
        "Comparison" => list(any()),
        "Value" => list(any())
      }
      
  """
  @type grant_status_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      grant_type_filter() :: %{
        "Comparison" => list(any()),
        "Value" => list(any())
      }
      
  """
  @type grant_type_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      internal_server_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      linked_account_detail() :: %{
        "CreatedAt" => non_neg_integer(),
        "DisplayName" => String.t() | atom(),
        "LinkedAccountArn" => String.t() | atom(),
        "Tags" => map(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type linked_account_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      linked_account_summary() :: %{
        "CreatedAt" => non_neg_integer(),
        "DisplayName" => String.t() | atom(),
        "LinkedAccountArn" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type linked_account_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_access_groups_input() :: %{
        optional("CapabilityGrantArn") => list(string_filter()),
        optional("LinkedAccountArn") => list(string_filter()),
        optional("MaxResults") => [integer()],
        optional("Name") => list(string_filter()),
        optional("NextToken") => String.t() | atom()
      }
      
  """
  @type list_access_groups_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_access_groups_output() :: %{
        "AccessGroups" => list(access_group_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_access_groups_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_capabilities_input() :: %{
        optional("MaxResults") => [integer()],
        optional("Name") => list(string_filter()),
        optional("NextToken") => String.t() | atom(),
        optional("Type") => list(capability_type_filter()),
        required("OwnerType") => list(any())
      }
      
  """
  @type list_capabilities_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_capabilities_output() :: %{
        "Capabilities" => list(capability_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_capabilities_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_capability_grants_input() :: %{
        optional("AccessGroupArn") => list(string_filter()),
        optional("CapabilityArn") => list(string_filter()),
        optional("DelegationArn") => list(string_filter()),
        optional("LinkedAccountArn") => list(string_filter()),
        optional("MaxResults") => [integer()],
        optional("NextToken") => String.t() | atom(),
        optional("Status") => list(grant_status_filter()),
        optional("Type") => list(grant_type_filter())
      }
      
  """
  @type list_capability_grants_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_capability_grants_output() :: %{
        "CapabilityGrants" => list(capability_grant_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_capability_grants_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_delegations_input() :: %{
        optional("Direction") => list(any()),
        optional("MaxResults") => [integer()],
        optional("NextToken") => String.t() | atom(),
        optional("RenewalStatus") => list(renewal_status_filter()),
        optional("Status") => list(delegation_status_filter()),
        optional("TargetAccountId") => list(string_filter())
      }
      
  """
  @type list_delegations_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_delegations_output() :: %{
        "Delegations" => list(delegation_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_delegations_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_linked_accounts_input() :: %{
        optional("DisplayName") => list(string_filter()),
        optional("MaxResults") => [integer()],
        optional("NextToken") => String.t() | atom()
      }
      
  """
  @type list_linked_accounts_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_linked_accounts_output() :: %{
        "LinkedAccounts" => list(linked_account_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_linked_accounts_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_packages_input() :: %{
        optional("MaxResults") => [integer()],
        optional("Name") => list(string_filter()),
        optional("NextToken") => String.t() | atom()
      }
      
  """
  @type list_packages_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_packages_output() :: %{
        "NextToken" => String.t() | atom(),
        "Packages" => list(package_summary())
      }
      
  """
  @type list_packages_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_tags_for_resource_input() :: %{
        required("ResourceArn") => String.t() | atom()
      }
      
  """
  @type list_tags_for_resource_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_tags_for_resource_output() :: %{
        "Tags" => map()
      }
      
  """
  @type list_tags_for_resource_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      organization_target() :: %{
        "ManagementAccountId" => String.t() | atom()
      }
      
  """
  @type organization_target() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      organizational_units_target() :: %{
        "ManagementAccountId" => String.t() | atom(),
        "OrganizationalUnitIds" => list(String.t() | atom())
      }
      
  """
  @type organizational_units_target() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      package_detail() :: %{
        "CapabilityArns" => list(String.t() | atom()),
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "OwnerType" => list(any()),
        "PackageArn" => String.t() | atom(),
        "Tags" => map(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type package_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      package_summary() :: %{
        "CapabilityArns" => list(String.t() | atom()),
        "CreatedAt" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "OwnerType" => list(any()),
        "PackageArn" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type package_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      parameter_value() :: %{
        "Name" => String.t() | atom(),
        "Value" => String.t() | atom()
      }
      
  """
  @type parameter_value() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_access_group_policy_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("AccessGroupArn") => String.t() | atom(),
        required("PolicyDocument") => String.t() | atom()
      }
      
  """
  @type put_access_group_policy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_access_group_policy_output() :: %{}
      
  """
  @type put_access_group_policy_output() :: %{}

  @typedoc """

  ## Example:
      
      reject_delegation_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("StatusReason") => String.t() | atom(),
        required("DelegationArn") => String.t() | atom()
      }
      
  """
  @type reject_delegation_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      reject_delegation_output() :: %{
        "Delegation" => delegation_transition()
      }
      
  """
  @type reject_delegation_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      reject_delegation_renewal_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("StatusReason") => String.t() | atom(),
        required("DelegationArn") => String.t() | atom()
      }
      
  """
  @type reject_delegation_renewal_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      reject_delegation_renewal_output() :: %{
        "Delegation" => delegation_transition()
      }
      
  """
  @type reject_delegation_renewal_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      renewal_status_filter() :: %{
        "Comparison" => list(any()),
        "Value" => list(any())
      }
      
  """
  @type renewal_status_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_not_found_exception() :: %{
        "Message" => String.t() | atom(),
        "ResourceId" => [String.t() | atom()],
        "ResourceType" => list(any())
      }
      
  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      revoke_delegation_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("StatusReason") => String.t() | atom(),
        required("DelegationArn") => String.t() | atom()
      }
      
  """
  @type revoke_delegation_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      revoke_delegation_output() :: %{
        "Delegation" => delegation_transition()
      }
      
  """
  @type revoke_delegation_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      service_quota_exceeded_exception() :: %{
        "Message" => String.t() | atom(),
        "QuotaCode" => [String.t() | atom()],
        "ResourceType" => list(any()),
        "ServiceCode" => [String.t() | atom()]
      }
      
  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      session_context_mapping() :: %{
        "Operator" => String.t() | atom(),
        "OperatorDepartment" => String.t() | atom(),
        "OperatorEntity" => String.t() | atom(),
        "OperatorTeam" => String.t() | atom()
      }
      
  """
  @type session_context_mapping() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      settings_detail() :: %{
        "CreatedAt" => non_neg_integer(),
        "SessionContextMapping" => session_context_mapping(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type settings_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      string_filter() :: %{
        "Comparison" => list(any()),
        "Value" => String.t() | atom()
      }
      
  """
  @type string_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      tag_resource_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("ResourceArn") => String.t() | atom(),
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
        "Message" => String.t() | atom()
      }
      
  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      untag_resource_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("ResourceArn") => String.t() | atom(),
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
      
      update_access_group_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("Name") => String.t() | atom(),
        required("AccessGroupArn") => String.t() | atom()
      }
      
  """
  @type update_access_group_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_access_group_output() :: %{
        "AccessGroup" => access_group_detail()
      }
      
  """
  @type update_access_group_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_linked_account_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("DisplayName") => String.t() | atom(),
        required("LinkedAccountArn") => String.t() | atom()
      }
      
  """
  @type update_linked_account_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_linked_account_output() :: %{
        "LinkedAccount" => linked_account_detail()
      }
      
  """
  @type update_linked_account_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_settings_input() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("SessionContextMapping") => session_context_mapping()
      }
      
  """
  @type update_settings_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_settings_output() :: %{
        "Settings" => settings_detail()
      }
      
  """
  @type update_settings_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validation_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @type accept_delegation_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type accept_delegation_renewal_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type associate_capability_grant_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type cancel_delegation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_access_group_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_capability_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_delegation_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_delegation_renewal_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_package_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_access_group_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_capability_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_package_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disassociate_capability_grant_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_access_group_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_access_group_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_capability_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_capability_grant_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_delegation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_linked_account_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_package_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_settings_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_access_groups_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_capabilities_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_capability_grants_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_delegations_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_linked_accounts_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_packages_errors() ::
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

  @type put_access_group_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type reject_delegation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type reject_delegation_renewal_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type revoke_delegation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type tag_resource_errors() ::
          validation_exception()
          | throttling_exception()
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

  @type update_access_group_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_linked_account_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_settings_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2026-10-07",
      content_type: "application/x-amz-json-1.0",
      credential_scope: nil,
      endpoint_prefix: "coda",
      global?: false,
      hostname: nil,
      protocol: "json",
      service_id: "CODA",
      signature_version: "v4",
      signing_name: "coda",
      target_prefix: "CODA_20261007"
    }
  end

  @doc """
  Accepts a delegation that was offered to your account or organization.

  Only the customer that the delegation targets can call this operation, and only
  while the delegation is `REQUESTED`. If the delegation is already `ACCEPTED`,
  the operation returns it unchanged. For any other status, the operation fails
  with `ConflictException`.

  You must have permission to create and view CloudFormation stacks and stack sets
  and to create the IAM CODA service-linked role in the target account. For an
  organization or OU target, you must call from the organization's management
  account and have permission to view the organization, list the accounts in each
  OU, and activate trusted access for CloudFormation StackSets, which this
  operation activates if it is not active. If provisioning cannot start, the
  operation fails with `ValidationException` or `ConflictException`. If acceptance
  would exceed the service provider's quota for active delegations, the operation
  fails with `ServiceQuotaExceededException`. In all cases, the delegation remains
  `REQUESTED`.

  After acceptance, IAM CODA creates a capability grant for each capability in the
  delegated package in each account that the delegation covers, and associates the
  grants with the delegation's default access group.
  """
  @spec accept_delegation(map(), accept_delegation_input(), list()) ::
          {:ok, accept_delegation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, accept_delegation_errors()}
  def accept_delegation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AcceptDelegation", input, options)
  end

  @doc """
  Accepts a pending renewal and changes the delegation's expiration to its
  `ProposedExpiresAt` value.

  Only the customer that the delegation targets can call this operation, and only
  while the delegation is `ACCEPTED`, has not expired, and has a pending renewal.
  Otherwise, the operation fails with `ConflictException`.
  """
  @spec accept_delegation_renewal(map(), accept_delegation_renewal_input(), list()) ::
          {:ok, accept_delegation_renewal_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, accept_delegation_renewal_errors()}
  def accept_delegation_renewal(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AcceptDelegationRenewal", input, options)
  end

  @doc """
  Associates a capability grant with an access group.

  The capability grant must be `ACTIVE`.
  """
  @spec associate_capability_grant(map(), associate_capability_grant_input(), list()) ::
          {:ok, associate_capability_grant_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_capability_grant_errors()}
  def associate_capability_grant(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AssociateCapabilityGrant", input, options)
  end

  @doc """
  Cancels a delegation that you offered.

  Only the service provider that created the delegation can call this operation,
  and only while the delegation is `REQUESTED`. If the delegation is already
  `CANCELLED`, the operation returns it unchanged. For any other status, the
  operation fails with `ConflictException`.
  """
  @spec cancel_delegation(map(), cancel_delegation_input(), list()) ::
          {:ok, cancel_delegation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_delegation_errors()}
  def cancel_delegation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CancelDelegation", input, options)
  end

  @doc """
  Creates an access group.

  The default resource policy of the access group allows principals in your
  account to call the IssueGrantContext operation of IAM CODA Access if their
  identity-based policies also allow it.
  """
  @spec create_access_group(map(), create_access_group_input(), list()) ::
          {:ok, create_access_group_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_access_group_errors()}
  def create_access_group(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateAccessGroup", input, options)
  end

  @doc """
  Creates a capability: a permission template that you can bundle in a package and
  delegate.

  If the request would exceed your quota for capabilities, the operation fails
  with `ServiceQuotaExceededException`.
  """
  @spec create_capability(map(), create_capability_input(), list()) ::
          {:ok, create_capability_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_capability_errors()}
  def create_capability(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateCapability", input, options)
  end

  @doc """
  Offers a package of capabilities to a customer account, or to an organization or
  organizational units (OUs) in Organizations.

  Your account must have an eligible Amazon Web Services Support plan; otherwise,
  the operation fails with `AccessDeniedException`. The delegation starts in
  `REQUESTED` status. If the customer does not accept or reject it within 7 days,
  it moves to `REQUEST_EXPIRED`. If the request would exceed your quota for
  pending delegations, or for the rate of delegations offered to the same target
  account, the operation fails with `ServiceQuotaExceededException`.
  """
  @spec create_delegation(map(), create_delegation_input(), list()) ::
          {:ok, create_delegation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_delegation_errors()}
  def create_delegation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateDelegation", input, options)
  end

  @doc """
  Proposes a new expiration date for a delegation.

  Only the service provider that created the delegation can call this operation,
  and only while the delegation is `ACCEPTED`, has not expired, and has no pending
  renewal. Otherwise, the operation fails with `ConflictException`. Your account
  must have an eligible Amazon Web Services Support plan; otherwise, the operation
  fails with `AccessDeniedException`.

  The customer responds with AcceptDelegationRenewal or RejectDelegationRenewal.
  While the renewal is pending, the delegation's `RenewalStatus` is
  `PENDING_RENEWAL` and its `Status` does not change. You cannot replace a pending
  renewal; propose a new one after the customer accepts or rejects it.
  """
  @spec create_delegation_renewal(map(), create_delegation_renewal_input(), list()) ::
          {:ok, create_delegation_renewal_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_delegation_renewal_errors()}
  def create_delegation_renewal(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateDelegationRenewal", input, options)
  end

  @doc """
  Creates a package bundling one or more capabilities.
  """
  @spec create_package(map(), create_package_input(), list()) ::
          {:ok, create_package_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_package_errors()}
  def create_package(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreatePackage", input, options)
  end

  @doc """
  Deletes the specified access group.

  If capability grants are associated with the access group, or a delegation in
  `REQUESTED`, `ACCEPTED`, or `SUSPENDED` status references it, the operation
  fails with `ConflictException`.
  """
  @spec delete_access_group(map(), delete_access_group_input(), list()) ::
          {:ok, delete_access_group_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_access_group_errors()}
  def delete_access_group(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteAccessGroup", input, options)
  end

  @doc """
  Deletes the specified capability.

  If a package includes the capability, or a delegation in `REQUESTED`,
  `ACCEPTED`, or `SUSPENDED` status references it, the operation fails with
  `ConflictException`. You cannot delete an Amazon Web Services managed
  capability.
  """
  @spec delete_capability(map(), delete_capability_input(), list()) ::
          {:ok, delete_capability_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_capability_errors()}
  def delete_capability(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteCapability", input, options)
  end

  @doc """
  Deletes the specified package.

  If a delegation in `REQUESTED`, `ACCEPTED`, or `SUSPENDED` status references it,
  the operation fails with `ConflictException`.
  """
  @spec delete_package(map(), delete_package_input(), list()) ::
          {:ok, delete_package_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_package_errors()}
  def delete_package(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeletePackage", input, options)
  end

  @doc """
  Disassociates a capability grant from an access group.

  If the capability grant is not associated with the access group, the operation
  fails with `ResourceNotFoundException`.
  """
  @spec disassociate_capability_grant(map(), disassociate_capability_grant_input(), list()) ::
          {:ok, disassociate_capability_grant_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_capability_grant_errors()}
  def disassociate_capability_grant(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DisassociateCapabilityGrant", input, options)
  end

  @doc """
  Returns the specified access group.
  """
  @spec get_access_group(map(), get_access_group_input(), list()) ::
          {:ok, get_access_group_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_access_group_errors()}
  def get_access_group(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetAccessGroup", input, options)
  end

  @doc """
  Returns the resource policy of the specified access group.
  """
  @spec get_access_group_policy(map(), get_access_group_policy_input(), list()) ::
          {:ok, get_access_group_policy_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_access_group_policy_errors()}
  def get_access_group_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetAccessGroupPolicy", input, options)
  end

  @doc """
  Returns the specified capability.
  """
  @spec get_capability(map(), get_capability_input(), list()) ::
          {:ok, get_capability_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_capability_errors()}
  def get_capability(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetCapability", input, options)
  end

  @doc """
  Returns the specified capability grant.
  """
  @spec get_capability_grant(map(), get_capability_grant_input(), list()) ::
          {:ok, get_capability_grant_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_capability_grant_errors()}
  def get_capability_grant(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetCapabilityGrant", input, options)
  end

  @doc """
  Returns the specified delegation, including the permissions that each capability
  provisions.
  """
  @spec get_delegation(map(), get_delegation_input(), list()) ::
          {:ok, get_delegation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_delegation_errors()}
  def get_delegation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetDelegation", input, options)
  end

  @doc """
  Returns the specified linked account.
  """
  @spec get_linked_account(map(), get_linked_account_input(), list()) ::
          {:ok, get_linked_account_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_linked_account_errors()}
  def get_linked_account(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetLinkedAccount", input, options)
  end

  @doc """
  Returns the specified package.
  """
  @spec get_package(map(), get_package_input(), list()) ::
          {:ok, get_package_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_package_errors()}
  def get_package(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetPackage", input, options)
  end

  @doc """
  Returns the settings of your service provider account, including the session
  context mapping.
  """
  @spec get_settings(map(), get_settings_input(), list()) ::
          {:ok, get_settings_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_settings_errors()}
  def get_settings(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetSettings", input, options)
  end

  @doc """
  Lists your access groups.
  """
  @spec list_access_groups(map(), list_access_groups_input(), list()) ::
          {:ok, list_access_groups_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_access_groups_errors()}
  def list_access_groups(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListAccessGroups", input, options)
  end

  @doc """
  Lists your capabilities or Amazon Web Services managed capabilities.
  """
  @spec list_capabilities(map(), list_capabilities_input(), list()) ::
          {:ok, list_capabilities_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_capabilities_errors()}
  def list_capabilities(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListCapabilities", input, options)
  end

  @doc """
  Lists your capability grants.

  The target account of a delegation can list that delegation's grants; see
  `CapabilityArn`.
  """
  @spec list_capability_grants(map(), list_capability_grants_input(), list()) ::
          {:ok, list_capability_grants_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_capability_grants_errors()}
  def list_capability_grants(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListCapabilityGrants", input, options)
  end

  @doc """
  Lists the delegations that you offered (`OUTGOING`) or that target your account
  (`INCOMING`).
  """
  @spec list_delegations(map(), list_delegations_input(), list()) ::
          {:ok, list_delegations_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_delegations_errors()}
  def list_delegations(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListDelegations", input, options)
  end

  @doc """
  Lists your linked accounts, which are the accounts that you have capability
  grants for.
  """
  @spec list_linked_accounts(map(), list_linked_accounts_input(), list()) ::
          {:ok, list_linked_accounts_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_linked_accounts_errors()}
  def list_linked_accounts(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListLinkedAccounts", input, options)
  end

  @doc """
  Lists your packages.
  """
  @spec list_packages(map(), list_packages_input(), list()) ::
          {:ok, list_packages_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_packages_errors()}
  def list_packages(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListPackages", input, options)
  end

  @doc """
  Lists the tags attached to the specified resource.
  """
  @spec list_tags_for_resource(map(), list_tags_for_resource_input(), list()) ::
          {:ok, list_tags_for_resource_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_for_resource_errors()}
  def list_tags_for_resource(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListTagsForResource", input, options)
  end

  @doc """
  Sets the resource policy of the specified access group.

  The change can take a short time to apply to calls to the IssueGrantContext
  operation of IAM CODA Access.

  An empty policy document resets the access group to its default policy, which
  allows principals in the owning account to call that operation if their
  identity-based policies also allow it.
  """
  @spec put_access_group_policy(map(), put_access_group_policy_input(), list()) ::
          {:ok, put_access_group_policy_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_access_group_policy_errors()}
  def put_access_group_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutAccessGroupPolicy", input, options)
  end

  @doc """
  Rejects a delegation that was offered to your account or organization.

  Only the customer that the delegation targets can call this operation, and only
  while the delegation is `REQUESTED`. If the delegation is already `REJECTED`,
  the operation returns it unchanged. For any other status, the operation fails
  with `ConflictException`.
  """
  @spec reject_delegation(map(), reject_delegation_input(), list()) ::
          {:ok, reject_delegation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, reject_delegation_errors()}
  def reject_delegation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RejectDelegation", input, options)
  end

  @doc """
  Rejects a pending renewal.

  The delegation keeps its current `ExpiresAt` value. Only the customer that the
  delegation targets can call this operation, and only while the delegation is
  `ACCEPTED` and has a pending renewal. Otherwise, the operation fails with
  `ConflictException`.
  """
  @spec reject_delegation_renewal(map(), reject_delegation_renewal_input(), list()) ::
          {:ok, reject_delegation_renewal_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, reject_delegation_renewal_errors()}
  def reject_delegation_renewal(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RejectDelegationRenewal", input, options)
  end

  @doc """
  Revokes a delegation.

  Only the service provider that created the delegation or the customer that it
  targets can call this operation, and only while the delegation is `ACCEPTED`. If
  the delegation is already `REVOKED`, the operation returns it unchanged. For any
  other status, the operation fails with `ConflictException`.
  """
  @spec revoke_delegation(map(), revoke_delegation_input(), list()) ::
          {:ok, revoke_delegation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, revoke_delegation_errors()}
  def revoke_delegation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RevokeDelegation", input, options)
  end

  @doc """
  Adds or overwrites tags on the specified resource.
  """
  @spec tag_resource(map(), tag_resource_input(), list()) ::
          {:ok, tag_resource_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, tag_resource_errors()}
  def tag_resource(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "TagResource", input, options)
  end

  @doc """
  Removes the specified tags from the specified resource.
  """
  @spec untag_resource(map(), untag_resource_input(), list()) ::
          {:ok, untag_resource_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, untag_resource_errors()}
  def untag_resource(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UntagResource", input, options)
  end

  @doc """
  Updates the name or description of the specified access group.
  """
  @spec update_access_group(map(), update_access_group_input(), list()) ::
          {:ok, update_access_group_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_access_group_errors()}
  def update_access_group(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateAccessGroup", input, options)
  end

  @doc """
  Updates the display name of the specified linked account.
  """
  @spec update_linked_account(map(), update_linked_account_input(), list()) ::
          {:ok, update_linked_account_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_linked_account_errors()}
  def update_linked_account(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateLinkedAccount", input, options)
  end

  @doc """
  Replaces the session context mapping of your service provider account.

  The operation replaces the entire mapping.
  """
  @spec update_settings(map(), update_settings_input(), list()) ::
          {:ok, update_settings_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_settings_errors()}
  def update_settings(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateSettings", input, options)
  end
end
