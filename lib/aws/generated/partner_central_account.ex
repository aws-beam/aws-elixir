# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.PartnerCentralAccount do
  @moduledoc """
  AWS Partner Central Account service provides APIs for managing partner accounts,
  connections, and profiles within the AWS Partner Network.

  This service enables partners to create and manage their partner profiles,
  establish connections with other partners, and maintain their account
  information.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:
      
      accept_connection_invitation_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("ClientToken") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type accept_connection_invitation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      accept_connection_invitation_response() :: %{
        "Connection" => connection()
      }
      
  """
  @type accept_connection_invitation_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      access_denied_exception() :: %{
        "Message" => [String.t() | atom()],
        "Reason" => list(any())
      }
      
  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      account_summary() :: %{
        "Name" => String.t() | atom()
      }
      
  """
  @type account_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      alliance_lead_contact() :: %{
        "BusinessTitle" => String.t() | atom(),
        "Email" => String.t() | atom(),
        "FirstName" => String.t() | atom(),
        "LastName" => String.t() | atom()
      }
      
  """
  @type alliance_lead_contact() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      associate_aws_training_certification_email_domain_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("Email") => String.t() | atom(),
        required("EmailVerificationCode") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type associate_aws_training_certification_email_domain_request() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      associate_aws_training_certification_email_domain_response() :: %{}
      
  """
  @type associate_aws_training_certification_email_domain_response() :: %{}

  @typedoc """

  ## Example:
      
      associate_business_plan_request() :: %{
        required("AssociationResourceIdentifier") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom(),
        required("PlanItemId") => String.t() | atom()
      }
      
  """
  @type associate_business_plan_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      associate_business_plan_response() :: %{}
      
  """
  @type associate_business_plan_response() :: %{}

  @typedoc """

  ## Example:
      
      association_summary() :: %{
        "AssociatedAt" => non_neg_integer(),
        "AssociationResourceArn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "PlanId" => String.t() | atom(),
        "PlanItemId" => String.t() | atom()
      }
      
  """
  @type association_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      attachment_detail() :: %{
        "ContentType" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "FileName" => String.t() | atom(),
        "PlanItemId" => String.t() | atom(),
        "SizeBytes" => float(),
        "Source" => list(any())
      }
      
  """
  @type attachment_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      attachment_summary() :: %{
        "Catalog" => String.t() | atom(),
        "ContentType" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "FileName" => String.t() | atom(),
        "PlanArn" => String.t() | atom(),
        "PlanId" => String.t() | atom(),
        "PlanItemId" => String.t() | atom(),
        "SizeBytes" => float(),
        "Source" => list(any())
      }
      
  """
  @type attachment_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_plan_attachment_import_task() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "EndedAt" => non_neg_integer(),
        "ErrorDetailList" => list(business_plan_error_detail()),
        "FileName" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "PlanItemId" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type business_plan_attachment_import_task() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_plan_error_detail() :: %{
        "Message" => [String.t() | atom()],
        "Name" => [String.t() | atom()],
        "Reason" => list(any())
      }
      
  """
  @type business_plan_error_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_plan_history_attribute_change() :: %{
        "AttributeName" => String.t() | atom(),
        "NewValue" => any(),
        "OldValue" => any()
      }
      
  """
  @type business_plan_history_attribute_change() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_plan_history_entry() :: %{
        "Action" => list(any()),
        "Catalog" => String.t() | atom(),
        "ChangedAt" => non_neg_integer(),
        "ChangedBy" => list(any()),
        "Changes" => list(business_plan_history_attribute_change()),
        "Id" => String.t() | atom(),
        "PlanArn" => String.t() | atom(),
        "PlanId" => String.t() | atom(),
        "PlanItemId" => String.t() | atom(),
        "Scope" => list(any()),
        "Type" => list(any())
      }
      
  """
  @type business_plan_history_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_plan_item_summary() :: %{
        "Catalog" => String.t() | atom(),
        "DisplayName" => String.t() | atom(),
        "Location" => list(any()),
        "Name" => String.t() | atom(),
        "Owner" => String.t() | atom(),
        "ParentItemId" => String.t() | atom(),
        "PlanArn" => String.t() | atom(),
        "PlanId" => String.t() | atom(),
        "PlanItemId" => String.t() | atom(),
        "Stage" => list(any()),
        "Status" => list(any()),
        "Type" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type business_plan_item_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_plan_submission_task() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "EndedAt" => non_neg_integer(),
        "ErrorDetailList" => list(business_plan_error_detail()),
        "Id" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type business_plan_submission_task() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_plan_summary() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "EndedAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "Location" => list(any()),
        "Name" => String.t() | atom(),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type business_plan_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_validation_error() :: %{
        "Code" => list(any()),
        "Message" => [String.t() | atom()]
      }
      
  """
  @type business_validation_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_verification_details() :: %{
        "CountryCode" => String.t() | atom(),
        "JurisdictionOfIncorporation" => String.t() | atom(),
        "LegalName" => String.t() | atom(),
        "RegistrationId" => String.t() | atom()
      }
      
  """
  @type business_verification_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_verification_response() :: %{
        "BusinessVerificationDetails" => business_verification_details(),
        "CompletionUrl" => String.t() | atom(),
        "CompletionUrlExpiresAt" => non_neg_integer()
      }
      
  """
  @type business_verification_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_business_plan_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type cancel_business_plan_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_business_plan_response() :: %{
        "AnalysisDocument" => String.t() | atom(),
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "EndedAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "Location" => list(any()),
        "Name" => String.t() | atom(),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type cancel_business_plan_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_business_plan_submission_task_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom(),
        required("TaskId") => String.t() | atom()
      }
      
  """
  @type cancel_business_plan_submission_task_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_business_plan_submission_task_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "EndedAt" => non_neg_integer(),
        "ErrorDetailList" => list(business_plan_error_detail()),
        "Id" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type cancel_business_plan_submission_task_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_connection_invitation_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("ClientToken") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type cancel_connection_invitation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_connection_invitation_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "ConnectionId" => String.t() | atom(),
        "ConnectionType" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "ExpiresAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "InvitationMessage" => String.t() | atom(),
        "InviterEmail" => String.t() | atom(),
        "InviterName" => String.t() | atom(),
        "OtherParticipantIdentifier" => String.t() | atom(),
        "ParticipantType" => list(any()),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type cancel_connection_invitation_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_connection_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("ClientToken") => String.t() | atom(),
        required("ConnectionType") => list(any()),
        required("Identifier") => String.t() | atom(),
        required("Reason") => [String.t() | atom()]
      }
      
  """
  @type cancel_connection_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_connection_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "ConnectionTypes" => map(),
        "Id" => String.t() | atom(),
        "OtherParticipantAccountId" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type cancel_connection_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_profile_update_task_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom(),
        required("TaskId") => String.t() | atom()
      }
      
  """
  @type cancel_profile_update_task_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_profile_update_task_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "EndedAt" => non_neg_integer(),
        "ErrorDetailList" => list(error_detail()),
        "Id" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskDetails" => task_details(),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type cancel_profile_update_task_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      conflict_exception() :: %{
        "Message" => [String.t() | atom()],
        "Reason" => list(any())
      }
      
  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      connection() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "ConnectionTypes" => map(),
        "Id" => String.t() | atom(),
        "OtherParticipantAccountId" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type connection() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      connection_invitation_summary() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "ConnectionId" => String.t() | atom(),
        "ConnectionType" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "ExpiresAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "OtherParticipantIdentifier" => String.t() | atom(),
        "ParticipantType" => list(any()),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type connection_invitation_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      connection_summary() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "ConnectionTypes" => map(),
        "Id" => String.t() | atom(),
        "OtherParticipantAccountId" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type connection_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      connection_type_detail() :: %{
        "CanceledAt" => non_neg_integer(),
        "CanceledBy" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "InviterEmail" => String.t() | atom(),
        "InviterName" => String.t() | atom(),
        "OtherParticipant" => list(),
        "Status" => list(any())
      }
      
  """
  @type connection_type_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      connection_type_summary() :: %{
        "OtherParticipant" => list(),
        "Status" => list(any())
      }
      
  """
  @type connection_type_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_business_plan_item_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("ContributesToItemIds") => list(String.t() | atom()),
        optional("DueAt") => non_neg_integer(),
        optional("Keywords") => list(String.t() | atom()),
        optional("Location") => list(any()),
        optional("Owner") => String.t() | atom(),
        optional("ParentItemId") => String.t() | atom(),
        optional("Stage") => list(any()),
        optional("Status") => list(any()),
        required("Catalog") => String.t() | atom(),
        required("Detail") => any(),
        required("Name") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom(),
        required("Type") => list(any())
      }
      
  """
  @type create_business_plan_item_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_business_plan_item_response() :: %{
        "Catalog" => String.t() | atom(),
        "CompletionStatus" => list(any()),
        "ContributesToItemIds" => list(String.t() | atom()),
        "CreatedAt" => non_neg_integer(),
        "Detail" => any(),
        "DueAt" => non_neg_integer(),
        "Keywords" => list(String.t() | atom()),
        "Location" => list(any()),
        "Name" => String.t() | atom(),
        "Owner" => String.t() | atom(),
        "ParentItemId" => String.t() | atom(),
        "PlanArn" => String.t() | atom(),
        "PlanId" => String.t() | atom(),
        "PlanItemId" => String.t() | atom(),
        "Stage" => list(any()),
        "Status" => list(any()),
        "Type" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type create_business_plan_item_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_business_plan_request() :: %{
        optional("AnalysisDocument") => String.t() | atom(),
        optional("ClientToken") => String.t() | atom(),
        optional("EndedAt") => non_neg_integer(),
        optional("Tags") => list(tag()),
        required("Catalog") => String.t() | atom(),
        required("Location") => list(any()),
        required("Name") => String.t() | atom()
      }
      
  """
  @type create_business_plan_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_business_plan_response() :: %{
        "AnalysisDocument" => String.t() | atom(),
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "EndedAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "Location" => list(any()),
        "Name" => String.t() | atom(),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type create_business_plan_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_connection_invitation_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("ClientToken") => String.t() | atom(),
        required("ConnectionType") => list(any()),
        required("Email") => String.t() | atom(),
        required("Message") => String.t() | atom(),
        required("Name") => String.t() | atom(),
        required("ReceiverIdentifier") => String.t() | atom()
      }
      
  """
  @type create_connection_invitation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_connection_invitation_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "ConnectionId" => String.t() | atom(),
        "ConnectionType" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "ExpiresAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "InvitationMessage" => String.t() | atom(),
        "InviterEmail" => String.t() | atom(),
        "InviterName" => String.t() | atom(),
        "OtherParticipantIdentifier" => String.t() | atom(),
        "ParticipantType" => list(any()),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type create_connection_invitation_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_partner_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("AllianceLeadContact") => alliance_lead_contact(),
        required("Catalog") => String.t() | atom(),
        required("EmailVerificationCode") => String.t() | atom(),
        required("LegalName") => String.t() | atom(),
        required("PrimarySolutionType") => list(any())
      }
      
  """
  @type create_partner_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_partner_response() :: %{
        "AllianceLeadContact" => alliance_lead_contact(),
        "Arn" => String.t() | atom(),
        "AwsTrainingCertificationEmailDomains" => list(partner_domain()),
        "Catalog" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "LegalName" => String.t() | atom(),
        "Profile" => partner_profile()
      }
      
  """
  @type create_partner_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_business_plan_attachment_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("FileName") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom()
      }
      
  """
  @type delete_business_plan_attachment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_business_plan_attachment_response() :: %{
        "Arn" => String.t() | atom(),
        "Attachment" => attachment_summary(),
        "Catalog" => String.t() | atom(),
        "Id" => String.t() | atom()
      }
      
  """
  @type delete_business_plan_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_business_plan_item_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom(),
        required("PlanItemId") => String.t() | atom()
      }
      
  """
  @type delete_business_plan_item_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_business_plan_item_response() :: %{}
      
  """
  @type delete_business_plan_item_response() :: %{}

  @typedoc """

  ## Example:
      
      disassociate_aws_training_certification_email_domain_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("DomainName") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type disassociate_aws_training_certification_email_domain_request() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      disassociate_aws_training_certification_email_domain_response() :: %{}
      
  """
  @type disassociate_aws_training_certification_email_domain_response() :: %{}

  @typedoc """

  ## Example:
      
      disassociate_business_plan_request() :: %{
        required("AssociationResourceIdentifier") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom(),
        required("PlanItemId") => String.t() | atom()
      }
      
  """
  @type disassociate_business_plan_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      disassociate_business_plan_response() :: %{}
      
  """
  @type disassociate_business_plan_response() :: %{}

  @typedoc """

  ## Example:
      
      error_detail() :: %{
        "Locale" => [String.t() | atom()],
        "Message" => [String.t() | atom()],
        "Reason" => list(any())
      }
      
  """
  @type error_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      field_validation_error() :: %{
        "Code" => list(any()),
        "Message" => [String.t() | atom()],
        "Name" => [String.t() | atom()]
      }
      
  """
  @type field_validation_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_alliance_lead_contact_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type get_alliance_lead_contact_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_alliance_lead_contact_response() :: %{
        "AllianceLeadContact" => alliance_lead_contact(),
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "Id" => String.t() | atom()
      }
      
  """
  @type get_alliance_lead_contact_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_attachment_import_task_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom(),
        required("TaskId") => String.t() | atom()
      }
      
  """
  @type get_business_plan_attachment_import_task_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_attachment_import_task_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "EndedAt" => non_neg_integer(),
        "ErrorDetailList" => list(business_plan_error_detail()),
        "FileName" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "PlanItemId" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type get_business_plan_attachment_import_task_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_attachment_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("FileName") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom()
      }
      
  """
  @type get_business_plan_attachment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_attachment_response() :: %{
        "Arn" => String.t() | atom(),
        "Attachment" => attachment_detail(),
        "Catalog" => String.t() | atom(),
        "DownloadUrl" => String.t() | atom(),
        "Id" => String.t() | atom()
      }
      
  """
  @type get_business_plan_attachment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_item_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom(),
        required("PlanItemId") => String.t() | atom()
      }
      
  """
  @type get_business_plan_item_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_item_response() :: %{
        "Catalog" => String.t() | atom(),
        "CompletionStatus" => list(any()),
        "ContributesToItemIds" => list(String.t() | atom()),
        "CreatedAt" => non_neg_integer(),
        "Detail" => any(),
        "DueAt" => non_neg_integer(),
        "Keywords" => list(String.t() | atom()),
        "Location" => list(any()),
        "Name" => String.t() | atom(),
        "Owner" => String.t() | atom(),
        "ParentItemId" => String.t() | atom(),
        "PlanArn" => String.t() | atom(),
        "PlanId" => String.t() | atom(),
        "PlanItemId" => String.t() | atom(),
        "Stage" => list(any()),
        "Status" => list(any()),
        "Type" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type get_business_plan_item_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_item_schema_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom()
      }
      
  """
  @type get_business_plan_item_schema_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_item_schema_response() :: %{
        "Catalog" => String.t() | atom(),
        "PlanArn" => String.t() | atom(),
        "PlanId" => String.t() | atom(),
        "Schema" => any()
      }
      
  """
  @type get_business_plan_item_schema_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type get_business_plan_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_response() :: %{
        "AnalysisDocument" => String.t() | atom(),
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "EndedAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "Location" => list(any()),
        "Name" => String.t() | atom(),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type get_business_plan_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_settings_request() :: %{
        required("Catalog") => String.t() | atom()
      }
      
  """
  @type get_business_plan_settings_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_settings_response() :: %{
        "AllowAwsEngagement" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type get_business_plan_settings_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_submission_task_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom(),
        required("TaskId") => String.t() | atom()
      }
      
  """
  @type get_business_plan_submission_task_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_business_plan_submission_task_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "EndedAt" => non_neg_integer(),
        "ErrorDetailList" => list(business_plan_error_detail()),
        "Id" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type get_business_plan_submission_task_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_connection_invitation_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type get_connection_invitation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_connection_invitation_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "ConnectionId" => String.t() | atom(),
        "ConnectionType" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "ExpiresAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "InvitationMessage" => String.t() | atom(),
        "InviterEmail" => String.t() | atom(),
        "InviterName" => String.t() | atom(),
        "OtherParticipantIdentifier" => String.t() | atom(),
        "ParticipantType" => list(any()),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type get_connection_invitation_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_connection_preferences_request() :: %{
        required("Catalog") => String.t() | atom()
      }
      
  """
  @type get_connection_preferences_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_connection_preferences_response() :: %{
        "AccessType" => list(any()),
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "ExcludedParticipantIds" => list(String.t() | atom()),
        "Revision" => float(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type get_connection_preferences_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_connection_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type get_connection_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_connection_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "ConnectionTypes" => map(),
        "Id" => String.t() | atom(),
        "OtherParticipantAccountId" => String.t() | atom(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type get_connection_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_partner_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type get_partner_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_partner_response() :: %{
        "Arn" => String.t() | atom(),
        "AwsTrainingCertificationEmailDomains" => list(partner_domain()),
        "Catalog" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "LegalName" => String.t() | atom(),
        "Profile" => partner_profile()
      }
      
  """
  @type get_partner_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_profile_update_task_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type get_profile_update_task_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_profile_update_task_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "EndedAt" => non_neg_integer(),
        "ErrorDetailList" => list(error_detail()),
        "Id" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskDetails" => task_details(),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type get_profile_update_task_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_profile_visibility_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type get_profile_visibility_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_profile_visibility_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "ProfileId" => String.t() | atom(),
        "Visibility" => list(any())
      }
      
  """
  @type get_profile_visibility_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_qualifications_association_details_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type get_qualifications_association_details_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_qualifications_association_details_response() :: %{
        "Arn" => String.t() | atom(),
        "AssociatedPartners" => list(qualifications_association_partner()),
        "Catalog" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "PrimaryPartner" => qualifications_association_partner(),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type get_qualifications_association_details_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_qualifications_association_task_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type get_qualifications_association_task_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_qualifications_association_task_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "EndedAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "PrimaryPartner" => qualifications_association_partner(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type get_qualifications_association_task_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_qualifications_disassociation_task_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type get_qualifications_disassociation_task_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_qualifications_disassociation_task_response() :: %{
        "Arn" => String.t() | atom(),
        "AssociatedPartner" => qualifications_association_partner(),
        "Catalog" => String.t() | atom(),
        "EndedAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type get_qualifications_disassociation_task_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_verification_request() :: %{
        required("VerificationType") => list(any())
      }
      
  """
  @type get_verification_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_verification_response() :: %{
        "CompletedAt" => non_neg_integer(),
        "StartedAt" => non_neg_integer(),
        "VerificationResponseDetails" => list(),
        "VerificationStatus" => list(any()),
        "VerificationStatusReason" => String.t() | atom(),
        "VerificationType" => list(any())
      }
      
  """
  @type get_verification_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      headquarters() :: %{
        "CountryCode" => String.t() | atom(),
        "SubdivisionCode" => String.t() | atom()
      }
      
  """
  @type headquarters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      internal_server_exception() :: %{
        "Message" => [String.t() | atom()]
      }
      
  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plan_associations_request() :: %{
        optional("AssociationResourceIdentifier") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("PlanIdentifier") => String.t() | atom(),
        required("Catalog") => String.t() | atom()
      }
      
  """
  @type list_business_plan_associations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plan_associations_response() :: %{
        "Associations" => list(association_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_business_plan_associations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plan_attachment_import_tasks_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom()
      }
      
  """
  @type list_business_plan_attachment_import_tasks_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plan_attachment_import_tasks_response() :: %{
        "NextToken" => String.t() | atom(),
        "Tasks" => list(business_plan_attachment_import_task())
      }
      
  """
  @type list_business_plan_attachment_import_tasks_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plan_attachments_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("PlanItemId") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom()
      }
      
  """
  @type list_business_plan_attachments_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plan_attachments_response() :: %{
        "AttachmentSummaryList" => list(attachment_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_business_plan_attachments_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plan_history_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("PlanItemId") => String.t() | atom(),
        optional("Scope") => list(any()),
        optional("Type") => list(any()),
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom()
      }
      
  """
  @type list_business_plan_history_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plan_history_response() :: %{
        "Entries" => list(business_plan_history_entry()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_business_plan_history_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plan_items_request() :: %{
        optional("ContributionByItemId") => String.t() | atom(),
        optional("ContributionToItemId") => String.t() | atom(),
        optional("Location") => list(any()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("ParentItemId") => String.t() | atom(),
        optional("PlanIdentifier") => String.t() | atom(),
        optional("Status") => list(any()),
        optional("Type") => list(any()),
        required("Catalog") => String.t() | atom()
      }
      
  """
  @type list_business_plan_items_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plan_items_response() :: %{
        "BusinessPlanItemSummaryList" => list(business_plan_item_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_business_plan_items_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plan_submission_tasks_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom()
      }
      
  """
  @type list_business_plan_submission_tasks_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plan_submission_tasks_response() :: %{
        "NextToken" => String.t() | atom(),
        "Tasks" => list(business_plan_submission_task())
      }
      
  """
  @type list_business_plan_submission_tasks_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plans_request() :: %{
        optional("EndedAfter") => non_neg_integer(),
        optional("EndedBefore") => non_neg_integer(),
        optional("Location") => list(any()),
        optional("MaxResults") => integer(),
        optional("Name") => String.t() | atom(),
        optional("NextToken") => String.t() | atom(),
        optional("Status") => list(any()),
        required("Catalog") => String.t() | atom()
      }
      
  """
  @type list_business_plans_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_plans_response() :: %{
        "BusinessPlanSummaryList" => list(business_plan_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_business_plans_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_connection_invitations_request() :: %{
        optional("ConnectionType") => list(any()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("OtherParticipantIdentifiers") => list(String.t() | atom()),
        optional("ParticipantType") => list(any()),
        optional("Status") => list(any()),
        required("Catalog") => String.t() | atom()
      }
      
  """
  @type list_connection_invitations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_connection_invitations_response() :: %{
        "ConnectionInvitationSummaries" => list(connection_invitation_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_connection_invitations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_connections_request() :: %{
        optional("ConnectionType") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("OtherParticipantIdentifiers") => list(String.t() | atom()),
        required("Catalog") => String.t() | atom()
      }
      
  """
  @type list_connections_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_connections_response() :: %{
        "ConnectionSummaries" => list(connection_summary()),
        "NextToken" => String.t() | atom()
      }
      
  """
  @type list_connections_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_partners_request() :: %{
        optional("NextToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom()
      }
      
  """
  @type list_partners_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_partners_response() :: %{
        "NextToken" => String.t() | atom(),
        "PartnerSummaryList" => list(partner_summary())
      }
      
  """
  @type list_partners_response() :: %{(String.t() | atom()) => any()}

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
        "ResourceArn" => String.t() | atom(),
        "Tags" => list(tag())
      }
      
  """
  @type list_tags_for_resource_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      localized_content() :: %{
        "Description" => String.t() | atom(),
        "DisplayName" => String.t() | atom(),
        "Locale" => String.t() | atom(),
        "LogoUrl" => String.t() | atom(),
        "WebsiteUrl" => String.t() | atom()
      }
      
  """
  @type localized_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      partner_domain() :: %{
        "DomainName" => String.t() | atom(),
        "RegisteredAt" => non_neg_integer()
      }
      
  """
  @type partner_domain() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      partner_profile() :: %{
        "Description" => String.t() | atom(),
        "DisplayName" => String.t() | atom(),
        "Headquarters" => headquarters(),
        "IndustrySegments" => list(list(any())()),
        "LocalizedContents" => list(localized_content()),
        "LogoUrl" => String.t() | atom(),
        "PrimarySolutionType" => list(any()),
        "ProfileId" => String.t() | atom(),
        "TranslationSourceLocale" => String.t() | atom(),
        "WebsiteUrl" => String.t() | atom()
      }
      
  """
  @type partner_profile() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      partner_profile_summary() :: %{
        "Id" => String.t() | atom(),
        "Name" => String.t() | atom()
      }
      
  """
  @type partner_profile_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      partner_summary() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "LegalName" => String.t() | atom()
      }
      
  """
  @type partner_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_alliance_lead_contact_request() :: %{
        optional("EmailVerificationCode") => String.t() | atom(),
        required("AllianceLeadContact") => alliance_lead_contact(),
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type put_alliance_lead_contact_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_alliance_lead_contact_response() :: %{
        "AllianceLeadContact" => alliance_lead_contact(),
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "Id" => String.t() | atom()
      }
      
  """
  @type put_alliance_lead_contact_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_business_plan_settings_request() :: %{
        optional("AllowAwsEngagement") => list(any()),
        optional("ClientToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom()
      }
      
  """
  @type put_business_plan_settings_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_business_plan_settings_response() :: %{
        "AllowAwsEngagement" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type put_business_plan_settings_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_profile_visibility_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom(),
        required("Visibility") => list(any())
      }
      
  """
  @type put_profile_visibility_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_profile_visibility_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "ProfileId" => String.t() | atom(),
        "Visibility" => list(any())
      }
      
  """
  @type put_profile_visibility_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      qualifications_association_partner() :: %{
        "AccountId" => String.t() | atom(),
        "ProfileId" => String.t() | atom()
      }
      
  """
  @type qualifications_association_partner() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      registrant_verification_details() :: %{}
      
  """
  @type registrant_verification_details() :: %{}

  @typedoc """

  ## Example:
      
      registrant_verification_response() :: %{
        "CompletionUrl" => String.t() | atom(),
        "CompletionUrlExpiresAt" => non_neg_integer()
      }
      
  """
  @type registrant_verification_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      reject_connection_invitation_request() :: %{
        optional("Reason") => [String.t() | atom()],
        required("Catalog") => String.t() | atom(),
        required("ClientToken") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type reject_connection_invitation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      reject_connection_invitation_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "ConnectionId" => String.t() | atom(),
        "ConnectionType" => list(any()),
        "CreatedAt" => non_neg_integer(),
        "ExpiresAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "InvitationMessage" => String.t() | atom(),
        "InviterEmail" => String.t() | atom(),
        "InviterName" => String.t() | atom(),
        "OtherParticipantIdentifier" => String.t() | atom(),
        "ParticipantType" => list(any()),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type reject_connection_invitation_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_not_found_exception() :: %{
        "Message" => [String.t() | atom()],
        "Reason" => list(any())
      }
      
  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      seller_profile_summary() :: %{
        "Id" => String.t() | atom(),
        "Name" => String.t() | atom()
      }
      
  """
  @type seller_profile_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      send_email_verification_code_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("Email") => String.t() | atom()
      }
      
  """
  @type send_email_verification_code_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      send_email_verification_code_response() :: %{}
      
  """
  @type send_email_verification_code_response() :: %{}

  @typedoc """

  ## Example:
      
      service_quota_exceeded_exception() :: %{
        "Message" => [String.t() | atom()],
        "Reason" => list(any())
      }
      
  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_business_plan_attachment_import_task_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("PlanItemId") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("FileUrl") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom()
      }
      
  """
  @type start_business_plan_attachment_import_task_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_business_plan_attachment_import_task_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "EndedAt" => non_neg_integer(),
        "ErrorDetailList" => list(business_plan_error_detail()),
        "FileName" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "PlanItemId" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type start_business_plan_attachment_import_task_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_business_plan_submission_task_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom()
      }
      
  """
  @type start_business_plan_submission_task_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_business_plan_submission_task_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "EndedAt" => non_neg_integer(),
        "ErrorDetailList" => list(business_plan_error_detail()),
        "Id" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type start_business_plan_submission_task_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_profile_update_task_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom(),
        required("TaskDetails") => task_details()
      }
      
  """
  @type start_profile_update_task_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_profile_update_task_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "EndedAt" => non_neg_integer(),
        "ErrorDetailList" => list(error_detail()),
        "Id" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskDetails" => task_details(),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type start_profile_update_task_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_qualifications_association_task_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom(),
        required("PrimaryPartner") => qualifications_association_partner()
      }
      
  """
  @type start_qualifications_association_task_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_qualifications_association_task_response() :: %{
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "PrimaryPartner" => qualifications_association_partner(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type start_qualifications_association_task_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_qualifications_disassociation_task_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        required("AssociatedPartner") => qualifications_association_partner(),
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type start_qualifications_disassociation_task_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_qualifications_disassociation_task_response() :: %{
        "Arn" => String.t() | atom(),
        "AssociatedPartner" => qualifications_association_partner(),
        "Catalog" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => list(any()),
        "TaskId" => String.t() | atom()
      }
      
  """
  @type start_qualifications_disassociation_task_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_verification_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("VerificationDetails") => list()
      }
      
  """
  @type start_verification_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_verification_response() :: %{
        "CompletedAt" => non_neg_integer(),
        "StartedAt" => non_neg_integer(),
        "VerificationResponseDetails" => list(),
        "VerificationStatus" => list(any()),
        "VerificationStatusReason" => String.t() | atom(),
        "VerificationType" => list(any())
      }
      
  """
  @type start_verification_response() :: %{(String.t() | atom()) => any()}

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
      
      tag_resource_request() :: %{
        required("ResourceArn") => String.t() | atom(),
        required("Tags") => list(tag())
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
      
      task_details() :: %{
        "Description" => String.t() | atom(),
        "DisplayName" => String.t() | atom(),
        "Headquarters" => headquarters(),
        "IndustrySegments" => list(list(any())()),
        "LocalizedContents" => list(localized_content()),
        "LogoUrl" => String.t() | atom(),
        "PrimarySolutionType" => list(any()),
        "TranslationSourceLocale" => String.t() | atom(),
        "WebsiteUrl" => String.t() | atom()
      }
      
  """
  @type task_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      throttling_exception() :: %{
        "Message" => [String.t() | atom()],
        "QuotaCode" => [String.t() | atom()],
        "ServiceCode" => [String.t() | atom()]
      }
      
  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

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
      
      untag_resource_response() :: %{}
      
  """
  @type untag_resource_response() :: %{}

  @typedoc """

  ## Example:
      
      update_business_plan_item_request() :: %{
        optional("ContributesToItemIds") => list(String.t() | atom()),
        optional("Detail") => any(),
        optional("DueAt") => non_neg_integer(),
        optional("Keywords") => list(String.t() | atom()),
        optional("Location") => list(any()),
        optional("Owner") => String.t() | atom(),
        optional("ParentItemId") => String.t() | atom(),
        optional("Stage") => list(any()),
        optional("Status") => list(any()),
        optional("Type") => list(any()),
        required("Catalog") => String.t() | atom(),
        required("Name") => String.t() | atom(),
        required("PlanIdentifier") => String.t() | atom(),
        required("PlanItemId") => String.t() | atom()
      }
      
  """
  @type update_business_plan_item_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_business_plan_item_response() :: %{
        "Catalog" => String.t() | atom(),
        "CompletionStatus" => list(any()),
        "ContributesToItemIds" => list(String.t() | atom()),
        "CreatedAt" => non_neg_integer(),
        "Detail" => any(),
        "DueAt" => non_neg_integer(),
        "Keywords" => list(String.t() | atom()),
        "Location" => list(any()),
        "Name" => String.t() | atom(),
        "Owner" => String.t() | atom(),
        "ParentItemId" => String.t() | atom(),
        "PlanArn" => String.t() | atom(),
        "PlanId" => String.t() | atom(),
        "PlanItemId" => String.t() | atom(),
        "Stage" => list(any()),
        "Status" => list(any()),
        "Type" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type update_business_plan_item_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_business_plan_request() :: %{
        optional("AnalysisDocument") => String.t() | atom(),
        optional("EndedAt") => non_neg_integer(),
        optional("Location") => list(any()),
        optional("Name") => String.t() | atom(),
        required("Catalog") => String.t() | atom(),
        required("Identifier") => String.t() | atom()
      }
      
  """
  @type update_business_plan_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_business_plan_response() :: %{
        "AnalysisDocument" => String.t() | atom(),
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "CreatedAt" => non_neg_integer(),
        "EndedAt" => non_neg_integer(),
        "Id" => String.t() | atom(),
        "Location" => list(any()),
        "Name" => String.t() | atom(),
        "Status" => list(any()),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type update_business_plan_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_connection_preferences_request() :: %{
        optional("ExcludedParticipantIdentifiers") => list(String.t() | atom()),
        required("AccessType") => list(any()),
        required("Catalog") => String.t() | atom(),
        required("Revision") => float()
      }
      
  """
  @type update_connection_preferences_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_connection_preferences_response() :: %{
        "AccessType" => list(any()),
        "Arn" => String.t() | atom(),
        "Catalog" => String.t() | atom(),
        "ExcludedParticipantIds" => list(String.t() | atom()),
        "Revision" => float(),
        "UpdatedAt" => non_neg_integer()
      }
      
  """
  @type update_connection_preferences_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validation_exception() :: %{
        "ErrorDetails" => list(list()),
        "Message" => [String.t() | atom()],
        "Reason" => list(any())
      }
      
  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @type accept_connection_invitation_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type associate_aws_training_certification_email_domain_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | conflict_exception()
          | access_denied_exception()

  @type associate_business_plan_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type cancel_business_plan_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type cancel_business_plan_submission_task_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type cancel_connection_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type cancel_connection_invitation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type cancel_profile_update_task_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_business_plan_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_business_plan_item_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_connection_invitation_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_partner_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_business_plan_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_business_plan_item_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disassociate_aws_training_certification_email_domain_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disassociate_business_plan_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_alliance_lead_contact_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_business_plan_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_business_plan_attachment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_business_plan_attachment_import_task_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_business_plan_item_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_business_plan_item_schema_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_business_plan_settings_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_business_plan_submission_task_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_connection_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_connection_invitation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_connection_preferences_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_partner_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_profile_update_task_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_profile_visibility_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_qualifications_association_details_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_qualifications_association_task_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_qualifications_disassociation_task_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_verification_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_business_plan_associations_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_business_plan_attachment_import_tasks_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_business_plan_attachments_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_business_plan_history_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_business_plan_items_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_business_plan_submission_tasks_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_business_plans_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_connection_invitations_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_connections_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_partners_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_tags_for_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type put_alliance_lead_contact_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type put_business_plan_settings_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type put_profile_visibility_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type reject_connection_invitation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type send_email_verification_code_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type start_business_plan_attachment_import_task_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_business_plan_submission_task_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_profile_update_task_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_qualifications_association_task_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_qualifications_disassociation_task_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_verification_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type tag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type untag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_business_plan_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_business_plan_item_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_connection_preferences_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2025-04-04",
      content_type: "application/x-amz-json-1.0",
      credential_scope: nil,
      endpoint_prefix: "partnercentral-account",
      global?: false,
      hostname: nil,
      protocol: "json",
      service_id: "PartnerCentral Account",
      signature_version: "v4",
      signing_name: "partnercentral-account",
      target_prefix: "PartnerCentralAccount"
    }
  end

  @doc """
  Accepts a connection invitation from another partner, establishing a formal
  partnership connection between the two parties.
  """
  @spec accept_connection_invitation(map(), accept_connection_invitation_request(), list()) ::
          {:ok, accept_connection_invitation_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, accept_connection_invitation_errors()}
  def accept_connection_invitation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AcceptConnectionInvitation", input, options)
  end

  @doc """
  Associates an email domain with AWS training and certification for the partner
  account, enabling automatic verification of employee certifications.
  """
  @spec associate_aws_training_certification_email_domain(
          map(),
          associate_aws_training_certification_email_domain_request(),
          list()
        ) ::
          {:ok, associate_aws_training_certification_email_domain_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_aws_training_certification_email_domain_errors()}
  def associate_aws_training_certification_email_domain(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(
      client,
      meta,
      "AssociateAwsTrainingCertificationEmailDomain",
      input,
      options
    )
  end

  @doc """
  Links an item in a business plan to an opportunity or a campaign in AWS Partner
  Central.

  If the link already exists, the request succeeds without changing anything. You
  can link items in a plan of any status, and each item can have up to 20
  associations.
  """
  @spec associate_business_plan(map(), associate_business_plan_request(), list()) ::
          {:ok, associate_business_plan_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_business_plan_errors()}
  def associate_business_plan(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AssociateBusinessPlan", input, options)
  end

  @doc """
  Cancels a business plan in `DRAFT`, `IN_REVIEW`, or `ACTIVE` status and returns
  the canceled plan.

  You can't undo this action. Canceling an `IN_REVIEW` plan also cancels its open
  submission task.
  """
  @spec cancel_business_plan(map(), cancel_business_plan_request(), list()) ::
          {:ok, cancel_business_plan_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_business_plan_errors()}
  def cancel_business_plan(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CancelBusinessPlan", input, options)
  end

  @doc """
  Cancels the open submission task of a business plan, which withdraws the plan
  from review.

  The task status changes to `CANCELED`, and the plan returns from `IN_REVIEW` to
  `DRAFT` status. You can cancel only the plan's most recent submission task, and
  only while its status is `IN_PROGRESS`.
  """
  @spec cancel_business_plan_submission_task(
          map(),
          cancel_business_plan_submission_task_request(),
          list()
        ) ::
          {:ok, cancel_business_plan_submission_task_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_business_plan_submission_task_errors()}
  def cancel_business_plan_submission_task(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CancelBusinessPlanSubmissionTask", input, options)
  end

  @doc """
  Cancels an existing connection between partners, terminating the partnership
  relationship.
  """
  @spec cancel_connection(map(), cancel_connection_request(), list()) ::
          {:ok, cancel_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_connection_errors()}
  def cancel_connection(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CancelConnection", input, options)
  end

  @doc """
  Cancels a pending connection invitation before it has been accepted or rejected.
  """
  @spec cancel_connection_invitation(map(), cancel_connection_invitation_request(), list()) ::
          {:ok, cancel_connection_invitation_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_connection_invitation_errors()}
  def cancel_connection_invitation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CancelConnectionInvitation", input, options)
  end

  @doc """
  Cancels an in-progress profile update task, stopping any pending changes to the
  partner profile.
  """
  @spec cancel_profile_update_task(map(), cancel_profile_update_task_request(), list()) ::
          {:ok, cancel_profile_update_task_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_profile_update_task_errors()}
  def cancel_profile_update_task(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CancelProfileUpdateTask", input, options)
  end

  @doc """
  Creates a business plan in `DRAFT` status.

  The UTC calendar year of `EndedAt` is the plan year, and it must be the current
  year or the next year. Plan names must be unique in your account for each
  catalog. If you don't provide an `AnalysisDocument`, the plan starts with a
  narrative template.

  The *Rate of business plans per account per year* quota limits how many business
  plans you can create each year. For more information, see [Quotas for the AWS Partner Central Account
  API](https://docs.aws.amazon.com/partner-central/latest/developer-guide/account-quotas.html).
  For more information about business plans, see [Working with business plans](https://docs.aws.amazon.com/partner-central/latest/developer-guide/working-with-business-plans-api.html)
  in the *AWS Partner Central Developer Guide*.
  """
  @spec create_business_plan(map(), create_business_plan_request(), list()) ::
          {:ok, create_business_plan_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_business_plan_errors()}
  def create_business_plan(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateBusinessPlan", input, options)
  end

  @doc """
  Creates an item in a business plan.

  An item is a goal, key performance indicator (KPI), initiative, or activity. The
  plan must be in `DRAFT` or `ACTIVE` status.

  The item's `Detail` must follow the plan's item schema. To get the schema, call
  `GetBusinessPlanItemSchema`. The *Items per business plan* quota limits how many
  items a plan can contain. For more information, see [Quotas for the AWS Partner Central Account
  API](https://docs.aws.amazon.com/partner-central/latest/developer-guide/account-quotas.html).
  """
  @spec create_business_plan_item(map(), create_business_plan_item_request(), list()) ::
          {:ok, create_business_plan_item_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_business_plan_item_errors()}
  def create_business_plan_item(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateBusinessPlanItem", input, options)
  end

  @doc """
  Creates a new connection invitation to establish a partnership with another
  organization.
  """
  @spec create_connection_invitation(map(), create_connection_invitation_request(), list()) ::
          {:ok, create_connection_invitation_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_connection_invitation_errors()}
  def create_connection_invitation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateConnectionInvitation", input, options)
  end

  @doc """
  Creates a new partner account in the AWS Partner Network with the specified
  details and configuration.
  """
  @spec create_partner(map(), create_partner_request(), list()) ::
          {:ok, create_partner_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_partner_errors()}
  def create_partner(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreatePartner", input, options)
  end

  @doc """
  Deletes an attachment from a business plan and returns the details of the
  deleted attachment.

  The plan must be in `DRAFT` or `ACTIVE` status. You can't delete an attachment
  while an attachment import task for it is in progress.
  """
  @spec delete_business_plan_attachment(map(), delete_business_plan_attachment_request(), list()) ::
          {:ok, delete_business_plan_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_business_plan_attachment_errors()}
  def delete_business_plan_attachment(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteBusinessPlanAttachment", input, options)
  end

  @doc """
  Permanently deletes an item from a business plan.

  The plan must be in `DRAFT` status.

  Before you delete an item, remove its child activities, contribution links, and
  associations.

  To stop working on an item without deleting it, call `UpdateBusinessPlanItem`
  and set its `Status` to `DROPPED`.
  """
  @spec delete_business_plan_item(map(), delete_business_plan_item_request(), list()) ::
          {:ok, delete_business_plan_item_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_business_plan_item_errors()}
  def delete_business_plan_item(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteBusinessPlanItem", input, options)
  end

  @doc """
  Removes the association between an email domain and AWS training and
  certification for the partner account.
  """
  @spec disassociate_aws_training_certification_email_domain(
          map(),
          disassociate_aws_training_certification_email_domain_request(),
          list()
        ) ::
          {:ok, disassociate_aws_training_certification_email_domain_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_aws_training_certification_email_domain_errors()}
  def disassociate_aws_training_certification_email_domain(
        %Client{} = client,
        input,
        options \\ []
      ) do
    meta =
      metadata()

    Request.request_post(
      client,
      meta,
      "DisassociateAwsTrainingCertificationEmailDomain",
      input,
      options
    )
  end

  @doc """
  Removes the link between an item in a business plan and an opportunity or a
  campaign.

  If the link doesn't exist, the request succeeds without changing anything.
  """
  @spec disassociate_business_plan(map(), disassociate_business_plan_request(), list()) ::
          {:ok, disassociate_business_plan_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_business_plan_errors()}
  def disassociate_business_plan(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DisassociateBusinessPlan", input, options)
  end

  @doc """
  Retrieves the alliance lead contact information for a partner account.
  """
  @spec get_alliance_lead_contact(map(), get_alliance_lead_contact_request(), list()) ::
          {:ok, get_alliance_lead_contact_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_alliance_lead_contact_errors()}
  def get_alliance_lead_contact(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetAllianceLeadContact", input, options)
  end

  @doc """
  Returns the details of a business plan.

  To get the plan's items, attachments, and change history, call
  `ListBusinessPlanItems`, `ListBusinessPlanAttachments`, and
  `ListBusinessPlanHistory`.
  """
  @spec get_business_plan(map(), get_business_plan_request(), list()) ::
          {:ok, get_business_plan_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_business_plan_errors()}
  def get_business_plan(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetBusinessPlan", input, options)
  end

  @doc """
  Returns the details of an attachment in a business plan and a presigned URL that
  you can use to download the file.

  You can get an attachment only after its attachment import task succeeds.
  """
  @spec get_business_plan_attachment(map(), get_business_plan_attachment_request(), list()) ::
          {:ok, get_business_plan_attachment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_business_plan_attachment_errors()}
  def get_business_plan_attachment(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetBusinessPlanAttachment", input, options)
  end

  @doc """
  Returns the details of an attachment import task.

  If the task status is `FAILED`, `ErrorDetailList` describes why the file wasn't
  attached.
  """
  @spec get_business_plan_attachment_import_task(
          map(),
          get_business_plan_attachment_import_task_request(),
          list()
        ) ::
          {:ok, get_business_plan_attachment_import_task_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_business_plan_attachment_import_task_errors()}
  def get_business_plan_attachment_import_task(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetBusinessPlanAttachmentImportTask", input, options)
  end

  @doc """
  Returns the details of an item in a business plan, including its `Detail`.

  You can get the items of a plan in any status.
  """
  @spec get_business_plan_item(map(), get_business_plan_item_request(), list()) ::
          {:ok, get_business_plan_item_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_business_plan_item_errors()}
  def get_business_plan_item(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetBusinessPlanItem", input, options)
  end

  @doc """
  Returns the JSON Schema (draft-07) that the items of a business plan must
  follow.

  Use the schema to build the `Detail` of each item. A plan keeps the schema that
  it was created with.
  """
  @spec get_business_plan_item_schema(map(), get_business_plan_item_schema_request(), list()) ::
          {:ok, get_business_plan_item_schema_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_business_plan_item_schema_errors()}
  def get_business_plan_item_schema(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetBusinessPlanItemSchema", input, options)
  end

  @doc """
  Returns your business plan settings for a catalog, including whether you allow
  AWS to make changes to your business plans.

  If you have never turned on AWS engagement in the catalog, `AllowAwsEngagement`
  is `DISABLED`.
  """
  @spec get_business_plan_settings(map(), get_business_plan_settings_request(), list()) ::
          {:ok, get_business_plan_settings_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_business_plan_settings_errors()}
  def get_business_plan_settings(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetBusinessPlanSettings", input, options)
  end

  @doc """
  Returns the details of a submission task.

  When AWS approves the plan, the task status is `SUCCEEDED` and the plan status
  is `ACTIVE`. When AWS asks for changes, the task status is `FAILED`,
  `ErrorDetailList` contains the reason `REWORK_NEEDED`, and the plan returns to
  `DRAFT` status.
  """
  @spec get_business_plan_submission_task(
          map(),
          get_business_plan_submission_task_request(),
          list()
        ) ::
          {:ok, get_business_plan_submission_task_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_business_plan_submission_task_errors()}
  def get_business_plan_submission_task(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetBusinessPlanSubmissionTask", input, options)
  end

  @doc """
  Retrieves detailed information about a specific connection between partners.
  """
  @spec get_connection(map(), get_connection_request(), list()) ::
          {:ok, get_connection_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_connection_errors()}
  def get_connection(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetConnection", input, options)
  end

  @doc """
  Retrieves detailed information about a specific connection invitation.
  """
  @spec get_connection_invitation(map(), get_connection_invitation_request(), list()) ::
          {:ok, get_connection_invitation_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_connection_invitation_errors()}
  def get_connection_invitation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetConnectionInvitation", input, options)
  end

  @doc """
  Retrieves the connection preferences for a partner account, including access
  settings and exclusions.
  """
  @spec get_connection_preferences(map(), get_connection_preferences_request(), list()) ::
          {:ok, get_connection_preferences_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_connection_preferences_errors()}
  def get_connection_preferences(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetConnectionPreferences", input, options)
  end

  @doc """
  Retrieves detailed information about a specific partner account.
  """
  @spec get_partner(map(), get_partner_request(), list()) ::
          {:ok, get_partner_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_partner_errors()}
  def get_partner(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetPartner", input, options)
  end

  @doc """
  Retrieves information about a specific profile update task.
  """
  @spec get_profile_update_task(map(), get_profile_update_task_request(), list()) ::
          {:ok, get_profile_update_task_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_profile_update_task_errors()}
  def get_profile_update_task(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetProfileUpdateTask", input, options)
  end

  @doc """
  Retrieves the visibility settings for a partner profile, determining who can see
  the profile information.
  """
  @spec get_profile_visibility(map(), get_profile_visibility_request(), list()) ::
          {:ok, get_profile_visibility_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_profile_visibility_errors()}
  def get_profile_visibility(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetProfileVisibility", input, options)
  end

  @doc """
  Returns your current qualifications association status, the primary partner, and
  the full list of partners associated under the primary partner.
  """
  @spec get_qualifications_association_details(
          map(),
          get_qualifications_association_details_request(),
          list()
        ) ::
          {:ok, get_qualifications_association_details_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_qualifications_association_details_errors()}
  def get_qualifications_association_details(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetQualificationsAssociationDetails", input, options)
  end

  @doc """
  Retrieves the status and details of the most recent qualifications association
  task for your partner account.

  Use this operation to poll the progress of an association task initiated by
  `StartQualificationsAssociationTask`.
  """
  @spec get_qualifications_association_task(
          map(),
          get_qualifications_association_task_request(),
          list()
        ) ::
          {:ok, get_qualifications_association_task_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_qualifications_association_task_errors()}
  def get_qualifications_association_task(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetQualificationsAssociationTask", input, options)
  end

  @doc """
  Retrieves the status and details of the most recent qualifications
  disassociation task for your partner account.

  Use this operation to poll the progress of a disassociation task initiated by
  `StartQualificationsDisassociationTask`.
  """
  @spec get_qualifications_disassociation_task(
          map(),
          get_qualifications_disassociation_task_request(),
          list()
        ) ::
          {:ok, get_qualifications_disassociation_task_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_qualifications_disassociation_task_errors()}
  def get_qualifications_disassociation_task(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetQualificationsDisassociationTask", input, options)
  end

  @doc """
  Retrieves the current status and details of a verification process for a partner
  account.

  This operation allows partners to check the progress and results of business or
  registrant verification processes.
  """
  @spec get_verification(map(), get_verification_request(), list()) ::
          {:ok, get_verification_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_verification_errors()}
  def get_verification(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetVerification", input, options)
  end

  @doc """
  Lists the associations between your business plan items and opportunities or
  campaigns, newest first.

  To narrow the results, filter by plan, by associated resource, or by both.
  Without filters, the operation lists the associations of all your plans in the
  catalog. If the response includes `NextToken`, call the operation again with
  that token to get the next page.
  """
  @spec list_business_plan_associations(map(), list_business_plan_associations_request(), list()) ::
          {:ok, list_business_plan_associations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_business_plan_associations_errors()}
  def list_business_plan_associations(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListBusinessPlanAssociations", input, options)
  end

  @doc """
  Lists the attachment import tasks of a business plan, newest first.

  If the response includes `NextToken`, call the operation again with that token
  to get the next page.
  """
  @spec list_business_plan_attachment_import_tasks(
          map(),
          list_business_plan_attachment_import_tasks_request(),
          list()
        ) ::
          {:ok, list_business_plan_attachment_import_tasks_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_business_plan_attachment_import_tasks_errors()}
  def list_business_plan_attachment_import_tasks(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListBusinessPlanAttachmentImportTasks", input, options)
  end

  @doc """
  Lists the attachments of a business plan in file name order.

  The list includes only attachments whose import task succeeded.

  A page can contain fewer results than `MaxResults`, or none, while more results
  remain. If the response includes `NextToken`, call the operation again with that
  token to get the next page. To download a file, call
  `GetBusinessPlanAttachment`.
  """
  @spec list_business_plan_attachments(map(), list_business_plan_attachments_request(), list()) ::
          {:ok, list_business_plan_attachments_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_business_plan_attachments_errors()}
  def list_business_plan_attachments(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListBusinessPlanAttachments", input, options)
  end

  @doc """
  Lists the change history of a business plan and its items, newest first.

  Each entry lists the attributes that one change modified, and whether you or AWS
  made the change. If the response includes `NextToken`, call the operation again
  with that token to get the next page.
  """
  @spec list_business_plan_history(map(), list_business_plan_history_request(), list()) ::
          {:ok, list_business_plan_history_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_business_plan_history_errors()}
  def list_business_plan_history(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListBusinessPlanHistory", input, options)
  end

  @doc """
  Lists business plan items, most recently updated first.

  To list the items of one plan, provide `PlanIdentifier`. If you don't, the
  operation lists the items of all your plans in the catalog. If the response
  includes `NextToken`, call the operation again with that token to get the next
  page.

  The filters match item fields such as `Type` and `Status`, not the fields in an
  item's `Detail`. Use `ParentItemId` to list an initiative's activities,
  `ContributionByItemId` to list the goals and key performance indicators (KPIs)
  that an item contributes to, and `ContributionToItemId` to list the items that
  contribute to a goal or KPI.
  """
  @spec list_business_plan_items(map(), list_business_plan_items_request(), list()) ::
          {:ok, list_business_plan_items_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_business_plan_items_errors()}
  def list_business_plan_items(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListBusinessPlanItems", input, options)
  end

  @doc """
  Lists the submission tasks of a business plan, newest first.

  The list includes every time that the plan was submitted for review. If the
  response includes `NextToken`, call the operation again with that token to get
  the next page.
  """
  @spec list_business_plan_submission_tasks(
          map(),
          list_business_plan_submission_tasks_request(),
          list()
        ) ::
          {:ok, list_business_plan_submission_tasks_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_business_plan_submission_tasks_errors()}
  def list_business_plan_submission_tasks(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListBusinessPlanSubmissionTasks", input, options)
  end

  @doc """
  Lists your business plans in a catalog, most recently updated first.

  You can filter the results by status, name, location, and end date. If the
  response includes `NextToken`, call the operation again with that token to get
  the next page.
  """
  @spec list_business_plans(map(), list_business_plans_request(), list()) ::
          {:ok, list_business_plans_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_business_plans_errors()}
  def list_business_plans(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListBusinessPlans", input, options)
  end

  @doc """
  Lists connection invitations for the partner account, with optional filtering by
  status, type, and other criteria.
  """
  @spec list_connection_invitations(map(), list_connection_invitations_request(), list()) ::
          {:ok, list_connection_invitations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_connection_invitations_errors()}
  def list_connection_invitations(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListConnectionInvitations", input, options)
  end

  @doc """
  Lists active connections for the partner account, with optional filtering by
  connection type and participant.
  """
  @spec list_connections(map(), list_connections_request(), list()) ::
          {:ok, list_connections_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_connections_errors()}
  def list_connections(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListConnections", input, options)
  end

  @doc """
  Lists partner accounts in the catalog, providing a summary view of all partners.
  """
  @spec list_partners(map(), list_partners_request(), list()) ::
          {:ok, list_partners_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_partners_errors()}
  def list_partners(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListPartners", input, options)
  end

  @doc """
  Lists all tags associated with a specific AWS Partner Central Account resource.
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
  Creates or updates the alliance lead contact information for a partner account.
  """
  @spec put_alliance_lead_contact(map(), put_alliance_lead_contact_request(), list()) ::
          {:ok, put_alliance_lead_contact_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_alliance_lead_contact_errors()}
  def put_alliance_lead_contact(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutAllianceLeadContact", input, options)
  end

  @doc """
  Updates your business plan settings for a catalog.

  To allow AWS to make changes to your business plans in the catalog, set
  `AllowAwsEngagement` to `ENABLED`. To stop allowing changes, set it to
  `DISABLED`. The setting doesn't affect AWS access to view your plans.

  AWS can make changes only when your account also has the
  `AWSServiceRoleForPartnerCentralAccount` service-linked role. This operation
  doesn't create the role. For more information, see [Managing service-linked roles for business
  plans](https://docs.aws.amazon.com/partner-central/latest/getting-started/using-roles-for-partner-central-account.html)
  in the *AWS Partner Central Getting Started Guide*.
  """
  @spec put_business_plan_settings(map(), put_business_plan_settings_request(), list()) ::
          {:ok, put_business_plan_settings_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_business_plan_settings_errors()}
  def put_business_plan_settings(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutBusinessPlanSettings", input, options)
  end

  @doc """
  Sets the visibility level for a partner profile, controlling who can view the
  profile information.
  """
  @spec put_profile_visibility(map(), put_profile_visibility_request(), list()) ::
          {:ok, put_profile_visibility_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_profile_visibility_errors()}
  def put_profile_visibility(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutProfileVisibility", input, options)
  end

  @doc """
  Rejects a connection invitation from another partner, declining the partnership
  request.
  """
  @spec reject_connection_invitation(map(), reject_connection_invitation_request(), list()) ::
          {:ok, reject_connection_invitation_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, reject_connection_invitation_errors()}
  def reject_connection_invitation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RejectConnectionInvitation", input, options)
  end

  @doc """
  Sends an email verification code to the specified email address for account
  verification purposes.
  """
  @spec send_email_verification_code(map(), send_email_verification_code_request(), list()) ::
          {:ok, send_email_verification_code_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, send_email_verification_code_errors()}
  def send_email_verification_code(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "SendEmailVerificationCode", input, options)
  end

  @doc """
  Starts a task that attaches a file to a business plan.

  In `FileUrl`, provide an HTTPS URL for the file. The plan must be in `DRAFT` or
  `ACTIVE` status.

  The attachment's file name is the last segment of the URL path. If the plan
  already has an attachment with that name, the new file replaces it. To check
  whether the file was attached, call `GetBusinessPlanAttachmentImportTask`. The
  *Attachments per business plan* quota limits how many attachments a plan can
  contain, including imports in progress. For more information, see [Quotas for the AWS Partner Central Account
  API](https://docs.aws.amazon.com/partner-central/latest/developer-guide/account-quotas.html).
  """
  @spec start_business_plan_attachment_import_task(
          map(),
          start_business_plan_attachment_import_task_request(),
          list()
        ) ::
          {:ok, start_business_plan_attachment_import_task_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_business_plan_attachment_import_task_errors()}
  def start_business_plan_attachment_import_task(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "StartBusinessPlanAttachmentImportTask", input, options)
  end

  @doc """
  Submits a business plan in `DRAFT` status for AWS review.

  The plan status changes to `IN_REVIEW`, and the task status is `IN_PROGRESS`. To
  get the result of the review, call `GetBusinessPlanSubmissionTask`.

  The plan must contain the content that its item schema requires. A plan can have
  only one open submission task. For more information, see [Working with business plans](https://docs.aws.amazon.com/partner-central/latest/developer-guide/working-with-business-plans-api.html)
  in the *AWS Partner Central Developer Guide*.
  """
  @spec start_business_plan_submission_task(
          map(),
          start_business_plan_submission_task_request(),
          list()
        ) ::
          {:ok, start_business_plan_submission_task_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_business_plan_submission_task_errors()}
  def start_business_plan_submission_task(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "StartBusinessPlanSubmissionTask", input, options)
  end

  @doc """
  Initiates a profile update task to modify partner profile information
  asynchronously.
  """
  @spec start_profile_update_task(map(), start_profile_update_task_request(), list()) ::
          {:ok, start_profile_update_task_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_profile_update_task_errors()}
  def start_profile_update_task(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "StartProfileUpdateTask", input, options)
  end

  @doc """
  Initiates an asynchronous task to associate your partner qualifications with a
  primary account.

  You must be a subsidiary of the primary account with an active subsidiary
  connection. Use `GetQualificationsAssociationTask` to monitor task progress.
  """
  @spec start_qualifications_association_task(
          map(),
          start_qualifications_association_task_request(),
          list()
        ) ::
          {:ok, start_qualifications_association_task_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_qualifications_association_task_errors()}
  def start_qualifications_association_task(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "StartQualificationsAssociationTask", input, options)
  end

  @doc """
  Initiates an asynchronous task to disassociate your partner qualifications from
  a primary account.

  You must currently be associated and cannot disassociate if you are the primary
  partner. Use `GetQualificationsDisassociationTask` to monitor task progress.
  """
  @spec start_qualifications_disassociation_task(
          map(),
          start_qualifications_disassociation_task_request(),
          list()
        ) ::
          {:ok, start_qualifications_disassociation_task_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_qualifications_disassociation_task_errors()}
  def start_qualifications_disassociation_task(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "StartQualificationsDisassociationTask", input, options)
  end

  @doc """
  Initiates a new verification process for a partner account.

  This operation begins the verification workflow for either business registration
  or individual registrant identity verification as required by AWS Partner
  Central.
  """
  @spec start_verification(map(), start_verification_request(), list()) ::
          {:ok, start_verification_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_verification_errors()}
  def start_verification(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "StartVerification", input, options)
  end

  @doc """
  Adds or updates tags for a specified AWS Partner Central Account resource.
  """
  @spec tag_resource(map(), tag_resource_request(), list()) ::
          {:ok, tag_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, tag_resource_errors()}
  def tag_resource(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "TagResource", input, options)
  end

  @doc """
  Removes specified tags from an AWS Partner Central Account resource.
  """
  @spec untag_resource(map(), untag_resource_request(), list()) ::
          {:ok, untag_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, untag_resource_errors()}
  def untag_resource(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UntagResource", input, options)
  end

  @doc """
  Updates a business plan and returns the updated plan.

  Only the fields that you provide change. The plan must be in `DRAFT` or `ACTIVE`
  status. If you change `EndedAt`, the new end date must be in the same UTC
  calendar year as the current one.
  """
  @spec update_business_plan(map(), update_business_plan_request(), list()) ::
          {:ok, update_business_plan_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_business_plan_errors()}
  def update_business_plan(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateBusinessPlan", input, options)
  end

  @doc """
  Updates an item in a business plan and returns the updated item.

  Only the fields that you provide change. `ContributesToItemIds` and `Keywords`
  are exceptions: a list that you provide replaces the current list. The plan must
  be in `DRAFT` or `ACTIVE` status, and you can't change the item's `Type`.

  You must provide `Name` in every update, even one that changes only the
  `Status`. To stop working on an item without deleting it, set its `Status` to
  `DROPPED`.
  """
  @spec update_business_plan_item(map(), update_business_plan_item_request(), list()) ::
          {:ok, update_business_plan_item_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_business_plan_item_errors()}
  def update_business_plan_item(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateBusinessPlanItem", input, options)
  end

  @doc """
  Updates the connection preferences for a partner account, modifying access
  settings and exclusions.
  """
  @spec update_connection_preferences(map(), update_connection_preferences_request(), list()) ::
          {:ok, update_connection_preferences_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_connection_preferences_errors()}
  def update_connection_preferences(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateConnectionPreferences", input, options)
  end
end
