# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.CODAAccess do
  @moduledoc """
  Amazon Web Services IAM CODA Access provides access to the IAM role that a
  capability grant has in its linked account.

  An operator is a principal that an access group's resource policy allows to call
  IssueGrantContext. The operator specifies an access group and a capability
  grant. If the access group's resource policy allows the operator, the grant is
  associated with the access group, the grant is `ACTIVE`, and its delegation is
  `ACCEPTED`, IAM CODA returns a grant context, which the operator presents to the
  STS AssumeRole operation to obtain credentials. No grant context is issued for a
  `DELEGATION_ONLY` grant, which has no role. Capability providers call the
  IssueGrantContext operation of IAM CODA Capability instead. To manage
  capabilities, delegations, and access groups, use the IAM CODA API.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:
      
      access_denied_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      grant_context() :: %{
        "ExpiresAt" => non_neg_integer(),
        "ProvidedContext" => provided_context(),
        "RequestId" => String.t() | atom(),
        "RoleArn" => String.t() | atom()
      }
      
  """
  @type grant_context() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      internal_server_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      issue_grant_context_input() :: %{
        required("AccessGroupArn") => String.t() | atom(),
        required("CapabilityGrantArn") => String.t() | atom()
      }
      
  """
  @type issue_grant_context_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      issue_grant_context_output() :: %{
        "GrantContext" => grant_context()
      }
      
  """
  @type issue_grant_context_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      provided_context() :: %{
        "ContextAssertion" => String.t() | atom(),
        "ProviderArn" => String.t() | atom()
      }
      
  """
  @type provided_context() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      throttling_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validation_exception() :: %{
        "Message" => String.t() | atom()
      }
      
  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @type issue_grant_context_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2026-10-07",
      content_type: "application/x-amz-json-1.0",
      credential_scope: nil,
      endpoint_prefix: "coda-access",
      global?: false,
      hostname: nil,
      protocol: "json",
      service_id: "CODA Access",
      signature_version: "v4",
      signing_name: "coda-access",
      target_prefix: "CODAAccess_20261007"
    }
  end

  @doc """
  Returns a grant context for a capability grant.

  To assume the grant's role, call the STS AssumeRole operation with the grant
  context's `RoleArn` as the role to assume and its `ProvidedContext` as an entry
  in `ProvidedContexts`. You must have permission for `sts:AssumeRole` and
  `sts:SetContext` on the role.

  The access group's resource policy must allow you, and the grant must be
  associated with the access group. The grant must be `ACTIVE` and of type
  `DELEGATION_AND_ACCESS`, and its delegation must be `ACCEPTED` and not about to
  expire. Otherwise, or if the access group or the grant does not exist or is not
  in your account, the operation fails with `AccessDeniedException`. The session
  context mapping of your account must set `Operator` and `OperatorEntity`, and
  both must resolve for the calling principal; otherwise, the operation fails with
  `ValidationException`.

  The grant context is valid only for the calling principal and only for the role
  in its `RoleArn`. The session that you obtain lasts up to 1 hour and ends no
  later than the delegation's `ExpiresAt`. IAM CODA does not issue credentials,
  and a grant context does not guarantee that the role's trust policy allows you
  to assume the role. Each call returns a new grant context, and an unused grant
  context expires.
  """
  @spec issue_grant_context(map(), issue_grant_context_input(), list()) ::
          {:ok, issue_grant_context_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, issue_grant_context_errors()}
  def issue_grant_context(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "IssueGrantContext", input, options)
  end
end
