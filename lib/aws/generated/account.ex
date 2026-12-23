# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.Account do
  @moduledoc """
  Amazon Web Services Account Management provides operations to view and modify
  the settings of an Amazon Web Services account.

  You can manage the account name and the primary contact information, and verify
  the contact phone number. You can also set the alternate contacts for billing,
  operations, and security. You can update the primary email address and control
  the Amazon Web Services Regions available to the account.

  By default, an operation applies to the account that calls it. If you are in an
  Organizations management account or a delegated administrator account, you can
  specify the account ID of a member account in the same organization.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:

      accept_primary_email_update_request() :: %{
        optional("AccountId") => String.t() | atom(),
        optional("RequesterComment") => String.t() | atom(),
        required("Otp") => String.t() | atom(),
        required("PrimaryEmail") => String.t() | atom()
      }

  """
  @type accept_primary_email_update_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      accept_primary_email_update_response() :: %{
        "MpaSessionArn" => String.t() | atom(),
        "Status" => String.t() | atom()
      }

  """
  @type accept_primary_email_update_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      access_denied_exception() :: %{
        "errorType" => [String.t() | atom()],
        "message" => [String.t() | atom()]
      }

  """
  @type access_denied_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      alternate_contact() :: %{
        "AlternateContactType" => String.t() | atom(),
        "EmailAddress" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "PhoneNumber" => String.t() | atom(),
        "Title" => String.t() | atom()
      }

  """
  @type alternate_contact() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      configuration_request_details() :: %{
        "CompletedAt" => non_neg_integer(),
        "CurrentTeamSessionArn" => String.t() | atom(),
        "NewTeamSessionArn" => String.t() | atom(),
        "Operation" => String.t() | atom(),
        "RequestedProtectedActionsVersion" => String.t() | atom(),
        "RequestedTeamArn" => String.t() | atom(),
        "StartedAt" => non_neg_integer(),
        "Status" => String.t() | atom()
      }

  """
  @type configuration_request_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "errorType" => [String.t() | atom()],
        "message" => [String.t() | atom()]
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      contact_information() :: %{
        "AddressLine1" => String.t() | atom(),
        "AddressLine2" => String.t() | atom(),
        "AddressLine3" => String.t() | atom(),
        "City" => String.t() | atom(),
        "CompanyName" => String.t() | atom(),
        "CountryCode" => String.t() | atom(),
        "DistrictOrCounty" => String.t() | atom(),
        "FullName" => String.t() | atom(),
        "PhoneNumber" => String.t() | atom(),
        "PostalCode" => String.t() | atom(),
        "StateOrRegion" => String.t() | atom(),
        "WebsiteUrl" => String.t() | atom()
      }

  """
  @type contact_information() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_alternate_contact_request() :: %{
        optional("AccountId") => String.t() | atom(),
        required("AlternateContactType") => String.t() | atom()
      }

  """
  @type delete_alternate_contact_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_mpa_configuration_request() :: %{
        optional("ClientToken") => [String.t() | atom()],
        optional("RequesterComment") => String.t() | atom()
      }

  """
  @type delete_mpa_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_mpa_configuration_response() :: %{
        "MpaSessionArn" => String.t() | atom()
      }

  """
  @type delete_mpa_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disable_region_request() :: %{
        optional("AccountId") => String.t() | atom(),
        required("RegionName") => String.t() | atom()
      }

  """
  @type disable_region_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      enable_region_request() :: %{
        optional("AccountId") => String.t() | atom(),
        required("RegionName") => String.t() | atom()
      }

  """
  @type enable_region_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_account_information_request() :: %{
        optional("AccountId") => String.t() | atom()
      }

  """
  @type get_account_information_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_account_information_response() :: %{
        "AccountCreatedDate" => non_neg_integer(),
        "AccountId" => String.t() | atom(),
        "AccountName" => String.t() | atom(),
        "AccountState" => String.t() | atom()
      }

  """
  @type get_account_information_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_alternate_contact_request() :: %{
        optional("AccountId") => String.t() | atom(),
        required("AlternateContactType") => String.t() | atom()
      }

  """
  @type get_alternate_contact_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_alternate_contact_response() :: %{
        "AlternateContact" => alternate_contact()
      }

  """
  @type get_alternate_contact_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_contact_information_request() :: %{
        optional("AccountId") => String.t() | atom()
      }

  """
  @type get_contact_information_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_contact_information_response() :: %{
        "ContactInformation" => contact_information(),
        "VerificationStatus" => String.t() | atom()
      }

  """
  @type get_contact_information_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_gov_cloud_account_information_request() :: %{
        optional("StandardAccountId") => String.t() | atom()
      }

  """
  @type get_gov_cloud_account_information_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_gov_cloud_account_information_response() :: %{
        "AccountState" => String.t() | atom(),
        "GovCloudAccountId" => String.t() | atom()
      }

  """
  @type get_gov_cloud_account_information_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_mpa_configuration_request() :: %{}

  """
  @type get_mpa_configuration_request() :: %{}

  @typedoc """

  ## Example:

      get_mpa_configuration_response() :: %{
        "ConfigurationRequest" => configuration_request_details(),
        "MpaApprovalTeamArn" => String.t() | atom(),
        "ProtectedActionsVersion" => String.t() | atom()
      }

  """
  @type get_mpa_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_primary_email_request() :: %{
        optional("AccountId") => String.t() | atom()
      }

  """
  @type get_primary_email_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_primary_email_response() :: %{
        "PrimaryEmail" => String.t() | atom()
      }

  """
  @type get_primary_email_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_primary_email_update_status_request() :: %{
        optional("AccountId") => String.t() | atom()
      }

  """
  @type get_primary_email_update_status_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_primary_email_update_status_response() :: %{
        "MpaStatus" => primary_email_mpa_status(),
        "Status" => String.t() | atom(),
        "UpdatedAt" => [non_neg_integer()]
      }

  """
  @type get_primary_email_update_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_region_opt_status_request() :: %{
        optional("AccountId") => String.t() | atom(),
        required("RegionName") => String.t() | atom()
      }

  """
  @type get_region_opt_status_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_region_opt_status_response() :: %{
        "RegionName" => String.t() | atom(),
        "RegionOptStatus" => String.t() | atom()
      }

  """
  @type get_region_opt_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_exception() :: %{
        "errorType" => [String.t() | atom()],
        "message" => [String.t() | atom()]
      }

  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_regions_request() :: %{
        optional("AccountId") => String.t() | atom(),
        optional("MaxResults") => [integer()],
        optional("NextToken") => [String.t() | atom()],
        optional("RegionOptStatusContains") => list(String.t() | atom())
      }

  """
  @type list_regions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_regions_response() :: %{
        "NextToken" => [String.t() | atom()],
        "Regions" => list(region())
      }

  """
  @type list_regions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      primary_email_mpa_status() :: %{
        "SessionArn" => String.t() | atom(),
        "Status" => String.t() | atom()
      }

  """
  @type primary_email_mpa_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_account_name_request() :: %{
        optional("AccountId") => String.t() | atom(),
        required("AccountName") => String.t() | atom()
      }

  """
  @type put_account_name_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_alternate_contact_request() :: %{
        optional("AccountId") => String.t() | atom(),
        required("AlternateContactType") => String.t() | atom(),
        required("EmailAddress") => String.t() | atom(),
        required("Name") => String.t() | atom(),
        required("PhoneNumber") => String.t() | atom(),
        required("Title") => String.t() | atom()
      }

  """
  @type put_alternate_contact_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_contact_information_request() :: %{
        optional("AccountId") => String.t() | atom(),
        required("ContactInformation") => contact_information()
      }

  """
  @type put_contact_information_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_mpa_configuration_request() :: %{
        optional("ClientToken") => [String.t() | atom()],
        optional("RequesterComment") => String.t() | atom(),
        required("MpaApprovalTeamArn") => String.t() | atom(),
        required("ProtectedActionsVersion") => String.t() | atom()
      }

  """
  @type put_mpa_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_mpa_configuration_response() :: %{
        "CurrentTeamSessionArn" => String.t() | atom(),
        "NewTeamSessionArn" => String.t() | atom()
      }

  """
  @type put_mpa_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      region() :: %{
        "RegionName" => String.t() | atom(),
        "RegionOptStatus" => String.t() | atom()
      }

  """
  @type region() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "errorType" => [String.t() | atom()],
        "message" => [String.t() | atom()]
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_unavailable_exception() :: %{
        "errorType" => [String.t() | atom()],
        "message" => [String.t() | atom()]
      }

  """
  @type resource_unavailable_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      send_phone_number_verification_request() :: %{
        optional("AccountId") => String.t() | atom()
      }

  """
  @type send_phone_number_verification_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      send_phone_number_verification_response() :: %{
        "Status" => String.t() | atom()
      }

  """
  @type send_phone_number_verification_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_primary_email_update_request() :: %{
        optional("AccountId") => String.t() | atom(),
        required("PrimaryEmail") => String.t() | atom()
      }

  """
  @type start_primary_email_update_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_primary_email_update_response() :: %{
        "Status" => String.t() | atom()
      }

  """
  @type start_primary_email_update_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      too_many_requests_exception() :: %{
        "errorType" => [String.t() | atom()],
        "message" => [String.t() | atom()]
      }

  """
  @type too_many_requests_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "fieldList" => list(validation_exception_field()),
        "message" => String.t() | atom(),
        "reason" => String.t() | atom()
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

  @typedoc """

  ## Example:

      verify_phone_number_request() :: %{
        optional("AccountId") => String.t() | atom(),
        required("Otp") => String.t() | atom()
      }

  """
  @type verify_phone_number_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      verify_phone_number_response() :: %{
        "Status" => String.t() | atom()
      }

  """
  @type verify_phone_number_response() :: %{(String.t() | atom()) => any()}

  @type accept_primary_email_update_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_alternate_contact_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_mpa_configuration_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disable_region_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type enable_region_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_account_information_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_alternate_contact_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_contact_information_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_gov_cloud_account_information_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | resource_unavailable_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_mpa_configuration_errors() ::
          too_many_requests_exception() | internal_server_exception() | access_denied_exception()

  @type get_primary_email_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_primary_email_update_status_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_region_opt_status_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_regions_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type put_account_name_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type put_alternate_contact_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type put_contact_information_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type put_mpa_configuration_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type send_phone_number_verification_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_primary_email_update_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type verify_phone_number_errors() ::
          validation_exception()
          | too_many_requests_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2021-02-01",
      content_type: "application/json",
      credential_scope: "us-east-1",
      endpoint_prefix: "account",
      global?: true,
      hostname: "account.us-east-1.amazonaws.com",
      protocol: "rest-json",
      service_id: "Account",
      signature_version: "v4",
      signing_name: "account",
      target_prefix: nil
    }
  end

  @doc """
  Accepts the request that originated from `StartPrimaryEmailUpdate` to update the
  primary email address (also known as the root user email address) for the
  specified account.
  """
  @spec accept_primary_email_update(map(), accept_primary_email_update_request(), list()) ::
          {:ok, accept_primary_email_update_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, accept_primary_email_update_errors()}
  def accept_primary_email_update(%Client{} = client, input, options \\ []) do
    url_path = "/acceptPrimaryEmailUpdate"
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
  Deletes the specified alternate contact from an Amazon Web Services account.

  For complete details about how to use the alternate contact operations, see
  [Update the alternate contacts for your Amazon Web Services account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-alternate.html).

  Before you can update the alternate contact information for an Amazon Web
  Services account that is managed by Organizations, you must first enable
  integration between Amazon Web Services Account Management and Organizations.
  For more information, see [Enable trusted access for Amazon Web Services Account Management](https://docs.aws.amazon.com/accounts/latest/reference/using-orgs-trusted-access.html).
  """
  @spec delete_alternate_contact(map(), delete_alternate_contact_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_alternate_contact_errors()}
  def delete_alternate_contact(%Client{} = client, input, options \\ []) do
    url_path = "/deleteAlternateContact"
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
  Removes multi-party approval from the calling management account.

  This operation starts an approval session for the currently associated team and
  returns an HTTP 202 response. Multi-party approval stays in effect for your
  account until the team approves the session.
  """
  @spec delete_mpa_configuration(map(), delete_mpa_configuration_request(), list()) ::
          {:ok, delete_mpa_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_mpa_configuration_errors()}
  def delete_mpa_configuration(%Client{} = client, input, options \\ []) do
    url_path = "/deleteMpaConfiguration"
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
  Disables (opts-out) a particular Region for an account.

  The act of disabling a Region will remove all IAM access to any resources that
  reside in that Region.
  """
  @spec disable_region(map(), disable_region_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disable_region_errors()}
  def disable_region(%Client{} = client, input, options \\ []) do
    url_path = "/disableRegion"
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
  Enables (opts-in) a particular Region for an account.
  """
  @spec enable_region(map(), enable_region_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, enable_region_errors()}
  def enable_region(%Client{} = client, input, options \\ []) do
    url_path = "/enableRegion"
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
  Retrieves information about the specified account including its account name,
  account ID, account creation date and time, and account state.

  To use this API, an IAM user or role must have the
  `account:GetAccountInformation` IAM permission.
  """
  @spec get_account_information(map(), get_account_information_request(), list()) ::
          {:ok, get_account_information_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_account_information_errors()}
  def get_account_information(%Client{} = client, input, options \\ []) do
    url_path = "/getAccountInformation"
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
  Retrieves the specified alternate contact attached to an Amazon Web Services
  account.

  For complete details about how to use the alternate contact operations, see
  [Update the alternate contacts for your Amazon Web Services account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-alternate.html).

  Before you can update the alternate contact information for an Amazon Web
  Services account that is managed by Organizations, you must first enable
  integration between Amazon Web Services Account Management and Organizations.
  For more information, see [Enable trusted access for Amazon Web Services Account Management](https://docs.aws.amazon.com/accounts/latest/reference/using-orgs-trusted-access.html).
  """
  @spec get_alternate_contact(map(), get_alternate_contact_request(), list()) ::
          {:ok, get_alternate_contact_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_alternate_contact_errors()}
  def get_alternate_contact(%Client{} = client, input, options \\ []) do
    url_path = "/getAlternateContact"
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
  Retrieves the primary contact information of an Amazon Web Services account.

  For complete details about how to use the primary contact operations, see
  [Update the primary contact for your Amazon Web Services account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html).
  """
  @spec get_contact_information(map(), get_contact_information_request(), list()) ::
          {:ok, get_contact_information_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_contact_information_errors()}
  def get_contact_information(%Client{} = client, input, options \\ []) do
    url_path = "/getContactInformation"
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
  Retrieves information about the GovCloud account linked to the specified
  standard account (if it exists) including the GovCloud account ID and state.

  To use this API, an IAM user or role must have the
  `account:GetGovCloudAccountInformation` IAM permission.
  """
  @spec get_gov_cloud_account_information(
          map(),
          get_gov_cloud_account_information_request(),
          list()
        ) ::
          {:ok, get_gov_cloud_account_information_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_gov_cloud_account_information_errors()}
  def get_gov_cloud_account_information(%Client{} = client, input, options \\ []) do
    url_path = "/getGovCloudAccountInformation"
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
  Returns the multi-party approval configuration of the calling account, which
  must be the management account of an organization.

  A call from any other account returns an `AccessDeniedException`.
  """
  @spec get_mpa_configuration(map(), get_mpa_configuration_request(), list()) ::
          {:ok, get_mpa_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_mpa_configuration_errors()}
  def get_mpa_configuration(%Client{} = client, input, options \\ []) do
    url_path = "/getMpaConfiguration"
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
  Retrieves the primary email address for the specified account.
  """
  @spec get_primary_email(map(), get_primary_email_request(), list()) ::
          {:ok, get_primary_email_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_primary_email_errors()}
  def get_primary_email(%Client{} = client, input, options \\ []) do
    url_path = "/getPrimaryEmail"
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
  Retrieves the status of the most recent primary email update for the specified
  account.

  For more information about updating the primary email address, see [Update the primary email address for your AWS
  account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-root-user-email.html).
  """
  @spec get_primary_email_update_status(map(), get_primary_email_update_status_request(), list()) ::
          {:ok, get_primary_email_update_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_primary_email_update_status_errors()}
  def get_primary_email_update_status(%Client{} = client, input, options \\ []) do
    url_path = "/getPrimaryEmailUpdateStatus"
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
  Retrieves the opt-in status of a particular Region.
  """
  @spec get_region_opt_status(map(), get_region_opt_status_request(), list()) ::
          {:ok, get_region_opt_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_region_opt_status_errors()}
  def get_region_opt_status(%Client{} = client, input, options \\ []) do
    url_path = "/getRegionOptStatus"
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
  Lists all the Regions for a given account and their respective opt-in statuses.

  Optionally, this list can be filtered by the `region-opt-status-contains`
  parameter.
  """
  @spec list_regions(map(), list_regions_request(), list()) ::
          {:ok, list_regions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_regions_errors()}
  def list_regions(%Client{} = client, input, options \\ []) do
    url_path = "/listRegions"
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
  Updates the account name of the specified account.

  To use this API, IAM principals must have the `account:PutAccountName` IAM
  permission.
  """
  @spec put_account_name(map(), put_account_name_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_account_name_errors()}
  def put_account_name(%Client{} = client, input, options \\ []) do
    url_path = "/putAccountName"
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
  Modifies the specified alternate contact attached to an Amazon Web Services
  account.

  For complete details about how to use the alternate contact operations, see
  [Update the alternate contacts for your Amazon Web Services account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-alternate.html).

  Before you can update the alternate contact information for an Amazon Web
  Services account that is managed by Organizations, you must first enable
  integration between Amazon Web Services Account Management and Organizations.
  For more information, see [Enable trusted access for Amazon Web Services Account Management](https://docs.aws.amazon.com/accounts/latest/reference/using-orgs-trusted-access.html).
  """
  @spec put_alternate_contact(map(), put_alternate_contact_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_alternate_contact_errors()}
  def put_alternate_contact(%Client{} = client, input, options \\ []) do
    url_path = "/putAlternateContact"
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
  Updates the primary contact information of an Amazon Web Services account.

  Changing the phone number doesn't send a verification code. To verify the new
  phone number, call `SendPhoneNumberVerification`.

  For complete details about how to use the primary contact operations, see
  [Update the primary contact for your Amazon Web Services account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html).
  """
  @spec put_contact_information(map(), put_contact_information_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_contact_information_errors()}
  def put_contact_information(%Client{} = client, input, options \\ []) do
    url_path = "/putContactInformation"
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
  Enables multi-party approval for the calling management account, or changes its
  approval team.

  The operation starts the required approval sessions and returns an HTTP 202
  response. The change takes effect only after every session is approved.

  To enable multi-party approval, the new team must approve. To change the team,
  both the new team and the currently associated team must approve.

  Each approval session lasts 24 hours. If a session is rejected or expires, the
  configuration doesn't change. The account can have only one pending
  configuration request at a time.

  When multi-party approval isn't yet enabled, the request must come from the root
  user of the management account.
  """
  @spec put_mpa_configuration(map(), put_mpa_configuration_request(), list()) ::
          {:ok, put_mpa_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_mpa_configuration_errors()}
  def put_mpa_configuration(%Client{} = client, input, options \\ []) do
    url_path = "/putMpaConfiguration"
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
  Sends a one-time passcode (OTP) by SMS to the primary contact phone number that
  is currently associated with the specified Amazon Web Services account, to begin
  verifying that phone number.

  You do not supply a phone number in the request; the operation uses the number
  currently on file for the account. To use this operation, you must have the
  `account:SendPhoneNumberVerification` IAM permission. After the code is
  delivered, call `VerifyPhoneNumber` with that code to complete verification.

  For complete details about how to use the primary contact operations, see
  [Update the primary contact for your Amazon Web Services account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html).
  """
  @spec send_phone_number_verification(map(), send_phone_number_verification_request(), list()) ::
          {:ok, send_phone_number_verification_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, send_phone_number_verification_errors()}
  def send_phone_number_verification(%Client{} = client, input, options \\ []) do
    url_path = "/sendPhoneNumberVerification"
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
  Starts the process to update the primary email address for the specified
  account.
  """
  @spec start_primary_email_update(map(), start_primary_email_update_request(), list()) ::
          {:ok, start_primary_email_update_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_primary_email_update_errors()}
  def start_primary_email_update(%Client{} = client, input, options \\ []) do
    url_path = "/startPrimaryEmailUpdate"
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
  Completes verification of the primary contact phone number for the specified
  Amazon Web Services account by submitting the one-time passcode (OTP) that was
  delivered by `SendPhoneNumberVerification`.

  You do not supply a phone number in the request; the operation verifies the
  number that the code was sent to. To use this operation, you must have the
  `account:VerifyPhoneNumber` IAM permission.

  If the primary contact phone number changes after you call
  `SendPhoneNumberVerification`, this operation returns a `ConflictException`.
  Call `SendPhoneNumberVerification` again to send a code to the current phone
  number. If the code is incorrect or has expired, request a new code and try
  again.

  For complete details about how to use the primary contact operations, see
  [Update the primary contact for your Amazon Web Services account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html).
  """
  @spec verify_phone_number(map(), verify_phone_number_request(), list()) ::
          {:ok, verify_phone_number_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, verify_phone_number_errors()}
  def verify_phone_number(%Client{} = client, input, options \\ []) do
    url_path = "/verifyPhoneNumber"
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
