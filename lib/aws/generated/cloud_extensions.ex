# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.CloudExtensions do
  @moduledoc """
  AWS Cloud Extensions runs extensions on your hosts.

  An extension is a WebAssembly module that an AWS service publishes, and the
  Cloud Extensions Runtime runs it on a host and serves it to local clients. Use
  this API to find released extensions, add them to profiles as profile entries,
  and configure each entry's version policy, settings, approved capabilities, and
  authentication. A Cloud Extensions Runtime syncs one profile and runs that
  profile's entries.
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

      array_setting() :: %{
        "itemDefinition" => list(),
        "maxLength" => integer(),
        "minLength" => integer()
      }

  """
  @type array_setting() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      aws_service_capability() :: %{
        "services" => map()
      }

  """
  @type aws_service_capability() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      boolean_setting() :: %{
        "default" => [boolean()]
      }

  """
  @type boolean_setting() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      capability() :: %{
        "definition" => list(),
        "id" => String.t() | atom(),
        "purpose" => String.t() | atom(),
        "required" => [boolean()]
      }

  """
  @type capability() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "conflict" => list(),
        "message" => [String.t() | atom()]
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_profile_entry_input() :: %{
        optional("approve") => list(String.t() | atom()),
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("executionRole") => String.t() | atom(),
        optional("interfaces") => map(),
        optional("name") => String.t() | atom(),
        optional("settings") => any(),
        optional("tags") => map(),
        optional("versionPolicy") => version_policy(),
        required("extensionIdentifier") => String.t() | atom()
      }

  """
  @type create_profile_entry_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_profile_entry_output() :: %{
        "approvedCapabilities" => map(),
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "effectiveSettings" => any(),
        "executionRole" => String.t() | atom(),
        "extensionDisplayName" => String.t() | atom(),
        "extensionId" => String.t() | atom(),
        "id" => String.t() | atom(),
        "inherited" => extension_defaults(),
        "interfaces" => map(),
        "latestVersion" => String.t() | atom(),
        "name" => String.t() | atom(),
        "profileId" => String.t() | atom(),
        "profileName" => String.t() | atom(),
        "resolvedVersion" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "versionPolicy" => version_policy()
      }

  """
  @type create_profile_entry_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_profile_input() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("extensionDefaults") => extension_defaults(),
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_profile_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_profile_output() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "entryCount" => [integer()],
        "extensionDefaults" => extension_defaults(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type create_profile_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_profile_entry_input() :: %{}

  """
  @type delete_profile_entry_input() :: %{}

  @typedoc """

  ## Example:

      delete_profile_input() :: %{}

  """
  @type delete_profile_input() :: %{}

  @typedoc """

  ## Example:

      dependency_state_conflict() :: %{
        "dependency" => [String.t() | atom()],
        "identifier" => [String.t() | atom()],
        "problem" => [String.t() | atom()],
        "state" => [String.t() | atom()]
      }

  """
  @type dependency_state_conflict() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      duplicate_value_conflict() :: %{
        "conflictsWith" => [String.t() | atom()],
        "field" => [String.t() | atom()],
        "value" => [String.t() | atom()]
      }

  """
  @type duplicate_value_conflict() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      exec_capability() :: %{
        "args" => list(String.t() | atom()),
        "command" => String.t() | atom(),
        "timeoutInSeconds" => integer()
      }

  """
  @type exec_capability() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      extension_configuration() :: %{
        "capabilities" => list(capability()),
        "interfaces" => list(interface()),
        "settings" => list(setting())
      }

  """
  @type extension_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      extension_defaults() :: %{
        "executionRole" => String.t() | atom(),
        "interfaceDefaults" => interface_defaults()
      }

  """
  @type extension_defaults() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      extension_key() :: %{
        "accessKeyId" => String.t() | atom(),
        "secretKey" => list()
      }

  """
  @type extension_key() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      extension_summary() :: %{
        "arn" => String.t() | atom(),
        "displayName" => String.t() | atom(),
        "documentationLink" => String.t() | atom(),
        "id" => String.t() | atom(),
        "overview" => String.t() | atom(),
        "releaseNotes" => String.t() | atom(),
        "releasedAt" => non_neg_integer(),
        "version" => String.t() | atom()
      }

  """
  @type extension_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      field_constraint() :: %{
        "constraint" => [String.t() | atom()],
        "constraintValuesFrom" => list([String.t() | atom()]()),
        "field" => [String.t() | atom()],
        "value" => [String.t() | atom()]
      }

  """
  @type field_constraint() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      file_system_capability() :: %{
        "accessMode" => list(any()),
        "createMode" => list(any()),
        "directory" => String.t() | atom(),
        "paths" => list(String.t() | atom())
      }

  """
  @type file_system_capability() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      float_setting() :: %{
        "default" => [float()],
        "max" => [float()],
        "min" => [float()]
      }

  """
  @type float_setting() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_extension_input() :: %{
        optional("extensionVersion") => String.t() | atom()
      }

  """
  @type get_extension_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_extension_output() :: %{
        "arn" => String.t() | atom(),
        "configuration" => extension_configuration(),
        "description" => String.t() | atom(),
        "displayName" => String.t() | atom(),
        "documentationLink" => String.t() | atom(),
        "id" => String.t() | atom(),
        "overview" => String.t() | atom(),
        "releaseNotes" => String.t() | atom(),
        "releasedAt" => non_neg_integer(),
        "version" => String.t() | atom()
      }

  """
  @type get_extension_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_profile_entry_input() :: %{}

  """
  @type get_profile_entry_input() :: %{}

  @typedoc """

  ## Example:

      get_profile_entry_output() :: %{
        "approvedCapabilities" => map(),
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "effectiveSettings" => any(),
        "executionRole" => String.t() | atom(),
        "extensionDisplayName" => String.t() | atom(),
        "extensionId" => String.t() | atom(),
        "id" => String.t() | atom(),
        "inherited" => extension_defaults(),
        "interfaces" => map(),
        "latestVersion" => String.t() | atom(),
        "name" => String.t() | atom(),
        "profileId" => String.t() | atom(),
        "profileName" => String.t() | atom(),
        "resolvedVersion" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "versionPolicy" => version_policy()
      }

  """
  @type get_profile_entry_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_profile_input() :: %{}

  """
  @type get_profile_input() :: %{}

  @typedoc """

  ## Example:

      get_profile_output() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "entryCount" => [integer()],
        "extensionDefaults" => extension_defaults(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_profile_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      group_setting() :: %{
        "capabilities" => list(capability()),
        "settings" => list(setting())
      }

  """
  @type group_setting() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      http_interface_defaults() :: %{
        "authentication" => list()
      }

  """
  @type http_interface_defaults() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      http_interface_options() :: %{
        "authentication" => list(),
        "basePath" => String.t() | atom()
      }

  """
  @type http_interface_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      integer_setting() :: %{
        "default" => [float()],
        "max" => [float()],
        "min" => [float()]
      }

  """
  @type integer_setting() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      interface() :: %{
        "id" => String.t() | atom()
      }

  """
  @type interface() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      interface_defaults() :: %{
        "http" => http_interface_defaults()
      }

  """
  @type interface_defaults() :: %{(String.t() | atom()) => any()}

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

      list_extension_versions_input() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("versionSelector") => String.t() | atom()
      }

  """
  @type list_extension_versions_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_extension_versions_output() :: %{
        "items" => list(extension_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_extension_versions_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_extensions_input() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_extensions_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_extensions_output() :: %{
        "items" => list(extension_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_extensions_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_profile_entries_input() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_profile_entries_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_profile_entries_output() :: %{
        "items" => list(profile_entry_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_profile_entries_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_profiles_input() :: %{
        optional("maxResults") => integer(),
        optional("name") => String.t() | atom(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_profiles_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_profiles_output() :: %{
        "items" => list(profile_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_profiles_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_input() :: %{}

  """
  @type list_tags_for_resource_input() :: %{}

  @typedoc """

  ## Example:

      list_tags_for_resource_output() :: %{
        "tags" => map()
      }

  """
  @type list_tags_for_resource_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      profile_entry_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "extensionDisplayName" => String.t() | atom(),
        "extensionId" => String.t() | atom(),
        "id" => String.t() | atom(),
        "latestVersion" => String.t() | atom(),
        "name" => String.t() | atom(),
        "profileId" => String.t() | atom(),
        "profileName" => String.t() | atom(),
        "resolvedVersion" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "versionPolicy" => version_policy()
      }

  """
  @type profile_entry_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      profile_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "entryCount" => [integer()],
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type profile_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "identifier" => [String.t() | atom()],
        "message" => [String.t() | atom()],
        "resourceType" => [String.t() | atom()]
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_state_conflict() :: %{
        "problem" => [String.t() | atom()],
        "state" => [String.t() | atom()]
      }

  """
  @type resource_state_conflict() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      runtime_credentials() :: %{}

  """
  @type runtime_credentials() :: %{}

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

      setting() :: %{
        "activeWhen" => String.t() | atom(),
        "definition" => list(),
        "description" => String.t() | atom(),
        "displayName" => String.t() | atom(),
        "id" => String.t() | atom(),
        "required" => [boolean()]
      }

  """
  @type setting() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      string_setting() :: %{
        "default" => String.t() | atom(),
        "enum" => list(String.t() | atom()),
        "format" => list(any()),
        "maxLength" => integer(),
        "minLength" => integer(),
        "pattern" => String.t() | atom()
      }

  """
  @type string_setting() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_input() :: %{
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
        "message" => [String.t() | atom()],
        "retryAfterSeconds" => [integer()]
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_input() :: %{
        required("tagKeys") => list(String.t() | atom())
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

      update_profile_entry_input() :: %{
        optional("approve") => list(String.t() | atom()),
        optional("description") => String.t() | atom(),
        optional("executionRole") => String.t() | atom(),
        optional("interfaces") => map(),
        optional("name") => String.t() | atom(),
        optional("settings") => any(),
        optional("versionPolicy") => version_policy()
      }

  """
  @type update_profile_entry_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_profile_entry_output() :: %{
        "approvedCapabilities" => map(),
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "effectiveSettings" => any(),
        "executionRole" => String.t() | atom(),
        "extensionDisplayName" => String.t() | atom(),
        "extensionId" => String.t() | atom(),
        "id" => String.t() | atom(),
        "inherited" => extension_defaults(),
        "interfaces" => map(),
        "latestVersion" => String.t() | atom(),
        "name" => String.t() | atom(),
        "profileId" => String.t() | atom(),
        "profileName" => String.t() | atom(),
        "resolvedVersion" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "versionPolicy" => version_policy()
      }

  """
  @type update_profile_entry_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_profile_input() :: %{
        optional("description") => String.t() | atom(),
        optional("extensionDefaults") => extension_defaults(),
        optional("name") => String.t() | atom()
      }

  """
  @type update_profile_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_profile_output() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "entryCount" => [integer()],
        "extensionDefaults" => extension_defaults(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type update_profile_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "errors" => list(list()),
        "message" => [String.t() | atom()],
        "reason" => list(any())
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      version_policy() :: %{
        "updateStrategy" => list(any()),
        "versionSelector" => String.t() | atom()
      }

  """
  @type version_policy() :: %{(String.t() | atom()) => any()}

  @type create_profile_errors() ::
          validation_exception() | service_quota_exceeded_exception() | conflict_exception()

  @type create_profile_entry_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | conflict_exception()

  @type delete_profile_errors() ::
          validation_exception() | resource_not_found_exception() | conflict_exception()

  @type delete_profile_entry_errors() ::
          validation_exception() | resource_not_found_exception() | conflict_exception()

  @type get_extension_errors() :: validation_exception() | resource_not_found_exception()

  @type get_profile_errors() :: validation_exception() | resource_not_found_exception()

  @type get_profile_entry_errors() :: validation_exception() | resource_not_found_exception()

  @type list_extension_versions_errors() ::
          validation_exception() | resource_not_found_exception()

  @type list_extensions_errors() :: validation_exception()

  @type list_profile_entries_errors() :: validation_exception() | resource_not_found_exception()

  @type list_profiles_errors() :: validation_exception()

  @type list_tags_for_resource_errors() :: validation_exception() | resource_not_found_exception()

  @type tag_resource_errors() :: validation_exception() | resource_not_found_exception()

  @type untag_resource_errors() :: validation_exception() | resource_not_found_exception()

  @type update_profile_errors() ::
          validation_exception() | resource_not_found_exception() | conflict_exception()

  @type update_profile_entry_errors() ::
          validation_exception() | resource_not_found_exception() | conflict_exception()

  def metadata do
    %{
      api_version: "2026-11-29",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "cloudextensions",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "CloudExtensions",
      signature_version: "v4",
      signing_name: "cloudextensions",
      target_prefix: nil
    }
  end

  @doc """
  Creates a new profile.

  The profile name must be unique within the account.
  """
  @spec create_profile(map(), create_profile_input(), list()) ::
          {:ok, create_profile_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_profile_errors()}
  def create_profile(%Client{} = client, input, options \\ []) do
    url_path = "/profiles"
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
      201
    )
  end

  @doc """
  Creates a profile entry that binds an extension to a profile.

  The extension must exist and the profile must not already have an entry for that
  extension.
  """
  @spec create_profile_entry(map(), String.t() | atom(), create_profile_entry_input(), list()) ::
          {:ok, create_profile_entry_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_profile_entry_errors()}
  def create_profile_entry(%Client{} = client, profile_identifier, input, options \\ []) do
    url_path = "/profiles/#{AWS.Util.encode_uri(profile_identifier)}/entries"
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
      201
    )
  end

  @doc """
  Deletes a profile and its profile entries.
  """
  @spec delete_profile(map(), String.t() | atom(), delete_profile_input(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_profile_errors()}
  def delete_profile(%Client{} = client, identifier, input, options \\ []) do
    url_path = "/profiles/#{AWS.Util.encode_uri(identifier)}"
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
      204
    )
  end

  @doc """
  Removes a profile entry, unbinding the extension from the profile.
  """
  @spec delete_profile_entry(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_profile_entry_input(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_profile_entry_errors()}
  def delete_profile_entry(
        %Client{} = client,
        identifier,
        profile_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/profiles/#{AWS.Util.encode_uri(profile_identifier)}/entries/#{AWS.Util.encode_uri(identifier)}"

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
      204
    )
  end

  @doc """
  Retrieves a released extension by its id.

  By default returns the latest version; use the version parameter to retrieve a
  specific release.
  """
  @spec get_extension(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_extension_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_extension_errors()}
  def get_extension(%Client{} = client, identifier, extension_version \\ nil, options \\ []) do
    url_path = "/extensions/#{AWS.Util.encode_uri(identifier)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(extension_version) do
        [{"version", extension_version} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a profile by its identifier (id or name).
  """
  @spec get_profile(map(), String.t() | atom(), list()) ::
          {:ok, get_profile_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_profile_errors()}
  def get_profile(%Client{} = client, identifier, options \\ []) do
    url_path = "/profiles/#{AWS.Util.encode_uri(identifier)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves a profile entry by its profile identifier and entry identifier.
  """
  @spec get_profile_entry(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_profile_entry_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_profile_entry_errors()}
  def get_profile_entry(%Client{} = client, identifier, profile_identifier, options \\ []) do
    url_path =
      "/profiles/#{AWS.Util.encode_uri(profile_identifier)}/entries/#{AWS.Util.encode_uri(identifier)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the released versions of an extension, newest first, optionally filtered
  by a version selector.
  """
  @spec list_extension_versions(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_extension_versions_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_extension_versions_errors()}
  def list_extension_versions(
        %Client{} = client,
        identifier,
        max_results \\ nil,
        next_token \\ nil,
        version_selector \\ nil,
        options \\ []
      ) do
    url_path = "/extensions/#{AWS.Util.encode_uri(identifier)}/versions"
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
      if !is_nil(version_selector) do
        [{"versionSelector", version_selector} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists released extensions.

  Returns the latest version of each extension.
  """
  @spec list_extensions(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_extensions_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_extensions_errors()}
  def list_extensions(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/extensions"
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
  Lists profile entries for a given profile.
  """
  @spec list_profile_entries(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_profile_entries_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_profile_entries_errors()}
  def list_profile_entries(
        %Client{} = client,
        profile_identifier,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/profiles/#{AWS.Util.encode_uri(profile_identifier)}/entries"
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
  Lists profiles in the account, optionally filtered by name.
  """
  @spec list_profiles(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_profiles_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_profiles_errors()}
  def list_profiles(
        %Client{} = client,
        max_results \\ nil,
        name \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/profiles"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"maxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(name) do
        [{"name", name} | query_params]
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
  Lists the tags on a profile or profile entry.
  """
  @spec list_tags_for_resource(map(), String.t() | atom(), list()) ::
          {:ok, list_tags_for_resource_output(), any()}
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
  Adds tags to a profile or profile entry.

  A tag whose key the resource already has replaces that tag's value.
  """
  @spec tag_resource(map(), String.t() | atom(), tag_resource_input(), list()) ::
          {:ok, tag_resource_output(), any()}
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
      204
    )
  end

  @doc """
  Removes tags from a profile or profile entry.
  """
  @spec untag_resource(map(), String.t() | atom(), untag_resource_input(), list()) ::
          {:ok, untag_resource_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, untag_resource_errors()}
  def untag_resource(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/tags/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"tagKeys", "tagKeys"}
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
      204
    )
  end

  @doc """
  Updates a profile's mutable properties.

  Only provided fields are changed; omitted fields remain unchanged.
  """
  @spec update_profile(map(), String.t() | atom(), update_profile_input(), list()) ::
          {:ok, update_profile_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_profile_errors()}
  def update_profile(%Client{} = client, identifier, input, options \\ []) do
    url_path = "/profiles/#{AWS.Util.encode_uri(identifier)}"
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
  Updates a profile entry's configuration.

  Only provided fields are changed; omitted fields remain unchanged.
  """
  @spec update_profile_entry(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_profile_entry_input(),
          list()
        ) ::
          {:ok, update_profile_entry_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_profile_entry_errors()}
  def update_profile_entry(
        %Client{} = client,
        identifier,
        profile_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/profiles/#{AWS.Util.encode_uri(profile_identifier)}/entries/#{AWS.Util.encode_uri(identifier)}"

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
