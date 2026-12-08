# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.Organizations do
  @moduledoc """
  Organizations is a web service that enables you to consolidate your multiple
  Amazon Web Services accounts into an *organization* and centrally manage your
  accounts and their resources.

  This guide provides descriptions of the Organizations API. For more
  information about using this service, see the [Organizations User Guide](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_introduction.html).

  ## API version

  This version of the Organizations API Reference documents the Organizations API
  version
  2016-11-28.

  As an alternative to using the API directly, you can use one of the Amazon Web
  Services SDKs,
  which consist of libraries and sample code for various programming languages and
  platforms (Java, Ruby, .NET, iOS, Android, and more). The SDKs provide a
  convenient
  way to create programmatic access to Organizations. For example, the SDKs take
  care of
  cryptographically signing requests, managing errors, and retrying requests
  automatically. For more information about the Amazon Web Services SDKs,
  including how to download
  and install them, see [Tools for Amazon Web Services](http://aws.amazon.com/tools/).

  We recommend that you use the Amazon Web Services SDKs to make programmatic API
  calls to Organizations.
  However, you also can use the Organizations Query API to make direct calls to
  the Organizations web
  service. To learn more about the Organizations Query API, see [Calling the API by making HTTP Query
  requests](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_query-requests.html)
  in the *Organizations User Guide*. Organizations supports GET and
  POST requests for all actions. That is, the API doesn't require you to use GET
  for some
  actions and POST for others. However, GET requests are subject to the limitation
  size of
  a URL. Therefore, for operations that require larger sizes, use a POST request.

  ## Signing requests

  When you send HTTP requests to Amazon Web Services, sign the requests so that
  Amazon Web Services can identify
  who sent them. You sign requests with your Amazon Web Services access key, which
  consists of an access
  key ID and a secret access key. We strongly recommend that you don't create an
  access
  key for your root account. Anyone who has the access key for your root account
  has
  unrestricted access to all the resources in your account. Instead, create an
  access key
  for an IAM user that has administrative permissions. As another option, use
  Amazon Web Services
  Security Token Service (Amazon Web Services STS) to generate temporary security
  credentials, and use
  those credentials to sign requests.

  To sign requests, we recommend that you use [Signature Version 4](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html). If
  you
  have an existing application that uses Signature Version 2, you don't have to
  update it
  to use Signature Version 4. However, some operations now require Signature
  Version 4.
  The documentation for operations that require version 4 indicate this
  requirement.

  When you use the Command Line Interface (CLI) or one of the Amazon Web Services
  SDKs to make requests to
  Amazon Web Services, these tools automatically sign the requests for you with
  the access key that you
  specify when you configure the tools.

  In this release, each organization can have only one root.

  ## Support and feedback for Organizations

  We welcome your feedback. You can post your feedback and questions in the
  [Organizations support forum](https://forums.aws.amazon.com/forum.jspa?forumID=219). For more
  information about the Amazon Web Services Support forums, see [Forums Help](https://forums.aws.amazon.com/help.jspa).

  ## Endpoint to call When using the CLI or the Amazon Web Services
  SDK

  For the current release of Organizations, specify the `us-east-1` region
  for all Amazon Web Services API and CLI calls made from the commercial Amazon
  Web Services Regions outside of
  China. If calling from one of the Amazon Web Services Regions in China, then
  specify
  `cn-northwest-1`. You can do this in the CLI by using these parameters
  and commands:

    *
  Use the following parameter with each command to specify both the endpoint and
  its region:

  `--endpoint-url https://organizations.us-east-1.amazonaws.com`
  *(from commercial Amazon Web Services Regions outside of China)*

  or

  ```
  --endpoint-url
  https://organizations.cn-northwest-1.amazonaws.com.cn
  ```

  *(from Amazon Web Services Regions in China)*

    *
  Use the default endpoint, but configure your default region with this
  command:

  `aws configure set default.region us-east-1`
  *(from commercial Amazon Web Services Regions outside of China)*

  or

  `aws configure set default.region cn-northwest-1`
  *(from Amazon Web Services Regions in China)*

    *
  Use the following parameter with each command to specify the endpoint:

  `--region us-east-1`
  *(from commercial Amazon Web Services Regions outside of China)*

  or

  `--region cn-northwest-1`
  *(from Amazon Web Services Regions in China)*

  ## How examples are presented

  The JSON returned by the Organizations service as response to your requests
  arrives as a
  single long string without line breaks or formatting whitespace. The examples in
  this
  guide include both line breaks and whitespace to improve readability. When
  example input
  parameters also would result in long strings that would extend beyond the
  screen, we
  insert line breaks to enhance readability. Always submit the input as a single
  JSON text
  string.

  ## Recording API Requests

  Organizations supports CloudTrail, a service that records Amazon Web Services
  API calls for your
  Amazon Web Services account and delivers log files to an Amazon S3 bucket. By
  using information collected
  by CloudTrail, you can determine which requests the Organizations service
  received, who made the
  request and when, and so on. For more about Organizations and its support for
  CloudTrail, see
  [Logging Organizations API calls with
  CloudTrail](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html#orgs_cloudtrail-integration)
  in the
  *Organizations User Guide*. To learn more about CloudTrail, including how to
  turn it
  on and find your log files, see the [CloudTrail User Guide](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/what_is_cloud_trail_top_level.html).
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:
      
      accept_handshake_request() :: %{
        optional("OneTimePasscode") => String.t() | atom(),
        required("HandshakeId") => String.t() | atom()
      }
      
  """
  @type accept_handshake_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      accept_handshake_response() :: %{
        "Handshake" => handshake()
      }
      
  """
  @type accept_handshake_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      access_denied_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      access_denied_for_dependency_exception() :: %{
        "Message" => String.t() | atom(),
        "Reason" => list(any())
      }
      
  """
  @type access_denied_for_dependency_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      account() :: %{
        "Arn" => String.t() | atom(),
        "Email" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "JoinedMethod" => list(any()),
        "JoinedTimestamp" => non_neg_integer(),
        "Name" => String.t() | atom(),
        "Paths" => list(String.t() | atom()),
        "State" => list(any()),
        "Status" => list(any())
      }
      
  """
  @type account() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      account_already_closed_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type account_already_closed_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      account_already_registered_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type account_already_registered_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      account_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type account_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      account_not_registered_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type account_not_registered_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      account_owner_not_verified_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type account_owner_not_verified_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      already_in_organization_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type already_in_organization_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      attach_policy_request() :: %{
        required("PolicyId") => String.t() | atom(),
        required("TargetId") => String.t() | atom()
      }
      
  """
  @type attach_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      aws_organizations_not_in_use_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type aws_organizations_not_in_use_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_handshake_request() :: %{
        required("HandshakeId") => String.t() | atom()
      }
      
  """
  @type cancel_handshake_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_handshake_response() :: %{
        "Handshake" => handshake()
      }
      
  """
  @type cancel_handshake_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      child() :: %{
        "Id" => String.t() | atom(),
        "Type" => list(any())
      }
      
  """
  @type child() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      child_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type child_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      close_account_request() :: %{
        required("AccountId") => String.t() | atom()
      }
      
  """
  @type close_account_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      concurrent_modification_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type concurrent_modification_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      conflict_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      constraint_violation_exception() :: %{
        "Message" => String.t() | atom(),
        "Reason" => list(any())
      }
      
  """
  @type constraint_violation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_account_request() :: %{
        optional("IamUserAccessToBilling") => list(any()),
        optional("RoleName") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("AccountName") => String.t() | atom(),
        required("Email") => String.t() | atom()
      }
      
  """
  @type create_account_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_account_response() :: %{
        "CreateAccountStatus" => create_account_status()
      }
      
  """
  @type create_account_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_account_status() :: %{
        "AccountId" => String.t() | atom(),
        "AccountName" => String.t() | atom(),
        "CompletedTimestamp" => non_neg_integer(),
        "FailureReason" => list(any()),
        "GovCloudAccountId" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "RequestedTimestamp" => non_neg_integer(),
        "State" => list(any())
      }
      
  """
  @type create_account_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_account_status_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type create_account_status_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_gov_cloud_account_request() :: %{
        optional("IamUserAccessToBilling") => list(any()),
        optional("RoleName") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("AccountName") => String.t() | atom(),
        required("Email") => String.t() | atom()
      }
      
  """
  @type create_gov_cloud_account_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_gov_cloud_account_response() :: %{
        "CreateAccountStatus" => create_account_status()
      }
      
  """
  @type create_gov_cloud_account_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_organization_request() :: %{
        optional("FeatureSet") => list(any())
      }
      
  """
  @type create_organization_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_organization_response() :: %{
        "Organization" => organization()
      }
      
  """
  @type create_organization_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_organizational_unit_request() :: %{
        optional("Tags") => list(tag()),
        required("Name") => String.t() | atom(),
        required("ParentId") => String.t() | atom()
      }
      
  """
  @type create_organizational_unit_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_organizational_unit_response() :: %{
        "OrganizationalUnit" => organizational_unit()
      }
      
  """
  @type create_organizational_unit_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_policy_request() :: %{
        optional("Tags") => list(tag()),
        required("Content") => String.t() | atom(),
        required("Description") => String.t() | atom(),
        required("Name") => String.t() | atom(),
        required("Type") => list(any())
      }
      
  """
  @type create_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_policy_response() :: %{
        "Policy" => policy()
      }
      
  """
  @type create_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      decline_handshake_request() :: %{
        required("HandshakeId") => String.t() | atom()
      }
      
  """
  @type decline_handshake_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      decline_handshake_response() :: %{
        "Handshake" => handshake()
      }
      
  """
  @type decline_handshake_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delegated_administrator() :: %{
        "Arn" => String.t() | atom(),
        "DelegationEnabledDate" => non_neg_integer(),
        "Email" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "JoinedMethod" => list(any()),
        "JoinedTimestamp" => non_neg_integer(),
        "Name" => String.t() | atom(),
        "State" => list(any()),
        "Status" => list(any())
      }
      
  """
  @type delegated_administrator() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delegated_service() :: %{
        "DelegationEnabledDate" => non_neg_integer(),
        "ServicePrincipal" => String.t() | atom()
      }
      
  """
  @type delegated_service() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_organizational_unit_request() :: %{
        required("OrganizationalUnitId") => String.t() | atom()
      }
      
  """
  @type delete_organizational_unit_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_policy_request() :: %{
        required("PolicyId") => String.t() | atom()
      }
      
  """
  @type delete_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      deregister_delegated_administrator_request() :: %{
        required("AccountId") => String.t() | atom(),
        required("ServicePrincipal") => String.t() | atom()
      }
      
  """
  @type deregister_delegated_administrator_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_account_request() :: %{
        required("AccountId") => String.t() | atom()
      }
      
  """
  @type describe_account_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_account_response() :: %{
        "Account" => account()
      }
      
  """
  @type describe_account_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_create_account_status_request() :: %{
        required("CreateAccountRequestId") => String.t() | atom()
      }
      
  """
  @type describe_create_account_status_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_create_account_status_response() :: %{
        "CreateAccountStatus" => create_account_status()
      }
      
  """
  @type describe_create_account_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_effective_policy_request() :: %{
        optional("TargetId") => String.t() | atom(),
        required("PolicyType") => list(any())
      }
      
  """
  @type describe_effective_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_effective_policy_response() :: %{
        "EffectivePolicy" => effective_policy()
      }
      
  """
  @type describe_effective_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_handshake_request() :: %{
        required("HandshakeId") => String.t() | atom()
      }
      
  """
  @type describe_handshake_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_handshake_response() :: %{
        "Handshake" => handshake()
      }
      
  """
  @type describe_handshake_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_organization_response() :: %{
        "Organization" => organization()
      }
      
  """
  @type describe_organization_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_organizational_unit_request() :: %{
        required("OrganizationalUnitId") => String.t() | atom()
      }
      
  """
  @type describe_organizational_unit_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_organizational_unit_response() :: %{
        "OrganizationalUnit" => organizational_unit()
      }
      
  """
  @type describe_organizational_unit_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_policy_request() :: %{
        required("PolicyId") => String.t() | atom()
      }
      
  """
  @type describe_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_policy_response() :: %{
        "Policy" => policy()
      }
      
  """
  @type describe_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_resource_policy_response() :: %{
        "ResourcePolicy" => resource_policy()
      }
      
  """
  @type describe_resource_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_responsibility_transfer_request() :: %{
        required("Id") => String.t() | atom()
      }
      
  """
  @type describe_responsibility_transfer_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_responsibility_transfer_response() :: %{
        "ResponsibilityTransfer" => responsibility_transfer()
      }
      
  """
  @type describe_responsibility_transfer_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      destination_parent_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type destination_parent_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      detach_policy_request() :: %{
        required("PolicyId") => String.t() | atom(),
        required("TargetId") => String.t() | atom()
      }
      
  """
  @type detach_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      disable_aws_service_access_request() :: %{
        required("ServicePrincipal") => String.t() | atom()
      }
      
  """
  @type disable_aws_service_access_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      disable_policy_type_request() :: %{
        required("PolicyType") => list(any()),
        required("RootId") => String.t() | atom()
      }
      
  """
  @type disable_policy_type_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      disable_policy_type_response() :: %{
        "Root" => root()
      }
      
  """
  @type disable_policy_type_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      duplicate_account_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type duplicate_account_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      duplicate_handshake_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type duplicate_handshake_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      duplicate_organizational_unit_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type duplicate_organizational_unit_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      duplicate_policy_attachment_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type duplicate_policy_attachment_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      duplicate_policy_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type duplicate_policy_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      effective_policy() :: %{
        "LastUpdatedTimestamp" => non_neg_integer(),
        "PolicyContent" => String.t() | atom(),
        "PolicyType" => list(any()),
        "TargetId" => String.t() | atom()
      }
      
  """
  @type effective_policy() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      effective_policy_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type effective_policy_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      effective_policy_validation_error() :: %{
        "ContributingPolicies" => list(String.t() | atom()),
        "ErrorCode" => String.t() | atom(),
        "ErrorMessage" => String.t() | atom(),
        "PathToError" => String.t() | atom()
      }
      
  """
  @type effective_policy_validation_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      enable_all_features_request() :: %{}
      
  """
  @type enable_all_features_request() :: %{}

  @typedoc """

  ## Example:
      
      enable_all_features_response() :: %{
        "Handshake" => handshake()
      }
      
  """
  @type enable_all_features_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      enable_aws_service_access_request() :: %{
        required("ServicePrincipal") => String.t() | atom()
      }
      
  """
  @type enable_aws_service_access_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      enable_policy_type_request() :: %{
        required("PolicyType") => list(any()),
        required("RootId") => String.t() | atom()
      }
      
  """
  @type enable_policy_type_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      enable_policy_type_response() :: %{
        "Root" => root()
      }
      
  """
  @type enable_policy_type_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      enabled_service_principal() :: %{
        "DateEnabled" => non_neg_integer(),
        "ServicePrincipal" => String.t() | atom()
      }
      
  """
  @type enabled_service_principal() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      finalizing_organization_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type finalizing_organization_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      handshake() :: %{
        "Action" => list(any()),
        "Arn" => String.t() | atom(),
        "ExpirationTimestamp" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "Parties" => list(handshake_party()),
        "RequestedTimestamp" => non_neg_integer(),
        "Resources" => list(handshake_resource()),
        "State" => list(any())
      }
      
  """
  @type handshake() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      handshake_already_in_state_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type handshake_already_in_state_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      handshake_constraint_violation_exception() :: %{
        "Message" => String.t() | atom(),
        "Reason" => list(any())
      }
      
  """
  @type handshake_constraint_violation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      handshake_filter() :: %{
        "ActionType" => list(any()),
        "ParentHandshakeId" => String.t() | atom()
      }
      
  """
  @type handshake_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      handshake_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type handshake_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      handshake_party() :: %{
        "Id" => String.t() | atom(),
        "Type" => list(any())
      }
      
  """
  @type handshake_party() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      handshake_resource() :: %{
        "Resources" => list(handshake_resource()),
        "Type" => list(any()),
        "Value" => String.t() | atom()
      }
      
  """
  @type handshake_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_handshake_transition_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type invalid_handshake_transition_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_input_exception() :: %{
        "Message" => String.t() | atom(),
        "Reason" => list(any())
      }
      
  """
  @type invalid_input_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_responsibility_transfer_transition_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type invalid_responsibility_transfer_transition_exception() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      invite_account_to_organization_request() :: %{
        optional("Notes") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("Target") => handshake_party()
      }
      
  """
  @type invite_account_to_organization_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invite_account_to_organization_response() :: %{
        "Handshake" => handshake()
      }
      
  """
  @type invite_account_to_organization_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invite_organization_to_transfer_responsibility_request() :: %{
        optional("Notes") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("SourceName") => String.t() | atom(),
        required("StartTimestamp") => non_neg_integer(),
        required("Target") => handshake_party(),
        required("Type") => list(any())
      }
      
  """
  @type invite_organization_to_transfer_responsibility_request() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      invite_organization_to_transfer_responsibility_response() :: %{
        "Handshake" => handshake()
      }
      
  """
  @type invite_organization_to_transfer_responsibility_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      list_accounts_for_parent_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("ParentId") => String.t() | atom()
      }
      
  """
  @type list_accounts_for_parent_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_accounts_for_parent_response() :: %{
        "Accounts" => list(account()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_accounts_for_parent_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_accounts_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }
      
  """
  @type list_accounts_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_accounts_response() :: %{
        "Accounts" => list(account()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_accounts_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_accounts_with_invalid_effective_policy_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("PolicyType") => list(any())
      }
      
  """
  @type list_accounts_with_invalid_effective_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_accounts_with_invalid_effective_policy_response() :: %{
        "Accounts" => list(account()),
        "NextToken" => String.t() | atom(),
        "PolicyType" => list(any())
      }
      
  """
  @type list_accounts_with_invalid_effective_policy_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      list_aws_service_access_for_organization_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }
      
  """
  @type list_aws_service_access_for_organization_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_aws_service_access_for_organization_response() :: %{
        "EnabledServicePrincipals" => list(enabled_service_principal()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_aws_service_access_for_organization_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_children_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("ChildType") => list(any()),
        required("ParentId") => String.t() | atom()
      }
      
  """
  @type list_children_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_children_response() :: %{
        "Children" => list(child()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_children_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_create_account_status_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("States") => list(list(any())())
      }
      
  """
  @type list_create_account_status_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_create_account_status_response() :: %{
        "CreateAccountStatuses" => list(create_account_status()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_create_account_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_delegated_administrators_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("ServicePrincipal") => String.t() | atom()
      }
      
  """
  @type list_delegated_administrators_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_delegated_administrators_response() :: %{
        "DelegatedAdministrators" => list(delegated_administrator()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_delegated_administrators_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_delegated_services_for_account_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("AccountId") => String.t() | atom()
      }
      
  """
  @type list_delegated_services_for_account_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_delegated_services_for_account_response() :: %{
        "DelegatedServices" => list(delegated_service()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_delegated_services_for_account_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_effective_policy_validation_errors_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("AccountId") => String.t() | atom(),
        required("PolicyType") => list(any())
      }
      
  """
  @type list_effective_policy_validation_errors_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_effective_policy_validation_errors_response() :: %{
        "AccountId" => String.t() | atom(),
        "EffectivePolicyValidationErrors" => list(effective_policy_validation_error()),
        "EvaluationTimestamp" => non_neg_integer(),
        "NextToken" => String.t() | atom(),
        "Path" => String.t() | atom(),
        "PolicyType" => list(any())
      }
      
  """
  @type list_effective_policy_validation_errors_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_handshakes_for_account_request() :: %{
        optional("Filter") => handshake_filter(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }
      
  """
  @type list_handshakes_for_account_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_handshakes_for_account_response() :: %{
        "Handshakes" => list(handshake()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_handshakes_for_account_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_handshakes_for_organization_request() :: %{
        optional("Filter") => handshake_filter(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }
      
  """
  @type list_handshakes_for_organization_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_handshakes_for_organization_response() :: %{
        "Handshakes" => list(handshake()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_handshakes_for_organization_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_inbound_responsibility_transfers_request() :: %{
        optional("Id") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("Type") => list(any())
      }
      
  """
  @type list_inbound_responsibility_transfers_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_inbound_responsibility_transfers_response() :: %{
        "NextToken" => String.t() | atom(),
        "ResponsibilityTransfers" => list(responsibility_transfer())
      }
      
  """
  @type list_inbound_responsibility_transfers_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_organizational_units_for_parent_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("ParentId") => String.t() | atom()
      }
      
  """
  @type list_organizational_units_for_parent_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_organizational_units_for_parent_response() :: %{
        "NextToken" => String.t() | atom(),
        "OrganizationalUnits" => list(organizational_unit())
      }
      
  """
  @type list_organizational_units_for_parent_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_outbound_responsibility_transfers_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("Type") => list(any())
      }
      
  """
  @type list_outbound_responsibility_transfers_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_outbound_responsibility_transfers_response() :: %{
        "NextToken" => String.t() | atom(),
        "ResponsibilityTransfers" => list(responsibility_transfer())
      }
      
  """
  @type list_outbound_responsibility_transfers_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_parents_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("ChildId") => String.t() | atom()
      }
      
  """
  @type list_parents_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_parents_response() :: %{
        "NextToken" => String.t() | atom(),
        "Parents" => list(parent())
      }
      
  """
  @type list_parents_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_policies_for_target_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("Filter") => list(any()),
        required("TargetId") => String.t() | atom()
      }
      
  """
  @type list_policies_for_target_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_policies_for_target_response() :: %{
        "NextToken" => String.t() | atom(),
        "Policies" => list(policy_summary())
      }
      
  """
  @type list_policies_for_target_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_policies_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("Filter") => list(any())
      }
      
  """
  @type list_policies_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_policies_response() :: %{
        "NextToken" => String.t() | atom(),
        "Policies" => list(policy_summary())
      }
      
  """
  @type list_policies_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_roots_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }
      
  """
  @type list_roots_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_roots_response() :: %{
        "NextToken" => String.t() | atom(),
        "Roots" => list(root())
      }
      
  """
  @type list_roots_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_tags_for_resource_request() :: %{
        optional("NextToken") => String.t() | atom(),
        required("ResourceId") => String.t() | atom()
      }
      
  """
  @type list_tags_for_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_tags_for_resource_response() :: %{
        "NextToken" => String.t() | atom(),
        "Tags" => list(tag())
      }
      
  """
  @type list_tags_for_resource_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_targets_for_policy_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("PolicyId") => String.t() | atom()
      }
      
  """
  @type list_targets_for_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_targets_for_policy_response() :: %{
        "NextToken" => String.t() | atom(),
        "Targets" => list(policy_target_summary())
      }
      
  """
  @type list_targets_for_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      malformed_policy_document_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type malformed_policy_document_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      master_cannot_leave_organization_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type master_cannot_leave_organization_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      move_account_request() :: %{
        required("AccountId") => String.t() | atom(),
        required("DestinationParentId") => String.t() | atom(),
        required("SourceParentId") => String.t() | atom()
      }
      
  """
  @type move_account_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      one_time_passcode_resend_cooldown_exception() :: %{
        "Message" => String.t() | atom(),
        "NextPasscodeAvailableAt" => non_neg_integer()
      }
      
  """
  @type one_time_passcode_resend_cooldown_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      organization() :: %{
        "Arn" => String.t() | atom(),
        "AvailablePolicyTypes" => list(policy_type_summary()),
        "FeatureSet" => list(any()),
        "Id" => String.t() | atom(),
        "MasterAccountArn" => String.t() | atom(),
        "MasterAccountEmail" => String.t() | atom(),
        "MasterAccountId" => String.t() | atom()
      }
      
  """
  @type organization() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      organization_not_empty_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type organization_not_empty_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      organizational_unit() :: %{
        "Arn" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "Path" => String.t() | atom()
      }
      
  """
  @type organizational_unit() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      organizational_unit_not_empty_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type organizational_unit_not_empty_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      organizational_unit_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type organizational_unit_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      parent() :: %{
        "Id" => String.t() | atom(),
        "Type" => list(any())
      }
      
  """
  @type parent() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      parent_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type parent_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy() :: %{
        "Content" => String.t() | atom(),
        "PolicySummary" => policy_summary()
      }
      
  """
  @type policy() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy_changes_in_progress_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type policy_changes_in_progress_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy_in_use_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type policy_in_use_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy_not_attached_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type policy_not_attached_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type policy_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy_summary() :: %{
        "Arn" => String.t() | atom(),
        "AwsManaged" => boolean(),
        "Description" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "Type" => list(any())
      }
      
  """
  @type policy_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy_target_summary() :: %{
        "Arn" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "TargetId" => String.t() | atom(),
        "Type" => list(any())
      }
      
  """
  @type policy_target_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy_type_already_enabled_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type policy_type_already_enabled_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy_type_not_available_for_organization_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type policy_type_not_available_for_organization_exception() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      policy_type_not_enabled_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type policy_type_not_enabled_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy_type_summary() :: %{
        "Status" => list(any()),
        "Type" => list(any())
      }
      
  """
  @type policy_type_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_resource_policy_request() :: %{
        optional("Tags") => list(tag()),
        required("Content") => String.t() | atom()
      }
      
  """
  @type put_resource_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_resource_policy_response() :: %{
        "ResourcePolicy" => resource_policy()
      }
      
  """
  @type put_resource_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      register_delegated_administrator_request() :: %{
        required("AccountId") => String.t() | atom(),
        required("ServicePrincipal") => String.t() | atom()
      }
      
  """
  @type register_delegated_administrator_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      remove_account_from_organization_request() :: %{
        required("AccountId") => String.t() | atom()
      }
      
  """
  @type remove_account_from_organization_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resend_one_time_passcode_request() :: %{
        required("ResourceId") => String.t() | atom()
      }
      
  """
  @type resend_one_time_passcode_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resend_one_time_passcode_response() :: %{
        "PasscodesRemaining" => integer()
      }
      
  """
  @type resend_one_time_passcode_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_policy() :: %{
        "Content" => String.t() | atom(),
        "ResourcePolicySummary" => resource_policy_summary()
      }
      
  """
  @type resource_policy() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_policy_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type resource_policy_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_policy_summary() :: %{
        "Arn" => String.t() | atom(),
        "Id" => String.t() | atom()
      }
      
  """
  @type resource_policy_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      responsibility_transfer() :: %{
        "ActiveHandshakeId" => String.t() | atom(),
        "Arn" => String.t() | atom(),
        "EndTimestamp" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "Source" => transfer_participant(),
        "StartTimestamp" => non_neg_integer(),
        "Status" => list(any()),
        "Target" => transfer_participant(),
        "Type" => list(any())
      }
      
  """
  @type responsibility_transfer() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      responsibility_transfer_already_in_status_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type responsibility_transfer_already_in_status_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      responsibility_transfer_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type responsibility_transfer_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      root() :: %{
        "Arn" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "PolicyTypes" => list(policy_type_summary())
      }
      
  """
  @type root() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      root_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type root_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      service_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type service_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      source_parent_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type source_parent_not_found_exception() :: %{(String.t() | atom()) => any()}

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
        required("ResourceId") => String.t() | atom(),
        required("Tags") => list(tag())
      }
      
  """
  @type tag_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      target_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type target_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      terminate_responsibility_transfer_request() :: %{
        optional("EndTimestamp") => non_neg_integer(),
        required("Id") => String.t() | atom()
      }
      
  """
  @type terminate_responsibility_transfer_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      terminate_responsibility_transfer_response() :: %{
        "ResponsibilityTransfer" => responsibility_transfer()
      }
      
  """
  @type terminate_responsibility_transfer_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      too_many_requests_exception() :: %{
        "Message" => String.t() | atom(),
        "Type" => String.t() | atom()
      }
      
  """
  @type too_many_requests_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      transfer_participant() :: %{
        "ManagementAccountEmail" => String.t() | atom(),
        "ManagementAccountId" => String.t() | atom()
      }
      
  """
  @type transfer_participant() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      unsupported_api_endpoint_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type unsupported_api_endpoint_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      untag_resource_request() :: %{
        required("ResourceId") => String.t() | atom(),
        required("TagKeys") => list(String.t() | atom())
      }
      
  """
  @type untag_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_organizational_unit_request() :: %{
        optional("Name") => String.t() | atom(),
        required("OrganizationalUnitId") => String.t() | atom()
      }
      
  """
  @type update_organizational_unit_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_organizational_unit_response() :: %{
        "OrganizationalUnit" => organizational_unit()
      }
      
  """
  @type update_organizational_unit_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_policy_request() :: %{
        optional("Content") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("Name") => String.t() | atom(),
        required("PolicyId") => String.t() | atom()
      }
      
  """
  @type update_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_policy_response() :: %{
        "Policy" => policy()
      }
      
  """
  @type update_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_responsibility_transfer_request() :: %{
        required("Id") => String.t() | atom(),
        required("Name") => String.t() | atom()
      }
      
  """
  @type update_responsibility_transfer_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_responsibility_transfer_response() :: %{
        "ResponsibilityTransfer" => responsibility_transfer()
      }
      
  """
  @type update_responsibility_transfer_response() :: %{(String.t() | atom()) => any()}

  @type accept_handshake_errors() ::
          too_many_requests_exception()
          | service_exception()
          | master_cannot_leave_organization_exception()
          | invalid_input_exception()
          | invalid_handshake_transition_exception()
          | handshake_not_found_exception()
          | handshake_constraint_violation_exception()
          | handshake_already_in_state_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_for_dependency_exception()
          | access_denied_exception()

  @type attach_policy_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | target_not_found_exception()
          | service_exception()
          | policy_type_not_enabled_exception()
          | policy_not_found_exception()
          | policy_changes_in_progress_exception()
          | invalid_input_exception()
          | duplicate_policy_attachment_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type cancel_handshake_errors() ::
          too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | invalid_handshake_transition_exception()
          | handshake_not_found_exception()
          | handshake_already_in_state_exception()
          | concurrent_modification_exception()
          | access_denied_exception()

  @type close_account_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | conflict_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | account_not_found_exception()
          | account_already_closed_exception()
          | access_denied_exception()

  @type create_account_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | finalizing_organization_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type create_gov_cloud_account_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | finalizing_organization_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type create_organization_errors() ::
          too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | already_in_organization_exception()
          | access_denied_for_dependency_exception()
          | access_denied_exception()

  @type create_organizational_unit_errors() ::
          too_many_requests_exception()
          | service_exception()
          | parent_not_found_exception()
          | invalid_input_exception()
          | duplicate_organizational_unit_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type create_policy_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | policy_type_not_available_for_organization_exception()
          | malformed_policy_document_exception()
          | invalid_input_exception()
          | duplicate_policy_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type decline_handshake_errors() ::
          too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | invalid_handshake_transition_exception()
          | handshake_not_found_exception()
          | handshake_already_in_state_exception()
          | concurrent_modification_exception()
          | access_denied_exception()

  @type delete_organization_errors() ::
          too_many_requests_exception()
          | service_exception()
          | organization_not_empty_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type delete_organizational_unit_errors() ::
          too_many_requests_exception()
          | service_exception()
          | organizational_unit_not_found_exception()
          | organizational_unit_not_empty_exception()
          | invalid_input_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type delete_policy_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | policy_not_found_exception()
          | policy_in_use_exception()
          | invalid_input_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type delete_resource_policy_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | resource_policy_not_found_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type deregister_delegated_administrator_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | account_not_registered_exception()
          | account_not_found_exception()
          | access_denied_exception()

  @type describe_account_errors() ::
          too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | account_not_found_exception()
          | access_denied_exception()

  @type describe_create_account_status_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | create_account_status_not_found_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type describe_effective_policy_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | target_not_found_exception()
          | service_exception()
          | invalid_input_exception()
          | effective_policy_not_found_exception()
          | constraint_violation_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type describe_handshake_errors() ::
          too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | handshake_not_found_exception()
          | concurrent_modification_exception()
          | access_denied_exception()

  @type describe_organization_errors() ::
          too_many_requests_exception()
          | service_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type describe_organizational_unit_errors() ::
          too_many_requests_exception()
          | service_exception()
          | organizational_unit_not_found_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type describe_policy_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | policy_not_found_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type describe_resource_policy_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | resource_policy_not_found_exception()
          | constraint_violation_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type describe_responsibility_transfer_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | responsibility_transfer_not_found_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type detach_policy_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | target_not_found_exception()
          | service_exception()
          | policy_not_found_exception()
          | policy_not_attached_exception()
          | policy_changes_in_progress_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type disable_aws_service_access_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type disable_policy_type_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | root_not_found_exception()
          | policy_type_not_enabled_exception()
          | policy_changes_in_progress_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type enable_all_features_errors() ::
          too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | handshake_constraint_violation_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type enable_aws_service_access_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type enable_policy_type_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | root_not_found_exception()
          | policy_type_not_available_for_organization_exception()
          | policy_type_already_enabled_exception()
          | policy_changes_in_progress_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type invite_account_to_organization_errors() ::
          too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | handshake_constraint_violation_exception()
          | finalizing_organization_exception()
          | duplicate_handshake_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | account_owner_not_verified_exception()
          | access_denied_exception()

  @type invite_organization_to_transfer_responsibility_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | handshake_constraint_violation_exception()
          | duplicate_handshake_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type leave_organization_errors() ::
          too_many_requests_exception()
          | service_exception()
          | master_cannot_leave_organization_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | account_not_found_exception()
          | access_denied_exception()

  @type list_accounts_errors() ::
          too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_accounts_for_parent_errors() ::
          too_many_requests_exception()
          | service_exception()
          | parent_not_found_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_accounts_with_invalid_effective_policy_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | effective_policy_not_found_exception()
          | constraint_violation_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_aws_service_access_for_organization_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_children_errors() ::
          too_many_requests_exception()
          | service_exception()
          | parent_not_found_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_create_account_status_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_delegated_administrators_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_delegated_services_for_account_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | aws_organizations_not_in_use_exception()
          | account_not_registered_exception()
          | account_not_found_exception()
          | access_denied_exception()

  @type list_effective_policy_validation_errors_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | effective_policy_not_found_exception()
          | constraint_violation_exception()
          | aws_organizations_not_in_use_exception()
          | account_not_found_exception()
          | access_denied_exception()

  @type list_handshakes_for_account_errors() ::
          too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | concurrent_modification_exception()
          | access_denied_exception()

  @type list_handshakes_for_organization_errors() ::
          too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_inbound_responsibility_transfers_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | responsibility_transfer_not_found_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_organizational_units_for_parent_errors() ::
          too_many_requests_exception()
          | service_exception()
          | parent_not_found_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_outbound_responsibility_transfers_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_parents_errors() ::
          too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | child_not_found_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_policies_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_policies_for_target_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | target_not_found_exception()
          | service_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_roots_errors() ::
          too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_tags_for_resource_errors() ::
          too_many_requests_exception()
          | target_not_found_exception()
          | service_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type list_targets_for_policy_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | policy_not_found_exception()
          | invalid_input_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type move_account_errors() ::
          too_many_requests_exception()
          | source_parent_not_found_exception()
          | service_exception()
          | invalid_input_exception()
          | duplicate_account_exception()
          | destination_parent_not_found_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | account_not_found_exception()
          | access_denied_exception()

  @type put_resource_policy_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type register_delegated_administrator_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | account_not_found_exception()
          | account_already_registered_exception()
          | access_denied_exception()

  @type remove_account_from_organization_errors() ::
          too_many_requests_exception()
          | service_exception()
          | master_cannot_leave_organization_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | account_not_found_exception()
          | access_denied_exception()

  @type resend_one_time_passcode_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | one_time_passcode_resend_cooldown_exception()
          | invalid_input_exception()
          | handshake_not_found_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | access_denied_exception()

  @type tag_resource_errors() ::
          too_many_requests_exception()
          | target_not_found_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type terminate_responsibility_transfer_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | responsibility_transfer_not_found_exception()
          | responsibility_transfer_already_in_status_exception()
          | invalid_responsibility_transfer_transition_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type untag_resource_errors() ::
          too_many_requests_exception()
          | target_not_found_exception()
          | service_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type update_organizational_unit_errors() ::
          too_many_requests_exception()
          | service_exception()
          | organizational_unit_not_found_exception()
          | invalid_input_exception()
          | duplicate_organizational_unit_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type update_policy_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | policy_not_found_exception()
          | policy_changes_in_progress_exception()
          | malformed_policy_document_exception()
          | invalid_input_exception()
          | duplicate_policy_exception()
          | constraint_violation_exception()
          | concurrent_modification_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  @type update_responsibility_transfer_errors() ::
          unsupported_api_endpoint_exception()
          | too_many_requests_exception()
          | service_exception()
          | responsibility_transfer_not_found_exception()
          | invalid_input_exception()
          | constraint_violation_exception()
          | aws_organizations_not_in_use_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2016-11-28",
      content_type: "application/x-amz-json-1.1",
      credential_scope: "us-east-1",
      endpoint_prefix: "organizations",
      global?: true,
      hostname: "organizations.us-east-1.amazonaws.com",
      protocol: "json",
      service_id: "Organizations",
      signature_version: "v4",
      signing_name: "organizations",
      target_prefix: "AWSOrganizationsV20161128"
    }
  end

  @doc """
  Accepts a handshake by sending an `ACCEPTED` response to the sender.

  You
  can view accepted handshakes in API responses for 30 days before they are
  deleted.

  **Only the management account can accept the following
  handshakes**:

    *
  Enable all features final confirmation
  (`APPROVE_ALL_FEATURES`)

    *
  Billing transfer (`TRANSFER_RESPONSIBILITY`)

  For more information, see [Enabling all features](https://docs.aws.amazon.com/organizations/latest/userguide/manage-begin-all-features-standard-migration.html#manage-approve-all-features-invite)
  and [Responding to a billing transfer invitation](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_transfer_billing-respond-invitation.html)
  in the
  *Organizations User Guide*.

  **Only a member account can accept the following
  handshakes**:

    *
  Invitation to join (`INVITE`)

    *
  Approve all features request (`ENABLE_ALL_FEATURES`)

  For more information, see [Responding to invitations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_accept-decline-invite.html)
  and [Enabling all features](https://docs.aws.amazon.com/organizations/latest/userguide/manage-begin-all-features-standard-migration.html#manage-approve-all-features-invite)
  in the *Organizations User Guide*.

  Some invitation handshakes require a one-time passcode to join an organization.
  For
  these invitations, the handshake's `Resources` includes a
  `VERIFICATION_METHOD` entry with the value `ONE_TIME_PASSCODE`,
  and we send a one-time passcode to the primary email address of the invited
  account.
  To accept the invitation, specify the passcode in the `OneTimePasscode`
  parameter. A passcode is valid for 15 minutes. To get a new passcode, call
  `ResendOneTimePasscode`.

  When a handshake is accepted, Organizations logs membership events in
  CloudTrail, available
  only in the management account's event history. If the account was standalone
  and joined
  a new organization, an `AccountJoinedOrganization` event is logged with
  `joinedMethod:INVITED` and `joinedTime` fields. If the account
  departed one organization and joined another, both an
  `AccountDepartedOrganization` event with `departureMethod:LEFT`
  and `departureTime` and an `AccountJoinedOrganization` event with
  `joinedMethod:INVITED` and `joinedTime` are logged in their
  respective management accounts.

  When a billing transfer (`TRANSFER_RESPONSIBILITY`) handshake is accepted,
  Organizations publishes a `ResponsibilityTransferAccepted` service event to
  CloudTrail.
  Each affected account receives this event, including upstream participants such
  as
  distributors in a chained transfer. For an example log entry, see [Example log entries:
  AcceptResponsibilityTransfer](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_cloudtrail-integration.html#Log-entries-accept-responsibility-transfer)
  in the
  *Organizations User Guide*.
  """
  @spec accept_handshake(map(), accept_handshake_request(), list()) ::
          {:ok, accept_handshake_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, accept_handshake_errors()}
  def accept_handshake(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AcceptHandshake", input, options)
  end

  @doc """
  Attaches a policy to a root, an organizational unit (OU), or an individual
  account.

  How the policy affects accounts depends on the type of policy. Refer to the
  *Organizations User Guide* for information about each policy type:

    *

  [SERVICE_CONTROL_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scp.html) 

    *

  [RESOURCE_CONTROL_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_rcps.html)

    *

  [DECLARATIVE_POLICY_EC2](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html) 

    *

  [BACKUP_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html)

    *

  [TAG_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html) 

    *

  [CHATBOT_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html)

    *

  [AISERVICES_OPT_OUT_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html) 

    *

  [SECURITYHUB_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html)

    *

  [UPGRADE_ROLLOUT_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html) 

    *

  [INSPECTOR_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html)

    *

  [BEDROCK_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html) 

    *

  [S3_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html)

    *

  [NETWORK_SECURITY_DIRECTOR_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html) 

    *

  [GUARDDUTY_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_guardduty.html)

    *

  [SECURITYHUB_CSPM_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub_cspm.html)

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec attach_policy(map(), attach_policy_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, attach_policy_errors()}
  def attach_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AttachPolicy", input, options)
  end

  @doc """
  Cancels a `Handshake`.

  Only the account that sent a handshake can call this operation. The recipient of
  the handshake can't cancel it, but can use `DeclineHandshake` to decline. After
  a handshake is canceled, the
  recipient can no longer respond to the handshake.

  You can view canceled handshakes in API responses for 30 days before they are
  deleted.
  """
  @spec cancel_handshake(map(), cancel_handshake_request(), list()) ::
          {:ok, cancel_handshake_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_handshake_errors()}
  def cancel_handshake(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CancelHandshake", input, options)
  end

  @doc """
  Closes an Amazon Web Services member account within an organization.

  You can close an account when
  [all features are enabled
  ](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html).
  You can't close the management account with this API.
  This is an asynchronous request that Amazon Web Services performs in the
  background. Because
  `CloseAccount` operates asynchronously, it can return a successful
  completion message even though account closure might still be in progress. You
  need to
  wait a few minutes before the account is fully closed. To check the status of
  the
  request, do one of the following:

    *
  Use the `AccountId` that you sent in the `CloseAccount`
  request to provide as a parameter to the `DescribeAccount`
  operation.

  While the close account request is in progress, Account status will indicate
  PENDING_CLOSURE. When the close account request completes, the status will
  change to SUSPENDED.

    *
  Check the CloudTrail log for the `CloseAccountResult` event that gets
  published after the account closes successfully. For information on using
  CloudTrail
  with Organizations, see [Logging and monitoring in Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html#orgs_cloudtrail-integration)
  in the
  *Organizations User Guide*.

    
  Resources remaining within the account after closing will be automatically
  deleted after 90 days. During this 90-day period,
  the resources won't be available unless you contact Amazon Web Services Support
  to reopen the account. After 90 days, you can't reopen an account.
  You might still receive a [bill after account closure](https://repost.aws/knowledge-center/closed-account-bill).

    
  Within a rolling 30 day period you can close the higher of either 250 or 20% of
  the member accounts in your organization,
  up to a maximum of 1,000. This quota is not bound by a calendar month, but
  starts when you close an account. After you reach this limit, you can't
  close additional accounts. For more information, see [Closing a member account in your
  organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_close.html)
  and [Quotas for Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_reference_limits.html)
  in the *Organizations User Guide*.

    
  To reinstate a closed account, contact Amazon Web Services Support within the
  90-day
  grace period while the account is in SUSPENDED status.

    
  If the Amazon Web Services account you attempt to close is linked to an Amazon
  Web Services GovCloud
  (US) account, the `CloseAccount` request will close both
  accounts. To learn important pre-closure details, see [
  Closing an Amazon Web Services GovCloud (US)
  account](https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/Closing-govcloud-account.html)
  in the *
  Amazon Web Services GovCloud User Guide*.

  After the permanent termination of the account after the 90-day waiting period,
  Organizations logs a membership event in CloudTrail. The event is an
  `AccountDepartedOrganization` event with
  `departureMethod:CLEANED` and `departureTime`. This event is
  available only in the management account's event history.
  """
  @spec close_account(map(), close_account_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, close_account_errors()}
  def close_account(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CloseAccount", input, options)
  end

  @doc """
  Creates an Amazon Web Services account that is automatically a member of the
  organization whose
  credentials made the request.

  This is an asynchronous request that Amazon Web Services performs in the
  background. Because `CreateAccount` operates asynchronously, it can return a
  successful completion message even though account initialization might still be
  in
  progress. You might need to wait a few minutes before you can successfully
  access the
  account. To check the status of the request, do one of the following:

    *
  Use the `Id` value of the `CreateAccountStatus` response
  element from this operation to provide as a parameter to the
  `DescribeCreateAccountStatus` operation.

    *
  Check the CloudTrail log for the `CreateAccountResult` event. For
  information on using CloudTrail with Organizations, see [Logging and monitoring in
  Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html#orgs_cloudtrail-integration)
  in the
  *Organizations User Guide*.

  Additionally, the `AccountJoinedOrganization` event is logged in CloudTrail and
  is available only in the management account's event history. This event includes
  `joinedMethod:Created` and `joinedTime` fields to provide context
  on how and when the account joined the organization.

  The user who calls the API to create an account must have the
  `organizations:CreateAccount` permission. If you enabled all features in
  the organization, Organizations creates the required service-linked role named
  `AWSServiceRoleForOrganizations`. For more information, see [Organizations and service-linked
  roles](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html#orgs_integrate_services-using_slrs)
  in the
  *Organizations User Guide*.

  If the request includes tags, then the requester must have the
  `organizations:TagResource` permission.

  Organizations preconfigures the new member account with a role (named
  `OrganizationAccountAccessRole` by default) that grants users in the
  management account administrator permissions in the new member account.
  Principals in
  the management account can assume the role. Organizations clones the company
  name and address
  information for the new account from the organization's management account.

  You can only call this operation from the management account.

  For more information about creating accounts, see [Creating a member account in your
  organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_create.html)
  in the
  *Organizations User Guide*.

    
  When you create an account in an organization using the Organizations console,
  API, or CLI commands, the information required for the account to operate
  as a standalone account, such as a payment method is
  *not* automatically collected. If you must remove an
  account from your organization later, you can do so only after you provide
  the missing information. For more information, see [Considerations before removing an account from an
  organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html)
  in the *Organizations User Guide*.

    
  If you get an exception that indicates that you exceeded your account
  limits for the organization, contact [Amazon Web Services Support](https://console.aws.amazon.com/support/home#/).

    
  If you get an exception that indicates that the operation failed because
  your organization is still initializing, wait one hour and then try again.
  If the error persists, contact [Amazon Web Services Support](https://console.aws.amazon.com/support/home#/).

    
  It isn't recommended to use `CreateAccount` to create multiple
  temporary accounts, and using the `CreateAccount` API to close
  accounts is subject to a 30-day usage quota. For information on the
  requirements and process for closing an account, see [Closing a member account in your
  organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_close.html)
  in the
  *Organizations User Guide*.

  When you create a member account with this operation, you can choose whether to
  create the account with the **IAM User and Role Access to
  Billing Information** switch enabled. If you enable it, IAM users and
  roles that have appropriate permissions can view billing information for the
  account. If you disable it, only the account root user can access billing
  information. For information about how to disable this switch for an account,
  see
  [Granting access to your billing information and
  tools](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/control-access-billing.html#grantaccess).
  """
  @spec create_account(map(), create_account_request(), list()) ::
          {:ok, create_account_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_account_errors()}
  def create_account(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateAccount", input, options)
  end

  @doc """
  This action is available if all of the following are true:

    *
  You're authorized to create accounts in the Amazon Web Services GovCloud (US)
  Region.

  For
  more information on the Amazon Web Services GovCloud (US) Region, see the [
  *Amazon Web Services GovCloud User
  Guide*.](https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/welcome.html)

    *
  You already have an account in the Amazon Web Services GovCloud (US) Region that
  is paired
  with a management account of an organization in the commercial Region.

    *
  You call this action from the management account of your organization in the
  commercial Region.

    *
  You have the `organizations:CreateGovCloudAccount` permission.

  Organizations automatically creates the required service-linked role named
  `AWSServiceRoleForOrganizations`. For more information, see [Organizations and service-linked
  roles](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html#orgs_integrate_services-using_slrs)
  in the
  *Organizations User Guide*.

  Amazon Web Services automatically enables CloudTrail for Amazon Web Services
  GovCloud (US) accounts, but you should also
  do the following:

    *
  Verify that CloudTrail is enabled to store logs.

    *
  Create an Amazon S3 bucket for CloudTrail log storage.

  For more information, see [Verifying CloudTrail Is Enabled](https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/verifying-cloudtrail.html)
  in the *Amazon Web Services GovCloud User Guide*.

  If the request includes tags, then the requester must have the
  `organizations:TagResource` permission. The tags are attached to the
  commercial account associated with the GovCloud account, rather than the
  GovCloud
  account itself. To add tags to the GovCloud account, call the `TagResource`
  operation in the GovCloud Region after the new GovCloud
  account exists.

  You call this action from the management account of your organization in the
  commercial Region to create a standalone Amazon Web Services account in the
  Amazon Web Services GovCloud (US)
  Region. After the account is created, the management account of an organization
  in the
  Amazon Web Services GovCloud (US) Region can invite it to that organization. For
  more information on
  inviting standalone accounts in the Amazon Web Services GovCloud (US) to join an
  organization, see
  [Organizations](https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/govcloud-organizations.html) in the
  *Amazon Web Services GovCloud User Guide*.

  Calling `CreateGovCloudAccount` is an asynchronous request that Amazon Web
  Services
  performs in the background. Because `CreateGovCloudAccount` operates
  asynchronously, it can return a successful completion message even though
  account
  initialization might still be in progress. You might need to wait a few minutes
  before
  you can successfully access the account. To check the status of the request, do
  one of
  the following:

    *
  Use the `Id` response element from this operation to
  provide as a parameter to the `DescribeCreateAccountStatus`
  operation.

    *
  Check the CloudTrail log for the `CreateAccountResult` event. For
  information on using CloudTrail with Organizations, see [Logging and
  monitoring in
  Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html)
  in the
  *Organizations User Guide*.

  Additionally, the `AccountJoinedOrganization` event is logged in CloudTrail and
  is available only in the management account's event history only for the linked
  commercial account. This event includes `joinedMethod:Created` and
  `joinedTime` fields to provide context on how and when the account joined
  the organization.

  When you call the `CreateGovCloudAccount` action, you create two accounts:
  a standalone account in the Amazon Web Services GovCloud (US) Region and an
  associated account in the
  commercial Region for billing and support purposes. The account in the
  commercial Region
  is automatically a member of the organization whose credentials made the
  request. Both
  accounts are associated with the same email address.

  A role is created in the new account in the commercial Region that allows the
  management account in the organization in the commercial Region to assume it. An
  Amazon Web Services
  GovCloud (US) account is then created and associated with the commercial account
  that
  you just created. A role is also created in the new Amazon Web Services GovCloud
  (US) account that can
  be assumed by the Amazon Web Services GovCloud (US) account that is associated
  with the management
  account of the commercial organization. For more information and to view a
  diagram that
  explains how account access works, see
  [Organizations](https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/govcloud-organizations.html) in the
  *Amazon Web Services GovCloud User Guide*.

  For more information about creating accounts, see [Creating
  a member account in your
  organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_create.html)
  in the
  *Organizations User Guide*.

    
  When you create an account in an organization using the Organizations console,
  API, or CLI commands, the information required for the account to operate as
  a standalone account is *not* automatically collected.
  This includes a payment method and signing the end user license agreement
  (EULA). If you must remove an account from your organization later, you can
  do so only after you provide the missing information. For more information,
  see [Considerations before removing an account from an organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html)
  in the *Organizations User Guide*.

    
  If you get an exception that indicates that you exceeded your account
  limits for the organization, contact [Amazon Web Services Support](https://console.aws.amazon.com/support/home#/).

    
  If you get an exception that indicates that the operation failed because
  your organization is still initializing, wait one hour and then try again.
  If the error persists, contact [Amazon Web Services Support](https://console.aws.amazon.com/support/home#/).

    
  Using `CreateGovCloudAccount` to create multiple temporary
  accounts isn't recommended. You can only close an account from the Amazon Web
  Services
  Billing and Cost Management console, and you must be signed in as the root user.
  For information on
  the requirements and process for closing an account, see [Closing a member account in your
  organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_close.html)
  in the
  *Organizations User Guide*.

  When you create a member account with this operation, you can choose whether to
  create the account with the **IAM User and Role Access to
  Billing Information** switch enabled. If you enable it, IAM users and
  roles that have appropriate permissions can view billing information for the
  account. If you disable it, only the account root user can access billing
  information. For information about how to disable this switch for an account,
  see
  [Granting access to your billing information and
  tools](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/grantaccess.html).
  """
  @spec create_gov_cloud_account(map(), create_gov_cloud_account_request(), list()) ::
          {:ok, create_gov_cloud_account_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_gov_cloud_account_errors()}
  def create_gov_cloud_account(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateGovCloudAccount", input, options)
  end

  @doc """
  Creates an Amazon Web Services organization.

  The account whose user is calling the
  `CreateOrganization` operation automatically becomes the [management account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
  of the new organization.

  This operation must be called using credentials from the account that is to
  become the
  new organization's management account. The principal must also have the relevant
  IAM
  permissions.

  By default (or if you set the `FeatureSet` parameter to `ALL`),
  the new organization is created with all features enabled and service control
  policies
  automatically enabled in the root. If you instead choose to create the
  organization
  supporting only the consolidated billing features by setting the `FeatureSet`
  parameter to `CONSOLIDATED_BILLING`, no policy types are enabled by default
  and you can't use organization policies.

  The `AccountJoinedOrganization` event is logged in CloudTrail and
  is available only in the management account's event history. This event includes
  `joinedMethod:INVITED` and `joinedTime` fields to provide
  context on how and when the account joined the organization.
  """
  @spec create_organization(map(), create_organization_request(), list()) ::
          {:ok, create_organization_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_organization_errors()}
  def create_organization(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateOrganization", input, options)
  end

  @doc """
  Creates an organizational unit (OU) within a root or parent OU.

  An OU is a container
  for accounts that enables you to organize your accounts to apply policies
  according to
  your business requirements. The number of levels deep that you can nest OUs is
  dependent
  upon the policy types enabled for that root. For service control policies, the
  limit is
  five.

  For more information about OUs, see [Managing organizational units (OUs)](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_ous.html)
  in the
  *Organizations User Guide*.

  If the request includes tags, then the requester must have the
  `organizations:TagResource` permission.

  You can only call this operation from the management account.
  """
  @spec create_organizational_unit(map(), create_organizational_unit_request(), list()) ::
          {:ok, create_organizational_unit_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_organizational_unit_errors()}
  def create_organizational_unit(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateOrganizationalUnit", input, options)
  end

  @doc """
  Creates a policy of a specified type that you can attach to a root, an
  organizational
  unit (OU), or an individual Amazon Web Services account.

  For more information about policies and their use, see [Managing Organizations
  policies](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies.html).

  If the request includes tags, then the requester must have the
  `organizations:TagResource` permission.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec create_policy(map(), create_policy_request(), list()) ::
          {:ok, create_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_policy_errors()}
  def create_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreatePolicy", input, options)
  end

  @doc """
  Declines a `Handshake`.

  Only the account that receives a handshake can call this operation. The sender
  of the handshake can use `CancelHandshake` to
  cancel if the handshake hasn't yet been responded to.

  You can view canceled handshakes in API responses for 30 days before they are
  deleted.
  """
  @spec decline_handshake(map(), decline_handshake_request(), list()) ::
          {:ok, decline_handshake_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, decline_handshake_errors()}
  def decline_handshake(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeclineHandshake", input, options)
  end

  @doc """
  Deletes the organization.

  You can delete an organization only by using credentials
  from the management account. The organization must be empty of member accounts.

  When an organization is deleted, Organizations logs a membership event in
  CloudTrail. The
  event is an `AccountDepartedOrganization` event with
  `departureMethod:LEFT` and `departureTime`. This event is available
  only in the management account's event history.
  """
  @spec delete_organization(map(), %{}, list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_organization_errors()}
  def delete_organization(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteOrganization", input, options)
  end

  @doc """
  Deletes an organizational unit (OU) from a root or another OU.

  You must first remove
  all accounts and child OUs from the OU that you want to delete.

  You can only call this operation from the management account.
  """
  @spec delete_organizational_unit(map(), delete_organizational_unit_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_organizational_unit_errors()}
  def delete_organizational_unit(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteOrganizationalUnit", input, options)
  end

  @doc """
  Deletes the specified policy from your organization.

  Before you perform this
  operation, you must first detach the policy from all organizational units (OUs),
  roots,
  and accounts.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec delete_policy(map(), delete_policy_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_policy_errors()}
  def delete_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeletePolicy", input, options)
  end

  @doc """
  Deletes the resource policy from your organization.

  You can only call this operation from the management account.
  """
  @spec delete_resource_policy(map(), %{}, list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_resource_policy_errors()}
  def delete_resource_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteResourcePolicy", input, options)
  end

  @doc """
  Removes the specified member Amazon Web Services account as a delegated
  administrator for the
  specified Amazon Web Services service.

  Deregistering a delegated administrator can have unintended impacts on the
  functionality of the enabled Amazon Web Services service. See the documentation
  for the enabled
  service before you deregister a delegated administrator so that you understand
  any
  potential impacts.

  You can run this action only for Amazon Web Services services that support this
  feature. For a current list of services that support it, see the column
  *Supports
  Delegated Administrator* in the table at [Amazon Web Services Services that you can use with
  Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html)
  in the *Organizations User Guide.*

  You can only call this operation from the management account.
  """
  @spec deregister_delegated_administrator(
          map(),
          deregister_delegated_administrator_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, deregister_delegated_administrator_errors()}
  def deregister_delegated_administrator(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeregisterDelegatedAdministrator", input, options)
  end

  @doc """
  Retrieves Organizations-related information about the specified account.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec describe_account(map(), describe_account_request(), list()) ::
          {:ok, describe_account_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_account_errors()}
  def describe_account(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeAccount", input, options)
  end

  @doc """
  Retrieves the current status of an asynchronous request to create an account.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec describe_create_account_status(map(), describe_create_account_status_request(), list()) ::
          {:ok, describe_create_account_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_create_account_status_errors()}
  def describe_create_account_status(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeCreateAccountStatus", input, options)
  end

  @doc """
  Returns the contents of the effective policy for specified policy type and
  account.

  The effective policy is the aggregation of any policies of the specified type
  that the
  account inherits, plus any policy of that type that is directly attached to the
  account.

  This operation applies only to management policies. It does not apply to
  authorization
  policies: service control policies (SCPs) and resource control policies (RCPs).

  For more information about policy inheritance, see [Understanding management policy
  inheritance](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inheritance_mgmt.html)
  in the
  *Organizations User Guide*.

  You can call this operation from any account in a organization.
  """
  @spec describe_effective_policy(map(), describe_effective_policy_request(), list()) ::
          {:ok, describe_effective_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_effective_policy_errors()}
  def describe_effective_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeEffectivePolicy", input, options)
  end

  @doc """
  Returns details for a handshake.

  A handshake is the secure exchange of information
  between two Amazon Web Services accounts: a sender and a recipient.

  You can view `ACCEPTED`, `DECLINED`, or `CANCELED`
  handshakes in API Responses for 30 days before they are deleted.

  You can call this operation from any account in a organization.
  """
  @spec describe_handshake(map(), describe_handshake_request(), list()) ::
          {:ok, describe_handshake_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_handshake_errors()}
  def describe_handshake(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeHandshake", input, options)
  end

  @doc """
  Retrieves information about the organization that the user's account belongs
  to.

  You can call this operation from any account in a organization.

  Even if a policy type is shown as available in the organization, you can disable
  it separately at the root level with `DisablePolicyType`. Use `ListRoots` to see
  the status of policy types for a specified
  root.
  """
  @spec describe_organization(map(), %{}, list()) ::
          {:ok, describe_organization_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_organization_errors()}
  def describe_organization(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeOrganization", input, options)
  end

  @doc """
  Retrieves information about an organizational unit (OU).

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec describe_organizational_unit(map(), describe_organizational_unit_request(), list()) ::
          {:ok, describe_organizational_unit_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_organizational_unit_errors()}
  def describe_organizational_unit(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeOrganizationalUnit", input, options)
  end

  @doc """
  Retrieves information about a policy.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec describe_policy(map(), describe_policy_request(), list()) ::
          {:ok, describe_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_policy_errors()}
  def describe_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribePolicy", input, options)
  end

  @doc """
  Retrieves information about a resource policy.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec describe_resource_policy(map(), %{}, list()) ::
          {:ok, describe_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_resource_policy_errors()}
  def describe_resource_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeResourcePolicy", input, options)
  end

  @doc """
  Returns details for a transfer.

  A *transfer* is an arrangement
  between two management accounts where one account designates the other with
  specified
  responsibilities for their organization.
  """
  @spec describe_responsibility_transfer(
          map(),
          describe_responsibility_transfer_request(),
          list()
        ) ::
          {:ok, describe_responsibility_transfer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_responsibility_transfer_errors()}
  def describe_responsibility_transfer(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeResponsibilityTransfer", input, options)
  end

  @doc """
  Detaches a policy from a target root, organizational unit (OU), or account.

  If the policy being detached is a service control policy (SCP), the changes to
  permissions for Identity and Access Management (IAM) users and roles in affected
  accounts are
  immediate.

  Every root, OU, and account must have at least one SCP attached. If you want to
  replace the default `FullAWSAccess` policy with an SCP that limits the
  permissions that can be delegated, you must attach the replacement SCP before
  you can
  remove the default SCP. This is the authorization strategy of an "[allow list](https://docs.aws.amazon.com/organizations/latest/userguide/SCP_strategies.html#orgs_policies_allowlist)".
  If you instead attach a second SCP and
  leave the `FullAWSAccess` SCP still attached, and specify

  ```
  "Effect":
  "Deny"
  ```

  in the second SCP to override the `"Effect": "Allow"` in
  the `FullAWSAccess` policy (or any other attached SCP), you're using the
  authorization strategy of a "[deny list](https://docs.aws.amazon.com/organizations/latest/userguide/SCP_strategies.html#orgs_policies_denylist)".

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec detach_policy(map(), detach_policy_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, detach_policy_errors()}
  def detach_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DetachPolicy", input, options)
  end

  @doc """
  Disables the integration of an Amazon Web Services service (the service that is
  specified by
  `ServicePrincipal`) with Organizations.

  When you disable integration, the
  specified service no longer can create a [service-linked role](https://docs.aws.amazon.com/IAM/latest/UserGuide/using-service-linked-roles.html)
  in
  *new* accounts in your organization. This means the service can't
  perform operations on your behalf on any new accounts in your organization. The
  service
  can still perform operations in older accounts until the service completes its
  clean-up
  from Organizations.

  We **
  *strongly recommend*
  ** that
  you don't use this command to disable integration between Organizations and the
  specified
  Amazon Web Services service. Instead, use the console or commands that are
  provided by the
  specified service. This lets the trusted service perform any required
  initialization
  when enabling trusted access, such as creating any required resources and any
  required clean up of resources when disabling trusted access.

  For information about how to disable trusted service access to your organization
  using the trusted service, see the **Learn more** link
  under the **Supports Trusted Access** column at [Amazon Web Services services that you can use with
  Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html).
  on this page.

  If you disable access by using this command, it causes the following actions to
  occur:

    
  The service can no longer create a service-linked role in the accounts in
  your organization. This means that the service can't perform operations on
  your behalf on any new accounts in your organization. The service can still
  perform operations in older accounts until the service completes its
  clean-up from Organizations.

    
  The service can no longer perform tasks in the member accounts in the
  organization, unless those operations are explicitly permitted by the IAM
  policies that are attached to your roles. This includes any data aggregation
  from the member accounts to the management account, or to a delegated
  administrator account, where relevant.

    
  Some services detect this and clean up any remaining data or resources
  related to the integration, while other services stop accessing the
  organization but leave any historical data and configuration in place to
  support a possible re-enabling of the integration.

  Using the other service's console or commands to disable the integration ensures
  that the other service is aware that it can clean up any resources that are
  required
  only for the integration. How the service cleans up its resources in the
  organization's accounts depends on that service. For more information, see the
  documentation for the other Amazon Web Services service.

  After you perform the `DisableAWSServiceAccess` operation, the specified
  service can no longer perform operations in your organization's accounts

  For more information about integrating other services with Organizations,
  including the
  list of services that work with Organizations, see [Using Organizations with other Amazon Web Services
  services](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
  in the *Organizations User Guide*.

  You can only call this operation from the management account.
  """
  @spec disable_aws_service_access(map(), disable_aws_service_access_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disable_aws_service_access_errors()}
  def disable_aws_service_access(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DisableAWSServiceAccess", input, options)
  end

  @doc """
  Disables an organizational policy type in a root.

  A policy of a certain type can be
  attached to entities in a root only if that type is enabled in the root. After
  you
  perform this operation, you no longer can attach policies of the specified type
  to that
  root or to any organizational unit (OU) or account in that root. You can undo
  this by
  using the `EnablePolicyType` operation.

  This is an asynchronous request that Amazon Web Services performs in the
  background. If you disable
  a policy type for a root, it still appears enabled for the organization if [all features](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html)
  are enabled for the organization. Amazon Web Services recommends that you
  first use `ListRoots` to see the status of policy types for a specified
  root, and then use this operation.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.

  To view the status of available policy types in the organization, use
  `ListRoots`.
  """
  @spec disable_policy_type(map(), disable_policy_type_request(), list()) ::
          {:ok, disable_policy_type_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disable_policy_type_errors()}
  def disable_policy_type(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DisablePolicyType", input, options)
  end

  @doc """
  Enables all features in an organization.

  This enables the use of organization policies
  that can restrict the services and actions that can be called in each account.
  Until you
  enable all features, you have access only to consolidated billing, and you can't
  use any
  of the advanced account administration features that Organizations supports. For
  more
  information, see [Enabling all features in your organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html)
  in the
  *Organizations User Guide*.

  This operation is required only for organizations that were created explicitly
  with only the consolidated billing features enabled. Calling this operation
  sends a
  handshake to every invited account in the organization. The feature set change
  can
  be finalized and the additional features enabled only after all administrators
  in
  the invited accounts approve the change by accepting the handshake.

  After you enable all features, you can separately enable or disable individual
  policy
  types in a root using `EnablePolicyType` and `DisablePolicyType`. To see the
  status of policy types in a root, use
  `ListRoots`.

  After all invited member accounts accept the handshake, you finalize the feature
  set
  change by accepting the handshake that contains

  ```
  "Action":
  "ENABLE_ALL_FEATURES"
  ```

  . This completes the change.

  After you enable all features in your organization, the management account in
  the
  organization can apply policies on all member accounts. These policies can
  restrict what
  users and even administrators in those accounts can do. The management account
  can apply
  policies that prevent accounts from leaving the organization. Ensure that your
  account
  administrators are aware of this.

  You can only call this operation from the management account.
  """
  @spec enable_all_features(map(), enable_all_features_request(), list()) ::
          {:ok, enable_all_features_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, enable_all_features_errors()}
  def enable_all_features(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "EnableAllFeatures", input, options)
  end

  @doc """
  Provides an Amazon Web Services service (the service that is specified by
  `ServicePrincipal`) with permissions to view the structure of an
  organization, create a [service-linked role](https://docs.aws.amazon.com/IAM/latest/UserGuide/using-service-linked-roles.html)
  in
  all the accounts in the organization, and allow the service to perform
  operations on
  behalf of the organization and its accounts.

  Establishing these permissions can be a
  first step in enabling the integration of an Amazon Web Services service with
  Organizations.

  We recommend that you enable integration between Organizations and the specified
  Amazon Web Services
  service by using the console or commands that are provided by the specified
  service.
  Doing so ensures that the service is aware that it can create the resources that
  are
  required for the integration. How the service creates those resources in the
  organization's accounts depends on that service. For more information, see the
  documentation for the other Amazon Web Services service.

  For more information about enabling services to integrate with Organizations,
  see [Using Organizations with other Amazon Web Services
  services](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
  in the
  *Organizations User Guide*.

  You can only call this operation from the management account.
  """
  @spec enable_aws_service_access(map(), enable_aws_service_access_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, enable_aws_service_access_errors()}
  def enable_aws_service_access(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "EnableAWSServiceAccess", input, options)
  end

  @doc """
  Enables a policy type in a root.

  After you enable a policy type in a root, you can
  attach policies of that type to the root, any organizational unit (OU), or
  account in
  that root. You can undo this by using the `DisablePolicyType`
  operation.

  This is an asynchronous request that Amazon Web Services performs in the
  background. Amazon Web Services
  recommends that you first use `ListRoots` to see the status of policy
  types for a specified root, and then use this operation.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.

  You can enable a policy type in a root only if that policy type is available in
  the
  organization. To view the status of available policy types in the organization,
  use
  `ListRoots`.
  """
  @spec enable_policy_type(map(), enable_policy_type_request(), list()) ::
          {:ok, enable_policy_type_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, enable_policy_type_errors()}
  def enable_policy_type(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "EnablePolicyType", input, options)
  end

  @doc """
  Sends an invitation to another account to join your organization as a member
  account.

  Organizations sends email on your behalf to the email address that is associated
  with the
  other account's owner. The invitation is implemented as a `Handshake`
  whose details are in the response.

  If you receive an exception that indicates that you exceeded your account limits
  for the organization or that the operation failed because your organization is
  still
  initializing, wait one hour and then try again. If the error persists after an
  hour,
  contact [Amazon Web Services Support](https://console.aws.amazon.com/support/home#/).

  If the request includes tags, then the requester must have the
  `organizations:TagResource` permission.

  You can only call this operation from the management account.
  """
  @spec invite_account_to_organization(map(), invite_account_to_organization_request(), list()) ::
          {:ok, invite_account_to_organization_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, invite_account_to_organization_errors()}
  def invite_account_to_organization(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "InviteAccountToOrganization", input, options)
  end

  @doc """
  Sends an invitation to another organization's management account to designate
  your
  account with the specified responsibilities for their organization.

  The invitation is
  implemented as a `Handshake` whose details are in the response.

  You can only call this operation from the management account.
  """
  @spec invite_organization_to_transfer_responsibility(
          map(),
          invite_organization_to_transfer_responsibility_request(),
          list()
        ) ::
          {:ok, invite_organization_to_transfer_responsibility_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, invite_organization_to_transfer_responsibility_errors()}
  def invite_organization_to_transfer_responsibility(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(
      client,
      meta,
      "InviteOrganizationToTransferResponsibility",
      input,
      options
    )
  end

  @doc """
  Removes a member account from its parent organization.

  This version of the operation
  is performed by the account that wants to leave. To remove a member account as a
  user in
  the management account, use `RemoveAccountFromOrganization`
  instead.

  You can only call from operation from a member account.

  When an account leaves an organization, Organizations logs a membership event in
  CloudTrail. The event is an `AccountDepartedOrganization` event with
  `departureMethod:LEFT` and `departureTime`. This event is available
  only in the management account's event history.

    
  The management account in an organization with all features enabled can
  set service control policies (SCPs) that can restrict what administrators of
  member accounts can do. This includes preventing them from successfully
  calling `LeaveOrganization` and leaving the organization.

    
  You can leave an organization as a member account only if the account is
  configured with the information required to operate as a standalone account.
  When you create an account in an organization using the Organizations console,
  API, or CLI commands, the information required of standalone accounts is
  *not* automatically collected. For each account that
  you want to make standalone, you must perform the following steps. If any of
  the steps are already completed for this account, that step doesn't
  appear.

      
  Choose a support plan

      
  Provide and verify the required contact information

      
  Provide a current payment method

  Amazon Web Services uses the payment method to charge for any billable (not free
  tier)
  Amazon Web Services activity that occurs while the account isn't attached to an
  organization. For more information, see [Considerations before removing an account from an
  organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html)
  in the *Organizations User Guide*.

    
  The account that you want to leave must not be a delegated administrator
  account for any Amazon Web Services service enabled for your organization. If
  the account
  is a delegated administrator, you must first change the delegated
  administrator account to another account that is remaining in the
  organization.

    
  After the account leaves the organization, all tags that were attached to
  the account object in the organization are deleted. Amazon Web Services accounts
  outside
  of an organization do not support tags.

    
  A newly created account has a waiting period before it can be removed from
  its organization. You must wait until at least four days after the account
  was created. Invited accounts aren't subject to this waiting period.

    
  If you are using an organization principal to call
  `LeaveOrganization` across multiple accounts, you can only do
  this up to 5 accounts per second in a single organization.
  """
  @spec leave_organization(map(), %{}, list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, leave_organization_errors()}
  def leave_organization(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "LeaveOrganization", input, options)
  end

  @doc """
  Lists all the accounts in the organization.

  To request only the accounts in a
  specified root or organizational unit (OU), use the `ListAccountsForParent`
  operation instead.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_accounts(map(), list_accounts_request(), list()) ::
          {:ok, list_accounts_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_accounts_errors()}
  def list_accounts(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListAccounts", input, options)
  end

  @doc """
  Lists the accounts in an organization that are contained by the specified target
  root
  or organizational unit (OU).

  If you specify the root, you get a list of all the accounts
  that aren't in any OU. If you specify an OU, you get a list of all the accounts
  in only
  that OU and not in any child OUs. To get a list of all accounts in the
  organization, use
  the `ListAccounts` operation.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_accounts_for_parent(map(), list_accounts_for_parent_request(), list()) ::
          {:ok, list_accounts_for_parent_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_accounts_for_parent_errors()}
  def list_accounts_for_parent(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListAccountsForParent", input, options)
  end

  @doc """
  Lists all the accounts in an organization that have invalid effective policies.

  An
  *invalid effective policy* is an [effective policy](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_effective.html)
  that fails validation checks, resulting in the effective policy not
  being fully enforced on all the intended accounts within an organization.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_accounts_with_invalid_effective_policy(
          map(),
          list_accounts_with_invalid_effective_policy_request(),
          list()
        ) ::
          {:ok, list_accounts_with_invalid_effective_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_accounts_with_invalid_effective_policy_errors()}
  def list_accounts_with_invalid_effective_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListAccountsWithInvalidEffectivePolicy", input, options)
  end

  @doc """
  Returns a list of the Amazon Web Services services that you enabled to integrate
  with your
  organization.

  After a service on this list creates the resources that it requires for
  the integration, it can perform operations on your organization and its
  accounts.

  For more information about integrating other services with Organizations,
  including the
  list of services that currently work with Organizations, see [Using Organizations with other Amazon Web Services
  services](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
  in the *Organizations User Guide*.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_aws_service_access_for_organization(
          map(),
          list_aws_service_access_for_organization_request(),
          list()
        ) ::
          {:ok, list_aws_service_access_for_organization_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_aws_service_access_for_organization_errors()}
  def list_aws_service_access_for_organization(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListAWSServiceAccessForOrganization", input, options)
  end

  @doc """
  Lists all of the organizational units (OUs) or accounts that are contained in
  the
  specified parent OU or root.

  This operation, along with `ListParents`
  enables you to traverse the tree structure that makes up this root.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_children(map(), list_children_request(), list()) ::
          {:ok, list_children_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_children_errors()}
  def list_children(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListChildren", input, options)
  end

  @doc """
  Lists the account creation requests that match the specified status that is
  currently
  being tracked for the organization.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_create_account_status(map(), list_create_account_status_request(), list()) ::
          {:ok, list_create_account_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_create_account_status_errors()}
  def list_create_account_status(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListCreateAccountStatus", input, options)
  end

  @doc """
  Lists the Amazon Web Services accounts that are designated as delegated
  administrators in this
  organization.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_delegated_administrators(map(), list_delegated_administrators_request(), list()) ::
          {:ok, list_delegated_administrators_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_delegated_administrators_errors()}
  def list_delegated_administrators(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListDelegatedAdministrators", input, options)
  end

  @doc """
  List the Amazon Web Services services for which the specified account is a
  delegated
  administrator.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_delegated_services_for_account(
          map(),
          list_delegated_services_for_account_request(),
          list()
        ) ::
          {:ok, list_delegated_services_for_account_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_delegated_services_for_account_errors()}
  def list_delegated_services_for_account(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListDelegatedServicesForAccount", input, options)
  end

  @doc """
  Lists all the validation errors on an [effective policy](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_effective.html)
  for a specified account and policy type.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_effective_policy_validation_errors(
          map(),
          list_effective_policy_validation_errors_request(),
          list()
        ) ::
          {:ok, list_effective_policy_validation_errors_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_effective_policy_validation_errors_errors()}
  def list_effective_policy_validation_errors(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListEffectivePolicyValidationErrors", input, options)
  end

  @doc """
  Lists the recent handshakes that you have received.

  You can view `CANCELED`, `ACCEPTED`, `DECLINED`, or
  `EXPIRED` handshakes in API responses for 30 days before they are
  deleted.

  You can call this operation from any account in a organization.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.
  """
  @spec list_handshakes_for_account(map(), list_handshakes_for_account_request(), list()) ::
          {:ok, list_handshakes_for_account_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_handshakes_for_account_errors()}
  def list_handshakes_for_account(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListHandshakesForAccount", input, options)
  end

  @doc """
  Lists the recent handshakes that you have sent.

  You can view `CANCELED`, `ACCEPTED`, `DECLINED`, or
  `EXPIRED` handshakes in API responses for 30 days before they are
  deleted.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.
  """
  @spec list_handshakes_for_organization(
          map(),
          list_handshakes_for_organization_request(),
          list()
        ) ::
          {:ok, list_handshakes_for_organization_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_handshakes_for_organization_errors()}
  def list_handshakes_for_organization(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListHandshakesForOrganization", input, options)
  end

  @doc """
  Lists transfers that allow you to manage the specified responsibilities for
  another
  organization.

  This operation returns both transfer invitations and transfers.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.
  """
  @spec list_inbound_responsibility_transfers(
          map(),
          list_inbound_responsibility_transfers_request(),
          list()
        ) ::
          {:ok, list_inbound_responsibility_transfers_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_inbound_responsibility_transfers_errors()}
  def list_inbound_responsibility_transfers(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListInboundResponsibilityTransfers", input, options)
  end

  @doc """
  Lists the organizational units (OUs) in a parent organizational unit or root.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_organizational_units_for_parent(
          map(),
          list_organizational_units_for_parent_request(),
          list()
        ) ::
          {:ok, list_organizational_units_for_parent_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_organizational_units_for_parent_errors()}
  def list_organizational_units_for_parent(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListOrganizationalUnitsForParent", input, options)
  end

  @doc """
  Lists transfers that allow an account outside your organization to manage the
  specified responsibilities for your organization.

  This operation returns both transfer
  invitations and transfers.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.
  """
  @spec list_outbound_responsibility_transfers(
          map(),
          list_outbound_responsibility_transfers_request(),
          list()
        ) ::
          {:ok, list_outbound_responsibility_transfers_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_outbound_responsibility_transfers_errors()}
  def list_outbound_responsibility_transfers(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListOutboundResponsibilityTransfers", input, options)
  end

  @doc """
  Lists the root or organizational units (OUs) that serve as the immediate parent
  of the
  specified child OU or account.

  This operation, along with `ListChildren`
  enables you to traverse the tree structure that makes up this root.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.

  In the current release, a child can have only a single parent.
  """
  @spec list_parents(map(), list_parents_request(), list()) ::
          {:ok, list_parents_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_parents_errors()}
  def list_parents(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListParents", input, options)
  end

  @doc """
  Retrieves the list of all policies in an organization of a specified type.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_policies(map(), list_policies_request(), list()) ::
          {:ok, list_policies_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_policies_errors()}
  def list_policies(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListPolicies", input, options)
  end

  @doc """
  Lists the policies that are directly attached to the specified target root,
  organizational unit (OU), or account.

  You must specify the policy type that you want
  included in the returned list.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_policies_for_target(map(), list_policies_for_target_request(), list()) ::
          {:ok, list_policies_for_target_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_policies_for_target_errors()}
  def list_policies_for_target(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListPoliciesForTarget", input, options)
  end

  @doc """
  Lists the roots that are defined in the current organization.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.

  Policy types can be enabled and disabled in roots. This is distinct from whether
  they're available in the organization. When you enable all features, you make
  policy
  types available for use in that organization. Individual policy types can then
  be
  enabled and disabled in a root. To see the availability of a policy type in an
  organization, use `DescribeOrganization`.
  """
  @spec list_roots(map(), list_roots_request(), list()) ::
          {:ok, list_roots_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_roots_errors()}
  def list_roots(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListRoots", input, options)
  end

  @doc """
  Lists tags that are attached to the specified resource.

  You can attach tags to the following resources in Organizations.

    *
  Amazon Web Services account

    *
  Organization root

    *
  Organizational unit (OU)

    *
  Policy (any type)

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_tags_for_resource(map(), list_tags_for_resource_request(), list()) ::
          {:ok, list_tags_for_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_for_resource_errors()}
  def list_tags_for_resource(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListTagsForResource", input, options)
  end

  @doc """
  Lists all the roots, organizational units (OUs), and accounts that the specified
  policy is attached to.

  When calling List* operations, always check the `NextToken` response parameter
  value, even if you receive an empty result set.
  These operations can occasionally return an empty set of results even when more
  results are available.
  Continue making requests until `NextToken` returns null. A null `NextToken`
  value indicates that you have retrieved all available results.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec list_targets_for_policy(map(), list_targets_for_policy_request(), list()) ::
          {:ok, list_targets_for_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_targets_for_policy_errors()}
  def list_targets_for_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListTargetsForPolicy", input, options)
  end

  @doc """
  Moves an account from its current source parent root or organizational unit (OU)
  to
  the specified destination parent root or OU.

  You can only call this operation from the management account.
  """
  @spec move_account(map(), move_account_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, move_account_errors()}
  def move_account(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "MoveAccount", input, options)
  end

  @doc """
  Creates or updates a resource policy.

  You can only call this operation from the management account..
  """
  @spec put_resource_policy(map(), put_resource_policy_request(), list()) ::
          {:ok, put_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_resource_policy_errors()}
  def put_resource_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutResourcePolicy", input, options)
  end

  @doc """
  Enables the specified member account to administer the Organizations features of
  the specified
  Amazon Web Services service.

  It grants read-only access to Organizations service data. The account still
  requires IAM permissions to access and administer the Amazon Web Services
  service.

  You can run this action only for Amazon Web Services services that support this
  feature. For a current list of services that support it, see the column
  *Supports
  Delegated Administrator* in the table at [Amazon Web Services Services that you can use with
  Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html)
  in the *Organizations User Guide.*

  You can only call this operation from the management account.
  """
  @spec register_delegated_administrator(
          map(),
          register_delegated_administrator_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, register_delegated_administrator_errors()}
  def register_delegated_administrator(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RegisterDelegatedAdministrator", input, options)
  end

  @doc """
  Removes the specified account from the organization.

  The removed account becomes a standalone account that isn't a member of any
  organization. It's no longer subject to any policies and is responsible for its
  own bill
  payments. The organization's management account is no longer charged for any
  expenses
  accrued by the member account after it's removed from the organization.

  You can only call this operation from the management account. Member accounts
  can remove themselves with `LeaveOrganization` instead.

  When an account is removed from an organization, Organizations logs a membership
  event in CloudTrail. The event is an
  `AccountDepartedOrganization` event with
  `departureMethod:REMOVED` and `departureTime`. This event is
  available only in the management account's event history.

    
  You can remove an account from your organization only if the account is
  configured with the information required to operate as a standalone account.
  When you create an account in an organization using the Organizations console,
  API, or CLI commands, the information required of standalone accounts is
  *not* automatically collected. For more information,
  see [Considerations before removing an account from an organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html)
  in the *Organizations User Guide*.

    
  The account that you want to leave must not be a delegated administrator
  account for any Amazon Web Services service enabled for your organization. If
  the account
  is a delegated administrator, you must first change the delegated
  administrator account to another account that is remaining in the
  organization.

    
  After the account leaves the organization, all tags that were attached to
  the account object in the organization are deleted. Amazon Web Services accounts
  outside
  of an organization do not support tags.
  """
  @spec remove_account_from_organization(
          map(),
          remove_account_from_organization_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, remove_account_from_organization_errors()}
  def remove_account_from_organization(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RemoveAccountFromOrganization", input, options)
  end

  @doc """
  Sends a new one-time passcode for a resource that requires one.

  We send the
  passcode to the primary email address of the account. The new passcode replaces
  the
  previous one, which no longer works. The new passcode is valid for 15 minutes.

  You can request up to three new passcodes for each resource. If you request one
  too
  soon after the previous one was sent, the operation fails with
  `OneTimePasscodeResendCooldownException`, which tells you when you can
  request the next passcode.

  Only the account that receives the one-time passcode can call this operation.
  """
  @spec resend_one_time_passcode(map(), resend_one_time_passcode_request(), list()) ::
          {:ok, resend_one_time_passcode_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, resend_one_time_passcode_errors()}
  def resend_one_time_passcode(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ResendOneTimePasscode", input, options)
  end

  @doc """
  Adds one or more tags to the specified resource.

  Currently, you can attach tags to the following resources in Organizations.

    *
  Amazon Web Services account

    *
  Organization root

    *
  Organizational unit (OU)

    *
  Policy (any type)

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec tag_resource(map(), tag_resource_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, tag_resource_errors()}
  def tag_resource(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "TagResource", input, options)
  end

  @doc """
  Ends a transfer.

  A *transfer* is an arrangement between two
  management accounts where one account designates the other with specified
  responsibilities for their organization.

  When a transfer ends, Organizations publishes a
  `ResponsibilityTransferTerminated` service event to CloudTrail. Each affected
  account receives this event, including upstream participants such as
  distributors in a
  chained transfer. For an example log entry, see [Example log entries: TerminateResponsibilityTransfer](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_cloudtrail-integration.html#Log-entries-terminate-responsibility-transfer)
  in the
  *Organizations User Guide*.
  """
  @spec terminate_responsibility_transfer(
          map(),
          terminate_responsibility_transfer_request(),
          list()
        ) ::
          {:ok, terminate_responsibility_transfer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, terminate_responsibility_transfer_errors()}
  def terminate_responsibility_transfer(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "TerminateResponsibilityTransfer", input, options)
  end

  @doc """
  Removes any tags with the specified keys from the specified resource.

  You can attach tags to the following resources in Organizations.

    *
  Amazon Web Services account

    *
  Organization root

    *
  Organizational unit (OU)

    *
  Policy (any type)

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec untag_resource(map(), untag_resource_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, untag_resource_errors()}
  def untag_resource(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UntagResource", input, options)
  end

  @doc """
  Renames the specified organizational unit (OU).

  The ID and ARN don't change. The child
  OUs and accounts remain in place, and any attached policies of the OU remain
  attached.

  You can only call this operation from the management account.
  """
  @spec update_organizational_unit(map(), update_organizational_unit_request(), list()) ::
          {:ok, update_organizational_unit_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_organizational_unit_errors()}
  def update_organizational_unit(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateOrganizationalUnit", input, options)
  end

  @doc """
  Updates an existing policy with a new name, description, or content.

  If you don't
  supply any parameter, that value remains unchanged. You can't change a policy's
  type.

  You can only call this operation from the management account or a member account
  that is a delegated administrator.
  """
  @spec update_policy(map(), update_policy_request(), list()) ::
          {:ok, update_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_policy_errors()}
  def update_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdatePolicy", input, options)
  end

  @doc """
  Updates a transfer.

  A *transfer* is the arrangement between two
  management accounts where one account designates the other with specified
  responsibilities for their organization.

  You can update the name assigned to a transfer.
  """
  @spec update_responsibility_transfer(map(), update_responsibility_transfer_request(), list()) ::
          {:ok, update_responsibility_transfer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_responsibility_transfer_errors()}
  def update_responsibility_transfer(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateResponsibilityTransfer", input, options)
  end
end
