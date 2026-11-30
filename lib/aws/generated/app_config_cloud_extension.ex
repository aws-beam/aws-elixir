# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.AppConfigCloudExtension do
  @moduledoc """
  Serves AWS AppConfig configurations and feature flags from a local cache through
  the AWS Cloud Extensions runtime.

  By default, send requests to http://localhost:5333/appconfig.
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
      
      bad_gateway_exception() :: %{
        "extension" => [String.t() | atom()],
        "message" => [String.t() | atom()],
        "reason" => list(any()),
        "version" => [String.t() | atom()]
      }
      
  """
  @type bad_gateway_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      enum_constraint() :: %{
        "allowed" => list([String.t() | atom()]())
      }
      
  """
  @type enum_constraint() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      field_constraint() :: %{
        "constraint" => list(),
        "field" => [String.t() | atom()],
        "value" => [String.t() | atom()]
      }
      
  """
  @type field_constraint() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_configuration_request() :: %{
        required("application") => String.t() | atom(),
        required("configuration") => String.t() | atom(),
        required("environment") => String.t() | atom()
      }
      
  """
  @type get_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_configuration_response() :: %{
        "content" => binary(),
        "contentType" => [String.t() | atom()],
        "revision" => [String.t() | atom()],
        "versionLabel" => [String.t() | atom()]
      }
      
  """
  @type get_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_flag_request() :: %{
        optional("context") => map(),
        required("application") => String.t() | atom(),
        required("configuration") => String.t() | atom(),
        required("environment") => String.t() | atom(),
        required("flag") => String.t() | atom()
      }
      
  """
  @type get_flag_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_flag_response() :: %{
        "attributes" => map(),
        "enabled" => [boolean()],
        "variant" => [String.t() | atom()]
      }
      
  """
  @type get_flag_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      internal_server_exception() :: %{
        "message" => [String.t() | atom()]
      }
      
  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      length_constraint() :: %{
        "max" => [float()],
        "min" => [float()],
        "tested" => [float()]
      }
      
  """
  @type length_constraint() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      loop_detected_exception() :: %{
        "message" => [String.t() | atom()]
      }
      
  """
  @type loop_detected_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      pattern_constraint() :: %{
        "pattern" => [String.t() | atom()]
      }
      
  """
  @type pattern_constraint() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      range_constraint() :: %{
        "max" => [float()],
        "min" => [float()]
      }
      
  """
  @type range_constraint() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      request_entity_too_large_exception() :: %{
        "message" => [String.t() | atom()]
      }
      
  """
  @type request_entity_too_large_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      semantic_error() :: %{
        "item" => [String.t() | atom()],
        "problem" => [String.t() | atom()],
        "value" => [String.t() | atom()]
      }
      
  """
  @type semantic_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      service_unavailable_exception() :: %{
        "extension" => [String.t() | atom()],
        "message" => [String.t() | atom()],
        "reason" => list(any())
      }
      
  """
  @type service_unavailable_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      throttling_exception() :: %{
        "extension" => [String.t() | atom()],
        "message" => [String.t() | atom()],
        "reason" => list(any()),
        "retryAfterSeconds" => [integer()]
      }
      
  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      type_constraint() :: %{
        "expected" => [String.t() | atom()]
      }
      
  """
  @type type_constraint() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      upgrade_required_exception() :: %{
        "extension" => [String.t() | atom()],
        "message" => [String.t() | atom()],
        "reason" => list(any()),
        "version" => [String.t() | atom()]
      }
      
  """
  @type upgrade_required_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validation_exception() :: %{
        "errors" => list(list()),
        "message" => [String.t() | atom()],
        "reason" => list(any())
      }
      
  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  def metadata do
    %{
      api_version: "2024-10-09",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "appconfigcloudextension",
      global?: false,
      hostname: nil,
      protocol: "json",
      service_id: "AppConfigCloudExtension",
      signature_version: "v4",
      signing_name: "appconfig",
      target_prefix: "AppConfig"
    }
  end

  @doc """
  Returns the latest deployed configuration for an application, environment, and
  configuration
  profile, served from the Extension's local cache.

  The Extension keeps the cache current by polling
  AWS AppConfig in the background, so repeated calls don't call AWS AppConfig.
  """
  @spec get_configuration(map(), get_configuration_request(), list()) ::
          {:ok, get_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def get_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetConfiguration", input, options)
  end

  @doc """
  Returns one flag of a feature flag configuration profile from the Extension's
  local cache.

  For a
  profile with variants, the flag's rules are evaluated locally against the
  request context.
  """
  @spec get_flag(map(), get_flag_request(), list()) ::
          {:ok, get_flag_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def get_flag(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetFlag", input, options)
  end
end
