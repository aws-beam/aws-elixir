# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.ACM do
  @moduledoc """
  Certificate Manager

  You can use Certificate Manager (ACM) to manage SSL/TLS certificates for your
  Amazon Web Services-based websites and applications.

  For more information about using ACM, see the [Certificate Manager User Guide](https://docs.aws.amazon.com/acm/latest/userguide/).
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
      
      account_scope() :: %{
        "AccountIds" => list(String.t() | atom()),
        "Mode" => list(any()),
        "OrganizationalUnitIds" => list(String.t() | atom())
      }
      
  """
  @type account_scope() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acm_certificate_arn_predicate() :: %{
        "Match" => list(any()),
        "Value" => String.t() | atom()
      }
      
  """
  @type acm_certificate_arn_predicate() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acm_certificate_metadata() :: %{
        "AcmeAccountId" => String.t() | atom(),
        "AcmeEndpointArn" => String.t() | atom(),
        "CertificateKeyPairOrigin" => list(any()),
        "CertificateUsage" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "ExportOption" => list(any()),
        "Exported" => boolean(),
        "ImportedAt" => non_neg_integer(),
        "InUse" => boolean(),
        "IssuedAt" => non_neg_integer(),
        "ManagedBy" => list(any()),
        "RenewalEligibility" => list(any()),
        "RenewalStatus" => list(any()),
        "RevokedAt" => non_neg_integer(),
        "RootHierarchyType" => list(any()),
        "Status" => list(any()),
        "Type" => list(any()),
        "ValidationMethod" => list(any())
      }
      
  """
  @type acm_certificate_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acm_certificate_options() :: %{
        "Export" => list(any()),
        "ValidationMethod" => list(any())
      }
      
  """
  @type acm_certificate_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acm_metadata_certificate() :: %{
        "AcmeAccountId" => String.t() | atom(),
        "AcmeEndpointArn" => String.t() | atom(),
        "CertificateAuthorityArn" => String.t() | atom(),
        "CertificateKeyPairOrigin" => list(any()),
        "CreatedAt" => [non_neg_integer()],
        "DomainName" => String.t() | atom(),
        "ImportedAt" => [non_neg_integer()],
        "InUseByCount" => [float()],
        "IssuedAt" => [non_neg_integer()],
        "ManagedBy" => list(any()),
        "NotAfter" => [non_neg_integer()],
        "Options" => acm_metadata_certificate_options(),
        "RenewalEligibility" => list(any()),
        "RenewalSummary" => acm_renewal_summary(),
        "RevocationReason" => list(any()),
        "RevokedAt" => [non_neg_integer()],
        "Serial" => String.t() | atom(),
        "Status" => list(any()),
        "Type" => list(any()),
        "UpdateSummary" => acm_update_summary(),
        "UpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type acm_metadata_certificate() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acm_metadata_certificate_options() :: %{
        "Export" => list(any()),
        "ValidationMethod" => list(any())
      }
      
  """
  @type acm_metadata_certificate_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acm_renewal_summary() :: %{
        "RenewalStatus" => list(any()),
        "RenewalStatusReason" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type acm_renewal_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acm_update_summary() :: %{
        "RequestedAt" => [non_neg_integer()],
        "Status" => list(any()),
        "Type" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type acm_update_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acme_account() :: %{
        "AccountUrl" => [String.t() | atom()],
        "AcmeExternalAccountBindingArn" => String.t() | atom(),
        "Contacts" => list([String.t() | atom()]()),
        "CreatedAt" => [non_neg_integer()],
        "PublicKeyThumbprint" => [String.t() | atom()],
        "Status" => list(any())
      }
      
  """
  @type acme_account() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acme_account_summary() :: %{
        "AccountUrl" => [String.t() | atom()],
        "AcmeExternalAccountBindingArn" => String.t() | atom(),
        "Contacts" => list([String.t() | atom()]()),
        "CreatedAt" => [non_neg_integer()],
        "PublicKeyThumbprint" => [String.t() | atom()],
        "Status" => list(any())
      }
      
  """
  @type acme_account_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acme_domain_validation() :: %{
        "AcmeDomainValidationArn" => String.t() | atom(),
        "AcmeEndpointArn" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "DomainName" => String.t() | atom(),
        "FailureDetails" => failure_details(),
        "PrevalidationDetails" => list(),
        "PrevalidationType" => list(any()),
        "Status" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type acme_domain_validation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acme_domain_validation_summary() :: %{
        "AcmeDomainValidationArn" => String.t() | atom(),
        "AcmeEndpointArn" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "DomainName" => String.t() | atom(),
        "FailureDetails" => failure_details(),
        "PrevalidationDetails" => list(),
        "PrevalidationType" => list(any()),
        "Status" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type acme_domain_validation_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acme_endpoint() :: %{
        "AcmeEndpointArn" => String.t() | atom(),
        "AuthorizationBehavior" => list(any()),
        "CertificateAuthority" => list(),
        "CertificateTags" => list(tag()),
        "Contact" => list(any()),
        "CreatedAt" => [non_neg_integer()],
        "EndpointUrl" => [String.t() | atom()],
        "FailureReason" => [String.t() | atom()],
        "Status" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type acme_endpoint() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acme_endpoint_summary() :: %{
        "AcmeEndpointArn" => String.t() | atom(),
        "AuthorizationBehavior" => list(any()),
        "CertificateAuthority" => list(),
        "CertificateTags" => list(tag()),
        "Contact" => list(any()),
        "CreatedAt" => [non_neg_integer()],
        "EndpointUrl" => [String.t() | atom()],
        "FailureReason" => [String.t() | atom()],
        "Status" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type acme_endpoint_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acme_external_account_binding() :: %{
        "AcmeEndpointArn" => String.t() | atom(),
        "AcmeExternalAccountBindingArn" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "ExpiresAt" => [non_neg_integer()],
        "LastUsedAt" => [non_neg_integer()],
        "RevokedAt" => [non_neg_integer()],
        "RoleArn" => String.t() | atom(),
        "UpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type acme_external_account_binding() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      acme_external_account_binding_summary() :: %{
        "AcmeEndpointArn" => String.t() | atom(),
        "AcmeExternalAccountBindingArn" => String.t() | atom(),
        "CreatedAt" => [non_neg_integer()],
        "ExpiresAt" => [non_neg_integer()],
        "LastUsedAt" => [non_neg_integer()],
        "RevokedAt" => [non_neg_integer()],
        "RoleArn" => String.t() | atom(),
        "UpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type acme_external_account_binding_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      add_tags_to_certificate_request() :: %{
        required("CertificateArn") => String.t() | atom(),
        required("Tags") => list(tag())
      }
      
  """
  @type add_tags_to_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      agent_automation_detail() :: %{
        "CertificateArn" => String.t() | atom()
      }
      
  """
  @type agent_automation_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      agent_discovery_detail() :: %{
        "Port" => [integer()],
        "ServerName" => [String.t() | atom()]
      }
      
  """
  @type agent_discovery_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      certificate_detail() :: %{
        "AcmeAccountId" => String.t() | atom(),
        "AcmeEndpointArn" => String.t() | atom(),
        "CertificateArn" => String.t() | atom(),
        "CertificateAuthorityArn" => String.t() | atom(),
        "CertificateKeyPairOrigin" => list(any()),
        "CertificateUsage" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "DomainName" => String.t() | atom(),
        "DomainValidationOptions" => list(domain_validation()),
        "ExtendedKeyUsages" => list(extended_key_usage()),
        "FailureReason" => list(any()),
        "ImportedAt" => non_neg_integer(),
        "InUseBy" => list(String.t() | atom()),
        "IssuedAt" => non_neg_integer(),
        "Issuer" => String.t() | atom(),
        "KeyAlgorithm" => list(any()),
        "KeyUsages" => list(key_usage()),
        "ManagedBy" => list(any()),
        "NotAfter" => non_neg_integer(),
        "NotBefore" => non_neg_integer(),
        "Options" => certificate_options(),
        "RenewalEligibility" => list(any()),
        "RenewalSummary" => renewal_summary(),
        "RevocationReason" => list(any()),
        "RevokedAt" => non_neg_integer(),
        "RootHierarchyType" => list(any()),
        "Serial" => String.t() | atom(),
        "SignatureAlgorithm" => String.t() | atom(),
        "Status" => list(any()),
        "Subject" => String.t() | atom(),
        "SubjectAlternativeNames" => list(String.t() | atom()),
        "Type" => list(any()),
        "UpdateSummary" => update_summary()
      }
      
  """
  @type certificate_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      certificate_options() :: %{
        "CertificateTransparencyLoggingPreference" => list(any()),
        "Export" => list(any()),
        "ValidationMethod" => list(any())
      }
      
  """
  @type certificate_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      certificate_search_result() :: %{
        "CertificateArn" => String.t() | atom(),
        "CertificateMetadata" => list(),
        "X509Attributes" => x509_attributes()
      }
      
  """
  @type certificate_search_result() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      certificate_summary() :: %{
        "CertificateArn" => String.t() | atom(),
        "CertificateKeyPairOrigin" => list(any()),
        "CertificateUsage" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "DomainName" => String.t() | atom(),
        "ExportOption" => list(any()),
        "Exported" => boolean(),
        "ExtendedKeyUsages" => list(list(any())()),
        "HasAdditionalSubjectAlternativeNames" => boolean(),
        "ImportedAt" => non_neg_integer(),
        "InUse" => boolean(),
        "IssuedAt" => non_neg_integer(),
        "KeyAlgorithm" => list(any()),
        "KeyUsages" => list(list(any())()),
        "ManagedBy" => list(any()),
        "NotAfter" => non_neg_integer(),
        "NotBefore" => non_neg_integer(),
        "RenewalEligibility" => list(any()),
        "RevokedAt" => non_neg_integer(),
        "RootHierarchyType" => list(any()),
        "Status" => list(any()),
        "SubjectAlternativeNameSummaries" => list(String.t() | atom()),
        "Type" => list(any())
      }
      
  """
  @type certificate_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      common_name_filter() :: %{
        "ComparisonOperator" => list(any()),
        "Value" => String.t() | atom()
      }
      
  """
  @type common_name_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      conflict_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_acme_domain_validation_request() :: %{
        optional("IdempotencyToken") => [String.t() | atom()],
        optional("Tags") => list(tag()),
        required("AcmeEndpointArn") => String.t() | atom(),
        required("DomainName") => String.t() | atom(),
        required("PrevalidationOptions") => list()
      }
      
  """
  @type create_acme_domain_validation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_acme_domain_validation_response() :: %{
        "AcmeDomainValidationArn" => String.t() | atom()
      }
      
  """
  @type create_acme_domain_validation_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_acme_endpoint_request() :: %{
        optional("CertificateTags") => list(tag()),
        optional("Contact") => list(any()),
        optional("IdempotencyToken") => [String.t() | atom()],
        optional("Tags") => list(tag()),
        required("AuthorizationBehavior") => list(any()),
        required("CertificateAuthority") => list()
      }
      
  """
  @type create_acme_endpoint_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_acme_endpoint_response() :: %{
        "AcmeEndpointArn" => String.t() | atom()
      }
      
  """
  @type create_acme_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_acme_external_account_binding_request() :: %{
        optional("Expiration") => expiration(),
        optional("IdempotencyToken") => [String.t() | atom()],
        optional("Tags") => list(tag()),
        required("AcmeEndpointArn") => String.t() | atom(),
        required("RoleArn") => String.t() | atom()
      }
      
  """
  @type create_acme_external_account_binding_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_acme_external_account_binding_response() :: %{
        "ExternalAccountBinding" => acme_external_account_binding()
      }
      
  """
  @type create_acme_external_account_binding_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      custom_attribute() :: %{
        "ObjectIdentifier" => String.t() | atom(),
        "Value" => String.t() | atom()
      }
      
  """
  @type custom_attribute() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_acme_domain_validation_request() :: %{
        required("AcmeDomainValidationArn") => String.t() | atom()
      }
      
  """
  @type delete_acme_domain_validation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_acme_endpoint_request() :: %{
        required("AcmeEndpointArn") => String.t() | atom()
      }
      
  """
  @type delete_acme_endpoint_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_acme_external_account_binding_request() :: %{
        required("AcmeExternalAccountBindingArn") => String.t() | atom()
      }
      
  """
  @type delete_acme_external_account_binding_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_certificate_request() :: %{
        required("CertificateArn") => String.t() | atom()
      }
      
  """
  @type delete_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_member_certificate_authority_input() :: %{
        optional("PermanentDeletionTimeInDays") => [integer()],
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type delete_member_certificate_authority_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_member_certificate_authority_output() :: %{}
      
  """
  @type delete_member_certificate_authority_output() :: %{}

  @typedoc """

  ## Example:
      
      delete_member_certificate_input() :: %{
        required("CertificateArn") => String.t() | atom()
      }
      
  """
  @type delete_member_certificate_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_member_certificate_output() :: %{}
      
  """
  @type delete_member_certificate_output() :: %{}

  @typedoc """

  ## Example:
      
      describe_acme_account_request() :: %{
        required("AccountUrl") => [String.t() | atom()],
        required("AcmeEndpointArn") => String.t() | atom()
      }
      
  """
  @type describe_acme_account_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_acme_account_response() :: %{
        "AcmeAccount" => acme_account()
      }
      
  """
  @type describe_acme_account_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_acme_domain_validation_request() :: %{
        required("AcmeDomainValidationArn") => String.t() | atom()
      }
      
  """
  @type describe_acme_domain_validation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_acme_domain_validation_response() :: %{
        "AcmeDomainValidation" => acme_domain_validation()
      }
      
  """
  @type describe_acme_domain_validation_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_acme_endpoint_request() :: %{
        required("AcmeEndpointArn") => String.t() | atom()
      }
      
  """
  @type describe_acme_endpoint_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_acme_endpoint_response() :: %{
        "AcmeEndpoint" => acme_endpoint()
      }
      
  """
  @type describe_acme_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_acme_external_account_binding_request() :: %{
        required("AcmeExternalAccountBindingArn") => String.t() | atom()
      }
      
  """
  @type describe_acme_external_account_binding_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_acme_external_account_binding_response() :: %{
        "ExternalAccountBinding" => acme_external_account_binding()
      }
      
  """
  @type describe_acme_external_account_binding_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_certificate_request() :: %{
        required("CertificateArn") => String.t() | atom()
      }
      
  """
  @type describe_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_certificate_response() :: %{
        "Certificate" => certificate_detail()
      }
      
  """
  @type describe_certificate_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      distinguished_name() :: %{
        "CommonName" => String.t() | atom(),
        "Country" => String.t() | atom(),
        "CustomAttributes" => list(custom_attribute()),
        "DistinguishedNameQualifier" => String.t() | atom(),
        "DomainComponents" => list(String.t() | atom()),
        "GenerationQualifier" => String.t() | atom(),
        "GivenName" => String.t() | atom(),
        "Initials" => String.t() | atom(),
        "Locality" => String.t() | atom(),
        "Organization" => String.t() | atom(),
        "OrganizationalUnit" => String.t() | atom(),
        "Pseudonym" => String.t() | atom(),
        "SerialNumber" => String.t() | atom(),
        "State" => String.t() | atom(),
        "Surname" => String.t() | atom(),
        "Title" => String.t() | atom()
      }
      
  """
  @type distinguished_name() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      dns_name_filter() :: %{
        "ComparisonOperator" => list(any()),
        "Value" => String.t() | atom()
      }
      
  """
  @type dns_name_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      dns_prevalidation_details() :: %{
        "DomainScope" => domain_scope(),
        "HostedZoneId" => String.t() | atom(),
        "ResourceRecord" => resource_record()
      }
      
  """
  @type dns_prevalidation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      dns_prevalidation_options() :: %{
        "DomainScope" => domain_scope(),
        "HostedZoneId" => String.t() | atom()
      }
      
  """
  @type dns_prevalidation_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      dns_validation_challenge() :: %{
        "ResourceRecord" => resource_record()
      }
      
  """
  @type dns_validation_challenge() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      domain_predicate() :: %{
        "Match" => list(any()),
        "Value" => String.t() | atom()
      }
      
  """
  @type domain_predicate() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      domain_scope() :: %{
        "ExactDomain" => list(any()),
        "Subdomains" => list(any()),
        "Wildcards" => list(any())
      }
      
  """
  @type domain_scope() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      domain_validation() :: %{
        "DomainName" => String.t() | atom(),
        "HttpRedirect" => http_redirect(),
        "ResourceRecord" => resource_record(),
        "ValidationDomain" => String.t() | atom(),
        "ValidationEmails" => list(String.t() | atom()),
        "ValidationMethod" => list(any()),
        "ValidationStatus" => list(any())
      }
      
  """
  @type domain_validation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      domain_validation_method_update_summary() :: %{
        "From" => list(any()),
        "To" => list(any())
      }
      
  """
  @type domain_validation_method_update_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      domain_validation_option() :: %{
        "DomainName" => String.t() | atom(),
        "ValidationDomain" => String.t() | atom()
      }
      
  """
  @type domain_validation_option() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      domain_validation_summary() :: %{
        "ActiveValidationConfiguration" => validation_configuration(),
        "DomainName" => String.t() | atom(),
        "RequestedValidationConfiguration" => validation_configuration()
      }
      
  """
  @type domain_validation_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      email_validation_challenge() :: %{
        "ValidationDomain" => String.t() | atom(),
        "ValidationEmails" => list(String.t() | atom())
      }
      
  """
  @type email_validation_challenge() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      expiration() :: %{
        "Type" => list(any()),
        "Value" => [float()]
      }
      
  """
  @type expiration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      expiry_events_configuration() :: %{
        "DaysBeforeExpiry" => integer()
      }
      
  """
  @type expiry_events_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      export_certificate_request() :: %{
        required("CertificateArn") => String.t() | atom(),
        required("Passphrase") => binary()
      }
      
  """
  @type export_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      export_certificate_response() :: %{
        "Certificate" => String.t() | atom(),
        "CertificateChain" => String.t() | atom(),
        "PrivateKey" => String.t() | atom()
      }
      
  """
  @type export_certificate_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      extended_key_usage() :: %{
        "Name" => list(any()),
        "OID" => String.t() | atom()
      }
      
  """
  @type extended_key_usage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      failure_details() :: %{
        "Message" => [String.t() | atom()],
        "Reason" => list(any())
      }
      
  """
  @type failure_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      filters() :: %{
        "exportOption" => list(any()),
        "extendedKeyUsage" => list(list(any())()),
        "keyTypes" => list(list(any())()),
        "keyUsage" => list(list(any())()),
        "managedBy" => list(any())
      }
      
  """
  @type filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      finding_counts() :: %{
        "Critical" => float(),
        "High" => float(),
        "Informational" => float(),
        "Low" => float(),
        "Medium" => float()
      }
      
  """
  @type finding_counts() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_account_configuration_response() :: %{
        "ExpiryEvents" => expiry_events_configuration()
      }
      
  """
  @type get_account_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_acme_external_account_binding_credentials_request() :: %{
        required("AcmeExternalAccountBindingArn") => String.t() | atom()
      }
      
  """
  @type get_acme_external_account_binding_credentials_request() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      get_acme_external_account_binding_credentials_response() :: %{
        "KeyId" => [String.t() | atom()],
        "MacKey" => String.t() | atom()
      }
      
  """
  @type get_acme_external_account_binding_credentials_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      get_certificate_request() :: %{
        required("CertificateArn") => String.t() | atom()
      }
      
  """
  @type get_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_certificate_response() :: %{
        "Certificate" => String.t() | atom(),
        "CertificateChain" => String.t() | atom()
      }
      
  """
  @type get_certificate_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_inventory_configuration_input() :: %{}
      
  """
  @type get_inventory_configuration_input() :: %{}

  @typedoc """

  ## Example:
      
      get_inventory_configuration_output() :: %{
        "Configuration" => inventory_configuration()
      }
      
  """
  @type get_inventory_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_inventory_insights_input() :: %{
        required("RequestedAggregates") => list(list())
      }
      
  """
  @type get_inventory_insights_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_inventory_insights_output() :: %{
        "Aggregates" => list(inventory_aggregate_result()),
        "CertificateCount" => [float()],
        "UpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type get_inventory_insights_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      http_redirect() :: %{
        "RedirectFrom" => String.t() | atom(),
        "RedirectTo" => String.t() | atom()
      }
      
  """
  @type http_redirect() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      import_certificate_request() :: %{
        optional("CertificateArn") => String.t() | atom(),
        optional("CertificateChain") => binary(),
        optional("Tags") => list(tag()),
        required("Certificate") => binary(),
        required("PrivateKey") => binary()
      }
      
  """
  @type import_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      import_certificate_response() :: %{
        "CertificateArn" => String.t() | atom()
      }
      
  """
  @type import_certificate_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      internal_server_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_args_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_args_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_arn_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_arn_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_domain_validation_options_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_domain_validation_options_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_parameter_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_parameter_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_state_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_state_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_tag_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_tag_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_aggregate_group() :: %{
        "Count" => [float()],
        "MaxDays" => [integer()],
        "MinDays" => [integer()],
        "Value" => [String.t() | atom()]
      }
      
  """
  @type inventory_aggregate_group() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_aggregate_result() :: %{
        "Aggregate" => list(any()),
        "CertificateTypeGroups" => list(inventory_certificate_type_group()),
        "Groups" => list(inventory_aggregate_group()),
        "OtherCount" => [float()],
        "Status" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type inventory_aggregate_result() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_certificate() :: %{
        "FindingCounts" => finding_counts(),
        "HighestFindingSeverity" => list(any()),
        "Identifier" => String.t() | atom(),
        "Identity" => inventory_certificate_identity(),
        "MaterialType" => list(any()),
        "RelatedResourceCount" => [float()],
        "UsageCount" => [float()],
        "Validity" => validity_window(),
        "X509Details" => inventory_x509_details()
      }
      
  """
  @type inventory_certificate() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_certificate_identity() :: %{
        "HasAdditionalIdentifiers" => boolean(),
        "Identifiers" => list([String.t() | atom()]()),
        "Subject" => [String.t() | atom()]
      }
      
  """
  @type inventory_certificate_identity() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_certificate_type_group() :: %{
        "CertificateCount" => [float()],
        "CertificateType" => list(any()),
        "Groups" => list(inventory_aggregate_group())
      }
      
  """
  @type inventory_certificate_type_group() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_configuration() :: %{
        "AccountScope" => account_scope(),
        "DataRetentionDays" => [integer()],
        "ExpiryNotification" => inventory_expiry_notification(),
        "HomeRegion" => String.t() | atom(),
        "InventoryTierConfiguration" => inventory_tier_configuration(),
        "LastDeliveryStatus" => inventory_notification_delivery_status(),
        "LifecycleManagement" => lifecycle_management_configuration(),
        "ProvisioningStatus" => list(any()),
        "ProvisioningStatusReason" => provisioning_status_reason(),
        "RegionalScope" => regional_scope(),
        "Status" => list(any())
      }
      
  """
  @type inventory_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_expiry_notification() :: %{
        "Channel" => list(any()),
        "Enabled" => boolean(),
        "Frequency" => list(any()),
        "LeadTimeDays" => [integer()],
        "TopicArn" => String.t() | atom()
      }
      
  """
  @type inventory_expiry_notification() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_expiry_window_options() :: %{}
      
  """
  @type inventory_expiry_window_options() :: %{}

  @typedoc """

  ## Example:
      
      inventory_finding() :: %{
        "Actual" => [String.t() | atom()],
        "CertificateIdentifier" => String.t() | atom(),
        "EvaluatedAt" => [non_neg_integer()],
        "Expected" => [String.t() | atom()],
        "FindingId" => String.t() | atom(),
        "Reason" => list(any()),
        "Remediation" => [String.t() | atom()],
        "RuleId" => list(any()),
        "Scope" => list(),
        "Severity" => list(any())
      }
      
  """
  @type inventory_finding() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_highest_finding_severity_options() :: %{
        "GroupBy" => list(any())
      }
      
  """
  @type inventory_highest_finding_severity_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_in_use_options() :: %{}
      
  """
  @type inventory_in_use_options() :: %{}

  @typedoc """

  ## Example:
      
      inventory_issuance_type_options() :: %{}
      
  """
  @type inventory_issuance_type_options() :: %{}

  @typedoc """

  ## Example:
      
      inventory_key_algorithm_options() :: %{}
      
  """
  @type inventory_key_algorithm_options() :: %{}

  @typedoc """

  ## Example:
      
      inventory_notification_delivery_status() :: %{
        "Message" => [String.t() | atom()],
        "Status" => list(any()),
        "UpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type inventory_notification_delivery_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_region_options() :: %{}
      
  """
  @type inventory_region_options() :: %{}

  @typedoc """

  ## Example:
      
      inventory_related_resource() :: %{
        "AssociationStatus" => list(any()),
        "IssuanceType" => list(any()),
        "Metadata" => list(),
        "ResourceArn" => String.t() | atom(),
        "ResourceType" => list(any())
      }
      
  """
  @type inventory_related_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_tier_configuration() :: %{
        "ScheduledChange" => inventory_tier_scheduled_change(),
        "Status" => list(any()),
        "Tier" => list(any())
      }
      
  """
  @type inventory_tier_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_tier_scheduled_change() :: %{
        "EffectiveAt" => [non_neg_integer()],
        "Tier" => list(any())
      }
      
  """
  @type inventory_tier_scheduled_change() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_time_range() :: %{
        "After" => [non_neg_integer()],
        "Before" => [non_neg_integer()]
      }
      
  """
  @type inventory_time_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_usage() :: %{
        "AccountId" => String.t() | atom(),
        "AgentReported" => list(),
        "CertificateIdentifier" => String.t() | atom(),
        "LastObservedAt" => [non_neg_integer()],
        "Region" => String.t() | atom(),
        "Target" => list()
      }
      
  """
  @type inventory_usage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      inventory_x509_details() :: %{
        "IssuanceType" => list(any()),
        "Issuer" => [String.t() | atom()],
        "KeyAlgorithm" => list(any()),
        "KeySizeBits" => integer(),
        "NotAfter" => [non_neg_integer()],
        "NotBefore" => [non_neg_integer()],
        "SerialNumber" => [String.t() | atom()],
        "SignatureAlgorithm" => [String.t() | atom()],
        "SubjectAlternativeNames" => list([String.t() | atom()]())
      }
      
  """
  @type inventory_x509_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      key_usage() :: %{
        "Name" => list(any())
      }
      
  """
  @type key_usage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      lifecycle_management() :: %{
        "Status" => list(any())
      }
      
  """
  @type lifecycle_management() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      lifecycle_management_configuration() :: %{
        "ProvisioningStatus" => list(any()),
        "ProvisioningStatusReason" => provisioning_status_reason(),
        "Status" => list(any())
      }
      
  """
  @type lifecycle_management_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      limit_exceeded_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type limit_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_acme_accounts_request() :: %{
        optional("MaxResults") => [integer()],
        optional("NextToken") => [String.t() | atom()],
        required("AcmeEndpointArn") => String.t() | atom()
      }
      
  """
  @type list_acme_accounts_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_acme_accounts_response() :: %{
        "AcmeAccounts" => list(acme_account_summary()),
        "NextToken" => [String.t() | atom()]
      }
      
  """
  @type list_acme_accounts_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_acme_domain_validations_request() :: %{
        optional("MaxResults") => [integer()],
        optional("NextToken") => [String.t() | atom()],
        required("AcmeEndpointArn") => String.t() | atom()
      }
      
  """
  @type list_acme_domain_validations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_acme_domain_validations_response() :: %{
        "AcmeDomainValidations" => list(acme_domain_validation_summary()),
        "NextToken" => [String.t() | atom()]
      }
      
  """
  @type list_acme_domain_validations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_acme_endpoints_request() :: %{
        optional("MaxResults") => [integer()],
        optional("NextToken") => [String.t() | atom()]
      }
      
  """
  @type list_acme_endpoints_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_acme_endpoints_response() :: %{
        "AcmeEndpoints" => list(acme_endpoint_summary()),
        "NextToken" => [String.t() | atom()]
      }
      
  """
  @type list_acme_endpoints_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_acme_external_account_bindings_request() :: %{
        optional("MaxResults") => [integer()],
        optional("NextToken") => [String.t() | atom()],
        required("AcmeEndpointArn") => String.t() | atom()
      }
      
  """
  @type list_acme_external_account_bindings_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_acme_external_account_bindings_response() :: %{
        "ExternalAccountBindings" => list(acme_external_account_binding_summary()),
        "NextToken" => [String.t() | atom()]
      }
      
  """
  @type list_acme_external_account_bindings_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_certificate_domain_validations_request() :: %{
        optional("MaxItems") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("CertificateArn") => String.t() | atom()
      }
      
  """
  @type list_certificate_domain_validations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_certificate_domain_validations_response() :: %{
        "DomainValidationSummaryList" => list(domain_validation_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_certificate_domain_validations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_certificates_request() :: %{
        optional("CertificateKeyPairOrigins") => list(list(any())()),
        optional("CertificateStatuses") => list(list(any())()),
        optional("Includes") => filters(),
        optional("MaxItems") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("RootHierarchyTypes") => list(list(any())()),
        optional("SortBy") => list(any()),
        optional("SortOrder") => list(any())
      }
      
  """
  @type list_certificates_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_certificates_response() :: %{
        "CertificateSummaryList" => list(certificate_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_certificates_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_inventory_findings_input() :: %{
        optional("MaxResults") => [integer()],
        optional("NextToken") => [String.t() | atom()],
        optional("Severity") => list(any()),
        required("CertificateIdentifier") => String.t() | atom()
      }
      
  """
  @type list_inventory_findings_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_inventory_findings_output() :: %{
        "Findings" => list(inventory_finding()),
        "HighestFindingSeverity" => list(any()),
        "NextToken" => [String.t() | atom()],
        "TotalCount" => [float()],
        "TotalCountRelation" => list(any())
      }
      
  """
  @type list_inventory_findings_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_inventory_related_resources_input() :: %{
        optional("MaxResults") => [integer()],
        optional("NextToken") => [String.t() | atom()],
        required("CertificateIdentifier") => String.t() | atom()
      }
      
  """
  @type list_inventory_related_resources_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_inventory_related_resources_output() :: %{
        "NextToken" => [String.t() | atom()],
        "RelatedResources" => list(inventory_related_resource()),
        "TotalCount" => [float()],
        "TotalCountRelation" => list(any())
      }
      
  """
  @type list_inventory_related_resources_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_inventory_usages_input() :: %{
        optional("MaxResults") => [integer()],
        optional("NextToken") => [String.t() | atom()],
        required("CertificateIdentifier") => String.t() | atom()
      }
      
  """
  @type list_inventory_usages_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_inventory_usages_output() :: %{
        "NextToken" => [String.t() | atom()],
        "TotalCount" => [float()],
        "TotalCountRelation" => list(any()),
        "Usages" => list(inventory_usage())
      }
      
  """
  @type list_inventory_usages_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_tags_for_certificate_request() :: %{
        required("CertificateArn") => String.t() | atom()
      }
      
  """
  @type list_tags_for_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_tags_for_certificate_response() :: %{
        "Tags" => list(tag())
      }
      
  """
  @type list_tags_for_certificate_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_tags_for_resource_request() :: %{
        required("ResourceArn") => String.t() | atom()
      }
      
  """
  @type list_tags_for_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_tags_for_resource_response() :: %{
        "Tags" => list(tag())
      }
      
  """
  @type list_tags_for_resource_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      other_name() :: %{
        "ObjectIdentifier" => String.t() | atom(),
        "Value" => String.t() | atom()
      }
      
  """
  @type other_name() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      private_ca_certificate_authority_arn_predicate() :: %{
        "Relationship" => list(any()),
        "Value" => String.t() | atom()
      }
      
  """
  @type private_ca_certificate_authority_arn_predicate() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      private_ca_crl_configuration() :: %{
        "CrlDistributionPointExtensionConfiguration" => private_ca_crl_distribution_point_extension_configuration(),
        "CrlType" => list(any()),
        "CustomCname" => [String.t() | atom()],
        "CustomPath" => [String.t() | atom()],
        "Enabled" => boolean(),
        "ExpirationInDays" => [integer()],
        "S3ObjectAcl" => list(any())
      }
      
  """
  @type private_ca_crl_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      private_ca_crl_distribution_point_extension_configuration() :: %{
        "OmitExtension" => boolean()
      }
      
  """
  @type private_ca_crl_distribution_point_extension_configuration() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      private_ca_metadata_certificate_authority() :: %{
        "CreatedAt" => [non_neg_integer()],
        "KeyStorageSecurityStandard" => list(any()),
        "LastStateChangeAt" => [non_neg_integer()],
        "NotAfter" => [non_neg_integer()],
        "NotBefore" => [non_neg_integer()],
        "RestorableUntil" => [non_neg_integer()],
        "Serial" => [String.t() | atom()],
        "Status" => list(any()),
        "Type" => list(any()),
        "UpdatedAt" => [non_neg_integer()],
        "UsageMode" => list(any())
      }
      
  """
  @type private_ca_metadata_certificate_authority() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      private_ca_ocsp_configuration() :: %{
        "Enabled" => boolean(),
        "OcspCustomCname" => [String.t() | atom()]
      }
      
  """
  @type private_ca_ocsp_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      private_ca_revocation_configuration() :: %{
        "CrlConfiguration" => private_ca_crl_configuration(),
        "OcspConfiguration" => private_ca_ocsp_configuration()
      }
      
  """
  @type private_ca_revocation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      provisioning_status_reason() :: %{
        "Code" => list(any()),
        "Message" => [String.t() | atom()]
      }
      
  """
  @type provisioning_status_reason() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      public_certificate_authority() :: %{
        "AllowedKeyAlgorithms" => list(list(any())())
      }
      
  """
  @type public_certificate_authority() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_account_configuration_request() :: %{
        optional("ExpiryEvents") => expiry_events_configuration(),
        required("IdempotencyToken") => String.t() | atom()
      }
      
  """
  @type put_account_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_inventory_configuration_input() :: %{
        optional("DataRetentionDays") => [integer()],
        optional("ExpiryNotification") => inventory_expiry_notification(),
        optional("InventoryTier") => list(any()),
        optional("LifecycleManagement") => lifecycle_management(),
        required("AccountScope") => account_scope(),
        required("RegionalScope") => regional_scope(),
        required("Status") => list(any())
      }
      
  """
  @type put_inventory_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_inventory_configuration_output() :: %{
        "Configuration" => inventory_configuration()
      }
      
  """
  @type put_inventory_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      regional_scope() :: %{
        "Mode" => list(any()),
        "Regions" => list(String.t() | atom())
      }
      
  """
  @type regional_scope() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      remove_tags_from_certificate_request() :: %{
        required("CertificateArn") => String.t() | atom(),
        required("Tags") => list(tag())
      }
      
  """
  @type remove_tags_from_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      renew_certificate_request() :: %{
        required("CertificateArn") => String.t() | atom()
      }
      
  """
  @type renew_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      renew_member_certificate_input() :: %{
        required("CertificateArn") => String.t() | atom()
      }
      
  """
  @type renew_member_certificate_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      renew_member_certificate_output() :: %{}
      
  """
  @type renew_member_certificate_output() :: %{}

  @typedoc """

  ## Example:
      
      renewal_summary() :: %{
        "DomainValidationOptions" => list(domain_validation()),
        "RenewalStatus" => list(any()),
        "RenewalStatusReason" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type renewal_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      request_certificate_request() :: %{
        optional("CertificateAuthorityArn") => String.t() | atom(),
        optional("CertificateUsage") => list(any()),
        optional("DomainValidationOptions") => list(domain_validation_option()),
        optional("IdempotencyToken") => String.t() | atom(),
        optional("KeyAlgorithm") => list(any()),
        optional("ManagedBy") => list(any()),
        optional("Options") => certificate_options(),
        optional("RootHierarchyType") => list(any()),
        optional("SubjectAlternativeNames") => list(String.t() | atom()),
        optional("Tags") => list(tag()),
        optional("ValidationMethod") => list(any()),
        required("DomainName") => String.t() | atom()
      }
      
  """
  @type request_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      request_certificate_response() :: %{
        "CertificateArn" => String.t() | atom()
      }
      
  """
  @type request_certificate_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      request_in_progress_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type request_in_progress_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resend_validation_email_request() :: %{
        required("CertificateArn") => String.t() | atom(),
        required("Domain") => String.t() | atom(),
        required("ValidationDomain") => String.t() | atom()
      }
      
  """
  @type resend_validation_email_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_identifier() :: %{
        "ResourceType" => list(any()),
        "Value" => [String.t() | atom()]
      }
      
  """
  @type resource_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_in_use_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type resource_in_use_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_record() :: %{
        "Name" => String.t() | atom(),
        "Type" => list(any()),
        "Value" => String.t() | atom()
      }
      
  """
  @type resource_record() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      restore_member_certificate_authority_input() :: %{
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type restore_member_certificate_authority_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      restore_member_certificate_authority_output() :: %{}
      
  """
  @type restore_member_certificate_authority_output() :: %{}

  @typedoc """

  ## Example:
      
      revoke_acme_account_request() :: %{
        required("AccountUrl") => [String.t() | atom()],
        required("AcmeEndpointArn") => String.t() | atom()
      }
      
  """
  @type revoke_acme_account_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      revoke_acme_external_account_binding_request() :: %{
        required("AcmeExternalAccountBindingArn") => String.t() | atom()
      }
      
  """
  @type revoke_acme_external_account_binding_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      revoke_certificate_request() :: %{
        required("CertificateArn") => String.t() | atom(),
        required("RevocationReason") => list(any())
      }
      
  """
  @type revoke_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      revoke_certificate_response() :: %{
        "CertificateArn" => String.t() | atom()
      }
      
  """
  @type revoke_certificate_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      revoke_member_certificate_input() :: %{
        required("CertificateArn") => String.t() | atom(),
        required("RevocationReason") => list(any())
      }
      
  """
  @type revoke_member_certificate_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      revoke_member_certificate_output() :: %{
        "CertificateArn" => String.t() | atom()
      }
      
  """
  @type revoke_member_certificate_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      revoke_member_issued_certificate_input() :: %{
        required("CertificateAuthorityArn") => String.t() | atom(),
        required("CertificateSerial") => String.t() | atom(),
        required("RevocationReason") => list(any())
      }
      
  """
  @type revoke_member_issued_certificate_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      revoke_member_issued_certificate_output() :: %{}
      
  """
  @type revoke_member_issued_certificate_output() :: %{}

  @typedoc """

  ## Example:
      
      search_certificates_request() :: %{
        optional("FilterStatement") => list(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("SortBy") => list(any()),
        optional("SortOrder") => list(any())
      }
      
  """
  @type search_certificates_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      search_certificates_response() :: %{
        "NextToken" => String.t() | atom(),
        "Results" => list(certificate_search_result())
      }
      
  """
  @type search_certificates_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      search_inventory_input() :: %{
        optional("Filter") => list(),
        optional("MaxResults") => [integer()],
        optional("NextToken") => [String.t() | atom()],
        optional("SortBy") => list(any()),
        optional("SortOrder") => list(any())
      }
      
  """
  @type search_inventory_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      search_inventory_output() :: %{
        "Certificates" => list(inventory_certificate()),
        "NextToken" => [String.t() | atom()],
        "TotalCount" => [float()],
        "TotalCountRelation" => list(any())
      }
      
  """
  @type search_inventory_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      series_finding_context() :: %{
        "AccountId" => String.t() | atom(),
        "CertificateArn" => String.t() | atom(),
        "Region" => String.t() | atom()
      }
      
  """
  @type series_finding_context() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      service_quota_exceeded_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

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
      
      tag_policy_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type tag_policy_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      tag_resource_request() :: %{
        required("ResourceArn") => String.t() | atom(),
        required("Tags") => list(tag())
      }
      
  """
  @type tag_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      throttling_exception() :: %{
        "message" => String.t() | atom(),
        "throttlingReasons" => list(throttling_reason())
      }
      
  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      throttling_reason() :: %{
        "reason" => String.t() | atom(),
        "resource" => String.t() | atom()
      }
      
  """
  @type throttling_reason() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      timestamp_range() :: %{
        "End" => non_neg_integer(),
        "Start" => non_neg_integer()
      }
      
  """
  @type timestamp_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      too_many_tags_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type too_many_tags_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      untag_resource_request() :: %{
        required("ResourceArn") => String.t() | atom(),
        required("TagKeys") => list(String.t() | atom())
      }
      
  """
  @type untag_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_acme_domain_validation_request() :: %{
        optional("PrevalidationOptions") => list(),
        required("AcmeDomainValidationArn") => String.t() | atom()
      }
      
  """
  @type update_acme_domain_validation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_acme_endpoint_request() :: %{
        optional("AuthorizationBehavior") => list(any()),
        optional("CertificateAuthority") => list(),
        optional("Contact") => list(any()),
        required("AcmeEndpointArn") => String.t() | atom()
      }
      
  """
  @type update_acme_endpoint_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_certificate_options_request() :: %{
        required("CertificateArn") => String.t() | atom(),
        required("Options") => certificate_options()
      }
      
  """
  @type update_certificate_options_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_member_certificate_authority_input() :: %{
        optional("RevocationConfiguration") => private_ca_revocation_configuration(),
        optional("Status") => list(any()),
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type update_member_certificate_authority_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_member_certificate_authority_output() :: %{}
      
  """
  @type update_member_certificate_authority_output() :: %{}

  @typedoc """

  ## Example:
      
      update_member_certificate_options_input() :: %{
        required("CertificateArn") => String.t() | atom(),
        required("Options") => acm_certificate_options()
      }
      
  """
  @type update_member_certificate_options_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_member_certificate_options_output() :: %{}
      
  """
  @type update_member_certificate_options_output() :: %{}

  @typedoc """

  ## Example:
      
      update_summary() :: %{
        "DomainValidationMethodUpdateSummary" => domain_validation_method_update_summary(),
        "RequestedAt" => non_neg_integer(),
        "Status" => list(any()),
        "Type" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type update_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validation_configuration() :: %{
        "ValidationChallenge" => list(),
        "ValidationMethod" => list(any()),
        "ValidationStatus" => list(any())
      }
      
  """
  @type validation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validation_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validity_window() :: %{
        "NotAfter" => [non_neg_integer()],
        "NotBefore" => [non_neg_integer()]
      }
      
  """
  @type validity_window() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      x509_attributes() :: %{
        "ExtendedKeyUsages" => list(list(any())()),
        "Issuer" => distinguished_name(),
        "KeyAlgorithm" => list(any()),
        "KeyUsages" => list(list(any())()),
        "NotAfter" => non_neg_integer(),
        "NotBefore" => non_neg_integer(),
        "SerialNumber" => String.t() | atom(),
        "Subject" => distinguished_name(),
        "SubjectAlternativeNames" => list(list())
      }
      
  """
  @type x509_attributes() :: %{(String.t() | atom()) => any()}

  @type add_tags_to_certificate_errors() ::
          validation_exception()
          | too_many_tags_exception()
          | throttling_exception()
          | tag_policy_exception()
          | resource_not_found_exception()
          | invalid_tag_exception()
          | invalid_parameter_exception()
          | invalid_arn_exception()

  @type create_acme_domain_validation_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_acme_endpoint_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_acme_external_account_binding_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_acme_domain_validation_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_acme_endpoint_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_acme_external_account_binding_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_certificate_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | resource_in_use_exception()
          | invalid_arn_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_member_certificate_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_member_certificate_authority_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type describe_acme_account_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type describe_acme_domain_validation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type describe_acme_endpoint_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type describe_acme_external_account_binding_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type describe_certificate_errors() ::
          validation_exception() | resource_not_found_exception() | invalid_arn_exception()

  @type export_certificate_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | request_in_progress_exception()
          | invalid_arn_exception()

  @type get_account_configuration_errors() :: throttling_exception() | access_denied_exception()

  @type get_acme_external_account_binding_credentials_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_certificate_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | request_in_progress_exception()
          | invalid_arn_exception()

  @type get_inventory_configuration_errors() ::
          throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_inventory_insights_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type import_certificate_errors() ::
          validation_exception()
          | too_many_tags_exception()
          | tag_policy_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | invalid_tag_exception()
          | invalid_parameter_exception()
          | invalid_arn_exception()
          | conflict_exception()

  @type list_acme_accounts_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_acme_domain_validations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_acme_endpoints_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_acme_external_account_bindings_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_certificate_domain_validations_errors() ::
          throttling_exception()
          | resource_not_found_exception()
          | invalid_args_exception()
          | access_denied_exception()

  @type list_certificates_errors() :: validation_exception() | invalid_args_exception()

  @type list_inventory_findings_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_inventory_related_resources_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_inventory_usages_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_tags_for_certificate_errors() ::
          validation_exception() | resource_not_found_exception() | invalid_arn_exception()

  @type list_tags_for_resource_errors() :: validation_exception() | resource_not_found_exception()

  @type put_account_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | conflict_exception()
          | access_denied_exception()

  @type put_inventory_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type remove_tags_from_certificate_errors() ::
          validation_exception()
          | throttling_exception()
          | tag_policy_exception()
          | resource_not_found_exception()
          | invalid_tag_exception()
          | invalid_parameter_exception()
          | invalid_arn_exception()

  @type renew_certificate_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | request_in_progress_exception()
          | invalid_arn_exception()

  @type renew_member_certificate_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type request_certificate_errors() ::
          too_many_tags_exception()
          | tag_policy_exception()
          | limit_exceeded_exception()
          | invalid_tag_exception()
          | invalid_parameter_exception()
          | invalid_domain_validation_options_exception()
          | invalid_arn_exception()

  @type resend_validation_email_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | invalid_state_exception()
          | invalid_domain_validation_options_exception()
          | invalid_arn_exception()

  @type restore_member_certificate_authority_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type revoke_acme_account_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type revoke_acme_external_account_binding_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type revoke_certificate_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | resource_in_use_exception()
          | invalid_arn_exception()
          | conflict_exception()
          | access_denied_exception()

  @type revoke_member_certificate_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type revoke_member_issued_certificate_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type search_certificates_errors() ::
          validation_exception() | throttling_exception() | access_denied_exception()

  @type search_inventory_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type tag_resource_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()

  @type untag_resource_errors() :: validation_exception() | resource_not_found_exception()

  @type update_acme_domain_validation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_acme_endpoint_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_certificate_options_errors() ::
          validation_exception()
          | resource_not_found_exception()
          | limit_exceeded_exception()
          | invalid_state_exception()
          | invalid_arn_exception()
          | conflict_exception()

  @type update_member_certificate_authority_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_member_certificate_options_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2015-12-08",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "acm",
      global?: false,
      hostname: nil,
      protocol: "json",
      service_id: "ACM",
      signature_version: "v4",
      signing_name: "acm",
      target_prefix: "CertificateManager"
    }
  end

  @doc """
  Adds one or more tags to an ACM certificate.

  Tags are labels that you can use to identify and organize your Amazon Web
  Services resources. Each tag consists of a `key` and an optional `value`. You
  specify the certificate on input by its Amazon Resource Name (ARN). You specify
  the tag by using a key-value pair.

  This action applies only to the `certificate` resource type. For all other ACM
  resource types, use `TagResource` instead.

  You can apply a tag to just one certificate if you want to identify a specific
  characteristic of that certificate, or you can apply the same tag to multiple
  certificates if you want to filter for a common relationship among those
  certificates. Similarly, you can apply the same tag to multiple resources if you
  want to specify a relationship among those resources. For example, you can add
  the same tag to an ACM certificate and an Elastic Load Balancing load balancer
  to indicate that they are both used by the same website. For more information,
  see [Tagging ACM certificates](https://docs.aws.amazon.com/acm/latest/userguide/tags.html).

  To remove one or more tags, use the `RemoveTagsFromCertificate` action. To view
  all of the tags that have been applied to the certificate, use the
  `ListTagsForCertificate` action.
  """
  @spec add_tags_to_certificate(map(), add_tags_to_certificate_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, add_tags_to_certificate_errors()}
  def add_tags_to_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AddTagsToCertificate", input, options)
  end

  @doc """
  Creates a domain validation for an ACME endpoint.

  Domain validations authorize the endpoint to issue certificates for specified
  domain names. You configure prevalidation to prove domain ownership.
  """
  @spec create_acme_domain_validation(map(), create_acme_domain_validation_request(), list()) ::
          {:ok, create_acme_domain_validation_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_acme_domain_validation_errors()}
  def create_acme_domain_validation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateAcmeDomainValidation", input, options)
  end

  @doc """
  Creates an ACME endpoint, which is a managed ACME server with a unique endpoint
  URL.

  After creation, ACME clients can use the endpoint URL to automate certificate
  issuance using the ACME protocol.
  """
  @spec create_acme_endpoint(map(), create_acme_endpoint_request(), list()) ::
          {:ok, create_acme_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_acme_endpoint_errors()}
  def create_acme_endpoint(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateAcmeEndpoint", input, options)
  end

  @doc """
  Creates an external account binding (EAB) for an ACME endpoint.

  An EAB provides credentials that authorize an ACME client to register an account
  with the endpoint. Each EAB is associated with an IAM role that controls what
  certificate operations the ACME client can perform.
  """
  @spec create_acme_external_account_binding(
          map(),
          create_acme_external_account_binding_request(),
          list()
        ) ::
          {:ok, create_acme_external_account_binding_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_acme_external_account_binding_errors()}
  def create_acme_external_account_binding(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateAcmeExternalAccountBinding", input, options)
  end

  @doc """
  Deletes a domain validation.

  After deletion, the ACME endpoint can no longer issue certificates for the
  associated domain.
  """
  @spec delete_acme_domain_validation(map(), delete_acme_domain_validation_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_acme_domain_validation_errors()}
  def delete_acme_domain_validation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteAcmeDomainValidation", input, options)
  end

  @doc """
  Deletes an ACME endpoint.

  After deletion, the endpoint URL is no longer accessible and ACME clients cannot
  issue certificates through it. Any existing external account bindings and domain
  validations associated with the endpoint are also deleted.
  """
  @spec delete_acme_endpoint(map(), delete_acme_endpoint_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_acme_endpoint_errors()}
  def delete_acme_endpoint(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteAcmeEndpoint", input, options)
  end

  @doc """
  Deletes an external account binding.

  Previously fetched credentials for this binding will no longer be usable for
  account registration. A deleted binding cannot be recovered.
  """
  @spec delete_acme_external_account_binding(
          map(),
          delete_acme_external_account_binding_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_acme_external_account_binding_errors()}
  def delete_acme_external_account_binding(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteAcmeExternalAccountBinding", input, options)
  end

  @doc """
  Deletes a certificate and its associated private key.

  If this action succeeds, the certificate is not available for use by Amazon Web
  Services services integrated with ACM. Deleting a certificate is eventually
  consistent. The may be a short delay before the certificate no longer appears in
  the list that can be displayed by calling the `ListCertificates` action or be
  retrieved by calling the `GetCertificate` action.

  You cannot delete an ACM certificate that is being used by another Amazon Web
  Services service. To delete a certificate that is in use, you must first remove
  the certificate association using the console or the CLI for the associated
  service.

  Deleting a certificate issued by a private certificate authority (CA) has no
  effect on the CA. You will continue to be charged for the CA until it is
  deleted. For more information, see [ Deleting Your Private CA](https://docs.aws.amazon.com/privateca/latest/userguide/PCADeleteCA.html) in
  the *Private Certificate Authority User Guide*.

  You cannot delete a certificate with a `CertificateKeyPairOrigin` of `ACME`. ACM
  automatically deletes these certificates 1 year after they expire.

  Deleting a certificate issued by a private certificate authority (CA) has no
  effect on the CA. You will continue to be charged for the CA until it is
  deleted. For more information, see [Deleting your private CA](https://docs.aws.amazon.com/privateca/latest/userguide/PCADeleteCA.html) in
  the *Amazon Web Services Private Certificate Authority User Guide*.
  """
  @spec delete_certificate(map(), delete_certificate_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_certificate_errors()}
  def delete_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteCertificate", input, options)
  end

  @doc """
  Deletes an AWS Certificate Manager (ACM) certificate in a member account of the
  caller's organization.

  ACM applies
  the rules of its DeleteCertificate operation, including when it cannot delete a
  certificate. For details, see
  DeleteCertificate in the AWS Certificate Manager API Reference.

  The caller must be the organization's management account or its delegated
  administrator, Certificate actions for
  organizations must be on, and the call must be made in the organization's home
  Region. For every check and error,
  see RenewMemberCertificate.
  """
  @spec delete_member_certificate(map(), delete_member_certificate_input(), list()) ::
          {:ok, delete_member_certificate_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_member_certificate_errors()}
  def delete_member_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteMemberCertificate", input, options)
  end

  @doc """
  Deletes a private certificate authority (CA) in a member account of the caller's
  organization.

  AWS Private
  Certificate Authority (AWS Private CA) applies the rules of its
  DeleteCertificateAuthority operation, including
  which CA states can be deleted and how long a deleted CA can be restored. For
  details, see
  DeleteCertificateAuthority in the AWS Private CA API Reference.

  The caller must be the organization's management account or its delegated
  administrator, Certificate actions for
  organizations must be on, and the call must be made in the organization's home
  Region. For every check and error,
  see UpdateMemberCertificateAuthority.
  """
  @spec delete_member_certificate_authority(
          map(),
          delete_member_certificate_authority_input(),
          list()
        ) ::
          {:ok, delete_member_certificate_authority_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_member_certificate_authority_errors()}
  def delete_member_certificate_authority(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteMemberCertificateAuthority", input, options)
  end

  @doc """
  Returns detailed metadata about the specified ACME account, including its
  status, public key thumbprint, and associated external account binding.
  """
  @spec describe_acme_account(map(), describe_acme_account_request(), list()) ::
          {:ok, describe_acme_account_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_acme_account_errors()}
  def describe_acme_account(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeAcmeAccount", input, options)
  end

  @doc """
  Returns detailed metadata about the specified domain validation, including its
  status, domain scope, and DNS resource records required for validation.
  """
  @spec describe_acme_domain_validation(map(), describe_acme_domain_validation_request(), list()) ::
          {:ok, describe_acme_domain_validation_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_acme_domain_validation_errors()}
  def describe_acme_domain_validation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeAcmeDomainValidation", input, options)
  end

  @doc """
  Returns detailed metadata about the specified ACME endpoint, including its
  status, URL, authorization behavior, and certificate authority configuration.
  """
  @spec describe_acme_endpoint(map(), describe_acme_endpoint_request(), list()) ::
          {:ok, describe_acme_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_acme_endpoint_errors()}
  def describe_acme_endpoint(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeAcmeEndpoint", input, options)
  end

  @doc """
  Returns detailed metadata about the specified external account binding,
  including the associated IAM role, expiration time, and usage history.
  """
  @spec describe_acme_external_account_binding(
          map(),
          describe_acme_external_account_binding_request(),
          list()
        ) ::
          {:ok, describe_acme_external_account_binding_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_acme_external_account_binding_errors()}
  def describe_acme_external_account_binding(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeAcmeExternalAccountBinding", input, options)
  end

  @doc """
  Returns detailed metadata about the specified ACM certificate.

  If you have just created a certificate using the `RequestCertificate` action,
  there is a delay of several seconds before you can retrieve information about
  it.
  """
  @spec describe_certificate(map(), describe_certificate_request(), list()) ::
          {:ok, describe_certificate_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_certificate_errors()}
  def describe_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeCertificate", input, options)
  end

  @doc """
  Exports a private certificate issued by a private certificate authority (CA) or
  a public certificate for use anywhere.

  The exported file contains the certificate, the certificate chain, and the
  encrypted private key associated with the public key that is embedded in the
  certificate. For security, you must assign a passphrase for the private key when
  exporting it.

  For information about exporting and formatting a certificate using the ACM
  console or CLI, see [Export a private certificate](https://docs.aws.amazon.com/acm/latest/userguide/export-private.html)
  and [Export a public certificate](https://docs.aws.amazon.com/acm/latest/userguide/export-public-certificate).

  ACM public certificates created prior to June 17, 2025 cannot be exported.
  """
  @spec export_certificate(map(), export_certificate_request(), list()) ::
          {:ok, export_certificate_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, export_certificate_errors()}
  def export_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ExportCertificate", input, options)
  end

  @doc """
  Returns the account configuration options associated with an Amazon Web Services
  account.
  """
  @spec get_account_configuration(map(), %{}, list()) ::
          {:ok, get_account_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_account_configuration_errors()}
  def get_account_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetAccountConfiguration", input, options)
  end

  @doc """
  Retrieves the key ID and MAC key credentials for an external account binding.

  These credentials are used by ACME clients during account registration to bind
  to the endpoint.
  """
  @spec get_acme_external_account_binding_credentials(
          map(),
          get_acme_external_account_binding_credentials_request(),
          list()
        ) ::
          {:ok, get_acme_external_account_binding_credentials_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_acme_external_account_binding_credentials_errors()}
  def get_acme_external_account_binding_credentials(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetAcmeExternalAccountBindingCredentials", input, options)
  end

  @doc """
  Retrieves a certificate and its certificate chain.

  The certificate may be either a public or private certificate issued using the
  ACM `RequestCertificate` action, or a certificate imported into ACM using the
  `ImportCertificate` action. The chain consists of the certificate of the issuing
  CA and the intermediate certificates of any other subordinate CAs. All of the
  certificates are base64 encoded. You can use
  [OpenSSL](https://wiki.openssl.org/index.php/Command_Line_Utilities) to decode
  the certificates and inspect individual fields.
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
  Returns the organization's configuration for Certificate inventory for
  organizations.

  The certificate inventory is
  the set of certificates observed in the organization's accounts. The
  configuration says which Regions and accounts
  are collected, how long data is kept, and whether collection is on. It also
  shows how far setup has progressed, the
  organization's AWS Certificate Manager (ACM) plan (Essentials or Pro), and
  whether Certificate actions for
  organizations are on. Certificate actions are the operations that act on
  certificates and certificate
  authorities in the organization's member accounts.

  The caller must be the organization's management account or its delegated
  administrator. If the caller's account is
  not in an organization, or the caller is neither of these accounts, the
  operation returns AccessDeniedException. The
  message names the unmet condition. Before the first PutInventoryConfiguration
  call, the operation returns
  ResourceNotFoundException.
  """
  @spec get_inventory_configuration(map(), get_inventory_configuration_input(), list()) ::
          {:ok, get_inventory_configuration_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_inventory_configuration_errors()}
  def get_inventory_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetInventoryConfiguration", input, options)
  end

  @doc """
  Returns certificate counts from Certificate inventory for organizations, broken
  down by the requested aggregates.

  The
  certificate inventory is the set of certificates observed in the organization's
  accounts. An aggregate groups the
  count by one property, such as Region or key algorithm. Every aggregate except
  EXPIRY_WINDOW is
  ranked: it lists groups largest first and omits empty groups.

  The counts are precomputed, so the response and each aggregate result carry
  their own UpdatedAt, which can be
  earlier than the request. For a count under any other filter, use
  SearchInventory, whose TotalCount is computed at
  query time.

  Each aggregate is computed on its own, so one aggregate can be FAILED while the
  others are COMPLETE. Before the
  first PutInventoryConfiguration call, and while ProvisioningStatus is ENABLING,
  the counts might not be computed
  yet. Until they are, CertificateCount is 0 and UpdatedAt is absent. Ranked
  aggregates are COMPLETE with an empty
  Groups list. EXPIRY_WINDOW is FAILED until the first daily EXPIRY_WINDOW
  computation has run. While Status is
  DISABLED, retained data is served until retention removes it.

  The caller must be the organization's management account or its delegated
  administrator. If the caller's account is
  not in an organization, or the caller is neither of these accounts, the
  operation returns AccessDeniedException. The
  message names the unmet condition. GetInventoryInsights does not return
  ResourceNotFoundException. Before the first
  PutInventoryConfiguration call, only the management account can call it; a
  delegated administrator receives
  AccessDeniedException.

  A repeated aggregate returns ValidationException. An entry that selects no
  aggregate, or more than one, also returns
  ValidationException.
  """
  @spec get_inventory_insights(map(), get_inventory_insights_input(), list()) ::
          {:ok, get_inventory_insights_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_inventory_insights_errors()}
  def get_inventory_insights(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetInventoryInsights", input, options)
  end

  @doc """
  Imports a certificate into Certificate Manager (ACM) to use with services that
  are integrated with ACM.

  Note that [integrated services](https://docs.aws.amazon.com/acm/latest/userguide/acm-services.html)
  allow only certificate types and keys they support to be associated with their
  resources. Further, their support differs depending on whether the certificate
  is imported into IAM or into ACM. For more information, see the documentation
  for each service. For more information about importing certificates into ACM,
  see [Importing Certificates](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html)
  in the *Certificate Manager User Guide*.

  ACM does not provide [managed renewal](https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html) for
  certificates that you import.

  Note the following guidelines when importing third party certificates:

    * You must enter the private key that matches the certificate you
  are importing.

    * The private key must be unencrypted. You cannot import a private
  key that is protected by a password or a passphrase.

    * The private key must be no larger than 5 KB (5,120 bytes).

    * The certificate, private key, and certificate chain must be
  PEM-encoded.

    * The current time must be between the `Not Before` and `Not After`
  certificate fields.

    * The `Issuer` field must not be empty.

    * The OCSP authority URL, if present, must not exceed 1000
  characters.

    * To import a new certificate, omit the `CertificateArn` argument.
  Include this argument only when you want to replace a previously imported
  certificate.

    * When you import a certificate by using the CLI, you must specify
  the certificate, the certificate chain, and the private key by their file names
  preceded by `fileb://`. For example, you can specify a certificate saved in the
  `C:\temp` folder as `fileb://C:\temp\certificate_to_import.pem`. If you are
  making an HTTP or HTTPS Query request, include these arguments as BLOBs.

    * When you import a certificate by using an SDK, you must specify
  the certificate, the certificate chain, and the private key files in the manner
  required by the programming language you're using.

    * The cryptographic algorithm of an imported certificate must match
  the algorithm of the signing CA. For example, if the signing CA key type is RSA,
  then the certificate key type must also be RSA.

  This operation returns the [Amazon Resource Name (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
  of the imported certificate.
  """
  @spec import_certificate(map(), import_certificate_request(), list()) ::
          {:ok, import_certificate_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, import_certificate_errors()}
  def import_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ImportCertificate", input, options)
  end

  @doc """
  Retrieves a list of ACME accounts registered with the specified ACME endpoint.

  ACME accounts are created when clients use external account binding credentials
  to register.
  """
  @spec list_acme_accounts(map(), list_acme_accounts_request(), list()) ::
          {:ok, list_acme_accounts_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_acme_accounts_errors()}
  def list_acme_accounts(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListAcmeAccounts", input, options)
  end

  @doc """
  Retrieves a list of domain validations for the specified ACME endpoint.
  """
  @spec list_acme_domain_validations(map(), list_acme_domain_validations_request(), list()) ::
          {:ok, list_acme_domain_validations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_acme_domain_validations_errors()}
  def list_acme_domain_validations(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListAcmeDomainValidations", input, options)
  end

  @doc """
  Retrieves a list of ACME endpoints in your account.

  Use this operation to view all configured ACME endpoints and their current
  status.
  """
  @spec list_acme_endpoints(map(), list_acme_endpoints_request(), list()) ::
          {:ok, list_acme_endpoints_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_acme_endpoints_errors()}
  def list_acme_endpoints(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListAcmeEndpoints", input, options)
  end

  @doc """
  Retrieves a list of external account bindings for the specified ACME endpoint.
  """
  @spec list_acme_external_account_bindings(
          map(),
          list_acme_external_account_bindings_request(),
          list()
        ) ::
          {:ok, list_acme_external_account_bindings_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_acme_external_account_bindings_errors()}
  def list_acme_external_account_bindings(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListAcmeExternalAccountBindings", input, options)
  end

  @doc """
  Returns per-domain validation summaries for an ACM certificate.

  Each summary includes the domain name, the active validation configuration, and
  the requested validation configuration when a validation method migration is in
  progress. You can use the results to monitor the progress of an email-to-DNS
  validation migration and to retrieve the CNAME records required for DNS
  validation.
  """
  @spec list_certificate_domain_validations(
          map(),
          list_certificate_domain_validations_request(),
          list()
        ) ::
          {:ok, list_certificate_domain_validations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_certificate_domain_validations_errors()}
  def list_certificate_domain_validations(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListCertificateDomainValidations", input, options)
  end

  @doc """
  Retrieves a list of certificate ARNs and domain names.

  You can request that only certificates that match a specific status be listed.
  You can also filter by specific attributes of the certificate. Default filtering
  returns only `RSA_2048` certificates. For more information, see `Filters`.

  By default, this action does not return certificates with a
  `CertificateKeyPairOrigin` of `ACME`. To include ACME certificates, specify
  `ACME` in the `CertificateKeyPairOrigins` filter.

  By default, this action does not return certificates with a `RootHierarchyType`
  of `N2_AMAZON_MANAGED` or `N2_SFG2_AMAZON_MANAGED`. To list only Amazon N2
  certificates, specify one or both of these values in the `RootHierarchyTypes`
  filter.
  """
  @spec list_certificates(map(), list_certificates_request(), list()) ::
          {:ok, list_certificates_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_certificates_errors()}
  def list_certificates(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListCertificates", input, options)
  end

  @doc """
  Lists the open findings for one certificate.

  Returns one page of findings and the total number of findings.

  A finding says that a certificate series has a problem you can fix, and how
  severe it is. A series is the set of
  certificates that one AWS Certificate Manager (ACM) certificate holds across
  renewals and reimports. A certificate's
  findings are the open findings of every series in which it is a current
  certificate. A rule that passes or does not apply produces no
  finding, so a certificate with no problems returns an empty list.

  Findings are sorted by severity, highest first, and then by RuleId in
  alphabetical order. Ties are broken in a fixed
  order that is unique to each finding, so paging returns every finding at least
  once. A finding can change while you
  page, for example when its severity rises. Then it is returned again, with its
  new values, at the top of a later
  page. Its FindingId does not change, so you can replace the copy you already
  have.

  To read the next page, repeat the request with the NextToken from the previous
  response. Keep the same
  CertificateIdentifier and Severity. A NextToken from a request with a different
  CertificateIdentifier or Severity
  returns ValidationException.

  Every response also reports the certificate's HighestFindingSeverity. It is
  NOT_EVALUATED until the certificate's
  findings have been evaluated.

  The caller must be the organization's management account or its delegated
  administrator. If the caller's account is
  not in an organization, or the caller is neither of these accounts, the
  operation returns AccessDeniedException. The
  message names the unmet condition.

  The operation returns ResourceNotFoundException in two cases, each with its own
  message:
  - The inventory is not configured: no PutInventoryConfiguration call has run.
  - The inventory has no certificate with the identifier.

  Do not match on the message to tell the cases apart. GetInventoryConfiguration
  says whether the inventory is
  configured.

  Before the first PutInventoryConfiguration call, only the management account can
  call it; a delegated administrator
  receives AccessDeniedException.
  """
  @spec list_inventory_findings(map(), list_inventory_findings_input(), list()) ::
          {:ok, list_inventory_findings_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_inventory_findings_errors()}
  def list_inventory_findings(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListInventoryFindings", input, options)
  end

  @doc """
  Lists the resources that one certificate maps to: AWS Certificate Manager
  certificates, AWS Private Certificate
  Authority (AWS Private CA) certificates, and AWS Private CA certificate
  authorities.

  Returns one page of related
  resources and the total number of related resources.

  Related resources are sorted by ResourceArn, in ascending order. To read the
  next page, repeat the request with the
  NextToken from the previous response and the same CertificateIdentifier. A
  NextToken from a request for a different
  certificate returns ValidationException.

  The caller must be the organization's management account or its delegated
  administrator. If the caller's account is
  not in an organization, or the caller is neither of these accounts, the
  operation returns AccessDeniedException. The
  message names the unmet condition.

  The operation returns ResourceNotFoundException before the first
  PutInventoryConfiguration call. Until then, only
  the management account can call it; a delegated administrator receives
  AccessDeniedException. It also returns
  ResourceNotFoundException when the inventory has no certificate with the
  identifier.
  """
  @spec list_inventory_related_resources(map(), list_inventory_related_resources_input(), list()) ::
          {:ok, list_inventory_related_resources_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_inventory_related_resources_errors()}
  def list_inventory_related_resources(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListInventoryRelatedResources", input, options)
  end

  @doc """
  Lists the places where one certificate was observed in use, such as load
  balancers and Amazon CloudFront
  distributions.

  Returns one page of usages and the total number of usages.

  Usages are sorted by target, in ascending order. To read the next page, repeat
  the request with the NextToken from
  the previous response and the same CertificateIdentifier. A NextToken from a
  request for a different certificate
  returns ValidationException.

  The caller must be the organization's management account or its delegated
  administrator. If the caller's account is
  not in an organization, or the caller is neither of these accounts, the
  operation returns AccessDeniedException. The
  message names the unmet condition.

  The operation returns ResourceNotFoundException before the first
  PutInventoryConfiguration call. Until then, only
  the management account can call it; a delegated administrator receives
  AccessDeniedException. It also returns
  ResourceNotFoundException when the inventory has no certificate with the
  identifier.
  """
  @spec list_inventory_usages(map(), list_inventory_usages_input(), list()) ::
          {:ok, list_inventory_usages_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_inventory_usages_errors()}
  def list_inventory_usages(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListInventoryUsages", input, options)
  end

  @doc """
  Lists the tags that have been applied to the ACM certificate.

  Use the certificate's Amazon Resource Name (ARN) to specify the certificate. To
  add a tag to an ACM certificate, use the `AddTagsToCertificate` action. To
  delete a tag, use the `RemoveTagsFromCertificate` action.

  This action applies only to the `certificate` resource type. For all other ACM
  resource types, use `ListTagsForResource` instead.
  """
  @spec list_tags_for_certificate(map(), list_tags_for_certificate_request(), list()) ::
          {:ok, list_tags_for_certificate_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_for_certificate_errors()}
  def list_tags_for_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListTagsForCertificate", input, options)
  end

  @doc """
  Lists the tags associated with an ACM resource.

  Use this action for all ACM resource types except the `certificate` resource
  type. For certificate resources, use `ListTagsForCertificate` instead.

  To add one or more tags, use the `TagResource` action. To remove one or more
  tags, use the `UntagResource` action.
  """
  @spec list_tags_for_resource(map(), list_tags_for_resource_request(), list()) ::
          {:ok, list_tags_for_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_for_resource_errors()}
  def list_tags_for_resource(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListTagsForResource", input, options)
  end

  @doc """
  Adds or modifies account-level configurations in ACM.

  The supported configuration option is `DaysBeforeExpiry`. This option specifies
  the number of days prior to certificate expiration when ACM starts generating
  `EventBridge` events. ACM sends one event per day per certificate until the
  certificate expires. By default, accounts receive events starting 45 days before
  certificate expiration.
  """
  @spec put_account_configuration(map(), put_account_configuration_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_account_configuration_errors()}
  def put_account_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutAccountConfiguration", input, options)
  end

  @doc """
  Sets the organization's configuration for Certificate inventory for
  organizations, and returns it.

  The certificate
  inventory is the set of certificates observed in the organization's accounts.

  The first call with Status ENABLED creates the configuration. The Region of that
  call becomes the home Region, and
  later calls must be made there. Setup in the organization's accounts continues
  after the call returns. To follow it,
  read ProvisioningStatus with GetInventoryConfiguration.

  The caller must be the organization's management account or its delegated
  administrator in AWS Organizations.
  Otherwise, the operation returns AccessDeniedException. The first call starts
  the organization's AWS Certificate
  Manager (ACM) plan (Essentials or Pro), so only the management account can make
  it. A delegated administrator can
  make later calls as soon as it is registered.

  The call does not require that AWS Organizations trusted access is on, that all
  features are enabled in the
  organization, or that a delegated administrator is registered. Setup requires
  them. If a requirement is not met,
  GetInventoryConfiguration shows ProvisioningStatus FAILED, with a reason code
  and a message.

  The operation returns ConflictException for these calls:
  - A first call with Status DISABLED.
  - A call from a Region other than the home Region.
  - A call while a previous change is still being set up, unless it repeats the
  stored configuration.

  DataRetentionDays is not kept when you omit it. A call without it sets retention
  to 90 days, even if a different
  value is stored.

  LifecycleManagement turns Certificate actions for organizations on or off.
  Certificate actions are the operations
  that act on certificates and certificate authorities in the organization's
  member accounts. Omit LifecycleManagement
  to keep the stored value. The first call can turn certificate actions on, and no
  registered delegated administrator
  is needed. Status DISABLED also turns certificate actions off. Turning them on
  while Status is DISABLED returns
  ValidationException. To follow setup in the member accounts, read
  LifecycleManagement.ProvisioningStatus with
  GetInventoryConfiguration.

  ExpiryNotification sets certificate expiry notifications. Omit it to keep the
  stored setting, or set Enabled to
  false to turn notifications off. With Enabled true, Channel and TopicArn are
  required. The topic must be a standard
  (non-FIFO) Amazon SNS topic in the management account and the home Region. It
  must also be in the partition of the
  endpoint you call. Otherwise, the operation returns ValidationException. Each
  save with Enabled true verifies the
  topic again after the call returns. To follow it, read LastDeliveryStatus with
  GetInventoryConfiguration.

  A call that repeats the stored configuration returns it, even while a previous
  change is still being set up. To
  retry a failed setup, repeat the call with Status ENABLED after
  ProvisioningStatus is FAILED. With
  ExpiryNotification Enabled true, a repeated call also verifies the topic again.

  InventoryTier names the organization's ACM plan: Essentials or Pro. It is
  optional. Omit it to keep the current
  plan. While the organization has no plan, such as on the first call, a call with
  Status ENABLED must name one.
  Otherwise, it returns ValidationException. With Status ENABLED, the named plan
  is the plan to subscribe to. The
  first plan and a higher plan take effect immediately. A lower plan takes effect
  at the end of the billing period.

  With Status DISABLED, InventoryTier is ignored. Certificate actions turn off
  immediately. The plan ends at the end
  of the billing period, and collection stays on until then. Repeating the
  DISABLED call before then does not change
  the plan again. If the organization has no plan, a DISABLED call turns
  collection off immediately.

  Until the plan ends, a Status ENABLED call that omits InventoryTier leaves the
  end in place. To read the scheduled
  end, use InventoryTierConfiguration.ScheduledChange in
  GetInventoryConfiguration. A call that names the ending plan
  returns ConflictException. A call that names the other plan replaces the
  scheduled end with that plan. A scheduled
  downgrade cannot be taken back either. While one is scheduled, a call that names
  the plan in effect returns
  ConflictException.

  Only the management account can start, change, or end the plan. A delegated
  administrator call that would do so
  returns AccessDeniedException. A delegated administrator call succeeds when it
  omits InventoryTier or names the plan
  last requested. While the plan is scheduled to end, there is no requested plan,
  so a delegated administrator call
  that names any plan returns AccessDeniedException. The response does not include
  the plan. Read
  InventoryTierConfiguration with GetInventoryConfiguration, which can take a few
  seconds to show a change.
  """
  @spec put_inventory_configuration(map(), put_inventory_configuration_input(), list()) ::
          {:ok, put_inventory_configuration_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_inventory_configuration_errors()}
  def put_inventory_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutInventoryConfiguration", input, options)
  end

  @doc """
  Remove one or more tags from an ACM certificate.

  A tag consists of a key-value pair. If you do not specify the value portion of
  the tag when calling this function, the tag will be removed regardless of value.
  If you specify a value, the tag is removed only if it is associated with the
  specified value.

  This action applies only to the `certificate` resource type. For all other ACM
  resource types, use `UntagResource` instead.

  To add tags to a certificate, use the `AddTagsToCertificate` action. To view all
  of the tags that have been applied to a specific ACM certificate, use the
  `ListTagsForCertificate` action.
  """
  @spec remove_tags_from_certificate(map(), remove_tags_from_certificate_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, remove_tags_from_certificate_errors()}
  def remove_tags_from_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RemoveTagsFromCertificate", input, options)
  end

  @doc """
  Renews an [eligible ACM certificate](https://docs.aws.amazon.com/acm/latest/userguide/managed-renewal.html).

  In order to renew your Amazon Web Services Private CA certificates with ACM, you
  must first [grant the ACM service principal permission to do so](https://docs.aws.amazon.com/privateca/latest/userguide/assign-permissions.html#PcaPermissions).
  For more information, see [Testing Managed Renewal](https://docs.aws.amazon.com/acm/latest/userguide/managed-renewal.html)
  in the ACM User Guide.
  """
  @spec renew_certificate(map(), renew_certificate_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, renew_certificate_errors()}
  def renew_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RenewCertificate", input, options)
  end

  @doc """
  Renews an AWS Certificate Manager (ACM) certificate in a member account of the
  caller's organization.

  ACM applies
  the rules of its RenewCertificate operation, including which certificates it can
  renew. For details, see
  RenewCertificate in the AWS Certificate Manager API Reference.

  The caller must be the organization's management account or its delegated
  administrator. The operation acts in the
  member account and Region that the certificate ARN names. It returns
  AccessDeniedException in these cases, and,
  except where noted, the message names the unmet condition:
  - The caller's account is not in an organization, or the organization is not
  active in AWS Certificate Manager.
  - The caller is neither the management account nor the delegated administrator.
  - The certificate is in the caller's own account. Call the ACM operation in that
  account instead.
  - The organization has no certificate inventory configuration.
  - Certificate actions for organizations are turned off. Certificate actions are
  the operations that act on
  certificates and certificate authorities in member accounts. Turn them on with
  LifecycleManagement in
  PutInventoryConfiguration.
  - The certificate's Region is outside the RegionalScope of the configuration.
  - The certificate's account is not an active member of the organization, or is
  outside the AccountScope of the
  configuration.
  - The Regions enabled for the certificate's account are not recorded yet.
  - AWS Certificate Manager is not authorized to act in the certificate's account,
  because the account is not in the
  organization or access setup there has not finished.

  If member operations are not available in the Region you call, the operation
  returns AccessDeniedException with the
  message Unauthorized, before any of the checks above. An ARN that is malformed,
  does not name an ACM certificate, is
  in another partition, or names an unknown Region also returns
  AccessDeniedException with the message Unauthorized. A
  call outside the organization's home Region returns ResourceNotFoundException,
  and the message names the home
  Region. A certificate ARN whose Region is not enabled for its account, or where
  ACM is not available, returns
  ValidationException. A certificate ARN that is too long for the operation to act
  on, even within the length limit of
  CertificateArn, also returns ValidationException.

  Errors that ACM returns in the member account are returned as these errors:
  - ResourceNotFoundException: ACM did not find the certificate.
  - ConflictException: ACM reports a conflict, such as a certificate state that
  does not allow the change.
  - ValidationException: ACM rejects the request, or reports that a quota is
  reached.
  - ThrottlingException: ACM throttles the call.

  Any other error returns InternalServerException.
  """
  @spec renew_member_certificate(map(), renew_member_certificate_input(), list()) ::
          {:ok, renew_member_certificate_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, renew_member_certificate_errors()}
  def renew_member_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RenewMemberCertificate", input, options)
  end

  @doc """
  Requests an ACM certificate for use with other Amazon Web Services services.

  To request an ACM certificate, you must specify a fully qualified domain name
  (FQDN) in the `DomainName` parameter. You can also specify additional FQDNs in
  the `SubjectAlternativeNames` parameter.

  If you are requesting a private certificate, domain validation is not required.
  If you are requesting a public certificate, each domain name that you specify
  must be validated to verify that you own or control the domain. You can use [DNS validation](https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-validate-dns.html)
  or [email validation](https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-validate-email.html).
  We recommend that you use DNS validation.

  ACM behavior differs from the [RFC 6125](https://datatracker.ietf.org/doc/html/rfc6125#appendix-B.2) specification
  of the certificate validation process. ACM first checks for a Subject
  Alternative Name, and, if it finds one, ignores the common name (CN).

  After successful completion of the `RequestCertificate` action, there is a delay
  of several seconds before you can retrieve information about the new
  certificate.
  """
  @spec request_certificate(map(), request_certificate_request(), list()) ::
          {:ok, request_certificate_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, request_certificate_errors()}
  def request_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RequestCertificate", input, options)
  end

  @doc """
  Resends the email that requests domain ownership validation.

  The domain owner or an authorized representative must approve the ACM
  certificate before it can be issued. The certificate can be approved by clicking
  a link in the mail to navigate to the Amazon certificate approval website and
  then clicking **I Approve**. However, the validation email can be blocked by
  spam filters. Therefore, if you do not receive the original mail, you can
  request that the mail be resent within 72 hours of requesting the ACM
  certificate. If more than 72 hours have elapsed since your original request or
  since your last attempt to resend validation mail, you must request a new
  certificate. For more information about setting up your contact email addresses,
  see [Configure Email for your Domain](https://docs.aws.amazon.com/acm/latest/userguide/setup-email.html).
  """
  @spec resend_validation_email(map(), resend_validation_email_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, resend_validation_email_errors()}
  def resend_validation_email(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ResendValidationEmail", input, options)
  end

  @doc """
  Restores a deleted private certificate authority (CA) in a member account of the
  caller's organization.

  AWS Private
  Certificate Authority (AWS Private CA) applies the rules of its
  RestoreCertificateAuthority operation, including
  which CAs can be restored and until when. For details, see
  RestoreCertificateAuthority in the AWS Private CA API
  Reference.

  The caller must be the organization's management account or its delegated
  administrator, Certificate actions for
  organizations must be on, and the call must be made in the organization's home
  Region. For every check and error,
  see UpdateMemberCertificateAuthority.
  """
  @spec restore_member_certificate_authority(
          map(),
          restore_member_certificate_authority_input(),
          list()
        ) ::
          {:ok, restore_member_certificate_authority_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, restore_member_certificate_authority_errors()}
  def restore_member_certificate_authority(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RestoreMemberCertificateAuthority", input, options)
  end

  @doc """
  Revokes an ACME account, preventing it from requesting or revoking certificates.

  This operation is irreversible.
  """
  @spec revoke_acme_account(map(), revoke_acme_account_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, revoke_acme_account_errors()}
  def revoke_acme_account(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RevokeAcmeAccount", input, options)
  end

  @doc """
  Revokes an external account binding, preventing new ACME accounts from being
  registered using this binding.

  Existing ACME accounts that were previously registered using the binding are not
  affected and must be revoked separately.
  """
  @spec revoke_acme_external_account_binding(
          map(),
          revoke_acme_external_account_binding_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, revoke_acme_external_account_binding_errors()}
  def revoke_acme_external_account_binding(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RevokeAcmeExternalAccountBinding", input, options)
  end

  @doc """
  Revokes a public ACM certificate.

  You can only revoke certificates that have been previously exported.

  Once a certificate is revoked, you cannot reuse the certificate. Revoking a
  certificate is permanent.
  """
  @spec revoke_certificate(map(), revoke_certificate_request(), list()) ::
          {:ok, revoke_certificate_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, revoke_certificate_errors()}
  def revoke_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RevokeCertificate", input, options)
  end

  @doc """
  Revokes an AWS Certificate Manager (ACM) certificate in a member account of the
  caller's organization, and returns
  the ARN of the revoked certificate.

  ACM applies the rules of its RevokeCertificate operation, including which
  certificates it can revoke. For details, see RevokeCertificate in the AWS
  Certificate Manager API Reference.

  The caller must be the organization's management account or its delegated
  administrator, Certificate actions for
  organizations must be on, and the call must be made in the organization's home
  Region. For every check and error,
  see RenewMemberCertificate.
  """
  @spec revoke_member_certificate(map(), revoke_member_certificate_input(), list()) ::
          {:ok, revoke_member_certificate_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, revoke_member_certificate_errors()}
  def revoke_member_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RevokeMemberCertificate", input, options)
  end

  @doc """
  Revokes a certificate that a private certificate authority (CA) in a member
  account of the caller's organization
  issued.

  AWS Private Certificate Authority (AWS Private CA) applies the rules of its
  RevokeCertificate operation,
  including which certificates it can revoke. For details, see RevokeCertificate
  in the AWS Private CA API Reference.

  The caller must be the organization's management account or its delegated
  administrator, Certificate actions for
  organizations must be on, and the call must be made in the organization's home
  Region. For every check and error,
  see UpdateMemberCertificateAuthority.
  """
  @spec revoke_member_issued_certificate(map(), revoke_member_issued_certificate_input(), list()) ::
          {:ok, revoke_member_issued_certificate_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, revoke_member_issued_certificate_errors()}
  def revoke_member_issued_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RevokeMemberIssuedCertificate", input, options)
  end

  @doc """
  Retrieves a list of certificates matching search criteria.

  You can filter certificates by X.509 attributes and ACM specific properties like
  certificate status, type and renewal eligibility. This operation provides more
  flexible filtering than `ListCertificates` by supporting complex filter
  statements.
  """
  @spec search_certificates(map(), search_certificates_request(), list()) ::
          {:ok, search_certificates_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, search_certificates_errors()}
  def search_certificates(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "SearchCertificates", input, options)
  end

  @doc """
  Searches Certificate inventory for organizations and returns one page of
  certificates, with the number that match.

  The certificate inventory is the set of certificates observed in the
  organization's accounts.

  Filter combines typed predicates with And, Or, and Not. Omit it to search every
  certificate. These limits apply:
  - An And or Or list holds 1 to 15 statements.
  - Statements nest at most 3 levels deep. Filter itself is level 1, and each
  statement inside an And, Or, or Not is
  one level deeper. For example, an And of Not statements that each hold a
  predicate is 3 levels deep.
  - A filter holds at most 20 predicates in total.

  Results are sorted by NotAfter, latest first, unless SortBy and SortOrder say
  otherwise. To read the next page,
  repeat the request with the NextToken from the previous response. Keep the same
  Filter, SortBy, and SortOrder. A
  NextToken from a search with a different Filter, SortBy, or SortOrder returns
  ValidationException.

  The caller must be the organization's management account or its delegated
  administrator. If the caller's account is
  not in an organization, or the caller is neither of these accounts, the
  operation returns AccessDeniedException. The
  message names the unmet condition. Before the first PutInventoryConfiguration
  call, the operation returns
  ResourceNotFoundException. Until then, only the management account can call it;
  a delegated administrator receives
  AccessDeniedException.
  """
  @spec search_inventory(map(), search_inventory_input(), list()) ::
          {:ok, search_inventory_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, search_inventory_errors()}
  def search_inventory(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "SearchInventory", input, options)
  end

  @doc """
  Adds one or more tags to an ACM resource.

  Tags are labels that you can use to identify and organize your Amazon Web
  Services resources. Each tag consists of a `key` and an optional `value`.

  Use this action for all ACM resource types except the `certificate` resource
  type. For certificate resources, use `AddTagsToCertificate` instead.

  To remove one or more tags, use the `UntagResource` action. To view all of the
  tags that have been applied to a resource, use the `ListTagsForResource` action.
  """
  @spec tag_resource(map(), tag_resource_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, tag_resource_errors()}
  def tag_resource(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "TagResource", input, options)
  end

  @doc """
  Removes one or more tags from an ACM resource.

  Use this action for all ACM resource types except the `certificate` resource
  type. For certificate resources, use `RemoveTagsFromCertificate` instead.

  To add one or more tags, use the `TagResource` action. To view all of the tags
  that have been applied to a resource, use the `ListTagsForResource` action.
  """
  @spec untag_resource(map(), untag_resource_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, untag_resource_errors()}
  def untag_resource(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UntagResource", input, options)
  end

  @doc """
  Updates the prevalidation configuration of an existing domain validation.
  """
  @spec update_acme_domain_validation(map(), update_acme_domain_validation_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_acme_domain_validation_errors()}
  def update_acme_domain_validation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateAcmeDomainValidation", input, options)
  end

  @doc """
  Updates the configuration of an existing ACME endpoint.

  You can change the authorization behavior, contact requirement, or certificate
  authority settings.
  """
  @spec update_acme_endpoint(map(), update_acme_endpoint_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_acme_endpoint_errors()}
  def update_acme_endpoint(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateAcmeEndpoint", input, options)
  end

  @doc """
  Updates certificate options.

  You can use this operation to change the domain validation method or specify
  whether to export your certificate. For more information, see [Migrate from email to DNS
  validation](https://docs.aws.amazon.com/acm/latest/userguide/email-to-dns-migration.html)
  and [Certificate Manager Exportable Managed Certificates](https://docs.aws.amazon.com/acm/latest/userguide/acm-exportable-certificates.html).
  """
  @spec update_certificate_options(map(), update_certificate_options_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_certificate_options_errors()}
  def update_certificate_options(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateCertificateOptions", input, options)
  end

  @doc """
  Updates the status or the revocation configuration of a private certificate
  authority (CA) in a member account of
  the caller's organization.

  AWS Private Certificate Authority (AWS Private CA) applies the rules of its
  UpdateCertificateAuthority operation, including which status changes and
  revocation settings it accepts. For
  details, see UpdateCertificateAuthority in the AWS Private CA API Reference.

  A parameter you omit is not sent to AWS Private CA, so that setting is
  unchanged. AWS Private CA writes CRLs to the
  Amazon S3 bucket named by S3BucketName in its own CrlConfiguration, which you
  set with AWS Private CA in the member
  account.

  The caller must be the organization's management account or its delegated
  administrator. The operation acts in the
  member account and Region that the certificate authority ARN names. It returns
  AccessDeniedException in these cases,
  and, except where noted, the message names the unmet condition:
  - The caller's account is not in an organization, or the organization is not
  active in AWS Certificate Manager.
  - The caller is neither the management account nor the delegated administrator.
  - The certificate authority is in the caller's own account. Call the AWS Private
  CA operation in that account
  instead.
  - The organization has no certificate inventory configuration.
  - Certificate actions for organizations are turned off. Certificate actions are
  the operations that act on
  certificates and certificate authorities in member accounts. Turn them on with
  LifecycleManagement in
  PutInventoryConfiguration.
  - The certificate authority's Region is outside the RegionalScope of the
  configuration.
  - The certificate authority's account is not an active member of the
  organization, or is outside the AccountScope of
  the configuration.
  - The Regions enabled for the certificate authority's account are not recorded
  yet.
  - AWS Certificate Manager is not authorized to act in the certificate
  authority's account, because the account is
  not in the organization or access setup there has not finished.

  If member operations are not available in the Region you call, the operation
  returns AccessDeniedException with the
  message Unauthorized, before any of the checks above. An ARN that is malformed,
  does not name an AWS Private CA
  certificate authority, is in another partition, or names an unknown Region also
  returns AccessDeniedException with
  the message Unauthorized. A call outside the organization's home Region returns
  ResourceNotFoundException, and the
  message names the home Region. A certificate authority ARN whose Region is not
  enabled for its account, or where AWS
  Private CA is not available, returns ValidationException. A certificate
  authority ARN that is too long for the
  operation to act on, even within the length limit of CertificateAuthorityArn,
  also returns ValidationException.

  Errors that AWS Private CA returns in the member account are returned as these
  errors:
  - ResourceNotFoundException: AWS Private CA did not find the certificate
  authority.
  - ConflictException: AWS Private CA reports a conflict, such as a certificate
  authority state that does not allow
  the change.
  - ValidationException: AWS Private CA rejects the request, or reports that a
  quota is reached.
  - ThrottlingException: AWS Private CA throttles the call.

  Any other error returns InternalServerException.
  """
  @spec update_member_certificate_authority(
          map(),
          update_member_certificate_authority_input(),
          list()
        ) ::
          {:ok, update_member_certificate_authority_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_member_certificate_authority_errors()}
  def update_member_certificate_authority(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateMemberCertificateAuthority", input, options)
  end

  @doc """
  Updates the options of an AWS Certificate Manager (ACM) certificate in a member
  account of the caller's
  organization.

  ACM applies the rules of its UpdateCertificateOptions operation, including which
  options can change
  after a certificate is created. For details, see UpdateCertificateOptions in the
  AWS Certificate Manager API
  Reference.

  An option you omit is not sent to ACM, so it is unchanged. A request that sets
  neither Export nor ValidationMethod
  returns ValidationException.

  The caller must be the organization's management account or its delegated
  administrator, Certificate actions for
  organizations must be on, and the call must be made in the organization's home
  Region. For every check and error,
  see RenewMemberCertificate.
  """
  @spec update_member_certificate_options(
          map(),
          update_member_certificate_options_input(),
          list()
        ) ::
          {:ok, update_member_certificate_options_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_member_certificate_options_errors()}
  def update_member_certificate_options(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateMemberCertificateOptions", input, options)
  end
end
