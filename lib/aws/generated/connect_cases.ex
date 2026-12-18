# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.ConnectCases do
  @moduledoc """
    * [Cases actions](https://docs.aws.amazon.com/connect/latest/APIReference/API_Operations_Amazon_Connect_Cases.html)

    * [Cases data types](https://docs.aws.amazon.com/connect/latest/APIReference/API_Types_Amazon_Connect_Cases.html)

  With Connect Customer Cases, your agents can track and manage customer issues
  that require multiple interactions, follow-up tasks, and teams in your contact
  center.

  A case represents a customer issue. It records the issue, the steps and
  interactions taken to resolve the issue, and the outcome. For more information,
  see [Connect Customer Cases](https://docs.aws.amazon.com/connect/latest/adminguide/cases.html) in the
  *Connect Customer Administrator Guide*.

  Some operations accept a name in place of an ID. You can use the name of a
  field, template, layout, or case rule, or the reference ID of a case. Cases
  finds the ID for the name before it checks permissions.

  Cases checks permissions on the resource ID, not on the name. Your IAM policies
  and tag conditions apply the same way as when you send the ID. For example, to
  use a field by its name, you need permission on that field's ID.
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

      audit_event() :: %{
        "eventId" => String.t() | atom(),
        "fields" => list(audit_event_field()),
        "mergeMetadata" => audit_merge_metadata(),
        "performedBy" => audit_event_performed_by(),
        "performedTime" => non_neg_integer(),
        "relatedItemType" => String.t() | atom(),
        "type" => String.t() | atom()
      }

  """
  @type audit_event() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      audit_event_field() :: %{
        "eventFieldId" => String.t() | atom(),
        "newValue" => list(),
        "oldValue" => list()
      }

  """
  @type audit_event_field() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      audit_event_performed_by() :: %{
        "iamPrincipalArn" => String.t() | atom(),
        "user" => list()
      }

  """
  @type audit_event_performed_by() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      audit_merge_metadata() :: %{
        "mergeEventId" => [String.t() | atom()],
        "primaryCaseId" => String.t() | atom(),
        "secondaryCaseId" => String.t() | atom()
      }

  """
  @type audit_merge_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      basic_layout() :: %{
        "moreInfo" => layout_sections(),
        "topPanel" => layout_sections()
      }

  """
  @type basic_layout() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_create_related_item_error_entry() :: %{
        "caseIdentifier" => case_identifier(),
        "errorCode" => [String.t() | atom()],
        "errorMessage" => [String.t() | atom()]
      }

  """
  @type batch_create_related_item_error_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_create_related_item_identifier() :: %{
        "caseIdentifier" => list()
      }

  """
  @type batch_create_related_item_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_create_related_item_request() :: %{
        optional("clientToken") => [String.t() | atom()],
        optional("performedBy") => list(),
        required("cases") => list(batch_create_related_item_identifier()),
        required("content") => list(),
        required("domainId") => String.t() | atom()
      }

  """
  @type batch_create_related_item_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_create_related_item_response() :: %{
        "failedItems" => list(batch_create_related_item_error_entry()),
        "successfulItems" => list(batch_create_related_item_success_entry())
      }

  """
  @type batch_create_related_item_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_create_related_item_success_entry() :: %{
        "caseIdentifier" => case_identifier(),
        "relatedItemArn" => String.t() | atom(),
        "relatedItemId" => String.t() | atom()
      }

  """
  @type batch_create_related_item_success_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_get_case_rule_request() :: %{
        required("caseRules") => list(case_rule_identifier())
      }

  """
  @type batch_get_case_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_get_case_rule_response() :: %{
        "caseRules" => list(get_case_rule_response()),
        "errors" => list(case_rule_error()),
        "unprocessedCaseRules" => list(String.t() | atom())
      }

  """
  @type batch_get_case_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_get_field_request() :: %{
        required("fields") => list(field_identifier())
      }

  """
  @type batch_get_field_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_get_field_response() :: %{
        required("errors") => list(field_error()),
        required("fields") => list(get_field_response())
      }

  """
  @type batch_get_field_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_put_field_options_request() :: %{
        required("options") => list(field_option())
      }

  """
  @type batch_put_field_options_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_put_field_options_response() :: %{
        optional("errors") => list(field_option_error())
      }

  """
  @type batch_put_field_options_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_update_case_error_entry() :: %{
        "caseIdentifier" => case_identifier(),
        "errorCode" => [String.t() | atom()],
        "errorMessage" => [String.t() | atom()]
      }

  """
  @type batch_update_case_error_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_update_case_identifier() :: %{
        "caseIdentifier" => list()
      }

  """
  @type batch_update_case_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_update_case_request() :: %{
        optional("clientToken") => [String.t() | atom()],
        optional("customerId") => String.t() | atom(),
        optional("performedBy") => list(),
        optional("status") => String.t() | atom(),
        optional("title") => String.t() | atom(),
        required("cases") => list(batch_update_case_identifier()),
        required("domainId") => String.t() | atom(),
        required("fields") => list(field_value_input())
      }

  """
  @type batch_update_case_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_update_case_response() :: %{
        "failedCases" => list(batch_update_case_error_entry()),
        "successfulCases" => list(batch_update_case_success_entry())
      }

  """
  @type batch_update_case_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_update_case_success_entry() :: %{
        "caseIdentifier" => case_identifier()
      }

  """
  @type batch_update_case_success_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      boolean_operands() :: %{
        "operandOne" => list(),
        "operandTwo" => list(),
        "result" => [boolean()]
      }

  """
  @type boolean_operands() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      case_event_included_data() :: %{
        "autoIncludeFields" => String.t() | atom(),
        "fields" => list(field_identifier())
      }

  """
  @type case_event_included_data() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      case_identifier() :: %{
        "caseId" => String.t() | atom(),
        "referenceId" => String.t() | atom(),
        "referenceNumber" => String.t() | atom()
      }

  """
  @type case_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      case_rule_error() :: %{
        "errorCode" => [String.t() | atom()],
        "id" => String.t() | atom(),
        "message" => [String.t() | atom()]
      }

  """
  @type case_rule_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      case_rule_identifier() :: %{
        "id" => String.t() | atom(),
        "name" => String.t() | atom()
      }

  """
  @type case_rule_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      case_rule_summary() :: %{
        "caseRuleArn" => String.t() | atom(),
        "caseRuleId" => String.t() | atom(),
        "description" => String.t() | atom(),
        "name" => String.t() | atom(),
        "ruleType" => String.t() | atom()
      }

  """
  @type case_rule_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      case_summary() :: %{
        "caseId" => String.t() | atom(),
        "templateId" => String.t() | atom()
      }

  """
  @type case_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      comment_content() :: %{
        "body" => String.t() | atom(),
        "contentType" => String.t() | atom()
      }

  """
  @type comment_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      comment_filter() :: %{}

  """
  @type comment_filter() :: %{}

  @typedoc """

  ## Example:

      comment_update_content() :: %{
        "body" => String.t() | atom(),
        "contentType" => String.t() | atom()
      }

  """
  @type comment_update_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      compound_condition() :: %{
        "conditions" => list(list())
      }

  """
  @type compound_condition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connect_case_content() :: %{
        "caseId" => String.t() | atom()
      }

  """
  @type connect_case_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connect_case_filter() :: %{
        "caseId" => String.t() | atom()
      }

  """
  @type connect_case_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      connect_case_input_content() :: %{
        "caseId" => String.t() | atom()
      }

  """
  @type connect_case_input_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      contact() :: %{
        "contactArn" => String.t() | atom()
      }

  """
  @type contact() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      contact_content() :: %{
        "channel" => String.t() | atom(),
        "connectedToSystemTime" => non_neg_integer(),
        "contactArn" => String.t() | atom()
      }

  """
  @type contact_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      contact_filter() :: %{
        "channel" => list(String.t() | atom()),
        "contactArn" => String.t() | atom()
      }

  """
  @type contact_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_case_request() :: %{
        optional("clientToken") => [String.t() | atom()],
        optional("customerId") => String.t() | atom(),
        optional("fields") => list(field_value()),
        optional("performedBy") => list(),
        optional("status") => String.t() | atom(),
        optional("tags") => map(),
        optional("templateId") => String.t() | atom(),
        optional("templateName") => String.t() | atom(),
        optional("title") => String.t() | atom()
      }

  """
  @type create_case_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_case_response() :: %{
        required("caseArn") => String.t() | atom(),
        required("caseId") => String.t() | atom()
      }

  """
  @type create_case_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_case_rule_request() :: %{
        optional("description") => String.t() | atom(),
        required("name") => String.t() | atom(),
        required("rule") => list()
      }

  """
  @type create_case_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_case_rule_response() :: %{
        "caseRuleArn" => String.t() | atom(),
        "caseRuleId" => String.t() | atom()
      }

  """
  @type create_case_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_domain_request() :: %{
        required("name") => String.t() | atom()
      }

  """
  @type create_domain_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_domain_response() :: %{
        required("domainArn") => String.t() | atom(),
        required("domainId") => String.t() | atom(),
        required("domainStatus") => String.t() | atom()
      }

  """
  @type create_domain_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_field_request() :: %{
        optional("attributes") => list(),
        optional("description") => String.t() | atom(),
        required("name") => String.t() | atom(),
        required("type") => String.t() | atom()
      }

  """
  @type create_field_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_field_response() :: %{
        required("fieldArn") => String.t() | atom(),
        required("fieldId") => String.t() | atom()
      }

  """
  @type create_field_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_layout_request() :: %{
        required("content") => list(),
        required("name") => String.t() | atom()
      }

  """
  @type create_layout_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_layout_response() :: %{
        required("layoutArn") => String.t() | atom(),
        required("layoutId") => String.t() | atom()
      }

  """
  @type create_layout_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_related_item_request() :: %{
        optional("identifierType") => String.t() | atom(),
        optional("performedBy") => list(),
        required("content") => list(),
        required("type") => String.t() | atom()
      }

  """
  @type create_related_item_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_related_item_response() :: %{
        required("relatedItemArn") => String.t() | atom(),
        required("relatedItemId") => String.t() | atom()
      }

  """
  @type create_related_item_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_template_request() :: %{
        optional("description") => String.t() | atom(),
        optional("layoutConfiguration") => layout_configuration(),
        optional("requiredFields") => list(required_field()),
        optional("rules") => list(template_rule()),
        optional("status") => String.t() | atom(),
        optional("tagPropagationConfigurations") => list(tag_propagation_configuration()),
        required("name") => String.t() | atom()
      }

  """
  @type create_template_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_template_response() :: %{
        required("templateArn") => String.t() | atom(),
        required("templateId") => String.t() | atom()
      }

  """
  @type create_template_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_content() :: %{
        "fields" => list(field_value())
      }

  """
  @type custom_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_filter() :: %{
        "fields" => list()
      }

  """
  @type custom_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_input_content() :: %{
        "fields" => list(field_value())
      }

  """
  @type custom_input_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_update_content() :: %{
        "fields" => list(field_value())
      }

  """
  @type custom_update_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_case_request() :: %{
        optional("identifierType") => String.t() | atom()
      }

  """
  @type delete_case_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_case_response() :: %{}

  """
  @type delete_case_response() :: %{}

  @typedoc """

  ## Example:

      delete_case_rule_request() :: %{
        optional("identifierType") => String.t() | atom()
      }

  """
  @type delete_case_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_case_rule_response() :: %{}

  """
  @type delete_case_rule_response() :: %{}

  @typedoc """

  ## Example:

      delete_domain_request() :: %{}

  """
  @type delete_domain_request() :: %{}

  @typedoc """

  ## Example:

      delete_domain_response() :: %{}

  """
  @type delete_domain_response() :: %{}

  @typedoc """

  ## Example:

      delete_field_request() :: %{
        optional("identifierType") => String.t() | atom()
      }

  """
  @type delete_field_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_field_response() :: %{}

  """
  @type delete_field_response() :: %{}

  @typedoc """

  ## Example:

      delete_layout_request() :: %{
        optional("identifierType") => String.t() | atom()
      }

  """
  @type delete_layout_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_layout_response() :: %{}

  """
  @type delete_layout_response() :: %{}

  @typedoc """

  ## Example:

      delete_related_item_request() :: %{
        optional("identifierType") => String.t() | atom()
      }

  """
  @type delete_related_item_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_related_item_response() :: %{}

  """
  @type delete_related_item_response() :: %{}

  @typedoc """

  ## Example:

      delete_template_request() :: %{
        optional("identifierType") => String.t() | atom()
      }

  """
  @type delete_template_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_template_response() :: %{}

  """
  @type delete_template_response() :: %{}

  @typedoc """

  ## Example:

      domain_summary() :: %{
        "domainArn" => String.t() | atom(),
        "domainId" => String.t() | atom(),
        "name" => String.t() | atom()
      }

  """
  @type domain_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      empty_field_value() :: %{}

  """
  @type empty_field_value() :: %{}

  @typedoc """

  ## Example:

      empty_operand_value() :: %{}

  """
  @type empty_operand_value() :: %{}

  @typedoc """

  ## Example:

      event_bridge_configuration() :: %{
        "enabled" => [boolean()],
        "includedData" => event_included_data()
      }

  """
  @type event_bridge_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      event_included_data() :: %{
        "caseData" => case_event_included_data(),
        "relatedItemData" => related_item_event_included_data()
      }

  """
  @type event_included_data() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      field_error() :: %{
        "errorCode" => [String.t() | atom()],
        "id" => String.t() | atom(),
        "message" => [String.t() | atom()]
      }

  """
  @type field_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      field_group() :: %{
        "fields" => list(field_item()),
        "name" => [String.t() | atom()]
      }

  """
  @type field_group() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      field_identifier() :: %{
        "id" => String.t() | atom(),
        "name" => String.t() | atom()
      }

  """
  @type field_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      field_item() :: %{
        "id" => String.t() | atom(),
        "name" => String.t() | atom()
      }

  """
  @type field_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      field_option() :: %{
        "active" => [boolean()],
        "name" => String.t() | atom(),
        "value" => String.t() | atom()
      }

  """
  @type field_option() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      field_option_error() :: %{
        "errorCode" => [String.t() | atom()],
        "message" => [String.t() | atom()],
        "value" => String.t() | atom()
      }

  """
  @type field_option_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      field_options_case_rule() :: %{
        "childFieldId" => String.t() | atom(),
        "parentChildFieldOptionsMappings" => list(parent_child_field_options_mapping()),
        "parentFieldId" => String.t() | atom()
      }

  """
  @type field_options_case_rule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      field_summary() :: %{
        "attributes" => list(),
        "fieldArn" => String.t() | atom(),
        "fieldId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "namespace" => String.t() | atom(),
        "type" => String.t() | atom()
      }

  """
  @type field_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      field_value() :: %{
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "value" => list()
      }

  """
  @type field_value() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      field_value_input() :: %{
        "fieldIdentifier" => list(),
        "value" => list()
      }

  """
  @type field_value_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      fields_configuration() :: %{
        "fieldIds" => list(field_identifier()),
        "sourceCaseId" => String.t() | atom()
      }

  """
  @type fields_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      file_content() :: %{
        "fileArn" => String.t() | atom()
      }

  """
  @type file_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      file_filter() :: %{
        "fileArn" => String.t() | atom()
      }

  """
  @type file_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_case_audit_events_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom()
      }

  """
  @type get_case_audit_events_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_case_audit_events_response() :: %{
        "auditEvents" => list(audit_event()),
        "nextToken" => String.t() | atom()
      }

  """
  @type get_case_audit_events_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_case_event_configuration_request() :: %{}

  """
  @type get_case_event_configuration_request() :: %{}

  @typedoc """

  ## Example:

      get_case_event_configuration_response() :: %{
        required("eventBridge") => event_bridge_configuration()
      }

  """
  @type get_case_event_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_case_request() :: %{
        optional("fields") => list(field_identifier()),
        optional("identifierType") => String.t() | atom(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type get_case_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_case_response() :: %{
        optional("nextToken") => String.t() | atom(),
        optional("tags") => map(),
        required("fields") => list(field_value()),
        required("templateId") => String.t() | atom()
      }

  """
  @type get_case_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_case_rule_response() :: %{
        "caseRuleArn" => String.t() | atom(),
        "caseRuleId" => String.t() | atom(),
        "createdTime" => non_neg_integer(),
        "deleted" => boolean(),
        "description" => String.t() | atom(),
        "lastModifiedTime" => non_neg_integer(),
        "name" => String.t() | atom(),
        "rule" => list(),
        "tags" => map()
      }

  """
  @type get_case_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_domain_request() :: %{}

  """
  @type get_domain_request() :: %{}

  @typedoc """

  ## Example:

      get_domain_response() :: %{
        optional("tags") => map(),
        required("createdTime") => non_neg_integer(),
        required("domainArn") => String.t() | atom(),
        required("domainId") => String.t() | atom(),
        required("domainStatus") => String.t() | atom(),
        required("name") => String.t() | atom()
      }

  """
  @type get_domain_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_field_response() :: %{
        "attributes" => list(),
        "createdTime" => non_neg_integer(),
        "deleted" => boolean(),
        "description" => String.t() | atom(),
        "fieldArn" => String.t() | atom(),
        "fieldId" => String.t() | atom(),
        "lastModifiedTime" => non_neg_integer(),
        "name" => String.t() | atom(),
        "namespace" => String.t() | atom(),
        "tags" => map(),
        "type" => String.t() | atom()
      }

  """
  @type get_field_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_layout_request() :: %{
        optional("identifierType") => String.t() | atom()
      }

  """
  @type get_layout_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_layout_response() :: %{
        optional("createdTime") => non_neg_integer(),
        optional("deleted") => boolean(),
        optional("lastModifiedTime") => non_neg_integer(),
        optional("tags") => map(),
        required("content") => list(),
        required("layoutArn") => String.t() | atom(),
        required("layoutId") => String.t() | atom(),
        required("name") => String.t() | atom()
      }

  """
  @type get_layout_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_merge_cases_status_request() :: %{}

  """
  @type get_merge_cases_status_request() :: %{}

  @typedoc """

  ## Example:

      get_merge_cases_status_response() :: %{
        "primaryCaseId" => String.t() | atom(),
        "secondaryCaseIds" => list(String.t() | atom()),
        "status" => String.t() | atom()
      }

  """
  @type get_merge_cases_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_template_request() :: %{
        optional("identifierType") => String.t() | atom()
      }

  """
  @type get_template_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_template_response() :: %{
        optional("createdTime") => non_neg_integer(),
        optional("deleted") => boolean(),
        optional("description") => String.t() | atom(),
        optional("lastModifiedTime") => non_neg_integer(),
        optional("layoutConfiguration") => layout_configuration(),
        optional("requiredFields") => list(required_field()),
        optional("rules") => list(template_rule()),
        optional("tagPropagationConfigurations") => list(tag_propagation_configuration()),
        optional("tags") => map(),
        required("name") => String.t() | atom(),
        required("status") => String.t() | atom(),
        required("templateArn") => String.t() | atom(),
        required("templateId") => String.t() | atom()
      }

  """
  @type get_template_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      hidden_case_rule() :: %{
        "conditions" => list(list()),
        "defaultValue" => [boolean()]
      }

  """
  @type hidden_case_rule() :: %{(String.t() | atom()) => any()}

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

      layout_configuration() :: %{
        "defaultLayout" => String.t() | atom(),
        "defaultLayoutName" => String.t() | atom()
      }

  """
  @type layout_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      layout_sections() :: %{
        "sections" => list(list())
      }

  """
  @type layout_sections() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      layout_summary() :: %{
        "layoutArn" => String.t() | atom(),
        "layoutId" => String.t() | atom(),
        "name" => String.t() | atom()
      }

  """
  @type layout_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_case_rules_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_case_rules_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_case_rules_response() :: %{
        "caseRules" => list(case_rule_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_case_rules_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_cases_for_contact_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        required("contactArn") => String.t() | atom()
      }

  """
  @type list_cases_for_contact_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_cases_for_contact_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("cases") => list(case_summary())
      }

  """
  @type list_cases_for_contact_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domains_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_domains_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_domains_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("domains") => list(domain_summary())
      }

  """
  @type list_domains_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_field_options_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("values") => list(String.t() | atom())
      }

  """
  @type list_field_options_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_field_options_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("options") => list(field_option())
      }

  """
  @type list_field_options_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_fields_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_fields_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_fields_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("fields") => list(field_summary())
      }

  """
  @type list_fields_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_layouts_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_layouts_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_layouts_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("layouts") => list(layout_summary())
      }

  """
  @type list_layouts_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_request() :: %{}

  """
  @type list_tags_for_resource_request() :: %{}

  @typedoc """

  ## Example:

      list_tags_for_resource_response() :: %{
        optional("tags") => map()
      }

  """
  @type list_tags_for_resource_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_templates_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("status") => list(String.t() | atom())
      }

  """
  @type list_templates_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_templates_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("templates") => list(template_summary())
      }

  """
  @type list_templates_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      parent_child_field_options_mapping() :: %{
        "childFieldOptionValues" => list(String.t() | atom()),
        "parentFieldOptionValue" => String.t() | atom()
      }

  """
  @type parent_child_field_options_mapping() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_case_event_configuration_request() :: %{
        required("eventBridge") => event_bridge_configuration()
      }

  """
  @type put_case_event_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_case_event_configuration_response() :: %{}

  """
  @type put_case_event_configuration_response() :: %{}

  @typedoc """

  ## Example:

      related_item_event_included_data() :: %{
        "includeContent" => [boolean()]
      }

  """
  @type related_item_event_included_data() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      related_items_configuration() :: %{
        "comment" => [boolean()],
        "connectCase" => [boolean()],
        "contact" => [boolean()],
        "custom" => [boolean()]
      }

  """
  @type related_items_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      required_case_rule() :: %{
        "conditions" => list(list()),
        "defaultValue" => [boolean()]
      }

  """
  @type required_case_rule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      required_field() :: %{
        "fieldId" => String.t() | atom(),
        "name" => String.t() | atom()
      }

  """
  @type required_field() :: %{(String.t() | atom()) => any()}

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

      search_all_related_items_request() :: %{
        optional("filters") => list(list()),
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        optional("sorts") => list(search_all_related_items_sort())
      }

  """
  @type search_all_related_items_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      search_all_related_items_response() :: %{
        "nextToken" => String.t() | atom(),
        "relatedItems" => list(search_all_related_items_response_item())
      }

  """
  @type search_all_related_items_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      search_all_related_items_response_item() :: %{
        "associationTime" => non_neg_integer(),
        "caseId" => String.t() | atom(),
        "content" => list(),
        "performedBy" => list(),
        "relatedItemId" => String.t() | atom(),
        "tags" => map(),
        "type" => String.t() | atom()
      }

  """
  @type search_all_related_items_response_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      search_all_related_items_sort() :: %{
        "sortOrder" => String.t() | atom(),
        "sortProperty" => String.t() | atom()
      }

  """
  @type search_all_related_items_sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      search_cases_request() :: %{
        optional("fields") => list(field_identifier()),
        optional("filter") => list(),
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        optional("searchTerm") => [String.t() | atom()],
        optional("sorts") => list(sort())
      }

  """
  @type search_cases_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      search_cases_response() :: %{
        optional("nextToken") => String.t() | atom(),
        optional("totalCount") => float(),
        required("cases") => list(search_cases_response_item())
      }

  """
  @type search_cases_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      search_cases_response_item() :: %{
        "caseId" => String.t() | atom(),
        "fields" => list(field_value()),
        "tags" => map(),
        "templateId" => String.t() | atom()
      }

  """
  @type search_cases_response_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      search_related_items_request() :: %{
        optional("filters") => list(list()),
        optional("identifierType") => String.t() | atom(),
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom()
      }

  """
  @type search_related_items_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      search_related_items_response() :: %{
        optional("nextToken") => String.t() | atom(),
        required("relatedItems") => list(search_related_items_response_item())
      }

  """
  @type search_related_items_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      search_related_items_response_item() :: %{
        "associationTime" => non_neg_integer(),
        "content" => list(),
        "performedBy" => list(),
        "relatedItemId" => String.t() | atom(),
        "tags" => map(),
        "type" => String.t() | atom()
      }

  """
  @type search_related_items_response_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sla_configuration() :: %{
        "completionTime" => non_neg_integer(),
        "fieldId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => String.t() | atom(),
        "targetFieldValues" => list(list()),
        "targetTime" => non_neg_integer(),
        "type" => String.t() | atom()
      }

  """
  @type sla_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sla_content() :: %{
        "slaConfiguration" => sla_configuration()
      }

  """
  @type sla_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sla_filter() :: %{
        "name" => String.t() | atom(),
        "status" => String.t() | atom()
      }

  """
  @type sla_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sla_input_configuration() :: %{
        "fieldId" => String.t() | atom(),
        "fieldName" => String.t() | atom(),
        "name" => String.t() | atom(),
        "targetFieldValues" => list(list()),
        "targetSlaMinutes" => float(),
        "type" => String.t() | atom()
      }

  """
  @type sla_input_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sla_update_configuration() :: %{
        "targetSlaMinutes" => float()
      }

  """
  @type sla_update_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sort() :: %{
        "fieldId" => String.t() | atom(),
        "sortOrder" => String.t() | atom()
      }

  """
  @type sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_merge_cases_request() :: %{
        optional("fieldsConfiguration") => list(fields_configuration()),
        optional("performedBy") => list(),
        optional("relatedItemsConfiguration") => related_items_configuration(),
        required("secondaryCaseIds") => list(String.t() | atom())
      }

  """
  @type start_merge_cases_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_merge_cases_response() :: %{}

  """
  @type start_merge_cases_response() :: %{}

  @typedoc """

  ## Example:

      tag_propagation_configuration() :: %{
        "resourceType" => String.t() | atom(),
        "tagMap" => map()
      }

  """
  @type tag_propagation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_request() :: %{
        required("tags") => map()
      }

  """
  @type tag_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_value() :: %{
        "key" => String.t() | atom(),
        "value" => String.t() | atom()
      }

  """
  @type tag_value() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      template_rule() :: %{
        "caseRuleId" => String.t() | atom(),
        "fieldId" => String.t() | atom()
      }

  """
  @type template_rule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      template_summary() :: %{
        "name" => String.t() | atom(),
        "status" => String.t() | atom(),
        "tagPropagationConfigurations" => list(tag_propagation_configuration()),
        "templateArn" => String.t() | atom(),
        "templateId" => String.t() | atom()
      }

  """
  @type template_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      text_attributes() :: %{
        "isMultiline" => [boolean()]
      }

  """
  @type text_attributes() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      throttling_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_request() :: %{
        required("tagKeys") => list(String.t() | atom())
      }

  """
  @type untag_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_case_request() :: %{
        optional("customerId") => String.t() | atom(),
        optional("fields") => list(field_value()),
        optional("identifierType") => String.t() | atom(),
        optional("performedBy") => list(),
        optional("status") => String.t() | atom(),
        optional("title") => String.t() | atom()
      }

  """
  @type update_case_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_case_response() :: %{}

  """
  @type update_case_response() :: %{}

  @typedoc """

  ## Example:

      update_case_rule_request() :: %{
        optional("description") => String.t() | atom(),
        optional("identifierType") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        optional("rule") => list()
      }

  """
  @type update_case_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_case_rule_response() :: %{}

  """
  @type update_case_rule_response() :: %{}

  @typedoc """

  ## Example:

      update_field_request() :: %{
        optional("attributes") => list(),
        optional("description") => String.t() | atom(),
        optional("identifierType") => String.t() | atom(),
        optional("name") => String.t() | atom()
      }

  """
  @type update_field_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_field_response() :: %{}

  """
  @type update_field_response() :: %{}

  @typedoc """

  ## Example:

      update_layout_request() :: %{
        optional("content") => list(),
        optional("identifierType") => String.t() | atom(),
        optional("name") => String.t() | atom()
      }

  """
  @type update_layout_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_layout_response() :: %{}

  """
  @type update_layout_response() :: %{}

  @typedoc """

  ## Example:

      update_related_item_request() :: %{
        optional("identifierType") => String.t() | atom(),
        optional("performedBy") => list(),
        required("content") => list()
      }

  """
  @type update_related_item_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_related_item_response() :: %{
        "associationTime" => non_neg_integer(),
        "content" => list(),
        "createdBy" => list(),
        "lastUpdatedUser" => list(),
        "relatedItemArn" => String.t() | atom(),
        "relatedItemId" => String.t() | atom(),
        "tags" => map(),
        "type" => String.t() | atom()
      }

  """
  @type update_related_item_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_template_request() :: %{
        optional("description") => String.t() | atom(),
        optional("identifierType") => String.t() | atom(),
        optional("layoutConfiguration") => layout_configuration(),
        optional("name") => String.t() | atom(),
        optional("requiredFields") => list(required_field()),
        optional("rules") => list(template_rule()),
        optional("status") => String.t() | atom(),
        optional("tagPropagationConfigurations") => list(tag_propagation_configuration())
      }

  """
  @type update_template_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_template_response() :: %{}

  """
  @type update_template_response() :: %{}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @type batch_create_related_item_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type batch_get_case_rule_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type batch_get_field_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type batch_put_field_options_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type batch_update_case_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_case_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_case_rule_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_domain_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_field_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_layout_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_related_item_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_template_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_case_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_case_rule_errors() ::
          throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_domain_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_field_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_layout_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_related_item_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_template_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_case_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_case_audit_events_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_case_event_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_domain_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_layout_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_merge_cases_status_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_template_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_case_rules_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_cases_for_contact_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_domains_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_field_options_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_fields_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_layouts_errors() ::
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

  @type list_templates_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type put_case_event_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type search_all_related_items_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type search_cases_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type search_related_items_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type start_merge_cases_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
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

  @type update_case_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_case_rule_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_field_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_layout_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_related_item_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_template_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2022-10-03",
      content_type: "application/json",
      credential_scope: nil,
      endpoint_prefix: "cases",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "ConnectCases",
      signature_version: "v4",
      signing_name: "cases",
      target_prefix: nil
    }
  end

  @doc """
  Creates a comment and associates it with multiple cases in a single request.

  All cases must belong to the same domain. This operation supports only the
  Comment related item type.

  Each case is processed independently. If some cases fail, the remaining cases
  still receive the related item. To determine whether individual items failed,
  inspect the `failedItems` array in the response.

  The entire request fails, and no related items are created, in the following
  cases:

    * The specified domain doesn't exist.

    * A reference ID doesn't match any case in the domain.

    * The request contains duplicate case IDs.

    * The content isn't comment content.

  This operation uses the same IAM action as
  [CreateRelatedItem](https://docs.aws.amazon.com/cases/latest/APIReference/API_CreateRelatedItem.html) (`cases:CreateRelatedItem`). You can use the `cases:IsBatchAction` condition key
  in IAM policies to allow or deny batch operations independently from single-case
  operations.

  If you provide a value for `performedBy.userArn`, you must also have
  [DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html)
  permission on the ARN of the user that you provide.

  **Endpoints**: See [Connect Customer endpoints and quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
  """
  @spec batch_create_related_item(map(), batch_create_related_item_request(), list()) ::
          {:ok, batch_create_related_item_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_create_related_item_errors()}
  def batch_create_related_item(%Client{} = client, input, options \\ []) do
    url_path = "/cases:batchCreateRelatedItem"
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
  Gets a batch of case rules.

  In the Connect Customer admin website, case rules are known as *case field
  conditions*. For more information about case field conditions, see [Add case field conditions to a case
  template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  """
  @spec batch_get_case_rule(map(), String.t() | atom(), batch_get_case_rule_request(), list()) ::
          {:ok, batch_get_case_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_get_case_rule_errors()}
  def batch_get_case_rule(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/rules-batch"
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
  Returns the description for the list of fields in the request parameters.
  """
  @spec batch_get_field(map(), String.t() | atom(), batch_get_field_request(), list()) ::
          {:ok, batch_get_field_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_get_field_errors()}
  def batch_get_field(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/fields-batch"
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
  Creates and updates a set of field options for a single select field in a Cases
  domain.
  """
  @spec batch_put_field_options(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          batch_put_field_options_request(),
          list()
        ) ::
          {:ok, batch_put_field_options_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_put_field_options_errors()}
  def batch_put_field_options(%Client{} = client, domain_id, field_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/fields/#{AWS.Util.encode_uri(field_id)}/options"

    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates fields on multiple cases in a single request.

  All cases must belong to the same domain. Set the title, status, and customer ID
  through the top-level `title`, `status`, and `customerId` parameters, and set
  other fields through the `fields` array.

  Each case is processed independently. If some cases fail, the remaining cases
  are still updated. To determine whether individual cases failed, inspect the
  `failedCases` array in the response.

  The entire request fails, and no cases are updated, in the following cases:

    * The specified domain doesn't exist.

    * A reference ID doesn't match any case in the domain.

    * The request contains duplicate case IDs.

    * The request doesn't specify any update. Provide at least one entry
  in `fields`, or a `title`, `status`, or `customerId`.

    * A field identifier in `fields` doesn't resolve to a field in the
  domain, for example, an unknown field name.

    * A field name contains a pipe (`|`) or comma (`,`) character.

    * `fields` includes `title`, `status`, or `customerId`.

  This operation uses the same IAM action as
  [UpdateCase](https://docs.aws.amazon.com/cases/latest/APIReference/API_UpdateCase.html) (`cases:UpdateCase`). You can use the `cases:IsBatchAction` condition key in IAM
  policies to allow or deny batch operations independently from single-case
  operations.

  If you provide a value for `performedBy.userArn`, you must also have
  [DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html)
  permission on the ARN of the user that you provide.

  **Endpoints**: See [Connect Customer endpoints and quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
  """
  @spec batch_update_case(map(), batch_update_case_request(), list()) ::
          {:ok, batch_update_case_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_update_case_errors()}
  def batch_update_case(%Client{} = client, input, options \\ []) do
    url_path = "/cases:batchUpdateCase"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  If you provide a value for `PerformedBy.UserArn`, you must also have the
  [connect:DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html)
  permission on the user ARN that you provide.

  Creates a case in the specified Cases domain. Case system and custom fields are
  taken as an array id/value pairs with a declared data types.

  You can also set the title, status, and customer profile of the case through the
  top-level `title`, `status`, and `customerId` parameters. Don't set the same
  value both at the top level and in `fields`.

  When creating a case from a template that has tag propagation configurations,
  the specified tags are automatically applied to the case.

  The following field is always required when creating a case:

    * `title` - Provide it in `fields` or through the top-level `title`
  parameter.

  The following field may be required depending on the template configuration:

    * `customer_id` - Required only if the template's `requiredFields`
  list includes `customer_id`. When required, provide the full customer profile
  ARN in this format:
  `arn:aws:profile:your_AWS_Region:your_AWS_account_ID:domains/your_profiles_domain_name/profiles/profile_ID`.
  When not required, the field is optional and can be omitted, added, changed, or
  removed after case creation.
  """
  @spec create_case(map(), String.t() | atom(), create_case_request(), list()) ::
          {:ok, create_case_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_case_errors()}
  def create_case(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/cases"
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
  Creates a new case rule.

  In the Connect Customer admin website, case rules are known as *case field
  conditions*. For more information about case field conditions, see [Add case field conditions to a case
  template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  """
  @spec create_case_rule(map(), String.t() | atom(), create_case_rule_request(), list()) ::
          {:ok, create_case_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_case_rule_errors()}
  def create_case_rule(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/case-rules"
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
  Creates a domain, which is a container for all case data, such as cases, fields,
  templates and layouts.

  Each Connect Customer instance can be associated with only one Cases domain.

  This will not associate your connect instance to Cases domain. Instead, use the
  Connect Customer
  [CreateIntegrationAssociation](https://docs.aws.amazon.com/connect/latest/APIReference/API_CreateIntegrationAssociation.html) API. You need specific IAM permissions to successfully associate the Cases
  domain. For more information, see [Onboard to
  Cases](https://docs.aws.amazon.com/connect/latest/adminguide/required-permissions-iam-cases.html#onboard-cases-iam).
  """
  @spec create_domain(map(), create_domain_request(), list()) ::
          {:ok, create_domain_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_domain_errors()}
  def create_domain(%Client{} = client, input, options \\ []) do
    url_path = "/domains"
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
  Creates a field in the Cases domain.

  This field is used to define the case object model (that is, defines what data
  can be captured on cases) in a Cases domain.
  """
  @spec create_field(map(), String.t() | atom(), create_field_request(), list()) ::
          {:ok, create_field_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_field_errors()}
  def create_field(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/fields"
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
  Creates a layout in the Cases domain.

  Layouts define the following configuration in the top section and More Info tab
  of the Cases user interface:

    * Fields to display to the users

    * Field ordering

  Title and Status fields cannot be part of layouts since they are not
  configurable.
  """
  @spec create_layout(map(), String.t() | atom(), create_layout_request(), list()) ::
          {:ok, create_layout_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_layout_errors()}
  def create_layout(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/layouts"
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
  Creates a related item (comments, tasks, and contacts) and associates it with a
  case.

  There are quotas for the number of fields that you can add to a Custom type
  related item and for the number of service level agreements (SLAs) that you can
  attach to a case. See [Connect Customer Cases quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#cases-quotas).

  ## Use cases

  Following are examples of related items that you may want to associate with a
  case:

    * Related contacts, such as calls, chats, emails tasks

    * Comments, for agent notes

    * SLAs, to capture target resolution goals

    * Cases, to capture related Connect Customer Cases

    * Files, such as policy documentation or customer-provided
  attachments

    * Custom related items, which provide flexibility for you to define
  related items that such as bookings, orders, products, notices, and more

  ## Important things to know

    * If you are associating a contact to a case by passing in `Contact`
  for a `type`, you must have
  [DescribeContact](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeContact.html) permission on the ARN of the contact that you provide in
  `content.contact.contactArn`.

    * A Related Item is a resource that is associated with a case. It
  may or may not have an external identifier linking it to an external resource
  (for example, a `contactArn`). All Related Items have their own internal
  identifier, the `relatedItemArn`. Examples of related items include `comments`
  and `contacts`.

    * If you provide a value for `performedBy.userArn`, you must also
  have
  [DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html)
  permission on the ARN of the user that you provide.

    * If the case is the secondary case of a merge that is running, the
  request fails with a `ConflictException`. For more information, see
  [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html). 

  **Endpoints**: See [Connect Customer endpoints and
  quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
  """
  @spec create_related_item(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          create_related_item_request(),
          list()
        ) ::
          {:ok, create_related_item_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_related_item_errors()}
  def create_related_item(%Client{} = client, case_id, domain_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/cases/#{AWS.Util.encode_uri(case_id)}/related-items/"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
      ]
      |> Request.build_params(input)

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
  Creates a template in the Cases domain.

  This template is used to define the case object model (that is, to define what
  data can be captured on cases) in a Cases domain. A template must have a unique
  name within a domain, and it must reference existing field IDs and layout IDs.
  Additionally, multiple fields with same IDs are not allowed within the same
  Template. A template can be either Active or Inactive, as indicated by its
  status. Inactive templates cannot be used to create cases.

  Other template APIs are:

    *
  [DeleteTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_DeleteTemplate.html)     *
  [GetTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_GetTemplate.html)

    *
  [ListTemplates](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_ListTemplates.html)     *
  [UpdateTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_UpdateTemplate.html)
  """
  @spec create_template(map(), String.t() | atom(), create_template_request(), list()) ::
          {:ok, create_template_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_template_errors()}
  def create_template(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/templates"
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
  The DeleteCase API permanently deletes a case and all its associated resources
  from the cases data store.

  After a successful deletion, you cannot:

    * Retrieve related items

    * Access audit history

    * Perform any operations that require the CaseID

  You can't delete a case while it's part of a merge that is running, as either
  the primary or the secondary case. The request fails with a `ConflictException`.
  For more information, see
  [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html).

  This action is irreversible. After you delete a case, you cannot recover its
  data.
  """
  @spec delete_case(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_case_request(),
          list()
        ) ::
          {:ok, delete_case_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_case_errors()}
  def delete_case(%Client{} = client, case_id, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/cases/#{AWS.Util.encode_uri(case_id)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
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
      200
    )
  end

  @doc """
  Deletes a case rule.

  In the Connect Customer admin website, case rules are known as *case field
  conditions*. For more information about case field conditions, see [Add case field conditions to a case
  template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  """
  @spec delete_case_rule(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_case_rule_request(),
          list()
        ) ::
          {:ok, delete_case_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_case_rule_errors()}
  def delete_case_rule(%Client{} = client, case_rule_id, domain_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/case-rules/#{AWS.Util.encode_uri(case_rule_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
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
      200
    )
  end

  @doc """
  Deletes a Cases domain.

  After deleting your domain you must disassociate the deleted domain from your
  Connect Customer instance with another API call before being able to use Cases
  again with this Connect Customer instance. See
  [DeleteIntegrationAssociation](https://docs.aws.amazon.com/connect/latest/APIReference/API_DeleteIntegrationAssociation.html).
  """
  @spec delete_domain(map(), String.t() | atom(), delete_domain_request(), list()) ::
          {:ok, delete_domain_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_domain_errors()}
  def delete_domain(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}"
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
      200
    )
  end

  @doc """
  Deletes a field from a Cases template.

  After a field is deleted:

    * You can still retrieve the field by calling `BatchGetField`.

    * You cannot update a deleted field by calling `UpdateField`; it
  throws a `ValidationException`.

    * Deleted fields are not included in the `ListFields` response.

    * Calling `CreateCase` with a deleted field throws a
  `ValidationException` denoting which field identifiers in the request have been
  deleted.

    * Calling `GetCase` with a deleted field identifier returns the
  deleted field's value if one exists.

    * Calling `UpdateCase` with a deleted field ID throws a
  `ValidationException` if the case does not already contain a value for the
  deleted field. Otherwise it succeeds, allowing you to update or remove (using
  `emptyValue: {}`) the field's value from the case.

    * `GetTemplate` does not return field IDs for deleted fields.

    * `GetLayout` does not return field IDs for deleted fields.

    * Calling `SearchCases` with the deleted field ID as a filter
  returns any cases that have a value for the deleted field that matches the
  filter criteria.

    * Calling `SearchCases` with a `searchTerm` value that matches a
  deleted field's value on a case returns the case in the response.

    * Calling `BatchPutFieldOptions` with a deleted field ID throw a
  `ValidationException`.

    * Calling `GetCaseEventConfiguration` does not return field IDs for
  deleted fields.
  """
  @spec delete_field(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_field_request(),
          list()
        ) ::
          {:ok, delete_field_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_field_errors()}
  def delete_field(%Client{} = client, domain_id, field_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/fields/#{AWS.Util.encode_uri(field_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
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
      200
    )
  end

  @doc """
  Deletes a layout from a Cases template.

  You can delete up to 100 layouts per domain.

  After a layout is deleted:

    * You can still retrieve the layout by calling `GetLayout`.

    * You cannot update a deleted layout by calling `UpdateLayout`; it
  throws a `ValidationException`.

    * Deleted layouts are not included in the `ListLayouts` response.
  """
  @spec delete_layout(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_layout_request(),
          list()
        ) ::
          {:ok, delete_layout_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_layout_errors()}
  def delete_layout(%Client{} = client, domain_id, layout_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/layouts/#{AWS.Util.encode_uri(layout_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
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
      200
    )
  end

  @doc """
  Deletes the related item resource under a case.

  This API cannot be used on a FILE type related attachment. To delete this type
  of file, use the
  [DeleteAttachedFile](https://docs.aws.amazon.com/connect/latest/APIReference/API_DeleteAttachedFile.html) API

  If the case is the secondary case of a merge that is running, the request fails
  with a `ConflictException`. For more information, see
  [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html).
  """
  @spec delete_related_item(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          delete_related_item_request(),
          list()
        ) ::
          {:ok, delete_related_item_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_related_item_errors()}
  def delete_related_item(
        %Client{} = client,
        case_id,
        domain_id,
        related_item_id,
        input,
        options \\ []
      ) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/cases/#{AWS.Util.encode_uri(case_id)}/related-items/#{AWS.Util.encode_uri(related_item_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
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
      200
    )
  end

  @doc """
  Deletes a Cases template.

  You can delete up to 100 templates per domain.

  After a Cases template is deleted:

    * You can still retrieve the template by calling `GetTemplate`.

    * You cannot update the template.

    * You cannot create a case by using the deleted template.

    * Deleted templates are not included in the `ListTemplates`
  response.
  """
  @spec delete_template(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_template_request(),
          list()
        ) ::
          {:ok, delete_template_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_template_errors()}
  def delete_template(%Client{} = client, domain_id, template_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/templates/#{AWS.Util.encode_uri(template_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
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
      200
    )
  end

  @doc """
  Returns information about a specific case if it exists.

  To return all fields on the case, omit `fields` or provide an empty list. For a
  case with many fields, the response can be large. If you need only some fields,
  list them in `fields`.
  """
  @spec get_case(map(), String.t() | atom(), String.t() | atom(), get_case_request(), list()) ::
          {:ok, get_case_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_case_errors()}
  def get_case(%Client{} = client, case_id, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/cases/#{AWS.Util.encode_uri(case_id)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
      ]
      |> Request.build_params(input)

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
  Returns the audit history about a specific case if it exists.
  """
  @spec get_case_audit_events(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          get_case_audit_events_request(),
          list()
        ) ::
          {:ok, get_case_audit_events_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_case_audit_events_errors()}
  def get_case_audit_events(%Client{} = client, case_id, domain_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/cases/#{AWS.Util.encode_uri(case_id)}/audit-history"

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
  Returns the case event publishing configuration.
  """
  @spec get_case_event_configuration(
          map(),
          String.t() | atom(),
          get_case_event_configuration_request(),
          list()
        ) ::
          {:ok, get_case_event_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_case_event_configuration_errors()}
  def get_case_event_configuration(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/case-event-configuration"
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
  Returns information about a specific domain if it exists.
  """
  @spec get_domain(map(), String.t() | atom(), get_domain_request(), list()) ::
          {:ok, get_domain_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_domain_errors()}
  def get_domain(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}"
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
  Returns the details for the requested layout.
  """
  @spec get_layout(map(), String.t() | atom(), String.t() | atom(), get_layout_request(), list()) ::
          {:ok, get_layout_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_layout_errors()}
  def get_layout(%Client{} = client, domain_id, layout_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/layouts/#{AWS.Util.encode_uri(layout_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
      ]
      |> Request.build_params(input)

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
  Returns the merge status of a case.

  Use this operation to track a merge that you started with
  [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html), or to check whether a case is part of a merge before you modify it.

  The operation returns the following, depending on the case:

    * For the primary case or the secondary case of a merge that is
  running, it returns `IN_PROGRESS`.

    * For a case that was merged into another case as the secondary
  case, it returns `COMPLETED`.

    * For any other case, it returns a `ResourceNotFoundException`. This
  includes the primary case after its merge finishes.

  **Endpoints**: See [Connect Customer endpoints and
  quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
  """
  @spec get_merge_cases_status(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          get_merge_cases_status_request(),
          list()
        ) ::
          {:ok, get_merge_cases_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_merge_cases_status_errors()}
  def get_merge_cases_status(%Client{} = client, case_id, domain_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/cases/#{AWS.Util.encode_uri(case_id)}/merge-status"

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
  Returns the details for the requested template.

  Other template APIs are:

    *
  [CreateTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_CreateTemplate.html)     *
  [DeleteTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_DeleteTemplate.html)

    *
  [ListTemplates](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_ListTemplates.html)     *
  [UpdateTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_UpdateTemplate.html)
  """
  @spec get_template(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          get_template_request(),
          list()
        ) ::
          {:ok, get_template_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_template_errors()}
  def get_template(%Client{} = client, domain_id, template_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/templates/#{AWS.Util.encode_uri(template_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
      ]
      |> Request.build_params(input)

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
  Lists all case rules in a Cases domain.

  In the Connect Customer admin website, case rules are known as *case field
  conditions*. For more information about case field conditions, see [Add case field conditions to a case
  template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  """
  @spec list_case_rules(map(), String.t() | atom(), list_case_rules_request(), list()) ::
          {:ok, list_case_rules_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_case_rules_errors()}
  def list_case_rules(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/rules-list/"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists cases for a given contact.
  """
  @spec list_cases_for_contact(
          map(),
          String.t() | atom(),
          list_cases_for_contact_request(),
          list()
        ) ::
          {:ok, list_cases_for_contact_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_cases_for_contact_errors()}
  def list_cases_for_contact(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/list-cases-for-contact"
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
  Lists all cases domains in the Amazon Web Services account.

  Each list item is a condensed summary object of the domain.
  """
  @spec list_domains(map(), list_domains_request(), list()) ::
          {:ok, list_domains_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_domains_errors()}
  def list_domains(%Client{} = client, input, options \\ []) do
    url_path = "/domains-list"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all of the field options for a field identifier in the domain.
  """
  @spec list_field_options(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          list_field_options_request(),
          list()
        ) ::
          {:ok, list_field_options_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_field_options_errors()}
  def list_field_options(%Client{} = client, domain_id, field_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/fields/#{AWS.Util.encode_uri(field_id)}/options-list"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"},
        {"values", "values"}
      ]
      |> Request.build_params(input)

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
  Lists all fields in a Cases domain.
  """
  @spec list_fields(map(), String.t() | atom(), list_fields_request(), list()) ::
          {:ok, list_fields_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_fields_errors()}
  def list_fields(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/fields-list"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists all layouts in the given cases domain.

  Each list item is a condensed summary object of the layout.
  """
  @spec list_layouts(map(), String.t() | atom(), list_layouts_request(), list()) ::
          {:ok, list_layouts_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_layouts_errors()}
  def list_layouts(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/layouts-list"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"}
      ]
      |> Request.build_params(input)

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
  Lists tags for a resource.
  """
  @spec list_tags_for_resource(map(), String.t() | atom(), list()) ::
          {:ok, list_tags_for_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_for_resource_errors()}
  def list_tags_for_resource(%Client{} = client, arn, options \\ []) do
    url_path = "/tags/#{AWS.Util.encode_uri(arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists all of the templates in a Cases domain.

  Each list item is a condensed summary object of the template.

  Other template APIs are:

    *
  [CreateTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_CreateTemplate.html)     *
  [DeleteTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_DeleteTemplate.html)

    *
  [GetTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_GetTemplate.html)     *
  [UpdateTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_UpdateTemplate.html)
  """
  @spec list_templates(map(), String.t() | atom(), list_templates_request(), list()) ::
          {:ok, list_templates_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_templates_errors()}
  def list_templates(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/templates-list"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"maxResults", "maxResults"},
        {"nextToken", "nextToken"},
        {"status", "status"}
      ]
      |> Request.build_params(input)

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
  Adds case event publishing configuration.

  For a complete list of fields you can add to the event message, see [Create case fields](https://docs.aws.amazon.com/connect/latest/adminguide/case-fields.html)
  in the *Connect Customer Administrator Guide*.
  """
  @spec put_case_event_configuration(
          map(),
          String.t() | atom(),
          put_case_event_configuration_request(),
          list()
        ) ::
          {:ok, put_case_event_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_case_event_configuration_errors()}
  def put_case_event_configuration(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/case-event-configuration"
    headers = []
    custom_headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Searches for related items across all cases within a domain.

  This is a global search operation that returns related items from multiple
  cases, unlike the case-specific
  [SearchRelatedItems](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_SearchRelatedItems.html) API.

  ## Use cases

  Following are common uses cases for this API:

    * Find cases with similar issues across the domain. For example,
  search for all cases containing comments about "product defect" to identify
  patterns and existing solutions.

    * Locate all cases associated with specific contacts or orders. For
  example, find all cases linked to a contactArn to understand the complete
  customer journey.

    * Monitor SLA compliance across cases. For example, search for all
  cases with "Active" SLA status to prioritize remediation efforts.

  ## Important things to know

    * This API returns case identifiers, not complete case objects. To
  retrieve full case details, you must make additional calls to the
  [GetCase](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_GetCase.html)
  API for each returned case ID.

    * This API searches across related items content, not case fields.
  Use the
  [SearchCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_SearchCases.html) API to search within case field values.

  **Endpoints**: See [Connect Customer endpoints and
  quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
  """
  @spec search_all_related_items(
          map(),
          String.t() | atom(),
          search_all_related_items_request(),
          list()
        ) ::
          {:ok, search_all_related_items_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, search_all_related_items_errors()}
  def search_all_related_items(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/related-items-search"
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
  Searches for cases within their associated Cases domain.

  Search results are returned as a paginated list of abridged case documents.

  For `customer_id` you must provide the full customer profile ARN in this format:
  ` arn:aws:profile:your AWS Region:your AWS account ID:domains/profiles domain
  name/profiles/profile ID`.
  """
  @spec search_cases(map(), String.t() | atom(), search_cases_request(), list()) ::
          {:ok, search_cases_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, search_cases_errors()}
  def search_cases(%Client{} = client, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/cases-search"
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
  Searches for related items that are associated with a case.

  If no filters are provided, this returns all related items associated with a
  case.
  """
  @spec search_related_items(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          search_related_items_request(),
          list()
        ) ::
          {:ok, search_related_items_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, search_related_items_errors()}
  def search_related_items(%Client{} = client, case_id, domain_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/cases/#{AWS.Util.encode_uri(case_id)}/related-items-search"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
      ]
      |> Request.build_params(input)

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
  Merges a secondary case into a primary case.

  The primary case, which you specify in the request URI, remains active. Both
  cases must belong to the same domain.

  The merge runs asynchronously. To track its progress, call
  [GetMergeCasesStatus](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_GetMergeCasesStatus.html). When the merge finishes, the selected field values and related items from the
  secondary case are on the primary case, the two cases are linked, and the
  secondary case is closed. Both cases record the merge in their audit history.
  For more information, see
  [GetCaseAuditEvents](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_GetCaseAuditEvents.html).

  ## Important things to know

    * Both cases must have the same customer, or at least one of them
  must have no customer.

    * While the merge runs, you can't modify the secondary case or its
  related items, and you can't delete the primary case. These requests return a
  `ConflictException`.

    * After the merge, the secondary case can be reopened, updated, and
  deleted, but it can't be merged again.

  The request fails with a `ValidationException`, and no merge starts, if:

    * The primary case and the secondary case are the same case.

    * Either case is closed.

    * Both cases have a customer, and the customers are different.

    * `fieldsConfiguration` selects a field that can't be merged, or a
  field that the secondary case doesn't have.

    * After the merge, the primary case would have more than 500 field
  values, or would exceed the maximum case size.

  The request fails with a `ServiceQuotaExceededException` if, after the merge,
  either case would exceed the quota for related items per case. For the primary
  case, the count is its existing related items, plus the related items moved from
  the secondary case, plus the new case link. See [Connect Customer Cases quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#cases-quotas).

  The request fails with a `ConflictException` if either case is already part of a
  merge that is running, or was previously merged into another case as the
  secondary case.

  **Endpoints**: See [Connect Customer endpoints and quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
  """
  @spec start_merge_cases(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          start_merge_cases_request(),
          list()
        ) ::
          {:ok, start_merge_cases_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_merge_cases_errors()}
  def start_merge_cases(%Client{} = client, case_id, domain_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/cases/#{AWS.Util.encode_uri(case_id)}/merge"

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
  Adds tags to a resource.
  """
  @spec tag_resource(map(), String.t() | atom(), tag_resource_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, tag_resource_errors()}
  def tag_resource(%Client{} = client, arn, input, options \\ []) do
    url_path = "/tags/#{AWS.Util.encode_uri(arn)}"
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
  Untags a resource.
  """
  @spec untag_resource(map(), String.t() | atom(), untag_resource_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, untag_resource_errors()}
  def untag_resource(%Client{} = client, arn, input, options \\ []) do
    url_path = "/tags/#{AWS.Util.encode_uri(arn)}"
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
      200
    )
  end

  @doc """
  If you provide a value for `PerformedBy.UserArn`, you must also have the
  [connect:DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html) permission on the user ARN that you provide.

  Updates the values of fields on a case. Fields to be updated are received as an
  array of id/value pairs identical to the `CreateCase` input.

  You can also update the title, status, and customer profile of the case through
  the top-level `title`, `status`, and `customerId` parameters. Don't set the same
  value both at the top level and in `fields`.

  If the case is the secondary case of a merge that is running, the request fails
  with a `ConflictException`. For more information, see
  [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html).

  If the action is successful, the service sends back an HTTP 200 response with an
  empty HTTP body.
  """
  @spec update_case(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_case_request(),
          list()
        ) ::
          {:ok, update_case_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_case_errors()}
  def update_case(%Client{} = client, case_id, domain_id, input, options \\ []) do
    url_path = "/domains/#{AWS.Util.encode_uri(domain_id)}/cases/#{AWS.Util.encode_uri(case_id)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
      ]
      |> Request.build_params(input)

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates a case rule.

  In the Connect Customer admin website, case rules are known as *case field
  conditions*. For more information about case field conditions, see [Add case field conditions to a case
  template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
  """
  @spec update_case_rule(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_case_rule_request(),
          list()
        ) ::
          {:ok, update_case_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_case_rule_errors()}
  def update_case_rule(%Client{} = client, case_rule_id, domain_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/case-rules/#{AWS.Util.encode_uri(case_rule_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
      ]
      |> Request.build_params(input)

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates the properties of an existing field.
  """
  @spec update_field(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_field_request(),
          list()
        ) ::
          {:ok, update_field_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_field_errors()}
  def update_field(%Client{} = client, domain_id, field_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/fields/#{AWS.Util.encode_uri(field_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
      ]
      |> Request.build_params(input)

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates the attributes of an existing layout.

  If the action is successful, the service sends back an HTTP 200 response with an
  empty HTTP body.

  A `ValidationException` is returned when you add non-existent `fieldIds` to a
  layout.

  Title and Status fields cannot be part of layouts because they are not
  configurable.
  """
  @spec update_layout(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_layout_request(),
          list()
        ) ::
          {:ok, update_layout_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_layout_errors()}
  def update_layout(%Client{} = client, domain_id, layout_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/layouts/#{AWS.Util.encode_uri(layout_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
      ]
      |> Request.build_params(input)

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates the content of a related item associated with a case.

  The following related item types are supported:

    * **Comment** - Update the text content of an existing comment

    * **Custom** - Update the fields of a custom related item. You can
  add, modify, and remove fields from a custom related item. There's a quota for
  the number of fields allowed in a Custom type related item. See [Connect Customer Cases
  quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#cases-quotas).

    * **Sla** - Update the target duration (`targetSlaMinutes`) of an
  SLA. The new deadline counts from the SLA's creation time, not from when you
  make the update. When you update the SLA, Cases recalculates its status against
  the new deadline: an open SLA becomes Active or Overdue, and a completed SLA
  becomes Met or NotMet.

  ## Important things to know

    * When updating a Custom related item, all existing and new fields,
  and their associated values should be included in the request. Fields not
  included as part of this request will be removed.

    * If you provide a value for `performedBy.userArn`, you must also
  have
  [DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html) permission on the ARN of the user that you provide.

    * [System case
  fields](https://docs.aws.amazon.com/connect/latest/adminguide/case-fields.html#system-case-fields)
  cannot be used in a custom related item.

    * If the case is the secondary case of a merge that is running, the
  request fails with a `ConflictException`. For more information, see
  [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html). 

  **Endpoints**: See [Connect Customer endpoints and
  quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
  """
  @spec update_related_item(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          update_related_item_request(),
          list()
        ) ::
          {:ok, update_related_item_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_related_item_errors()}
  def update_related_item(
        %Client{} = client,
        case_id,
        domain_id,
        related_item_id,
        input,
        options \\ []
      ) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/cases/#{AWS.Util.encode_uri(case_id)}/related-items/#{AWS.Util.encode_uri(related_item_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
      ]
      |> Request.build_params(input)

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end

  @doc """
  Updates the attributes of an existing template.

  The template attributes that can be modified include `name`, `description`,
  `layoutConfiguration`, `requiredFields`, and `status`. At least one of these
  attributes must not be null. If a null value is provided for a given attribute,
  that attribute is ignored and its current value is preserved.

  Other template APIs are:

    *
  [CreateTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_CreateTemplate.html)     *
  [DeleteTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_DeleteTemplate.html)

    *
  [GetTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_GetTemplate.html)     *
  [ListTemplates](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_ListTemplates.html)
  """
  @spec update_template(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_template_request(),
          list()
        ) ::
          {:ok, update_template_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_template_errors()}
  def update_template(%Client{} = client, domain_id, template_id, input, options \\ []) do
    url_path =
      "/domains/#{AWS.Util.encode_uri(domain_id)}/templates/#{AWS.Util.encode_uri(template_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"identifierType", "identifierType"}
      ]
      |> Request.build_params(input)

    meta = metadata()

    Request.request_rest(
      client,
      meta,
      :put,
      url_path,
      query_params,
      custom_headers ++ headers,
      input,
      options,
      200
    )
  end
end
