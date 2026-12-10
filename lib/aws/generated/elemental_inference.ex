# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.ElementalInference do
  @moduledoc """
  This is the AWS Elemental Inference REST API Reference.

  It provides information on the URL, request contents, and response contents of
  each AWS Elemental Inference REST operation.

  We assume that you have the IAM permissions that you need to use AWS Elemental
  Inference via the REST API. We also assume that you are familiar with the
  features and operations of AWS Elemental Inference as described in *AWS
  Elemental Inference User Guide*.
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

      aspect_ratio() :: %{
        "height" => [integer()],
        "width" => [integer()]
      }

  """
  @type aspect_ratio() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_feed_request() :: %{
        optional("dryRun") => [boolean()],
        required("associatedResourceName") => String.t() | atom(),
        required("outputs") => list(create_output())
      }

  """
  @type associate_feed_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_feed_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom()
      }

  """
  @type associate_feed_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      bedrock_function_target() :: %{
        "api" => list(any()),
        "model" => [String.t() | atom()]
      }

  """
  @type bedrock_function_target() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      choose_one_question() :: %{
        "name" => String.t() | atom(),
        "options" => list(question_option()),
        "question" => String.t() | atom()
      }

  """
  @type choose_one_question() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      clip_trigger() :: %{}

  """
  @type clip_trigger() :: %{}

  @typedoc """

  ## Example:

      clipping_config() :: %{
        "callbackMetadata" => String.t() | atom(),
        "dataSourceConfiguration" => data_source_configuration()
      }

  """
  @type clipping_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      clipping_settings() :: %{
        "outputName" => String.t() | atom()
      }

  """
  @type clipping_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      competitor() :: %{
        "isHome" => [boolean()],
        "name" => [String.t() | atom()]
      }

  """
  @type competitor() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      contextual_metadata_config() :: %{
        "customQuestions" => custom_questions_config(),
        "extendedAnalysis" => list(any()),
        "summaryGeneration" => list(any())
      }

  """
  @type contextual_metadata_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      contextual_metadata_settings() :: %{
        "outputName" => String.t() | atom()
      }

  """
  @type contextual_metadata_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_dictionary_request() :: %{
        optional("entries") => String.t() | atom(),
        optional("tags") => map(),
        required("language") => list(any()),
        required("name") => String.t() | atom()
      }

  """
  @type create_dictionary_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_dictionary_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "language" => list(any()),
        "name" => String.t() | atom(),
        "references" => list(String.t() | atom()),
        "status" => list(any()),
        "tags" => map()
      }

  """
  @type create_dictionary_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_feed_request() :: %{
        optional("accessRoleArn") => String.t() | atom(),
        optional("tags") => map(),
        required("name") => String.t() | atom(),
        required("outputs") => list(create_output())
      }

  """
  @type create_feed_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_feed_response() :: %{
        "accessRoleArn" => String.t() | atom(),
        "arn" => String.t() | atom(),
        "association" => feed_association(),
        "dataEndpoints" => list([String.t() | atom()]()),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "outputs" => list(get_output()),
        "status" => list(any()),
        "tags" => map()
      }

  """
  @type create_feed_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_function_request() :: %{
        optional("description") => String.t() | atom(),
        optional("eventBridgeDelivery") => list(any()),
        optional("responseExpression") => String.t() | atom(),
        optional("tags") => map(),
        required("name") => String.t() | atom(),
        required("requestExpression") => String.t() | atom(),
        required("target") => list()
      }

  """
  @type create_function_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_function_response() :: %{
        "arn" => String.t() | atom(),
        "contextTypes" => list(list(any())()),
        "description" => String.t() | atom(),
        "eventBridgeDelivery" => list(any()),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "references" => list(String.t() | atom()),
        "requestExpression" => String.t() | atom(),
        "responseExpression" => String.t() | atom(),
        "status" => list(any()),
        "tags" => map(),
        "target" => list()
      }

  """
  @type create_function_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_output() :: %{
        "description" => String.t() | atom(),
        "name" => String.t() | atom(),
        "outputConfig" => list(),
        "status" => list(any())
      }

  """
  @type create_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_question_set_request() :: %{
        optional("chooseOne") => list(choose_one_question()),
        optional("tags") => map(),
        optional("yesNo") => list(yes_no_question()),
        optional("yesNoPerOption") => list(yes_no_per_option_question()),
        required("name") => String.t() | atom()
      }

  """
  @type create_question_set_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_question_set_response() :: %{
        "arn" => String.t() | atom(),
        "chooseOne" => list(choose_one_question()),
        "description" => String.t() | atom(),
        "id" => String.t() | atom(),
        "latestVersion" => String.t() | atom(),
        "name" => String.t() | atom(),
        "references" => list(String.t() | atom()),
        "sha256" => String.t() | atom(),
        "tags" => map(),
        "version" => String.t() | atom(),
        "yesNo" => list(yes_no_question()),
        "yesNoPerOption" => list(yes_no_per_option_question())
      }

  """
  @type create_question_set_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_question_set_version_request() :: %{
        optional("description") => String.t() | atom(),
        optional("sha256") => String.t() | atom()
      }

  """
  @type create_question_set_version_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_question_set_version_response() :: %{
        "arn" => String.t() | atom(),
        "chooseOne" => list(choose_one_question()),
        "description" => String.t() | atom(),
        "id" => String.t() | atom(),
        "latestVersion" => String.t() | atom(),
        "name" => String.t() | atom(),
        "references" => list(String.t() | atom()),
        "sha256" => String.t() | atom(),
        "tags" => map(),
        "version" => String.t() | atom(),
        "yesNo" => list(yes_no_question()),
        "yesNoPerOption" => list(yes_no_per_option_question())
      }

  """
  @type create_question_set_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_schedule_action_request() :: %{
        required("actionName") => String.t() | atom(),
        required("operations") => list(list()),
        required("startConfiguration") => list()
      }

  """
  @type create_schedule_action_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_schedule_action_response() :: %{
        "actionName" => String.t() | atom(),
        "error" => schedule_action_error(),
        "operations" => list(list()),
        "startConfiguration" => list(),
        "status" => list(any())
      }

  """
  @type create_schedule_action_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cropping_config() :: %{
        "templateGroups" => list(template_group())
      }

  """
  @type cropping_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_questions_config() :: %{
        "scene" => question_set_reference(),
        "shot" => question_set_reference()
      }

  """
  @type custom_questions_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_source_configuration() :: %{
        "fixtureId" => String.t() | atom()
      }

  """
  @type data_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_dictionary_request() :: %{}

  """
  @type delete_dictionary_request() :: %{}

  @typedoc """

  ## Example:

      delete_dictionary_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_dictionary_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_feed_policy_request() :: %{}

  """
  @type delete_feed_policy_request() :: %{}

  @typedoc """

  ## Example:

      delete_feed_request() :: %{}

  """
  @type delete_feed_request() :: %{}

  @typedoc """

  ## Example:

      delete_feed_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_feed_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_function_request() :: %{}

  """
  @type delete_function_request() :: %{}

  @typedoc """

  ## Example:

      delete_function_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_function_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_question_set_request() :: %{}

  """
  @type delete_question_set_request() :: %{}

  @typedoc """

  ## Example:

      delete_question_set_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom()
      }

  """
  @type delete_question_set_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_question_set_version_request() :: %{}

  """
  @type delete_question_set_version_request() :: %{}

  @typedoc """

  ## Example:

      delete_question_set_version_response() :: %{}

  """
  @type delete_question_set_version_response() :: %{}

  @typedoc """

  ## Example:

      delete_schedule_action_request() :: %{
        required("actionName") => String.t() | atom()
      }

  """
  @type delete_schedule_action_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_schedule_action_response() :: %{
        "actionName" => String.t() | atom()
      }

  """
  @type delete_schedule_action_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      dictionary_summary() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "language" => list(any()),
        "name" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type dictionary_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disassociate_feed_request() :: %{
        optional("dryRun") => [boolean()],
        required("associatedResourceName") => String.t() | atom()
      }

  """
  @type disassociate_feed_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disassociate_feed_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom()
      }

  """
  @type disassociate_feed_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      export_dictionary_entries_request() :: %{}

  """
  @type export_dictionary_entries_request() :: %{}

  @typedoc """

  ## Example:

      export_dictionary_entries_response() :: %{
        "entries" => String.t() | atom()
      }

  """
  @type export_dictionary_entries_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      feed_association() :: %{
        "associatedResourceName" => String.t() | atom()
      }

  """
  @type feed_association() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      feed_summary() :: %{
        "arn" => String.t() | atom(),
        "association" => feed_association(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type feed_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      fixed_interval_trigger() :: %{
        "intervalSeconds" => [integer()]
      }

  """
  @type fixed_interval_trigger() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      fixed_mode_schedule_action_start_settings() :: %{
        "scheduledAt" => [non_neg_integer()]
      }

  """
  @type fixed_mode_schedule_action_start_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      fixture_summary() :: %{
        "competitors" => list(competitor()),
        "fixtureGroup" => [String.t() | atom()],
        "fixtureId" => String.t() | atom(),
        "name" => [String.t() | atom()],
        "scheduledStart" => [non_neg_integer()],
        "status" => [String.t() | atom()]
      }

  """
  @type fixture_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      frame_sampling_strategy() :: %{
        "count" => [integer()],
        "mode" => list(any())
      }

  """
  @type frame_sampling_strategy() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      frame_settings() :: %{
        "frameSampling" => frame_sampling_strategy(),
        "frameSize" => frame_size()
      }

  """
  @type frame_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      frame_size() :: %{
        "heightPixels" => [integer()],
        "widthPixels" => [integer()]
      }

  """
  @type frame_size() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      function_config() :: %{
        "clippingSettings" => clipping_settings(),
        "contextualMetadataSettings" => contextual_metadata_settings(),
        "frameSettings" => frame_settings(),
        "functionArn" => String.t() | atom(),
        "subtitlingSettings" => subtitling_settings(),
        "trigger" => list()
      }

  """
  @type function_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      function_summary() :: %{
        "arn" => String.t() | atom(),
        "contextTypes" => list(list(any())()),
        "description" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "target" => list()
      }

  """
  @type function_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      gateway_timed_out_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type gateway_timed_out_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_dictionary_request() :: %{}

  """
  @type get_dictionary_request() :: %{}

  @typedoc """

  ## Example:

      get_dictionary_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "language" => list(any()),
        "name" => String.t() | atom(),
        "references" => list(String.t() | atom()),
        "status" => list(any()),
        "tags" => map()
      }

  """
  @type get_dictionary_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_feed_policy_request() :: %{}

  """
  @type get_feed_policy_request() :: %{}

  @typedoc """

  ## Example:

      get_feed_policy_response() :: %{
        "policy" => String.t() | atom()
      }

  """
  @type get_feed_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_feed_request() :: %{}

  """
  @type get_feed_request() :: %{}

  @typedoc """

  ## Example:

      get_feed_response() :: %{
        "accessRoleArn" => String.t() | atom(),
        "arn" => String.t() | atom(),
        "association" => feed_association(),
        "dataEndpoints" => list([String.t() | atom()]()),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "outputs" => list(get_output()),
        "status" => list(any()),
        "tags" => map()
      }

  """
  @type get_feed_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_fixture_request() :: %{}

  """
  @type get_fixture_request() :: %{}

  @typedoc """

  ## Example:

      get_fixture_response() :: %{
        "competitors" => list(competitor()),
        "fixtureGroup" => [String.t() | atom()],
        "fixtureId" => String.t() | atom(),
        "name" => [String.t() | atom()],
        "scheduledStart" => [non_neg_integer()],
        "status" => [String.t() | atom()]
      }

  """
  @type get_fixture_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_function_request() :: %{}

  """
  @type get_function_request() :: %{}

  @typedoc """

  ## Example:

      get_function_response() :: %{
        "arn" => String.t() | atom(),
        "contextTypes" => list(list(any())()),
        "description" => String.t() | atom(),
        "eventBridgeDelivery" => list(any()),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "references" => list(String.t() | atom()),
        "requestExpression" => String.t() | atom(),
        "responseExpression" => String.t() | atom(),
        "status" => list(any()),
        "tags" => map(),
        "target" => list()
      }

  """
  @type get_function_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_output() :: %{
        "description" => String.t() | atom(),
        "fromAssociation" => [boolean()],
        "name" => String.t() | atom(),
        "outputConfig" => list(),
        "status" => list(any())
      }

  """
  @type get_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_question_set_request() :: %{
        optional("questionSetVersion") => String.t() | atom()
      }

  """
  @type get_question_set_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_question_set_response() :: %{
        "arn" => String.t() | atom(),
        "chooseOne" => list(choose_one_question()),
        "description" => String.t() | atom(),
        "id" => String.t() | atom(),
        "latestVersion" => String.t() | atom(),
        "name" => String.t() | atom(),
        "references" => list(String.t() | atom()),
        "sha256" => String.t() | atom(),
        "tags" => map(),
        "version" => String.t() | atom(),
        "yesNo" => list(yes_no_question()),
        "yesNoPerOption" => list(yes_no_per_option_question())
      }

  """
  @type get_question_set_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_error_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type internal_server_error_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_dictionaries_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_dictionaries_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_dictionaries_response() :: %{
        "dictionaries" => list(dictionary_summary()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_dictionaries_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_feeds_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_feeds_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_feeds_response() :: %{
        "feeds" => list(feed_summary()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_feeds_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_functions_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_functions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_functions_response() :: %{
        "functions" => list(function_summary()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_functions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_question_set_versions_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_question_set_versions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_question_set_versions_response() :: %{
        "nextToken" => [String.t() | atom()],
        "versions" => list(question_set_version_summary())
      }

  """
  @type list_question_set_versions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_question_sets_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_question_sets_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_question_sets_response() :: %{
        "nextToken" => [String.t() | atom()],
        "questionSets" => list(question_set_summary())
      }

  """
  @type list_question_sets_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_schedule_actions_request() :: %{
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()]
      }

  """
  @type list_schedule_actions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_schedule_actions_response() :: %{
        "nextToken" => [String.t() | atom()],
        "scheduleActions" => list(schedule_action())
      }

  """
  @type list_schedule_actions_response() :: %{(String.t() | atom()) => any()}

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

      passthrough_function_target() :: %{}

  """
  @type passthrough_function_target() :: %{}

  @typedoc """

  ## Example:

      put_feed_policy_request() :: %{
        required("policy") => String.t() | atom()
      }

  """
  @type put_feed_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_feed_policy_response() :: %{}

  """
  @type put_feed_policy_response() :: %{}

  @typedoc """

  ## Example:

      question_option() :: %{
        "name" => String.t() | atom(),
        "text" => String.t() | atom()
      }

  """
  @type question_option() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      question_set_reference() :: %{
        "questionSetId" => String.t() | atom(),
        "version" => String.t() | atom()
      }

  """
  @type question_set_reference() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      question_set_summary() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "latestVersion" => String.t() | atom(),
        "name" => String.t() | atom()
      }

  """
  @type question_set_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      question_set_version_summary() :: %{
        "description" => String.t() | atom(),
        "lastModifiedAt" => [non_neg_integer()],
        "sha256" => String.t() | atom(),
        "version" => String.t() | atom()
      }

  """
  @type question_set_version_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      remove_clipping_data_source_configuration() :: %{
        "outputName" => String.t() | atom()
      }

  """
  @type remove_clipping_data_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      scene_trigger() :: %{}

  """
  @type scene_trigger() :: %{}

  @typedoc """

  ## Example:

      schedule_action() :: %{
        "actionName" => String.t() | atom(),
        "error" => schedule_action_error(),
        "operations" => list(list()),
        "startConfiguration" => list(),
        "status" => list(any())
      }

  """
  @type schedule_action() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      schedule_action_error() :: %{
        "errorCode" => list(any()),
        "errorMessage" => [String.t() | atom()]
      }

  """
  @type schedule_action_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      search_filter() :: %{
        "name" => list(any()),
        "values" => list(String.t() | atom())
      }

  """
  @type search_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      search_fixtures_request() :: %{
        optional("endDate") => String.t() | atom(),
        optional("filters") => list(search_filter()),
        optional("maxResults") => [integer()],
        optional("nextToken") => [String.t() | atom()],
        required("sport") => list(any()),
        required("startDate") => String.t() | atom()
      }

  """
  @type search_fixtures_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      search_fixtures_response() :: %{
        "fixtures" => list(fixture_summary()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type search_fixtures_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_unavailable_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type service_unavailable_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      shot_trigger() :: %{}

  """
  @type shot_trigger() :: %{}

  @typedoc """

  ## Example:

      subtitling_config() :: %{
        "aspectRatio" => aspect_ratio(),
        "dictionary" => String.t() | atom(),
        "language" => list(any()),
        "profanityFilter" => list(any())
      }

  """
  @type subtitling_config() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      subtitling_settings() :: %{
        "outputName" => String.t() | atom()
      }

  """
  @type subtitling_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_request() :: %{
        required("tags") => map()
      }

  """
  @type tag_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      template_group() :: %{
        "name" => String.t() | atom(),
        "templateUris" => list(String.t() | atom())
      }

  """
  @type template_group() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      too_many_request_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type too_many_request_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_request() :: %{
        required("tagKeys") => list(String.t() | atom())
      }

  """
  @type untag_resource_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_clipping_data_source_configuration() :: %{
        "dataSourceConfiguration" => data_source_configuration(),
        "outputName" => String.t() | atom()
      }

  """
  @type update_clipping_data_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_dictionary_request() :: %{
        optional("entries") => String.t() | atom(),
        optional("language") => list(any()),
        optional("name") => String.t() | atom()
      }

  """
  @type update_dictionary_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_dictionary_response() :: %{
        "arn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "language" => list(any()),
        "name" => String.t() | atom(),
        "references" => list(String.t() | atom()),
        "status" => list(any()),
        "tags" => map()
      }

  """
  @type update_dictionary_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_feed_request() :: %{
        optional("accessRoleArn") => String.t() | atom(),
        required("name") => String.t() | atom(),
        required("outputs") => list(update_output())
      }

  """
  @type update_feed_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_feed_response() :: %{
        "accessRoleArn" => String.t() | atom(),
        "arn" => String.t() | atom(),
        "association" => feed_association(),
        "dataEndpoints" => list([String.t() | atom()]()),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "outputs" => list(get_output()),
        "status" => list(any()),
        "tags" => map()
      }

  """
  @type update_feed_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_function_request() :: %{
        optional("description") => String.t() | atom(),
        optional("eventBridgeDelivery") => list(any()),
        optional("name") => String.t() | atom(),
        optional("requestExpression") => String.t() | atom(),
        optional("responseExpression") => String.t() | atom(),
        optional("target") => list()
      }

  """
  @type update_function_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_function_response() :: %{
        "arn" => String.t() | atom(),
        "contextTypes" => list(list(any())()),
        "description" => String.t() | atom(),
        "eventBridgeDelivery" => list(any()),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "references" => list(String.t() | atom()),
        "requestExpression" => String.t() | atom(),
        "responseExpression" => String.t() | atom(),
        "status" => list(any()),
        "tags" => map(),
        "target" => list()
      }

  """
  @type update_function_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_output() :: %{
        "description" => String.t() | atom(),
        "fromAssociation" => [boolean()],
        "name" => String.t() | atom(),
        "outputConfig" => list(),
        "status" => list(any())
      }

  """
  @type update_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_output_status() :: %{
        "outputName" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type update_output_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_question_set_request() :: %{
        optional("chooseOne") => list(choose_one_question()),
        optional("name") => String.t() | atom(),
        optional("yesNo") => list(yes_no_question()),
        optional("yesNoPerOption") => list(yes_no_per_option_question())
      }

  """
  @type update_question_set_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_question_set_response() :: %{
        "arn" => String.t() | atom(),
        "chooseOne" => list(choose_one_question()),
        "description" => String.t() | atom(),
        "id" => String.t() | atom(),
        "latestVersion" => String.t() | atom(),
        "name" => String.t() | atom(),
        "references" => list(String.t() | atom()),
        "sha256" => String.t() | atom(),
        "tags" => map(),
        "version" => String.t() | atom(),
        "yesNo" => list(yes_no_question()),
        "yesNoPerOption" => list(yes_no_per_option_question())
      }

  """
  @type update_question_set_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "message" => [String.t() | atom()]
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      yes_no_per_option_question() :: %{
        "name" => String.t() | atom(),
        "options" => list(question_option()),
        "question" => String.t() | atom()
      }

  """
  @type yes_no_per_option_question() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      yes_no_question() :: %{
        "name" => String.t() | atom(),
        "question" => String.t() | atom()
      }

  """
  @type yes_no_question() :: %{(String.t() | atom()) => any()}

  @type associate_feed_errors() ::
          validation_exception()
          | too_many_request_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_dictionary_errors() ::
          validation_exception()
          | too_many_request_exception()
          | service_quota_exceeded_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_feed_errors() ::
          validation_exception()
          | too_many_request_exception()
          | service_quota_exceeded_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_function_errors() ::
          validation_exception()
          | too_many_request_exception()
          | service_quota_exceeded_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_question_set_errors() ::
          validation_exception()
          | too_many_request_exception()
          | service_quota_exceeded_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_question_set_version_errors() ::
          validation_exception()
          | too_many_request_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_schedule_action_errors() ::
          validation_exception()
          | too_many_request_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_dictionary_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_feed_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_feed_policy_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_function_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_question_set_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_question_set_version_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_schedule_action_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disassociate_feed_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type export_dictionary_entries_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type get_dictionary_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type get_feed_errors() ::
          too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type get_feed_policy_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type get_fixture_errors() ::
          validation_exception()
          | too_many_request_exception()
          | service_unavailable_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | gateway_timed_out_exception()
          | access_denied_exception()

  @type get_function_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type get_question_set_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type list_dictionaries_errors() ::
          validation_exception()
          | too_many_request_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type list_feeds_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type list_functions_errors() ::
          validation_exception()
          | too_many_request_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type list_question_set_versions_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type list_question_sets_errors() ::
          validation_exception()
          | too_many_request_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type list_schedule_actions_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type list_tags_for_resource_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | access_denied_exception()

  @type put_feed_policy_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type search_fixtures_errors() ::
          validation_exception()
          | too_many_request_exception()
          | service_unavailable_exception()
          | internal_server_error_exception()
          | gateway_timed_out_exception()
          | access_denied_exception()

  @type tag_resource_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type untag_resource_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_dictionary_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_feed_errors() ::
          validation_exception()
          | too_many_request_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_function_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_question_set_errors() ::
          validation_exception()
          | too_many_request_exception()
          | resource_not_found_exception()
          | internal_server_error_exception()
          | conflict_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2018-11-14",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "elemental-inference",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "ElementalInference",
      signature_version: "v4",
      signing_name: "elemental-inference",
      target_prefix: nil
    }
  end

  @doc """
  Associates a resource with the feed.

  The resource provides the input that Elemental Inference needs in order to
  perform an Elemental Inference feature, such as cropping video. You always
  provide the resource by associating it with a feed. You can associate only one
  resource with each feed. With an association, a specific source media is
  claiming ownership of the feed.

  AssociateFeed is a PATCH operation, which means that you can include only
  parameters that you want to change. Parameters that you don't include will not
  be affected by the operation.

  Specifically:

    * You can add more outputs to the existing outputs. New outputs will
  be appended.

    * You can't modify an existing output (for example to change its
  name). Instead, use UpdateFeed.

    * You can't delete an existing output. Instead, use UpdateFeed.

  Also note that you can't change the feed name with AssociateFeed. Instead, use
  UpdateFeed.
  """
  @spec associate_feed(map(), String.t() | atom(), associate_feed_request(), list()) ::
          {:ok, associate_feed_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_feed_errors()}
  def associate_feed(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/feed/#{AWS.Util.encode_uri(id)}/associate"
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
  Creates a custom dictionary for improving transcription accuracy.

  A dictionary contains custom words and phrases that the ASR engine might not
  recognize, such as brand names, technical terms, or proper nouns. You can
  reference a dictionary when configuring a smart subtitles output.
  """
  @spec create_dictionary(map(), create_dictionary_request(), list()) ::
          {:ok, create_dictionary_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_dictionary_errors()}
  def create_dictionary(%Client{} = client, input, options \\ []) do
    url_path = "/v1/dictionary"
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
  Creates a feed.

  The feed is the target for the live media stream that is being sent by the
  calling application. An example of a calling application is AWS Elemental
  MediaLive.

  The key contents of the feed is an array of outputs. Each output represents an
  Elemental Inference feature. After you create the feed, you must associate a
  resource with the feed. At that point, you will have a useable feed: resource -
  feed - output or outputs.
  """
  @spec create_feed(map(), create_feed_request(), list()) ::
          {:ok, create_feed_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_feed_errors()}
  def create_feed(%Client{} = client, input, options \\ []) do
    url_path = "/v1/feed"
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
  Creates a function.

  A function analyzes a feed by building a request from the feed's media and
  metadata, optionally sending that request to an Amazon Bedrock model in your
  account, and publishing the result to the feed's metadata timeline.

  A function runs only after you attach it to a feed as a function output. For
  more information, see [Using functions](https://docs.aws.amazon.com/elemental-inference/latest/userguide/functions.html)
  in the *AWS Elemental Inference User Guide*.
  """
  @spec create_function(map(), create_function_request(), list()) ::
          {:ok, create_function_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_function_errors()}
  def create_function(%Client{} = client, input, options \\ []) do
    url_path = "/v1/function"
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
  Creates a question set.

  Use a question set to get answers about content that's specific to your
  business, in addition to the built-in contextual metadata classifications. A
  question set contains your own questions. You ask Elemental Inference these
  questions about each shot or scene of the media in a contextual metadata output,
  and Elemental Inference answers each question with scores. To use a question
  set, reference it in the customQuestions property of the contextual metadata
  configuration of a feed output.

  CreateQuestionSet creates the question set with a DRAFT version that contains
  the questions in the request. To change DRAFT, use UpdateQuestionSet. To publish
  DRAFT as a numbered version, use CreateQuestionSetVersion. You can't change a
  published version.

  A question set can contain the following types of questions. You must specify at
  least one question.

    * yesNo – Elemental Inference answers yes or no.

    * yesNoPerOption – Elemental Inference answers yes or no for each
  option.

    * chooseOne – Elemental Inference chooses one of the options.

  A version can contain up to 100 scored items, where each yesNo question, each
  option of a yesNoPerOption question, and each chooseOne question counts as one
  item. The name of each question must be unique across all three types.
  """
  @spec create_question_set(map(), create_question_set_request(), list()) ::
          {:ok, create_question_set_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_question_set_errors()}
  def create_question_set(%Client{} = client, input, options \\ []) do
    url_path = "/v1/question-set"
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
  Publishes the DRAFT version of the specified question set as a new version.

  The new version has the same name and questions as DRAFT, and you can't change
  it. DRAFT doesn't change, so you can continue to update it.

  Version numbers start at 1, and each new version has the next number. Elemental
  Inference never reuses a version number, even after you delete that version.

  If DRAFT hasn't changed since the latest published version, Elemental Inference
  doesn't create a version. Instead, it returns the latest version. A change to
  the name of the question set counts as a change to DRAFT.

  A question set can have a limited number of versions. If the question set
  already has the maximum number of versions, Elemental Inference returns
  ServiceQuotaExceededException. To free space for a new version, delete a version
  that you no longer need, or create a new question set.
  """
  @spec create_question_set_version(
          map(),
          String.t() | atom(),
          create_question_set_version_request(),
          list()
        ) ::
          {:ok, create_question_set_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_question_set_version_errors()}
  def create_question_set_version(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/question-set/#{AWS.Util.encode_uri(id)}/versions"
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
  Creates a schedule action on a feed.

  A schedule action applies configuration changes to the feed at a time that you
  specify, in the same way as an UpdateFeed request.

  Elemental Inference validates the targets of the action when you create it.
  """
  @spec create_schedule_action(
          map(),
          String.t() | atom(),
          create_schedule_action_request(),
          list()
        ) ::
          {:ok, create_schedule_action_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_schedule_action_errors()}
  def create_schedule_action(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/feed/#{AWS.Util.encode_uri(id)}/schedule-actions"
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
      201
    )
  end

  @doc """
  Deletes the specified dictionary.

  You cannot delete a dictionary that is referenced by a feed. You must first
  remove the dictionary reference from the feed's subtitling configuration.
  """
  @spec delete_dictionary(map(), String.t() | atom(), delete_dictionary_request(), list()) ::
          {:ok, delete_dictionary_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_dictionary_errors()}
  def delete_dictionary(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/dictionary/#{AWS.Util.encode_uri(id)}"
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
      202
    )
  end

  @doc """
  Deletes the specified feed.

  You can delete the feed at any time. Elemental Inference doesn't block you from
  deleting a feed when the calling application is calling PutMedia or GetMetadata
  on that feed, although both these calls will start to fail. For more information
  about managing inactive feeds, see the Elemental Inference User Guide.
  """
  @spec delete_feed(map(), String.t() | atom(), delete_feed_request(), list()) ::
          {:ok, delete_feed_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_feed_errors()}
  def delete_feed(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/feed/#{AWS.Util.encode_uri(id)}"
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
      202
    )
  end

  @doc """
  Deletes the resource-based policy attached to the specified feed.

  After you delete the policy, the operation revokes the cross-account access that
  the policy granted.
  """
  @spec delete_feed_policy(map(), String.t() | atom(), delete_feed_policy_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_feed_policy_errors()}
  def delete_feed_policy(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/feed/#{AWS.Util.encode_uri(id)}/policy"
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
  Deletes a function.

  If any feed still references the function, the operation returns a
  ConflictException. A disabled function output still references the function. Use
  GetFunction to find those feeds, then remove the function output from each one
  with UpdateFeed, or delete the feed, before retrying.

  Deleting a function doesn't delete the metadata that it has already produced.
  """
  @spec delete_function(map(), String.t() | atom(), delete_function_request(), list()) ::
          {:ok, delete_function_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_function_errors()}
  def delete_function(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/function/#{AWS.Util.encode_uri(id)}"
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
      202
    )
  end

  @doc """
  Deletes the specified question set, including its DRAFT version and all its
  published versions.

  You can't delete a question set while any feed references any of its versions,
  including an archived feed. You must first remove the question set from the
  customQuestions configuration of each feed output that references it, or delete
  those feeds.
  """
  @spec delete_question_set(map(), String.t() | atom(), delete_question_set_request(), list()) ::
          {:ok, delete_question_set_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_question_set_errors()}
  def delete_question_set(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/question-set/#{AWS.Util.encode_uri(id)}"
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
  Deletes a published version of the specified question set.

  You can't delete a version while a feed references it, including an archived
  feed. You can't restore a deleted version, and Elemental Inference doesn't reuse
  its number.

  You can't delete the DRAFT version on its own. To delete DRAFT, delete the
  question set by using DeleteQuestionSet.

  Deleting a version doesn't change the latestVersion of the question set, even if
  you delete the highest version.
  """
  @spec delete_question_set_version(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_question_set_version_request(),
          list()
        ) ::
          {:ok, delete_question_set_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_question_set_version_errors()}
  def delete_question_set_version(
        %Client{} = client,
        id,
        question_set_version,
        input,
        options \\ []
      ) do
    url_path =
      "/v1/question-set/#{AWS.Util.encode_uri(id)}/versions/#{AWS.Util.encode_uri(question_set_version)}"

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
  Deletes a schedule action from a feed.

  A deleted action never runs.

  You can delete only an action whose status is PENDING. Deleting an action
  doesn't reverse changes that the action already made to the feed. When you
  delete or archive a feed, Elemental Inference deletes all the schedule actions
  on that feed.
  """
  @spec delete_schedule_action(
          map(),
          String.t() | atom(),
          delete_schedule_action_request(),
          list()
        ) ::
          {:ok, delete_schedule_action_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_schedule_action_errors()}
  def delete_schedule_action(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/feed/#{AWS.Util.encode_uri(id)}/schedule-actions"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"actionName", "actionName"}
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
  Releases the resource (the source media) that is associated with this feed.

  The outputs in the feed become DISABLED.
  """
  @spec disassociate_feed(map(), String.t() | atom(), disassociate_feed_request(), list()) ::
          {:ok, disassociate_feed_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_feed_errors()}
  def disassociate_feed(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/feed/#{AWS.Util.encode_uri(id)}/disassociate"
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
  Exports the entries from the specified dictionary.
  """
  @spec export_dictionary_entries(map(), String.t() | atom(), list()) ::
          {:ok, export_dictionary_entries_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, export_dictionary_entries_errors()}
  def export_dictionary_entries(%Client{} = client, id, options \\ []) do
    url_path = "/v1/dictionary/#{AWS.Util.encode_uri(id)}/entries/export"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified dictionary.
  """
  @spec get_dictionary(map(), String.t() | atom(), list()) ::
          {:ok, get_dictionary_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_dictionary_errors()}
  def get_dictionary(%Client{} = client, id, options \\ []) do
    url_path = "/v1/dictionary/#{AWS.Util.encode_uri(id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified feed.
  """
  @spec get_feed(map(), String.t() | atom(), list()) ::
          {:ok, get_feed_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_feed_errors()}
  def get_feed(%Client{} = client, id, options \\ []) do
    url_path = "/v1/feed/#{AWS.Util.encode_uri(id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the resource-based policy attached to the specified feed.
  """
  @spec get_feed_policy(map(), String.t() | atom(), list()) ::
          {:ok, get_feed_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_feed_policy_errors()}
  def get_feed_policy(%Client{} = client, id, options \\ []) do
    url_path = "/v1/feed/#{AWS.Util.encode_uri(id)}/policy"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified fixture (a sports event, such as a
  specific basketball game).

  You obtain a fixtureId from SearchFixtures, or from the clipping output of a
  feed.
  """
  @spec get_fixture(map(), String.t() | atom(), list()) ::
          {:ok, get_fixture_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_fixture_errors()}
  def get_fixture(%Client{} = client, fixture_id, options \\ []) do
    url_path = "/v1/fixtures/#{AWS.Util.encode_uri(fixture_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the details of a function, including its expressions, the media
  context that Elemental Inference derived from the request expression, and the
  feeds that currently reference it.
  """
  @spec get_function(map(), String.t() | atom(), list()) ::
          {:ok, get_function_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_function_errors()}
  def get_function(%Client{} = client, id, options \\ []) do
    url_path = "/v1/function/#{AWS.Util.encode_uri(id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about the specified question set at one version.

  By default, GetQuestionSet returns the DRAFT version. To retrieve a published
  version, specify questionSetVersion.
  """
  @spec get_question_set(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_question_set_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_question_set_errors()}
  def get_question_set(%Client{} = client, id, question_set_version \\ nil, options \\ []) do
    url_path = "/v1/question-set/#{AWS.Util.encode_uri(id)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(question_set_version) do
        [{"questionSetVersion", question_set_version} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the dictionaries in your account.
  """
  @spec list_dictionaries(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_dictionaries_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_dictionaries_errors()}
  def list_dictionaries(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/v1/dictionaries"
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
  Displays a list of feeds that belong to this AWS account.
  """
  @spec list_feeds(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_feeds_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_feeds_errors()}
  def list_feeds(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/v1/feeds"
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
  Lists the functions in this account, in this Region.

  Each entry is a summary. To get the expressions of a function, use GetFunction.
  """
  @spec list_functions(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_functions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_functions_errors()}
  def list_functions(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/v1/functions"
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
  Lists the versions of the specified question set.

  The list starts with the DRAFT version, followed by the published versions from
  the highest version number to the lowest. The list doesn't include deleted
  versions.

  The response doesn't include the questions in each version. To retrieve them,
  use GetQuestionSet and specify questionSetVersion.
  """
  @spec list_question_set_versions(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_question_set_versions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_question_set_versions_errors()}
  def list_question_set_versions(
        %Client{} = client,
        id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/v1/question-set/#{AWS.Util.encode_uri(id)}/versions"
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
  Lists the question sets in your account.

  The response doesn't include the questions in each question set. To retrieve
  them, use GetQuestionSet.
  """
  @spec list_question_sets(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_question_sets_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_question_sets_errors()}
  def list_question_sets(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/v1/question-sets"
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
  Displays a list of the schedule actions on a feed, including the status of each
  action and, for a failed action, information about why it failed.

  Elemental Inference keeps an action whose status is COMPLETED or FAILED for
  about 48 hours after its scheduled time, and then deletes it automatically.
  """
  @spec list_schedule_actions(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_schedule_actions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_schedule_actions_errors()}
  def list_schedule_actions(
        %Client{} = client,
        id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/v1/feed/#{AWS.Util.encode_uri(id)}/schedule-actions"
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
  List all tags that are on an Elemental Inference resource in the current region.
  """
  @spec list_tags_for_resource(map(), String.t() | atom(), list()) ::
          {:ok, list_tags_for_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_for_resource_errors()}
  def list_tags_for_resource(%Client{} = client, resource_arn, options \\ []) do
    url_path = "/v1/tags/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Attaches or replaces a resource-based policy on the specified feed.

  A resource-based policy grants cross-account access to the feed.
  """
  @spec put_feed_policy(map(), String.t() | atom(), put_feed_policy_request(), list()) ::
          {:ok, put_feed_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_feed_policy_errors()}
  def put_feed_policy(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/feed/#{AWS.Util.encode_uri(id)}/policy"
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
  Searches for the fixtures (sports events, such as a specific basketball game)
  that are available for a sport in a date window.

  Each fixture in the response includes a fixtureId that you specify in the
  clipping output of a feed, so that Elemental Inference maps the event data for
  that fixture onto the clipping metadata. This operation is paginated: if there
  are more fixtures than fit in one page, the response includes a nextToken that
  you pass in a subsequent request.
  """
  @spec search_fixtures(map(), search_fixtures_request(), list()) ::
          {:ok, search_fixtures_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, search_fixtures_errors()}
  def search_fixtures(%Client{} = client, input, options \\ []) do
    url_path = "/v1/fixtures"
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
  Associates the specified tags to the resource identified by the specified
  resourceArn in the current region.

  If existing tags on a resource are not specified in the request parameters, they
  are not changed. When a resource is deleted, the tags associated with that
  resource are also deleted.
  """
  @spec tag_resource(map(), String.t() | atom(), tag_resource_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, tag_resource_errors()}
  def tag_resource(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/v1/tags/#{AWS.Util.encode_uri(resource_arn)}"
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
  Deletes specified tags from the specified resource in the current region.
  """
  @spec untag_resource(map(), String.t() | atom(), untag_resource_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, untag_resource_errors()}
  def untag_resource(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/v1/tags/#{AWS.Util.encode_uri(resource_arn)}"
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
  Updates the specified dictionary.
  """
  @spec update_dictionary(map(), String.t() | atom(), update_dictionary_request(), list()) ::
          {:ok, update_dictionary_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_dictionary_errors()}
  def update_dictionary(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/dictionary/#{AWS.Util.encode_uri(id)}"
    headers = []
    custom_headers = []
    query_params = []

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
  Updates the name and/or outputs in a feed.

  UpdateFeed is a PUT operation, which means that the payload that you specify
  completely overwrites the existing payload.

  This means that if you want to touch the array of outputs, you must pass in the
  full new list. So you must omit outputs you want to delete, and include outputs
  you want to add or modify.

  If you want to patch the array of outputs to make selective additions, use
  AssociateFeed.
  """
  @spec update_feed(map(), String.t() | atom(), update_feed_request(), list()) ::
          {:ok, update_feed_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_feed_errors()}
  def update_feed(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/feed/#{AWS.Util.encode_uri(id)}"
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
  Updates a function.

  Include only the parameters that you want to change; parameters that you don't
  include aren't affected. Elemental Inference validates the updated expressions
  in the same way as CreateFunction.

  While a feed references the function, you can change only its expressions and
  its description, and you can set eventBridgeDelivery to DISABLED but not to
  ENABLED. The request expression must keep referencing the same media context, as
  reported in contextTypes. Changing an expression changes the behavior of every
  feed that references the function.
  """
  @spec update_function(map(), String.t() | atom(), update_function_request(), list()) ::
          {:ok, update_function_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_function_errors()}
  def update_function(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/function/#{AWS.Util.encode_uri(id)}"
    headers = []
    custom_headers = []
    query_params = []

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
  Updates the DRAFT version of the specified question set.

  UpdateQuestionSet doesn't create a version and doesn't change published
  versions. To publish the updated DRAFT as a new version, use
  CreateQuestionSetVersion.

  UpdateQuestionSet replaces questions one type at a time. For each of yesNo,
  yesNoPerOption, and chooseOne: if you omit the array, DRAFT keeps its questions
  of that type. If you include the array, it replaces all the questions of that
  type in DRAFT. If you include an empty array, DRAFT no longer has questions of
  that type. The updated DRAFT must follow the same rules as in CreateQuestionSet,
  and Elemental Inference applies those rules to the questions that DRAFT keeps as
  well as to the questions in the request.

  Feeds that reference the DRAFT version use the updated questions. To make sure
  that the questions for a feed don't change, reference a published version
  instead.
  """
  @spec update_question_set(map(), String.t() | atom(), update_question_set_request(), list()) ::
          {:ok, update_question_set_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_question_set_errors()}
  def update_question_set(%Client{} = client, id, input, options \\ []) do
    url_path = "/v1/question-set/#{AWS.Util.encode_uri(id)}"
    headers = []
    custom_headers = []
    query_params = []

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
end
