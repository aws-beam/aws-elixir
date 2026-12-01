# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.ACMPCA do
  @moduledoc """
  This is the *Amazon Web Services Private Certificate Authority API Reference*.

  It provides descriptions, syntax, and usage examples for each of the actions and
  data types involved in creating and managing a private certificate authority
  (CA) for your organization.

  The documentation for each action shows the API request parameters and the JSON
  response. Alternatively, you can use one of the Amazon Web Services SDKs to
  access an API that is tailored to the programming language or platform that you
  prefer. For more information, see [Amazon Web Services SDKs](https://aws.amazon.com/tools/#SDKs).

  Each Amazon Web Services Private CA API operation has a quota that determines
  the number of times the operation can be called per second. Amazon Web Services
  Private CA throttles API requests at different rates depending on the operation.
  Throttling means that Amazon Web Services Private CA rejects an otherwise valid
  request because the request exceeds the operation's quota for the number of
  requests per second. When a request is throttled, Amazon Web Services Private CA
  returns a
  [ThrottlingException](https://docs.aws.amazon.com/privateca/latest/APIReference/CommonErrors.html) error. Amazon Web Services Private CA does not guarantee a minimum request rate
  for APIs.

  To see an up-to-date list of your Amazon Web Services Private CA quotas, or to
  request a quota increase, log into your Amazon Web Services account and visit
  the [Service Quotas](https://console.aws.amazon.com/servicequotas/) console.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:
      
      a_s_n1_subject() :: %{
        "CommonName" => String.t() | atom(),
        "Country" => String.t() | atom(),
        "CustomAttributes" => list(custom_attribute()),
        "DistinguishedNameQualifier" => String.t() | atom(),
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
  @type a_s_n1_subject() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      access_description() :: %{
        "AccessLocation" => general_name(),
        "AccessMethod" => access_method()
      }
      
  """
  @type access_description() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      access_method() :: %{
        "AccessMethodType" => list(any()),
        "CustomObjectIdentifier" => String.t() | atom()
      }
      
  """
  @type access_method() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      api_passthrough() :: %{
        "Extensions" => extensions(),
        "Subject" => a_s_n1_subject()
      }
      
  """
  @type api_passthrough() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      association() :: %{
        "AssociatedResourceArn" => String.t() | atom(),
        "CertificateAuthorityArn" => String.t() | atom(),
        "CreatedAt" => non_neg_integer()
      }
      
  """
  @type association() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_create_certificate_authority_replica_request() :: %{
        required("CertificateAuthorityArn") => String.t() | atom(),
        required("Replicas") => list(batch_create_certificate_authority_replica_request_entry())
      }
      
  """
  @type batch_create_certificate_authority_replica_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_create_certificate_authority_replica_request_entry() :: %{
        "IdempotencyToken" => String.t() | atom(),
        "ReplicaRegion" => String.t() | atom(),
        "Tags" => list(tag())
      }
      
  """
  @type batch_create_certificate_authority_replica_request_entry() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      batch_create_certificate_authority_replica_response() :: %{
        "Failed" => list(failed_replica()),
        "Successful" => list(replica())
      }
      
  """
  @type batch_create_certificate_authority_replica_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      certificate_authority() :: %{
        "Arn" => String.t() | atom(),
        "CertificateAuthorityConfiguration" => certificate_authority_configuration(),
        "CreatedAt" => non_neg_integer(),
        "FailureReason" => list(any()),
        "KeyStorageSecurityStandard" => list(any()),
        "LastStateChangeAt" => non_neg_integer(),
        "MultiRegionConfiguration" => multi_region_configuration(),
        "NotAfter" => non_neg_integer(),
        "NotBefore" => non_neg_integer(),
        "OwnerAccount" => String.t() | atom(),
        "RestorableUntil" => non_neg_integer(),
        "RevocationConfiguration" => revocation_configuration(),
        "Serial" => String.t() | atom(),
        "ServiceAffiliation" => service_affiliation(),
        "Status" => list(any()),
        "Type" => list(any()),
        "UsageMode" => list(any())
      }
      
  """
  @type certificate_authority() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      certificate_authority_configuration() :: %{
        "CsrExtensions" => csr_extensions(),
        "KeyAlgorithm" => list(any()),
        "SigningAlgorithm" => list(any()),
        "Subject" => a_s_n1_subject()
      }
      
  """
  @type certificate_authority_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      certificate_mismatch_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type certificate_mismatch_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      concurrent_modification_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type concurrent_modification_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      conflict_exception() :: %{
        "message" => String.t() | atom(),
        "resourceId" => String.t() | atom()
      }
      
  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_certificate_authority_association_request() :: %{
        required("AssociatedResourceArn") => String.t() | atom(),
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type create_certificate_authority_association_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_certificate_authority_audit_report_request() :: %{
        required("AuditReportResponseFormat") => list(any()),
        required("CertificateAuthorityArn") => String.t() | atom(),
        required("S3BucketName") => String.t() | atom()
      }
      
  """
  @type create_certificate_authority_audit_report_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_certificate_authority_audit_report_response() :: %{
        "AuditReportId" => String.t() | atom(),
        "S3Key" => String.t() | atom()
      }
      
  """
  @type create_certificate_authority_audit_report_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_certificate_authority_replica_request() :: %{
        optional("IdempotencyToken") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("CertificateAuthorityArn") => String.t() | atom(),
        required("ReplicaRegion") => String.t() | atom()
      }
      
  """
  @type create_certificate_authority_replica_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_certificate_authority_replica_response() :: %{
        "Replica" => replica()
      }
      
  """
  @type create_certificate_authority_replica_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_certificate_authority_request() :: %{
        optional("IdempotencyToken") => String.t() | atom(),
        optional("KeyStorageSecurityStandard") => list(any()),
        optional("RevocationConfiguration") => revocation_configuration(),
        optional("ServiceAffiliation") => service_affiliation(),
        optional("Tags") => list(tag()),
        optional("UsageMode") => list(any()),
        required("CertificateAuthorityConfiguration") => certificate_authority_configuration(),
        required("CertificateAuthorityType") => list(any())
      }
      
  """
  @type create_certificate_authority_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_certificate_authority_response() :: %{
        "CertificateAuthorityArn" => String.t() | atom()
      }
      
  """
  @type create_certificate_authority_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_permission_request() :: %{
        optional("SourceAccount") => String.t() | atom(),
        required("Actions") => list(list(any())()),
        required("CertificateAuthorityArn") => String.t() | atom(),
        required("Principal") => String.t() | atom()
      }
      
  """
  @type create_permission_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      crl_configuration() :: %{
        "CrlDistributionPointExtensionConfiguration" => crl_distribution_point_extension_configuration(),
        "CrlType" => list(any()),
        "CustomCname" => String.t() | atom(),
        "CustomPath" => String.t() | atom(),
        "Enabled" => boolean(),
        "ExpirationInDays" => integer(),
        "S3BucketName" => String.t() | atom(),
        "S3ObjectAcl" => list(any())
      }
      
  """
  @type crl_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      crl_distribution_point_extension_configuration() :: %{
        "OmitExtension" => boolean()
      }
      
  """
  @type crl_distribution_point_extension_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      csr_extensions() :: %{
        "KeyUsage" => key_usage(),
        "SubjectInformationAccess" => list(access_description())
      }
      
  """
  @type csr_extensions() :: %{(String.t() | atom()) => any()}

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
      
      custom_extension() :: %{
        "Critical" => boolean(),
        "ObjectIdentifier" => String.t() | atom(),
        "Value" => String.t() | atom()
      }
      
  """
  @type custom_extension() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_certificate_authority_association_request() :: %{
        required("AssociatedResourceArn") => String.t() | atom(),
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type delete_certificate_authority_association_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_certificate_authority_request() :: %{
        optional("PermanentDeletionTimeInDays") => integer(),
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type delete_certificate_authority_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_permission_request() :: %{
        optional("SourceAccount") => String.t() | atom(),
        required("CertificateAuthorityArn") => String.t() | atom(),
        required("Principal") => String.t() | atom()
      }
      
  """
  @type delete_permission_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_policy_request() :: %{
        required("ResourceArn") => String.t() | atom()
      }
      
  """
  @type delete_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_certificate_authority_audit_report_request() :: %{
        required("AuditReportId") => String.t() | atom(),
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type describe_certificate_authority_audit_report_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_certificate_authority_audit_report_response() :: %{
        "AuditReportStatus" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "S3BucketName" => String.t() | atom(),
        "S3Key" => String.t() | atom()
      }
      
  """
  @type describe_certificate_authority_audit_report_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      describe_certificate_authority_request() :: %{
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type describe_certificate_authority_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_certificate_authority_response() :: %{
        "CertificateAuthority" => certificate_authority()
      }
      
  """
  @type describe_certificate_authority_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      edi_party_name() :: %{
        "NameAssigner" => String.t() | atom(),
        "PartyName" => String.t() | atom()
      }
      
  """
  @type edi_party_name() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      extended_key_usage() :: %{
        "ExtendedKeyUsageObjectIdentifier" => String.t() | atom(),
        "ExtendedKeyUsageType" => list(any())
      }
      
  """
  @type extended_key_usage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      extensions() :: %{
        "CertificatePolicies" => list(policy_information()),
        "CustomExtensions" => list(custom_extension()),
        "ExtendedKeyUsage" => list(extended_key_usage()),
        "KeyUsage" => key_usage(),
        "SubjectAlternativeNames" => list(general_name())
      }
      
  """
  @type extensions() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      failed_replica() :: %{
        "FailureReason" => list(any()),
        "Message" => String.t() | atom(),
        "Region" => String.t() | atom()
      }
      
  """
  @type failed_replica() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      general_name() :: %{
        "DirectoryName" => a_s_n1_subject(),
        "DnsName" => String.t() | atom(),
        "EdiPartyName" => edi_party_name(),
        "IpAddress" => String.t() | atom(),
        "OtherName" => other_name(),
        "RegisteredId" => String.t() | atom(),
        "Rfc822Name" => String.t() | atom(),
        "UniformResourceIdentifier" => String.t() | atom()
      }
      
  """
  @type general_name() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_certificate_authority_certificate_request() :: %{
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type get_certificate_authority_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_certificate_authority_certificate_response() :: %{
        "Certificate" => String.t() | atom(),
        "CertificateChain" => String.t() | atom()
      }
      
  """
  @type get_certificate_authority_certificate_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_certificate_authority_csr_request() :: %{
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type get_certificate_authority_csr_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_certificate_authority_csr_response() :: %{
        "Csr" => String.t() | atom()
      }
      
  """
  @type get_certificate_authority_csr_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_certificate_request() :: %{
        required("CertificateArn") => String.t() | atom(),
        required("CertificateAuthorityArn") => String.t() | atom()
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
      
      get_policy_request() :: %{
        required("ResourceArn") => String.t() | atom()
      }
      
  """
  @type get_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_policy_response() :: %{
        "Policy" => String.t() | atom()
      }
      
  """
  @type get_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      import_certificate_authority_certificate_request() :: %{
        optional("CertificateChain") => binary(),
        required("Certificate") => binary(),
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type import_certificate_authority_certificate_request() :: %{(String.t() | atom()) => any()}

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
      
      invalid_next_token_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_next_token_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_policy_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_policy_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_request_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_request_exception() :: %{(String.t() | atom()) => any()}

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
      
      issue_certificate_request() :: %{
        optional("ApiPassthrough") => api_passthrough(),
        optional("IdempotencyToken") => String.t() | atom(),
        optional("ReturnValues") => list(any()),
        optional("TemplateArn") => String.t() | atom(),
        optional("ValidityNotBefore") => validity(),
        required("CertificateAuthorityArn") => String.t() | atom(),
        required("Csr") => binary(),
        required("SigningAlgorithm") => list(any()),
        required("Validity") => validity()
      }
      
  """
  @type issue_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      issue_certificate_response() :: %{
        "Certificate" => String.t() | atom(),
        "CertificateArn" => String.t() | atom(),
        "CertificateChain" => String.t() | atom()
      }
      
  """
  @type issue_certificate_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      key_usage() :: %{
        "CRLSign" => boolean(),
        "DataEncipherment" => boolean(),
        "DecipherOnly" => boolean(),
        "DigitalSignature" => boolean(),
        "EncipherOnly" => boolean(),
        "KeyAgreement" => boolean(),
        "KeyCertSign" => boolean(),
        "KeyEncipherment" => boolean(),
        "NonRepudiation" => boolean()
      }
      
  """
  @type key_usage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      limit_exceeded_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type limit_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_certificate_authorities_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("ResourceOwner") => list(any())
      }
      
  """
  @type list_certificate_authorities_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_certificate_authorities_response() :: %{
        "CertificateAuthorities" => list(certificate_authority()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_certificate_authorities_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_certificate_authority_associations_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type list_certificate_authority_associations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_certificate_authority_associations_response() :: %{
        "Associations" => list(association()),
        "NextToken" => String.t() | atom(),
        "ServiceAffiliation" => service_affiliation()
      }
      
  """
  @type list_certificate_authority_associations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_certificate_authority_replicas_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type list_certificate_authority_replicas_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_certificate_authority_replicas_response() :: %{
        "NextToken" => String.t() | atom(),
        "Replicas" => list(replica())
      }
      
  """
  @type list_certificate_authority_replicas_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_permissions_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type list_permissions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_permissions_response() :: %{
        "NextToken" => String.t() | atom(),
        "Permissions" => list(permission())
      }
      
  """
  @type list_permissions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_tags_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type list_tags_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_tags_response() :: %{
        "NextToken" => String.t() | atom(),
        "Tags" => list(tag())
      }
      
  """
  @type list_tags_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      lockout_prevented_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type lockout_prevented_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      malformed_c_s_r_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type malformed_c_s_r_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      malformed_certificate_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type malformed_certificate_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      multi_region_configuration() :: %{
        "MultiRegionType" => list(any())
      }
      
  """
  @type multi_region_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      ocsp_configuration() :: %{
        "Enabled" => boolean(),
        "OcspCustomCname" => String.t() | atom()
      }
      
  """
  @type ocsp_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      other_name() :: %{
        "TypeId" => String.t() | atom(),
        "Value" => String.t() | atom()
      }
      
  """
  @type other_name() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      permission() :: %{
        "Actions" => list(list(any())()),
        "CertificateAuthorityArn" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "Policy" => String.t() | atom(),
        "Principal" => String.t() | atom(),
        "SourceAccount" => String.t() | atom()
      }
      
  """
  @type permission() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      permission_already_exists_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type permission_already_exists_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy_information() :: %{
        "CertPolicyId" => String.t() | atom(),
        "PolicyQualifiers" => list(policy_qualifier_info())
      }
      
  """
  @type policy_information() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      policy_qualifier_info() :: %{
        "PolicyQualifierId" => list(any()),
        "Qualifier" => qualifier()
      }
      
  """
  @type policy_qualifier_info() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_policy_request() :: %{
        required("Policy") => String.t() | atom(),
        required("ResourceArn") => String.t() | atom()
      }
      
  """
  @type put_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      qualifier() :: %{
        "CpsUri" => String.t() | atom()
      }
      
  """
  @type qualifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      replica() :: %{
        "Arn" => String.t() | atom(),
        "FailureReason" => list(any()),
        "Region" => String.t() | atom(),
        "Status" => list(any())
      }
      
  """
  @type replica() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      request_already_processed_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type request_already_processed_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      request_failed_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type request_failed_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      request_in_progress_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type request_in_progress_exception() :: %{(String.t() | atom()) => any()}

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
      
      restore_certificate_authority_request() :: %{
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type restore_certificate_authority_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      revocation_configuration() :: %{
        "CrlConfiguration" => crl_configuration(),
        "OcspConfiguration" => ocsp_configuration()
      }
      
  """
  @type revocation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      revoke_certificate_request() :: %{
        required("CertificateAuthorityArn") => String.t() | atom(),
        required("CertificateSerial") => String.t() | atom(),
        required("RevocationReason") => list(any())
      }
      
  """
  @type revoke_certificate_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      service_affiliation() :: %{
        "ServiceAffiliationCode" => String.t() | atom()
      }
      
  """
  @type service_affiliation() :: %{(String.t() | atom()) => any()}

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
      
      tag_certificate_authority_request() :: %{
        required("CertificateAuthorityArn") => String.t() | atom(),
        required("Tags") => list(tag())
      }
      
  """
  @type tag_certificate_authority_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      too_many_tags_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type too_many_tags_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      untag_certificate_authority_request() :: %{
        required("CertificateAuthorityArn") => String.t() | atom(),
        required("Tags") => list(tag())
      }
      
  """
  @type untag_certificate_authority_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_certificate_authority_request() :: %{
        optional("RevocationConfiguration") => revocation_configuration(),
        optional("Status") => list(any()),
        required("CertificateAuthorityArn") => String.t() | atom()
      }
      
  """
  @type update_certificate_authority_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validity() :: %{
        "Type" => list(any()),
        "Value" => float()
      }
      
  """
  @type validity() :: %{(String.t() | atom()) => any()}

  @type batch_create_certificate_authority_replica_errors() ::
          resource_not_found_exception()
          | invalid_state_exception()
          | invalid_arn_exception()
          | invalid_args_exception()

  @type create_certificate_authority_errors() ::
          limit_exceeded_exception()
          | invalid_tag_exception()
          | invalid_policy_exception()
          | invalid_args_exception()

  @type create_certificate_authority_association_errors() ::
          resource_not_found_exception()
          | invalid_state_exception()
          | invalid_arn_exception()
          | invalid_args_exception()
          | conflict_exception()

  @type create_certificate_authority_audit_report_errors() ::
          resource_not_found_exception()
          | request_in_progress_exception()
          | request_failed_exception()
          | invalid_state_exception()
          | invalid_request_exception()
          | invalid_arn_exception()
          | invalid_args_exception()

  @type create_certificate_authority_replica_errors() ::
          resource_not_found_exception()
          | request_in_progress_exception()
          | limit_exceeded_exception()
          | invalid_tag_exception()
          | invalid_state_exception()
          | invalid_arn_exception()
          | invalid_args_exception()
          | conflict_exception()

  @type create_permission_errors() ::
          resource_not_found_exception()
          | request_failed_exception()
          | permission_already_exists_exception()
          | limit_exceeded_exception()
          | invalid_state_exception()
          | invalid_request_exception()
          | invalid_arn_exception()

  @type delete_certificate_authority_errors() ::
          resource_not_found_exception()
          | resource_in_use_exception()
          | invalid_state_exception()
          | invalid_arn_exception()
          | concurrent_modification_exception()

  @type delete_certificate_authority_association_errors() ::
          resource_not_found_exception() | invalid_state_exception() | invalid_arn_exception()

  @type delete_permission_errors() ::
          resource_not_found_exception()
          | request_failed_exception()
          | invalid_state_exception()
          | invalid_arn_exception()

  @type delete_policy_errors() ::
          resource_not_found_exception()
          | request_failed_exception()
          | lockout_prevented_exception()
          | invalid_state_exception()
          | invalid_request_exception()
          | invalid_arn_exception()
          | concurrent_modification_exception()

  @type describe_certificate_authority_errors() ::
          resource_not_found_exception() | invalid_arn_exception()

  @type describe_certificate_authority_audit_report_errors() ::
          resource_not_found_exception() | invalid_arn_exception() | invalid_args_exception()

  @type get_certificate_errors() ::
          resource_not_found_exception()
          | request_in_progress_exception()
          | request_failed_exception()
          | invalid_state_exception()
          | invalid_arn_exception()

  @type get_certificate_authority_certificate_errors() ::
          resource_not_found_exception() | invalid_state_exception() | invalid_arn_exception()

  @type get_certificate_authority_csr_errors() ::
          resource_not_found_exception()
          | request_in_progress_exception()
          | request_failed_exception()
          | invalid_state_exception()
          | invalid_arn_exception()

  @type get_policy_errors() ::
          resource_not_found_exception()
          | request_failed_exception()
          | invalid_state_exception()
          | invalid_arn_exception()

  @type import_certificate_authority_certificate_errors() ::
          resource_not_found_exception()
          | request_in_progress_exception()
          | request_failed_exception()
          | malformed_certificate_exception()
          | invalid_state_exception()
          | invalid_request_exception()
          | invalid_arn_exception()
          | concurrent_modification_exception()
          | certificate_mismatch_exception()

  @type issue_certificate_errors() ::
          resource_not_found_exception()
          | request_in_progress_exception()
          | request_failed_exception()
          | malformed_c_s_r_exception()
          | limit_exceeded_exception()
          | invalid_state_exception()
          | invalid_arn_exception()
          | invalid_args_exception()
          | conflict_exception()

  @type list_certificate_authorities_errors() :: invalid_next_token_exception()

  @type list_certificate_authority_associations_errors() ::
          resource_not_found_exception()
          | invalid_next_token_exception()
          | invalid_arn_exception()

  @type list_certificate_authority_replicas_errors() ::
          resource_not_found_exception()
          | invalid_next_token_exception()
          | invalid_arn_exception()
          | invalid_args_exception()

  @type list_permissions_errors() ::
          resource_not_found_exception()
          | request_failed_exception()
          | invalid_state_exception()
          | invalid_next_token_exception()
          | invalid_arn_exception()

  @type list_tags_errors() ::
          resource_not_found_exception()
          | request_failed_exception()
          | invalid_state_exception()
          | invalid_arn_exception()

  @type put_policy_errors() ::
          resource_not_found_exception()
          | request_failed_exception()
          | lockout_prevented_exception()
          | invalid_state_exception()
          | invalid_request_exception()
          | invalid_policy_exception()
          | invalid_arn_exception()
          | concurrent_modification_exception()

  @type restore_certificate_authority_errors() ::
          resource_not_found_exception() | invalid_state_exception() | invalid_arn_exception()

  @type revoke_certificate_errors() ::
          resource_not_found_exception()
          | request_in_progress_exception()
          | request_failed_exception()
          | request_already_processed_exception()
          | limit_exceeded_exception()
          | invalid_state_exception()
          | invalid_request_exception()
          | invalid_arn_exception()
          | concurrent_modification_exception()

  @type tag_certificate_authority_errors() ::
          too_many_tags_exception()
          | resource_not_found_exception()
          | invalid_tag_exception()
          | invalid_state_exception()
          | invalid_arn_exception()

  @type untag_certificate_authority_errors() ::
          resource_not_found_exception()
          | invalid_tag_exception()
          | invalid_state_exception()
          | invalid_arn_exception()

  @type update_certificate_authority_errors() ::
          resource_not_found_exception()
          | invalid_state_exception()
          | invalid_policy_exception()
          | invalid_arn_exception()
          | invalid_args_exception()
          | concurrent_modification_exception()

  def metadata do
    %{
      api_version: "2017-08-22",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "acm-pca",
      global?: false,
      hostname: nil,
      protocol: "json",
      service_id: "ACM PCA",
      signature_version: "v4",
      signing_name: "acm-pca",
      target_prefix: "ACMPrivateCA"
    }
  end

  @doc """
  Creates replicas of an `ACTIVE` multi-Region private certificate authority (CA)
  in up to 20 Amazon Web Services Regions.

  Call this operation in the Region of the primary CA. Each replica has the same
  Amazon Resource Name (ARN) as the primary CA, except for the Region, and counts
  against the CA quota of its Region.

  If the request is not valid, for example because the primary CA is not `ACTIVE`,
  the operation returns an error and creates no replicas.

  Amazon Web Services Private CA processes each Region independently and lists the
  results under `Successful` or `Failed`. For more information about failure
  reasons, see `FailedReplica`.

  To use this operation, you must have the
  `acm-pca:CreateCertificateAuthorityReplica` permission on the primary CA, and
  the `acm-pca:CreateCertificateAuthority` permission in each replica Region. If
  you tag the replicas, you must also have the `acm-pca:TagCertificateAuthority`
  permission in each replica Region. Amazon Web Services Private CA checks
  `acm-pca:CreateCertificateAuthorityReplica` once for each replica. If any
  replica is denied, the whole request is denied and Amazon Web Services Private
  CA creates no replicas.

  Amazon Web Services Private CA creates replicas asynchronously. To check the
  status of each replica, use the `ListCertificateAuthorityReplicas` operation.
  """
  @spec batch_create_certificate_authority_replica(
          map(),
          batch_create_certificate_authority_replica_request(),
          list()
        ) ::
          {:ok, batch_create_certificate_authority_replica_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_create_certificate_authority_replica_errors()}
  def batch_create_certificate_authority_replica(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "BatchCreateCertificateAuthorityReplica", input, options)
  end

  @doc """
  Creates a root or subordinate private certificate authority (CA).

  You must specify the CA configuration, an optional configuration for Online
  Certificate Status Protocol (OCSP) and/or a certificate revocation list (CRL),
  the CA type, and an optional idempotency token to avoid accidental creation of
  multiple CAs. The CA configuration specifies the name of the algorithm and key
  size to be used to create the CA private key, the type of signing algorithm that
  the CA uses, and X.500 subject information. The OCSP configuration can
  optionally specify a custom URL for the OCSP responder. The CRL configuration
  specifies the CRL expiration period in days (the validity period of the CRL),
  the Amazon S3 bucket that will contain the CRL, and a CNAME alias for the S3
  bucket that is included in certificates issued by the CA. If successful, this
  action returns the Amazon Resource Name (ARN) of the CA.

  Both Amazon Web Services Private CA and the IAM principal must have permission
  to write to the S3 bucket that you specify. If the IAM principal making the call
  does not have permission to write to the bucket, then an exception is thrown.
  For more information, see [Access policies for CRLs in Amazon S3](https://docs.aws.amazon.com/privateca/latest/userguide/crl-planning.html#s3-policies).

  Amazon Web Services Private CA assets that are stored in Amazon S3 can be
  protected with encryption. For more information, see [Encrypting Your CRLs](https://docs.aws.amazon.com/privateca/latest/userguide/crl-planning.html#crl-encryption).
  """
  @spec create_certificate_authority(map(), create_certificate_authority_request(), list()) ::
          {:ok, create_certificate_authority_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_certificate_authority_errors()}
  def create_certificate_authority(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateCertificateAuthority", input, options)
  end

  @doc """
  Associates an Amazon Web Services resource with a service-affiliated private
  certificate authority (CA), authorizing the affiliated Amazon Web Services
  service to use the CA to issue certificates for that resource.

  The association is identified by the private CA and the Amazon Resource Name
  (ARN) of the associated resource. This operation is idempotent; associating a
  resource that is already associated with the private CA succeeds.
  """
  @spec create_certificate_authority_association(
          map(),
          create_certificate_authority_association_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_certificate_authority_association_errors()}
  def create_certificate_authority_association(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateCertificateAuthorityAssociation", input, options)
  end

  @doc """
  Creates an audit report that lists every time that your CA private key is used
  to issue a certificate.

  The
  [IssueCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_IssueCertificate.html) and
  [RevokeCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_RevokeCertificate.html)
  actions use the private key.

  To save the audit report to your designated Amazon S3 bucket, you must create a
  bucket policy that grants Amazon Web Services Private CA permission to access
  and write to it. For an example policy, see [Prepare an Amazon S3 bucket for audit
  reports](https://docs.aws.amazon.com/privateca/latest/userguide/PcaAuditReport.html#s3-access).

  Amazon Web Services Private CA assets that are stored in Amazon S3 can be
  protected with encryption. For more information, see [Encrypting Your Audit Reports](https://docs.aws.amazon.com/privateca/latest/userguide/PcaAuditReport.html#audit-report-encryption).

  You can generate a maximum of one report every 30 minutes.
  """
  @spec create_certificate_authority_audit_report(
          map(),
          create_certificate_authority_audit_report_request(),
          list()
        ) ::
          {:ok, create_certificate_authority_audit_report_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_certificate_authority_audit_report_errors()}
  def create_certificate_authority_audit_report(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateCertificateAuthorityAuditReport", input, options)
  end

  @doc """
  Creates a replica of an `ACTIVE` multi-Region private certificate authority (CA)
  in the Amazon Web Services Region that you specify.

  Call this operation in the Region of the primary CA. The replica has the same
  Amazon Resource Name (ARN) as the primary CA, except for the Region, and counts
  against the CA quota of its Region. If the Region already has a replica, the
  operation returns a `ConflictException`.

  Amazon Web Services Private CA creates the replica in its Region with your
  credentials. To use this operation, you must also have the
  `acm-pca:CreateCertificateAuthority` permission in the replica Region, and the
  `acm-pca:TagCertificateAuthority` permission there if you tag the replica.

  Amazon Web Services Private CA creates replicas asynchronously. To check the
  status of the replica, use the `ListCertificateAuthorityReplicas` operation.
  """
  @spec create_certificate_authority_replica(
          map(),
          create_certificate_authority_replica_request(),
          list()
        ) ::
          {:ok, create_certificate_authority_replica_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_certificate_authority_replica_errors()}
  def create_certificate_authority_replica(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateCertificateAuthorityReplica", input, options)
  end

  @doc """
  Grants one or more permissions on a private CA to the Certificate Manager (ACM)
  service principal (`acm.amazonaws.com`).

  These permissions allow ACM to issue and renew ACM certificates that reside in
  the same Amazon Web Services account as the CA.

  You can list current permissions with the
  [ListPermissions](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListPermissions.html) action and revoke them with the
  [DeletePermission](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeletePermission.html)
  action.

  ## About Permissions

    * If the private CA and the certificates it issues reside in the
  same account, you can use `CreatePermission` to grant permissions for ACM to
  carry out automatic certificate renewals.

    * For automatic certificate renewal to succeed, the ACM service
  principal needs permissions to create, retrieve, and list certificates.

    * If the private CA and the ACM certificates reside in different
  accounts, then permissions cannot be used to enable automatic renewals. Instead,
  the ACM certificate owner must set up a resource-based policy to enable
  cross-account issuance and renewals. For more information, see [Using a Resource Based Policy with Amazon Web Services Private
  CA](https://docs.aws.amazon.com/privateca/latest/userguide/pca-rbp.html).
  """
  @spec create_permission(map(), create_permission_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_permission_errors()}
  def create_permission(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreatePermission", input, options)
  end

  @doc """
  Deletes a private certificate authority (CA).

  You must provide the Amazon Resource Name (ARN) of the private CA that you want
  to delete. You can find the ARN by calling the
  [ListCertificateAuthorities](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListCertificateAuthorities.html) action.

  Deleting a CA will invalidate other CAs and certificates below it in your CA
  hierarchy.

  Before you can delete a CA that you have created and activated, you must disable
  it. To do this, call the
  [UpdateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UpdateCertificateAuthority.html)
  action and set the **CertificateAuthorityStatus** parameter to `DISABLED`.

  Additionally, you can delete a CA if you are waiting for it to be created (that
  is, the status of the CA is `CREATING`). You can also delete it if the CA has
  been created but you haven't yet imported the signed certificate into Amazon Web
  Services Private CA (that is, the status of the CA is `PENDING_CERTIFICATE`).

  When you successfully call
  [DeleteCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeleteCertificateAuthority.html), the CA's status changes to `DELETED`. However, the CA won't be permanently
  deleted until the restoration period has passed. By default, if you do not set
  the `PermanentDeletionTimeInDays` parameter, the CA remains restorable for 30
  days. You can set the parameter from 7 to 30 days. The
  [DescribeCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DescribeCertificateAuthority.html)
  action returns the time remaining in the restoration window of a private CA in
  the `DELETED` state. To restore an eligible CA, call the
  [RestoreCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_RestoreCertificateAuthority.html)
  action.

  A private CA can be deleted if it is in the `PENDING_CERTIFICATE`, `CREATING`,
  `EXPIRED`, `DISABLED`, or `FAILED` state. To delete a CA in the `ACTIVE` state,
  you must first disable it, or else the delete request results in an exception.
  If you are deleting a private CA in the `PENDING_CERTIFICATE` or `DISABLED`
  state, you can set the length of its restoration period to 7-30 days. The
  default is 30. During this time, the status is set to `DELETED` and the CA can
  be restored. A private CA deleted in the `CREATING` or `FAILED` state has no
  assigned restoration period and cannot be restored.
  """
  @spec delete_certificate_authority(map(), delete_certificate_authority_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_certificate_authority_errors()}
  def delete_certificate_authority(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteCertificateAuthority", input, options)
  end

  @doc """
  Removes the association between an Amazon Web Services resource and a
  service-affiliated private certificate authority (CA).

  After the association is removed, the affiliated Amazon Web Services service can
  no longer use the CA to issue certificates for that resource. This operation is
  idempotent; removing an association that does not exist succeeds.
  """
  @spec delete_certificate_authority_association(
          map(),
          delete_certificate_authority_association_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_certificate_authority_association_errors()}
  def delete_certificate_authority_association(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteCertificateAuthorityAssociation", input, options)
  end

  @doc """
  Revokes permissions on a private CA granted to the Certificate Manager (ACM)
  service principal (acm.amazonaws.com).

  These permissions allow ACM to issue and renew ACM certificates that reside in
  the same Amazon Web Services account as the CA. If you revoke these permissions,
  ACM will no longer renew the affected certificates automatically.

  Permissions can be granted with the
  [CreatePermission](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreatePermission.html) action and listed with the
  [ListPermissions](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListPermissions.html)
  action.

  ## About Permissions

    * If the private CA and the certificates it issues reside in the
  same account, you can use `CreatePermission` to grant permissions for ACM to
  carry out automatic certificate renewals.

    * For automatic certificate renewal to succeed, the ACM service
  principal needs permissions to create, retrieve, and list certificates.

    * If the private CA and the ACM certificates reside in different
  accounts, then permissions cannot be used to enable automatic renewals. Instead,
  the ACM certificate owner must set up a resource-based policy to enable
  cross-account issuance and renewals. For more information, see [Using a Resource Based Policy with Amazon Web Services Private
  CA](https://docs.aws.amazon.com/privateca/latest/userguide/pca-rbp.html).
  """
  @spec delete_permission(map(), delete_permission_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_permission_errors()}
  def delete_permission(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeletePermission", input, options)
  end

  @doc """
  Deletes the resource-based policy attached to a private CA.

  Deletion will remove any access that the policy has granted. If there is no
  policy attached to the private CA, this action will return successful.

  If you delete a policy that was applied through Amazon Web Services Resource
  Access Manager (RAM), the CA will be removed from all shares in which it was
  included.

  The Certificate Manager Service Linked Role that the policy supports is not
  affected when you delete the policy.

  The current policy can be shown with
  [GetPolicy](https://docs.aws.amazon.com/privateca/latest/APIReference/API_GetPolicy.html) and updated with
  [PutPolicy](https://docs.aws.amazon.com/privateca/latest/APIReference/API_PutPolicy.html).

  ## About Policies

    * A policy grants access on a private CA to an Amazon Web Services
  customer account, to Amazon Web Services Organizations, or to an Amazon Web
  Services Organizations unit. Policies are under the control of a CA
  administrator. For more information, see [Using a Resource Based Policy with Amazon Web Services Private
  CA](https://docs.aws.amazon.com/privateca/latest/userguide/pca-rbp.html).

    * A policy permits a user of Certificate Manager (ACM) to issue ACM
  certificates signed by a CA in another account.

    * For ACM to manage automatic renewal of these certificates, the ACM
  user must configure a Service Linked Role (SLR). The SLR allows the ACM service
  to assume the identity of the user, subject to confirmation against the Amazon
  Web Services Private CA policy. For more information, see [Using a Service Linked Role with
  ACM](https://docs.aws.amazon.com/acm/latest/userguide/acm-slr.html).

    * Updates made in Amazon Web Services Resource Manager (RAM) are
  reflected in policies. For more information, see [Attach a Policy for Cross-Account
  Access](https://docs.aws.amazon.com/privateca/latest/userguide/pca-ram.html).
  """
  @spec delete_policy(map(), delete_policy_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_policy_errors()}
  def delete_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeletePolicy", input, options)
  end

  @doc """
  Lists information about your private certificate authority (CA) or one that has
  been shared with you.

  You specify the private CA on input by its ARN (Amazon Resource Name). The
  output contains the status of your CA. This can be any of the following:

    * `CREATING` - Amazon Web Services Private CA is creating your
  private certificate authority.

    * `PENDING_CERTIFICATE` - The certificate is pending. You must use
  your Amazon Web Services Private CA-hosted or on-premises root or subordinate CA
  to sign your private CA CSR and then import it into Amazon Web Services Private
  CA.

    * `ACTIVE` - Your private CA is active.

    * `DISABLED` - Your private CA has been disabled.

    * `EXPIRED` - Your private CA certificate has expired.

    * `FAILED` - Your private CA has failed. Your CA can fail because of
  problems such a network outage or back-end Amazon Web Services failure or other
  errors. A failed CA can never return to the pending state. You must create a new
  CA.

    * `DELETED` - Your private CA is within the restoration period,
  after which it is permanently deleted. The length of time remaining in the CA's
  restoration period is also included in this action's output.
  """
  @spec describe_certificate_authority(map(), describe_certificate_authority_request(), list()) ::
          {:ok, describe_certificate_authority_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_certificate_authority_errors()}
  def describe_certificate_authority(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeCertificateAuthority", input, options)
  end

  @doc """
  Lists information about a specific audit report created by calling the
  [CreateCertificateAuthorityAuditReport](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthorityAuditReport.html) action.

  Audit information is created every time the certificate authority (CA) private
  key is used. The private key is used when you call the
  [IssueCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_IssueCertificate.html)
  action or the
  [RevokeCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_RevokeCertificate.html)
  action.
  """
  @spec describe_certificate_authority_audit_report(
          map(),
          describe_certificate_authority_audit_report_request(),
          list()
        ) ::
          {:ok, describe_certificate_authority_audit_report_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_certificate_authority_audit_report_errors()}
  def describe_certificate_authority_audit_report(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeCertificateAuthorityAuditReport", input, options)
  end

  @doc """
  Retrieves a certificate from your private CA or one that has been shared with
  you.

  The ARN of the certificate is returned when you call the
  [IssueCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_IssueCertificate.html) action. You must specify both the ARN of your private CA and the ARN of the
  issued certificate when calling the **GetCertificate** action. You can retrieve
  the certificate if it is in the **ISSUED**, **EXPIRED**, or **REVOKED** state.
  You can call the
  [CreateCertificateAuthorityAuditReport](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthorityAuditReport.html)
  action to create a report that contains information about all of the
  certificates issued and revoked by your private CA.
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
  Retrieves the certificate and certificate chain for your private certificate
  authority (CA) or one that has been shared with you.

  Both the certificate and the chain are base64 PEM-encoded. The chain does not
  include the CA certificate. Each certificate in the chain signs the one before
  it.
  """
  @spec get_certificate_authority_certificate(
          map(),
          get_certificate_authority_certificate_request(),
          list()
        ) ::
          {:ok, get_certificate_authority_certificate_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_certificate_authority_certificate_errors()}
  def get_certificate_authority_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetCertificateAuthorityCertificate", input, options)
  end

  @doc """
  Retrieves the certificate signing request (CSR) for your private certificate
  authority (CA).

  The CSR is created when you call the
  [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html) action. Sign the CSR with your Amazon Web Services Private CA-hosted or
  on-premises root or subordinate CA. Then import the signed certificate back into
  Amazon Web Services Private CA by calling the
  [ImportCertificateAuthorityCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ImportCertificateAuthorityCertificate.html)
  action. The CSR is returned as a base64 PEM-encoded string.
  """
  @spec get_certificate_authority_csr(map(), get_certificate_authority_csr_request(), list()) ::
          {:ok, get_certificate_authority_csr_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_certificate_authority_csr_errors()}
  def get_certificate_authority_csr(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetCertificateAuthorityCsr", input, options)
  end

  @doc """
  Retrieves the resource-based policy attached to a private CA.

  If either the private CA resource or the policy cannot be found, this action
  returns a `ResourceNotFoundException`.

  The policy can be attached or updated with
  [PutPolicy](https://docs.aws.amazon.com/privateca/latest/APIReference/API_PutPolicy.html) and removed with
  [DeletePolicy](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeletePolicy.html).

  ## About Policies

    * A policy grants access on a private CA to an Amazon Web Services
  customer account, to Amazon Web Services Organizations, or to an Amazon Web
  Services Organizations unit. Policies are under the control of a CA
  administrator. For more information, see [Using a Resource Based Policy with Amazon Web Services Private
  CA](https://docs.aws.amazon.com/privateca/latest/userguide/pca-rbp.html).

    * A policy permits a user of Certificate Manager (ACM) to issue ACM
  certificates signed by a CA in another account.

    * For ACM to manage automatic renewal of these certificates, the ACM
  user must configure a Service Linked Role (SLR). The SLR allows the ACM service
  to assume the identity of the user, subject to confirmation against the Amazon
  Web Services Private CA policy. For more information, see [Using a Service Linked Role with
  ACM](https://docs.aws.amazon.com/acm/latest/userguide/acm-slr.html).

    * Updates made in Amazon Web Services Resource Manager (RAM) are
  reflected in policies. For more information, see [Attach a Policy for Cross-Account
  Access](https://docs.aws.amazon.com/privateca/latest/userguide/pca-ram.html).
  """
  @spec get_policy(map(), get_policy_request(), list()) ::
          {:ok, get_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_policy_errors()}
  def get_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetPolicy", input, options)
  end

  @doc """
  Imports a signed private CA certificate into Amazon Web Services Private CA.

  This action is used when you are using a chain of trust whose root is located
  outside Amazon Web Services Private CA. Before you can call this action, the
  following preparations must in place:

    1. In Amazon Web Services Private CA, call the
  [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html) action to create the private CA that you plan to back with the imported
  certificate.

    2. Call the
  [GetCertificateAuthorityCsr](https://docs.aws.amazon.com/privateca/latest/APIReference/API_GetCertificateAuthorityCsr.html)
  action to generate a certificate signing request (CSR).

    3. Sign the CSR using a root or intermediate CA hosted by either an
  on-premises PKI hierarchy or by a commercial CA.

    4. Create a certificate chain and copy the signed certificate and
  the certificate chain to your working directory.

  Amazon Web Services Private CA supports three scenarios for installing a CA
  certificate:

    * Installing a certificate for a root CA hosted by Amazon Web
  Services Private CA.

    * Installing a subordinate CA certificate whose parent authority is
  hosted by Amazon Web Services Private CA.

    * Installing a subordinate CA certificate whose parent authority is
  externally hosted.

  The following additional requirements apply when you import a CA certificate.

    * Only a self-signed certificate can be imported as a root CA.

    * A self-signed certificate cannot be imported as a subordinate CA.

    * Your certificate chain must not include the private CA certificate
  that you are importing.

    * Your root CA must be the last certificate in your chain. The
  subordinate certificate, if any, that your root CA signed must be next to last.
  The subordinate certificate signed by the preceding subordinate CA must come
  next, and so on until your chain is built.

    * The chain must be PEM-encoded.

    * The maximum allowed size of a certificate is 32 KB.

    * The maximum allowed size of a certificate chain is 2 MB.

  *Enforcement of Critical Constraints*

  Amazon Web Services Private CA allows the following extensions to be marked
  critical in the imported CA certificate or chain.

    * Authority key identifier

    * Basic constraints (*must* be marked critical)

    * Certificate policies

    * Extended key usage

    * Inhibit anyPolicy

    * Issuer alternative name

    * Key usage

    * Name constraints

    * Policy mappings

    * Subject alternative name

    * Subject directory attributes

    * Subject key identifier

    * Subject information access

  Amazon Web Services Private CA rejects the following extensions when they are
  marked critical in an imported CA certificate or chain.

    * Authority information access

    * CRL distribution points

    * Freshest CRL

    * Policy constraints

  Amazon Web Services Private Certificate Authority will also reject any other
  extension marked as critical not contained on the preceding list of allowed
  extensions.
  """
  @spec import_certificate_authority_certificate(
          map(),
          import_certificate_authority_certificate_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, import_certificate_authority_certificate_errors()}
  def import_certificate_authority_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ImportCertificateAuthorityCertificate", input, options)
  end

  @doc """
  Uses your private certificate authority (CA), or one that has been shared with
  you, to issue a client certificate.

  This action returns the Amazon Resource Name (ARN) of the certificate. You can
  retrieve the certificate by calling the
  [GetCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_GetCertificate.html)
  action and specifying the ARN.

  You cannot use the ACM **ListCertificateAuthorities** action to retrieve the
  ARNs of the certificates that you issue by using Amazon Web Services Private CA.
  """
  @spec issue_certificate(map(), issue_certificate_request(), list()) ::
          {:ok, issue_certificate_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, issue_certificate_errors()}
  def issue_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "IssueCertificate", input, options)
  end

  @doc """
  Lists the private certificate authorities that you created by using the
  [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html)
  action.
  """
  @spec list_certificate_authorities(map(), list_certificate_authorities_request(), list()) ::
          {:ok, list_certificate_authorities_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_certificate_authorities_errors()}
  def list_certificate_authorities(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListCertificateAuthorities", input, options)
  end

  @doc """
  Lists the resource associations for a service-affiliated private certificate
  authority (CA).

  Each entry pairs the private CA with an associated Amazon Web Services resource.
  The results can be paginated.
  """
  @spec list_certificate_authority_associations(
          map(),
          list_certificate_authority_associations_request(),
          list()
        ) ::
          {:ok, list_certificate_authority_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_certificate_authority_associations_errors()}
  def list_certificate_authority_associations(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListCertificateAuthorityAssociations", input, options)
  end

  @doc """
  Lists the replicas of a multi-Region private certificate authority (CA).

  Call this operation in the Region of the primary CA, and specify the ARN of the
  primary CA. The response does not include deleted replicas. We recommend using
  pagination to ensure that the operation returns quickly and successfully. To
  retrieve additional replicas, use the `NextToken` value from the response in a
  subsequent request.
  """
  @spec list_certificate_authority_replicas(
          map(),
          list_certificate_authority_replicas_request(),
          list()
        ) ::
          {:ok, list_certificate_authority_replicas_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_certificate_authority_replicas_errors()}
  def list_certificate_authority_replicas(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListCertificateAuthorityReplicas", input, options)
  end

  @doc """
  List all permissions on a private CA, if any, granted to the Certificate Manager
  (ACM) service principal (acm.amazonaws.com).

  These permissions allow ACM to issue and renew ACM certificates that reside in
  the same Amazon Web Services account as the CA.

  Permissions can be granted with the
  [CreatePermission](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreatePermission.html) action and revoked with the
  [DeletePermission](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeletePermission.html)
  action.

  ## About Permissions

    * If the private CA and the certificates it issues reside in the
  same account, you can use `CreatePermission` to grant permissions for ACM to
  carry out automatic certificate renewals.

    * For automatic certificate renewal to succeed, the ACM service
  principal needs permissions to create, retrieve, and list certificates.

    * If the private CA and the ACM certificates reside in different
  accounts, then permissions cannot be used to enable automatic renewals. Instead,
  the ACM certificate owner must set up a resource-based policy to enable
  cross-account issuance and renewals. For more information, see [Using a Resource Based Policy with Amazon Web Services Private
  CA](https://docs.aws.amazon.com/privateca/latest/userguide/pca-rbp.html).
  """
  @spec list_permissions(map(), list_permissions_request(), list()) ::
          {:ok, list_permissions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_permissions_errors()}
  def list_permissions(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListPermissions", input, options)
  end

  @doc """
  Lists the tags, if any, that are associated with your private CA or one that has
  been shared with you.

  Tags are labels that you can use to identify and organize your CAs. Each tag
  consists of a key and an optional value. Call the
  [TagCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_TagCertificateAuthority.html) action to add one or more tags to your CA. Call the
  [UntagCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UntagCertificateAuthority.html)
  action to remove tags.
  """
  @spec list_tags(map(), list_tags_request(), list()) ::
          {:ok, list_tags_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_errors()}
  def list_tags(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListTags", input, options)
  end

  @doc """
  Attaches a resource-based policy to a private CA.

  A policy can also be applied by sharing a private CA through Amazon Web Services
  Resource Access Manager (RAM). For more information, see [Attach a Policy for Cross-Account
  Access](https://docs.aws.amazon.com/privateca/latest/userguide/pca-ram.html).

  The policy can be displayed with
  [GetPolicy](https://docs.aws.amazon.com/privateca/latest/APIReference/API_GetPolicy.html) and removed with
  [DeletePolicy](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeletePolicy.html).

  ## About Policies

    * A policy grants access on a private CA to an Amazon Web Services
  customer account, to Amazon Web Services Organizations, or to an Amazon Web
  Services Organizations unit. Policies are under the control of a CA
  administrator. For more information, see [Using a Resource Based Policy with Amazon Web Services Private
  CA](https://docs.aws.amazon.com/privateca/latest/userguide/pca-rbp.html).

    * A policy permits a user of Certificate Manager (ACM) to issue ACM
  certificates signed by a CA in another account.

    * For ACM to manage automatic renewal of these certificates, the ACM
  user must configure a Service Linked Role (SLR). The SLR allows the ACM service
  to assume the identity of the user, subject to confirmation against the Amazon
  Web Services Private CA policy. For more information, see [Using a Service Linked Role with
  ACM](https://docs.aws.amazon.com/acm/latest/userguide/acm-slr.html).

    * Updates made in Amazon Web Services Resource Manager (RAM) are
  reflected in policies. For more information, see [Attach a Policy for Cross-Account
  Access](https://docs.aws.amazon.com/privateca/latest/userguide/pca-ram.html).
  """
  @spec put_policy(map(), put_policy_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_policy_errors()}
  def put_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutPolicy", input, options)
  end

  @doc """
  Restores a certificate authority (CA) that is in the `DELETED` state.

  You can restore a CA during the period that you defined in the
  **PermanentDeletionTimeInDays** parameter of the
  [DeleteCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeleteCertificateAuthority.html) action. Currently, you can specify 7 to 30 days. If you did not specify a
  **PermanentDeletionTimeInDays** value, by default you can restore the CA at any
  time in a 30 day period. You can check the time remaining in the restoration
  period of a private CA in the `DELETED` state by calling the
  [DescribeCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DescribeCertificateAuthority.html)
  or
  [ListCertificateAuthorities](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListCertificateAuthorities.html) actions. The status of a restored CA is set to its pre-deletion status when the
  **RestoreCertificateAuthority** action returns. To change its status to
  `ACTIVE`, call the
  [UpdateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UpdateCertificateAuthority.html)
  action. If the private CA was in the `PENDING_CERTIFICATE` state at deletion,
  you must use the
  [ImportCertificateAuthorityCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ImportCertificateAuthorityCertificate.html)
  action to import a certificate authority into the private CA before it can be
  activated. You cannot restore a CA after the restoration period has ended.
  """
  @spec restore_certificate_authority(map(), restore_certificate_authority_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, restore_certificate_authority_errors()}
  def restore_certificate_authority(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RestoreCertificateAuthority", input, options)
  end

  @doc """
  Revokes a certificate that was issued inside Amazon Web Services Private CA.

  If you enable a certificate revocation list (CRL) when you create or update your
  private CA, information about the revoked certificates will be included in the
  CRL. Amazon Web Services Private CA writes the CRL to an S3 bucket that you
  specify. A CRL is typically updated approximately 30 minutes after a certificate
  is revoked. If for any reason the CRL update fails, Amazon Web Services Private
  CA attempts makes further attempts every 15 minutes. With Amazon CloudWatch, you
  can create alarms for the metrics `CRLGenerated` and `MisconfiguredCRLBucket`.
  For more information, see [Supported CloudWatch Metrics](https://docs.aws.amazon.com/privateca/latest/userguide/PcaCloudWatch.html).

  Both Amazon Web Services Private CA and the IAM principal must have permission
  to write to the S3 bucket that you specify. If the IAM principal making the call
  does not have permission to write to the bucket, then an exception is thrown.
  For more information, see [Access policies for CRLs in Amazon S3](https://docs.aws.amazon.com/privateca/latest/userguide/crl-planning.html#s3-policies).

  Amazon Web Services Private CA also writes revocation information to the audit
  report. For more information, see
  [CreateCertificateAuthorityAuditReport](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthorityAuditReport.html).

  You cannot revoke a root CA self-signed certificate.
  """
  @spec revoke_certificate(map(), revoke_certificate_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, revoke_certificate_errors()}
  def revoke_certificate(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RevokeCertificate", input, options)
  end

  @doc """
  Adds one or more tags to your private CA.

  Tags are labels that you can use to identify and organize your Amazon Web
  Services resources. Each tag consists of a key and an optional value. You
  specify the private CA on input by its Amazon Resource Name (ARN). You specify
  the tag by using a key-value pair. You can apply a tag to just one private CA if
  you want to identify a specific characteristic of that CA, or you can apply the
  same tag to multiple private CAs if you want to filter for a common relationship
  among those CAs. To remove one or more tags, use the
  [UntagCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UntagCertificateAuthority.html) action. Call the
  [ListTags](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListTags.html)
  action to see what tags are associated with your CA.

  To attach tags to a private CA during the creation procedure, a CA administrator
  must first associate an inline IAM policy with the `CreateCertificateAuthority`
  action and explicitly allow tagging. For more information, see [Attaching tags to a CA at the time of
  creation](https://docs.aws.amazon.com/privateca/latest/userguide/auth-InlinePolicies.html#policy-tag-ca).
  """
  @spec tag_certificate_authority(map(), tag_certificate_authority_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, tag_certificate_authority_errors()}
  def tag_certificate_authority(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "TagCertificateAuthority", input, options)
  end

  @doc """
  Remove one or more tags from your private CA.

  A tag consists of a key-value pair. If you do not specify the value portion of
  the tag when calling this action, the tag will be removed regardless of value.
  If you specify a value, the tag is removed only if it is associated with the
  specified value. To add tags to a private CA, use the
  [TagCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_TagCertificateAuthority.html). Call the
  [ListTags](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListTags.html)
  action to see what tags are associated with your CA.
  """
  @spec untag_certificate_authority(map(), untag_certificate_authority_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, untag_certificate_authority_errors()}
  def untag_certificate_authority(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UntagCertificateAuthority", input, options)
  end

  @doc """
  Updates the status or configuration of a private certificate authority (CA).

  Your private CA must be in the `ACTIVE` or `DISABLED` state before you can
  update it. You can disable a private CA that is in the `ACTIVE` state or make a
  CA that is in the `DISABLED` state active again.

  Both Amazon Web Services Private CA and the IAM principal must have permission
  to write to the S3 bucket that you specify. If the IAM principal making the call
  does not have permission to write to the bucket, then an exception is thrown.
  For more information, see [Access policies for CRLs in Amazon S3](https://docs.aws.amazon.com/privateca/latest/userguide/crl-planning.html#s3-policies).
  """
  @spec update_certificate_authority(map(), update_certificate_authority_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_certificate_authority_errors()}
  def update_certificate_authority(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateCertificateAuthority", input, options)
  end
end
