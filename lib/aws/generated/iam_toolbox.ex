# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.IAMToolbox do
  @moduledoc """
  Contains APIs to work with AWS Identity and Access Management (IAM).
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

      attached_to() :: %{
        "arn" => [String.t() | atom()]
      }

  """
  @type attached_to() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      check() :: %{
        "checkType" => list(any()),
        "evaluatedEffect" => list(any()),
        "matchedPolicies" => list(matched_policy()),
        "relevantPolicyTypes" => list(list(any())()),
        "targetArn" => [String.t() | atom()]
      }

  """
  @type check() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      evaluation() :: %{
        "action" => [String.t() | atom()],
        "checks" => list(check()),
        "context" => map(),
        "evaluatedEffect" => list(any()),
        "matchedPolicies" => list(matched_policy()),
        "resource" => [String.t() | atom()]
      }

  """
  @type evaluation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_request_authorization_details_input() :: %{
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type get_request_authorization_details_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_request_authorization_details_output() :: %{
        "evaluations" => list(evaluation()),
        "nextToken" => [String.t() | atom()],
        "policies" => list(policy_info()),
        "requestContext" => map()
      }

  """
  @type get_request_authorization_details_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_request_authorization_policy_input() :: %{
        required("policyUri") => String.t() | atom()
      }

  """
  @type get_request_authorization_policy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_request_authorization_policy_output() :: %{
        "policyDocument" => [any()]
      }

  """
  @type get_request_authorization_policy_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      matched_policy() :: %{
        "matchedStatements" => list(matched_statement()),
        "uri" => [String.t() | atom()]
      }

  """
  @type matched_policy() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      matched_statement() :: %{
        "evaluatedEffect" => list(any()),
        "sid" => [String.t() | atom()]
      }

  """
  @type matched_statement() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_info() :: %{
        "attachedTo" => list(attached_to()),
        "inline" => [boolean()],
        "policySource" => map(),
        "type" => list(any()),
        "uri" => [String.t() | atom()]
      }

  """
  @type policy_info() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      policy_override() :: %{
        "policyDocument" => [any()],
        "policyUri" => String.t() | atom()
      }

  """
  @type policy_override() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_request_authorization_policies_input() :: %{
        required("policyOverrides") => list(policy_override())
      }

  """
  @type test_request_authorization_policies_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      test_request_authorization_policies_output() :: %{
        "evaluations" => list(evaluation()),
        "requestContext" => map()
      }

  """
  @type test_request_authorization_policies_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @type get_request_authorization_details_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_request_authorization_policy_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type test_request_authorization_policies_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2018-05-10",
      content_type: "application/json",
      credential_scope: nil,
      endpoint_prefix: "iam-toolbox",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "IAM Toolbox",
      signature_version: "v4",
      signing_name: "iam",
      target_prefix: nil
    }
  end

  @doc """
  Retrieves the authorization details for a specific access denied request.

  The details include the request context, the evaluations performed, and the
  policies that were evaluated.

  Use this operation to understand why a request was denied. Supported services
  include an authorization ID in the access denied error message. Pass that ID to
  this operation to retrieve the details.

  To retrieve the content for a policy in the `policies` list, call
  `GetRequestAuthorizationPolicy`.

  To test how the request would evaluate with one or more replacement policy
  documents, call `TestRequestAuthorizationPolicies`.

  Authorization details are available for at least 24 hours after the denial.

  To use this operation, you must have the `iam:GetRequestAuthorizationDetails`
  permission.
  """
  @spec get_request_authorization_details(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_request_authorization_details_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_request_authorization_details_errors()}
  def get_request_authorization_details(
        %Client{} = client,
        authorization_id,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/authorization-details/#{AWS.Util.encode_uri(authorization_id)}"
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
  Retrieves a policy that was evaluated for a specific access denied request.

  The operation returns the structured JSON document of the policy that was
  captured with the original authorization request. It doesn't retrieve the
  current version of the policy.

  For some AWS services and policy types, IAM might internally use an optimized
  version of the policy. The optimized policy contains only the parts of the
  policy that are necessary to evaluate the request. The optimization doesn't
  change the result of the evaluation. The returned policy document can differ
  from the original policy in the following ways:

    * Statements that apply to services that aren't involved in the
  authorization might be missing.

    * In the statements that remain, the `Action` element might list
          only the actions required by the service to authorize your request.

    * If no statement is necessary to evaluate the request, IAM might
  replace the entire content of the policy with a single statement that has the
  `Sid` value `DummyImplicitDeny`. This statement uses `"Effect": "Allow"` with
  `"NotAction": "*"`, so it allows nothing.

  A `DummyImplicitDeny` statement doesn't mean that your policy is empty. Don't
  conclude from an optimized policy that a statement is missing from your policy,
  and don't use the returned document as a new version of the policy. To see the
  complete policy, use its source or its current version.

  Specify the authorization ID from the access denied error message and the policy
  URI returned by `GetRequestAuthorizationDetails` for the same authorization ID.

  To call `GetRequestAuthorizationPolicy`, the calling principal must belong to
  the organization recorded for the principal that made the denied request. If no
  organization was recorded, the calling principal must belong to the recorded
  account.

  To use this operation, you must have the `iam:GetRequestAuthorizationPolicy`
  permission.
  """
  @spec get_request_authorization_policy(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_request_authorization_policy_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_request_authorization_policy_errors()}
  def get_request_authorization_policy(
        %Client{} = client,
        authorization_id,
        policy_uri,
        options \\ []
      ) do
    url_path = "/authorization-details/#{AWS.Util.encode_uri(authorization_id)}/policy"
    headers = []
    query_params = []

    query_params =
      if !is_nil(policy_uri) do
        [{"policyUri", policy_uri} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Re-evaluates a copy of a captured authorization request after replacing one or
  more policies that were evaluated for the request.

  The operation uses the replacement documents that you provide and the captured
  versions of policies that you don't replace.

  This operation doesn't update any policy, change the captured authorization
  data, or make the original AWS API request.

  For each replacement, specify a policy URI returned by
  `GetRequestAuthorizationDetails` for the same authorization ID. For a managed
  policy, the URI is the policy ARN. For an inline policy, the URI is an
  identifier generated by AWS. Provide a complete replacement policy document as a
  JSON object. You can replace up to 10 policies in one request.

  Returns the request context and the evaluations the service produces with the
  replacement documents and the captured versions of policies that you don't
  replace. The response doesn't include the policy list. Call
  `GetRequestAuthorizationDetails` to retrieve the original policy list.

  To call `TestRequestAuthorizationPolicies`, the calling principal must belong to
  the organization recorded for the principal that made the denied request. If no
  organization was recorded, the calling principal must belong to the recorded
  account.

  To use this operation, you must have the `iam:TestRequestAuthorizationPolicies`
  permission.
  """
  @spec test_request_authorization_policies(
          map(),
          String.t() | atom(),
          test_request_authorization_policies_input(),
          list()
        ) ::
          {:ok, test_request_authorization_policies_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, test_request_authorization_policies_errors()}
  def test_request_authorization_policies(
        %Client{} = client,
        authorization_id,
        input,
        options \\ []
      ) do
    url_path = "/authorization-details/#{AWS.Util.encode_uri(authorization_id)}/test"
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
