# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.STS do
  @moduledoc """
  Security Token Service

  Amazon Web Services provides Security Token Service (STS) as a web service that
  enables you to request temporary,
  limited-privilege credentials for users.

  This guide describes the STS API. For more
  information, see [Temporary Security Credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp.html)
  in the *IAM User Guide*.

  As an alternative to using the API, you can use one of the Amazon Web Services
  SDKs, which consist of
  libraries and sample code for various programming languages and platforms such
  as Java,
  Ruby, .NET, iOS, Android, and others. The SDKs provide a convenient way to
  create
  programmatic access to STS. For example, the SDKs can cryptographically sign
  requests,
  manage errors, and retry requests automatically. For information about the
  Amazon Web Services SDKs, see
  [Tools to Build on Amazon Web Services](http://aws.amazon.com/tools/). 

  For information about setting up signatures and authorization through the API,
  see [Signing Amazon Web Services
  API
  Requests](https://docs.aws.amazon.com/general/latest/gr/signing_aws_api_requests.html)
  in the *Amazon Web Services General Reference*. For general information
  about the Query API, see [Making Query Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/IAM_UsingQueryAPI.html)
  in the
  *IAM User Guide*. For information about using security tokens with
  other Amazon Web Services products, see [Amazon Web Services Services That Work with
  IAM](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-services-that-work-with-iam.html)
  in the *IAM User Guide*.

  For information about STS endpoints, see [STS Regions and endpoints](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_region-endpoints.html)
  in the *IAM User Guide*. For information about
  logging STS API calls, see [Logging IAM and STS API calls with
  CloudTrail](https://docs.aws.amazon.com/IAM/latest/UserGuide/cloudtrail-integration.html)
  in the *IAM User Guide*.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:
      
      assume_role_request() :: %{
        optional("DurationSeconds") => integer(),
        optional("ExternalId") => String.t() | atom(),
        optional("MinimumSessionTokenSize") => integer(),
        optional("Policy") => String.t() | atom(),
        optional("PolicyArns") => list(policy_descriptor_type()),
        optional("ProvidedContexts") => list(provided_context()),
        optional("SerialNumber") => String.t() | atom(),
        optional("SourceIdentity") => String.t() | atom(),
        optional("Tags") => list(tag()),
        optional("TokenCode") => String.t() | atom(),
        optional("TransitiveTagKeys") => list(String.t() | atom()),
        required("RoleArn") => String.t() | atom(),
        required("RoleSessionName") => String.t() | atom()
      }
      
  """
  @type assume_role_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      assume_role_response() :: %{
        "AssumedRoleUser" => assumed_role_user(),
        "Credentials" => credentials(),
        "PackedPolicySize" => integer(),
        "SessionTokenSize" => integer(),
        "SessionTokenUtilization" => integer(),
        "SourceIdentity" => String.t() | atom()
      }
      
  """
  @type assume_role_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      assume_role_with_saml_request() :: %{
        optional("DurationSeconds") => integer(),
        optional("MinimumSessionTokenSize") => integer(),
        optional("Policy") => String.t() | atom(),
        optional("PolicyArns") => list(policy_descriptor_type()),
        required("PrincipalArn") => String.t() | atom(),
        required("RoleArn") => String.t() | atom(),
        required("SAMLAssertion") => String.t() | atom()
      }
      
  """
  @type assume_role_with_saml_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      assume_role_with_saml_response() :: %{
        "AssumedRoleUser" => assumed_role_user(),
        "Audience" => String.t() | atom(),
        "Credentials" => credentials(),
        "Issuer" => String.t() | atom(),
        "NameQualifier" => String.t() | atom(),
        "PackedPolicySize" => integer(),
        "SessionTokenSize" => integer(),
        "SessionTokenUtilization" => integer(),
        "SourceIdentity" => String.t() | atom(),
        "Subject" => String.t() | atom(),
        "SubjectType" => String.t() | atom(),
        "TrustedIdentityPropagationContext" => trusted_identity_propagation_context()
      }
      
  """
  @type assume_role_with_saml_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      assume_role_with_web_identity_request() :: %{
        optional("DurationSeconds") => integer(),
        optional("MinimumSessionTokenSize") => integer(),
        optional("Policy") => String.t() | atom(),
        optional("PolicyArns") => list(policy_descriptor_type()),
        optional("ProviderId") => String.t() | atom(),
        required("RoleArn") => String.t() | atom(),
        required("RoleSessionName") => String.t() | atom(),
        required("WebIdentityToken") => String.t() | atom()
      }
      
  """
  @type assume_role_with_web_identity_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      assume_role_with_web_identity_response() :: %{
        "AssumedRoleUser" => assumed_role_user(),
        "Audience" => String.t() | atom(),
        "Credentials" => credentials(),
        "PackedPolicySize" => integer(),
        "Provider" => String.t() | atom(),
        "SessionTokenSize" => integer(),
        "SessionTokenUtilization" => integer(),
        "SourceIdentity" => String.t() | atom(),
        "SubjectFromWebIdentityToken" => String.t() | atom(),
        "TrustedIdentityPropagationContext" => trusted_identity_propagation_context()
      }
      
  """
  @type assume_role_with_web_identity_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      assume_root_request() :: %{
        optional("DurationSeconds") => integer(),
        optional("MinimumSessionTokenSize") => integer(),
        required("TargetPrincipal") => String.t() | atom(),
        required("TaskPolicyArn") => policy_descriptor_type()
      }
      
  """
  @type assume_root_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      assume_root_response() :: %{
        "Credentials" => credentials(),
        "SessionTokenSize" => integer(),
        "SessionTokenUtilization" => integer(),
        "SourceIdentity" => String.t() | atom()
      }
      
  """
  @type assume_root_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      assumed_role_user() :: %{
        "Arn" => String.t() | atom(),
        "AssumedRoleId" => String.t() | atom()
      }
      
  """
  @type assumed_role_user() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      credentials() :: %{
        "AccessKeyId" => String.t() | atom(),
        "Expiration" => non_neg_integer(),
        "SecretAccessKey" => String.t() | atom(),
        "SessionToken" => String.t() | atom()
      }
      
  """
  @type credentials() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      decode_authorization_message_request() :: %{
        required("EncodedMessage") => String.t() | atom()
      }
      
  """
  @type decode_authorization_message_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      decode_authorization_message_response() :: %{
        "DecodedMessage" => String.t() | atom()
      }
      
  """
  @type decode_authorization_message_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      expired_token_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type expired_token_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      expired_trade_in_token_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type expired_trade_in_token_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      federated_user() :: %{
        "Arn" => String.t() | atom(),
        "FederatedUserId" => String.t() | atom()
      }
      
  """
  @type federated_user() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_access_key_info_request() :: %{
        required("AccessKeyId") => String.t() | atom()
      }
      
  """
  @type get_access_key_info_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_access_key_info_response() :: %{
        "Account" => String.t() | atom()
      }
      
  """
  @type get_access_key_info_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_caller_identity_request() :: %{}
      
  """
  @type get_caller_identity_request() :: %{}

  @typedoc """

  ## Example:
      
      get_caller_identity_response() :: %{
        "Account" => String.t() | atom(),
        "Arn" => String.t() | atom(),
        "UserId" => String.t() | atom()
      }
      
  """
  @type get_caller_identity_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_certificate_request() :: %{
        optional("MaxDurationSeconds") => integer(),
        required("CertificateSigningRequest") => String.t() | atom()
      }
      
  """
  @type get_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_certificate_response() :: %{
        "Certificate" => String.t() | atom(),
        "CertificateChain" => String.t() | atom(),
        "NotAfter" => non_neg_integer(),
        "NotBefore" => non_neg_integer(),
        "Subject" => String.t() | atom()
      }
      
  """
  @type get_certificate_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_delegated_access_token_request() :: %{
        required("TradeInToken") => String.t() | atom()
      }
      
  """
  @type get_delegated_access_token_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_delegated_access_token_response() :: %{
        "AssumedPrincipal" => String.t() | atom(),
        "Credentials" => credentials(),
        "PackedPolicySize" => integer()
      }
      
  """
  @type get_delegated_access_token_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_federation_token_request() :: %{
        optional("DurationSeconds") => integer(),
        optional("MinimumSessionTokenSize") => integer(),
        optional("Policy") => String.t() | atom(),
        optional("PolicyArns") => list(policy_descriptor_type()),
        optional("Tags") => list(tag()),
        required("Name") => String.t() | atom()
      }
      
  """
  @type get_federation_token_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_federation_token_response() :: %{
        "Credentials" => credentials(),
        "FederatedUser" => federated_user(),
        "PackedPolicySize" => integer(),
        "SessionTokenSize" => integer(),
        "SessionTokenUtilization" => integer()
      }
      
  """
  @type get_federation_token_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_scoped_credentials_request() :: %{
        optional("DurationSeconds") => integer(),
        optional("MinimumSessionTokenSize") => integer(),
        optional("Policy") => String.t() | atom(),
        optional("ScopedSessionDescription") => String.t() | atom()
      }
      
  """
  @type get_scoped_credentials_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_scoped_credentials_response() :: %{
        "Credentials" => credentials(),
        "ScopedPoliciesCount" => integer(),
        "SessionInfo" => scoped_session(),
        "SessionTokenSize" => integer(),
        "SessionTokenUtilization" => integer(),
        "SourceIdentity" => String.t() | atom()
      }
      
  """
  @type get_scoped_credentials_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_session_token_request() :: %{
        optional("DurationSeconds") => integer(),
        optional("MinimumSessionTokenSize") => integer(),
        optional("SerialNumber") => String.t() | atom(),
        optional("TokenCode") => String.t() | atom()
      }
      
  """
  @type get_session_token_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_session_token_response() :: %{
        "Credentials" => credentials(),
        "SessionTokenSize" => integer(),
        "SessionTokenUtilization" => integer()
      }
      
  """
  @type get_session_token_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_trust_bundles_request() :: %{
        required("ProviderArn") => String.t() | atom()
      }
      
  """
  @type get_trust_bundles_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_trust_bundles_response() :: %{
        "TrustBundles" => list(trust_bundle_entry())
      }
      
  """
  @type get_trust_bundles_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_web_identity_token_request() :: %{
        optional("DurationSeconds") => integer(),
        optional("Scope") => String.t() | atom(),
        optional("SubjectMode") => list(any()),
        optional("Tags") => list(tag()),
        optional("TokenType") => list(any()),
        required("Audience") => list(String.t() | atom()),
        required("SigningAlgorithm") => String.t() | atom()
      }
      
  """
  @type get_web_identity_token_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_web_identity_token_response() :: %{
        "Expiration" => non_neg_integer(),
        "WebIdentityToken" => String.t() | atom()
      }
      
  """
  @type get_web_identity_token_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      id_p_communication_error_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type id_p_communication_error_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      id_p_rejected_claim_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type id_p_rejected_claim_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      insufficient_session_lifetime_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type insufficient_session_lifetime_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_attestation_document_exception() :: %{
        "message" => String.t() | atom(),
        "reason" => list(any())
      }
      
  """
  @type invalid_attestation_document_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_authorization_message_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_authorization_message_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_context_assertion_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_context_assertion_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_identity_token_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_identity_token_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_subject_credentials_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_subject_credentials_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_workload_identity_configuration_exception() :: %{
        "message" => String.t() | atom(),
        "reason" => list(any())
      }
      
  """
  @type invalid_workload_identity_configuration_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      issue_workload_identity_context_request() :: %{
        optional("DurationSeconds") => integer(),
        optional("SessionDurationSeconds") => integer(),
        optional("TargetRoleArn") => String.t() | atom(),
        optional("WorkloadIdentityTemplateArn") => String.t() | atom(),
        required("AttestationDocument") => String.t() | atom()
      }
      
  """
  @type issue_workload_identity_context_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      issue_workload_identity_context_response() :: %{
        "Audience" => String.t() | atom(),
        "Expiration" => non_neg_integer(),
        "ProvidedContext" => provided_context(),
        "SessionExpiration" => non_neg_integer(),
        "Subject" => String.t() | atom()
      }
      
  """
  @type issue_workload_identity_context_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      j_w_t_payload_size_exceeded_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type j_w_t_payload_size_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      malformed_certificate_signing_request_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type malformed_certificate_signing_request_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      malformed_policy_document_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type malformed_policy_document_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      origin_identity() :: %{
        "FederatedProviderArn" => String.t() | atom(),
        "Issuer" => String.t() | atom(),
        "Subject" => String.t() | atom(),
        "SubjectType" => String.t() | atom()
      }
      
  """
  @type origin_identity() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      outbound_web_identity_federation_disabled_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type outbound_web_identity_federation_disabled_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      packed_policy_too_large_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type packed_policy_too_large_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy_descriptor_type() :: %{
        "arn" => String.t() | atom()
      }
      
  """
  @type policy_descriptor_type() :: %{(String.t() | atom()) => any()}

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
      
      region_disabled_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type region_disabled_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      regional_signer_unavailable_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type regional_signer_unavailable_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_not_found_exception() :: %{
        "ResourceId" => String.t() | atom(),
        "ResourceType" => String.t() | atom(),
        "message" => String.t() | atom()
      }
      
  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      scoped_session() :: %{
        "Arn" => String.t() | atom(),
        "ScopedSessionId" => String.t() | atom()
      }
      
  """
  @type scoped_session() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      session_duration_escalation_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type session_duration_escalation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      signer_not_configured_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type signer_not_configured_exception() :: %{(String.t() | atom()) => any()}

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
      
      transaction_context() :: %{
        "IdentityProvider" => map()
      }
      
  """
  @type transaction_context() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      trust_bundle_entry() :: %{
        "Bundle" => String.t() | atom(),
        "TrustDomain" => String.t() | atom()
      }
      
  """
  @type trust_bundle_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      trusted_identity_propagation_context() :: %{
        "OriginIdentity" => origin_identity(),
        "TransactionContext" => transaction_context()
      }
      
  """
  @type trusted_identity_propagation_context() :: %{(String.t() | atom()) => any()}

  @type assume_role_errors() ::
          region_disabled_exception()
          | packed_policy_too_large_exception()
          | malformed_policy_document_exception()
          | invalid_context_assertion_exception()
          | expired_token_exception()

  @type assume_role_with_saml_errors() ::
          region_disabled_exception()
          | packed_policy_too_large_exception()
          | malformed_policy_document_exception()
          | invalid_identity_token_exception()
          | id_p_rejected_claim_exception()
          | expired_token_exception()

  @type assume_role_with_web_identity_errors() ::
          region_disabled_exception()
          | packed_policy_too_large_exception()
          | malformed_policy_document_exception()
          | invalid_identity_token_exception()
          | id_p_rejected_claim_exception()
          | id_p_communication_error_exception()
          | expired_token_exception()

  @type assume_root_errors() :: region_disabled_exception() | expired_token_exception()

  @type decode_authorization_message_errors() :: invalid_authorization_message_exception()

  @type get_certificate_errors() ::
          signer_not_configured_exception()
          | regional_signer_unavailable_exception()
          | malformed_certificate_signing_request_exception()

  @type get_delegated_access_token_errors() ::
          region_disabled_exception()
          | packed_policy_too_large_exception()
          | expired_trade_in_token_exception()

  @type get_federation_token_errors() ::
          region_disabled_exception()
          | packed_policy_too_large_exception()
          | malformed_policy_document_exception()

  @type get_scoped_credentials_errors() ::
          packed_policy_too_large_exception()
          | malformed_policy_document_exception()
          | invalid_subject_credentials_exception()
          | insufficient_session_lifetime_exception()

  @type get_session_token_errors() :: region_disabled_exception()

  @type get_trust_bundles_errors() :: resource_not_found_exception()

  @type get_web_identity_token_errors() ::
          signer_not_configured_exception()
          | session_duration_escalation_exception()
          | regional_signer_unavailable_exception()
          | outbound_web_identity_federation_disabled_exception()
          | j_w_t_payload_size_exceeded_exception()

  @type issue_workload_identity_context_errors() ::
          invalid_workload_identity_configuration_exception()
          | invalid_attestation_document_exception()

  def metadata do
    %{
      api_version: "2011-06-15",
      content_type: "application/x-www-form-urlencoded",
      credential_scope: nil,
      endpoint_prefix: "sts",
      global?: false,
      hostname: nil,
      protocol: "query",
      service_id: "STS",
      signature_version: "aws.auth#sigv4",
      signing_name: "sts",
      target_prefix: "AWSSecurityTokenServiceV20110615"
    }
  end

  @doc """
  Returns a set of temporary security credentials that you can use to access
  Amazon Web Services
  resources.

  These temporary credentials consist of an access key ID, a secret access key,
  and a security token. Typically, you use `AssumeRole` within your account or for
  cross-account access. For a comparison of `AssumeRole` with other API operations
  that produce temporary credentials, see [Requesting Temporary Security Credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_request.html)
  and [Compare STS credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_sts-comparison.html)
  in the *IAM User Guide*.

  ## Permissions

  The temporary security credentials created by `AssumeRole` can be used to
  make API calls to any Amazon Web Services service with the following exception:
  You cannot call the
  Amazon Web Services STS `GetFederationToken` or `GetSessionToken` API
  operations.

  (Optional) You can pass inline or managed session policies to this operation.
  You can
  pass a single JSON policy document to use as an inline session policy. You can
  also specify
  up to 10 managed policy Amazon Resource Names (ARNs) to use as managed session
  policies.
  The plaintext that you use for both inline and managed session policies can't
  exceed 2,048
  characters. Passing policies to this operation returns new
  temporary credentials. The resulting session's permissions are the intersection
  of the
  role's identity-based policy and the session policies. You can use the role's
  temporary
  credentials in subsequent Amazon Web Services API calls to access resources in
  the account that owns
  the role. You cannot use session policies to grant more permissions than those
  allowed
  by the identity-based policy of the role that is being assumed. For more
  information, see
  [Session Policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#policies_session)
  in the *IAM User Guide*.

  When you create a role, you create two policies: a role trust policy that
  specifies
  *who* can assume the role, and a permissions policy that specifies
  *what* can be done with the role. You specify the trusted principal
  that is allowed to assume the role in the role trust policy.

  To assume a role from a different account, your Amazon Web Services account must
  be trusted by the
  role. The trust relationship is defined in the role's trust policy when the role
  is
  created. That trust policy states which accounts are allowed to delegate that
  access to
  users in the account.

  A user who wants to access a role in a different account must also have
  permissions that
  are delegated from the account administrator. The administrator must attach a
  policy that
  allows the user to call `AssumeRole` for the ARN of the role in the other
  account.

  To allow a user to assume a role in the same account, you can do either of the
  following:

    *
  Attach a policy to the user that allows the user to call `AssumeRole`
  (as long as the role's trust policy trusts the account).

    *
  Add the user as a principal directly in the role's trust policy.

  You can do either because the role’s trust policy acts as an IAM resource-based
  policy. When a resource-based policy grants access to a principal in the same
  account, no
  additional identity-based policy is required. For more information about trust
  policies and
  resource-based policies, see [IAM Policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html)
  in the
  *IAM User Guide*.

  ## Tags

  (Optional) You can pass tag key-value pairs to your session. These tags are
  called
  session tags. For more information about session tags, see [Passing Session Tags in STS](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_session-tags.html)
  in the
  *IAM User Guide*.

  An administrator must grant you the permissions necessary to pass session tags.
  The
  administrator can also create granular permissions to allow you to pass only
  specific
  session tags. For more information, see [Tutorial: Using Tags for Attribute-Based Access
  Control](https://docs.aws.amazon.com/IAM/latest/UserGuide/tutorial_attribute-based-access-control.html)
  in the
  *IAM User Guide*.

  You can set the session tags as transitive. Transitive tags persist during role
  chaining. For more information, see [Chaining Roles with Session
  Tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_session-tags.html#id_session-tags_role-chaining)
  in the *IAM User Guide*.

  ## Using MFA with AssumeRole

  (Optional) You can include multi-factor authentication (MFA) information when
  you call
  `AssumeRole`. This is useful for cross-account scenarios to ensure that the
  user that assumes the role has been authenticated with an Amazon Web Services
  MFA device. In that
  scenario, the trust policy of the role being assumed includes a condition that
  tests for
  MFA authentication. If the caller does not include valid MFA information, the
  request to
  assume the role is denied. The condition in a trust policy that tests for MFA
  authentication might look like the following example.

  `"Condition": {"Bool": {"aws:MultiFactorAuthPresent": true}}`

  For more information, see [Configuring MFA-Protected API Access](https://docs.aws.amazon.com/IAM/latest/UserGuide/MFAProtectedAPI.html)
  in the *IAM User Guide* guide.

  To use MFA with `AssumeRole`, you pass values for the
  `SerialNumber` and `TokenCode` parameters. The
  `SerialNumber` value identifies the user's hardware or virtual MFA device.
  The `TokenCode` is the time-based one-time password (TOTP) that the MFA device
  produces.
  """
  @spec assume_role(map(), assume_role_request(), list()) ::
          {:ok, assume_role_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, assume_role_errors()}
  def assume_role(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AssumeRole", input, options)
  end

  @doc """
  Returns a set of temporary security credentials for users who have been
  authenticated
  via a SAML authentication response.

  This operation provides a mechanism for tying an
  enterprise identity store or directory to role-based Amazon Web Services access
  without user-specific
  credentials or configuration. For a comparison of `AssumeRoleWithSAML` with the
  other API operations that produce temporary credentials, see [Requesting Temporary Security
  Credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_request.html)
  and [Compare STS credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_sts-comparison.html)
  in the *IAM User Guide*.

  The temporary security credentials returned by this operation consist of an
  access key
  ID, a secret access key, and a security token. Applications can use these
  temporary
  security credentials to sign calls to Amazon Web Services services.

  AssumeRoleWithSAML will not work on IAM Identity Center managed roles. These
  roles' names start
  with `AWSReservedSSO_`.

  ## Session Duration

  By default, the temporary security credentials created by
  `AssumeRoleWithSAML` last for one hour. However, you can use the optional
  `DurationSeconds` parameter to specify the duration of your session. Your
  role session lasts for the duration that you specify, or until the time
  specified in the
  SAML authentication response's `SessionNotOnOrAfter` value, whichever is
  shorter. You can provide a `DurationSeconds` value from 900 seconds (15 minutes)
  up to the maximum session duration setting for the role. This setting can have a
  value from
  1 hour to 12 hours. To learn how to view the maximum value for your role, see
  [View the Maximum Session Duration Setting for a
  Role](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use.html#id_roles_use_view-role-max-session)
  in the
  *IAM User Guide*. The maximum session duration limit applies when
  you use the `AssumeRole*` API operations or the `assume-role*` CLI
  commands. However the limit does not apply when you use those operations to
  create a
  console URL. For more information, see [Using IAM Roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use.html) in
  the
  *IAM User Guide*.

  [Role chaining](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_terms-and-concepts.html#iam-term-role-chaining)
  limits your CLI or Amazon Web Services API role
  session to a maximum of one hour. When you use the `AssumeRole` API operation
  to assume a role, you can specify the duration of your role session with the
  `DurationSeconds` parameter. You can specify a parameter value of up to
  43200 seconds (12 hours), depending on the maximum session duration setting for
  your
  role. However, if you assume a role using role chaining and provide a
  `DurationSeconds` parameter value greater than one hour, the operation
  fails.

  ## Permissions

  The temporary security credentials created by `AssumeRoleWithSAML` can be
  used to make API calls to any Amazon Web Services service with the following
  exception: you cannot call
  the STS `GetFederationToken` or `GetSessionToken` API
  operations.

  (Optional) You can pass inline or managed [session policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#policies_session)
  to
  this operation. You can pass a single JSON policy document to use as an inline
  session
  policy. You can also specify up to 10 managed policy Amazon Resource Names
  (ARNs) to use as
  managed session policies. The plaintext that you use for both inline and managed
  session
  policies can't exceed 2,048 characters. Passing policies to this operation
  returns new
  temporary credentials. The resulting session's permissions are the intersection
  of the
  role's identity-based policy and the session policies. You can use the role's
  temporary
  credentials in subsequent Amazon Web Services API calls to access resources in
  the account that owns
  the role. You cannot use session policies to grant more permissions than those
  allowed
  by the identity-based policy of the role that is being assumed. For more
  information, see
  [Session Policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#policies_session)
  in the *IAM User Guide*.

  Calling `AssumeRoleWithSAML` does not require the use of Amazon Web Services
  security
  credentials. The identity of the caller is validated by using keys in the
  metadata document
  that is uploaded for the SAML provider entity for your identity provider.

  Calling `AssumeRoleWithSAML` can result in an entry in your CloudTrail logs.
  The entry includes the value in the `NameID` element of the SAML assertion.
  We recommend that you use a `NameIDType` that is not associated with any
  personally identifiable information (PII). For example, you could instead use
  the
  persistent identifier
  (`urn:oasis:names:tc:SAML:2.0:nameid-format:persistent`).

  ## Tags

  (Optional) You can configure your IdP to pass attributes into your SAML
  assertion as
  session tags. Each session tag consists of a key name and an associated value.
  For more
  information about session tags, see [Passing Session Tags in STS](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_session-tags.html) in
  the
  *IAM User Guide*.

  You can pass up to 50 session tags. The plaintext session tag keys can’t exceed
  128
  characters and the values can’t exceed 256 characters. For these and additional
  limits, see
  [IAM and STS Character
  Limits](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-limits.html#reference_iam-limits-entity-length)
  in the *IAM User Guide*.

  You can pass a session tag with the same key as a tag that is attached to the
  role. When
  you do, session tags override the role's tags with the same key.

  An administrator must grant you the permissions necessary to pass session tags.
  The
  administrator can also create granular permissions to allow you to pass only
  specific
  session tags. For more information, see [Tutorial: Using Tags for Attribute-Based Access
  Control](https://docs.aws.amazon.com/IAM/latest/UserGuide/tutorial_attribute-based-access-control.html)
  in the
  *IAM User Guide*.

  You can set the session tags as transitive. Transitive tags persist during role
  chaining. For more information, see [Chaining Roles with Session
  Tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_session-tags.html#id_session-tags_role-chaining)
  in the *IAM User Guide*.

  ## SAML Configuration

  Before your application can call `AssumeRoleWithSAML`, you must configure
  your SAML identity provider (IdP) to issue the claims required by Amazon Web
  Services. Additionally, you
  must use Identity and Access Management (IAM) to create a SAML provider entity
  in your Amazon Web Services account that
  represents your identity provider. You must also create an IAM role that
  specifies this
  SAML provider in its trust policy.

  For more information, see the following resources:

    *

  [About SAML 2.0-based
  Federation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_saml.html)
  in the *IAM User Guide*.

    *

  [Creating SAML Identity Providers](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_create_saml.html)
  in the
  *IAM User Guide*.

    *

  [Configuring a Relying Party and
  Claims](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_create_saml_relying-party.html)
  in the *IAM User Guide*.

    *

  [Creating a Role for SAML 2.0 Federation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_create_for-idp_saml.html)
  in the
  *IAM User Guide*.
  """
  @spec assume_role_with_saml(map(), assume_role_with_saml_request(), list()) ::
          {:ok, assume_role_with_saml_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, assume_role_with_saml_errors()}
  def assume_role_with_saml(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AssumeRoleWithSAML", input, options)
  end

  @doc """
  Returns a set of temporary security credentials for users who have been
  authenticated in
  a mobile or web application with a web identity provider.

  Example providers include the
  OAuth 2.0 providers Login with Amazon and Facebook, or any OpenID
  Connect-compatible
  identity provider such as Google or [Amazon Cognito federated identities](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-identity.html).

  For mobile applications, we recommend that you use Amazon Cognito. You can use
  Amazon Cognito with the
  [Amazon Web Services SDK for iOS Developer Guide](http://aws.amazon.com/sdkforios/) and the [Amazon Web Services SDK for Android Developer Guide](http://aws.amazon.com/sdkforandroid/) to uniquely
  identify a user. You can also supply the user with a consistent identity
  throughout the
  lifetime of an application.

  To learn more about Amazon Cognito, see [Amazon Cognito identity pools](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-identity.html)
  in *Amazon Cognito Developer Guide*.

  Calling `AssumeRoleWithWebIdentity` does not require the use of Amazon Web
  Services
  security credentials. Therefore, you can distribute an application (for example,
  on mobile
  devices) that requests temporary security credentials without including
  long-term Amazon Web Services
  credentials in the application. You also don't need to deploy server-based proxy
  services
  that use long-term Amazon Web Services credentials. Instead, the identity of the
  caller is validated by
  using a token from the web identity provider. For a comparison of
  `AssumeRoleWithWebIdentity` with the other API operations that produce
  temporary credentials, see [Requesting Temporary Security Credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_request.html)
  and [Compare STS credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_sts-comparison.html)
  in the *IAM User Guide*.

  The temporary security credentials returned by this API consist of an access key
  ID, a
  secret access key, and a security token. Applications can use these temporary
  security
  credentials to sign calls to Amazon Web Services service API operations.

  ## Session Duration

  By default, the temporary security credentials created by
  `AssumeRoleWithWebIdentity` last for one hour. However, you can use the
  optional `DurationSeconds` parameter to specify the duration of your session.
  You can provide a value from 900 seconds (15 minutes) up to the maximum session
  duration
  setting for the role. This setting can have a value from 1 hour to 12 hours. To
  learn how
  to view the maximum value for your role, see [Update the maximum session duration for a role
  ](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_update-role-settings.html#id_roles_update-session-duration)
  in the
  *IAM User Guide*. The maximum session duration limit applies when
  you use the `AssumeRole*` API operations or the `assume-role*` CLI
  commands. However the limit does not apply when you use those operations to
  create a
  console URL. For more information, see [Using IAM Roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use.html) in
  the
  *IAM User Guide*.

  ## Permissions

  The temporary security credentials created by `AssumeRoleWithWebIdentity` can
  be used to make API calls to any Amazon Web Services service with the following
  exception: you cannot
  call the STS `GetFederationToken` or `GetSessionToken` API
  operations.

  (Optional) You can pass inline or managed [session policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#policies_session)
  to
  this operation. You can pass a single JSON policy document to use as an inline
  session
  policy. You can also specify up to 10 managed policy Amazon Resource Names
  (ARNs) to use as
  managed session policies. The plaintext that you use for both inline and managed
  session
  policies can't exceed 2,048 characters. Passing policies to this operation
  returns new
  temporary credentials. The resulting session's permissions are the intersection
  of the
  role's identity-based policy and the session policies. You can use the role's
  temporary
  credentials in subsequent Amazon Web Services API calls to access resources in
  the account that owns
  the role. You cannot use session policies to grant more permissions than those
  allowed
  by the identity-based policy of the role that is being assumed. For more
  information, see
  [Session Policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#policies_session)
  in the *IAM User Guide*.

  ## Tags

  (Optional) You can configure your IdP to pass attributes into your web identity
  token as
  session tags. Each session tag consists of a key name and an associated value.
  For more
  information about session tags, see [Passing session tags using
  AssumeRoleWithWebIdentity](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_session-tags.html#id_session-tags_adding-assume-role-idp)
  in the
  *IAM User Guide*.

  You can pass up to 50 session tags. The plaintext session tag keys can’t exceed
  128
  characters and the values can’t exceed 256 characters. For these and additional
  limits, see
  [IAM and STS Character
  Limits](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-limits.html#reference_iam-limits-entity-length)
  in the *IAM User Guide*.

  You can pass a session tag with the same key as a tag that is attached to the
  role. When
  you do, the session tag overrides the role tag with the same key.

  An administrator must grant you the permissions necessary to pass session tags.
  The
  administrator can also create granular permissions to allow you to pass only
  specific
  session tags. For more information, see [Tutorial: Using Tags for Attribute-Based Access
  Control](https://docs.aws.amazon.com/IAM/latest/UserGuide/tutorial_attribute-based-access-control.html)
  in the
  *IAM User Guide*.

  You can set the session tags as transitive. Transitive tags persist during role
  chaining. For more information, see [Chaining Roles with Session
  Tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_session-tags.html#id_session-tags_role-chaining)
  in the *IAM User Guide*.

  ## Identities

  Before your application can call `AssumeRoleWithWebIdentity`, you must have
  an identity token from a supported identity provider and create a role that the
  application
  can assume. The role that your application assumes must trust the identity
  provider that is
  associated with the identity token. In other words, the identity provider must
  be specified
  in the role's trust policy.

  Calling `AssumeRoleWithWebIdentity` can result in an entry in your
  CloudTrail logs. The entry includes the
  [Subject](http://openid.net/specs/openid-connect-core-1_0.html#Claims) of the provided web identity token. We recommend that you avoid using any
  personally
  identifiable information (PII) in this field. For example, you could instead use
  a GUID
  or a pairwise identifier, as [suggested
  in the OIDC
  specification](http://openid.net/specs/openid-connect-core-1_0.html#SubjectIDTypes).

  For more information about how to use OIDC federation and the
  `AssumeRoleWithWebIdentity` API, see the following resources:

    *

  [Using Web Identity Federation API Operations for Mobile Apps](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_oidc_manual.html)
  and [Federation Through a Web-based Identity Provider](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_request.html#api_assumerolewithwebidentity).

    *

  [Amazon Web Services SDK for iOS Developer Guide](http://aws.amazon.com/sdkforios/) and [Amazon Web Services SDK for Android Developer Guide](http://aws.amazon.com/sdkforandroid/). These toolkits
  contain sample apps that show how to invoke the identity providers. The toolkits
  then
  show how to use the information from these providers to get and use temporary
  security credentials.
  """
  @spec assume_role_with_web_identity(map(), assume_role_with_web_identity_request(), list()) ::
          {:ok, assume_role_with_web_identity_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, assume_role_with_web_identity_errors()}
  def assume_role_with_web_identity(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AssumeRoleWithWebIdentity", input, options)
  end

  @doc """
  Returns a set of short term credentials you can use to perform privileged tasks
  on a
  member account in your organization.

  You must use credentials from an Organizations management
  account or a delegated administrator account for IAM to call `AssumeRoot`. You
  cannot use root user credentials to make this call.

  Before you can launch a privileged session, you must have centralized root
  access in
  your organization. For steps to enable this feature, see [Centralize root access for
  member
  accounts](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_root-enable-root-access.html)
  in the *IAM User Guide*.

  The STS global endpoint is not supported for AssumeRoot. You must send this
  request
  to a Regional STS endpoint. For more information, see
  [Endpoints](https://docs.aws.amazon.com/STS/latest/APIReference/welcome.html#sts-endpoints). 

  You can track AssumeRoot in CloudTrail logs to determine what actions were
  performed in a
  session. For more information, see [Track privileged tasks
  in
  CloudTrail](https://docs.aws.amazon.com/IAM/latest/UserGuide/cloudtrail-track-privileged-tasks.html)
  in the *IAM User Guide*.

  When granting access to privileged tasks you should only grant the necessary
  permissions
  required to perform that task. For more information, see [Security best practices in
  IAM](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html). In
  addition, you can use [service control policies](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps.html)
  (SCPs) to manage and limit permissions in your organization. See [General examples](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps_examples_general.html)
  in the *Organizations User
  Guide* for more information on SCPs.
  """
  @spec assume_root(map(), assume_root_request(), list()) ::
          {:ok, assume_root_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, assume_root_errors()}
  def assume_root(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AssumeRoot", input, options)
  end

  @doc """
  Decodes additional information about the authorization status of a request from
  an
  encoded message returned in response to an Amazon Web Services request.

  For example, if a user is not authorized to perform an operation that he or she
  has
  requested, the request returns a `Client.UnauthorizedOperation` response (an
  HTTP 403 response). Some Amazon Web Services operations additionally return an
  encoded message that can
  provide details about this authorization failure.

  Only certain Amazon Web Services operations return an encoded authorization
  message. The
  documentation for an individual operation indicates whether that operation
  returns an
  encoded message in addition to returning an HTTP code.

  The message is encoded because the details of the authorization status can
  contain
  privileged information that the user who requested the operation should not see.
  To decode
  an authorization status message, a user must be granted permissions through an
  IAM
  [policy](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html) to
  request the `DecodeAuthorizationMessage`
  (`sts:DecodeAuthorizationMessage`) action.

  The decoded message includes the following type of information:

    *
  Whether the request was denied due to an explicit deny or due to the absence of
  an
  explicit allow. For more information, see [Determining Whether a Request is
  Allowed or
  Denied](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html#policy-eval-denyallow)
  in the
  *IAM User Guide*.

    *
  The principal who made the request.

    *
  The requested action.

    *
  The requested resource.

    *
  The values of condition keys in the context of the user's request.
  """
  @spec decode_authorization_message(map(), decode_authorization_message_request(), list()) ::
          {:ok, decode_authorization_message_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, decode_authorization_message_errors()}
  def decode_authorization_message(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DecodeAuthorizationMessage", input, options)
  end

  @doc """
  Returns the account identifier for the specified access key ID.

  Access keys consist of two parts: an access key ID (for example,
  `AKIAIOSFODNN7EXAMPLE`) and a secret access key (for example,
  `wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY`). For more information about
  access keys, see [Managing Access Keys for IAM Users](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_access-keys.html)
  in the *IAM User Guide*.

  When you pass an access key ID to this operation, it returns the ID of the
  Amazon Web Services account
  to which the keys belong. Access key IDs beginning with `AKIA` are long-term
  credentials for an IAM user or the Amazon Web Services account root user. Access
  key IDs
  beginning with `ASIA` are temporary credentials that are created using STS
  operations. If the account in the response belongs to you, you can sign in as
  the root user and review your root user access keys. Then, you can pull a
  [credentials report](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_getting-report.html)
  to learn which IAM user owns the keys. To learn who
  requested the temporary credentials for an `ASIA` access key, view the STS
  events in your [CloudTrail logs](https://docs.aws.amazon.com/IAM/latest/UserGuide/cloudtrail-integration.html)
  in the *IAM User Guide*.

  This operation does not indicate the state of the access key. The key might be
  active,
  inactive, or deleted. Active keys might not have permissions to perform an
  operation.
  Providing a deleted access key might return an error that the key doesn't exist.
  """
  @spec get_access_key_info(map(), get_access_key_info_request(), list()) ::
          {:ok, get_access_key_info_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def get_access_key_info(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetAccessKeyInfo", input, options)
  end

  @doc """
  Returns details about the IAM user or role whose credentials are used to
  call the operation.

  No permissions are required to perform this operation. If an administrator
  attaches a
  policy to your identity that explicitly denies access to the
  `sts:GetCallerIdentity` action, you can still perform this operation.
  Permissions are not required because the same information is returned when
  access is
  denied. To view an example response, see [I Am Not Authorized to Perform: iam:DeleteVirtualMFADevice](https://docs.aws.amazon.com/IAM/latest/UserGuide/troubleshoot_general.html#troubleshoot_general_access-denied-delete-mfa)
  in the
  *IAM User Guide*.
  """
  @spec get_caller_identity(map(), get_caller_identity_request(), list()) ::
          {:ok, get_caller_identity_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
  def get_caller_identity(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetCallerIdentity", input, options)
  end

  @doc """
  Returns an X.509 SPIFFE Verifiable Identity Document (X509-SVID) for the
  workload identity
  of the calling session.

  Your workload can use the certificate to prove its identity to peers,
  for example in mutual TLS (mTLS). The X.509 signer of the workload identity
  provider that issued
  the workload identity of the session signs the certificate in the Amazon Web
  Services Region that you send
  the request to.

  You can call `GetCertificate` only with temporary credentials for a role session
  that has a workload identity, and the workload identity provider must use the
  SPIFFE naming
  scheme. You can't call it with long-term IAM user credentials or with federated
  user
  credentials from `GetFederationToken`. Amazon Web Services STS denies the
  request if the
  calling session doesn't have a workload identity. Amazon Web Services STS also
  denies the request if the
  workload identity template or provider of the session no longer exists.

  Amazon Web Services STS takes the identity in the certificate from the calling
  session, not from the
  request. Amazon Web Services STS uses only the public key from the certificate
  signing request (CSR) that
  you provide. The certificate chain in the response can include the root
  certificate authority
  (CA) certificate, so don't use it as a source of trust anchors. To verify
  certificates that
  Amazon Web Services STS issues, get trust anchors only from `GetTrustBundles`.

  To call `GetCertificate`, you must have permission for the
  `sts:GetCertificate` action. Because Amazon Web Services STS issues the
  certificate on your behalf,
  you must also have permission for the `acm-pca:IssueCertificate` and
  `acm-pca:GetCertificate` actions on the certificate authority (CA) that the
  signer
  of the workload identity provider uses.

  Amazon Web Services STS returns some errors from Amazon Web Services Private CA
  to you. If Amazon Web Services Private CA denies the
  request, the request fails with an access denied error. Check your permissions
  on the CA. If
  the account that owns the CA has exceeded its Amazon Web Services Private CA
  quota for issuing certificates,
  the request fails with a throttling error. Check the quotas for Amazon Web
  Services Private CA in that
  account.

  The `GetCertificate` API is not available on the STS global endpoint. Send
  requests to an STS endpoint in an Amazon Web Services Region.
  """
  @spec get_certificate(map(), get_certificate_request(), list()) ::
          {:ok, get_certificate_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_certificate_errors()}
  def get_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetCertificate", input, options)
  end

  @doc """
  Exchanges a trade-in token for temporary Amazon Web Services credentials with
  the permissions
  associated with the assumed principal.

  This operation allows you to obtain credentials for
  a specific principal based on a trade-in token, enabling delegation of access to
  Amazon Web Services
  resources.
  """
  @spec get_delegated_access_token(map(), get_delegated_access_token_request(), list()) ::
          {:ok, get_delegated_access_token_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_delegated_access_token_errors()}
  def get_delegated_access_token(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetDelegatedAccessToken", input, options)
  end

  @doc """
  Returns a set of temporary security credentials (consisting of an access key ID,
  a
  secret access key, and a security token) for a user.

  A typical use is in a proxy
  application that gets temporary security credentials on behalf of distributed
  applications
  inside a corporate network.

  You must call the `GetFederationToken` operation using the long-term security
  credentials of an IAM user. As a result, this call is appropriate in
  contexts where those credentials can be safeguarded, usually in a server-based
  application.
  For a comparison of `GetFederationToken` with the other API operations that
  produce temporary credentials, see [Requesting Temporary Security Credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_request.html)
  and [Compare STS credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_sts-comparison.html)
  in the *IAM User Guide*.

  Although it is possible to call `GetFederationToken` using the security
  credentials of an Amazon Web Services account root user rather than an IAM user
  that you
  create for the purpose of a proxy application, we do not recommend it. For more
  information, see [Safeguard your root user credentials and don't use them for everyday
  tasks](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html#lock-away-credentials)
  in the
  *IAM User Guide*.

  You can create a mobile-based or browser-based app that can authenticate users
  using
  a web identity provider like Login with Amazon, Facebook, Google, or an OpenID
  Connect-compatible identity provider. In this case, we recommend that you use
  [Amazon Cognito](http://aws.amazon.com/cognito/) or `AssumeRoleWithWebIdentity`. For more information, see [Federation Through a
  Web-based Identity
  Provider](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_request.html#api_assumerolewithwebidentity)
  in the
  *IAM User Guide*.

  ## Session duration

  The temporary credentials are valid for the specified duration, from 900 seconds
  (15
  minutes) up to a maximum of 129,600 seconds (36 hours). The default session
  duration is
  43,200 seconds (12 hours). Temporary credentials obtained by using the root user
  credentials have a maximum duration of 3,600 seconds (1 hour).

  ## Permissions

  You can use the temporary credentials created by `GetFederationToken` in any
  Amazon Web Services service with the following exceptions:

    *
  You cannot call any IAM operations using the CLI or the Amazon Web Services API.
  This
  limitation does not apply to console sessions.

    *
  You cannot call any STS operations except `GetCallerIdentity`,
  `GetScopedCredentials`, or `GetDelegatedAccessToken`.

  You can use temporary credentials for single sign-on (SSO) to the console.

  You must pass an inline or managed [session policy](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#policies_session)
  to
  this operation. You can pass a single JSON policy document to use as an inline
  session
  policy. You can also specify up to 10 managed policy Amazon Resource Names
  (ARNs) to use as
  managed session policies. The plaintext that you use for both inline and managed
  session
  policies can't exceed 2,048 characters.

  Though the session policy parameters are optional, if you do not pass a policy,
  then the
  resulting federated user session has no permissions. When you pass session
  policies, the
  session permissions are the intersection of the IAM user policies and the
  session policies that you pass. This gives you a way to further restrict the
  permissions
  for a federated user. You cannot use session policies to grant more permissions
  than those
  that are defined in the permissions policy of the IAM user. For more
  information, see [Session Policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#policies_session)
  in
  the *IAM User Guide*. For information about using
  `GetFederationToken` to create temporary security credentials, see
  [GetFederationToken—Federation Through a Custom Identity Broker](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_request.html#api_getfederationtoken).

  You can use the credentials to access a resource that has a resource-based
  policy. If
  that policy specifically references the federated user session in the
  `Principal` element of the policy, the session has the permissions allowed by
  the policy. These permissions are granted in addition to the permissions granted
  by the
  session policies.

  ## Tags

  (Optional) You can pass tag key-value pairs to your session. These are called
  session
  tags. For more information about session tags, see [Passing Session Tags in STS](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_session-tags.html) in
  the
  *IAM User Guide*.

  You can create a mobile-based or browser-based app that can authenticate users
  using
  a web identity provider like Login with Amazon, Facebook, Google, or an OpenID
  Connect-compatible identity provider. In this case, we recommend that you use
  [Amazon Cognito](http://aws.amazon.com/cognito/) or `AssumeRoleWithWebIdentity`. For more information, see [Federation Through a
  Web-based Identity
  Provider](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_request.html#api_assumerolewithwebidentity)
  in the
  *IAM User Guide*.

  An administrator must grant you the permissions necessary to pass session tags.
  The
  administrator can also create granular permissions to allow you to pass only
  specific
  session tags. For more information, see [Tutorial: Using Tags for Attribute-Based Access
  Control](https://docs.aws.amazon.com/IAM/latest/UserGuide/tutorial_attribute-based-access-control.html)
  in the
  *IAM User Guide*.

  Tag key–value pairs are not case sensitive, but case is preserved. This means
  that you
  cannot have separate `Department` and `department` tag keys. Assume
  that the user that you are federating has the
  `Department`=`Marketing` tag and you pass the
  `department`=`engineering` session tag. `Department`
  and `department` are not saved as separate tags, and the session tag passed in
  the request takes precedence over the user tag.
  """
  @spec get_federation_token(map(), get_federation_token_request(), list()) ::
          {:ok, get_federation_token_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_federation_token_errors()}
  def get_federation_token(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetFederationToken", input, options)
  end

  @doc """
  Returns a set of temporary security credentials that are scoped down from the
  caller's
  existing temporary security credentials.

  `GetScopedCredentials` preserves the
  caller's identity while narrowing the permissions and optionally shortening the
  session
  lifetime.

  For a comparison of `GetScopedCredentials` with the other API operations that
  produce temporary security credentials, see [Requesting Temporary Security Credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_request.html)
  and [Compare STS credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_sts-comparison.html)
  in the IAM User Guide.

  ## Credential requirements

  You can only call `GetScopedCredentials` with temporary security credentials,
  for example, credentials from an assumed role or a federated session. You cannot
  call it
  with IAM user credentials or root credentials. If you want to scope down IAM
  user
  credentials, first call `GetSessionToken` to get temporary security credentials,
  and then call `GetScopedCredentials` with those credentials.

  The `GetScopedCredentials` API is not available on the STS Global
  endpoint.
  """
  @spec get_scoped_credentials(map(), get_scoped_credentials_request(), list()) ::
          {:ok, get_scoped_credentials_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_scoped_credentials_errors()}
  def get_scoped_credentials(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetScopedCredentials", input, options)
  end

  @doc """
  Returns a set of temporary credentials for an Amazon Web Services account or IAM
  user.

  The credentials consist of an access key ID, a secret access key, and a security
  token.
  Typically, you use `GetSessionToken` if you want to use MFA to protect
  programmatic calls to specific Amazon Web Services API operations like Amazon
  EC2
  `StopInstances`.

  MFA-enabled IAM users must call `GetSessionToken` and submit
  an MFA code that is associated with their MFA device. Using the temporary
  security
  credentials that the call returns, IAM users can then make programmatic
  calls to API operations that require MFA authentication. An incorrect MFA code
  causes the
  API to return an access denied error. For a comparison of `GetSessionToken` with
  the other API operations that produce temporary credentials, see [Requesting Temporary Security
  Credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_request.html)
  and [Compare STS credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_sts-comparison.html)
  in the *IAM User Guide*.

  No permissions are required for users to perform this operation. The purpose of
  the
  `sts:GetSessionToken` operation is to authenticate the user using MFA. You
  cannot use policies to control authentication operations. For more information,
  see
  [Permissions for GetSessionToken](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_control-access_getsessiontoken.html)
  in the
  *IAM User Guide*.

  ## Session Duration

  The `GetSessionToken` operation must be called by using the long-term Amazon Web
  Services
  security credentials of an IAM user. Credentials that are created by IAM users
  are valid for the duration that you specify. This duration can range
  from 900 seconds (15 minutes) up to a maximum of 129,600 seconds (36 hours),
  with a default
  of 43,200 seconds (12 hours). Credentials based on account credentials can range
  from 900
  seconds (15 minutes) up to 3,600 seconds (1 hour), with a default of 1 hour.

  ## Permissions

  The temporary security credentials created by `GetSessionToken` can be used
  to make API calls to any Amazon Web Services service with the following
  exceptions:

    *
  You cannot call any IAM API operations unless MFA authentication information is
  included in the request.

    *
  You cannot call any STS API *except*
  `AssumeRole`, `GetCallerIdentity`,
  `GetScopedCredentials`, `GetWebIdentityToken`, or
  `GetDelegatedAccessToken`.

  The credentials that `GetSessionToken` returns are based on permissions
  associated with the IAM user whose credentials were used to call the
  operation. The temporary credentials have the same permissions as the IAM user.

  Although it is possible to call `GetSessionToken` using the security
  credentials of an Amazon Web Services account root user rather than an IAM user,
  we do
  not recommend it. If `GetSessionToken` is called using root user
  credentials, the temporary credentials have root user permissions. For more
  information, see [Safeguard your root user credentials and don't use them for everyday
  tasks](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html#lock-away-credentials)
  in the
  *IAM User Guide*

  For more information about using `GetSessionToken` to create temporary
  credentials, see [Temporary Credentials for Users in Untrusted
  Environments](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_request.html#api_getsessiontoken)
  in the
  *IAM User Guide*.
  """
  @spec get_session_token(map(), get_session_token_request(), list()) ::
          {:ok, get_session_token_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_session_token_errors()}
  def get_session_token(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetSessionToken", input, options)
  end

  @doc """
  Returns the trust bundles for a workload identity provider.

  Relying parties use a trust
  bundle to verify the X509-SVIDs and JWT-SVIDs of the workloads of that provider.
  For more
  information, see `GetCertificate` and
  `GetWebIdentityToken`.

  A trust bundle contains the public keys that the provider currently publishes.
  Amazon Web Services STS
  publishes the key of a new signer before the signer starts signing. After a
  signer stops
  signing, Amazon Web Services STS continues to publish its key for at least as
  long as any certificate or
  token that it signed is valid. Get the trust bundle again at the interval in its
  `spiffe_refresh_hint` value, and trust every key that it contains. If the
  provider
  has no signers, the trust bundle contains no keys.

  You can get the trust bundles for a provider that your account owns. For a
  provider that
  an organization owns, you can get its trust bundles from any account in that
  organization.
  If you specify a provider that doesn't exist or that is outside that scope, the
  request fails
  with `ResourceNotFoundException`.

  You can call `GetTrustBundles` with long-term or temporary credentials. You
  must have permission for the `sts:GetTrustBundles` action. The action doesn't
  support resource-level permissions.

  The `GetTrustBundles` API is not available on the STS global endpoint.
  Send requests to an STS endpoint in an Amazon Web Services Region.
  """
  @spec get_trust_bundles(map(), get_trust_bundles_request(), list()) ::
          {:ok, get_trust_bundles_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_trust_bundles_errors()}
  def get_trust_bundles(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetTrustBundles", input, options)
  end

  @doc """
  Returns a signed JSON Web Token (JWT) that represents the calling Amazon Web
  Services identity or, if you set
  `SubjectMode` to `OriginIdentity`, the human user or workload on whose behalf
  the
  calling session acts.

  The returned JWT can be used to authenticate with external services that support
  OIDC discovery.
  The token is signed by Amazon Web Services STS and can be publicly verified
  using the verification keys published at the issuer's JWKS endpoint.

  For a token of type `AWSIdentity` (the default), the `sub` (subject) claim
  contains the
  identity that `SubjectMode` selects. Whichever
  subject mode you use, the `principal_id` claim under the
  `https://sts.amazonaws.com/`
  namespace contains the ARN of the principal that requested the token, when that
  principal has an ARN. For a
  role session, this is the ARN of the role.

  If you set `TokenType` to `JWT_SVID`, Amazon Web Services STS instead returns a
  JWT SPIFFE Verifiable Identity Document (JWT-SVID) for the workload identity of
  the calling session. You can request a
  JWT-SVID only with temporary credentials for a role session that has a workload
  identity, and the workload
  identity provider must use the SPIFFE naming scheme. Amazon Web Services STS
  sets the
  `sub` claim to the SPIFFE ID of the workload and the `iss` claim from the
  workload
  identity provider, and signs the token with the JWT signer of the provider.

  A JWT-SVID contains only the
  `sub`, `aud`, `iss`, `iat`, `exp`, and
  `jti` claims. You must specify exactly one audience for a JWT-SVID, and you
  can't specify
  `Tags`.

  The `iss` claim of a JWT-SVID identifies a public issuer endpoint that publishes
  OpenID
  Connect (OIDC) discovery metadata and a JSON Web Key Set (JWKS) for the
  provider. Services that verify
  the token (relying parties) can verify a JWT-SVID through standard OIDC
  discovery from the `iss` value, in the same way as a
  token of type `AWSIdentity`. They can also verify it with the trust bundle that
  `GetTrustBundles` returns.

  `TokenType` is mutually exclusive with `SubjectMode` and `Scope`. If you
  specify `TokenType`, with either value, you can't also specify `SubjectMode` or
  `Scope`.

  The `GetWebIdentityToken` API is not available on the STS Global endpoint.
  """
  @spec get_web_identity_token(map(), get_web_identity_token_request(), list()) ::
          {:ok, get_web_identity_token_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_web_identity_token_errors()}
  def get_web_identity_token(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetWebIdentityToken", input, options)
  end

  @doc """
  Issues a workload identity context for a workload that an Amazon Web Services
  service runs for you.

  The service passes the context to `AssumeRole` in
  `ProvidedContexts` to get temporary security credentials for the workload. The
  resulting role session has the workload identity. If the workload identity
  provider uses the
  SPIFFE naming scheme, your workload can then call `GetCertificate`, or
  `GetWebIdentityToken` with a `TokenType` of
  `JWT_SVID`.

  Amazon Web Services services that run workloads call this operation with their
  own service
  credentials. You don't call it yourself. The service describes the workload in
  an
  attestation document, and names a workload identity template in
  `WorkloadIdentityTemplateArn`. Amazon Web Services STS builds the identity of
  the workload
  from the template and the attested values.

  The service must also name the account and the resource that it acts for, which
  Amazon Web Services STS makes available as the `aws:SourceAccount` and
  `aws:SourceArn` condition keys. For a template that an account owns, the
  source account must be that account. For one that an organization owns, the
  source account
  must be a member of that organization.

  Amazon Web Services STS issues the context only if the template has an
  attestation policy, and that
  policy allows the calling service to issue it for the attested values. The
  attestation
  policy sees each attested value as a condition key whose name begins with
  `aws:WorkloadAttestation/aws/`. If the policy doesn't allow the request, or the
  template doesn't exist, the request fails with `AccessDenied`.

  A context can be redeemed only by the service that requested it, with the same
  source
  account and source ARN, only for the role in `TargetRoleArn`, and only until
  `Expiration`. The role session that `AssumeRole` returns ends no later
  than `SessionExpiration`. The trust policy of the role must allow the
  `sts:AssumeRole` action for the calling service.

  The `IssueWorkloadIdentityContext` API is not available on the STS global
  endpoint or in every partition. Send requests to an STS endpoint in an Amazon
  Web Services Region
  where the API is available.
  """
  @spec issue_workload_identity_context(map(), issue_workload_identity_context_request(), list()) ::
          {:ok, issue_workload_identity_context_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, issue_workload_identity_context_errors()}
  def issue_workload_identity_context(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "IssueWorkloadIdentityContext", input, options)
  end
end
