# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.PartnerCentralAnalytics do
  @moduledoc """
  Partner Central Analytics Service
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
        required("catalog") => String.t() | atom(),
        required("datasetName") => String.t() | atom(),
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
        "datasetName" => String.t() | atom(),
        "deliveredThrough" => [non_neg_integer()],
        "deliveryState" => list(any()),
        "deliveryStateMessage" => String.t() | atom(),
        "initialDeliveryProgress" => initial_delivery_progress(),
        "lastDeliveryTime" => [non_neg_integer()]
      }

  """
  @type data_subscription_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_data_subscription_input() :: %{
        required("catalog") => String.t() | atom(),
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

      get_data_subscription_input() :: %{
        required("catalog") => String.t() | atom(),
        required("dataSubscriptionIdentifier") => String.t() | atom()
      }

  """
  @type get_data_subscription_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_data_subscription_output() :: %{
        "catalog" => String.t() | atom(),
        "createTimestamp" => [non_neg_integer()],
        "dataSubscriptionIdentifier" => String.t() | atom(),
        "datasetName" => String.t() | atom(),
        "deleteTimestamp" => [non_neg_integer()],
        "deliveredThrough" => [non_neg_integer()],
        "deliveryCompleteness" => [non_neg_integer()],
        "deliveryMethod" => list(any()),
        "deliveryState" => list(any()),
        "deliveryStateMessage" => String.t() | atom(),
        "deliveryStatus" => list(any()),
        "deliveryStatusMessage" => String.t() | atom(),
        "initialDeliveryProgress" => initial_delivery_progress(),
        "kmsKeyArn" => String.t() | atom(),
        "lastDeliveryTime" => [non_neg_integer()],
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

      initial_delivery_progress() :: %{
        "daysDelivered" => [integer()],
        "daysTotal" => [integer()]
      }

  """
  @type initial_delivery_progress() :: %{(String.t() | atom()) => any()}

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
        optional("nextToken") => String.t() | atom(),
        required("catalog") => String.t() | atom()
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
        required("catalog") => String.t() | atom(),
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
        required("catalog") => String.t() | atom(),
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

      too_many_requests_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type too_many_requests_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_input() :: %{
        required("catalog") => String.t() | atom(),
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
          too_many_requests_exception()
          | service_quota_exceeded_exception()
          | s3_access_exception()
          | kms_key_access_exception()
          | internal_server_exception()
          | idempotent_parameter_mismatch_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type delete_data_subscription_errors() ::
          too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_data_subscription_errors() ::
          too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type list_data_subscriptions_errors() ::
          too_many_requests_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type list_tags_for_resource_errors() ::
          too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type tag_resource_errors() ::
          too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type untag_resource_errors() ::
          too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | bad_request_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2018-05-10",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "partnercentral-analytics",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "PartnerCentral Analytics",
      signature_version: "v4",
      signing_name: "partnercentral",
      target_prefix: nil
    }
  end

  @doc """
  Creates a data subscription that delivers a partner analytics dataset to an S3
  bucket in the caller's AWS account on a schedule.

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
    url_path = "/CreateDataSubscription"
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
    url_path = "/DeleteDataSubscription"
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
    url_path = "/GetDataSubscription"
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
  Lists the data subscriptions owned by the calling account in the given catalog.

  Deleted subscriptions are not listed; use GetDataSubscription to retrieve a
  deleted subscription by its ARN.
  """
  @spec list_data_subscriptions(map(), list_data_subscriptions_input(), list()) ::
          {:ok, list_data_subscriptions_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_data_subscriptions_errors()}
  def list_data_subscriptions(%Client{} = client, input, options \\ []) do
    url_path = "/ListDataSubscriptions"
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
    url_path = "/ListTagsForResource"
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
    url_path = "/TagResource"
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
    url_path = "/UntagResource"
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
