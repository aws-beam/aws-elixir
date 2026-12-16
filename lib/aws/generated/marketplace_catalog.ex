# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.MarketplaceCatalog do
  @moduledoc """
  Catalog API actions allow you to manage your entities through list, describe,
  and
  update capabilities.

  An *entity* can be a product or an offer on AWS Marketplace.

  You can automate your entity update process by integrating the AWS Marketplace
  Catalog
  API with your AWS Marketplace product build or deployment pipelines. You can
  also create
  your own applications on top of the Catalog API to manage your products on AWS
  Marketplace.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:

      a_m_i_security_filters() :: %{
        "DeliveryOptionId" => String.t() | atom()
      }

  """
  @type a_m_i_security_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      a_m_i_security_summary() :: %{
        "DeliveryOptionId" => String.t() | atom()
      }

  """
  @type a_m_i_security_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      access_denied_exception() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      additional_resource() :: %{
        "Text" => String.t() | atom(),
        "Type" => String.t() | atom(),
        "Url" => String.t() | atom()
      }

  """
  @type additional_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      additional_resources_alternative() :: %{
        "Rationale" => String.t() | atom(),
        "Value" => list(additional_resource())
      }

  """
  @type additional_resources_alternative() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ami_product_entity_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type ami_product_entity_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ami_product_filters() :: %{
        "EntityId" => ami_product_entity_id_filter(),
        "LastModifiedDate" => ami_product_last_modified_date_filter(),
        "ProductTitle" => ami_product_title_filter(),
        "Visibility" => ami_product_visibility_filter()
      }

  """
  @type ami_product_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ami_product_last_modified_date_filter() :: %{
        "DateRange" => ami_product_last_modified_date_filter_date_range()
      }

  """
  @type ami_product_last_modified_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ami_product_last_modified_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type ami_product_last_modified_date_filter_date_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ami_product_sort() :: %{
        "SortBy" => list(any()),
        "SortOrder" => list(any())
      }

  """
  @type ami_product_sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ami_product_summary() :: %{
        "ProductTitle" => String.t() | atom(),
        "Visibility" => list(any())
      }

  """
  @type ami_product_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ami_product_title_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type ami_product_title_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ami_product_visibility_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type ami_product_visibility_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      assessment_summary() :: %{
        "AssessmentArn" => String.t() | atom(),
        "AssessmentId" => String.t() | atom(),
        "AssessmentResult" => list(any()),
        "AssessmentTargetSummary" => assessment_target_summary(),
        "CreatedAt" => String.t() | atom(),
        "ExpiresAt" => String.t() | atom(),
        "FrameworkId" => String.t() | atom(),
        "FrameworkSummary" => list()
      }

  """
  @type assessment_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      assessment_target_filter() :: %{
        "ChangeSetId" => String.t() | atom(),
        "EntityId" => String.t() | atom(),
        "EntityIds" => list(String.t() | atom())
      }

  """
  @type assessment_target_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      assessment_target_summary() :: %{
        "ChangeSetId" => String.t() | atom(),
        "EntityId" => String.t() | atom()
      }

  """
  @type assessment_target_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_describe_entities_request() :: %{
        required("EntityRequestList") => list(entity_request())
      }

  """
  @type batch_describe_entities_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_describe_entities_response() :: %{
        "EntityDetails" => map(),
        "Errors" => map()
      }

  """
  @type batch_describe_entities_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_describe_error_detail() :: %{
        "ErrorCode" => String.t() | atom(),
        "ErrorMessage" => String.t() | atom()
      }

  """
  @type batch_describe_error_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cancel_change_set_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("ChangeSetId") => String.t() | atom()
      }

  """
  @type cancel_change_set_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cancel_change_set_response() :: %{
        "ChangeSetArn" => String.t() | atom(),
        "ChangeSetId" => String.t() | atom()
      }

  """
  @type cancel_change_set_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      case_studies_alternative() :: %{
        "Rationale" => String.t() | atom(),
        "Value" => list(listing_case_study())
      }

  """
  @type case_studies_alternative() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      change() :: %{
        "ChangeName" => String.t() | atom(),
        "ChangeType" => String.t() | atom(),
        "Details" => String.t() | atom(),
        "DetailsDocument" => any(),
        "Entity" => entity(),
        "EntityTags" => list(tag())
      }

  """
  @type change() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      change_set_summary_list_item() :: %{
        "ChangeSetArn" => String.t() | atom(),
        "ChangeSetId" => String.t() | atom(),
        "ChangeSetName" => String.t() | atom(),
        "EndTime" => String.t() | atom(),
        "EntityIdList" => list(String.t() | atom()),
        "FailureCode" => list(any()),
        "StartTime" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type change_set_summary_list_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      change_summary() :: %{
        "ChangeName" => String.t() | atom(),
        "ChangeType" => String.t() | atom(),
        "Details" => String.t() | atom(),
        "DetailsDocument" => any(),
        "Entity" => entity(),
        "ErrorDetailList" => list(error_detail())
      }

  """
  @type change_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      container_product_entity_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type container_product_entity_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      container_product_filters() :: %{
        "EntityId" => container_product_entity_id_filter(),
        "LastModifiedDate" => container_product_last_modified_date_filter(),
        "ProductTitle" => container_product_title_filter(),
        "Visibility" => container_product_visibility_filter()
      }

  """
  @type container_product_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      container_product_last_modified_date_filter() :: %{
        "DateRange" => container_product_last_modified_date_filter_date_range()
      }

  """
  @type container_product_last_modified_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      container_product_last_modified_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type container_product_last_modified_date_filter_date_range() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      container_product_sort() :: %{
        "SortBy" => list(any()),
        "SortOrder" => list(any())
      }

  """
  @type container_product_sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      container_product_summary() :: %{
        "ProductTitle" => String.t() | atom(),
        "Visibility" => list(any())
      }

  """
  @type container_product_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      container_product_title_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type container_product_title_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      container_product_visibility_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type container_product_visibility_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      container_security_filters() :: %{
        "DeliveryOptionId" => String.t() | atom()
      }

  """
  @type container_security_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      container_security_summary() :: %{
        "DeliveryOptionId" => String.t() | atom()
      }

  """
  @type container_security_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      content_recommendation() :: %{
        "Alternatives" => list(),
        "Findings" => list(listing_finding()),
        "FollowUpQuestions" => list(follow_up_question()),
        "Status" => list(any())
      }

  """
  @type content_recommendation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      control_assessment() :: %{
        "ControlAssessmentResult" => list(any()),
        "ControlId" => String.t() | atom(),
        "ControlSummary" => list(),
        "Errors" => list(control_error()),
        "VerificationSource" => list(any())
      }

  """
  @type control_assessment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      control_error() :: %{
        "Code" => String.t() | atom(),
        "Message" => String.t() | atom(),
        "Scope" => list(error_scope())
      }

  """
  @type control_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      control_input() :: %{
        "ControlId" => String.t() | atom(),
        "Input" => any()
      }

  """
  @type control_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_product_entity_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type data_product_entity_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_product_filters() :: %{
        "EntityId" => data_product_entity_id_filter(),
        "LastModifiedDate" => data_product_last_modified_date_filter(),
        "ProductTitle" => data_product_title_filter(),
        "Visibility" => data_product_visibility_filter()
      }

  """
  @type data_product_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_product_last_modified_date_filter() :: %{
        "DateRange" => data_product_last_modified_date_filter_date_range()
      }

  """
  @type data_product_last_modified_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_product_last_modified_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type data_product_last_modified_date_filter_date_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_product_sort() :: %{
        "SortBy" => list(any()),
        "SortOrder" => list(any())
      }

  """
  @type data_product_sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_product_summary() :: %{
        "ProductTitle" => String.t() | atom(),
        "Visibility" => list(any())
      }

  """
  @type data_product_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_product_title_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type data_product_title_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_product_visibility_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type data_product_visibility_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_resource_policy_request() :: %{
        required("ResourceArn") => String.t() | atom()
      }

  """
  @type delete_resource_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_resource_policy_response() :: %{}

  """
  @type delete_resource_policy_response() :: %{}

  @typedoc """

  ## Example:

      describe_assessment_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("AssessmentIdentifier") => String.t() | atom(),
        required("Catalog") => String.t() | atom()
      }

  """
  @type describe_assessment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_assessment_response() :: %{
        "AssessmentArn" => String.t() | atom(),
        "AssessmentId" => String.t() | atom(),
        "AssessmentResult" => list(any()),
        "AssessmentTargetSummary" => assessment_target_summary(),
        "ControlAssessments" => list(control_assessment()),
        "CreatedAt" => String.t() | atom(),
        "ExpiresAt" => String.t() | atom(),
        "FrameworkId" => String.t() | atom(),
        "FrameworkSummary" => list(),
        "NextToken" => String.t() | atom()
      }

  """
  @type describe_assessment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_change_set_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("ChangeSetId") => String.t() | atom()
      }

  """
  @type describe_change_set_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_change_set_response() :: %{
        "ChangeSet" => list(change_summary()),
        "ChangeSetArn" => String.t() | atom(),
        "ChangeSetId" => String.t() | atom(),
        "ChangeSetName" => String.t() | atom(),
        "EndTime" => String.t() | atom(),
        "FailureCode" => list(any()),
        "FailureDescription" => String.t() | atom(),
        "Intent" => list(any()),
        "StartTime" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type describe_change_set_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_entity_request() :: %{
        required("Catalog") => String.t() | atom(),
        required("EntityId") => String.t() | atom()
      }

  """
  @type describe_entity_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      describe_entity_response() :: %{
        "Details" => String.t() | atom(),
        "DetailsDocument" => any(),
        "EntityArn" => String.t() | atom(),
        "EntityIdentifier" => String.t() | atom(),
        "EntityType" => String.t() | atom(),
        "LastModifiedDate" => String.t() | atom()
      }

  """
  @type describe_entity_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      entity() :: %{
        "Identifier" => String.t() | atom(),
        "Type" => String.t() | atom()
      }

  """
  @type entity() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      entity_detail() :: %{
        "DetailsDocument" => any(),
        "EntityArn" => String.t() | atom(),
        "EntityIdentifier" => String.t() | atom(),
        "EntityType" => String.t() | atom(),
        "LastModifiedDate" => String.t() | atom()
      }

  """
  @type entity_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      entity_request() :: %{
        "Catalog" => String.t() | atom(),
        "EntityId" => String.t() | atom()
      }

  """
  @type entity_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      entity_summary() :: %{
        "AmiProductSummary" => ami_product_summary(),
        "ContainerProductSummary" => container_product_summary(),
        "DataProductSummary" => data_product_summary(),
        "EntityArn" => String.t() | atom(),
        "EntityId" => String.t() | atom(),
        "EntityType" => String.t() | atom(),
        "ExpressPrivateOfferConfigurationSummary" => express_private_offer_configuration_summary(),
        "LastModifiedDate" => String.t() | atom(),
        "MachineLearningProductSummary" => machine_learning_product_summary(),
        "Name" => String.t() | atom(),
        "OfferSetSummary" => offer_set_summary(),
        "OfferSummary" => offer_summary(),
        "PrincipalOfferSummary" => principal_offer_summary(),
        "ResaleAuthorizationSummary" => resale_authorization_summary(),
        "SaaSProductSummary" => saa_s_product_summary(),
        "SubsidiaryAuthorizationSummary" => subsidiary_authorization_summary(),
        "Visibility" => String.t() | atom()
      }

  """
  @type entity_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      error_detail() :: %{
        "ErrorCode" => String.t() | atom(),
        "ErrorMessage" => String.t() | atom()
      }

  """
  @type error_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      error_scope() :: %{
        "Name" => String.t() | atom(),
        "Value" => String.t() | atom()
      }

  """
  @type error_scope() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      express_private_offer_configuration_entity_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type express_private_offer_configuration_entity_id_filter() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      express_private_offer_configuration_filters() :: %{
        "EntityId" => express_private_offer_configuration_entity_id_filter(),
        "ProductId" => express_private_offer_configuration_product_id_filter(),
        "State" => express_private_offer_configuration_state_filter()
      }

  """
  @type express_private_offer_configuration_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      express_private_offer_configuration_product_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type express_private_offer_configuration_product_id_filter() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      express_private_offer_configuration_sort() :: %{
        "SortBy" => list(any()),
        "SortOrder" => list(any())
      }

  """
  @type express_private_offer_configuration_sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      express_private_offer_configuration_state_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type express_private_offer_configuration_state_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      express_private_offer_configuration_summary() :: %{
        "ProductId" => String.t() | atom(),
        "State" => list(any())
      }

  """
  @type express_private_offer_configuration_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      feature_recommendation() :: %{
        "Action" => String.t() | atom(),
        "FeatureId" => list(any()),
        "Rationale" => String.t() | atom(),
        "Severity" => list(any()),
        "Status" => list(any())
      }

  """
  @type feature_recommendation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      feature_recommendations() :: %{
        "Recommendations" => list(feature_recommendation())
      }

  """
  @type feature_recommendations() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      filter() :: %{
        "Name" => String.t() | atom(),
        "ValueList" => list(String.t() | atom())
      }

  """
  @type filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      follow_up_question() :: %{
        "Justification" => String.t() | atom(),
        "Question" => String.t() | atom()
      }

  """
  @type follow_up_question() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resource_policy_request() :: %{
        required("ResourceArn") => String.t() | atom()
      }

  """
  @type get_resource_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resource_policy_response() :: %{
        "Policy" => String.t() | atom()
      }

  """
  @type get_resource_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_service_exception() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type internal_service_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_assessments_request() :: %{
        optional("AssessmentTargetFilter") => assessment_target_filter(),
        optional("FrameworkFilters") => list(),
        optional("FrameworkId") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        required("Catalog") => String.t() | atom()
      }

  """
  @type list_assessments_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_assessments_response() :: %{
        "AssessmentSummaryList" => list(assessment_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_assessments_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_change_sets_request() :: %{
        optional("FilterList") => list(filter()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("Sort") => sort(),
        required("Catalog") => String.t() | atom()
      }

  """
  @type list_change_sets_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_change_sets_response() :: %{
        "ChangeSetSummaryList" => list(change_set_summary_list_item()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_change_sets_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_entities_request() :: %{
        optional("EntityTypeFilters") => list(),
        optional("EntityTypeSort") => list(),
        optional("FilterList") => list(filter()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("OwnershipType") => list(any()),
        optional("Sort") => sort(),
        required("Catalog") => String.t() | atom(),
        required("EntityType") => String.t() | atom()
      }

  """
  @type list_entities_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_entities_response() :: %{
        "EntitySummaryList" => list(entity_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_entities_response() :: %{(String.t() | atom()) => any()}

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

      listing_case_study() :: %{
        "Id" => String.t() | atom(),
        "Rationale" => String.t() | atom(),
        "Title" => String.t() | atom()
      }

  """
  @type listing_case_study() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      listing_finding() :: %{
        "Action" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "Severity" => list(any()),
        "Status" => list(any())
      }

  """
  @type listing_finding() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      listing_quality_summary() :: %{
        "EntityRevision" => String.t() | atom(),
        "Tier" => list(any())
      }

  """
  @type listing_quality_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      listing_recommendations_summary() :: %{
        "EntityRevision" => String.t() | atom(),
        "Tier" => list(any())
      }

  """
  @type listing_recommendations_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      listing_use_case() :: %{
        "Group" => String.t() | atom(),
        "Id" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "Rank" => integer(),
        "Rationale" => String.t() | atom(),
        "Subgroup" => String.t() | atom(),
        "UseCaseDetails" => String.t() | atom()
      }

  """
  @type listing_use_case() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      machine_learning_product_entity_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type machine_learning_product_entity_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      machine_learning_product_filters() :: %{
        "EntityId" => machine_learning_product_entity_id_filter(),
        "LastModifiedDate" => machine_learning_product_last_modified_date_filter(),
        "ProductTitle" => machine_learning_product_title_filter(),
        "Visibility" => machine_learning_product_visibility_filter()
      }

  """
  @type machine_learning_product_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      machine_learning_product_last_modified_date_filter() :: %{
        "DateRange" => machine_learning_product_last_modified_date_filter_date_range()
      }

  """
  @type machine_learning_product_last_modified_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      machine_learning_product_last_modified_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type machine_learning_product_last_modified_date_filter_date_range() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      machine_learning_product_sort() :: %{
        "SortBy" => list(any()),
        "SortOrder" => list(any())
      }

  """
  @type machine_learning_product_sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      machine_learning_product_summary() :: %{
        "ProductTitle" => String.t() | atom(),
        "Visibility" => list(any())
      }

  """
  @type machine_learning_product_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      machine_learning_product_title_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type machine_learning_product_title_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      machine_learning_product_visibility_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type machine_learning_product_visibility_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_availability_end_date_filter() :: %{
        "DateRange" => offer_availability_end_date_filter_date_range()
      }

  """
  @type offer_availability_end_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_availability_end_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type offer_availability_end_date_filter_date_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_buyer_accounts_filter() :: %{
        "WildCardValue" => String.t() | atom()
      }

  """
  @type offer_buyer_accounts_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_created_by_source_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type offer_created_by_source_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_entity_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type offer_entity_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_filters() :: %{
        "AvailabilityEndDate" => offer_availability_end_date_filter(),
        "BuyerAccounts" => offer_buyer_accounts_filter(),
        "CreatedBySource" => offer_created_by_source_filter(),
        "EntityId" => offer_entity_id_filter(),
        "LastModifiedDate" => offer_last_modified_date_filter(),
        "Name" => offer_name_filter(),
        "OfferSetId" => offer_set_id_filter(),
        "ProductId" => offer_product_id_filter(),
        "ReleaseDate" => offer_release_date_filter(),
        "ResaleAuthorizationId" => offer_resale_authorization_id_filter(),
        "State" => offer_state_filter(),
        "SubsidiaryAuthorizationId" => offer_subsidiary_authorization_id_filter(),
        "TargetAgreementId" => offer_target_agreement_id_filter(),
        "TargetAgreementIntent" => offer_target_agreement_intent_filter(),
        "Targeting" => offer_targeting_filter()
      }

  """
  @type offer_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_last_modified_date_filter() :: %{
        "DateRange" => offer_last_modified_date_filter_date_range()
      }

  """
  @type offer_last_modified_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_last_modified_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type offer_last_modified_date_filter_date_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_name_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type offer_name_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_product_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type offer_product_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_release_date_filter() :: %{
        "DateRange" => offer_release_date_filter_date_range()
      }

  """
  @type offer_release_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_release_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type offer_release_date_filter_date_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_resale_authorization_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type offer_resale_authorization_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_associated_offer_ids_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type offer_set_associated_offer_ids_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_entity_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type offer_set_entity_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_filters() :: %{
        "AssociatedOfferIds" => offer_set_associated_offer_ids_filter(),
        "EntityId" => offer_set_entity_id_filter(),
        "LastModifiedDate" => offer_set_last_modified_date_filter(),
        "Name" => offer_set_name_filter(),
        "ReleaseDate" => offer_set_release_date_filter(),
        "SolutionId" => offer_set_solution_id_filter(),
        "State" => offer_set_state_filter()
      }

  """
  @type offer_set_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type offer_set_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_last_modified_date_filter() :: %{
        "DateRange" => offer_set_last_modified_date_filter_date_range()
      }

  """
  @type offer_set_last_modified_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_last_modified_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type offer_set_last_modified_date_filter_date_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_name_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type offer_set_name_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_release_date_filter() :: %{
        "DateRange" => offer_set_release_date_filter_date_range()
      }

  """
  @type offer_set_release_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_release_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type offer_set_release_date_filter_date_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_solution_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type offer_set_solution_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_sort() :: %{
        "SortBy" => list(any()),
        "SortOrder" => list(any())
      }

  """
  @type offer_set_sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_state_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type offer_set_state_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_set_summary() :: %{
        "AssociatedOfferIds" => list(String.t() | atom()),
        "Name" => String.t() | atom(),
        "ReleaseDate" => String.t() | atom(),
        "SolutionId" => String.t() | atom(),
        "State" => list(any())
      }

  """
  @type offer_set_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_sort() :: %{
        "SortBy" => list(any()),
        "SortOrder" => list(any())
      }

  """
  @type offer_sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_state_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type offer_state_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_subsidiary_authorization_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type offer_subsidiary_authorization_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_summary() :: %{
        "AvailabilityEndDate" => String.t() | atom(),
        "BuyerAccounts" => list(String.t() | atom()),
        "CreatedBySource" => list(any()),
        "Name" => String.t() | atom(),
        "OfferSetId" => String.t() | atom(),
        "ProductId" => String.t() | atom(),
        "ReleaseDate" => String.t() | atom(),
        "ResaleAuthorizationId" => String.t() | atom(),
        "State" => list(any()),
        "SubsidiaryAuthorizationId" => String.t() | atom(),
        "TargetAgreementId" => String.t() | atom(),
        "TargetAgreementIntent" => list(any()),
        "Targeting" => list(list(any())())
      }

  """
  @type offer_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_target_agreement_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type offer_target_agreement_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_target_agreement_intent_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type offer_target_agreement_intent_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      offer_targeting_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type offer_targeting_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_acceptance_strategy_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type principal_offer_acceptance_strategy_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_availability_end_date_filter() :: %{
        "DateRange" => principal_offer_availability_end_date_filter_date_range()
      }

  """
  @type principal_offer_availability_end_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_availability_end_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type principal_offer_availability_end_date_filter_date_range() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      principal_offer_buyer_accounts_filter() :: %{
        "WildCardValue" => String.t() | atom()
      }

  """
  @type principal_offer_buyer_accounts_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_entity_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type principal_offer_entity_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_filters() :: %{
        "AcceptanceStrategy" => principal_offer_acceptance_strategy_filter(),
        "AvailabilityEndDate" => principal_offer_availability_end_date_filter(),
        "BuyerAccounts" => principal_offer_buyer_accounts_filter(),
        "EntityId" => principal_offer_entity_id_filter(),
        "LastModifiedDate" => principal_offer_last_modified_date_filter(),
        "Name" => principal_offer_name_filter(),
        "ReleaseDate" => principal_offer_release_date_filter(),
        "State" => principal_offer_state_filter(),
        "TargetAgreementId" => principal_offer_target_agreement_id_filter(),
        "TargetAgreementIntent" => principal_offer_target_agreement_intent_filter()
      }

  """
  @type principal_offer_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_last_modified_date_filter() :: %{
        "DateRange" => principal_offer_last_modified_date_filter_date_range()
      }

  """
  @type principal_offer_last_modified_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_last_modified_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type principal_offer_last_modified_date_filter_date_range() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      principal_offer_name_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type principal_offer_name_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_release_date_filter() :: %{
        "DateRange" => principal_offer_release_date_filter_date_range()
      }

  """
  @type principal_offer_release_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_release_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type principal_offer_release_date_filter_date_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_sort() :: %{
        "SortBy" => list(any()),
        "SortOrder" => list(any())
      }

  """
  @type principal_offer_sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_state_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type principal_offer_state_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_summary() :: %{
        "AcceptanceStrategy" => list(any()),
        "AvailabilityEndDate" => String.t() | atom(),
        "BuyerAccounts" => list(String.t() | atom()),
        "Name" => String.t() | atom(),
        "ReleaseDate" => String.t() | atom(),
        "State" => list(any()),
        "TargetAgreementId" => String.t() | atom(),
        "TargetAgreementIntent" => list(any())
      }

  """
  @type principal_offer_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_target_agreement_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type principal_offer_target_agreement_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      principal_offer_target_agreement_intent_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type principal_offer_target_agreement_intent_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      product_content_recommendations() :: %{
        "AdditionalResources" => content_recommendation(),
        "Categories" => content_recommendation(),
        "Citations" => list(recommendation_citation()),
        "Highlights" => content_recommendation(),
        "LongDescription" => content_recommendation(),
        "ProductTitle" => content_recommendation(),
        "SearchKeywords" => content_recommendation(),
        "ShortDescription" => content_recommendation(),
        "SupportDescription" => content_recommendation()
      }

  """
  @type product_content_recommendations() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_resource_policy_request() :: %{
        required("Policy") => String.t() | atom(),
        required("ResourceArn") => String.t() | atom()
      }

  """
  @type put_resource_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_resource_policy_response() :: %{}

  """
  @type put_resource_policy_response() :: %{}

  @typedoc """

  ## Example:

      recommendation_citation() :: %{
        "Url" => String.t() | atom()
      }

  """
  @type recommendation_citation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_availability_end_date_filter() :: %{
        "DateRange" => resale_authorization_availability_end_date_filter_date_range(),
        "ValueList" => list(String.t() | atom())
      }

  """
  @type resale_authorization_availability_end_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_availability_end_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type resale_authorization_availability_end_date_filter_date_range() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      resale_authorization_created_date_filter() :: %{
        "DateRange" => resale_authorization_created_date_filter_date_range(),
        "ValueList" => list(String.t() | atom())
      }

  """
  @type resale_authorization_created_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_created_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type resale_authorization_created_date_filter_date_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_entity_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type resale_authorization_entity_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_filters() :: %{
        "AvailabilityEndDate" => resale_authorization_availability_end_date_filter(),
        "CreatedDate" => resale_authorization_created_date_filter(),
        "EntityId" => resale_authorization_entity_id_filter(),
        "IssuerAccountId" => resale_authorization_issuer_account_id_filter(),
        "LastModifiedDate" => resale_authorization_last_modified_date_filter(),
        "ManufacturerAccountId" => resale_authorization_manufacturer_account_id_filter(),
        "ManufacturerLegalName" => resale_authorization_manufacturer_legal_name_filter(),
        "Name" => resale_authorization_name_filter(),
        "OfferExtendedStatus" => resale_authorization_offer_extended_status_filter(),
        "ProductId" => resale_authorization_product_id_filter(),
        "ProductName" => resale_authorization_product_name_filter(),
        "ResellerAccountID" => resale_authorization_reseller_account_id_filter(),
        "ResellerLegalName" => resale_authorization_reseller_legal_name_filter(),
        "ResellerRole" => resale_authorization_reseller_role_filter(),
        "SourceAuthorization" => resale_authorization_source_authorization_filter(),
        "Status" => resale_authorization_status_filter()
      }

  """
  @type resale_authorization_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_issuer_account_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type resale_authorization_issuer_account_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_last_modified_date_filter() :: %{
        "DateRange" => resale_authorization_last_modified_date_filter_date_range()
      }

  """
  @type resale_authorization_last_modified_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_last_modified_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type resale_authorization_last_modified_date_filter_date_range() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      resale_authorization_manufacturer_account_id_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type resale_authorization_manufacturer_account_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_manufacturer_legal_name_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type resale_authorization_manufacturer_legal_name_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_name_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type resale_authorization_name_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_offer_extended_status_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type resale_authorization_offer_extended_status_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_product_id_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type resale_authorization_product_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_product_name_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type resale_authorization_product_name_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_reseller_account_id_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type resale_authorization_reseller_account_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_reseller_legal_name_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type resale_authorization_reseller_legal_name_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_reseller_role_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type resale_authorization_reseller_role_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_sort() :: %{
        "SortBy" => list(any()),
        "SortOrder" => list(any())
      }

  """
  @type resale_authorization_sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_source_authorization_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type resale_authorization_source_authorization_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_status_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type resale_authorization_status_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resale_authorization_summary() :: %{
        "AvailabilityEndDate" => String.t() | atom(),
        "CreatedDate" => String.t() | atom(),
        "IssuerAccountId" => String.t() | atom(),
        "ManufacturerAccountId" => String.t() | atom(),
        "ManufacturerLegalName" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "OfferExtendedStatus" => String.t() | atom(),
        "ProductId" => String.t() | atom(),
        "ProductName" => String.t() | atom(),
        "ResellerAccountID" => String.t() | atom(),
        "ResellerLegalName" => String.t() | atom(),
        "ResellerRole" => list(any()),
        "SourceAuthorization" => String.t() | atom(),
        "Status" => list(any())
      }

  """
  @type resale_authorization_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_in_use_exception() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type resource_in_use_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_supported_exception() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type resource_not_supported_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      saa_s_product_entity_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type saa_s_product_entity_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      saa_s_product_filters() :: %{
        "EntityId" => saa_s_product_entity_id_filter(),
        "LastModifiedDate" => saa_s_product_last_modified_date_filter(),
        "ProductTitle" => saa_s_product_title_filter(),
        "Visibility" => saa_s_product_visibility_filter()
      }

  """
  @type saa_s_product_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      saa_s_product_last_modified_date_filter() :: %{
        "DateRange" => saa_s_product_last_modified_date_filter_date_range()
      }

  """
  @type saa_s_product_last_modified_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      saa_s_product_last_modified_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type saa_s_product_last_modified_date_filter_date_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      saa_s_product_sort() :: %{
        "SortBy" => list(any()),
        "SortOrder" => list(any())
      }

  """
  @type saa_s_product_sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      saa_s_product_summary() :: %{
        "ProductTitle" => String.t() | atom(),
        "Visibility" => list(any())
      }

  """
  @type saa_s_product_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      saa_s_product_title_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type saa_s_product_title_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      saa_s_product_visibility_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type saa_s_product_visibility_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      solution_content_recommendations() :: %{
        "AdditionalResources" => content_recommendation(),
        "CaseStudies" => content_recommendation(),
        "Citations" => list(recommendation_citation()),
        "IntegrationDetails" => content_recommendation(),
        "LongDescription" => content_recommendation(),
        "ShortDescription" => content_recommendation(),
        "Title" => content_recommendation(),
        "UseCases" => content_recommendation()
      }

  """
  @type solution_content_recommendations() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sort() :: %{
        "SortBy" => String.t() | atom(),
        "SortOrder" => list(any())
      }

  """
  @type sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_assessment_request() :: %{
        optional("ClientToken") => String.t() | atom(),
        optional("Controls") => list(control_input()),
        optional("Tags") => map(),
        required("Catalog") => String.t() | atom(),
        required("EntityId") => String.t() | atom(),
        required("FrameworkId") => String.t() | atom()
      }

  """
  @type start_assessment_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_assessment_response() :: %{
        "AssessmentId" => String.t() | atom()
      }

  """
  @type start_assessment_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_change_set_request() :: %{
        optional("ChangeSetName") => String.t() | atom(),
        optional("ChangeSetTags") => list(tag()),
        optional("ClientRequestToken") => String.t() | atom(),
        optional("Intent") => list(any()),
        required("Catalog") => String.t() | atom(),
        required("ChangeSet") => list(change())
      }

  """
  @type start_change_set_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_change_set_response() :: %{
        "ChangeSetArn" => String.t() | atom(),
        "ChangeSetId" => String.t() | atom()
      }

  """
  @type start_change_set_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subsidiary_authorization_created_date_filter() :: %{
        "DateRange" => subsidiary_authorization_created_date_filter_date_range()
      }

  """
  @type subsidiary_authorization_created_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subsidiary_authorization_created_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type subsidiary_authorization_created_date_filter_date_range() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      subsidiary_authorization_entity_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type subsidiary_authorization_entity_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subsidiary_authorization_filters() :: %{
        "CreatedDate" => subsidiary_authorization_created_date_filter(),
        "EntityId" => subsidiary_authorization_entity_id_filter(),
        "LastModifiedDate" => subsidiary_authorization_last_modified_date_filter(),
        "Name" => subsidiary_authorization_name_filter(),
        "ResourceId" => subsidiary_authorization_resource_id_filter(),
        "ResourceName" => subsidiary_authorization_resource_name_filter(),
        "Status" => subsidiary_authorization_status_filter(),
        "SubsidiaryAccountId" => subsidiary_authorization_subsidiary_account_id_filter()
      }

  """
  @type subsidiary_authorization_filters() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subsidiary_authorization_last_modified_date_filter() :: %{
        "DateRange" => subsidiary_authorization_last_modified_date_filter_date_range()
      }

  """
  @type subsidiary_authorization_last_modified_date_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subsidiary_authorization_last_modified_date_filter_date_range() :: %{
        "AfterValue" => String.t() | atom(),
        "BeforeValue" => String.t() | atom()
      }

  """
  @type subsidiary_authorization_last_modified_date_filter_date_range() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      subsidiary_authorization_name_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type subsidiary_authorization_name_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subsidiary_authorization_resource_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type subsidiary_authorization_resource_id_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subsidiary_authorization_resource_name_filter() :: %{
        "ValueList" => list(String.t() | atom()),
        "WildCardValue" => String.t() | atom()
      }

  """
  @type subsidiary_authorization_resource_name_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subsidiary_authorization_sort() :: %{
        "SortBy" => list(any()),
        "SortOrder" => list(any())
      }

  """
  @type subsidiary_authorization_sort() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subsidiary_authorization_status_filter() :: %{
        "ValueList" => list(list(any())())
      }

  """
  @type subsidiary_authorization_status_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subsidiary_authorization_subsidiary_account_id_filter() :: %{
        "ValueList" => list(String.t() | atom())
      }

  """
  @type subsidiary_authorization_subsidiary_account_id_filter() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      subsidiary_authorization_summary() :: %{
        "CreatedDate" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "ResourceId" => String.t() | atom(),
        "ResourceName" => String.t() | atom(),
        "Status" => String.t() | atom(),
        "SubsidiaryAccountId" => String.t() | atom()
      }

  """
  @type subsidiary_authorization_summary() :: %{(String.t() | atom()) => any()}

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

      text_alternative() :: %{
        "Rationale" => String.t() | atom(),
        "Value" => String.t() | atom()
      }

  """
  @type text_alternative() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      text_list_alternative() :: %{
        "Rationale" => String.t() | atom(),
        "Value" => list(String.t() | atom())
      }

  """
  @type text_list_alternative() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      throttling_exception() :: %{
        "Message" => String.t() | atom()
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

      use_cases_alternative() :: %{
        "Rationale" => String.t() | atom(),
        "Value" => list(listing_use_case())
      }

  """
  @type use_cases_alternative() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "Message" => String.t() | atom(),
        "ValidationExceptionFieldList" => list(validation_exception_field())
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception_field() :: %{
        "ChangeType" => String.t() | atom(),
        "EntityId" => String.t() | atom(),
        "EntityType" => String.t() | atom(),
        "Field" => String.t() | atom(),
        "Message" => String.t() | atom(),
        "Reason" => list(any())
      }

  """
  @type validation_exception_field() :: %{(String.t() | atom()) => any()}

  @type batch_describe_entities_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type cancel_change_set_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | resource_in_use_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type delete_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type describe_assessment_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type describe_change_set_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type describe_entity_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_supported_exception()
          | resource_not_found_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type get_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type list_assessments_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type list_change_sets_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type list_entities_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type list_tags_for_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type put_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type start_assessment_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | resource_in_use_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type start_change_set_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | resource_in_use_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type tag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_service_exception()
          | access_denied_exception()

  @type untag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_service_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2018-09-17",
      content_type: "application/json",
      credential_scope: nil,
      endpoint_prefix: "catalog.marketplace",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "Marketplace Catalog",
      signature_version: "v4",
      signing_name: "aws-marketplace",
      target_prefix: nil
    }
  end

  @doc """
  Returns metadata and content for multiple entities.

  This is the Batch version of the `DescribeEntity` API and uses the same IAM
  permission action as `DescribeEntity` API.
  """
  @spec batch_describe_entities(map(), batch_describe_entities_request(), list()) ::
          {:ok, batch_describe_entities_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_describe_entities_errors()}
  def batch_describe_entities(%Client{} = client, input, options \\ []) do
    url_path = "/BatchDescribeEntities"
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
  Used to cancel an open change request.

  Must be sent before the status of the request
  changes to `APPLYING`, the final stage of completing your change request. You
  can describe a change during the 60-day request history retention period for API
  calls.
  """
  @spec cancel_change_set(map(), cancel_change_set_request(), list()) ::
          {:ok, cancel_change_set_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_change_set_errors()}
  def cancel_change_set(%Client{} = client, input, options \\ []) do
    url_path = "/CancelChangeSet"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"Catalog", "catalog"},
        {"ChangeSetId", "changeSetId"}
      ]
      |> Request.build_params(input)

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
  Deletes a resource-based policy on an entity that is identified by its resource
  ARN.
  """
  @spec delete_resource_policy(map(), delete_resource_policy_request(), list()) ::
          {:ok, delete_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_resource_policy_errors()}
  def delete_resource_policy(%Client{} = client, input, options \\ []) do
    url_path = "/DeleteResourcePolicy"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"ResourceArn", "resourceArn"}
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
  Returns the metadata and detailed results of a single assessment, including the
  framework that was evaluated, the overall assessment result, and a paginated
  list of
  individual control evaluation results.

  To list available assessments before describing one, use the
  `ListAssessments` action.
  """
  @spec describe_assessment(map(), describe_assessment_request(), list()) ::
          {:ok, describe_assessment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_assessment_errors()}
  def describe_assessment(%Client{} = client, input, options \\ []) do
    url_path = "/DescribeAssessment"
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
  Provides information about a given change set.
  """
  @spec describe_change_set(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, describe_change_set_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_change_set_errors()}
  def describe_change_set(%Client{} = client, catalog, change_set_id, options \\ []) do
    url_path = "/DescribeChangeSet"
    headers = []
    query_params = []

    query_params =
      if !is_nil(catalog) do
        [{"catalog", catalog} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(change_set_id) do
        [{"changeSetId", change_set_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the metadata and content of the entity.
  """
  @spec describe_entity(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, describe_entity_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_entity_errors()}
  def describe_entity(%Client{} = client, catalog, entity_id, options \\ []) do
    url_path = "/DescribeEntity"
    headers = []
    query_params = []

    query_params =
      if !is_nil(catalog) do
        [{"catalog", catalog} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(entity_id) do
        [{"entityId", entity_id} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets a resource-based policy of an entity that is identified by its resource
  ARN.
  """
  @spec get_resource_policy(map(), String.t() | atom(), list()) ::
          {:ok, get_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_resource_policy_errors()}
  def get_resource_policy(%Client{} = client, resource_arn, options \\ []) do
    url_path = "/GetResourcePolicy"
    headers = []
    query_params = []

    query_params =
      if !is_nil(resource_arn) do
        [{"resourceArn", resource_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a paginated list of assessments associated with an entity or change set
  in
  AWS Marketplace.

  An *assessment* is the result of evaluating a
  product or change set against a framework, such as AMI Security or Container
  Security.

  Use the `AssessmentTargetFilter` to scope results to a specific entity or
  change set, and use `FrameworkFilters` to scope results to a single
  framework. To retrieve detailed control-level results for an individual
  assessment, use
  the `DescribeAssessment` action.

  Results are sorted by assessment creation time in descending order.
  """
  @spec list_assessments(map(), list_assessments_request(), list()) ::
          {:ok, list_assessments_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_assessments_errors()}
  def list_assessments(%Client{} = client, input, options \\ []) do
    url_path = "/ListAssessments"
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
  Returns the list of change sets owned by the account being used to make the
  call.

  You
  can filter this list by providing any combination of `entityId`,
  `ChangeSetName`, and status. If you provide more than one filter, the API
  operation applies a logical AND between the filters.

  You can describe a change during the 60-day request history retention period for
  API
  calls.
  """
  @spec list_change_sets(map(), list_change_sets_request(), list()) ::
          {:ok, list_change_sets_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_change_sets_errors()}
  def list_change_sets(%Client{} = client, input, options \\ []) do
    url_path = "/ListChangeSets"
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
  Provides the list of entities of a given type.
  """
  @spec list_entities(map(), list_entities_request(), list()) ::
          {:ok, list_entities_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_entities_errors()}
  def list_entities(%Client{} = client, input, options \\ []) do
    url_path = "/ListEntities"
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
  Lists all tags that have been added to a resource (either an
  [entity](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#catalog-api-entities) or [change
  set](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#working-with-change-sets)).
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
  Attaches a resource-based policy to an entity.

  Examples of an entity include:
  `AmiProduct` and `ContainerProduct`.
  """
  @spec put_resource_policy(map(), put_resource_policy_request(), list()) ::
          {:ok, put_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_resource_policy_errors()}
  def put_resource_policy(%Client{} = client, input, options \\ []) do
    url_path = "/PutResourcePolicy"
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
  Starts an assessment of a product entity against a framework.

  An
  *assessment* is the result of evaluating an entity against the
  controls of a framework. You choose the controls to run and provide the input
  that each
  control needs.

  The assessment runs asynchronously. This action returns the ID of the assessment
  immediately. To get its status and the results of each control, use the
  `DescribeAssessment` action. To find assessments that you started earlier,
  use the `ListAssessments` action.
  """
  @spec start_assessment(map(), start_assessment_request(), list()) ::
          {:ok, start_assessment_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_assessment_errors()}
  def start_assessment(%Client{} = client, input, options \\ []) do
    url_path = "/StartAssessment"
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
  Allows you to request changes for your entities.

  Within a single
  `ChangeSet`, you can't start the same change type against the same entity
  multiple times. Additionally, when a `ChangeSet` is running, all the entities
  targeted by the different changes are locked until the change set has completed
  (either
  succeeded, cancelled, or failed). If you try to start a change set containing a
  change
  against an entity that is already locked, you will receive a
  `ResourceInUseException` error.

  For example, you can't start the `ChangeSet` described in the
  [example](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/API_StartChangeSet.html#API_StartChangeSet_Examples) later in this topic because it contains two changes to run the same
  change type (`AddRevisions`) against the same entity
  (`entity-id@1`).

  For more information about working with change sets, see [ Working with change
  sets](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#working-with-change-sets).
  For information about change types for
  single-AMI products, see [Working with single-AMI products](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/ami-products.html#working-with-single-AMI-products).
  Also, for more information about change
  types available for container-based products, see [Working with container products](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/container-products.html#working-with-container-products).

  To download "DetailsDocument" shapes, see
  [Python](https://github.com/awslabs/aws-marketplace-catalog-api-shapes-for-python) and
  [Java](https://github.com/awslabs/aws-marketplace-catalog-api-shapes-for-java/tree/main)
  shapes on GitHub.
  """
  @spec start_change_set(map(), start_change_set_request(), list()) ::
          {:ok, start_change_set_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_change_set_errors()}
  def start_change_set(%Client{} = client, input, options \\ []) do
    url_path = "/StartChangeSet"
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
  Tags a resource (either an
  [entity](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#catalog-api-entities) or [change
  set](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#working-with-change-sets)).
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
  Removes a tag or list of tags from a resource (either an
  [entity](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#catalog-api-entities) or [change
  set](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#working-with-change-sets)).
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
end
