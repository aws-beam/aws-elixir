# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.S3Vectors do
  @moduledoc """
  Amazon S3 vector buckets are a bucket type to store and search vectors with
  sub-second search times.

  They are designed to provide dedicated API operations for you to interact with
  vectors to do similarity search. Within a vector bucket, you use a vector index
  to organize and logically group your vector data. When you make a write or read
  request, you direct it to a single vector index. You store your vector data as
  vectors. A vector contains a key (a name that you assign), a multi-dimensional
  vector, and, optionally, metadata that describes a vector. The key uniquely
  identifies the vector in a vector index.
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

      bm25_score() :: %{
        "metadataKey" => String.t() | atom(),
        "score" => [float()]
      }

  """
  @type bm25_score() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_index_input() :: %{
        optional("encryptionConfiguration") => encryption_configuration(),
        optional("metadataConfiguration") => metadata_configuration(),
        optional("tags") => map(),
        optional("vectorBucketArn") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom(),
        required("dataType") => list(any()),
        required("dimension") => integer(),
        required("distanceMetric") => list(any()),
        required("indexName") => String.t() | atom()
      }

  """
  @type create_index_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_index_output() :: %{
        "indexArn" => String.t() | atom()
      }

  """
  @type create_index_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_vector_bucket_input() :: %{
        optional("encryptionConfiguration") => encryption_configuration(),
        optional("tags") => map(),
        required("vectorBucketName") => String.t() | atom()
      }

  """
  @type create_vector_bucket_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_vector_bucket_output() :: %{
        "vectorBucketArn" => String.t() | atom()
      }

  """
  @type create_vector_bucket_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_index_input() :: %{
        optional("indexArn") => String.t() | atom(),
        optional("indexName") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom()
      }

  """
  @type delete_index_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_index_output() :: %{}

  """
  @type delete_index_output() :: %{}

  @typedoc """

  ## Example:

      delete_vector_bucket_input() :: %{
        optional("vectorBucketArn") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom()
      }

  """
  @type delete_vector_bucket_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_vector_bucket_output() :: %{}

  """
  @type delete_vector_bucket_output() :: %{}

  @typedoc """

  ## Example:

      delete_vector_bucket_policy_input() :: %{
        optional("vectorBucketArn") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom()
      }

  """
  @type delete_vector_bucket_policy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_vector_bucket_policy_output() :: %{}

  """
  @type delete_vector_bucket_policy_output() :: %{}

  @typedoc """

  ## Example:

      delete_vectors_input() :: %{
        optional("indexArn") => String.t() | atom(),
        optional("indexName") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom(),
        required("keys") => list(String.t() | atom())
      }

  """
  @type delete_vectors_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_vectors_output() :: %{}

  """
  @type delete_vectors_output() :: %{}

  @typedoc """

  ## Example:

      encryption_configuration() :: %{
        "kmsKeyArn" => String.t() | atom(),
        "sseType" => list(any())
      }

  """
  @type encryption_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_index_input() :: %{
        optional("indexArn") => String.t() | atom(),
        optional("indexName") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom()
      }

  """
  @type get_index_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_index_output() :: %{
        "index" => index()
      }

  """
  @type get_index_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_output_vector() :: %{
        "data" => list(),
        "key" => String.t() | atom(),
        "metadata" => any()
      }

  """
  @type get_output_vector() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_vector_bucket_input() :: %{
        optional("vectorBucketArn") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom()
      }

  """
  @type get_vector_bucket_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_vector_bucket_logging_input() :: %{
        optional("vectorBucketArn") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom()
      }

  """
  @type get_vector_bucket_logging_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_vector_bucket_logging_output() :: %{
        "vectorBucketLoggingStatus" => vector_bucket_logging_status()
      }

  """
  @type get_vector_bucket_logging_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_vector_bucket_output() :: %{
        "vectorBucket" => vector_bucket()
      }

  """
  @type get_vector_bucket_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_vector_bucket_policy_input() :: %{
        optional("vectorBucketArn") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom()
      }

  """
  @type get_vector_bucket_policy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_vector_bucket_policy_output() :: %{
        "policy" => String.t() | atom()
      }

  """
  @type get_vector_bucket_policy_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_vectors_input() :: %{
        optional("indexArn") => String.t() | atom(),
        optional("indexName") => String.t() | atom(),
        optional("returnData") => [boolean()],
        optional("returnMetadata") => [boolean()],
        optional("vectorBucketName") => String.t() | atom(),
        required("keys") => list(String.t() | atom())
      }

  """
  @type get_vectors_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_vectors_output() :: %{
        "vectors" => list(get_output_vector())
      }

  """
  @type get_vectors_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      index() :: %{
        "creationTime" => [non_neg_integer()],
        "dataType" => list(any()),
        "dimension" => integer(),
        "distanceMetric" => list(any()),
        "encryptionConfiguration" => encryption_configuration(),
        "indexArn" => String.t() | atom(),
        "indexMode" => list(any()),
        "indexName" => String.t() | atom(),
        "metadataConfiguration" => metadata_configuration(),
        "vectorBucketName" => String.t() | atom()
      }

  """
  @type index() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      index_summary() :: %{
        "creationTime" => [non_neg_integer()],
        "indexArn" => String.t() | atom(),
        "indexName" => String.t() | atom(),
        "vectorBucketName" => String.t() | atom()
      }

  """
  @type index_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      kms_disabled_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type kms_disabled_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      kms_invalid_key_usage_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type kms_invalid_key_usage_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      kms_invalid_state_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type kms_invalid_state_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      kms_not_found_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type kms_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_indexes_input() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("prefix") => String.t() | atom(),
        optional("vectorBucketArn") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom()
      }

  """
  @type list_indexes_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_indexes_output() :: %{
        "indexes" => list(index_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_indexes_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_output_vector() :: %{
        "data" => list(),
        "key" => String.t() | atom(),
        "metadata" => any()
      }

  """
  @type list_output_vector() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_input() :: %{}

  """
  @type list_tags_for_resource_input() :: %{}

  @typedoc """

  ## Example:

      list_tags_for_resource_output() :: %{
        "tags" => map()
      }

  """
  @type list_tags_for_resource_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_vector_buckets_input() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("prefix") => String.t() | atom()
      }

  """
  @type list_vector_buckets_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_vector_buckets_output() :: %{
        "nextToken" => String.t() | atom(),
        "vectorBuckets" => list(vector_bucket_summary())
      }

  """
  @type list_vector_buckets_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_vectors_input() :: %{
        optional("indexArn") => String.t() | atom(),
        optional("indexName") => String.t() | atom(),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("returnData") => [boolean()],
        optional("returnMetadata") => [boolean()],
        optional("segmentCount") => integer(),
        optional("segmentIndex") => integer(),
        optional("vectorBucketName") => String.t() | atom()
      }

  """
  @type list_vectors_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_vectors_output() :: %{
        "nextToken" => String.t() | atom(),
        "vectors" => list(list_output_vector())
      }

  """
  @type list_vectors_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      logging_enabled() :: %{
        "targetBucket" => String.t() | atom(),
        "targetObjectKeyFormat" => target_object_key_format(),
        "targetPrefix" => String.t() | atom()
      }

  """
  @type logging_enabled() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metadata_configuration() :: %{
        "nonFilterableMetadataKeys" => list(String.t() | atom()),
        "textSearchConfigurations" => list(text_search_configuration())
      }

  """
  @type metadata_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metadata_configuration_add() :: %{
        "textSearchConfigurations" => list(text_search_configuration())
      }

  """
  @type metadata_configuration_add() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metadata_configuration_delete() :: %{
        "textSearchConfigurations" => list(text_search_configuration_key())
      }

  """
  @type metadata_configuration_delete() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      not_found_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      partitioned_prefix() :: %{
        "partitionDateSource" => list(any())
      }

  """
  @type partitioned_prefix() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_input_vector() :: %{
        "data" => list(),
        "key" => String.t() | atom(),
        "metadata" => any()
      }

  """
  @type put_input_vector() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_vector_bucket_default_index_mode_input() :: %{
        optional("vectorBucketArn") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom(),
        required("defaultIndexMode") => list(any())
      }

  """
  @type put_vector_bucket_default_index_mode_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_vector_bucket_default_index_mode_output() :: %{}

  """
  @type put_vector_bucket_default_index_mode_output() :: %{}

  @typedoc """

  ## Example:

      put_vector_bucket_logging_input() :: %{
        optional("vectorBucketArn") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom(),
        required("vectorBucketLoggingStatus") => vector_bucket_logging_status()
      }

  """
  @type put_vector_bucket_logging_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_vector_bucket_logging_output() :: %{}

  """
  @type put_vector_bucket_logging_output() :: %{}

  @typedoc """

  ## Example:

      put_vector_bucket_policy_input() :: %{
        optional("vectorBucketArn") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom(),
        required("policy") => String.t() | atom()
      }

  """
  @type put_vector_bucket_policy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_vector_bucket_policy_output() :: %{}

  """
  @type put_vector_bucket_policy_output() :: %{}

  @typedoc """

  ## Example:

      put_vectors_input() :: %{
        optional("indexArn") => String.t() | atom(),
        optional("indexName") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom(),
        required("vectors") => list(put_input_vector())
      }

  """
  @type put_vectors_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_vectors_output() :: %{}

  """
  @type put_vectors_output() :: %{}

  @typedoc """

  ## Example:

      query_output_vector() :: %{
        "distance" => [float()],
        "key" => String.t() | atom(),
        "metadata" => any(),
        "scores" => query_scores()
      }

  """
  @type query_output_vector() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_scores() :: %{
        "bm25Scores" => list(bm25_score()),
        "fused" => [float()],
        "vectorDistance" => [float()]
      }

  """
  @type query_scores() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_text() :: %{
        "metadataKey" => String.t() | atom(),
        "text" => String.t() | atom()
      }

  """
  @type query_text() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_vectors_input() :: %{
        optional("filter") => [any()],
        optional("indexArn") => String.t() | atom(),
        optional("indexName") => String.t() | atom(),
        optional("nextToken") => String.t() | atom(),
        optional("queryMode") => list(any()),
        optional("queryTexts") => list(query_text()),
        optional("queryVector") => list(),
        optional("returnDistance") => [boolean()],
        optional("returnMetadata") => [boolean()],
        optional("returnScores") => [boolean()],
        optional("vectorBucketName") => String.t() | atom(),
        required("topK") => integer()
      }

  """
  @type query_vectors_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_vectors_output() :: %{
        "distanceMetric" => list(any()),
        "nextToken" => String.t() | atom(),
        "vectors" => list(query_output_vector())
      }

  """
  @type query_vectors_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      request_timeout_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type request_timeout_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_unavailable_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type service_unavailable_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_input() :: %{
        required("tags") => map()
      }

  """
  @type tag_resource_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_output() :: %{}

  """
  @type tag_resource_output() :: %{}

  @typedoc """

  ## Example:

      target_object_key_format() :: %{
        "partitionedPrefix" => partitioned_prefix()
      }

  """
  @type target_object_key_format() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      text_search_configuration() :: %{
        "language" => list(any()),
        "metadataKey" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type text_search_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      text_search_configuration_key() :: %{
        "metadataKey" => String.t() | atom()
      }

  """
  @type text_search_configuration_key() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      too_many_requests_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type too_many_requests_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_input() :: %{
        required("tagKeys") => list(String.t() | atom())
      }

  """
  @type untag_resource_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_output() :: %{}

  """
  @type untag_resource_output() :: %{}

  @typedoc """

  ## Example:

      update_index_mode_input() :: %{
        optional("indexArn") => String.t() | atom(),
        optional("indexName") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom(),
        required("indexMode") => list(any())
      }

  """
  @type update_index_mode_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_index_mode_output() :: %{}

  """
  @type update_index_mode_output() :: %{}

  @typedoc """

  ## Example:

      update_metadata_configuration_input() :: %{
        optional("add") => metadata_configuration_add(),
        optional("delete") => metadata_configuration_delete(),
        optional("indexArn") => String.t() | atom(),
        optional("indexName") => String.t() | atom(),
        optional("vectorBucketName") => String.t() | atom()
      }

  """
  @type update_metadata_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_metadata_configuration_output() :: %{
        "indexArn" => String.t() | atom()
      }

  """
  @type update_metadata_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "fieldList" => list(validation_exception_field()),
        "message" => [String.t() | atom()]
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception_field() :: %{
        "message" => [String.t() | atom()],
        "path" => [String.t() | atom()]
      }

  """
  @type validation_exception_field() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vector_bucket() :: %{
        "creationTime" => [non_neg_integer()],
        "defaultIndexMode" => list(any()),
        "encryptionConfiguration" => encryption_configuration(),
        "vectorBucketArn" => String.t() | atom(),
        "vectorBucketName" => String.t() | atom()
      }

  """
  @type vector_bucket() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vector_bucket_logging_status() :: %{
        "loggingEnabled" => logging_enabled()
      }

  """
  @type vector_bucket_logging_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vector_bucket_summary() :: %{
        "creationTime" => [non_neg_integer()],
        "vectorBucketArn" => String.t() | atom(),
        "vectorBucketName" => String.t() | atom()
      }

  """
  @type vector_bucket_summary() :: %{(String.t() | atom()) => any()}

  @type create_index_errors() ::
          service_unavailable_exception()
          | service_quota_exceeded_exception()
          | not_found_exception()
          | conflict_exception()

  @type create_vector_bucket_errors() ::
          service_unavailable_exception()
          | service_quota_exceeded_exception()
          | conflict_exception()

  @type delete_index_errors() :: service_unavailable_exception() | not_found_exception()

  @type delete_vector_bucket_errors() ::
          service_unavailable_exception() | not_found_exception() | conflict_exception()

  @type delete_vector_bucket_policy_errors() ::
          service_unavailable_exception() | not_found_exception()

  @type delete_vectors_errors() ::
          service_unavailable_exception()
          | not_found_exception()
          | kms_not_found_exception()
          | kms_invalid_state_exception()
          | kms_invalid_key_usage_exception()
          | kms_disabled_exception()
          | access_denied_exception()

  @type get_index_errors() :: service_unavailable_exception() | not_found_exception()

  @type get_vector_bucket_errors() :: service_unavailable_exception() | not_found_exception()

  @type get_vector_bucket_logging_errors() ::
          service_unavailable_exception() | not_found_exception()

  @type get_vector_bucket_policy_errors() ::
          service_unavailable_exception() | not_found_exception()

  @type get_vectors_errors() ::
          service_unavailable_exception()
          | not_found_exception()
          | kms_not_found_exception()
          | kms_invalid_state_exception()
          | kms_invalid_key_usage_exception()
          | kms_disabled_exception()

  @type list_indexes_errors() :: service_unavailable_exception() | not_found_exception()

  @type list_tags_for_resource_errors() :: service_unavailable_exception() | not_found_exception()

  @type list_vector_buckets_errors() :: service_unavailable_exception()

  @type list_vectors_errors() ::
          service_unavailable_exception() | not_found_exception() | access_denied_exception()

  @type put_vector_bucket_default_index_mode_errors() ::
          service_unavailable_exception() | not_found_exception()

  @type put_vector_bucket_logging_errors() ::
          service_unavailable_exception() | not_found_exception() | conflict_exception()

  @type put_vector_bucket_policy_errors() ::
          service_unavailable_exception() | not_found_exception()

  @type put_vectors_errors() ::
          service_unavailable_exception()
          | service_quota_exceeded_exception()
          | not_found_exception()
          | kms_not_found_exception()
          | kms_invalid_state_exception()
          | kms_invalid_key_usage_exception()
          | kms_disabled_exception()
          | access_denied_exception()

  @type query_vectors_errors() ::
          service_unavailable_exception()
          | not_found_exception()
          | kms_not_found_exception()
          | kms_invalid_state_exception()
          | kms_invalid_key_usage_exception()
          | kms_disabled_exception()

  @type tag_resource_errors() ::
          service_unavailable_exception() | not_found_exception() | conflict_exception()

  @type untag_resource_errors() ::
          service_unavailable_exception() | not_found_exception() | conflict_exception()

  @type update_index_mode_errors() :: service_unavailable_exception() | not_found_exception()

  @type update_metadata_configuration_errors() ::
          service_unavailable_exception() | not_found_exception() | conflict_exception()

  def metadata do
    %{
      api_version: "2025-07-15",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "s3vectors",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "S3Vectors",
      signature_version: "v4",
      signing_name: "s3vectors",
      target_prefix: nil
    }
  end

  @doc """
  Creates a vector index within a vector bucket.

  To specify the vector bucket, you must use either the vector bucket name or the
  vector bucket Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:CreateIndex` permission to use this operation.

  You must have the `s3vectors:TagResource` permission in addition to
  `s3vectors:CreateIndex` permission to create a vector index with tags.
  """
  @spec create_index(map(), create_index_input(), list()) ::
          {:ok, create_index_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_index_errors()}
  def create_index(%Client{} = client, input, options \\ []) do
    url_path = "/CreateIndex"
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
  Creates a vector bucket in the Amazon Web Services Region that you want your
  bucket to be in.

  ## Definitions

  ### Permissions

  You must have the `s3vectors:CreateVectorBucket` permission to use this
  operation.

  You must have the `s3vectors:TagResource` permission in addition to
  `s3vectors:CreateVectorBucket` permission to create a vector bucket with tags.
  """
  @spec create_vector_bucket(map(), create_vector_bucket_input(), list()) ::
          {:ok, create_vector_bucket_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_vector_bucket_errors()}
  def create_vector_bucket(%Client{} = client, input, options \\ []) do
    url_path = "/CreateVectorBucket"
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
  Deletes a vector index.

  To specify the vector index, you can either use both the vector bucket name and
  vector index name, or use the vector index Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:DeleteIndex` permission to use this operation.
  """
  @spec delete_index(map(), delete_index_input(), list()) ::
          {:ok, delete_index_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_index_errors()}
  def delete_index(%Client{} = client, input, options \\ []) do
    url_path = "/DeleteIndex"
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
  Deletes a vector bucket.

  All vector indexes in the vector bucket must be deleted before the vector bucket
  can be deleted. To perform this operation, you must use either the vector bucket
  name or the vector bucket Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:DeleteVectorBucket` permission to use this
  operation.
  """
  @spec delete_vector_bucket(map(), delete_vector_bucket_input(), list()) ::
          {:ok, delete_vector_bucket_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_vector_bucket_errors()}
  def delete_vector_bucket(%Client{} = client, input, options \\ []) do
    url_path = "/DeleteVectorBucket"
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
  Deletes a vector bucket policy.

  To specify the bucket, you must use either the vector bucket name or the vector
  bucket Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:DeleteVectorBucketPolicy` permission to use this
  operation.
  """
  @spec delete_vector_bucket_policy(map(), delete_vector_bucket_policy_input(), list()) ::
          {:ok, delete_vector_bucket_policy_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_vector_bucket_policy_errors()}
  def delete_vector_bucket_policy(%Client{} = client, input, options \\ []) do
    url_path = "/DeleteVectorBucketPolicy"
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
  Deletes one or more vectors in a vector index.

  To specify the vector index, you can either use both the vector bucket name and
  vector index name, or use the vector index Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:DeleteVectors` permission to use this operation.
  """
  @spec delete_vectors(map(), delete_vectors_input(), list()) ::
          {:ok, delete_vectors_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_vectors_errors()}
  def delete_vectors(%Client{} = client, input, options \\ []) do
    url_path = "/DeleteVectors"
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
  Returns vector index attributes.

  To specify the vector index, you can either use both the vector bucket name and
  the vector index name, or use the vector index Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:GetIndex` permission to use this operation.
  """
  @spec get_index(map(), get_index_input(), list()) ::
          {:ok, get_index_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_index_errors()}
  def get_index(%Client{} = client, input, options \\ []) do
    url_path = "/GetIndex"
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
  Returns vector bucket attributes.

  To specify the bucket, you must use either the vector bucket name or the vector
  bucket Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:GetVectorBucket` permission to use this operation.
  """
  @spec get_vector_bucket(map(), get_vector_bucket_input(), list()) ::
          {:ok, get_vector_bucket_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_vector_bucket_errors()}
  def get_vector_bucket(%Client{} = client, input, options \\ []) do
    url_path = "/GetVectorBucket"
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
  Gets the server access logging configuration for a vector bucket.

  To specify the bucket, use either the vector bucket name or the vector bucket
  Amazon Resource Name (ARN). For more information, see [Server access logging for vector
  buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-server-logs.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3vectors:GetVectorBucketLogging` permission to use this
  operation.
  """
  @spec get_vector_bucket_logging(map(), get_vector_bucket_logging_input(), list()) ::
          {:ok, get_vector_bucket_logging_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_vector_bucket_logging_errors()}
  def get_vector_bucket_logging(%Client{} = client, input, options \\ []) do
    url_path = "/GetVectorBucketLogging"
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
  Gets details about a vector bucket policy.

  To specify the bucket, you must use either the vector bucket name or the vector
  bucket Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:GetVectorBucketPolicy` permission to use this
  operation.
  """
  @spec get_vector_bucket_policy(map(), get_vector_bucket_policy_input(), list()) ::
          {:ok, get_vector_bucket_policy_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_vector_bucket_policy_errors()}
  def get_vector_bucket_policy(%Client{} = client, input, options \\ []) do
    url_path = "/GetVectorBucketPolicy"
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
  Returns vector attributes.

  To specify the vector index, you can either use both the vector bucket name and
  the vector index name, or use the vector index Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:GetVectors` permission to use this operation.
  """
  @spec get_vectors(map(), get_vectors_input(), list()) ::
          {:ok, get_vectors_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_vectors_errors()}
  def get_vectors(%Client{} = client, input, options \\ []) do
    url_path = "/GetVectors"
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
  Returns a list of all the vector indexes within the specified vector bucket.

  To specify the bucket, you must use either the vector bucket name or the vector
  bucket Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:ListIndexes` permission to use this operation.
  """
  @spec list_indexes(map(), list_indexes_input(), list()) ::
          {:ok, list_indexes_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_indexes_errors()}
  def list_indexes(%Client{} = client, input, options \\ []) do
    url_path = "/ListIndexes"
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
  Lists all of the tags applied to a specified Amazon S3 Vectors resource.

  Each tag is a label consisting of a key and value pair. Tags can help you
  organize, track costs for, and control access to resources.

  For a list of S3 resources that support tagging, see [Managing tags for Amazon S3
  resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).

  ## Definitions

  ### Permissions

  For vector buckets and vector indexes, you must have the
  `s3vectors:ListTagsForResource` permission to use this operation.
  """
  @spec list_tags_for_resource(map(), String.t() | atom(), list()) ::
          {:ok, list_tags_for_resource_output(), any()}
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
  Returns a list of all the vector buckets that are owned by the authenticated
  sender of the request.

  ## Definitions

  ### Permissions

  You must have the `s3vectors:ListVectorBuckets` permission to use this
  operation.
  """
  @spec list_vector_buckets(map(), list_vector_buckets_input(), list()) ::
          {:ok, list_vector_buckets_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_vector_buckets_errors()}
  def list_vector_buckets(%Client{} = client, input, options \\ []) do
    url_path = "/ListVectorBuckets"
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
  List vectors in the specified vector index.

  To specify the vector index, you can either use both the vector bucket name and
  the vector index name, or use the vector index Amazon Resource Name (ARN).

  `ListVectors` operations proceed sequentially; however, for faster performance
  on a large number of vectors in a vector index, applications can request a
  parallel `ListVectors` operation by providing the `segmentCount` and
  `segmentIndex` parameters.

  ## Definitions

  ### Permissions

  You must have the `s3vectors:ListVectors` permission to use this operation.
  Additional permissions are required based on the request parameters you specify:

     With only `s3vectors:ListVectors` permission, you can list vector
  keys when `returnData` and `returnMetadata` are both set to false or not
  specified..

     If you set `returnData` or `returnMetadata` to true, you must have
  both `s3vectors:ListVectors` and `s3vectors:GetVectors` permissions. The request
  fails with a `403 Forbidden` error if you request vector data or metadata
  without the `s3vectors:GetVectors` permission.
  """
  @spec list_vectors(map(), list_vectors_input(), list()) ::
          {:ok, list_vectors_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_vectors_errors()}
  def list_vectors(%Client{} = client, input, options \\ []) do
    url_path = "/ListVectors"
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
  Updates the default index mode for a vector bucket.

  The updated default applies to vector indexes that you create after the request
  succeeds. The operation doesn't change existing vector indexes. To specify the
  vector bucket, you must use either the vector bucket name or the vector bucket
  Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:PutVectorBucketDefaultIndexMode` permission to use
  this operation.
  """
  @spec put_vector_bucket_default_index_mode(
          map(),
          put_vector_bucket_default_index_mode_input(),
          list()
        ) ::
          {:ok, put_vector_bucket_default_index_mode_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_vector_bucket_default_index_mode_errors()}
  def put_vector_bucket_default_index_mode(%Client{} = client, input, options \\ []) do
    url_path = "/PutVectorBucketDefaultIndexMode"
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
  Sets, updates, or removes the server access logging configuration for a vector
  bucket.

  When logging is enabled, Amazon S3 delivers a record of the requests made to the
  vector bucket and its vector indexes to the target general purpose bucket that
  you specify. To disable logging, call this operation with an empty
  `vectorBucketLoggingStatus`. For more information, see [Server access logging for vector
  buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-server-logs.html)
  in the *Amazon Simple Storage Service User Guide*.

  To specify the vector bucket, use either the vector bucket name or the vector
  bucket Amazon Resource Name (ARN).

  When you enable or update logging, `PutVectorBucketLogging` checks that the
  target bucket is in the same Amazon Web Services Region and owned by the same
  Amazon Web Services account as the vector bucket, doesn't use SSE-KMS or
  DSSE-KMS default encryption, and doesn't have S3 Object Lock enabled. If a check
  fails, the request returns a `ValidationException` that identifies the failed
  requirement.

  ## Definitions

  ### Permissions

  You must have the `s3vectors:PutVectorBucketLogging` permission to use this
  operation.

  To enable or update logging, you also need the `s3:ListBucket`,
  `s3:GetBucketLocation`, `s3:GetEncryptionConfiguration`, and
  `s3:GetBucketObjectLockConfiguration` permissions on the target bucket. S3
  Vectors uses your permissions to check the target bucket requirements.

  To deliver logs, the target bucket must have a bucket policy that grants
  `s3:PutObject` to the logging service principal (`logging.s3.amazonaws.com`). If
  you enable logging with the Amazon Web Services SDKs, the Amazon Web Services
  CLI, or the S3 Vectors API, you must add this bucket policy. For more
  information, see [Server access logging for vector buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-server-logs.html)
  in the *Amazon Simple Storage Service User Guide*.
  """
  @spec put_vector_bucket_logging(map(), put_vector_bucket_logging_input(), list()) ::
          {:ok, put_vector_bucket_logging_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_vector_bucket_logging_errors()}
  def put_vector_bucket_logging(%Client{} = client, input, options \\ []) do
    url_path = "/PutVectorBucketLogging"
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
  Creates a bucket policy for a vector bucket.

  To specify the bucket, you must use either the vector bucket name or the vector
  bucket Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:PutVectorBucketPolicy` permission to use this
  operation.
  """
  @spec put_vector_bucket_policy(map(), put_vector_bucket_policy_input(), list()) ::
          {:ok, put_vector_bucket_policy_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_vector_bucket_policy_errors()}
  def put_vector_bucket_policy(%Client{} = client, input, options \\ []) do
    url_path = "/PutVectorBucketPolicy"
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
  Adds one or more vectors to a vector index.

  To specify the vector index, you can either use both the vector bucket name and
  the vector index name, or use the vector index Amazon Resource Name (ARN).

  For more information about limits, see [Limitations and restrictions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-limitations.html)
  in the *Amazon S3 User Guide*.

  When inserting vector data into your vector index, you must provide the vector
  data as `float32` (32-bit floating point) values. If you pass higher-precision
  values to an Amazon Web Services SDK, S3 Vectors converts the values to 32-bit
  floating point before storing them, and `GetVectors`, `ListVectors`, and
  `QueryVectors` operations return the float32 values. Different Amazon Web
  Services SDKs may have different default numeric types, so ensure your vectors
  are properly formatted as `float32` values regardless of which SDK you're using.
  For example, in Python, use `numpy.float32` or explicitly cast your values.

  ## Definitions

  ### Permissions

  You must have the `s3vectors:PutVectors` permission to use this operation.
  """
  @spec put_vectors(map(), put_vectors_input(), list()) ::
          {:ok, put_vectors_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_vectors_errors()}
  def put_vectors(%Client{} = client, input, options \\ []) do
    url_path = "/PutVectors"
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
  Returns matching vector keys from a vector index ranked by vector similarity,
  full-text relevance, or both.

  Specify `queryVector` to perform a vector search, specify `queryTexts` to
  perform a full-text search, or specify both to perform a hybrid search.
  Full-text search ranks results using BM25. Hybrid search combines the vector and
  full-text rankings using Reciprocal Rank Fusion (RRF).

  Amazon S3 Vectors ranks results by distance for a vector-only search, by BM25
  score for a full-text-only search, and by RRF score for a hybrid search. You can
  optionally include computed distances, relevance scores, and vector metadata in
  the response. Full-text and hybrid searches require a vector index in `ENHANCED`
  mode.

  To specify the vector index, you can either use both the vector bucket name and
  the vector index name, or use the vector index Amazon Resource Name (ARN).

  ## Definitions

  ### Permissions

  You must have the `s3vectors:QueryVectors` permission to use this operation.
  Additional permissions are required based on the request parameters you specify:

     With only `s3vectors:QueryVectors` permission, you can retrieve
  vector keys of approximate nearest neighbors and computed distances between
  these vectors. This permission is sufficient only when you don't set
  `queryTexts`, don't set any metadata filters, and don't request metadata (by
  keeping the `returnMetadata` parameter set to `false` or not specified).

     To use `queryTexts`, a metadata filter, or `returnMetadata` set to
  `true` with this operation, you must have both the `s3vectors:QueryVectors` and
  `s3vectors:GetVectors` permissions. If you use any of these options without the
  `s3vectors:GetVectors` permission, Amazon S3 Vectors returns an
  `AccessDeniedException`.
  """
  @spec query_vectors(map(), query_vectors_input(), list()) ::
          {:ok, query_vectors_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, query_vectors_errors()}
  def query_vectors(%Client{} = client, input, options \\ []) do
    url_path = "/QueryVectors"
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
  Applies one or more user-defined tags to an Amazon S3 Vectors resource or
  updates existing tags.

  Each tag is a label consisting of a key and value pair. Tags can help you
  organize, track costs for, and control access to your resources. You can add up
  to 50 tags for each resource.

  For a list of S3 resources that support tagging, see [Managing tags for Amazon S3
  resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).

  ## Definitions

  ### Permissions

  For vector buckets and vector indexes, you must have the `s3vectors:TagResource`
  permission to use this operation.
  """
  @spec tag_resource(map(), String.t() | atom(), tag_resource_input(), list()) ::
          {:ok, tag_resource_output(), any()}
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
      200
    )
  end

  @doc """
  Removes the specified user-defined tags from an Amazon S3 Vectors resource.

  You can pass one or more tag keys.

  For a list of S3 resources that support tagging, see [Managing tags for Amazon S3
  resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).

  ## Definitions

  ### Permissions

  For vector buckets and vector indexes, you must have the
  `s3vectors:UntagResource` permission to use this operation.
  """
  @spec untag_resource(map(), String.t() | atom(), untag_resource_input(), list()) ::
          {:ok, untag_resource_output(), any()}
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
      200
    )
  end

  @doc """
  Updates the mode for an existing vector index.

  You can set the mode to `ENHANCED` for any vector index. You can set the mode to
  `CLASSIC` only for a vector index in a vector bucket created before September
  30, 2026. This operation doesn't change the default index mode of the vector
  bucket or the mode of other vector indexes. Specify the vector index by using
  its Amazon Resource Name (ARN) or both the vector bucket name and vector index
  name.

  ## Definitions

  ### Permissions

  You must have the `s3vectors:UpdateIndexMode` permission to use this operation.
  """
  @spec update_index_mode(map(), update_index_mode_input(), list()) ::
          {:ok, update_index_mode_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_index_mode_errors()}
  def update_index_mode(%Client{} = client, input, options \\ []) do
    url_path = "/UpdateIndexMode"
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
  Adds or deletes text search configurations on a vector index.

  Specify either `add` or `delete`, but not both. The vector index must be in
  `ENHANCED` mode.

  ## Definitions

  ### Permissions

  You must have the `s3vectors:UpdateMetadataConfiguration` permission to use this
  operation.
  """
  @spec update_metadata_configuration(map(), update_metadata_configuration_input(), list()) ::
          {:ok, update_metadata_configuration_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_metadata_configuration_errors()}
  def update_metadata_configuration(%Client{} = client, input, options \\ []) do
    url_path = "/UpdateMetadataConfiguration"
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
