# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.AppMonetization do
  @moduledoc """
  AWS App Monetization is a billing and entitlement service for applications that
  you build on
  AWS.

  You define pricing plans and usage metrics for an app, record usage as it
  occurs, and check
  whether a user is entitled to a feature. Your users subscribe, pay, and manage
  their billing
  through hosted pages that AWS App Monetization provides. The service also
  reports subscription,
  usage, revenue, and AWS infrastructure cost analytics for each app.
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

      alternative_inputs() :: %{
        "comparables" => list(comparable()),
        "comparablesOptIn" => list(any()),
        "outsideOptions" => list(outside_option())
      }

  """
  @type alternative_inputs() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      alternatives_outcome() :: %{
        "comparablesDropped" => list(dropped_comparable()),
        "comparablesUsed" => list(String.t() | atom())
      }

  """
  @type alternatives_outcome() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app() :: %{
        "appId" => String.t() | atom(),
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type app() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_payment_registration() :: %{
        "additionalAppEligibility" => list(any()),
        "appId" => String.t() | atom(),
        "businessType" => list(any()),
        "createdAt" => non_neg_integer(),
        "developerAddress" => developer_address(),
        "displayName" => String.t() | atom(),
        "email" => String.t() | atom(),
        "legalName" => String.t() | atom(),
        "paymentRegistrationId" => String.t() | atom(),
        "paymentRegistrationStatus" => list(any()),
        "status" => list(any()),
        "supportEmail" => String.t() | atom(),
        "supportPhone" => String.t() | atom(),
        "taxRegistrationNumber" => String.t() | atom(),
        "taxRegistrations" => list(tax_registration()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type app_payment_registration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_quota() :: %{
        "includedQuantity" => float(),
        "maxQuantity" => float(),
        "overagePolicy" => list(any()),
        "overagePrice" => price(),
        "tieredOverage" => tiered_overage()
      }

  """
  @type app_quota() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      app_tiered_quota() :: %{
        "includedQuantity" => float(),
        "maxQuantity" => float(),
        "tieredPrice" => tiered_price()
      }

  """
  @type app_tiered_quota() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      archive_metric_request() :: %{}

  """
  @type archive_metric_request() :: %{}

  @typedoc """

  ## Example:

      archive_metric_response() :: %{
        "appId" => String.t() | atom(),
        "metricId" => String.t() | atom()
      }

  """
  @type archive_metric_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      archive_plan_request() :: %{}

  """
  @type archive_plan_request() :: %{}

  @typedoc """

  ## Example:

      archive_plan_response() :: %{
        "appId" => String.t() | atom(),
        "planId" => String.t() | atom()
      }

  """
  @type archive_plan_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      billable_action() :: %{
        "minutesSaved" => float(),
        "moneySaved" => float(),
        "name" => String.t() | atom(),
        "typicalMonthlyUsage" => float(),
        "unit" => String.t() | atom(),
        "unitCost" => float(),
        "valuePerUse" => float()
      }

  """
  @type billable_action() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      break_even_point() :: %{
        "costPerPayer" => price(),
        "payers" => float()
      }

  """
  @type break_even_point() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      break_even_range() :: %{
        "expected" => break_even_point(),
        "high" => break_even_point(),
        "low" => break_even_point()
      }

  """
  @type break_even_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cancel_subscription_request() :: %{
        required("effectiveAt") => non_neg_integer(),
        required("scope") => list(any())
      }

  """
  @type cancel_subscription_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cancel_subscription_response() :: %{
        "cancellationEffectiveAt" => non_neg_integer(),
        "subscription" => subscription()
      }

  """
  @type cancel_subscription_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      checkout_drop_off() :: %{
        "flat" => float(),
        "freePlan" => float(),
        "perUse" => float(),
        "tiered" => float()
      }

  """
  @type checkout_drop_off() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      checkout_item() :: %{
        "oneTimePriceId" => String.t() | atom(),
        "quantity" => [integer()]
      }

  """
  @type checkout_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      checkout_redirect() :: %{
        "checkoutUrl" => String.t() | atom(),
        "expiresAt" => non_neg_integer()
      }

  """
  @type checkout_redirect() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      comparable() :: %{
        "cap" => float(),
        "features" => map(),
        "includedUnits" => float(),
        "mechanism" => list(any()),
        "name" => String.t() | atom(),
        "overageRate" => float(),
        "price" => price(),
        "quality" => float(),
        "url" => String.t() | atom()
      }

  """
  @type comparable() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => String.t() | atom(),
        "resourceId" => [String.t() | atom()],
        "resourceType" => [String.t() | atom()]
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cost_cover() :: %{
        "margin" => float(),
        "price" => price()
      }

  """
  @type cost_cover() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cost_group() :: %{
        "cost" => String.t() | atom(),
        "key" => String.t() | atom()
      }

  """
  @type cost_group() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cost_inputs() :: %{
        "fixedMonthlyCost" => float(),
        "margins" => list(float()),
        "source" => list(any()),
        "unknown" => list(String.t() | atom())
      }

  """
  @type cost_inputs() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cost_outcome() :: %{
        "breakEven" => break_even_range(),
        "coverPrices" => list(cost_cover()),
        "coverStatus" => list(any()),
        "impliedMargin" => [float()],
        "status" => list(any())
      }

  """
  @type cost_outcome() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cost_tracking_configuration() :: %{
        "roleArn" => String.t() | atom()
      }

  """
  @type cost_tracking_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_app_payment_registration_request() :: %{
        optional("businessType") => list(any()),
        optional("clientToken") => String.t() | atom(),
        optional("developerAddress") => developer_address(),
        optional("displayName") => String.t() | atom(),
        optional("email") => String.t() | atom(),
        optional("invoiceLogo") => binary(),
        optional("legalName") => String.t() | atom(),
        optional("supportEmail") => String.t() | atom(),
        optional("supportPhone") => String.t() | atom(),
        optional("taxRegistrationNumber") => String.t() | atom(),
        optional("taxRegistrations") => list(tax_registration()),
        required("refreshUrl") => String.t() | atom(),
        required("returnUrl") => String.t() | atom(),
        required("scope") => list(any())
      }

  """
  @type create_app_payment_registration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_app_payment_registration_response() :: %{
        "expiresAt" => non_neg_integer(),
        "registrationUrl" => String.t() | atom()
      }

  """
  @type create_app_payment_registration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_app_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("costTracking") => cost_tracking_configuration(),
        optional("description") => String.t() | atom(),
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_app_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_app_response() :: %{
        "app" => app()
      }

  """
  @type create_app_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_billing_portal_session_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("sessionDurationSeconds") => integer(),
        required("refreshUrl") => String.t() | atom(),
        required("returnUrl") => String.t() | atom(),
        required("scope") => list(any())
      }

  """
  @type create_billing_portal_session_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_billing_portal_session_response() :: %{
        "billingPortalUrl" => String.t() | atom(),
        "expiresAt" => non_neg_integer(),
        "manageToken" => String.t() | atom(),
        "sessionToken" => String.t() | atom()
      }

  """
  @type create_billing_portal_session_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_metric_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("tags") => map(),
        required("definition") => metric_definition(),
        required("description") => String.t() | atom(),
        required("eventType") => String.t() | atom(),
        required("name") => String.t() | atom(),
        required("unitName") => String.t() | atom()
      }

  """
  @type create_metric_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_metric_response() :: %{
        "metric" => metric()
      }

  """
  @type create_metric_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_one_time_checkout_session_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("items") => list(checkout_item()),
        required("returnUrl") => String.t() | atom(),
        required("scope") => list(any())
      }

  """
  @type create_one_time_checkout_session_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_one_time_checkout_session_response() :: %{
        "checkoutSessionId" => String.t() | atom(),
        "checkoutUrl" => String.t() | atom(),
        "expiresAt" => non_neg_integer()
      }

  """
  @type create_one_time_checkout_session_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_one_time_price_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("tags") => map(),
        required("definition") => one_time_price_definition()
      }

  """
  @type create_one_time_price_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_one_time_price_response() :: %{
        "oneTimePrice" => one_time_price()
      }

  """
  @type create_one_time_price_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_plan_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("tags") => map(),
        required("definition") => plan_definition()
      }

  """
  @type create_plan_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_plan_response() :: %{
        "plan" => plan()
      }

  """
  @type create_plan_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_subscription_checkout_session_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("planId") => String.t() | atom(),
        optional("sessionDurationSeconds") => integer(),
        required("refreshUrl") => String.t() | atom(),
        required("returnUrl") => String.t() | atom(),
        required("scope") => list(any())
      }

  """
  @type create_subscription_checkout_session_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_subscription_checkout_session_response() :: %{
        "outcome" => list()
      }

  """
  @type create_subscription_checkout_session_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_charge() :: %{
        "amount" => String.t() | atom(),
        "chargeId" => String.t() | atom(),
        "currency" => String.t() | atom(),
        "description" => String.t() | atom(),
        "metricId" => String.t() | atom(),
        "taxCode" => String.t() | atom()
      }

  """
  @type custom_charge() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      customer_type() :: %{
        "featureWeights" => map(),
        "name" => String.t() | atom(),
        "share" => float(),
        "usageMultiplier" => float(),
        "usageSpread" => list(any()),
        "valuePerUseMultiplier" => float()
      }

  """
  @type customer_type() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_app_request() :: %{
        optional("identifier") => String.t() | atom(),
        optional("scope") => list(any())
      }

  """
  @type delete_app_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_app_response() :: %{
        "appId" => String.t() | atom(),
        "arn" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_app_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_one_time_price_request() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_one_time_price_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_one_time_price_response() :: %{}

  """
  @type delete_one_time_price_response() :: %{}

  @typedoc """

  ## Example:

      delete_third_party_cost_request() :: %{}

  """
  @type delete_third_party_cost_request() :: %{}

  @typedoc """

  ## Example:

      delete_third_party_cost_response() :: %{}

  """
  @type delete_third_party_cost_response() :: %{}

  @typedoc """

  ## Example:

      developer_address() :: %{
        "city" => String.t() | atom(),
        "country" => String.t() | atom(),
        "postalCode" => String.t() | atom(),
        "state" => String.t() | atom(),
        "street1" => String.t() | atom(),
        "street2" => String.t() | atom()
      }

  """
  @type developer_address() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dropped_comparable() :: %{
        "name" => String.t() | atom(),
        "price" => price(),
        "reason" => String.t() | atom()
      }

  """
  @type dropped_comparable() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      entitlement_metric_status() :: %{
        "includedQuantity" => [float()],
        "metricId" => String.t() | atom(),
        "remainingQuantity" => [float()],
        "usedQuantity" => [float()]
      }

  """
  @type entitlement_metric_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      entitlement_reason() :: %{
        "category" => list(any()),
        "code" => list(any())
      }

  """
  @type entitlement_reason() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      evaluated_plan_price() :: %{
        "creditPacks" => list(recommended_credit_pack()),
        "monthlyProfit" => String.t() | atom(),
        "paidShare" => float(),
        "planCode" => String.t() | atom(),
        "plans" => list(recommended_plan()),
        "price" => price(),
        "verdict" => list(any())
      }

  """
  @type evaluated_plan_price() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      feature_scores() :: %{
        "appScores" => map(),
        "weights" => map()
      }

  """
  @type feature_scores() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      free_tier_outcome() :: %{
        "conversion" => float(),
        "freeUsers" => float(),
        "monthlyCost" => price(),
        "status" => list(any()),
        "statusSource" => list(any()),
        "trialDays" => integer()
      }

  """
  @type free_tier_outcome() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_infra_cost_summary_request() :: %{
        optional("filterBy") => map(),
        optional("groupBy") => list(any()),
        required("costType") => list(any()),
        required("endedAt") => non_neg_integer(),
        required("scope") => list(any()),
        required("startedAt") => non_neg_integer()
      }

  """
  @type get_app_infra_cost_summary_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_infra_cost_summary_response() :: %{
        "appId" => String.t() | atom(),
        "costType" => list(any()),
        "currency" => list(any()),
        "endedAt" => non_neg_integer(),
        "groupBy" => list(any()),
        "groups" => list(cost_group()),
        "startedAt" => non_neg_integer(),
        "total" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_app_infra_cost_summary_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_payment_registration_request() :: %{
        required("scope") => list(any())
      }

  """
  @type get_app_payment_registration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_payment_registration_response() :: %{
        "appPaymentRegistration" => app_payment_registration()
      }

  """
  @type get_app_payment_registration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_request() :: %{
        optional("identifier") => String.t() | atom(),
        optional("scope") => list(any())
      }

  """
  @type get_app_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_response() :: %{
        "app" => app()
      }

  """
  @type get_app_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_revenue_summary_request() :: %{
        optional("filterBy") => map(),
        optional("groupBy") => list(any()),
        optional("period") => String.t() | atom(),
        required("scope") => list(any())
      }

  """
  @type get_app_revenue_summary_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_revenue_summary_response() :: %{
        "appId" => String.t() | atom(),
        "currency" => list(any()),
        "groupBy" => list(any()),
        "groups" => list(revenue_group()),
        "period" => String.t() | atom(),
        "subscriptionRevenue" => String.t() | atom(),
        "totalRevenue" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "usageRevenue" => String.t() | atom()
      }

  """
  @type get_app_revenue_summary_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_subscription_summary_request() :: %{
        optional("filterBy") => map(),
        optional("groupBy") => list(any()),
        required("scope") => list(any())
      }

  """
  @type get_app_subscription_summary_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_subscription_summary_response() :: %{
        "appId" => String.t() | atom(),
        "groupBy" => list(any()),
        "groups" => list(subscription_group()),
        "totalSubscribers" => integer(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_app_subscription_summary_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_usage_summary_request() :: %{
        optional("filterBy") => map(),
        optional("groupBy") => list(any()),
        required("endedAt") => non_neg_integer(),
        required("scope") => list(any()),
        required("startedAt") => non_neg_integer()
      }

  """
  @type get_app_usage_summary_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_app_usage_summary_response() :: %{
        "appId" => String.t() | atom(),
        "endedAt" => non_neg_integer(),
        "groupBy" => list(any()),
        "groups" => list(usage_group()),
        "startedAt" => non_neg_integer(),
        "totalEvents" => [float()],
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_app_usage_summary_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_entitlement_decision_request() :: %{
        optional("properties") => map(),
        required("eventType") => String.t() | atom(),
        required("quantity") => String.t() | atom(),
        required("scope") => list(any()),
        required("userId") => String.t() | atom()
      }

  """
  @type get_entitlement_decision_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_entitlement_decision_response() :: %{
        "decision" => list(any()),
        "metrics" => list(entitlement_metric_status()),
        "planId" => String.t() | atom(),
        "reason" => entitlement_reason()
      }

  """
  @type get_entitlement_decision_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_metric_request() :: %{
        optional("stage") => list(any()),
        required("scope") => list(any())
      }

  """
  @type get_metric_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_metric_response() :: %{
        "metric" => metric()
      }

  """
  @type get_metric_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_metric_usage_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("endedAt") => non_neg_integer(),
        required("scope") => list(any()),
        required("startedAt") => non_neg_integer()
      }

  """
  @type get_metric_usage_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_metric_usage_response() :: %{
        "nextToken" => String.t() | atom(),
        "usage" => list(metric_usage())
      }

  """
  @type get_metric_usage_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_one_time_price_request() :: %{
        required("scope") => list(any())
      }

  """
  @type get_one_time_price_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_one_time_price_response() :: %{
        "oneTimePrice" => one_time_price()
      }

  """
  @type get_one_time_price_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_plan_recommendation_request() :: %{
        optional("alternatives") => alternative_inputs(),
        optional("appName") => String.t() | atom(),
        optional("context") => request_context(),
        optional("costs") => cost_inputs(),
        optional("features") => feature_scores(),
        optional("hourlyRate") => float(),
        optional("market") => market_inputs(),
        optional("planOptions") => plan_options(),
        optional("valueKind") => list(any()),
        optional("valueShare") => float(),
        required("actions") => list(billable_action()),
        required("appType") => list(any()),
        required("segment") => list(any())
      }

  """
  @type get_plan_recommendation_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_plan_recommendation_response() :: %{
        "alternatives" => alternatives_outcome(),
        "analysis" => pricing_analysis(),
        "basis" => String.t() | atom(),
        "confidence" => list(any()),
        "confidenceReason" => String.t() | atom(),
        "costs" => cost_outcome(),
        "creditPacks" => list(recommended_credit_pack()),
        "details" => String.t() | atom(),
        "planOptions" => plan_options_outcome(),
        "plans" => list(recommended_plan()),
        "pricingModel" => list(any()),
        "recommendationVersion" => String.t() | atom(),
        "recommendedPrice" => price(),
        "recommendedPriceRange" => price_range(),
        "summary" => String.t() | atom(),
        "unitPrices" => list(unit_price()),
        "verdict" => list(any())
      }

  """
  @type get_plan_recommendation_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_plan_request() :: %{
        optional("stage") => list(any()),
        required("scope") => list(any())
      }

  """
  @type get_plan_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_plan_response() :: %{
        "plan" => plan()
      }

  """
  @type get_plan_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_subscription_history_request() :: %{
        optional("effectiveAfter") => non_neg_integer(),
        optional("effectiveBefore") => non_neg_integer(),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("scope") => list(any())
      }

  """
  @type get_subscription_history_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_subscription_history_response() :: %{
        "items" => list(subscription()),
        "nextToken" => String.t() | atom()
      }

  """
  @type get_subscription_history_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_subscription_request() :: %{
        required("scope") => list(any())
      }

  """
  @type get_subscription_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_subscription_response() :: %{
        "currentPeriodEndsAt" => non_neg_integer(),
        "pendingChange" => pending_change(),
        "subscription" => subscription()
      }

  """
  @type get_subscription_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_third_party_cost_request() :: %{}

  """
  @type get_third_party_cost_request() :: %{}

  @typedoc """

  ## Example:

      get_third_party_cost_response() :: %{
        "item" => third_party_cost_item()
      }

  """
  @type get_third_party_cost_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      idempotency_conflict_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type idempotency_conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_exception() :: %{
        "message" => String.t() | atom(),
        "retryAfterSeconds" => [integer()]
      }

  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      invalid_configuration_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type invalid_configuration_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_apps_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_apps_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_apps_response() :: %{
        "apps" => list(app()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_apps_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_metrics_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("stage") => list(any()),
        required("scope") => list(any())
      }

  """
  @type list_metrics_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_metrics_response() :: %{
        "metrics" => list(metric()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_metrics_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_one_time_prices_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()],
        optional("stage") => list(any()),
        required("scope") => list(any())
      }

  """
  @type list_one_time_prices_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_one_time_prices_response() :: %{
        "nextToken" => [String.t() | atom()],
        "oneTimePrices" => list(one_time_price())
      }

  """
  @type list_one_time_prices_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_plans_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("stage") => list(any()),
        required("scope") => list(any())
      }

  """
  @type list_plans_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_plans_response() :: %{
        "nextToken" => String.t() | atom(),
        "plans" => list(plan())
      }

  """
  @type list_plans_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_subscriptions_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("scope") => list(any())
      }

  """
  @type list_subscriptions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_subscriptions_response() :: %{
        "items" => list(subscription_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_subscriptions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_request() :: %{}

  """
  @type list_tags_for_resource_request() :: %{}

  @typedoc """

  ## Example:

      list_tags_for_resource_response() :: %{
        "tags" => map()
      }

  """
  @type list_tags_for_resource_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_third_party_costs_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_third_party_costs_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_third_party_costs_response() :: %{
        "items" => list(third_party_cost_item()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_third_party_costs_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      market_inputs() :: %{
        "checkoutDropOff" => checkout_drop_off(),
        "customerTypes" => list(customer_type()),
        "expectedUsers" => float(),
        "measuredConversion" => measured_conversion()
      }

  """
  @type market_inputs() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      max_tier_outcome() :: %{
        "price" => price(),
        "status" => list(any())
      }

  """
  @type max_tier_outcome() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      measured_conversion() :: %{
        "payingUsers" => float(),
        "users" => float()
      }

  """
  @type measured_conversion() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metric() :: %{
        "appId" => String.t() | atom(),
        "arn" => String.t() | atom(),
        "definition" => metric_definition(),
        "description" => String.t() | atom(),
        "eventType" => String.t() | atom(),
        "metricId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "stage" => list(any()),
        "unitName" => String.t() | atom()
      }

  """
  @type metric() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metric_definition() :: %{
        "filters" => list(metric_filter()),
        "function" => list(any()),
        "functionField" => String.t() | atom(),
        "groupBy" => list(String.t() | atom()),
        "period" => list(any())
      }

  """
  @type metric_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metric_filter() :: %{
        "field" => String.t() | atom(),
        "operator" => list(any()),
        "values" => list(String.t() | atom())
      }

  """
  @type metric_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metric_usage() :: %{
        "metricId" => String.t() | atom(),
        "quantity" => String.t() | atom()
      }

  """
  @type metric_usage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      model_comparison() :: %{
        "margin" => [float()],
        "monthlyProfit" => String.t() | atom(),
        "monthlyRevenue" => price(),
        "paidShare" => float(),
        "pricingModel" => list(any())
      }

  """
  @type model_comparison() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      one_time_price() :: %{
        "appId" => String.t() | atom(),
        "arn" => String.t() | atom(),
        "definition" => one_time_price_definition(),
        "oneTimePriceId" => String.t() | atom(),
        "stage" => list(any())
      }

  """
  @type one_time_price() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      one_time_price_definition() :: %{
        "capacity" => float(),
        "metricId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "price" => price()
      }

  """
  @type one_time_price_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      outside_option() :: %{
        "features" => map(),
        "monthlyCost" => float(),
        "name" => String.t() | atom(),
        "quality" => float()
      }

  """
  @type outside_option() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      payment_failure_policy() :: %{
        "downgradeToPlanId" => String.t() | atom(),
        "retryAttempts" => [integer()],
        "retryWindowDays" => [integer()]
      }

  """
  @type payment_failure_policy() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      pending_change() :: %{
        "effectiveAt" => non_neg_integer(),
        "planId" => String.t() | atom(),
        "planName" => String.t() | atom()
      }

  """
  @type pending_change() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      plan() :: %{
        "appId" => String.t() | atom(),
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "definition" => plan_definition(),
        "planId" => String.t() | atom(),
        "stage" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type plan() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      plan_definition() :: %{
        "billingCycle" => list(any()),
        "description" => String.t() | atom(),
        "includedQuotas" => map(),
        "name" => String.t() | atom(),
        "paymentFailurePolicy" => payment_failure_policy(),
        "subscriptionPrice" => price(),
        "taxCode" => String.t() | atom()
      }

  """
  @type plan_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      plan_options() :: %{
        "annualPlanInclusion" => list(any()),
        "creditPackInclusion" => list(any()),
        "freeTierInclusion" => list(any()),
        "maxTierInclusion" => list(any()),
        "planPrices" => list(plan_price()),
        "pricingModelPreference" => list(any()),
        "publishedPrice" => published_price()
      }

  """
  @type plan_options() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      plan_options_outcome() :: %{
        "evaluatedPlanPrices" => list(evaluated_plan_price()),
        "freeTier" => free_tier_outcome(),
        "maxTier" => max_tier_outcome(),
        "preferenceOutcome" => list(any())
      }

  """
  @type plan_options_outcome() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      plan_price() :: %{
        "actionName" => String.t() | atom(),
        "planCode" => String.t() | atom(),
        "price" => price()
      }

  """
  @type plan_price() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      plan_selection_redirect() :: %{
        "expiresAt" => non_neg_integer(),
        "pricingUrl" => String.t() | atom(),
        "sessionToken" => String.t() | atom()
      }

  """
  @type plan_selection_redirect() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      price() :: %{
        "amount" => String.t() | atom(),
        "currencyCode" => String.t() | atom()
      }

  """
  @type price() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      price_range() :: %{
        "high" => price(),
        "low" => price()
      }

  """
  @type price_range() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      pricing_analysis() :: %{
        "frictionAlternative" => list(any()),
        "modelComparison" => list(model_comparison()),
        "pricingModelCaveats" => list(list(any())())
      }

  """
  @type pricing_analysis() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      publish_draft_request() :: %{}

  """
  @type publish_draft_request() :: %{}

  @typedoc """

  ## Example:

      publish_draft_response() :: %{
        "app" => app()
      }

  """
  @type publish_draft_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      published_price() :: %{
        "amount" => String.t() | atom(),
        "currencyCode" => String.t() | atom()
      }

  """
  @type published_price() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_aws_service_event_request() :: %{
        optional("awsRegion") => String.t() | atom(),
        optional("clientToken") => String.t() | atom(),
        optional("properties") => map(),
        optional("quantity") => String.t() | atom(),
        required("operation") => String.t() | atom(),
        required("scope") => list(any()),
        required("service") => String.t() | atom(),
        required("timestamp") => non_neg_integer(),
        required("userId") => String.t() | atom()
      }

  """
  @type put_aws_service_event_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_aws_service_event_response() :: %{
        "eventId" => [String.t() | atom()],
        "status" => list(any())
      }

  """
  @type put_aws_service_event_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_custom_charges_request() :: %{
        required("charges") => list(custom_charge()),
        required("scope") => list(any())
      }

  """
  @type put_custom_charges_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_custom_charges_response() :: %{
        "billingPeriodEndAt" => non_neg_integer(),
        "billingPeriodStartAt" => non_neg_integer()
      }

  """
  @type put_custom_charges_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_event_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("properties") => map(),
        required("eventType") => String.t() | atom(),
        required("quantity") => String.t() | atom(),
        required("scope") => list(any()),
        required("timestamp") => non_neg_integer(),
        required("userId") => String.t() | atom()
      }

  """
  @type put_event_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_event_response() :: %{
        "eventId" => [String.t() | atom()],
        "status" => [String.t() | atom()]
      }

  """
  @type put_event_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_third_party_cost_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("costId") => String.t() | atom(),
        optional("currency") => list(any()),
        optional("description") => String.t() | atom(),
        optional("effectiveFrom") => String.t() | atom(),
        optional("effectiveTo") => String.t() | atom(),
        optional("frequency") => list(any()),
        required("amount") => String.t() | atom(),
        required("label") => String.t() | atom()
      }

  """
  @type put_third_party_cost_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_third_party_cost_response() :: %{
        "item" => third_party_cost_item()
      }

  """
  @type put_third_party_cost_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      recommended_credit_pack() :: %{
        "actionName" => String.t() | atom(),
        "name" => String.t() | atom(),
        "price" => price(),
        "quantity" => float()
      }

  """
  @type recommended_credit_pack() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      recommended_plan() :: %{
        "billingCycle" => list(any()),
        "downgradePlanCodes" => list(String.t() | atom()),
        "includedQuotas" => list(recommended_quota()),
        "name" => String.t() | atom(),
        "planCode" => String.t() | atom(),
        "price" => price(),
        "upgradePlanCodes" => list(String.t() | atom())
      }

  """
  @type recommended_plan() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      recommended_quota() :: %{
        "actionName" => String.t() | atom(),
        "includedQuantity" => float(),
        "overagePolicy" => list(any()),
        "overagePrice" => price()
      }

  """
  @type recommended_quota() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      request_context() :: %{
        "customerTypeDescriptions" => map(),
        "expectedUsersBasis" => String.t() | atom(),
        "nonAwsCostsNote" => String.t() | atom(),
        "usageSources" => map(),
        "valueBasis" => String.t() | atom()
      }

  """
  @type request_context() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "message" => String.t() | atom(),
        "resourceId" => [String.t() | atom()],
        "resourceType" => [String.t() | atom()]
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      revenue_group() :: %{
        "key" => String.t() | atom(),
        "subscriptionRevenue" => String.t() | atom(),
        "totalRevenue" => String.t() | atom(),
        "usageRevenue" => String.t() | atom(),
        "users" => integer()
      }

  """
  @type revenue_group() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      revision_conflict_exception() :: %{
        "currentRevision" => integer(),
        "message" => String.t() | atom()
      }

  """
  @type revision_conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "message" => String.t() | atom(),
        "quotaCode" => [String.t() | atom()],
        "resourceId" => [String.t() | atom()],
        "resourceType" => [String.t() | atom()],
        "serviceCode" => [String.t() | atom()]
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_unavailable_exception() :: %{
        "message" => String.t() | atom(),
        "retryAfterSeconds" => [integer()]
      }

  """
  @type service_unavailable_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subscription() :: %{
        "appId" => String.t() | atom(),
        "billingAnchorDate" => non_neg_integer(),
        "billingCycle" => list(any()),
        "effectiveAt" => non_neg_integer(),
        "planId" => String.t() | atom(),
        "userId" => String.t() | atom()
      }

  """
  @type subscription() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subscription_change() :: %{
        "effectiveAt" => non_neg_integer()
      }

  """
  @type subscription_change() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subscription_group() :: %{
        "count" => integer(),
        "key" => String.t() | atom()
      }

  """
  @type subscription_group() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subscription_summary() :: %{
        "appId" => String.t() | atom(),
        "billingAnchorDate" => non_neg_integer(),
        "billingCycle" => list(any()),
        "effectiveAt" => non_neg_integer(),
        "planId" => String.t() | atom(),
        "userId" => String.t() | atom()
      }

  """
  @type subscription_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_request() :: %{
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

      tax_registration() :: %{
        "collectionType" => String.t() | atom(),
        "countryCode" => String.t() | atom(),
        "locality" => String.t() | atom(),
        "registrationId" => String.t() | atom(),
        "registrationType" => list(any()),
        "state" => String.t() | atom()
      }

  """
  @type tax_registration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      third_party_cost_item() :: %{
        "amount" => String.t() | atom(),
        "appId" => String.t() | atom(),
        "costId" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "currency" => list(any()),
        "description" => String.t() | atom(),
        "effectiveFrom" => String.t() | atom(),
        "effectiveTo" => String.t() | atom(),
        "frequency" => list(any()),
        "label" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type third_party_cost_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      throttling_exception() :: %{
        "message" => String.t() | atom(),
        "quotaCode" => [String.t() | atom()],
        "retryAfterSeconds" => [integer()],
        "serviceCode" => [String.t() | atom()]
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tier_band() :: %{
        "firstUnit" => float(),
        "lastUnit" => float(),
        "unitPrice" => price()
      }

  """
  @type tier_band() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tiered_overage() :: %{
        "semantics" => list(any()),
        "tiers" => list(tier_band())
      }

  """
  @type tiered_overage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tiered_price() :: %{
        "semantics" => list(any()),
        "tiers" => list(tier_band())
      }

  """
  @type tiered_price() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unit_price() :: %{
        "actionName" => String.t() | atom(),
        "price" => price()
      }

  """
  @type unit_price() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_request() :: %{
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

      update_app_payment_registration_request() :: %{
        optional("developerAddress") => developer_address(),
        optional("displayName") => String.t() | atom(),
        optional("email") => String.t() | atom(),
        optional("invoiceLogo") => binary(),
        optional("legalName") => String.t() | atom(),
        optional("paymentRegistrationId") => String.t() | atom(),
        optional("supportEmail") => String.t() | atom(),
        optional("supportPhone") => String.t() | atom(),
        optional("taxRegistrationNumber") => String.t() | atom(),
        optional("taxRegistrations") => list(tax_registration()),
        required("scope") => list(any())
      }

  """
  @type update_app_payment_registration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_app_payment_registration_response() :: %{
        "appPaymentRegistration" => app_payment_registration()
      }

  """
  @type update_app_payment_registration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_app_request() :: %{
        optional("costTracking") => cost_tracking_configuration(),
        optional("description") => String.t() | atom(),
        optional("identifier") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        optional("scope") => list(any())
      }

  """
  @type update_app_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_app_response() :: %{
        "app" => app()
      }

  """
  @type update_app_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_metric_request() :: %{
        optional("definition") => metric_definition(),
        optional("description") => String.t() | atom(),
        optional("eventType") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        optional("unitName") => String.t() | atom()
      }

  """
  @type update_metric_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_metric_response() :: %{
        "metric" => metric()
      }

  """
  @type update_metric_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_one_time_price_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("definition") => one_time_price_definition()
      }

  """
  @type update_one_time_price_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_one_time_price_response() :: %{
        "oneTimePrice" => one_time_price()
      }

  """
  @type update_one_time_price_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_plan_request() :: %{
        required("definition") => plan_definition()
      }

  """
  @type update_plan_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_plan_response() :: %{
        "plan" => plan()
      }

  """
  @type update_plan_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      usage_group() :: %{
        "key" => String.t() | atom(),
        "metricName" => String.t() | atom(),
        "usage" => [float()]
      }

  """
  @type usage_group() :: %{(String.t() | atom()) => any()}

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
        "name" => [String.t() | atom()]
      }

  """
  @type validation_exception_field() :: %{(String.t() | atom()) => any()}

  @type archive_metric_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | revision_conflict_exception()
          | resource_not_found_exception()
          | invalid_configuration_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type archive_plan_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | revision_conflict_exception()
          | resource_not_found_exception()
          | invalid_configuration_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type cancel_subscription_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_app_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | idempotency_conflict_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_app_payment_registration_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_billing_portal_session_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type create_metric_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | revision_conflict_exception()
          | resource_not_found_exception()
          | invalid_configuration_exception()
          | internal_server_exception()
          | idempotency_conflict_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_one_time_checkout_session_errors() ::
          validation_exception()
          | throttling_exception()
          | service_unavailable_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_one_time_price_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | revision_conflict_exception()
          | resource_not_found_exception()
          | invalid_configuration_exception()
          | internal_server_exception()
          | idempotency_conflict_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_plan_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | revision_conflict_exception()
          | resource_not_found_exception()
          | invalid_configuration_exception()
          | internal_server_exception()
          | idempotency_conflict_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_subscription_checkout_session_errors() ::
          validation_exception()
          | throttling_exception()
          | service_unavailable_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_app_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_one_time_price_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | revision_conflict_exception()
          | resource_not_found_exception()
          | invalid_configuration_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_third_party_cost_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_app_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_app_infra_cost_summary_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_app_payment_registration_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_app_revenue_summary_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_app_subscription_summary_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_app_usage_summary_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_entitlement_decision_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_metric_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_metric_usage_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_one_time_price_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_plan_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_plan_recommendation_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_subscription_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_subscription_history_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_third_party_cost_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_apps_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_metrics_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_one_time_prices_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_plans_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_subscriptions_errors() ::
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

  @type list_third_party_costs_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type publish_draft_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | invalid_configuration_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type put_aws_service_event_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type put_custom_charges_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type put_event_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type put_third_party_cost_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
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

  @type update_app_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_app_payment_registration_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_metric_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | revision_conflict_exception()
          | resource_not_found_exception()
          | invalid_configuration_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_one_time_price_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | revision_conflict_exception()
          | resource_not_found_exception()
          | invalid_configuration_exception()
          | internal_server_exception()
          | idempotency_conflict_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_plan_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | revision_conflict_exception()
          | resource_not_found_exception()
          | invalid_configuration_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2022-07-26",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "appmonetization",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "AppMonetization",
      signature_version: "v4",
      signing_name: "appmonetization",
      target_prefix: nil
    }
  end

  @doc """
  Archives a metric, removing its definition from the app's draft configuration.

  The removal takes
  effect on the next call to PublishDraft. Already-recorded usage events and usage
  history are
  retained; archiving only stops the metric from aggregating further usage. Any
  plan quota or usage
  pack keyed to the metric is removed with it. If the metric was published, its
  metric ID and
  display name are permanently retired and cannot be reused.
  """
  @spec archive_metric(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          archive_metric_request(),
          list()
        ) ::
          {:ok, archive_metric_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, archive_metric_errors()}
  def archive_metric(%Client{} = client, app_id, metric_id, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/metrics/#{AWS.Util.encode_uri(metric_id)}/archive"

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
  Archives a plan, removing it from the app's draft configuration so that it can
  no longer be
  subscribed to.

  The removal takes effect on the next call to PublishDraft. Existing
  subscriptions
  to the plan are unaffected, and the plan's display name is freed for reuse. The
  plan's included
  quotas are removed with it.
  """
  @spec archive_plan(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          archive_plan_request(),
          list()
        ) ::
          {:ok, archive_plan_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, archive_plan_errors()}
  def archive_plan(%Client{} = client, app_id, plan_id, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/plans/#{AWS.Util.encode_uri(plan_id)}/archive"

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
  Cancels a user's subscription at the end of the current billing period.
  """
  @spec cancel_subscription(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          cancel_subscription_request(),
          list()
        ) ::
          {:ok, cancel_subscription_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_subscription_errors()}
  def cancel_subscription(%Client{} = client, app_id, user_id, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/subscriptions/#{AWS.Util.encode_uri(user_id)}/cancel"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
  Creates an app.

  AWS App Monetization assigns a unique app identifier. This operation is
  idempotent: a repeated request with the same clientToken returns the app created
  by the
  original request.
  """
  @spec create_app(map(), create_app_request(), list()) ::
          {:ok, create_app_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_app_errors()}
  def create_app(%Client{} = client, input, options \\ []) do
    url_path = "/apps"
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
  Creates a hosted URL that an app owner uses to register payment and tax details.
  """
  @spec create_app_payment_registration(
          map(),
          String.t() | atom(),
          create_app_payment_registration_request(),
          list()
        ) ::
          {:ok, create_app_payment_registration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_app_payment_registration_errors()}
  def create_app_payment_registration(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/payment"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
      201
    )
  end

  @doc """
  Opens the AWS App Monetization hosted customer billing portal for a user.

  This operation
  returns the billing portal URL that your application redirects the user's
  browser to. No
  state is persisted.
  """
  @spec create_billing_portal_session(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          create_billing_portal_session_request(),
          list()
        ) ::
          {:ok, create_billing_portal_session_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_billing_portal_session_errors()}
  def create_billing_portal_session(%Client{} = client, app_id, user_id, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/users/#{AWS.Util.encode_uri(user_id)}/billing-portal-sessions"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
      201
    )
  end

  @doc """
  Creates a usage metric definition for an app.

  A metric beyond the Metrics per app quota is
  refused with ServiceQuotaExceededException.
  """
  @spec create_metric(map(), String.t() | atom(), create_metric_request(), list()) ::
          {:ok, create_metric_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_metric_errors()}
  def create_metric(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/metrics"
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
  Creates a checkout session for a one-time purchase of usage packs or add-ons
  against the
  user's current subscription, or against the app when the user has no
  subscription.

  A
  one-time purchase always requires payment, so the response returns a checkout
  URL and a
  checkout session identifier. To subscribe a user to
  a plan or change the user's plan, use CreateSubscriptionCheckoutSession.
  """
  @spec create_one_time_checkout_session(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          create_one_time_checkout_session_request(),
          list()
        ) ::
          {:ok, create_one_time_checkout_session_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_one_time_checkout_session_errors()}
  def create_one_time_checkout_session(%Client{} = client, app_id, user_id, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/users/#{AWS.Util.encode_uri(user_id)}/one-time-checkout-sessions"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
      201
    )
  end

  @doc """
  Creates a one-time price for an app.

  The one-time price exists on the draft (DRAFT) offering until published.
  """
  @spec create_one_time_price(map(), String.t() | atom(), create_one_time_price_request(), list()) ::
          {:ok, create_one_time_price_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_one_time_price_errors()}
  def create_one_time_price(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/one-time-price"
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
  Creates a pricing plan for an app.

  The plan's identifier is not supplied in the request; AWS App
  Monetization mints a server-generated planId and returns it on the created plan.
  The new plan
  exists on the draft (DRAFT) offering until it is published with PublishDraft.
  """
  @spec create_plan(map(), String.t() | atom(), create_plan_request(), list()) ::
          {:ok, create_plan_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_plan_errors()}
  def create_plan(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/plans"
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
  Subscribes a user to a plan or changes the user's current plan.

  The response returns
  exactly one outcome: payment is required (a checkout URL is returned), payment
  is not
  required (an effective date is returned), or, when no plan identifier is
  provided, plan
  selection is required (the hosted pricing page URL is returned). To make a
  one-time
  purchase of usage packs or add-ons, use CreateOneTimeCheckoutSession.
  """
  @spec create_subscription_checkout_session(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          create_subscription_checkout_session_request(),
          list()
        ) ::
          {:ok, create_subscription_checkout_session_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_subscription_checkout_session_errors()}
  def create_subscription_checkout_session(
        %Client{} = client,
        app_id,
        user_id,
        input,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/users/#{AWS.Util.encode_uri(user_id)}/checkout-sessions"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
      201
    )
  end

  @doc """
  Deletes an app.

  If the app's published offering still has plans or metrics, the request fails
  with a `ConflictException`. Deleting an app that no longer exists returns a
  `ResourceNotFoundException`.
  """
  @spec delete_app(map(), String.t() | atom(), delete_app_request(), list()) ::
          {:ok, delete_app_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_app_errors()}
  def delete_app(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}"

    {headers, input} =
      [
        {"identifier", "x-amz-monetization-resource-arn"}
      ]
      |> Request.build_params(input)

    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
  Deletes a one-time price from an app.

  This operation is idempotent.
  """
  @spec delete_one_time_price(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_one_time_price_request(),
          list()
        ) ::
          {:ok, delete_one_time_price_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_one_time_price_errors()}
  def delete_one_time_price(%Client{} = client, app_id, one_time_price_id, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/one-time-price/#{AWS.Util.encode_uri(one_time_price_id)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "clientToken"}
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
  Removes a third-party cost.

  This operation is idempotent: removing a cost that is already absent
  still succeeds. A missing or unauthorized parent app returns a
  ResourceNotFoundException.
  """
  @spec delete_third_party_cost(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_third_party_cost_request(),
          list()
        ) ::
          {:ok, delete_third_party_cost_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_third_party_cost_errors()}
  def delete_third_party_cost(%Client{} = client, app_id, cost_id, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/third-party-cost/#{AWS.Util.encode_uri(cost_id)}"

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
  Returns the details of an app.
  """
  @spec get_app(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_app_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_app_errors()}
  def get_app(%Client{} = client, app_id, scope \\ nil, identifier \\ nil, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}"
    headers = []

    headers =
      if !is_nil(identifier) do
        [{"x-amz-monetization-resource-arn", identifier} | headers]
      else
        headers
      end

    query_params = []

    query_params =
      if !is_nil(scope) do
        [{"scope", scope} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns infrastructure cost for an app, grouped by service (the default), user,
  or time.

  To use
  this operation, you must also have permission for ce:GetCostAndUsage on your
  primary billing
  view.
  """
  @spec get_app_infra_cost_summary(
          map(),
          String.t() | atom(),
          get_app_infra_cost_summary_request(),
          list()
        ) ::
          {:ok, get_app_infra_cost_summary_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_app_infra_cost_summary_errors()}
  def get_app_infra_cost_summary(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/analytics/infra-cost"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
  Returns the current payment registration status and seller profile for an app.
  """
  @spec get_app_payment_registration(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_app_payment_registration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_app_payment_registration_errors()}
  def get_app_payment_registration(%Client{} = client, app_id, scope, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/payment"
    headers = []
    query_params = []

    query_params =
      if !is_nil(scope) do
        [{"scope", scope} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns billed revenue for an app for a billing period, grouped by plan.
  """
  @spec get_app_revenue_summary(
          map(),
          String.t() | atom(),
          get_app_revenue_summary_request(),
          list()
        ) ::
          {:ok, get_app_revenue_summary_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_app_revenue_summary_errors()}
  def get_app_revenue_summary(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/analytics/revenue"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
  Returns subscription counts for an app, grouped by status (the default) or by
  plan.

  The summary contains no subscriber personally identifiable information.
  """
  @spec get_app_subscription_summary(
          map(),
          String.t() | atom(),
          get_app_subscription_summary_request(),
          list()
        ) ::
          {:ok, get_app_subscription_summary_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_app_subscription_summary_errors()}
  def get_app_subscription_summary(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/analytics/subscription"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
  Returns usage for an app, grouped by metric (the default), user, or time.
  """
  @spec get_app_usage_summary(map(), String.t() | atom(), get_app_usage_summary_request(), list()) ::
          {:ok, get_app_usage_summary_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_app_usage_summary_errors()}
  def get_app_usage_summary(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/analytics/usage"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
  Returns an entitlement decision for a user action, indicating whether the action
  is allowed and
  why.

  It takes the pending event's quantity and properties so the check sizes the
  decision per
  metric the way PutEvent counts the event: it applies each metric's filter to the
  properties,
  counts 1 for a COUNT metric, and reads the summed or maxed field value for a SUM
  or MAX metric.
  The decision is DENY when usage already reached the limit, or when folding this
  event in would
  push it past (a SUM or COUNT metric adds the increment to current usage, a MAX
  metric takes the
  larger of the two). Send the same eventType, quantity and properties you will
  send on the event:
  the check applies the rules PutEvent applies to that event. A SUM or MAX metric
  that reads a
  property rejects the check with a ValidationException when the property is
  missing or not a plain
  decimal, including when properties are omitted or sent as {}; a metric filter
  matches only
  properties that are present, so a filtered metric is skipped for an event with
  no properties, as
  PutEvent skips it. It is idempotent, and it may create the user's default-plan
  subscription on
  first use.
  """
  @spec get_entitlement_decision(
          map(),
          String.t() | atom(),
          get_entitlement_decision_request(),
          list()
        ) ::
          {:ok, get_entitlement_decision_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_entitlement_decision_errors()}
  def get_entitlement_decision(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/entitlements/check"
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
  Returns the details of a metric.
  """
  @spec get_metric(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_metric_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_metric_errors()}
  def get_metric(%Client{} = client, app_id, metric_id, scope, stage \\ nil, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/metrics/#{AWS.Util.encode_uri(metric_id)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(scope) do
        [{"scope", scope} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(stage) do
        [{"stage", stage} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a user's raw per-metric usage over a caller-supplied window.

  Usage is aggregated
  by event time with each metric's aggregation function: summed or counted, or the
  largest value
  for a MAX metric, in the environment the scope selects (the live app or its
  sandbox).
  It returns usage only: it does not resolve the user's plan, apply quota, or
  attribute usage
  to a plan. Combine it with GetSubscriptionHistory to compute charges for each
  plan the user
  was on, or compare it against a plan's allowance to make an entitlement
  decision.

  Usage is read at hour resolution: startedAt is floored to its hour and endedAt
  is rounded
  up to the next hour boundary, so the window read can be wider than the requested
  one.

  Paginated over the app's metric set: one page of per-metric usage per call,
  continued
  with nextToken. The window is fixed across a pagination sequence.
  """
  @spec get_metric_usage(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_metric_usage_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_metric_usage_errors()}
  def get_metric_usage(
        %Client{} = client,
        app_id,
        user_id,
        ended_at,
        max_results \\ nil,
        next_token \\ nil,
        scope,
        started_at,
        options \\ []
      ) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/users/#{AWS.Util.encode_uri(user_id)}/usage"
    headers = []
    query_params = []

    query_params =
      if !is_nil(ended_at) do
        [{"endedAt", ended_at} | query_params]
      else
        query_params
      end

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
      if !is_nil(scope) do
        [{"scope", scope} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(started_at) do
        [{"startedAt", started_at} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the details of a one-time price.
  """
  @spec get_one_time_price(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_one_time_price_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_one_time_price_errors()}
  def get_one_time_price(%Client{} = client, app_id, one_time_price_id, scope, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/one-time-price/#{AWS.Util.encode_uri(one_time_price_id)}"

    headers = []
    query_params = []

    query_params =
      if !is_nil(scope) do
        [{"scope", scope} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the details of a plan.
  """
  @spec get_plan(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_plan_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_plan_errors()}
  def get_plan(%Client{} = client, app_id, plan_id, scope, stage \\ nil, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/plans/#{AWS.Util.encode_uri(plan_id)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(scope) do
        [{"scope", scope} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(stage) do
        [{"stage", stage} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a recommended pricing model and plan set for an app, calculated from the
  billable actions, costs, customer types, alternatives and preferences in the
  request.

  Built to be called by an agent working with the developer: most inputs are
  estimates the agent gathers from the app's code and from the developer (who the
  users are, what an action saves them, what it costs to serve), and each optional
  member's documentation says what its absence means, so send only the inputs you
  have a basis for. Stateless: nothing is stored, no app is required, and
  repeating a request returns the same recommendation unless the service has been
  updated in between. Every response carries the rendered texts summary and
  details. Smallest call (MEDIUM confidence):
  {"segment":"CONSUMER","appType":"DAILY_WORKFLOW","actions":[{"unitCost":0.02,"typicalMonthlyUsage":30,"valuePerUse":0.40}]}.
  """
  @spec get_plan_recommendation(map(), get_plan_recommendation_request(), list()) ::
          {:ok, get_plan_recommendation_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_plan_recommendation_errors()}
  def get_plan_recommendation(%Client{} = client, input, options \\ []) do
    url_path = "/plan-recommendation"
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
  Returns a user's current subscription and any pending change.
  """
  @spec get_subscription(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_subscription_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_subscription_errors()}
  def get_subscription(%Client{} = client, app_id, user_id, scope, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/subscriptions/#{AWS.Util.encode_uri(user_id)}"

    headers = []
    query_params = []

    query_params =
      if !is_nil(scope) do
        [{"scope", scope} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the historical subscription records for a user.

  We recommend using pagination to ensure that the operation returns quickly and
  successfully.
  """
  @spec get_subscription_history(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_subscription_history_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_subscription_history_errors()}
  def get_subscription_history(
        %Client{} = client,
        app_id,
        user_id,
        effective_after \\ nil,
        effective_before \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        scope,
        options \\ []
      ) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/subscriptions/#{AWS.Util.encode_uri(user_id)}/history"

    headers = []
    query_params = []

    query_params =
      if !is_nil(effective_after) do
        [{"effectiveAfter", effective_after} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(effective_before) do
        [{"effectiveBefore", effective_before} | query_params]
      else
        query_params
      end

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
      if !is_nil(scope) do
        [{"scope", scope} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a single third-party cost by its identifier.

  An unknown cost identifier returns a
  ResourceNotFoundException.
  """
  @spec get_third_party_cost(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_third_party_cost_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_third_party_cost_errors()}
  def get_third_party_cost(%Client{} = client, app_id, cost_id, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/third-party-cost/#{AWS.Util.encode_uri(cost_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the apps owned by the caller.

  We recommend using pagination to ensure that the
  operation returns quickly and successfully.
  """
  @spec list_apps(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_apps_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_apps_errors()}
  def list_apps(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/apps"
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
  Returns the metrics for an app.

  Returns a paginated list; we recommend using pagination to
  ensure that the operation returns quickly and successfully.
  """
  @spec list_metrics(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_metrics_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_metrics_errors()}
  def list_metrics(
        %Client{} = client,
        app_id,
        max_results \\ nil,
        next_token \\ nil,
        scope,
        stage \\ nil,
        options \\ []
      ) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/metrics"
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
      if !is_nil(scope) do
        [{"scope", scope} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(stage) do
        [{"stage", stage} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the one-time prices for an app.

  Returns a paginated list; use the nextToken value to retrieve additional pages.
  """
  @spec list_one_time_prices(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_one_time_prices_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_one_time_prices_errors()}
  def list_one_time_prices(
        %Client{} = client,
        app_id,
        max_results \\ nil,
        next_token \\ nil,
        scope,
        stage \\ nil,
        options \\ []
      ) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/one-time-price"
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
      if !is_nil(scope) do
        [{"scope", scope} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(stage) do
        [{"stage", stage} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the plans for an app.

  We recommend using pagination to ensure that the operation returns
  quickly and successfully.
  """
  @spec list_plans(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_plans_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_plans_errors()}
  def list_plans(
        %Client{} = client,
        app_id,
        max_results \\ nil,
        next_token \\ nil,
        scope,
        stage \\ nil,
        options \\ []
      ) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/plans"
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
      if !is_nil(scope) do
        [{"scope", scope} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(stage) do
        [{"stage", stage} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the subscriptions for an app.

  We recommend using pagination to ensure that the operation returns quickly and
  successfully.
  """
  @spec list_subscriptions(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom(),
          list()
        ) ::
          {:ok, list_subscriptions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_subscriptions_errors()}
  def list_subscriptions(
        %Client{} = client,
        app_id,
        max_results \\ nil,
        next_token \\ nil,
        scope,
        options \\ []
      ) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/subscriptions"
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
      if !is_nil(scope) do
        [{"scope", scope} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the tags on an app, pricing plan, billing metric or one-time price.
  """
  @spec list_tags_for_resource(map(), String.t() | atom(), list()) ::
          {:ok, list_tags_for_resource_response(), any()}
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
  Returns the third-party costs for an app.

  To calculate a total, sum the amount of the returned
  items; the costs are not prorated. Returns a paginated list; we recommend using
  pagination to
  ensure that the operation returns quickly and successfully.
  """
  @spec list_third_party_costs(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_third_party_costs_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_third_party_costs_errors()}
  def list_third_party_costs(
        %Client{} = client,
        app_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/third-party-cost"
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
  Publishes the app's current draft configuration to live in a single atomic
  operation.

  The
  published configuration includes all plans, metrics, capabilities, usage packs,
  add-ons, and
  free trials. A draft with more plans than the Published plans per app quota
  allows is refused
  with ServiceQuotaExceededException.
  """
  @spec publish_draft(map(), String.t() | atom(), publish_draft_request(), list()) ::
          {:ok, publish_draft_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, publish_draft_errors()}
  def publish_draft(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/publish"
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
  Records an AWS service usage event for cost attribution.

  The event is accepted and processed asynchronously.
  """
  @spec put_aws_service_event(map(), String.t() | atom(), put_aws_service_event_request(), list()) ::
          {:ok, put_aws_service_event_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_aws_service_event_errors()}
  def put_aws_service_event(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/service-events"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
      202
    )
  end

  @doc """
  Adds charges that you compute to the end user's next subscription invoice.

  The charges go to the
  billing period of the user's current subscription that contains the current
  time. You don't
  specify a period.

  Each charge has a `chargeId` that you choose. If you submit a `chargeId` again
  in the same
  billing period, the existing charge is replaced instead of added again. A
  `chargeId` belongs to
  the first billing period that accepts it, so use a value that is unique for this
  user across all
  billing periods, such as a UUID or your own invoice line ID.

  The request succeeds or fails as a whole: either every charge is accepted or
  none is. A
  successful response means that every charge was accepted.

  If you submit a `chargeId` after its billing period has ended, the request fails
  with a
  `ConflictException`. The charge is already recorded. Don't submit it again under
  a new
  `chargeId`, because that bills it twice.

  A billing period holds at most 100 `chargeId` values for each user. If a request
  would exceed
  100, it fails with a `ServiceQuotaExceededException`. Submitting a `chargeId`
  that is already in
  the period doesn't count toward the limit.
  """
  @spec put_custom_charges(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          put_custom_charges_request(),
          list()
        ) ::
          {:ok, put_custom_charges_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_custom_charges_errors()}
  def put_custom_charges(%Client{} = client, app_id, user_id, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/users/#{AWS.Util.encode_uri(user_id)}/custom-charges"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
  Records a usage event for a user of an app.

  Usage events are the raw input that metrics aggregate.
  """
  @spec put_event(map(), String.t() | atom(), put_event_request(), list()) ::
          {:ok, put_event_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_event_errors()}
  def put_event(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/events"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
  Adds or updates a seller-declared third-party (non-AWS) monthly cost for an app.

  Omit the cost
  identifier to create a new cost, or supply an existing cost identifier to update
  it in place. The
  amount is a flat monthly value, and currency defaults to USD when omitted.
  """
  @spec put_third_party_cost(map(), String.t() | atom(), put_third_party_cost_request(), list()) ::
          {:ok, put_third_party_cost_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_third_party_cost_errors()}
  def put_third_party_cost(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/third-party-cost"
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
  Adds or overwrites tags on an app, pricing plan, billing metric or one-time
  price.
  """
  @spec tag_resource(map(), String.t() | atom(), tag_resource_request(), list()) ::
          {:ok, tag_resource_response(), any()}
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
  Removes tags from an app, pricing plan, billing metric or one-time price.
  """
  @spec untag_resource(map(), String.t() | atom(), untag_resource_request(), list()) ::
          {:ok, untag_resource_response(), any()}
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
  Updates an existing app.

  This operation is idempotent.
  """
  @spec update_app(map(), String.t() | atom(), update_app_request(), list()) ::
          {:ok, update_app_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_app_errors()}
  def update_app(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}"

    {headers, input} =
      [
        {"identifier", "x-amz-monetization-resource-arn"}
      ]
      |> Request.build_params(input)

    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
  Updates the payment and tax details on an app's payment registration.
  """
  @spec update_app_payment_registration(
          map(),
          String.t() | atom(),
          update_app_payment_registration_request(),
          list()
        ) ::
          {:ok, update_app_payment_registration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_app_payment_registration_errors()}
  def update_app_payment_registration(%Client{} = client, app_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/payment"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"scope", "scope"}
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
  Updates an existing metric.

  Only a draft metric, one that has never been published, can be
  modified. After a metric is published, every field is frozen and any update is
  rejected with a
  ConflictException. To change a published metric, archive it and create a new
  metric.
  """
  @spec update_metric(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_metric_request(),
          list()
        ) ::
          {:ok, update_metric_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_metric_errors()}
  def update_metric(%Client{} = client, app_id, metric_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/metrics/#{AWS.Util.encode_uri(metric_id)}"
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
  Updates the definition of a one-time price.

  This operation is idempotent.
  """
  @spec update_one_time_price(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_one_time_price_request(),
          list()
        ) ::
          {:ok, update_one_time_price_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_one_time_price_errors()}
  def update_one_time_price(%Client{} = client, app_id, one_time_price_id, input, options \\ []) do
    url_path =
      "/apps/#{AWS.Util.encode_uri(app_id)}/one-time-price/#{AWS.Util.encode_uri(one_time_price_id)}"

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
  Updates an existing plan.

  Only a draft plan, one that has never been published, can be modified.
  After a plan is published, all of its fields are frozen and any update is
  rejected with a
  ConflictException. To change the terms of a published plan, archive it and
  create a new plan.
  """
  @spec update_plan(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_plan_request(),
          list()
        ) ::
          {:ok, update_plan_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_plan_errors()}
  def update_plan(%Client{} = client, app_id, plan_id, input, options \\ []) do
    url_path = "/apps/#{AWS.Util.encode_uri(app_id)}/plans/#{AWS.Util.encode_uri(plan_id)}"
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
end
