# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.CredentialBroker do
  @moduledoc """
  AWS IAM CredentialBroker

  AWS IAM CredentialBroker manages credentials that your workloads use to call
  non-AWS parties.

  A workload presents its AWS IAM credentials, and the broker returns a credential
  obtained from the third party — exchanging and refreshing it against the
  authorization server on the workload's behalf — so the workload never holds the
  third party's long-lived secrets. Credential providers are configured with the
  AWS IAM CredentialBroker Control API. The operations here retrieve credentials
  from a provider that already exists.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:

      access_denied_exception() :: %{
        "message" => [String.t() | atom()],
        "reason" => list(any())
      }

  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      complete_o_auth_session_binding_request() :: %{
        required("sessionUri") => String.t() | atom()
      }

  """
  @type complete_o_auth_session_binding_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      complete_o_auth_session_binding_response() :: %{
        "sessionUri" => String.t() | atom()
      }

  """
  @type complete_o_auth_session_binding_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => [String.t() | atom()],
        "reason" => list(any()),
        "resourceId" => [String.t() | atom()],
        "resourceType" => [String.t() | atom()]
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_api_key_request() :: %{
        required("credentialProviderArn") => String.t() | atom()
      }

  """
  @type get_api_key_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_api_key_response() :: %{
        "apiKey" => String.t() | atom()
      }

  """
  @type get_api_key_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_o_auth_token_request() :: %{
        optional("audiences") => list(String.t() | atom()),
        optional("customParameters") => map(),
        optional("forceAuthentication") => [boolean()],
        optional("resources") => list(String.t() | atom()),
        optional("scopes") => list(String.t() | atom()),
        optional("sessionUri") => String.t() | atom(),
        required("credentialProviderArn") => String.t() | atom(),
        required("grantType") => list(any())
      }

  """
  @type get_o_auth_token_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_o_auth_token_response() :: %{
        "accessToken" => String.t() | atom(),
        "expiresAt" => [non_neg_integer()],
        "sessionStatus" => list(any())
      }

  """
  @type get_o_auth_token_response() :: %{(String.t() | atom()) => any()}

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

      resource_not_found_exception() :: %{
        "message" => [String.t() | atom()],
        "resourceId" => [String.t() | atom()],
        "resourceType" => [String.t() | atom()]
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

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

      service_unavailable_exception() :: %{
        "message" => [String.t() | atom()],
        "retryAfterSeconds" => [integer()]
      }

  """
  @type service_unavailable_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_o_auth_session_request() :: %{
        optional("audiences") => list(String.t() | atom()),
        optional("customParameters") => map(),
        optional("customState") => String.t() | atom(),
        optional("resources") => list(String.t() | atom()),
        optional("scopes") => list(String.t() | atom()),
        required("credentialProviderArn") => String.t() | atom(),
        required("sessionBindingUrl") => String.t() | atom()
      }

  """
  @type start_o_auth_session_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_o_auth_session_response() :: %{
        "accessToken" => String.t() | atom(),
        "authorizationUrl" => String.t() | atom(),
        "expiresAt" => [non_neg_integer()],
        "sessionStatus" => list(any()),
        "sessionUri" => String.t() | atom()
      }

  """
  @type start_o_auth_session_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      throttling_exception() :: %{
        "message" => [String.t() | atom()],
        "retryAfterSeconds" => [integer()]
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "message" => [String.t() | atom()],
        "reason" => list(any())
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @type complete_o_auth_session_binding_errors() ::
          validation_exception()
          | throttling_exception()
          | service_unavailable_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_api_key_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_o_auth_token_errors() ::
          validation_exception()
          | throttling_exception()
          | service_unavailable_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type start_o_auth_session_errors() ::
          validation_exception()
          | throttling_exception()
          | service_unavailable_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2026-07-01",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "credentialbroker",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "CredentialBroker",
      signature_version: "v4",
      signing_name: "credentialbroker",
      target_prefix: nil
    }
  end

  @doc """
  Completes a consent session.

  Call this from the handler at your session-binding URL, over a session carrying
  the same end-user identity that started the flow. On a match the broker obtains
  the token and holds it for later retrieval. On a mismatch it fails with
  AccessDeniedException and reason SESSION_BINDING_IDENTITY_MISMATCH, and no token
  is kept.
  """
  @spec complete_o_auth_session_binding(map(), complete_o_auth_session_binding_request(), list()) ::
          {:ok, complete_o_auth_session_binding_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, complete_o_auth_session_binding_errors()}
  def complete_o_auth_session_binding(%Client{} = client, input, options \\ []) do
    url_path = "/CompleteOAuthSessionBinding"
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
  Retrieves the API key held by an API key credential provider.

  The broker reads the key from the AWS Secrets Manager secret the provider was
  configured with and returns it, so your workload does not need its own access to
  that secret.
  """
  @spec get_api_key(map(), get_api_key_request(), list()) ::
          {:ok, get_api_key_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_api_key_errors()}
  def get_api_key(%Client{} = client, input, options \\ []) do
    url_path = "/GetApiKey"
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
  Retrieves an OAuth access token from a credential provider.

  The broker authenticates to the provider's authorization server with the client
  credentials configured on the provider, obtains a token, and returns it — so
  your workload never handles the provider's client secret.

  The broker caches the access token it obtains until that token expires, or for
  up to one hour when the token's own lifetime is longer than an hour. A call made
  while a cached token is still valid returns that token instead of requesting a
  new one; set `forceAuthentication` to bypass the cache and force a fresh request
  to the authorization server.

  The grant type you name must be one the provider allows. CLIENT_CREDENTIALS
  returns a token representing the workload itself; TOKEN_EXCHANGE returns a token
  that preserves the identity of the caller the workload is acting for;
  AUTHORIZATION_CODE returns a token representing an end user who granted consent,
  and requires a consent session that user has already completed, named in
  `sessionUri`; JWT_AUTHORIZATION_GRANT presents a signed JWT as the grant, so no
  client secret is sent on the token request. Of the supported vendors, only
  Microsoft Entra ID accepts this grant today: Entra implements on-behalf-of
  delegation with the RFC 7523 JWT bearer grant
  (`urn:ietf:params:oauth:grant-type:jwt-bearer`), where other authorization
  servers use RFC 8693 token exchange.
  """
  @spec get_o_auth_token(map(), get_o_auth_token_request(), list()) ::
          {:ok, get_o_auth_token_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_o_auth_token_errors()}
  def get_o_auth_token(%Client{} = client, input, options \\ []) do
    url_path = "/oauth2/token"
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
  Starts a consent session so an end user can authorize the broker to obtain
  tokens on their behalf.

  Returns a URL to send the user's browser to, and a handle identifying the
  session.

  Call this when GetOAuthToken returns no token for a provider that requires user
  consent. When a valid token is already available, this returns it directly and
  no consent is needed.

  The operation is not idempotent and takes no idempotency token: it is an OAuth
  consent-flow step rather than durable resource creation. A replayed session is
  rejected by `CompleteOAuthSessionBinding` with `SESSION_STATE_CONFLICT`.
  """
  @spec start_o_auth_session(map(), start_o_auth_session_request(), list()) ::
          {:ok, start_o_auth_session_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_o_auth_session_errors()}
  def start_o_auth_session(%Client{} = client, input, options \\ []) do
    url_path = "/StartOAuthSession"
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
