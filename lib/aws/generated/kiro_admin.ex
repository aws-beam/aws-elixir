# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.KiroAdmin do
  @moduledoc """
  Use the Kiro Admin API to manage Kiro subscriptions and credit pools for the
  users and groups in your
  organization.

  With the Kiro Admin API, you can:

  - Create, update, delete, and list your Kiro profiles, and find the identifiers
  you need for other
  calls, such as the profile ARN and the credit pool ARN.
  - Subscribe users and groups to a Kiro subscription tier, change their tier,
  unsubscribe them, and list
  who is subscribed.
  - Add users and groups to a credit pool and list its members, and set and list
  credit usage limits for
  the pool, a group, or a user.
  - Look up the users and groups in the external identity provider connected to
  your Kiro profile.
  - Check whether your account can use a prepaid or postpaid credit pool, and list
  your credit purchases.

  Users and groups must already exist in IAM Identity Center or in your external
  identity provider. To
  manage users and groups in IAM Identity Center, use the Identity Store API.

  For more information, see [Subscription management](https://kiro.dev/docs/enterprise/subscription-management/)
  in the Kiro documentation.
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
      
      assignment_summary() :: %{
        "createdAt" => [non_neg_integer()],
        "expiresAt" => [non_neg_integer()],
        "principalId" => String.t() | atom(),
        "principalType" => list(any()),
        "scheduledChangeAt" => [non_neg_integer()],
        "scheduledSubscriptionType" => list(any()),
        "subscriptionType" => list(any())
      }
      
  """
  @type assignment_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_describe_groups_error() :: %{
        "code" => list(any()),
        "groupId" => String.t() | atom(),
        "message" => String.t() | atom()
      }
      
  """
  @type batch_describe_groups_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_describe_groups_request() :: %{
        required("groupIds") => list(String.t() | atom()),
        required("profileArn") => String.t() | atom()
      }
      
  """
  @type batch_describe_groups_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_describe_groups_response() :: %{
        "errors" => list(batch_describe_groups_error()),
        "groups" => list(group())
      }
      
  """
  @type batch_describe_groups_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_describe_users_error() :: %{
        "code" => list(any()),
        "message" => String.t() | atom(),
        "userId" => String.t() | atom()
      }
      
  """
  @type batch_describe_users_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_describe_users_request() :: %{
        required("profileArn") => String.t() | atom(),
        required("userIds") => list(String.t() | atom())
      }
      
  """
  @type batch_describe_users_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_describe_users_response() :: %{
        "errors" => list(batch_describe_users_error()),
        "users" => list(user())
      }
      
  """
  @type batch_describe_users_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      conflict_exception() :: %{
        "message" => [String.t() | atom()]
      }
      
  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_assignment_request() :: %{
        optional("assignmentType") => list(any()),
        optional("principalId") => String.t() | atom(),
        optional("principalType") => list(any()),
        optional("subscriptionType") => list(any())
      }
      
  """
  @type create_assignment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_assignment_response() :: %{}
      
  """
  @type create_assignment_response() :: %{}

  @typedoc """

  ## Example:
      
      create_profile_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("kmsKeyArn") => String.t() | atom(),
        optional("tags") => list(tag()),
        required("identitySource") => list(),
        required("profileName") => String.t() | atom(),
        required("referenceTrackerConfiguration") => reference_tracker_configuration()
      }
      
  """
  @type create_profile_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_profile_response() :: %{
        "profileArn" => String.t() | atom()
      }
      
  """
  @type create_profile_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      credit_pool() :: %{
        "arn" => String.t() | atom()
      }
      
  """
  @type credit_pool() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      credit_purchase() :: %{
        "createdAt" => [non_neg_integer()],
        "entitlementId" => String.t() | atom(),
        "expiresAt" => [non_neg_integer()],
        "quantity" => float(),
        "source" => list(any()),
        "status" => list(any())
      }
      
  """
  @type credit_purchase() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_assignment_request() :: %{
        optional("deletionMode") => list(any()),
        optional("deletionScope") => list(any()),
        optional("principalId") => String.t() | atom(),
        optional("principalType") => list(any()),
        optional("subscriptionType") => list(any())
      }
      
  """
  @type delete_assignment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_assignment_response() :: %{}
      
  """
  @type delete_assignment_response() :: %{}

  @typedoc """

  ## Example:
      
      delete_profile_request() :: %{
        required("profileArn") => String.t() | atom()
      }
      
  """
  @type delete_profile_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_profile_response() :: %{}
      
  """
  @type delete_profile_response() :: %{}

  @typedoc """

  ## Example:
      
      external_identity_details() :: %{
        "clientId" => String.t() | atom(),
        "issuerUrl" => String.t() | atom(),
        "jitSubscriptionRoleArn" => String.t() | atom(),
        "scimEndpoint" => [String.t() | atom()],
        "subscriptionStartType" => list(any())
      }
      
  """
  @type external_identity_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      external_identity_source() :: %{
        "clientId" => String.t() | atom(),
        "issuerUrl" => String.t() | atom(),
        "jitSubscriptionRoleArn" => String.t() | atom(),
        "oidcClaimKeys" => o_id_c_claim_keys(),
        "subscriptionStartType" => list(any())
      }
      
  """
  @type external_identity_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_payment_model_eligibility_request() :: %{}
      
  """
  @type get_payment_model_eligibility_request() :: %{}

  @typedoc """

  ## Example:
      
      get_payment_model_eligibility_response() :: %{
        "isIndividualSubscriptionAllowed" => [boolean()],
        "isMemberAccount" => [boolean()],
        "isSorSupported" => [boolean()],
        "paymentModel" => list(any())
      }
      
  """
  @type get_payment_model_eligibility_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      group() :: %{
        "groupId" => String.t() | atom(),
        "name" => String.t() | atom()
      }
      
  """
  @type group() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      internal_server_exception() :: %{
        "message" => [String.t() | atom()]
      }
      
  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_assignments_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        required("assignmentCategory") => list(any())
      }
      
  """
  @type list_assignments_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_assignments_response() :: %{
        "assignments" => list(assignment_summary()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type list_assignments_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_credit_purchases_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        optional("status") => list(any())
      }
      
  """
  @type list_credit_purchases_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_credit_purchases_response() :: %{
        "creditPurchases" => list(credit_purchase()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type list_credit_purchases_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_groups_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        required("profileArn") => String.t() | atom()
      }
      
  """
  @type list_groups_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_groups_response() :: %{
        "groups" => list(group()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type list_groups_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_profiles_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom()
      }
      
  """
  @type list_profiles_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_profiles_response() :: %{
        "nextToken" => String.t() | atom(),
        "profiles" => list(profile())
      }
      
  """
  @type list_profiles_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_usage_limits_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        optional("resourceType") => list(any()),
        optional("scope") => list(any()),
        optional("scopeId") => [String.t() | atom()]
      }
      
  """
  @type list_usage_limits_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_usage_limits_response() :: %{
        "nextToken" => String.t() | atom(),
        "usageLimits" => list(usage_limit_summary())
      }
      
  """
  @type list_usage_limits_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_users_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        required("profileArn") => String.t() | atom()
      }
      
  """
  @type list_users_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_users_response() :: %{
        "nextToken" => String.t() | atom(),
        "users" => list(user())
      }
      
  """
  @type list_users_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      name() :: %{
        "familyName" => String.t() | atom(),
        "givenName" => String.t() | atom()
      }
      
  """
  @type name() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      o_id_c_claim_keys() :: %{
        "appClaimKey" => String.t() | atom(),
        "tokenIdClaimKey" => String.t() | atom(),
        "userIdClaimKey" => String.t() | atom()
      }
      
  """
  @type o_id_c_claim_keys() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      profile() :: %{
        "arn" => String.t() | atom(),
        "creditPools" => list(credit_pool()),
        "description" => String.t() | atom(),
        "identityDetails" => list(),
        "profileName" => String.t() | atom(),
        "status" => list(any())
      }
      
  """
  @type profile() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      reference_tracker_configuration() :: %{
        "recommendationsWithReferences" => list(any())
      }
      
  """
  @type reference_tracker_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_not_found_exception() :: %{
        "message" => [String.t() | atom()]
      }
      
  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      s_s_o_identity_details() :: %{
        "instanceArn" => String.t() | atom(),
        "ssoRegion" => String.t() | atom()
      }
      
  """
  @type s_s_o_identity_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      s_s_o_identity_source() :: %{
        "instanceArn" => String.t() | atom(),
        "ssoRegion" => String.t() | atom()
      }
      
  """
  @type s_s_o_identity_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      set_usage_limit_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("usageLimit") => [float()],
        required("resourceType") => list(any()),
        required("scope") => list(any()),
        required("scopeId") => [String.t() | atom()]
      }
      
  """
  @type set_usage_limit_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      set_usage_limit_response() :: %{
        "effectiveFrom" => [non_neg_integer()],
        "resourceType" => list(any()),
        "scope" => list(any()),
        "scopeId" => [String.t() | atom()],
        "usageLimit" => [float()]
      }
      
  """
  @type set_usage_limit_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      tag() :: %{
        "key" => String.t() | atom(),
        "value" => String.t() | atom()
      }
      
  """
  @type tag() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      throttling_exception() :: %{
        "message" => [String.t() | atom()]
      }
      
  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_assignment_request() :: %{
        optional("subscriptionType") => list(any()),
        required("principalId") => String.t() | atom(),
        required("principalType") => list(any())
      }
      
  """
  @type update_assignment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_assignment_response() :: %{}
      
  """
  @type update_assignment_response() :: %{}

  @typedoc """

  ## Example:
      
      update_profile_request() :: %{
        optional("description") => String.t() | atom(),
        optional("kmsKeyArn") => String.t() | atom(),
        optional("profileName") => String.t() | atom(),
        optional("referenceTrackerConfiguration") => reference_tracker_configuration(),
        required("profileArn") => String.t() | atom()
      }
      
  """
  @type update_profile_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_profile_response() :: %{
        "profileArn" => String.t() | atom()
      }
      
  """
  @type update_profile_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      usage_limit_summary() :: %{
        "effectiveFrom" => [non_neg_integer()],
        "resourceType" => list(any()),
        "scope" => list(any()),
        "scopeId" => [String.t() | atom()],
        "usageLimit" => [float()]
      }
      
  """
  @type usage_limit_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      user() :: %{
        "fullName" => name(),
        "name" => String.t() | atom(),
        "userId" => String.t() | atom()
      }
      
  """
  @type user() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validation_exception() :: %{
        "message" => [String.t() | atom()],
        "reason" => list(any())
      }
      
  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @type batch_describe_groups_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type batch_describe_users_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type create_assignment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_profile_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_assignment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_profile_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_payment_model_eligibility_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_assignments_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_credit_purchases_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_groups_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_profiles_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_usage_limits_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_users_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type set_usage_limit_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type update_assignment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_profile_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2025-01-12",
      content_type: "application/x-amz-json-1.0",
      credential_scope: nil,
      endpoint_prefix: "q",
      global?: false,
      hostname: nil,
      protocol: "json",
      service_id: "Kiro Admin",
      signature_version: "v4",
      signing_name: "q",
      target_prefix: "KiroControlPlaneQDeveloperService"
    }
  end

  @doc """
  Returns details for up to 50 groups in the external identity provider connected
  to your Kiro profile.
  """
  @spec batch_describe_groups(map(), batch_describe_groups_request(), list()) ::
          {:ok, batch_describe_groups_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_describe_groups_errors()}
  def batch_describe_groups(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "BatchDescribeGroups", input, options)
  end

  @doc """
  Returns details for up to 50 users in the external identity provider connected
  to your Kiro profile.
  """
  @spec batch_describe_users(map(), batch_describe_users_request(), list()) ::
          {:ok, batch_describe_users_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_describe_users_errors()}
  def batch_describe_users(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "BatchDescribeUsers", input, options)
  end

  @doc """
  Subscribes a user or group to a Kiro subscription tier, or adds a user or group
  to your account's credit pool.

  To subscribe a user or group, set `subscriptionType` to a Kiro tier. To add a
  user or group to the credit pool, set `subscriptionType` to `CREDIT_POOL`. To
  create the credit pool, set `assignmentType` to `CREATE_POOL` and
  `subscriptionType` to `CREDIT_POOL`, and omit `principalId` and `principalType`.
  """
  @spec create_assignment(map(), create_assignment_request(), list()) ::
          {:ok, create_assignment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_assignment_errors()}
  def create_assignment(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateAssignment", input, options)
  end

  @doc """
  Creates a Kiro profile, which you can then use to give the users and groups of
  an identity source access to Kiro.

  Creation is asynchronous: the profile status is `CREATING` until it is `ACTIVE`
  or `CREATE_FAILED`. An account can have one profile.
  """
  @spec create_profile(map(), create_profile_request(), list()) ::
          {:ok, create_profile_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_profile_errors()}
  def create_profile(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateProfile", input, options)
  end

  @doc """
  Unsubscribes a user or group from Kiro, or removes them from the credit pool
  when `subscriptionType` is `CREDIT_POOL`.

  Use `deletionMode` to choose whether access ends now or at the end of the
  billing period.
  """
  @spec delete_assignment(map(), delete_assignment_request(), list()) ::
          {:ok, delete_assignment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_assignment_errors()}
  def delete_assignment(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteAssignment", input, options)
  end

  @doc """
  Deletes a Kiro profile, its subscriptions and credit pool, and, for a profile
  that uses IAM Identity Center, the application that Kiro created for it.

  Deletion is asynchronous: the profile status is `DELETING` until the profile is
  removed or `DELETE_FAILED`.
  """
  @spec delete_profile(map(), delete_profile_request(), list()) ::
          {:ok, delete_profile_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_profile_errors()}
  def delete_profile(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteProfile", input, options)
  end

  @doc """
  Returns whether your account uses, or would use, a prepaid or postpaid credit
  pool.

  Also returns whether another
  account pays for your account (for example, a member account in consolidated
  billing), whether credit pooling is
  available for your account's seller of record, and whether your account can add
  individual Kiro subscriptions.

  The result always applies to the account that makes the request.
  """
  @spec get_payment_model_eligibility(map(), get_payment_model_eligibility_request(), list()) ::
          {:ok, get_payment_model_eligibility_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_payment_model_eligibility_errors()}
  def get_payment_model_eligibility(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetPaymentModelEligibility", input, options)
  end

  @doc """
  Lists the users and groups subscribed to a Kiro tier, or the users and groups in
  your
  account's credit pool.

  Set `assignmentCategory` to `SUBSCRIPTION` to list subscribed users and groups
  across all
  Kiro tiers. Set it to `CREDIT_POOL` to list the users and
  groups in the credit pool. The results are the assignments you created with
  CreateAssignment. A group
  is listed once, not expanded into its members.
  """
  @spec list_assignments(map(), list_assignments_request(), list()) ::
          {:ok, list_assignments_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_assignments_errors()}
  def list_assignments(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListAssignments", input, options)
  end

  @doc """
  Lists the credit purchases for the credit pool.
  """
  @spec list_credit_purchases(map(), list_credit_purchases_request(), list()) ::
          {:ok, list_credit_purchases_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_credit_purchases_errors()}
  def list_credit_purchases(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListCreditPurchases", input, options)
  end

  @doc """
  Lists the groups in the external identity provider connected to your Kiro
  profile.

  Pass the ARN of
  your credit pool instead of the profile ARN to list only the groups in the
  credit pool. For profiles
  that use IAM Identity Center, use the Identity Store ListGroups operation
  instead.
  """
  @spec list_groups(map(), list_groups_request(), list()) ::
          {:ok, list_groups_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_groups_errors()}
  def list_groups(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListGroups", input, options)
  end

  @doc """
  Lists one or more Kiro profiles that you have created.
  """
  @spec list_profiles(map(), list_profiles_request(), list()) ::
          {:ok, list_profiles_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_profiles_errors()}
  def list_profiles(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListProfiles", input, options)
  end

  @doc """
  Lists the credit usage limits set for the credit pool, its groups, and its
  users.

  Each limit is the
  one currently in effect for its scope.
  """
  @spec list_usage_limits(map(), list_usage_limits_request(), list()) ::
          {:ok, list_usage_limits_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_usage_limits_errors()}
  def list_usage_limits(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListUsageLimits", input, options)
  end

  @doc """
  Lists the users in the external identity provider connected to your Kiro
  profile.

  For profiles that
  use IAM Identity Center, use the Identity Store ListUsers operation instead.
  """
  @spec list_users(map(), list_users_request(), list()) ::
          {:ok, list_users_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_users_errors()}
  def list_users(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListUsers", input, options)
  end

  @doc """
  Sets or removes a credit usage limit for the credit pool, a group, or a user.
  """
  @spec set_usage_limit(map(), set_usage_limit_request(), list()) ::
          {:ok, set_usage_limit_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, set_usage_limit_errors()}
  def set_usage_limit(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "SetUsageLimit", input, options)
  end

  @doc """
  Changes the Kiro subscription tier of a user or group that already has a Kiro
  subscription.
  """
  @spec update_assignment(map(), update_assignment_request(), list()) ::
          {:ok, update_assignment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_assignment_errors()}
  def update_assignment(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateAssignment", input, options)
  end

  @doc """
  Updates the name, description, code reference configuration, or encryption key
  of a Kiro profile.

  The update is asynchronous: the profile status is `UPDATING` until the update
  finishes, and then `ACTIVE`.
  """
  @spec update_profile(map(), update_profile_request(), list()) ::
          {:ok, update_profile_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_profile_errors()}
  def update_profile(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateProfile", input, options)
  end
end
