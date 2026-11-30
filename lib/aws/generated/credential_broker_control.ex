# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.CredentialBrokerControl do
  @moduledoc """
  AWS IAM CredentialBroker Control

  AWS IAM CredentialBroker obtains, refreshes, authorizes and vaults credentials
  issued by external identity providers and authorization servers on behalf of
  your workloads, so the workloads never handle long-lived secrets directly.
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

      api_key_credential_provider_configuration_input() :: %{
        "apiKeySecretInput" => list()
      }

  """
  @type api_key_credential_provider_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      api_key_credential_provider_configuration_output() :: %{
        "apiKeySecretOutput" => api_key_secret_output()
      }

  """
  @type api_key_credential_provider_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      api_key_secret_output() :: %{
        "apiKeySecretArn" => String.t() | atom(),
        "apiKeySecretJsonKey" => String.t() | atom(),
        "apiKeySecretSource" => list(any())
      }

  """
  @type api_key_secret_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      atlassian_o_auth_configuration_input() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_input()
      }

  """
  @type atlassian_o_auth_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      atlassian_o_auth_configuration_output() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_output(),
        "oauthDiscovery" => list()
      }

  """
  @type atlassian_o_auth_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      authorization_server_metadata() :: %{
        "authorizationEndpoint" => String.t() | atom(),
        "issuer" => String.t() | atom(),
        "tokenEndpoint" => String.t() | atom()
      }

  """
  @type authorization_server_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      client_authentication_configuration_input() :: %{
        "clientAuthenticationMethod" => list(any()),
        "clientId" => String.t() | atom(),
        "clientSecret" => list()
      }

  """
  @type client_authentication_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      client_authentication_configuration_output() :: %{
        "clientAuthenticationMethod" => list(any()),
        "clientId" => String.t() | atom(),
        "clientSecretArn" => String.t() | atom(),
        "clientSecretJsonKey" => String.t() | atom(),
        "clientSecretSource" => list(any())
      }

  """
  @type client_authentication_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cognito_o_auth_configuration_input() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_input(),
        "cognitoRegion" => String.t() | atom(),
        "onBehalfOfTokenExchangeConfiguration" => on_behalf_of_token_exchange_configuration_input(),
        "userPoolId" => String.t() | atom()
      }

  """
  @type cognito_o_auth_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cognito_o_auth_configuration_output() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_output(),
        "oauthDiscovery" => list(),
        "onBehalfOfTokenExchangeConfiguration" => on_behalf_of_token_exchange_configuration_output()
      }

  """
  @type cognito_o_auth_configuration_output() :: %{(String.t() | atom()) => any()}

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

      create_credential_provider_pool_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("encryptionConfiguration") => list(),
        optional("identityCenterConfiguration") => identity_center_configuration(),
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_credential_provider_pool_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_credential_provider_pool_response() :: %{
        "createdAt" => [non_neg_integer()],
        "credentialProviderPoolArn" => String.t() | atom(),
        "credentialProviderPoolId" => String.t() | atom(),
        "encryptionConfiguration" => list(),
        "identityCenterApplicationArn" => String.t() | atom(),
        "identityCenterConfiguration" => identity_center_configuration(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type create_credential_provider_pool_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_credential_provider_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("tags") => map(),
        required("credentialProviderPoolIdentifier") => String.t() | atom(),
        required("name") => String.t() | atom(),
        required("providerConfigurationInput") => list()
      }

  """
  @type create_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_credential_provider_response() :: %{
        "createdAt" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "credentialProviderId" => String.t() | atom(),
        "credentialProviderPoolId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "providerConfiguration" => list(),
        "providerType" => list(any()),
        "status" => list(any()),
        "statusReason" => String.t() | atom(),
        "tags" => map(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type create_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      credential_broker_self_subject_token_source() :: %{}

  """
  @type credential_broker_self_subject_token_source() :: %{}

  @typedoc """

  ## Example:

      credential_provider_pool_summary() :: %{
        "createdAt" => [non_neg_integer()],
        "credentialProviderPoolArn" => String.t() | atom(),
        "credentialProviderPoolId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type credential_provider_pool_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      credential_provider_summary() :: %{
        "createdAt" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "credentialProviderId" => String.t() | atom(),
        "credentialProviderPoolId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "providerType" => list(any()),
        "status" => list(any()),
        "statusReason" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type credential_provider_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_o_auth_configuration_input() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_input(),
        "oauthDiscovery" => list(),
        "onBehalfOfTokenExchangeConfiguration" => on_behalf_of_token_exchange_configuration_input()
      }

  """
  @type custom_o_auth_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_o_auth_configuration_output() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_output(),
        "oauthDiscovery" => list(),
        "onBehalfOfTokenExchangeConfiguration" => on_behalf_of_token_exchange_configuration_output()
      }

  """
  @type custom_o_auth_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      customer_managed_encryption() :: %{
        "kmsKeyIdentifier" => String.t() | atom()
      }

  """
  @type customer_managed_encryption() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_credential_provider_pool_request() :: %{
        required("credentialProviderPoolIdentifier") => String.t() | atom()
      }

  """
  @type delete_credential_provider_pool_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_credential_provider_pool_response() :: %{
        "credentialProviderPoolArn" => String.t() | atom(),
        "credentialProviderPoolId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_credential_provider_pool_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_credential_provider_request() :: %{
        required("credentialProviderIdentifier") => String.t() | atom(),
        required("credentialProviderPoolIdentifier") => String.t() | atom()
      }

  """
  @type delete_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_credential_provider_response() :: %{
        "credentialProviderArn" => String.t() | atom(),
        "credentialProviderId" => String.t() | atom(),
        "credentialProviderPoolId" => String.t() | atom(),
        "providerType" => list(any()),
        "status" => list(any())
      }

  """
  @type delete_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_credential_provider_pool_request() :: %{
        required("credentialProviderPoolIdentifier") => String.t() | atom()
      }

  """
  @type get_credential_provider_pool_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_credential_provider_pool_response() :: %{
        "createdAt" => [non_neg_integer()],
        "credentialProviderPoolArn" => String.t() | atom(),
        "credentialProviderPoolId" => String.t() | atom(),
        "encryptionConfiguration" => list(),
        "identityCenterApplicationArn" => String.t() | atom(),
        "identityCenterConfiguration" => identity_center_configuration(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "statusReason" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type get_credential_provider_pool_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_credential_provider_request() :: %{
        required("credentialProviderIdentifier") => String.t() | atom(),
        required("credentialProviderPoolIdentifier") => String.t() | atom()
      }

  """
  @type get_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_credential_provider_response() :: %{
        "createdAt" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "credentialProviderId" => String.t() | atom(),
        "credentialProviderPoolId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "providerConfiguration" => list(),
        "providerType" => list(any()),
        "status" => list(any()),
        "statusReason" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type get_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      github_o_auth_configuration_input() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_input()
      }

  """
  @type github_o_auth_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      github_o_auth_configuration_output() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_output(),
        "oauthDiscovery" => list()
      }

  """
  @type github_o_auth_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      google_o_auth_configuration_input() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_input()
      }

  """
  @type google_o_auth_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      google_o_auth_configuration_output() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_output(),
        "oauthDiscovery" => list()
      }

  """
  @type google_o_auth_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      identity_center_configuration() :: %{
        "idcInstanceArn" => String.t() | atom()
      }

  """
  @type identity_center_configuration() :: %{(String.t() | atom()) => any()}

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

      linkedin_o_auth_configuration_input() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_input()
      }

  """
  @type linkedin_o_auth_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      linkedin_o_auth_configuration_output() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_output(),
        "oauthDiscovery" => list()
      }

  """
  @type linkedin_o_auth_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_credential_provider_pools_request() :: %{
        optional("maxResults") => [integer()],
        optional("nameContains") => String.t() | atom(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_credential_provider_pools_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_credential_provider_pools_response() :: %{
        "items" => list(credential_provider_pool_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_credential_provider_pools_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_credential_providers_request() :: %{
        optional("maxResults") => [integer()],
        optional("nameContains") => String.t() | atom(),
        optional("nextToken") => String.t() | atom(),
        optional("providerTypes") => list(list(any())()),
        required("credentialProviderPoolIdentifier") => String.t() | atom()
      }

  """
  @type list_credential_providers_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_credential_providers_response() :: %{
        "items" => list(credential_provider_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_credential_providers_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_request() :: %{
        required("resourceArn") => String.t() | atom()
      }

  """
  @type list_tags_for_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_response() :: %{
        "tags" => map()
      }

  """
  @type list_tags_for_resource_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      microsoft_o_auth_configuration_input() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_input(),
        "onBehalfOfTokenExchangeConfiguration" => on_behalf_of_token_exchange_configuration_input(),
        "tenantId" => String.t() | atom()
      }

  """
  @type microsoft_o_auth_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      microsoft_o_auth_configuration_output() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_output(),
        "oauthDiscovery" => list(),
        "onBehalfOfTokenExchangeConfiguration" => on_behalf_of_token_exchange_configuration_output()
      }

  """
  @type microsoft_o_auth_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      o_auth_credential_provider_configuration_input() :: %{
        "allowedGrantTypes" => list(list(any())()),
        "allowedSessionBindingUrls" => list(String.t() | atom()),
        "providerEncryptionConfiguration" => list(),
        "vendorConfigurationInput" => list()
      }

  """
  @type o_auth_credential_provider_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      o_auth_credential_provider_configuration_output() :: %{
        "allowedGrantTypes" => list(list(any())()),
        "allowedSessionBindingUrls" => list(String.t() | atom()),
        "callbackUrls" => list(String.t() | atom()),
        "encryptionConfiguration" => list(),
        "encryptionSource" => list(any()),
        "idcInstanceArn" => String.t() | atom(),
        "identityCenterApplicationArn" => String.t() | atom(),
        "vendorConfigurationOutput" => list()
      }

  """
  @type o_auth_credential_provider_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      okta_o_auth_configuration_input() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_input(),
        "oktaDomain" => String.t() | atom(),
        "onBehalfOfTokenExchangeConfiguration" => on_behalf_of_token_exchange_configuration_input()
      }

  """
  @type okta_o_auth_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      okta_o_auth_configuration_output() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_output(),
        "oauthDiscovery" => list(),
        "onBehalfOfTokenExchangeConfiguration" => on_behalf_of_token_exchange_configuration_output()
      }

  """
  @type okta_o_auth_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      on_behalf_of_token_exchange_configuration_input() :: %{
        "subjectTokenSource" => list(),
        "tokenExchangeActorConfiguration" => token_exchange_actor_configuration_input(),
        "tokenExchangeRequesterConfiguration" => list()
      }

  """
  @type on_behalf_of_token_exchange_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      on_behalf_of_token_exchange_configuration_output() :: %{
        "subjectTokenSource" => list(),
        "tokenExchangeActorConfiguration" => token_exchange_actor_configuration_output(),
        "tokenExchangeRequesterConfiguration" => list()
      }

  """
  @type on_behalf_of_token_exchange_configuration_output() :: %{(String.t() | atom()) => any()}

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

      salesforce_o_auth_configuration_input() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_input(),
        "instanceUrl" => String.t() | atom(),
        "onBehalfOfTokenExchangeConfiguration" => on_behalf_of_token_exchange_configuration_input()
      }

  """
  @type salesforce_o_auth_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      salesforce_o_auth_configuration_output() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_output(),
        "oauthDiscovery" => list(),
        "onBehalfOfTokenExchangeConfiguration" => on_behalf_of_token_exchange_configuration_output()
      }

  """
  @type salesforce_o_auth_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      secret_reference() :: %{
        "jsonKey" => String.t() | atom(),
        "secretId" => String.t() | atom()
      }

  """
  @type secret_reference() :: %{(String.t() | atom()) => any()}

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

      slack_o_auth_configuration_input() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_input()
      }

  """
  @type slack_o_auth_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      slack_o_auth_configuration_output() :: %{
        "clientAuthenticationConfiguration" => client_authentication_configuration_output(),
        "oauthDiscovery" => list()
      }

  """
  @type slack_o_auth_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_request() :: %{
        required("resourceArn") => String.t() | atom(),
        required("tags") => map()
      }

  """
  @type tag_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_response() :: %{}

  """
  @type tag_resource_response() :: %{}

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

      token_exchange_actor_configuration_input() :: %{
        "actorTokenContent" => list(any()),
        "actorTokenScopes" => list(String.t() | atom())
      }

  """
  @type token_exchange_actor_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      token_exchange_actor_configuration_output() :: %{
        "actorTokenContent" => list(any()),
        "actorTokenScopes" => list(String.t() | atom())
      }

  """
  @type token_exchange_actor_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_request() :: %{
        required("resourceArn") => String.t() | atom(),
        required("tagKeys") => list(String.t() | atom())
      }

  """
  @type untag_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_response() :: %{}

  """
  @type untag_resource_response() :: %{}

  @typedoc """

  ## Example:

      update_credential_provider_pool_request() :: %{
        optional("encryptionConfiguration") => list(),
        optional("identityCenterUpdate") => list(),
        optional("name") => String.t() | atom(),
        required("credentialProviderPoolIdentifier") => String.t() | atom()
      }

  """
  @type update_credential_provider_pool_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_credential_provider_pool_response() :: %{
        "createdAt" => [non_neg_integer()],
        "credentialProviderPoolArn" => String.t() | atom(),
        "credentialProviderPoolId" => String.t() | atom(),
        "encryptionConfiguration" => list(),
        "identityCenterApplicationArn" => String.t() | atom(),
        "identityCenterConfiguration" => identity_center_configuration(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type update_credential_provider_pool_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_credential_provider_request() :: %{
        optional("name") => String.t() | atom(),
        optional("providerConfigurationInput") => list(),
        required("credentialProviderIdentifier") => String.t() | atom(),
        required("credentialProviderPoolIdentifier") => String.t() | atom()
      }

  """
  @type update_credential_provider_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_credential_provider_response() :: %{
        "createdAt" => [non_neg_integer()],
        "credentialProviderArn" => String.t() | atom(),
        "credentialProviderId" => String.t() | atom(),
        "credentialProviderPoolId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "providerConfiguration" => list(),
        "providerType" => list(any()),
        "status" => list(any()),
        "statusReason" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type update_credential_provider_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "message" => [String.t() | atom()],
        "reason" => list(any())
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @type create_credential_provider_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_credential_provider_pool_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_credential_provider_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_credential_provider_pool_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_credential_provider_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_credential_provider_pool_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_credential_provider_pools_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_credential_providers_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_tags_for_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type tag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type untag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type update_credential_provider_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_credential_provider_pool_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2026-09-30",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "credentialbroker-control",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "CredentialBroker Control",
      signature_version: "v4",
      signing_name: "credentialbroker",
      target_prefix: nil
    }
  end

  @doc """
  Creates a CredentialProvider under a parent CredentialProviderPool.

  The provider type is determined by which member of `providerConfigurationInput`
  you set: `oauthConfiguration` creates an `OAUTH` provider, `apiKeyConfiguration`
  an `API_KEY` provider. Set exactly one. The operation always returns 202
  Accepted.

  Creation is asynchronous. The provider is returned with a transitional `status`
  and reaches `READY` or `FAILED` on its own; poll `GetCredentialProvider` to
  observe the transition.

  Credentials this provider caches are encrypted under the parent pool's
  encryption configuration unless the provider overrides it. Within
  `oauthConfiguration`, set `providerEncryptionConfiguration` to a customer
  managed key to use that key in place of the pool's, or to `inheritFromPool` to
  follow the pool. A provider cannot select service-managed encryption on its own,
  the only way to use the service-owned key is to inherit it from a pool
  configured that way. An OAuth provider's response reports which applies in
  `encryptionSource`, as `INHERITED` or `PROVIDER_OVERRIDE`, alongside the
  resolved `encryptionConfiguration`.

  **Required permissions:** in addition to permission for this operation, the
  service performs these actions on your behalf, each only when the request calls
  for it: `secretsmanager:GetSecretValue` and `secretsmanager:DescribeSecret` when
  the provider references a secret you own; `secretsmanager:CreateSecret` when you
  supply the credential value instead, so that the service stores it in a secret
  it creates; and `kms:CreateGrant`, `kms:DescribeKey`,
  `kms:GenerateDataKeyWithoutPlaintext`, `kms:ReEncryptFrom`, `kms:ReEncryptTo`,
  `kms:Encrypt`, and `kms:Decrypt` when a customer managed KMS key is in use.
  """
  @spec create_credential_provider(map(), create_credential_provider_request(), list()) ::
          {:ok, create_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_credential_provider_errors()}
  def create_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/CreateCredentialProvider"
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
      202
    )
  end

  @doc """
  Creates a CredentialProviderPool.

  The customer provides the pool name; the service generates the pool id and ARN.

  Creation is asynchronous. The operation returns the pool with a transitional
  `status`, and the pool reaches `READY` or `FAILED` on its own; poll
  `GetCredentialProviderPool` to observe the transition.

  The encryption configuration you set here governs every credential provider in
  the pool: a provider encrypts the credentials it caches under the pool's
  configuration unless it overrides that with a customer managed key of its own. A
  provider that inherits follows the pool, so setting or changing the pool's key
  later moves those providers onto the new key, while a provider that set its own
  key is unaffected.

  **Required permissions:** this operation needs additional permissions depending
  on how you configure the pool. If you associate an IAM Identity Center instance,
  you also need `sso:CreateApplication`, `sso:PutApplicationAuthenticationMethod`,
  `sso:PutApplicationGrant`, and `sso:PutApplicationAssignmentConfiguration`. If
  you encrypt with a customer managed KMS key, you also need `kms:CreateGrant` and
  `kms:DescribeKey` on that key.
  """
  @spec create_credential_provider_pool(map(), create_credential_provider_pool_request(), list()) ::
          {:ok, create_credential_provider_pool_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_credential_provider_pool_errors()}
  def create_credential_provider_pool(%Client{} = client, input, options \\ []) do
    url_path = "/CreateCredentialProviderPool"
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
      202
    )
  end

  @doc """
  Accepts an asynchronous request to delete a CredentialProvider of any provider
  type.

  The operation is idempotent. Poll `GetCredentialProvider` until it returns a
  resource-not-found error to observe that deletion has finished.

  **Required permissions:** in addition to permission for this operation, the
  service performs `secretsmanager:DeleteSecret` on your behalf, but only when the
  provider's credential is held in a secret the service created. A provider that
  references a secret you own leaves that secret untouched.
  """
  @spec delete_credential_provider(map(), delete_credential_provider_request(), list()) ::
          {:ok, delete_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_credential_provider_errors()}
  def delete_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/DeleteCredentialProvider"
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
      202
    )
  end

  @doc """
  Deletes a CredentialProviderPool.

  Deletion is asynchronous; the pool transitions to DELETING.

  The operation is idempotent. Poll `GetCredentialProviderPool` until it returns a
  resource-not-found error to observe that deletion has finished.

  **Required permissions:** in addition to permission for this operation, the
  service performs `sso:DeleteApplication` on your behalf, but only when the pool
  is associated with an IAM Identity Center instance.
  """
  @spec delete_credential_provider_pool(map(), delete_credential_provider_pool_request(), list()) ::
          {:ok, delete_credential_provider_pool_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_credential_provider_pool_errors()}
  def delete_credential_provider_pool(%Client{} = client, input, options \\ []) do
    url_path = "/DeleteCredentialProviderPool"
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
      202
    )
  end

  @doc """
  Retrieves a CredentialProvider of any provider type.

  Credential material is never returned: the response reports the Amazon Resource
  Name of the secret holding each credential, not its value. Nor does the response
  include the provider's tags; call `ListTagsForResource` for those.

  This is also the operation to poll while an asynchronous create, update, or
  delete settles: `status` reports the transition. Once a delete finishes the
  provider no longer exists, so this operation returns `ResourceNotFoundException`
  rather than a deleted status.
  """
  @spec get_credential_provider(map(), get_credential_provider_request(), list()) ::
          {:ok, get_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_credential_provider_errors()}
  def get_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/GetCredentialProvider"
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
  Retrieves a CredentialProviderPool by identifier.

  The response does not include the pool's tags; call `ListTagsForResource` for
  those.

  This is also the operation to poll while an asynchronous create, update, or
  delete settles: `status` reports the transition. Once a delete finishes the pool
  no longer exists, so this operation returns `ResourceNotFoundException` rather
  than a deleted status.
  """
  @spec get_credential_provider_pool(map(), get_credential_provider_pool_request(), list()) ::
          {:ok, get_credential_provider_pool_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_credential_provider_pool_errors()}
  def get_credential_provider_pool(%Client{} = client, input, options \\ []) do
    url_path = "/GetCredentialProviderPool"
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
  Lists the CredentialProviderPools in your account, optionally filtered by name
  substring.

  Each entry is a summary that omits the pool's encryption and IAM Identity Center
  configuration; call `GetCredentialProviderPool` for a single pool's full detail.
  """
  @spec list_credential_provider_pools(map(), list_credential_provider_pools_request(), list()) ::
          {:ok, list_credential_provider_pools_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_credential_provider_pools_errors()}
  def list_credential_provider_pools(%Client{} = client, input, options \\ []) do
    url_path = "/ListCredentialProviderPools"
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
  Lists the CredentialProviders in a pool, optionally filtered by name substring
  and provider type.

  Each entry is a summary that omits the provider's type-specific configuration;
  call `GetCredentialProvider` for a single provider's full detail.

  Results are returned in no particular order, and the order may change between
  calls. Do not rely on it.
  """
  @spec list_credential_providers(map(), list_credential_providers_request(), list()) ::
          {:ok, list_credential_providers_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_credential_providers_errors()}
  def list_credential_providers(%Client{} = client, input, options \\ []) do
    url_path = "/ListCredentialProviders"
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
  Lists the tags attached to a credential provider pool or a credential provider.

  Returns an empty map when the resource has no tags.
  """
  @spec list_tags_for_resource(map(), list_tags_for_resource_request(), list()) ::
          {:ok, list_tags_for_resource_response(), any()}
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
  Adds or replaces tags on a credential provider pool or a credential provider.

  A key that is already present on the resource has its value overwritten; keys
  that are not named are left alone. Takes effect immediately.

  The operation is idempotent.
  """
  @spec tag_resource(map(), tag_resource_request(), list()) ::
          {:ok, tag_resource_response(), any()}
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
  Removes tags from a credential provider pool or a credential provider.

  Keys that are not present on the resource are ignored, so removing the same keys
  twice succeeds. Takes effect immediately.

  The operation is idempotent.
  """
  @spec untag_resource(map(), untag_resource_request(), list()) ::
          {:ok, untag_resource_response(), any()}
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

  @doc """
  Updates a CredentialProvider asynchronously.

  Supply only the fields to change; omitted fields are left unchanged (partial
  update). The configuration member you set must match the provider's existing
  type — an update cannot change the provider type.

  The operation is idempotent. It returns the provider with a transitional
  `status`; poll `GetCredentialProvider` to observe the transition.

  **Required permissions:** in addition to permission for this operation, the
  service performs these actions on your behalf, each only when the request calls
  for it: `secretsmanager:GetSecretValue` and `secretsmanager:DescribeSecret` when
  the provider references a secret you own; `secretsmanager:CreateSecret` and
  `secretsmanager:PutSecretValue` when you supply the credential value instead, so
  that the service stores it in a secret it creates or updates;
  `secretsmanager:DeleteSecret` when an update leaves a service-created secret no
  longer needed; and `kms:CreateGrant`, `kms:DescribeKey`,
  `kms:GenerateDataKeyWithoutPlaintext`, `kms:ReEncryptFrom`, `kms:ReEncryptTo`,
  `kms:Encrypt`, and `kms:Decrypt` when a customer managed KMS key is in use.
  """
  @spec update_credential_provider(map(), update_credential_provider_request(), list()) ::
          {:ok, update_credential_provider_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_credential_provider_errors()}
  def update_credential_provider(%Client{} = client, input, options \\ []) do
    url_path = "/UpdateCredentialProvider"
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
      202
    )
  end

  @doc """
  Updates a CredentialProviderPool.

  Partial update, only provided fields are modified; omitted fields are left
  unchanged.

  The update is applied asynchronously and the operation is idempotent. The
  operation returns the pool with a transitional `status`; poll
  `GetCredentialProviderPool` to observe the transition.

  **Required permissions:** in addition to permission for this operation, the
  service performs these actions on your behalf, each only when the request calls
  for it: `sso:CreateApplication`, `sso:PutApplicationAuthenticationMethod`,
  `sso:PutApplicationGrant`, and `sso:PutApplicationAssignmentConfiguration` when
  the request associates an IAM Identity Center instance; `sso:DeleteApplication`
  when it disassociates one; and `kms:CreateGrant`, `kms:DescribeKey`,
  `kms:GenerateDataKeyWithoutPlaintext`, `kms:ReEncryptFrom`, `kms:ReEncryptTo`,
  `kms:Encrypt`, and `kms:Decrypt` when it sets or changes a customer managed KMS
  key, which re-encrypts the pool's stored credentials under that key.
  """
  @spec update_credential_provider_pool(map(), update_credential_provider_pool_request(), list()) ::
          {:ok, update_credential_provider_pool_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_credential_provider_pool_errors()}
  def update_credential_provider_pool(%Client{} = client, input, options \\ []) do
    url_path = "/UpdateCredentialProviderPool"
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
      202
    )
  end
end
