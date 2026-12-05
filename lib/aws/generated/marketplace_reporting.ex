# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.MarketplaceReporting do
  @moduledoc """
  The Amazon Web Services Marketplace `GetBuyerDashboard` API enables you to get a
  procurement insights dashboard programmatically.

  The API gets the agreement and cost analysis dashboards with data for all of the
  Amazon Web Services accounts in your Amazon Web Services Organization.

  To use the Amazon Web Services Marketplace Reporting API, you must complete the
  following prerequisites:

    * Enable all features for your organization. For more information,
  see [Enabling all features for an organization with Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
  in the *Organizations User Guide*.

    * Call the service as the Organizations management account or an
  account registered as a delegated administrator for the procurement insights
  service.

  For more information about management accounts, see [Tutorial: Creating and configuring an
  organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tutorials_basic.html)
  and [Managing the management account with Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs-manage_accounts_management.html),
  both in the *Organizations User Guide*.

  For more information about delegated administrators, see [Using delegated administrators](https://docs.aws.amazon.com/marketplace/latest/buyerguide/management-delegates.html),
  in the *Amazon Web Services Marketplace Buyer Guide*.

    * Create an IAM policy that enables the
  `aws-marketplace:GetBuyerDashboard` and `organizations:DescribeOrganization`
  permissions. In addition, the management account requires the
  `organizations:EnableAWSServiceAccess` and `iam:CreateServiceLinkedRole`
  permissions to create. For more information about creating the policy, see
  [Policies and permissions in Identity and Access Management](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html),
  in the *IAM User Guide*.

  Access can be shared only by registering the desired linked account as a
  delegated administrator. That requires
  `organizations:RegisterDelegatedAdministrator`
  `organizations:ListDelegatedAdministrators` and
  `organizations:DeregisterDelegatedAdministrator` permissions.

    * Use the Amazon Web Services Marketplace console to create the
  `AWSServiceRoleForProcurementInsightsPolicy` service-linked role. The role
  enables Amazon Web Services Marketplace procurement visibility integration. The
  management account requires an IAM policy with the
  `organizations:EnableAWSServiceAccess` and `iam:CreateServiceLinkedRole`
  permissions to create the service-linked role and enable the service access. For
  more information, see [Granting access to Organizations](https://docs.aws.amazon.com/marketplace/latest/buyerguide/orgs-access-slr.html)
  and [Service-linked role to share procurement data](https://docs.aws.amazon.com/marketplace/latest/buyerguide/buyer-service-linked-role-procurement.html)
  in the *Amazon Web Services Marketplace Buyer Guide*.

    * After creating the service-linked role, you must enable trusted
  access that grants Amazon Web Services Marketplace permission to access data
  from your Organizations. For more information, see [Granting access to Organizations](https://docs.aws.amazon.com/marketplace/latest/buyerguide/orgs-access-slr.html)
  in the *Amazon Web Services Marketplace Buyer Guide*.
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

      bad_request_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type bad_request_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_data_subscription_input() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("tags") => map(),
        required("datasetIdentifier") => String.t() | atom(),
        required("deliveryMethod") => list(any()),
        required("kmsKeyArn") => String.t() | atom(),
        required("s3Arn") => String.t() | atom()
      }

  """
  @type create_data_subscription_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_data_subscription_output() :: %{
        "dataSubscriptionIdentifier" => String.t() | atom()
      }

  """
  @type create_data_subscription_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_subscription_summary() :: %{
        "dataSubscriptionIdentifier" => String.t() | atom(),
        "datasetIdentifier" => String.t() | atom()
      }

  """
  @type data_subscription_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_data_subscription_input() :: %{
        required("dataSubscriptionIdentifier") => String.t() | atom()
      }

  """
  @type delete_data_subscription_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_data_subscription_output() :: %{}

  """
  @type delete_data_subscription_output() :: %{}

  @typedoc """

  ## Example:

      get_buyer_dashboard_input() :: %{
        required("dashboardIdentifier") => String.t() | atom(),
        required("embeddingDomains") => list(String.t() | atom())
      }

  """
  @type get_buyer_dashboard_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_buyer_dashboard_output() :: %{
        "dashboardIdentifier" => String.t() | atom(),
        "embedUrl" => [String.t() | atom()],
        "embeddingDomains" => list(String.t() | atom())
      }

  """
  @type get_buyer_dashboard_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_data_subscription_input() :: %{
        required("dataSubscriptionIdentifier") => String.t() | atom()
      }

  """
  @type get_data_subscription_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_data_subscription_output() :: %{
        "createTimestamp" => [non_neg_integer()],
        "dataSubscriptionIdentifier" => String.t() | atom(),
        "datasetIdentifier" => String.t() | atom(),
        "deleteTimestamp" => [non_neg_integer()],
        "deliveryCompleteness" => [non_neg_integer()],
        "deliveryMethod" => list(any()),
        "deliveryStatus" => list(any()),
        "deliveryStatusMessage" => String.t() | atom(),
        "kmsKeyArn" => String.t() | atom(),
        "s3Arn" => String.t() | atom()
      }

  """
  @type get_data_subscription_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      idempotent_parameter_mismatch_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type idempotent_parameter_mismatch_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      kms_key_access_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type kms_key_access_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_data_subscriptions_input() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_data_subscriptions_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_data_subscriptions_output() :: %{
        "dataSubscriptions" => list(data_subscription_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_data_subscriptions_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_input() :: %{
        required("resourceArn") => String.t() | atom()
      }

  """
  @type list_tags_for_resource_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_output() :: %{
        "tags" => map()
      }

  """
  @type list_tags_for_resource_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_access_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type s3_access_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_input() :: %{
        required("resourceArn") => String.t() | atom(),
        required("tags") => map()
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
        "message" => [String.t() | atom()]
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unauthorized_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type unauthorized_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_input() :: %{
        required("resourceArn") => String.t() | atom(),
        required("tagKeys") => list(String.t() | atom())
      }

  """
  @type untag_resource_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_output() :: %{}

  """
  @type untag_resource_output() :: %{}

  @type create_data_subscription_errors() ::
          unauthorized_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | s3_access_exception()
          | kms_key_access_exception()
          | internal_server_exception()
          | idempotent_parameter_mismatch_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type delete_data_subscription_errors() ::
          unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_buyer_dashboard_errors() ::
          unauthorized_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_data_subscription_errors() ::
          unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type list_data_subscriptions_errors() ::
          unauthorized_exception()
          | throttling_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type list_tags_for_resource_errors() ::
          unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type tag_resource_errors() ::
          unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type untag_resource_errors() ::
          unauthorized_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2018-05-10",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "reporting-marketplace",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "Marketplace Reporting",
      signature_version: "v4",
      signing_name: "aws-marketplace",
      target_prefix: nil
    }
  end

  @doc """
  Creates a data subscription that delivers a seller dataset to an S3 bucket in
  the caller's AWS account on a schedule.

  The delivery destination is validated before the subscription is created: the
  service performs a test write to the bucket as its delivery principal using the
  supplied KMS key. Subscriptions are immutable; delete and recreate to change
  one.
  """
  @spec create_data_subscription(map(), create_data_subscription_input(), list()) ::
          {:ok, create_data_subscription_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_data_subscription_errors()}
  def create_data_subscription(%Client{} = client, input, options \\ []) do
    url_path = "/createDataSubscription"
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
  Deletes a data subscription owned by the calling account.

  Delivery stops immediately; data already delivered stays in the caller's bucket.
  Deleting an already-deleted subscription succeeds.
  """
  @spec delete_data_subscription(map(), delete_data_subscription_input(), list()) ::
          {:ok, delete_data_subscription_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_data_subscription_errors()}
  def delete_data_subscription(%Client{} = client, input, options \\ []) do
    url_path = "/deleteDataSubscription"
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
  Generates an embedding URL for an Amazon QuickSight dashboard for an anonymous
  user.

  This API is available only to Amazon Web Services Organization management
  accounts or delegated administrators registered for the procurement insights
  (`procurement-insights.marketplace.amazonaws.com`) feature.

  The following rules apply to a generated URL:

    * It contains a temporary bearer token, valid for 5 minutes after it
  is generated. Once redeemed within that period, it cannot be re-used again.

    * It has a session lifetime of one hour. The 5-minute validity
  period runs separately from the session lifetime.
  """
  @spec get_buyer_dashboard(map(), get_buyer_dashboard_input(), list()) ::
          {:ok, get_buyer_dashboard_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_buyer_dashboard_errors()}
  def get_buyer_dashboard(%Client{} = client, input, options \\ []) do
    url_path = "/getBuyerDashboard"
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
  Returns the full details of a data subscription owned by the calling account,
  including its delivery status and how far delivery has progressed.
  """
  @spec get_data_subscription(map(), get_data_subscription_input(), list()) ::
          {:ok, get_data_subscription_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_data_subscription_errors()}
  def get_data_subscription(%Client{} = client, input, options \\ []) do
    url_path = "/getDataSubscription"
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
  Lists the data subscriptions owned by the calling account.

  Deleted subscriptions are not listed; use GetDataSubscription to retrieve a
  deleted subscription by its ARN.
  """
  @spec list_data_subscriptions(map(), list_data_subscriptions_input(), list()) ::
          {:ok, list_data_subscriptions_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_data_subscriptions_errors()}
  def list_data_subscriptions(%Client{} = client, input, options \\ []) do
    url_path = "/listDataSubscriptions"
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
  Lists the tags on a data subscription owned by the calling account.
  """
  @spec list_tags_for_resource(map(), list_tags_for_resource_input(), list()) ::
          {:ok, list_tags_for_resource_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_for_resource_errors()}
  def list_tags_for_resource(%Client{} = client, input, options \\ []) do
    url_path = "/listTagsForResource"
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
  Adds or overwrites tags on a data subscription owned by the calling account.
  """
  @spec tag_resource(map(), tag_resource_input(), list()) ::
          {:ok, tag_resource_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, tag_resource_errors()}
  def tag_resource(%Client{} = client, input, options \\ []) do
    url_path = "/tagResource"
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
  Removes the named tag keys from a data subscription owned by the calling
  account.
  """
  @spec untag_resource(map(), untag_resource_input(), list()) ::
          {:ok, untag_resource_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, untag_resource_errors()}
  def untag_resource(%Client{} = client, input, options \\ []) do
    url_path = "/untagResource"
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
