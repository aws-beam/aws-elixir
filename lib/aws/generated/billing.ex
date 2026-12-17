# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.Billing do
  @moduledoc """
  You can use the Billing API to programatically list the billing views available
  to you for a given time period.

  A billing view represents a set of billing data.

  The Billing API provides the following endpoint:

  `https://billing.us-east-1.api.aws`
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:
      
      access_denied_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      active_time_range() :: %{
        "activeAfterInclusive" => [non_neg_integer()],
        "activeBeforeInclusive" => [non_neg_integer()]
      }
      
  """
  @type active_time_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      additional_charge() :: %{
        "amount" => [String.t() | atom()],
        "chargeType" => [String.t() | atom()],
        "description" => [String.t() | atom()]
      }
      
  """
  @type additional_charge() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      additional_recipient() :: %{
        "email" => String.t() | atom()
      }
      
  """
  @type additional_recipient() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      amount() :: %{
        "currencyAmount" => String.t() | atom(),
        "currencyCode" => String.t() | atom()
      }
      
  """
  @type amount() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      approver_details() :: %{
        "email" => String.t() | atom(),
        "name" => String.t() | atom(),
        "title" => String.t() | atom()
      }
      
  """
  @type approver_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      associate_contract_request() :: %{
        required("contractArn") => String.t() | atom(),
        required("contractDocumentId") => String.t() | atom()
      }
      
  """
  @type associate_contract_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      associate_contract_response() :: %{}
      
  """
  @type associate_contract_response() :: %{}

  @typedoc """

  ## Example:
      
      associate_source_views_request() :: %{
        required("arn") => String.t() | atom(),
        required("sourceViews") => list(String.t() | atom())
      }
      
  """
  @type associate_source_views_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      associate_source_views_response() :: %{
        "arn" => String.t() | atom()
      }
      
  """
  @type associate_source_views_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      attestation_details() :: %{
        "attestationValue" => list(),
        "investmentDistributions" => list(investment_distribution())
      }
      
  """
  @type attestation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      attestation_quantity() :: %{
        "attestationUnit" => [String.t() | atom()],
        "attestationVolume" => [String.t() | atom()]
      }
      
  """
  @type attestation_quantity() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      billing_feature_filter() :: %{
        "name" => list(any()),
        "value" => list(String.t() | atom())
      }
      
  """
  @type billing_feature_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      billing_period() :: %{
        "month" => integer(),
        "year" => integer()
      }
      
  """
  @type billing_period() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      billing_preference_for_key() :: %{
        "key" => String.t() | atom(),
        "value" => list(any())
      }
      
  """
  @type billing_preference_for_key() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      billing_preference_summary() :: %{
        "accountId" => String.t() | atom(),
        "accountName" => String.t() | atom(),
        "billingPeriod" => billing_period(),
        "feature" => list(any()),
        "key" => String.t() | atom(),
        "value" => list(any())
      }
      
  """
  @type billing_preference_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      billing_view_element() :: %{
        "arn" => String.t() | atom(),
        "billingViewType" => list(any()),
        "createdAt" => [non_neg_integer()],
        "dataFilterExpression" => expression(),
        "derivedViewCount" => [integer()],
        "description" => String.t() | atom(),
        "healthStatus" => billing_view_health_status(),
        "name" => String.t() | atom(),
        "ownerAccountId" => String.t() | atom(),
        "sourceAccountId" => String.t() | atom(),
        "sourceViewCount" => [integer()],
        "updatedAt" => [non_neg_integer()],
        "viewDefinitionLastUpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type billing_view_element() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      billing_view_health_status() :: %{
        "statusCode" => list(any()),
        "statusReasons" => list(list(any())())
      }
      
  """
  @type billing_view_health_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      billing_view_health_status_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type billing_view_health_status_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      billing_view_list_element() :: %{
        "arn" => String.t() | atom(),
        "billingViewType" => list(any()),
        "description" => String.t() | atom(),
        "healthStatus" => billing_view_health_status(),
        "name" => String.t() | atom(),
        "ownerAccountId" => String.t() | atom(),
        "sourceAccountId" => String.t() | atom()
      }
      
  """
  @type billing_view_list_element() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      billing_view_segment_time_range() :: %{
        "beginDateInclusive" => [non_neg_integer()],
        "endDateExclusive" => [non_neg_integer()]
      }
      
  """
  @type billing_view_segment_time_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      billing_view_segments_list_element() :: %{
        "billingGroupPrimaryAccountId" => String.t() | atom(),
        "billingTransferAccountId" => String.t() | atom(),
        "domain" => list(any()),
        "managementAccountId" => String.t() | atom(),
        "timeRange" => billing_view_segment_time_range()
      }
      
  """
  @type billing_view_segments_list_element() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_support_account_charge() :: %{
        "accountId" => String.t() | atom(),
        "supportDiscount" => business_support_discount(),
        "supportEligibleSpendByService" => list(business_support_service_spend()),
        "supportPlanName" => [String.t() | atom()],
        "tierCharges" => list(business_support_tier_charge()),
        "totalCharge" => [String.t() | atom()],
        "totalUsageBasis" => [String.t() | atom()]
      }
      
  """
  @type business_support_account_charge() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_support_discount() :: %{
        "discountAmount" => [String.t() | atom()],
        "discountPercentage" => [String.t() | atom()],
        "discountSource" => [String.t() | atom()],
        "discountType" => [String.t() | atom()]
      }
      
  """
  @type business_support_discount() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_support_service_spend() :: %{
        "chargeAmount" => [String.t() | atom()],
        "contributingService" => [String.t() | atom()],
        "currency" => [String.t() | atom()],
        "description" => [String.t() | atom()],
        "itemType" => [String.t() | atom()]
      }
      
  """
  @type business_support_service_spend() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_support_subscription_contract() :: %{
        "accountId" => String.t() | atom(),
        "contractEndDate" => [non_neg_integer()],
        "contractStartDate" => [non_neg_integer()],
        "planName" => [String.t() | atom()]
      }
      
  """
  @type business_support_subscription_contract() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      business_support_tier_charge() :: %{
        "chargePeriodEndDate" => [non_neg_integer()],
        "chargePeriodStartDate" => [non_neg_integer()],
        "tierCharge" => [String.t() | atom()],
        "tierDescription" => [String.t() | atom()],
        "tierRate" => [String.t() | atom()],
        "usageSlice" => [String.t() | atom()]
      }
      
  """
  @type business_support_tier_charge() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_contractual_investment_attestation_request() :: %{
        required("attestationId") => String.t() | atom(),
        required("contractArn") => String.t() | atom(),
        required("reason") => String.t() | atom()
      }
      
  """
  @type cancel_contractual_investment_attestation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cancel_contractual_investment_attestation_response() :: %{}
      
  """
  @type cancel_contractual_investment_attestation_response() :: %{}

  @typedoc """

  ## Example:
      
      charge_account() :: %{
        "accountId" => String.t() | atom(),
        "chargePercentage" => [String.t() | atom()]
      }
      
  """
  @type charge_account() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      child_credit() :: %{
        "amount" => String.t() | atom(),
        "creditId" => String.t() | atom()
      }
      
  """
  @type child_credit() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      conflict_exception() :: %{
        "message" => String.t() | atom(),
        "resourceId" => String.t() | atom(),
        "resourceType" => String.t() | atom()
      }
      
  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      contract_account() :: %{
        "accountId" => String.t() | atom(),
        "isGdn" => [boolean()]
      }
      
  """
  @type contract_account() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      contract_summary() :: %{
        "associationStatus" => list(any()),
        "contractArn" => String.t() | atom(),
        "contractTerm" => interval(),
        "contractType" => list(any()),
        "lastUpdatedAt" => [non_neg_integer()]
      }
      
  """
  @type contract_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cost_category_values() :: %{
        "key" => String.t() | atom(),
        "values" => list(String.t() | atom())
      }
      
  """
  @type cost_category_values() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_billing_view_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("dataFilterExpression") => expression(),
        optional("description") => String.t() | atom(),
        optional("resourceTags") => list(resource_tag()),
        required("name") => String.t() | atom(),
        required("sourceViews") => list(String.t() | atom())
      }
      
  """
  @type create_billing_view_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_billing_view_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => [non_neg_integer()]
      }
      
  """
  @type create_billing_view_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_contractual_investment_attestation_request() :: %{
        optional("additionalRecipients") => list(additional_recipient()),
        optional("clientToken") => String.t() | atom(),
        optional("investmentDisbursedAt") => [non_neg_integer()],
        required("approverDetails") => approver_details(),
        required("attestationDetails") => attestation_details(),
        required("contractArn") => String.t() | atom(),
        required("contractDocumentId") => String.t() | atom(),
        required("investmentId") => String.t() | atom(),
        required("investmentSummaryId") => String.t() | atom()
      }
      
  """
  @type create_contractual_investment_attestation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_contractual_investment_attestation_response() :: %{
        "attestationId" => String.t() | atom()
      }
      
  """
  @type create_contractual_investment_attestation_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      credit_allocation_history_entry() :: %{
        "accountId" => String.t() | atom(),
        "appliedServiceName" => [String.t() | atom()],
        "billingMonth" => String.t() | atom(),
        "creditAmount" => amount(),
        "creditId" => String.t() | atom(),
        "description" => [String.t() | atom()],
        "isEstimatedBill" => [boolean()]
      }
      
  """
  @type credit_allocation_history_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      credit_data() :: %{
        "accountHasCreditSharingEnabled" => [boolean()],
        "accountId" => String.t() | atom(),
        "applicableProductNames" => list(String.t() | atom()),
        "applicationType" => list(any()),
        "costCategoryArn" => [String.t() | atom()],
        "creditConsoleVisibility" => [String.t() | atom()],
        "creditId" => String.t() | atom(),
        "creditSharingType" => list(any()),
        "creditStatus" => list(any()),
        "creditType" => [String.t() | atom()],
        "description" => [String.t() | atom()],
        "endDate" => [non_neg_integer()],
        "estimatedAmount" => amount(),
        "exhaustDate" => [non_neg_integer()],
        "initialAmount" => amount(),
        "purchaseTypeApplications" => list(String.t() | atom()),
        "remainingAmount" => amount(),
        "ruleName" => [String.t() | atom()],
        "shareableAccounts" => list(String.t() | atom()),
        "startDate" => [non_neg_integer()]
      }
      
  """
  @type credit_data() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_billing_view_request() :: %{
        optional("force") => [boolean()],
        required("arn") => String.t() | atom()
      }
      
  """
  @type delete_billing_view_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_billing_view_response() :: %{
        "arn" => String.t() | atom()
      }
      
  """
  @type delete_billing_view_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      dimension_values() :: %{
        "key" => list(any()),
        "values" => list(String.t() | atom())
      }
      
  """
  @type dimension_values() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      disassociate_contract_request() :: %{
        required("contractArn") => String.t() | atom()
      }
      
  """
  @type disassociate_contract_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      disassociate_contract_response() :: %{}
      
  """
  @type disassociate_contract_response() :: %{}

  @typedoc """

  ## Example:
      
      disassociate_source_views_request() :: %{
        required("arn") => String.t() | atom(),
        required("sourceViews") => list(String.t() | atom())
      }
      
  """
  @type disassociate_source_views_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      disassociate_source_views_response() :: %{
        "arn" => String.t() | atom()
      }
      
  """
  @type disassociate_source_views_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      enterprise_support_time_period() :: %{
        "beginDate" => [non_neg_integer()],
        "endDate" => [non_neg_integer()]
      }
      
  """
  @type enterprise_support_time_period() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      expression() :: %{
        "costCategories" => cost_category_values(),
        "dimensions" => dimension_values(),
        "tags" => tag_values(),
        "timeRange" => time_range()
      }
      
  """
  @type expression() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_billing_preferences_request() :: %{
        optional("filters") => list(billing_feature_filter()),
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        required("features") => list(list(any())())
      }
      
  """
  @type get_billing_preferences_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_billing_preferences_response() :: %{
        "billingPreferences" => list(billing_preference_summary()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type get_billing_preferences_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_billing_view_request() :: %{
        required("arn") => String.t() | atom()
      }
      
  """
  @type get_billing_view_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_billing_view_response() :: %{
        "billingView" => billing_view_element()
      }
      
  """
  @type get_billing_view_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_contract_information_request() :: %{
        required("contractArn") => String.t() | atom()
      }
      
  """
  @type get_contract_information_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_contract_information_response() :: %{
        "contract" => list()
      }
      
  """
  @type get_contract_information_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_credit_allocation_history_request() :: %{
        optional("creditId") => [float()],
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        required("accountId") => String.t() | atom(),
        required("endDate") => [non_neg_integer()],
        required("startDate") => [non_neg_integer()]
      }
      
  """
  @type get_credit_allocation_history_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_credit_allocation_history_response() :: %{
        "creditAllocationHistoryList" => list(credit_allocation_history_entry()),
        "failedMonths" => list(String.t() | atom()),
        "nextToken" => String.t() | atom(),
        "partialResults" => [boolean()]
      }
      
  """
  @type get_credit_allocation_history_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_credits_request() :: %{
        optional("endDate") => [non_neg_integer()],
        optional("payerAccountFlag") => [boolean()],
        required("accountId") => [String.t() | atom()],
        required("startDate") => [non_neg_integer()]
      }
      
  """
  @type get_credits_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_credits_response() :: %{
        "credits" => list(credit_data())
      }
      
  """
  @type get_credits_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_enterprise_support_charge_summary_request() :: %{
        required("billingMonth") => String.t() | atom()
      }
      
  """
  @type get_enterprise_support_charge_summary_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_enterprise_support_charge_summary_response() :: %{
        "billDate" => [non_neg_integer()],
        "billingMonth" => String.t() | atom(),
        "billingPeriodEndDate" => [non_neg_integer()],
        "billingPeriodStartDate" => [non_neg_integer()],
        "isEstimated" => [boolean()],
        "payerAccountId" => String.t() | atom(),
        "supportCharge" => [String.t() | atom()],
        "supportChargePercentage" => [String.t() | atom()],
        "supportDiscount" => [String.t() | atom()],
        "supportEffectivePricingPlan" => pricing_plan(),
        "totalSupportCharge" => [String.t() | atom()],
        "totalSupportEligibleReservedInstanceSpend" => [String.t() | atom()],
        "totalSupportEligibleSavingsPlanSpend" => [String.t() | atom()],
        "totalSupportEligibleSpend" => [String.t() | atom()],
        "totalSupportEligibleUsageSpend" => [String.t() | atom()]
      }
      
  """
  @type get_enterprise_support_charge_summary_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_enterprise_support_contract_details_request() :: %{
        required("billingMonth") => String.t() | atom()
      }
      
  """
  @type get_enterprise_support_contract_details_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_enterprise_support_contract_details_response() :: %{
        "additionalSupportCharge" => list(additional_charge()),
        "additionalSupportEligibleUsageSpend" => list(additional_charge()),
        "chargedPayerAccountIds" => list(charge_account()),
        "contractPayerAccountIds" => list(contract_account()),
        "isContractActive" => [boolean()],
        "pricingPlans" => list(pricing_plan()),
        "supportAllocationMethod" => [String.t() | atom()],
        "supportProrateStartDate" => [non_neg_integer()],
        "supportReservedInstanceAmortizationStartDate" => [non_neg_integer()],
        "supportReservedInstanceTreatmentMethod" => [String.t() | atom()],
        "supportSavingsPlansAmortizationStartDate" => [non_neg_integer()],
        "supportSavingsPlansTreatmentMethod" => [String.t() | atom()]
      }
      
  """
  @type get_enterprise_support_contract_details_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_resource_policy_request() :: %{
        required("resourceArn") => String.t() | atom()
      }
      
  """
  @type get_resource_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_resource_policy_response() :: %{
        "policy" => String.t() | atom(),
        "resourceArn" => String.t() | atom()
      }
      
  """
  @type get_resource_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      internal_server_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      interval() :: %{
        "endDateInclusive" => [non_neg_integer()],
        "startDateInclusive" => [non_neg_integer()]
      }
      
  """
  @type interval() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      investment_attestation() :: %{
        "attestationId" => String.t() | atom(),
        "attestationStatus" => list(any()),
        "attestedAt" => [non_neg_integer()],
        "attestedValue" => amount(),
        "investmentDisbursedAt" => [non_neg_integer()],
        "investmentDistributions" => list(investment_distribution()),
        "investmentId" => String.t() | atom(),
        "investmentName" => [String.t() | atom()],
        "investmentSummaryId" => String.t() | atom(),
        "isCancellable" => [boolean()],
        "outcomeDescription" => [String.t() | atom()],
        "rejectionReasons" => list(String.t() | atom()),
        "updatedAt" => [non_neg_integer()]
      }
      
  """
  @type investment_attestation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      investment_distribution() :: %{
        "accountId" => String.t() | atom(),
        "investmentAmount" => amount()
      }
      
  """
  @type investment_distribution() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      investment_multiplier() :: %{
        "investmentAttestationInputUnit" => [String.t() | atom()],
        "multiplierType" => list(any()),
        "value" => [String.t() | atom()]
      }
      
  """
  @type investment_multiplier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      investment_restriction() :: %{
        "amount" => amount()
      }
      
  """
  @type investment_restriction() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      investment_summary() :: %{
        "investmentName" => [String.t() | atom()],
        "investmentSummaryId" => String.t() | atom(),
        "investmentType" => list(any()),
        "maxAllowedInvestmentDisbursementValue" => amount()
      }
      
  """
  @type investment_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      legal_entity() :: %{
        "legalEntityName" => String.t() | atom()
      }
      
  """
  @type legal_entity() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      linked_account_charge() :: %{
        "accountId" => String.t() | atom(),
        "accountType" => [String.t() | atom()],
        "billableSeconds" => [float()],
        "linkedTimePeriods" => list(enterprise_support_time_period()),
        "payerAccountId" => String.t() | atom(),
        "proratedTotalSupportEligibleSpend" => [String.t() | atom()],
        "subscriptionTimePeriods" => list(enterprise_support_time_period()),
        "supportEligibleSpendByService" => list(service_level_account_usage()),
        "totalSeconds" => [float()],
        "totalSupportEligibleReservedInstanceSpend" => [String.t() | atom()],
        "totalSupportEligibleSavingsPlanSpend" => [String.t() | atom()],
        "totalSupportEligibleSpend" => [String.t() | atom()]
      }
      
  """
  @type linked_account_charge() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_billing_view_segments_request() :: %{
        optional("arn") => String.t() | atom(),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("timeRange") => billing_view_segment_time_range()
      }
      
  """
  @type list_billing_view_segments_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_billing_view_segments_response() :: %{
        "items" => list(billing_view_segments_list_element()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type list_billing_view_segments_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_billing_views_request() :: %{
        optional("activeTimeRange") => active_time_range(),
        optional("arns") => list(String.t() | atom()),
        optional("billingViewTypes") => list(list(any())()),
        optional("maxResults") => integer(),
        optional("names") => list(string_search()),
        optional("nextToken") => String.t() | atom(),
        optional("ownerAccountId") => String.t() | atom(),
        optional("sourceAccountId") => String.t() | atom()
      }
      
  """
  @type list_billing_views_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_billing_views_response() :: %{
        "billingViews" => list(billing_view_list_element()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type list_billing_views_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_support_account_charges_request() :: %{
        optional("accountId") => String.t() | atom(),
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        required("billingMonth") => String.t() | atom()
      }
      
  """
  @type list_business_support_account_charges_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_support_account_charges_response() :: %{
        "accountCharges" => list(business_support_account_charge()),
        "accountCount" => [integer()],
        "billingMonth" => String.t() | atom(),
        "isEstimated" => [boolean()],
        "nextToken" => String.t() | atom(),
        "totalSupportCharge" => [String.t() | atom()],
        "totalSupportEligibleSpend" => [String.t() | atom()]
      }
      
  """
  @type list_business_support_account_charges_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_support_subscription_history_request() :: %{
        optional("accountId") => String.t() | atom(),
        optional("billingMonth") => String.t() | atom(),
        optional("endDate") => [non_neg_integer()],
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        optional("startDate") => [non_neg_integer()]
      }
      
  """
  @type list_business_support_subscription_history_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_business_support_subscription_history_response() :: %{
        "nextToken" => String.t() | atom(),
        "subscriptionContracts" => list(business_support_subscription_contract())
      }
      
  """
  @type list_business_support_subscription_history_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_contracts_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom()
      }
      
  """
  @type list_contracts_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_contracts_response() :: %{
        "items" => list(contract_summary()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type list_contracts_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_contractual_investment_attestations_request() :: %{
        optional("investmentSummaryId") => String.t() | atom(),
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        required("contractArn") => String.t() | atom()
      }
      
  """
  @type list_contractual_investment_attestations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_contractual_investment_attestations_response() :: %{
        "items" => list(investment_attestation()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type list_contractual_investment_attestations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_contractual_investment_summaries_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        required("contractArn") => String.t() | atom()
      }
      
  """
  @type list_contractual_investment_summaries_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_contractual_investment_summaries_response() :: %{
        "items" => list(investment_summary()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type list_contractual_investment_summaries_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_contractual_investments_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        required("contractArn") => String.t() | atom(),
        required("investmentSummaryId") => String.t() | atom()
      }
      
  """
  @type list_contractual_investments_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_contractual_investments_response() :: %{
        "items" => list(list()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type list_contractual_investments_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_enterprise_support_linked_account_charges_request() :: %{
        optional("accountId") => String.t() | atom(),
        optional("maxResults") => [integer()],
        optional("nextToken") => String.t() | atom(),
        required("billingMonth") => String.t() | atom()
      }
      
  """
  @type list_enterprise_support_linked_account_charges_request() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      list_enterprise_support_linked_account_charges_response() :: %{
        "linkedAccount" => list(linked_account_charge()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type list_enterprise_support_linked_account_charges_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      list_source_views_for_billing_view_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("arn") => String.t() | atom()
      }
      
  """
  @type list_source_views_for_billing_view_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_source_views_for_billing_view_response() :: %{
        "nextToken" => String.t() | atom(),
        "sourceViews" => list(String.t() | atom())
      }
      
  """
  @type list_source_views_for_billing_view_response() :: %{(String.t() | atom()) => any()}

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
        "resourceTags" => list(resource_tag())
      }
      
  """
  @type list_tags_for_resource_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      milestone_based_investment() :: %{
        "investmentDisbursedAt" => [non_neg_integer()],
        "investmentId" => String.t() | atom(),
        "investmentValue" => amount()
      }
      
  """
  @type milestone_based_investment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      outcome_based_investment() :: %{
        "attestationWindow" => interval(),
        "disbursedValue" => amount(),
        "investmentId" => String.t() | atom(),
        "investmentMultipliers" => list(investment_multiplier()),
        "investmentRestrictions" => list(investment_restriction()),
        "outcomeDescription" => [String.t() | atom()]
      }
      
  """
  @type outcome_based_investment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      pricing_plan() :: %{
        "description" => [String.t() | atom()],
        "discountAppliesToMinimumCharge" => [boolean()],
        "endDate" => [non_neg_integer()],
        "minimumCharge" => [String.t() | atom()],
        "name" => [String.t() | atom()],
        "planDiscountPercent" => [String.t() | atom()],
        "pricingPlanId" => [String.t() | atom()],
        "startDate" => [non_neg_integer()],
        "tiered" => [String.t() | atom()],
        "tiers" => list(pricing_plan_tier())
      }
      
  """
  @type pricing_plan() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      pricing_plan_tier() :: %{
        "additionalPercentageOfAggregateCharges" => [String.t() | atom()],
        "aggregateChargesAdjustment" => [String.t() | atom()],
        "baseCharge" => [String.t() | atom()],
        "increment" => [String.t() | atom()],
        "incrementCharge" => [String.t() | atom()],
        "incremental" => [boolean()],
        "tierMaximum" => [String.t() | atom()],
        "tierMinimum" => [String.t() | atom()]
      }
      
  """
  @type pricing_plan_tier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      private_pricing_addendum() :: %{
        "contractArn" => String.t() | atom(),
        "contractRestrictions" => list(list(any())()),
        "contractTerm" => interval(),
        "eligiblePayerAccounts" => list(String.t() | atom()),
        "investmentAccounts" => list(String.t() | atom()),
        "legalEntities" => list(legal_entity())
      }
      
  """
  @type private_pricing_addendum() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      redeem_credits_request() :: %{
        required("promoCode") => String.t() | atom()
      }
      
  """
  @type redeem_credits_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      redeem_credits_response() :: %{}
      
  """
  @type redeem_credits_response() :: %{}

  @typedoc """

  ## Example:
      
      resource_not_found_exception() :: %{
        "message" => String.t() | atom(),
        "resourceId" => String.t() | atom(),
        "resourceType" => String.t() | atom()
      }
      
  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_tag() :: %{
        "key" => String.t() | atom(),
        "value" => String.t() | atom()
      }
      
  """
  @type resource_tag() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      service_level_account_usage() :: %{
        "serviceCode" => [String.t() | atom()],
        "totalSupportEligibleSpend" => [String.t() | atom()]
      }
      
  """
  @type service_level_account_usage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      service_quota_exceeded_exception() :: %{
        "message" => String.t() | atom(),
        "quotaCode" => String.t() | atom(),
        "resourceId" => String.t() | atom(),
        "resourceType" => String.t() | atom(),
        "serviceCode" => String.t() | atom()
      }
      
  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      split_credit_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("dryRun") => [boolean()],
        required("creditId") => String.t() | atom(),
        required("portions") => list(split_portion())
      }
      
  """
  @type split_credit_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      split_credit_response() :: %{
        "childCredits" => list(child_credit()),
        "dryRun" => [boolean()],
        "parentCreditId" => String.t() | atom()
      }
      
  """
  @type split_credit_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      split_portion() :: %{
        "amount" => String.t() | atom(),
        "description" => [String.t() | atom()]
      }
      
  """
  @type split_portion() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      string_search() :: %{
        "searchOption" => list(any()),
        "searchValue" => String.t() | atom()
      }
      
  """
  @type string_search() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      tag_resource_request() :: %{
        required("resourceArn") => String.t() | atom(),
        required("resourceTags") => list(resource_tag())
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
      
      tag_values() :: %{
        "key" => String.t() | atom(),
        "values" => list(String.t() | atom())
      }
      
  """
  @type tag_values() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      throttling_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      time_range() :: %{
        "beginDateInclusive" => [non_neg_integer()],
        "endDateInclusive" => [non_neg_integer()]
      }
      
  """
  @type time_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      transfer_credit_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("dryRun") => [boolean()],
        required("creditId") => String.t() | atom(),
        required("destinationAccountId") => String.t() | atom()
      }
      
  """
  @type transfer_credit_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      transfer_credit_response() :: %{
        "amount" => String.t() | atom(),
        "destinationAccountId" => String.t() | atom(),
        "dryRun" => [boolean()],
        "newCreditId" => String.t() | atom(),
        "sourceCreditId" => String.t() | atom()
      }
      
  """
  @type transfer_credit_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      untag_resource_request() :: %{
        required("resourceArn") => String.t() | atom(),
        required("resourceTagKeys") => list(String.t() | atom())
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
      
      update_billing_preferences_request() :: %{
        required("billingPreferencesPerKey") => list(billing_preference_for_key()),
        required("feature") => list(any())
      }
      
  """
  @type update_billing_preferences_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_billing_preferences_response() :: %{}
      
  """
  @type update_billing_preferences_response() :: %{}

  @typedoc """

  ## Example:
      
      update_billing_view_request() :: %{
        optional("dataFilterExpression") => expression(),
        optional("description") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        required("arn") => String.t() | atom()
      }
      
  """
  @type update_billing_view_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_billing_view_response() :: %{
        "arn" => String.t() | atom(),
        "updatedAt" => [non_neg_integer()]
      }
      
  """
  @type update_billing_view_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validation_exception() :: %{
        "fieldList" => list(validation_exception_field()),
        "message" => String.t() | atom(),
        "reason" => list(any())
      }
      
  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validation_exception_field() :: %{
        "message" => String.t() | atom(),
        "name" => String.t() | atom()
      }
      
  """
  @type validation_exception_field() :: %{(String.t() | atom()) => any()}

  @type associate_contract_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type associate_source_views_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | billing_view_health_status_exception()
          | access_denied_exception()

  @type cancel_contractual_investment_attestation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_billing_view_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | billing_view_health_status_exception()
          | access_denied_exception()

  @type create_contractual_investment_attestation_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_billing_view_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disassociate_contract_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type disassociate_source_views_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | billing_view_health_status_exception()
          | access_denied_exception()

  @type get_billing_preferences_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_billing_view_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_contract_information_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_credit_allocation_history_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_credits_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_enterprise_support_charge_summary_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_enterprise_support_contract_details_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_billing_view_segments_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | billing_view_health_status_exception()
          | access_denied_exception()

  @type list_billing_views_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_business_support_account_charges_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_business_support_subscription_history_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_contracts_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_contractual_investment_attestations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_contractual_investment_summaries_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_contractual_investments_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_enterprise_support_linked_account_charges_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_source_views_for_billing_view_errors() ::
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

  @type redeem_credits_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type split_credit_errors() ::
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
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type transfer_credit_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type untag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type update_billing_preferences_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type update_billing_view_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | billing_view_health_status_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2023-09-07",
      content_type: "application/x-amz-json-1.0",
      credential_scope: nil,
      endpoint_prefix: "billing",
      global?: false,
      hostname: nil,
      protocol: "json",
      service_id: "Billing",
      signature_version: "v4",
      signing_name: "billing",
      target_prefix: "AWSBilling"
    }
  end

  @doc """
  Private Pricing contracts let eligible payer accounts manage private pricing
  agreements with Amazon Web Services.

  This operation associates a private pricing contract with the caller's Amazon
  Web Services account. The caller must be a payer (management) account listed on
  the contract. This operation is idempotent, so retrying a request that already
  succeeded is safe.
  """
  @spec associate_contract(map(), associate_contract_request(), list()) ::
          {:ok, associate_contract_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_contract_errors()}
  def associate_contract(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AssociateContract", input, options)
  end

  @doc """
  Associates one or more source billing views with an existing billing view.

  This allows creating aggregate billing views that combine data from multiple
  sources.
  """
  @spec associate_source_views(map(), associate_source_views_request(), list()) ::
          {:ok, associate_source_views_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_source_views_errors()}
  def associate_source_views(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AssociateSourceViews", input, options)
  end

  @doc """
  Cancels a contractual investment attestation.

  This operation is idempotent, so retrying is safe. You can cancel an attestation
  only while it is still pending (its `isCancellable` value is `true`).
  """
  @spec cancel_contractual_investment_attestation(
          map(),
          cancel_contractual_investment_attestation_request(),
          list()
        ) ::
          {:ok, cancel_contractual_investment_attestation_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_contractual_investment_attestation_errors()}
  def cancel_contractual_investment_attestation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CancelContractualInvestmentAttestation", input, options)
  end

  @doc """
  Creates a billing view with the specified billing view attributes.
  """
  @spec create_billing_view(map(), create_billing_view_request(), list()) ::
          {:ok, create_billing_view_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_billing_view_errors()}
  def create_billing_view(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateBillingView", input, options)
  end

  @doc """
  Creates an attestation that claims an investment award for a completed milestone
  or outcome within a private pricing contract.

  Supply a `clientToken` to make the request idempotent so a safe retry does not
  create a duplicate attestation. This operation starts an asynchronous review and
  returns an `attestationId` while the attestation is pending.
  """
  @spec create_contractual_investment_attestation(
          map(),
          create_contractual_investment_attestation_request(),
          list()
        ) ::
          {:ok, create_contractual_investment_attestation_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_contractual_investment_attestation_errors()}
  def create_contractual_investment_attestation(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateContractualInvestmentAttestation", input, options)
  end

  @doc """
  Deletes the specified billing view.
  """
  @spec delete_billing_view(map(), delete_billing_view_request(), list()) ::
          {:ok, delete_billing_view_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_billing_view_errors()}
  def delete_billing_view(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteBillingView", input, options)
  end

  @doc """
  Removes the association between a private pricing contract and your Amazon Web
  Services account.

  The account must have been associated with the contract previously. This
  operation is idempotent, so retrying is safe.
  """
  @spec disassociate_contract(map(), disassociate_contract_request(), list()) ::
          {:ok, disassociate_contract_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_contract_errors()}
  def disassociate_contract(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DisassociateContract", input, options)
  end

  @doc """
  Removes the association between one or more source billing views and an existing
  billing view.

  This allows modifying the composition of aggregate billing views.
  """
  @spec disassociate_source_views(map(), disassociate_source_views_request(), list()) ::
          {:ok, disassociate_source_views_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_source_views_errors()}
  def disassociate_source_views(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DisassociateSourceViews", input, options)
  end

  @doc """
  Retrieves billing preferences for the specified feature.

  Each feature controls a distinct billing capability: which accounts can share
  Reserved Instances or credits, whether billing alerts are enabled, the
  historical record of sharing changes, per-credit options, and which accounts an
  individual Reserved Instance or Savings Plan is shared with.
  """
  @spec get_billing_preferences(map(), get_billing_preferences_request(), list()) ::
          {:ok, get_billing_preferences_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_billing_preferences_errors()}
  def get_billing_preferences(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetBillingPreferences", input, options)
  end

  @doc """
  Returns the metadata associated to the specified billing view ARN.
  """
  @spec get_billing_view(map(), get_billing_view_request(), list()) ::
          {:ok, get_billing_view_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_billing_view_errors()}
  def get_billing_view(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetBillingView", input, options)
  end

  @doc """
  Returns information about a specific private pricing contract, including its
  term (duration), eligible payer accounts, investment accounts, and legal
  entities.

  This operation is read-only.
  """
  @spec get_contract_information(map(), get_contract_information_request(), list()) ::
          {:ok, get_contract_information_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_contract_information_errors()}
  def get_contract_information(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetContractInformation", input, options)
  end

  @doc """
  Returns the per-billing-month allocation history for credits applied to an
  Amazon Web Services account's bills.

  Traverses the consolidated billing family to capture cross-account credit
  applications. Supports pagination and optional filtering to a single credit.
  """
  @spec get_credit_allocation_history(map(), get_credit_allocation_history_request(), list()) ::
          {:ok, get_credit_allocation_history_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_credit_allocation_history_errors()}
  def get_credit_allocation_history(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetCreditAllocationHistory", input, options)
  end

  @doc """
  Returns the list of Amazon Web Services account credits for the specified
  account.

  Each credit includes its identifier, type, monetary amounts, applicable
  products, expiration, sharing configuration, and current enabled status.

  When the caller is the management account of a consolidated billing family and
  `payerAccountFlag` is `true`, the response aggregates credits across the entire
  family. Otherwise, the response includes only credits owned by the account
  specified in `accountId`.
  """
  @spec get_credits(map(), get_credits_request(), list()) ::
          {:ok, get_credits_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_credits_errors()}
  def get_credits(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetCredits", input, options)
  end

  @doc """
  Returns a summary of Enterprise Support data aggregated across all accounts in
  the Enterprise Support profile.
  """
  @spec get_enterprise_support_charge_summary(
          map(),
          get_enterprise_support_charge_summary_request(),
          list()
        ) ::
          {:ok, get_enterprise_support_charge_summary_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_enterprise_support_charge_summary_errors()}
  def get_enterprise_support_charge_summary(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetEnterpriseSupportChargeSummary", input, options)
  end

  @doc """
  Returns Enterprise Support contract details.
  """
  @spec get_enterprise_support_contract_details(
          map(),
          get_enterprise_support_contract_details_request(),
          list()
        ) ::
          {:ok, get_enterprise_support_contract_details_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_enterprise_support_contract_details_errors()}
  def get_enterprise_support_contract_details(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetEnterpriseSupportContractDetails", input, options)
  end

  @doc """
  Returns the resource-based policy document attached to the resource in `JSON`
  format.
  """
  @spec get_resource_policy(map(), get_resource_policy_request(), list()) ::
          {:ok, get_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_resource_policy_errors()}
  def get_resource_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetResourcePolicy", input, options)
  end

  @doc """
  Lists the segments of a billing view over a given time period.

  Each segment identifies the billing domain (`PRO_FORMA` or `BILLABLE`) and the
  account relationships that apply during its time range.

  If you don't provide an `arn`, the response includes segments for the caller's
  `PRIMARY` billing view.

  If a mid-period change occurs, the response includes multiple segments, each
  with its own time range. The response omits hidden segments, so the segments it
  returns might not cover the entire requested time period.
  """
  @spec list_billing_view_segments(map(), list_billing_view_segments_request(), list()) ::
          {:ok, list_billing_view_segments_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_billing_view_segments_errors()}
  def list_billing_view_segments(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListBillingViewSegments", input, options)
  end

  @doc """
  Lists the billing views available for a given time period.

  Every Amazon Web Services account has a unique `PRIMARY` billing view that
  represents the billing data available by default. Accounts that use Billing
  Conductor also have `BILLING_GROUP` billing views representing pro forma costs
  associated with each created billing group.
  """
  @spec list_billing_views(map(), list_billing_views_request(), list()) ::
          {:ok, list_billing_views_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_billing_views_errors()}
  def list_billing_views(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListBillingViews", input, options)
  end

  @doc """
  Returns Business Support charges broken down at the linked account level for a
  given billing month.
  """
  @spec list_business_support_account_charges(
          map(),
          list_business_support_account_charges_request(),
          list()
        ) ::
          {:ok, list_business_support_account_charges_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_business_support_account_charges_errors()}
  def list_business_support_account_charges(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListBusinessSupportAccountCharges", input, options)
  end

  @doc """
  Returns the history of Business Support subscription contracts across accounts.
  """
  @spec list_business_support_subscription_history(
          map(),
          list_business_support_subscription_history_request(),
          list()
        ) ::
          {:ok, list_business_support_subscription_history_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_business_support_subscription_history_errors()}
  def list_business_support_subscription_history(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListBusinessSupportSubscriptionHistory", input, options)
  end

  @doc """
  Lists the private pricing contracts that your Amazon Web Services account is an
  eligible payer account of.

  This operation is read-only and paginated.
  """
  @spec list_contracts(map(), list_contracts_request(), list()) ::
          {:ok, list_contracts_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_contracts_errors()}
  def list_contracts(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListContracts", input, options)
  end

  @doc """
  Lists the investment attestations submitted under a specific private pricing
  contract.

  Use this operation to track attestation status, including the terminal statuses
  `DISBURSED`, `REJECTED`, and `CANCELLED`. This operation is read-only and
  paginated.
  """
  @spec list_contractual_investment_attestations(
          map(),
          list_contractual_investment_attestations_request(),
          list()
        ) ::
          {:ok, list_contractual_investment_attestations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_contractual_investment_attestations_errors()}
  def list_contractual_investment_attestations(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListContractualInvestmentAttestations", input, options)
  end

  @doc """
  Lists the investment summaries within a specific private pricing contract.

  This operation is read-only and paginated.
  """
  @spec list_contractual_investment_summaries(
          map(),
          list_contractual_investment_summaries_request(),
          list()
        ) ::
          {:ok, list_contractual_investment_summaries_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_contractual_investment_summaries_errors()}
  def list_contractual_investment_summaries(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListContractualInvestmentSummaries", input, options)
  end

  @doc """
  Lists the investments within a specific investment summary.

  This operation is read-only and paginated.
  """
  @spec list_contractual_investments(map(), list_contractual_investments_request(), list()) ::
          {:ok, list_contractual_investments_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_contractual_investments_errors()}
  def list_contractual_investments(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListContractualInvestments", input, options)
  end

  @doc """
  Returns Support-eligible spend broken down at linked account level.
  """
  @spec list_enterprise_support_linked_account_charges(
          map(),
          list_enterprise_support_linked_account_charges_request(),
          list()
        ) ::
          {:ok, list_enterprise_support_linked_account_charges_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_enterprise_support_linked_account_charges_errors()}
  def list_enterprise_support_linked_account_charges(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(
      client,
      meta,
      "ListEnterpriseSupportLinkedAccountCharges",
      input,
      options
    )
  end

  @doc """
  Lists the source views (managed Amazon Web Services billing views) associated
  with the billing view.
  """
  @spec list_source_views_for_billing_view(
          map(),
          list_source_views_for_billing_view_request(),
          list()
        ) ::
          {:ok, list_source_views_for_billing_view_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_source_views_for_billing_view_errors()}
  def list_source_views_for_billing_view(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListSourceViewsForBillingView", input, options)
  end

  @doc """
  Lists tags associated with the billing view resource.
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
  Redeems an Amazon Web Services promotional credit code on behalf of the calling
  account.

  On success, a new credit is added to the account's credit ledger with the
  amount, validity period, and applicable products defined by the promotion. The
  credit is then automatically applied to subsequent bills according to the
  standard credit application order.
  """
  @spec redeem_credits(map(), redeem_credits_request(), list()) ::
          {:ok, redeem_credits_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, redeem_credits_errors()}
  def redeem_credits(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RedeemCredits", input, options)
  end

  @doc """
  Splits the available balance of a credit into 2 to 99 new credits in the same
  account, and cancels the original credit.

  The new credits keep the original credit's end date and applicable products.

  The available balance is the remaining balance minus any amount reserved for a
  bill that isn't finalized. The portions must add up to exactly the available
  balance. Each portion must be at least 100.00 in the currency of the credit. For
  example, if the credit is in USD, each portion must be at least USD $100.00. A
  reserved amount stays on the original credit and still applies to that bill.

  A credit and every credit split from it count toward a limit of 100 credits.
  After a split, you can't split or transfer the original credit. You can split or
  transfer its new credits, and you can split a credit after you transfer it.

  You must own the credit or be the payer of the account that owns it. You can't
  undo a split. This operation is idempotent and supports a dry run.
  """
  @spec split_credit(map(), split_credit_request(), list()) ::
          {:ok, split_credit_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, split_credit_errors()}
  def split_credit(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "SplitCredit", input, options)
  end

  @doc """
  An API operation for adding one or more tags (key-value pairs) to a resource.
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
  Moves a credit to another account in the same consolidated billing family.

  The credit keeps its ID, balance, end date, and applicable products. Only the
  account that owns the credit changes.

  The transfer removes the credit's sharing settings. The new owner or the payer
  can set them again. Any amount reserved for a bill that isn't finalized moves
  with the credit and still applies to that bill.

  You must be the payer of both accounts. You can't transfer a credit that has
  ended, has no available balance, or is the original credit of a split. A
  transfer creates no credit, so it doesn't count toward the split limit, and the
  payer can transfer the credit back. This operation is idempotent and supports a
  dry run.
  """
  @spec transfer_credit(map(), transfer_credit_request(), list()) ::
          {:ok, transfer_credit_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, transfer_credit_errors()}
  def transfer_credit(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "TransferCredit", input, options)
  end

  @doc """
  Removes one or more tags from a resource.

  Specify only tag keys in your request. Don't specify the value.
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
  Updates billing preferences for the specified feature.

  Each feature targets a distinct billing capability and has its own set of
  supported keys. The action sets the value for each provided key; keys not
  present in the request are unchanged.

  To set sharing keys (`RI_SHARING`, `CREDIT_SHARING`, `CREDIT_LEVEL_SHARING`,
  `BENEFIT_LEVEL_SHARING`, and sharing keys under `CREDIT_PREFERENCE_OPTIONS`),
  you must use the management account of a consolidated billing family. To set the
  `credit/{creditId}/status` key, you must own the credit or use the management
  account of its family.
  """
  @spec update_billing_preferences(map(), update_billing_preferences_request(), list()) ::
          {:ok, update_billing_preferences_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_billing_preferences_errors()}
  def update_billing_preferences(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateBillingPreferences", input, options)
  end

  @doc """
  An API to update the attributes of the billing view.
  """
  @spec update_billing_view(map(), update_billing_view_request(), list()) ::
          {:ok, update_billing_view_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_billing_view_errors()}
  def update_billing_view(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateBillingView", input, options)
  end
end
