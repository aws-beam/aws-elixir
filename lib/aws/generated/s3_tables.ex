# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.S3Tables do
  @moduledoc """
  An Amazon S3 table represents a structured dataset consisting of tabular data in
  [Apache Parquet](https://parquet.apache.org/docs/) format and related metadata.  This data is stored inside an S3 table as a subresource. All tables in a table
  bucket are stored in the [Apache
  Iceberg](https://iceberg.apache.org/docs/latest/) table format. Through
  integration with the [Amazon Web Services Glue Data Catalog](https://docs.aws.amazon.com/glue/latest/dg/catalog-and-crawler.html)
  you can interact with your tables using Amazon Web Services analytics services,
  such as [Amazon Athena](https://docs.aws.amazon.com/athena/) and [Amazon Redshift](https://docs.aws.amazon.com/redshift/). Amazon S3 manages maintenance
  of your tables through automatic file compaction and snapshot management. For
  more information, see [Amazon S3 table buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets.html).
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

      bad_request_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type bad_request_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      complete_table_migration_request() :: %{
        required("tableARN") => String.t() | atom()
      }

  """
  @type complete_table_migration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_namespace_request() :: %{
        required("namespace") => list(String.t() | atom())
      }

  """
  @type create_namespace_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_namespace_response() :: %{
        "namespace" => list(String.t() | atom()),
        "tableBucketARN" => String.t() | atom()
      }

  """
  @type create_namespace_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_table_bucket_request() :: %{
        optional("encryptionConfiguration") => encryption_configuration(),
        optional("storageClassConfiguration") => storage_class_configuration(),
        optional("tags") => map(),
        required("name") => String.t() | atom()
      }

  """
  @type create_table_bucket_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_table_bucket_response() :: %{
        "arn" => String.t() | atom()
      }

  """
  @type create_table_bucket_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_table_request() :: %{
        optional("encryptionConfiguration") => encryption_configuration(),
        optional("metadata") => list(),
        optional("storageClassConfiguration") => storage_class_configuration(),
        optional("tags") => map(),
        required("format") => list(any()),
        required("name") => String.t() | atom()
      }

  """
  @type create_table_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_table_response() :: %{
        "tableARN" => String.t() | atom(),
        "versionToken" => String.t() | atom()
      }

  """
  @type create_table_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_migration_overview() :: %{
        "maintenanceSettings" => maintenance_settings(),
        "migrationPolicies" => migration_policies()
      }

  """
  @type data_migration_overview() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_migration_settings() :: %{
        "maintenanceSettings" => maintenance_settings(),
        "migrationPolicies" => migration_policies()
      }

  """
  @type data_migration_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_namespace_request() :: %{}

  """
  @type delete_namespace_request() :: %{}

  @typedoc """

  ## Example:

      delete_storage_lens_configuration_request() :: %{}

  """
  @type delete_storage_lens_configuration_request() :: %{}

  @typedoc """

  ## Example:

      delete_table_bucket_encryption_request() :: %{}

  """
  @type delete_table_bucket_encryption_request() :: %{}

  @typedoc """

  ## Example:

      delete_table_bucket_metrics_configuration_request() :: %{}

  """
  @type delete_table_bucket_metrics_configuration_request() :: %{}

  @typedoc """

  ## Example:

      delete_table_bucket_policy_request() :: %{}

  """
  @type delete_table_bucket_policy_request() :: %{}

  @typedoc """

  ## Example:

      delete_table_bucket_replication_request() :: %{
        optional("versionToken") => String.t() | atom(),
        required("tableBucketARN") => String.t() | atom()
      }

  """
  @type delete_table_bucket_replication_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_table_bucket_request() :: %{}

  """
  @type delete_table_bucket_request() :: %{}

  @typedoc """

  ## Example:

      delete_table_policy_request() :: %{}

  """
  @type delete_table_policy_request() :: %{}

  @typedoc """

  ## Example:

      delete_table_replication_request() :: %{
        required("tableArn") => String.t() | atom(),
        required("versionToken") => [String.t() | atom()]
      }

  """
  @type delete_table_replication_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_table_request() :: %{
        optional("versionToken") => String.t() | atom()
      }

  """
  @type delete_table_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      destination_table() :: %{
        "encryptionConfiguration" => encryption_configuration(),
        "icebergSortOrder" => iceberg_sort_order(),
        "name" => String.t() | atom(),
        "namespace" => String.t() | atom(),
        "properties" => migration_table_properties(),
        "schema" => iceberg_schema_v2(),
        "storageClassConfiguration" => storage_class_configuration(),
        "tableBucketARN" => String.t() | atom(),
        "tags" => map()
      }

  """
  @type destination_table() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disassociate_table_replication_request() :: %{
        required("tableArn") => String.t() | atom()
      }

  """
  @type disassociate_table_replication_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disassociate_table_replication_response() :: %{}

  """
  @type disassociate_table_replication_response() :: %{}

  @typedoc """

  ## Example:

      encryption_configuration() :: %{
        "kmsKeyArn" => [String.t() | atom()],
        "sseAlgorithm" => list(any())
      }

  """
  @type encryption_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      forbidden_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type forbidden_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_channel_request() :: %{
        optional("channelId") => String.t() | atom(),
        required("tableARN") => String.t() | atom()
      }

  """
  @type get_channel_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_channel_response() :: %{
        "approximateNumberOfBufferedRows" => [float()],
        "errorCode" => list(any()),
        "errorMessage" => [String.t() | atom()],
        "state" => list(any())
      }

  """
  @type get_channel_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_namespace_request() :: %{}

  """
  @type get_namespace_request() :: %{}

  @typedoc """

  ## Example:

      get_namespace_response() :: %{
        "createdAt" => [non_neg_integer()],
        "createdBy" => String.t() | atom(),
        "namespace" => list(String.t() | atom()),
        "namespaceId" => String.t() | atom(),
        "ownerAccountId" => String.t() | atom(),
        "tableBucketId" => String.t() | atom()
      }

  """
  @type get_namespace_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_storage_lens_configuration_request() :: %{}

  """
  @type get_storage_lens_configuration_request() :: %{}

  @typedoc """

  ## Example:

      get_storage_lens_configuration_response() :: %{
        "storageLensConfiguration" => storage_lens_configuration()
      }

  """
  @type get_storage_lens_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_bucket_encryption_request() :: %{}

  """
  @type get_table_bucket_encryption_request() :: %{}

  @typedoc """

  ## Example:

      get_table_bucket_encryption_response() :: %{
        "encryptionConfiguration" => encryption_configuration()
      }

  """
  @type get_table_bucket_encryption_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_bucket_logging_request() :: %{}

  """
  @type get_table_bucket_logging_request() :: %{}

  @typedoc """

  ## Example:

      get_table_bucket_logging_response() :: %{
        "tableBucketLoggingStatus" => table_bucket_logging_status()
      }

  """
  @type get_table_bucket_logging_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_bucket_maintenance_configuration_request() :: %{}

  """
  @type get_table_bucket_maintenance_configuration_request() :: %{}

  @typedoc """

  ## Example:

      get_table_bucket_maintenance_configuration_response() :: %{
        "configuration" => map(),
        "tableBucketARN" => String.t() | atom()
      }

  """
  @type get_table_bucket_maintenance_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_bucket_metrics_configuration_request() :: %{}

  """
  @type get_table_bucket_metrics_configuration_request() :: %{}

  @typedoc """

  ## Example:

      get_table_bucket_metrics_configuration_response() :: %{
        "id" => [String.t() | atom()],
        "tableBucketARN" => String.t() | atom()
      }

  """
  @type get_table_bucket_metrics_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_bucket_policy_request() :: %{}

  """
  @type get_table_bucket_policy_request() :: %{}

  @typedoc """

  ## Example:

      get_table_bucket_policy_response() :: %{
        "resourcePolicy" => String.t() | atom()
      }

  """
  @type get_table_bucket_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_bucket_replication_request() :: %{
        required("tableBucketARN") => String.t() | atom()
      }

  """
  @type get_table_bucket_replication_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_bucket_replication_response() :: %{
        "configuration" => table_bucket_replication_configuration(),
        "versionToken" => String.t() | atom()
      }

  """
  @type get_table_bucket_replication_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_bucket_request() :: %{}

  """
  @type get_table_bucket_request() :: %{}

  @typedoc """

  ## Example:

      get_table_bucket_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "name" => String.t() | atom(),
        "ownerAccountId" => String.t() | atom(),
        "tableBucketId" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type get_table_bucket_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_bucket_storage_class_request() :: %{}

  """
  @type get_table_bucket_storage_class_request() :: %{}

  @typedoc """

  ## Example:

      get_table_bucket_storage_class_response() :: %{
        "storageClassConfiguration" => storage_class_configuration()
      }

  """
  @type get_table_bucket_storage_class_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_encryption_request() :: %{}

  """
  @type get_table_encryption_request() :: %{}

  @typedoc """

  ## Example:

      get_table_encryption_response() :: %{
        "encryptionConfiguration" => encryption_configuration()
      }

  """
  @type get_table_encryption_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_maintenance_configuration_request() :: %{}

  """
  @type get_table_maintenance_configuration_request() :: %{}

  @typedoc """

  ## Example:

      get_table_maintenance_configuration_response() :: %{
        "configuration" => map(),
        "tableARN" => String.t() | atom()
      }

  """
  @type get_table_maintenance_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_maintenance_job_status_request() :: %{}

  """
  @type get_table_maintenance_job_status_request() :: %{}

  @typedoc """

  ## Example:

      get_table_maintenance_job_status_response() :: %{
        "status" => map(),
        "tableARN" => String.t() | atom()
      }

  """
  @type get_table_maintenance_job_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_metadata_location_request() :: %{}

  """
  @type get_table_metadata_location_request() :: %{}

  @typedoc """

  ## Example:

      get_table_metadata_location_response() :: %{
        "metadataLocation" => String.t() | atom(),
        "versionToken" => String.t() | atom(),
        "warehouseLocation" => String.t() | atom()
      }

  """
  @type get_table_metadata_location_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_migration_request() :: %{
        optional("migrationId") => String.t() | atom(),
        optional("tableARN") => String.t() | atom()
      }

  """
  @type get_table_migration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_migration_response() :: %{
        "createdAt" => [non_neg_integer()],
        "dataMigration" => data_migration_overview(),
        "failureReason" => migration_failure_reason(),
        "hasValidPlan" => [boolean()],
        "migrationId" => String.t() | atom(),
        "migrationOutput" => migration_output_overview(),
        "migrationStats" => migration_stats(),
        "name" => String.t() | atom(),
        "namespace" => String.t() | atom(),
        "planningStats" => planning_stats(),
        "reviewMigrationPlan" => [boolean()],
        "roleARN" => String.t() | atom(),
        "source" => list(),
        "sourceType" => list(any()),
        "state" => list(any()),
        "stateUpdatedAt" => [non_neg_integer()],
        "tableARN" => String.t() | atom(),
        "tableBucketARN" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type get_table_migration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_policy_request() :: %{}

  """
  @type get_table_policy_request() :: %{}

  @typedoc """

  ## Example:

      get_table_policy_response() :: %{
        "resourcePolicy" => String.t() | atom()
      }

  """
  @type get_table_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_record_expiration_configuration_request() :: %{
        required("tableArn") => String.t() | atom()
      }

  """
  @type get_table_record_expiration_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_record_expiration_configuration_response() :: %{
        "configuration" => table_record_expiration_configuration_value()
      }

  """
  @type get_table_record_expiration_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_record_expiration_job_status_request() :: %{
        required("tableArn") => String.t() | atom()
      }

  """
  @type get_table_record_expiration_job_status_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_record_expiration_job_status_response() :: %{
        "failureMessage" => [String.t() | atom()],
        "lastRunTimestamp" => [non_neg_integer()],
        "metrics" => table_record_expiration_job_metrics(),
        "status" => list(any())
      }

  """
  @type get_table_record_expiration_job_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_replication_request() :: %{
        required("tableArn") => String.t() | atom()
      }

  """
  @type get_table_replication_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_replication_response() :: %{
        "configuration" => table_replication_configuration(),
        "versionToken" => [String.t() | atom()]
      }

  """
  @type get_table_replication_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_replication_status_request() :: %{
        required("tableArn") => String.t() | atom()
      }

  """
  @type get_table_replication_status_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_replication_status_response() :: %{
        "destinations" => list(replication_destination_status_model()),
        "sourceTableArn" => String.t() | atom()
      }

  """
  @type get_table_replication_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_request() :: %{
        optional("name") => String.t() | atom(),
        optional("namespace") => String.t() | atom(),
        optional("tableArn") => String.t() | atom(),
        optional("tableBucketARN") => String.t() | atom()
      }

  """
  @type get_table_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_response() :: %{
        "createdAt" => [non_neg_integer()],
        "createdBy" => String.t() | atom(),
        "format" => list(any()),
        "managedByService" => [String.t() | atom()],
        "managedTableInformation" => managed_table_information(),
        "metadataLocation" => String.t() | atom(),
        "modifiedAt" => [non_neg_integer()],
        "modifiedBy" => String.t() | atom(),
        "name" => String.t() | atom(),
        "namespace" => list(String.t() | atom()),
        "namespaceId" => String.t() | atom(),
        "ownerAccountId" => String.t() | atom(),
        "tableARN" => String.t() | atom(),
        "tableBucketId" => String.t() | atom(),
        "type" => list(any()),
        "versionToken" => String.t() | atom(),
        "warehouseLocation" => String.t() | atom()
      }

  """
  @type get_table_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_storage_class_request() :: %{}

  """
  @type get_table_storage_class_request() :: %{}

  @typedoc """

  ## Example:

      get_table_storage_class_response() :: %{
        "storageClassConfiguration" => storage_class_configuration()
      }

  """
  @type get_table_storage_class_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      glue_table_source() :: %{
        "catalogId" => [String.t() | atom()],
        "databaseName" => [String.t() | atom()],
        "tableName" => [String.t() | atom()]
      }

  """
  @type glue_table_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iceberg_compaction_settings() :: %{
        "strategy" => list(any()),
        "targetFileSizeMB" => integer()
      }

  """
  @type iceberg_compaction_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iceberg_metadata() :: %{
        "partitionSpec" => iceberg_partition_spec(),
        "properties" => map(),
        "schema" => iceberg_schema(),
        "schemaV2" => iceberg_schema_v2(),
        "writeOrder" => iceberg_sort_order()
      }

  """
  @type iceberg_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iceberg_partition_field() :: %{
        "fieldId" => [integer()],
        "name" => [String.t() | atom()],
        "sourceId" => [integer()],
        "transform" => [String.t() | atom()]
      }

  """
  @type iceberg_partition_field() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iceberg_partition_spec() :: %{
        "fields" => list(iceberg_partition_field()),
        "specId" => [integer()]
      }

  """
  @type iceberg_partition_spec() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iceberg_schema() :: %{
        "fields" => list(schema_field())
      }

  """
  @type iceberg_schema() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iceberg_schema_v2() :: %{
        "fields" => list(schema_v2_field()),
        "identifierFieldIds" => list([integer()]()),
        "schemaId" => [integer()],
        "type" => list(any())
      }

  """
  @type iceberg_schema_v2() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iceberg_snapshot_management_settings() :: %{
        "maxSnapshotAgeHours" => integer(),
        "minSnapshotsToKeep" => integer()
      }

  """
  @type iceberg_snapshot_management_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iceberg_sort_field() :: %{
        "direction" => list(any()),
        "nullOrder" => list(any()),
        "sourceId" => [integer()],
        "transform" => [String.t() | atom()]
      }

  """
  @type iceberg_sort_field() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iceberg_sort_order() :: %{
        "fields" => list(iceberg_sort_field()),
        "orderId" => [integer()]
      }

  """
  @type iceberg_sort_order() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iceberg_unreferenced_file_removal_settings() :: %{
        "nonCurrentDays" => integer(),
        "unreferencedDays" => integer()
      }

  """
  @type iceberg_unreferenced_file_removal_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_error_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type internal_server_error_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      last_successful_replicated_update() :: %{
        "metadataLocation" => String.t() | atom(),
        "timestamp" => [non_neg_integer()]
      }

  """
  @type last_successful_replicated_update() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_namespaces_request() :: %{
        optional("continuationToken") => String.t() | atom(),
        optional("maxNamespaces") => integer(),
        optional("prefix") => [String.t() | atom()]
      }

  """
  @type list_namespaces_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_namespaces_response() :: %{
        "continuationToken" => String.t() | atom(),
        "namespaces" => list(namespace_summary())
      }

  """
  @type list_namespaces_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_storage_lens_configurations_request() :: %{
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_storage_lens_configurations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_storage_lens_configurations_response() :: %{
        "nextToken" => String.t() | atom(),
        "storageLensConfigurations" => list(storage_lens_configuration_summary())
      }

  """
  @type list_storage_lens_configurations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_table_buckets_request() :: %{
        optional("continuationToken") => String.t() | atom(),
        optional("maxBuckets") => integer(),
        optional("prefix") => [String.t() | atom()],
        optional("type") => list(any())
      }

  """
  @type list_table_buckets_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_table_buckets_response() :: %{
        "continuationToken" => String.t() | atom(),
        "tableBuckets" => list(table_bucket_summary())
      }

  """
  @type list_table_buckets_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_table_migrations_request() :: %{
        optional("hasValidPlan") => [boolean()],
        optional("maxResults") => integer(),
        optional("name") => String.t() | atom(),
        optional("namespace") => String.t() | atom(),
        optional("nextToken") => String.t() | atom(),
        optional("state") => list(any()),
        optional("tableARN") => String.t() | atom(),
        optional("tableBucketARN") => String.t() | atom()
      }

  """
  @type list_table_migrations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_table_migrations_response() :: %{
        "migrations" => list(migration_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_table_migrations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tables_request() :: %{
        optional("continuationToken") => String.t() | atom(),
        optional("maxTables") => integer(),
        optional("namespace") => String.t() | atom(),
        optional("prefix") => [String.t() | atom()]
      }

  """
  @type list_tables_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tables_response() :: %{
        "continuationToken" => String.t() | atom(),
        "tables" => list(table_summary())
      }

  """
  @type list_tables_response() :: %{(String.t() | atom()) => any()}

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

      logging_enabled() :: %{
        "targetBucket" => String.t() | atom(),
        "targetObjectKeyFormat" => target_object_key_format(),
        "targetPrefix" => String.t() | atom()
      }

  """
  @type logging_enabled() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      maintenance_settings() :: %{
        "icebergCompaction" => migration_compaction_settings(),
        "icebergSnapshotManagement" => migration_snapshot_management_settings()
      }

  """
  @type maintenance_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      managed_table_information() :: %{
        "replicationInformation" => replication_information()
      }

  """
  @type managed_table_information() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      method_not_allowed_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type method_not_allowed_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_compaction_settings() :: %{
        "strategy" => list(any()),
        "targetFileSizeMB" => integer()
      }

  """
  @type migration_compaction_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_failure_reason() :: %{
        "code" => list(any()),
        "detail" => String.t() | atom()
      }

  """
  @type migration_failure_reason() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_output_configuration() :: %{
        "bucket" => String.t() | atom(),
        "prefixes" => migration_report_prefixes()
      }

  """
  @type migration_output_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_output_overview() :: %{
        "bucket" => String.t() | atom(),
        "objectCompatibilityReport" => report_overview(),
        "objectMigrationReport" => report_overview(),
        "tableCompatibilityReport" => report_overview()
      }

  """
  @type migration_output_overview() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_policies() :: %{
        "incompatibleValuesPolicy" => list(any()),
        "unmatchedSourceFieldsPolicy" => list(any())
      }

  """
  @type migration_policies() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_report_prefixes() :: %{
        "objectCompatibilityReport" => String.t() | atom(),
        "objectMigrationReport" => String.t() | atom(),
        "tableCompatibilityReport" => String.t() | atom()
      }

  """
  @type migration_report_prefixes() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_snapshot_management_settings() :: %{
        "maxSnapshotAgeHours" => integer(),
        "minSnapshotsToKeep" => integer()
      }

  """
  @type migration_snapshot_management_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_stats() :: %{
        "objectsFailedMigration" => [float()],
        "objectsMigrated" => [float()],
        "objectsPendingMigration" => [float()]
      }

  """
  @type migration_stats() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_summary() :: %{
        "createdAt" => [non_neg_integer()],
        "hasValidPlan" => [boolean()],
        "migrationId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "namespace" => String.t() | atom(),
        "state" => list(any()),
        "stateUpdatedAt" => [non_neg_integer()],
        "tableARN" => String.t() | atom(),
        "tableBucketARN" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type migration_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      migration_table_properties() :: %{
        "compressionCodec" => list(any()),
        "dictionaryEncoding" => [boolean()],
        "icebergFormatVersion" => [integer()],
        "writeFormat" => list(any())
      }

  """
  @type migration_table_properties() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      namespace_summary() :: %{
        "createdAt" => [non_neg_integer()],
        "createdBy" => String.t() | atom(),
        "namespace" => list(String.t() | atom()),
        "namespaceId" => String.t() | atom(),
        "ownerAccountId" => String.t() | atom(),
        "tableBucketId" => String.t() | atom()
      }

  """
  @type namespace_summary() :: %{(String.t() | atom()) => any()}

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

      planning_stats() :: %{
        "objectsPlanned" => [float()],
        "objectsScanned" => [float()],
        "partitionCount" => [float()]
      }

  """
  @type planning_stats() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_rows_request() :: %{
        optional("channelId") => String.t() | atom(),
        optional("checksumAlgorithm") => list(any()),
        required("payload") => [binary()],
        required("payloadFormat") => list(any()),
        required("tableARN") => String.t() | atom()
      }

  """
  @type put_rows_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_rows_response() :: %{
        "acceptedRows" => [float()]
      }

  """
  @type put_rows_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_storage_lens_configuration_request() :: %{
        optional("tags") => map(),
        required("storageLensConfiguration") => storage_lens_configuration()
      }

  """
  @type put_storage_lens_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_storage_lens_configuration_response() :: %{
        "arn" => String.t() | atom()
      }

  """
  @type put_storage_lens_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_table_bucket_encryption_request() :: %{
        required("encryptionConfiguration") => encryption_configuration()
      }

  """
  @type put_table_bucket_encryption_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_table_bucket_logging_request() :: %{
        required("tableBucketLoggingStatus") => table_bucket_logging_status()
      }

  """
  @type put_table_bucket_logging_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_table_bucket_maintenance_configuration_request() :: %{
        required("value") => table_bucket_maintenance_configuration_value()
      }

  """
  @type put_table_bucket_maintenance_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_table_bucket_metrics_configuration_request() :: %{}

  """
  @type put_table_bucket_metrics_configuration_request() :: %{}

  @typedoc """

  ## Example:

      put_table_bucket_policy_request() :: %{
        required("resourcePolicy") => String.t() | atom()
      }

  """
  @type put_table_bucket_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_table_bucket_replication_request() :: %{
        optional("versionToken") => String.t() | atom(),
        required("configuration") => table_bucket_replication_configuration(),
        required("tableBucketARN") => String.t() | atom()
      }

  """
  @type put_table_bucket_replication_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_table_bucket_replication_response() :: %{
        "status" => [String.t() | atom()],
        "versionToken" => String.t() | atom()
      }

  """
  @type put_table_bucket_replication_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_table_bucket_storage_class_request() :: %{
        required("storageClassConfiguration") => storage_class_configuration()
      }

  """
  @type put_table_bucket_storage_class_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_table_maintenance_configuration_request() :: %{
        required("value") => table_maintenance_configuration_value()
      }

  """
  @type put_table_maintenance_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_table_policy_request() :: %{
        required("resourcePolicy") => String.t() | atom()
      }

  """
  @type put_table_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_table_record_expiration_configuration_request() :: %{
        required("tableArn") => String.t() | atom(),
        required("value") => table_record_expiration_configuration_value()
      }

  """
  @type put_table_record_expiration_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_table_replication_request() :: %{
        optional("versionToken") => [String.t() | atom()],
        required("configuration") => table_replication_configuration(),
        required("tableArn") => String.t() | atom()
      }

  """
  @type put_table_replication_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_table_replication_response() :: %{
        "status" => [String.t() | atom()],
        "versionToken" => [String.t() | atom()]
      }

  """
  @type put_table_replication_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rename_table_request() :: %{
        optional("newName") => String.t() | atom(),
        optional("newNamespaceName") => String.t() | atom(),
        optional("versionToken") => String.t() | atom()
      }

  """
  @type rename_table_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      replication_destination() :: %{
        "destinationTableBucketARN" => String.t() | atom(),
        "metrics" => replication_metrics()
      }

  """
  @type replication_destination() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      replication_destination_status_model() :: %{
        "destinationTableArn" => String.t() | atom(),
        "destinationTableBucketArn" => String.t() | atom(),
        "failureMessage" => [String.t() | atom()],
        "lastSuccessfulReplicatedUpdate" => last_successful_replicated_update(),
        "replicationStatus" => list(any())
      }

  """
  @type replication_destination_status_model() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      replication_information() :: %{
        "sourceTableARN" => String.t() | atom()
      }

  """
  @type replication_information() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      replication_metrics() :: %{
        "status" => list(any())
      }

  """
  @type replication_metrics() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      report_overview() :: %{
        "checksumCRC64NVME" => String.t() | atom(),
        "invalidFindings" => map(),
        "key" => String.t() | atom(),
        "prefix" => String.t() | atom()
      }

  """
  @type report_overview() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_bucket_destination() :: %{
        "accountId" => String.t() | atom(),
        "arn" => String.t() | atom(),
        "encryption" => encryption_configuration(),
        "format" => list(any()),
        "outputSchemaVersion" => list(any()),
        "prefix" => [String.t() | atom()]
      }

  """
  @type s3_bucket_destination() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      schema_field() :: %{
        "id" => [integer()],
        "name" => [String.t() | atom()],
        "required" => [boolean()],
        "type" => [String.t() | atom()]
      }

  """
  @type schema_field() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      schema_v2_field() :: %{
        "doc" => [String.t() | atom()],
        "id" => [integer()],
        "name" => [String.t() | atom()],
        "required" => [boolean()],
        "type" => [any()]
      }

  """
  @type schema_v2_field() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_unavailable_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type service_unavailable_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_table_migration_request() :: %{
        optional("dataMigration") => data_migration_settings(),
        optional("reviewMigrationPlan") => [boolean()],
        required("destinationTable") => destination_table(),
        required("migrationOutput") => migration_output_configuration(),
        required("roleARN") => String.t() | atom(),
        required("source") => list(),
        required("sourceType") => list(any())
      }

  """
  @type start_table_migration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_table_migration_response() :: %{
        "migrationId" => String.t() | atom(),
        "state" => list(any())
      }

  """
  @type start_table_migration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_class_configuration() :: %{
        "storageClass" => list(any())
      }

  """
  @type storage_class_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_lens_aws_org() :: %{
        "arn" => String.t() | atom()
      }

  """
  @type storage_lens_aws_org() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_lens_configuration() :: %{
        "advancedMetricsCategories" => list(list(any())()),
        "awsOrg" => storage_lens_aws_org(),
        "dataExport" => storage_lens_data_export(),
        "exclude" => storage_lens_scope(),
        "id" => String.t() | atom(),
        "include" => storage_lens_scope(),
        "isEnabled" => [boolean()],
        "storageLensArn" => String.t() | atom()
      }

  """
  @type storage_lens_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_lens_configuration_item() :: %{
        "isEnabled" => [boolean()]
      }

  """
  @type storage_lens_configuration_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_lens_configuration_summary() :: %{
        "homeRegion" => String.t() | atom(),
        "id" => String.t() | atom(),
        "isEnabled" => [boolean()],
        "storageLensArn" => String.t() | atom()
      }

  """
  @type storage_lens_configuration_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_lens_data_export() :: %{
        "cloudWatchMetrics" => storage_lens_configuration_item(),
        "s3BucketDestination" => s3_bucket_destination(),
        "storageLensTableDestination" => storage_lens_table_destination()
      }

  """
  @type storage_lens_data_export() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_lens_scope() :: %{
        "regions" => list(String.t() | atom()),
        "tableBuckets" => list(String.t() | atom())
      }

  """
  @type storage_lens_scope() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_lens_table_destination() :: %{
        "encryption" => encryption_configuration(),
        "isEnabled" => [boolean()]
      }

  """
  @type storage_lens_table_destination() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sync_table_migration_request() :: %{
        optional("reviewMigrationPlan") => [boolean()],
        required("migrationOutput") => migration_output_configuration(),
        required("roleARN") => String.t() | atom(),
        required("tableARN") => String.t() | atom()
      }

  """
  @type sync_table_migration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sync_table_migration_response() :: %{
        "migrationId" => String.t() | atom(),
        "state" => list(any())
      }

  """
  @type sync_table_migration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_bucket_logging_status() :: %{
        "loggingEnabled" => logging_enabled()
      }

  """
  @type table_bucket_logging_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_bucket_maintenance_configuration_value() :: %{
        "settings" => list(),
        "status" => list(any())
      }

  """
  @type table_bucket_maintenance_configuration_value() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_bucket_replication_configuration() :: %{
        "role" => String.t() | atom(),
        "rules" => list(table_bucket_replication_rule())
      }

  """
  @type table_bucket_replication_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_bucket_replication_rule() :: %{
        "destinations" => list(replication_destination())
      }

  """
  @type table_bucket_replication_rule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_bucket_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => [non_neg_integer()],
        "name" => String.t() | atom(),
        "ownerAccountId" => String.t() | atom(),
        "tableBucketId" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type table_bucket_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_maintenance_configuration_value() :: %{
        "settings" => list(),
        "status" => list(any())
      }

  """
  @type table_maintenance_configuration_value() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_maintenance_job_status_value() :: %{
        "failureMessage" => [String.t() | atom()],
        "lastRunTimestamp" => [non_neg_integer()],
        "status" => list(any())
      }

  """
  @type table_maintenance_job_status_value() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_record_expiration_configuration_value() :: %{
        "settings" => table_record_expiration_settings(),
        "status" => list(any())
      }

  """
  @type table_record_expiration_configuration_value() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_record_expiration_job_metrics() :: %{
        "deletedDataFiles" => [float()],
        "deletedRecords" => [float()],
        "removedFilesSize" => [float()]
      }

  """
  @type table_record_expiration_job_metrics() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_record_expiration_settings() :: %{
        "days" => integer()
      }

  """
  @type table_record_expiration_settings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_replication_configuration() :: %{
        "role" => String.t() | atom(),
        "rules" => list(table_replication_rule())
      }

  """
  @type table_replication_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_replication_rule() :: %{
        "destinations" => list(replication_destination())
      }

  """
  @type table_replication_rule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_summary() :: %{
        "createdAt" => [non_neg_integer()],
        "managedByService" => [String.t() | atom()],
        "modifiedAt" => [non_neg_integer()],
        "name" => String.t() | atom(),
        "namespace" => list(String.t() | atom()),
        "namespaceId" => String.t() | atom(),
        "tableARN" => String.t() | atom(),
        "tableBucketId" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type table_summary() :: %{(String.t() | atom()) => any()}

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

      target_object_key_format() :: %{
        "partitionedPrefix" => partitioned_prefix()
      }

  """
  @type target_object_key_format() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      too_many_requests_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type too_many_requests_exception() :: %{(String.t() | atom()) => any()}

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

      update_table_metadata_location_request() :: %{
        required("metadataLocation") => String.t() | atom(),
        required("versionToken") => String.t() | atom()
      }

  """
  @type update_table_metadata_location_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_table_metadata_location_response() :: %{
        "metadataLocation" => String.t() | atom(),
        "name" => String.t() | atom(),
        "namespace" => list(String.t() | atom()),
        "tableARN" => String.t() | atom(),
        "versionToken" => String.t() | atom()
      }

  """
  @type update_table_metadata_location_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_table_migration_request() :: %{
        optional("migrationId") => String.t() | atom(),
        optional("tableARN") => String.t() | atom(),
        optional("updateDescription") => [String.t() | atom()],
        required("requestedState") => list(any())
      }

  """
  @type update_table_migration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_table_migration_response() :: %{
        "migrationId" => String.t() | atom(),
        "state" => list(any()),
        "tableARN" => String.t() | atom()
      }

  """
  @type update_table_migration_response() :: %{(String.t() | atom()) => any()}

  @type complete_table_migration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type create_namespace_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type create_table_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type create_table_bucket_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type delete_namespace_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type delete_storage_lens_configuration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type delete_table_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type delete_table_bucket_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type delete_table_bucket_encryption_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type delete_table_bucket_metrics_configuration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type delete_table_bucket_policy_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type delete_table_bucket_replication_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type delete_table_policy_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type delete_table_replication_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type disassociate_table_replication_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_channel_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_namespace_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_storage_lens_configuration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_table_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_table_bucket_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_table_bucket_encryption_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_table_bucket_logging_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type get_table_bucket_maintenance_configuration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type get_table_bucket_metrics_configuration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type get_table_bucket_policy_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type get_table_bucket_replication_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_table_bucket_storage_class_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_table_encryption_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_table_maintenance_configuration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type get_table_maintenance_job_status_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type get_table_metadata_location_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type get_table_migration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_table_policy_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type get_table_record_expiration_configuration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | method_not_allowed_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()

  @type get_table_record_expiration_job_status_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | method_not_allowed_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()

  @type get_table_replication_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type get_table_replication_status_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type get_table_storage_class_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type list_namespaces_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type list_storage_lens_configurations_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type list_table_buckets_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type list_table_migrations_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type list_tables_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type list_tags_for_resource_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type put_rows_errors() ::
          too_many_requests_exception()
          | service_unavailable_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type put_storage_lens_configuration_errors() ::
          too_many_requests_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type put_table_bucket_encryption_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type put_table_bucket_logging_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type put_table_bucket_maintenance_configuration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type put_table_bucket_metrics_configuration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type put_table_bucket_policy_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type put_table_bucket_replication_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type put_table_bucket_storage_class_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type put_table_maintenance_configuration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type put_table_policy_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type put_table_record_expiration_configuration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | method_not_allowed_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | bad_request_exception()

  @type put_table_replication_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type rename_table_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type start_table_migration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type sync_table_migration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  @type tag_resource_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type untag_resource_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type update_table_metadata_location_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()

  @type update_table_migration_errors() ::
          too_many_requests_exception()
          | not_found_exception()
          | internal_server_error_exception()
          | forbidden_exception()
          | conflict_exception()
          | bad_request_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2018-05-10",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "s3tables",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "S3Tables",
      signature_version: "v4",
      signing_name: "s3tables",
      target_prefix: nil
    }
  end

  @doc """
  Completes the migration of a table.

  The table's most recent migration must be in the `succeeded`, `failed` or
  `cancelled` state. After you complete the migration, you can't sync the table
  again, and you can write to and maintain the table as you do any other table:
  compaction starts, and unreferenced file removal follows the table bucket's
  configuration. You can't undo this operation. Calling it again for the same
  table returns a `ConflictException`.

  ## Definitions

  ### Permissions

     You must have the `s3tables:CompleteTableMigration` permission to
  use this operation.
  """
  @spec complete_table_migration(map(), complete_table_migration_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, complete_table_migration_errors()}
  def complete_table_migration(%Client{} = client, input, options \\ []) do
    url_path = "/complete-table-migration"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"tableARN", "tableARN"}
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
      204
    )
  end

  @doc """
  Creates a namespace.

  A namespace is a logical grouping of tables within your table bucket, which you
  can use to organize tables. For more information, see [Create a namespace](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-namespace-create.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:CreateNamespace` permission to use this operation.
  """
  @spec create_namespace(map(), String.t() | atom(), create_namespace_request(), list()) ::
          {:ok, create_namespace_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_namespace_errors()}
  def create_namespace(%Client{} = client, table_bucket_arn, input, options \\ []) do
    url_path = "/namespaces/#{AWS.Util.encode_uri(table_bucket_arn)}"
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
  Creates a new table associated with the given namespace in a table bucket.

  For more information, see [Creating an Amazon S3 table](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-create.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

     You must have the `s3tables:CreateTable` permission to use this
  operation.

     If you use this operation with the optional `metadata` request
  parameter you must have the `s3tables:PutTableData` permission.

     If you use this operation with the optional
  `encryptionConfiguration` request parameter you must have the
  `s3tables:PutTableEncryption` permission.

     If you use this operation with the `storageClassConfiguration`
  request parameter, you must have the `s3tables:PutTableStorageClass` permission.

     To create a table with tags, you must have the
  `s3tables:TagResource` permission in addition to `s3tables:CreateTable`
  permission.

  Additionally, If you choose SSE-KMS encryption you must grant the S3 Tables
  maintenance principal access to your KMS key. For more information, see
  [Permissions requirements for S3 Tables SSE-KMS encryption](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html).
  """
  @spec create_table(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          create_table_request(),
          list()
        ) ::
          {:ok, create_table_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_table_errors()}
  def create_table(%Client{} = client, namespace, table_bucket_arn, input, options \\ []) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}"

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
  Creates a table bucket.

  For more information, see [Creating a table bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets-create.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

     You must have the `s3tables:CreateTableBucket` permission to use
  this operation.

     If you use this operation with the optional
  `encryptionConfiguration` parameter you must have the
  `s3tables:PutTableBucketEncryption` permission.

     If you use this operation with the `storageClassConfiguration`
  request parameter, you must have the `s3tables:PutTableBucketStorageClass`
  permission.

     To create a table bucket with tags, you must have the
  `s3tables:TagResource` permission in addition to `s3tables:CreateTableBucket`
  permission.
  """
  @spec create_table_bucket(map(), create_table_bucket_request(), list()) ::
          {:ok, create_table_bucket_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_table_bucket_errors()}
  def create_table_bucket(%Client{} = client, input, options \\ []) do
    url_path = "/buckets"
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
  Deletes a namespace.

  For more information, see [Delete a namespace](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-namespace-delete.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:DeleteNamespace` permission to use this operation.
  """
  @spec delete_namespace(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_namespace_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_namespace_errors()}
  def delete_namespace(%Client{} = client, namespace, table_bucket_arn, input, options \\ []) do
    url_path =
      "/namespaces/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}"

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
  Deletes an Amazon S3 Storage Lens for Tables configuration.

  Send the request to the configuration's home Region. For more information, see
  [Gaining visibility into your S3 Tables storage activity and usage with Amazon S3 Storage Lens for
  Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:DeleteStorageLensConfiguration` permission to use
  this operation. For more information, see [Setting Amazon S3 Storage Lens for Tables
  permissions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-permissions.html)
  in the *Amazon Simple Storage Service User Guide*.
  """
  @spec delete_storage_lens_configuration(
          map(),
          String.t() | atom(),
          delete_storage_lens_configuration_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_storage_lens_configuration_errors()}
  def delete_storage_lens_configuration(%Client{} = client, storage_lens_id, input, options \\ []) do
    url_path = "/storagelens/#{AWS.Util.encode_uri(storage_lens_id)}"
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
  Deletes a table.

  For more information, see [Deleting an Amazon S3 table](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-delete.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:DeleteTable` permission to use this operation.
  """
  @spec delete_table(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          delete_table_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_table_errors()}
  def delete_table(%Client{} = client, name, namespace, table_bucket_arn, input, options \\ []) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}/#{AWS.Util.encode_uri(name)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"versionToken", "versionToken"}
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
  Deletes a table bucket.

  For more information, see [Deleting a table bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets-delete.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:DeleteTableBucket` permission to use this operation.
  """
  @spec delete_table_bucket(map(), String.t() | atom(), delete_table_bucket_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_table_bucket_errors()}
  def delete_table_bucket(%Client{} = client, table_bucket_arn, input, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}"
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
  Deletes the encryption configuration for a table bucket.

  ## Definitions

  ### Permissions

  You must have the `s3tables:DeleteTableBucketEncryption` permission to use this
  operation.
  """
  @spec delete_table_bucket_encryption(
          map(),
          String.t() | atom(),
          delete_table_bucket_encryption_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_table_bucket_encryption_errors()}
  def delete_table_bucket_encryption(%Client{} = client, table_bucket_arn, input, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/encryption"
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
  Deletes the metrics configuration for a table bucket.

  ## Definitions

  ### Permissions

  You must have the `s3tables:DeleteTableBucketMetricsConfiguration` permission to
  use this operation.
  """
  @spec delete_table_bucket_metrics_configuration(
          map(),
          String.t() | atom(),
          delete_table_bucket_metrics_configuration_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_table_bucket_metrics_configuration_errors()}
  def delete_table_bucket_metrics_configuration(
        %Client{} = client,
        table_bucket_arn,
        input,
        options \\ []
      ) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/metrics"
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
  Deletes a table bucket policy.

  For more information, see [Deleting a table bucket policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-bucket-policy.html#table-bucket-policy-delete)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:DeleteTableBucketPolicy` permission to use this
  operation.
  """
  @spec delete_table_bucket_policy(
          map(),
          String.t() | atom(),
          delete_table_bucket_policy_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_table_bucket_policy_errors()}
  def delete_table_bucket_policy(%Client{} = client, table_bucket_arn, input, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/policy"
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
  Deletes the replication configuration for a table bucket.

  After deletion, new table updates will no longer be replicated to destination
  buckets, though existing replicated tables will remain in destination buckets.

  ## Definitions

  ### Permissions

  You must have the `s3tables:DeleteTableBucketReplication` permission to use this
  operation.
  """
  @spec delete_table_bucket_replication(map(), delete_table_bucket_replication_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_table_bucket_replication_errors()}
  def delete_table_bucket_replication(%Client{} = client, input, options \\ []) do
    url_path = "/table-bucket-replication"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"tableBucketARN", "tableBucketARN"},
        {"versionToken", "versionToken"}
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
  Deletes a table policy.

  For more information, see [Deleting a table policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-table-policy.html#table-policy-delete)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:DeleteTablePolicy` permission to use this operation.
  """
  @spec delete_table_policy(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          delete_table_policy_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_table_policy_errors()}
  def delete_table_policy(
        %Client{} = client,
        name,
        namespace,
        table_bucket_arn,
        input,
        options \\ []
      ) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}/#{AWS.Util.encode_uri(name)}/policy"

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
  Deletes the replication configuration for a specific table.

  After deletion, new updates to this table will no longer be replicated to
  destination tables, though existing replicated copies will remain in destination
  buckets.

  ## Definitions

  ### Permissions

  You must have the `s3tables:DeleteTableReplication` permission to use this
  operation.
  """
  @spec delete_table_replication(map(), delete_table_replication_request(), list()) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_table_replication_errors()}
  def delete_table_replication(%Client{} = client, input, options \\ []) do
    url_path = "/table-replication"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"tableArn", "tableArn"},
        {"versionToken", "versionToken"}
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
  Disassociates a replica table from replication, making it a standalone writable
  table.

  Any in-progress replication to the table stops, and in-flight commits fail
  without being committed to the table. Disassociating a table from replication is
  permanent and can't be reversed.

  You can only disassociate a replica table. If you call this operation on a table
  that isn't a replica table, including a table that you have already
  disassociated, the request fails.

  After you disassociate a table from replication, you can write to the table as
  you do any other table. `GetTable` no longer returns `managedByService` and
  `managedTableInformation` for the table, and `ListTables` no longer returns
  `managedByService` for it. On the source table, `GetTableReplicationStatus`
  reports a failure for this destination the next time replication to it is
  attempted.

  Disassociating a table from replication doesn't change its maintenance
  configuration. Review the maintenance settings of the table, such as compaction,
  after you disassociate it.

  ## Definitions

  ### Permissions

  You must have the `s3tables:DisassociateTableReplication` permission to use this
  operation.
  """
  @spec disassociate_table_replication(map(), disassociate_table_replication_request(), list()) ::
          {:ok, disassociate_table_replication_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_table_replication_errors()}
  def disassociate_table_replication(%Client{} = client, input, options \\ []) do
    url_path = "/table-replication/disassociate"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"tableArn", "tableArn"}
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
  Gets the current state of a table's channel in Amazon S3 Tables.

  The operation returns the following information about the channel:

    * The state of the channel

    * The approximate number of rows that the channel has buffered and
  not yet committed to the table

    * An error code and a message that describe the error, if an error
  blocks commits

  The default channel is created the first time that `PutRows` writes to the
  table. Until then, `GetChannel` fails with a `NotFoundException` error.

  ## Definitions

  ### Permissions

  To use this operation, you must have the `s3tables:GetChannel` permission on the
  table.
  """
  @spec get_channel(map(), String.t() | atom() | nil, String.t() | atom(), list()) ::
          {:ok, get_channel_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_channel_errors()}
  def get_channel(%Client{} = client, channel_id \\ nil, table_arn, options \\ []) do
    url_path = "/tables/channel"
    headers = []
    query_params = []

    query_params =
      if !is_nil(channel_id) do
        [{"channelId", channel_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(table_arn) do
        [{"tableArn", table_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets details about a namespace.

  For more information, see [Table namespaces](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-namespace.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetNamespace` permission to use this operation.
  """
  @spec get_namespace(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_namespace_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_namespace_errors()}
  def get_namespace(%Client{} = client, namespace, table_bucket_arn, options \\ []) do
    url_path =
      "/namespaces/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets an Amazon S3 Storage Lens for Tables configuration.

  Send the request to the configuration's home Region. For more information, see
  [Gaining visibility into your S3 Tables storage activity and usage with Amazon S3 Storage Lens for
  Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens.html)
  in the *Amazon Simple Storage Service User Guide*. For a complete list of S3
  Storage Lens for Tables metrics, see [Amazon S3 Storage Lens for Tables metrics glossary](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-metrics-glossary.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetStorageLensConfiguration` permission to use this
  operation. For more information, see [Setting Amazon S3 Storage Lens for Tables permissions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-permissions.html)
  in the *Amazon Simple Storage Service User Guide*.
  """
  @spec get_storage_lens_configuration(map(), String.t() | atom(), list()) ::
          {:ok, get_storage_lens_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_storage_lens_configuration_errors()}
  def get_storage_lens_configuration(%Client{} = client, storage_lens_id, options \\ []) do
    url_path = "/storagelens/#{AWS.Util.encode_uri(storage_lens_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets details about a table.

  For more information, see [S3 Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-tables.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTable` permission to use this operation.
  """
  @spec get_table(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_table_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_errors()}
  def get_table(
        %Client{} = client,
        name \\ nil,
        namespace \\ nil,
        table_arn \\ nil,
        table_bucket_arn \\ nil,
        options \\ []
      ) do
    url_path = "/get-table"
    headers = []
    query_params = []

    query_params =
      if !is_nil(name) do
        [{"name", name} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(namespace) do
        [{"namespace", namespace} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(table_arn) do
        [{"tableArn", table_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(table_bucket_arn) do
        [{"tableBucketARN", table_bucket_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets details on a table bucket.

  For more information, see [Viewing details about an Amazon S3 table bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets-details.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableBucket` permission to use this operation.
  """
  @spec get_table_bucket(map(), String.t() | atom(), list()) ::
          {:ok, get_table_bucket_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_bucket_errors()}
  def get_table_bucket(%Client{} = client, table_bucket_arn, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the encryption configuration for a table bucket.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableBucketEncryption` permission to use this
  operation.
  """
  @spec get_table_bucket_encryption(map(), String.t() | atom(), list()) ::
          {:ok, get_table_bucket_encryption_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_bucket_encryption_errors()}
  def get_table_bucket_encryption(%Client{} = client, table_bucket_arn, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/encryption"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the server access logging configuration for a table bucket.

  For more information, see [Server access logging for table buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-server-logs.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableBucketLogging` permission to use this
  operation.
  """
  @spec get_table_bucket_logging(map(), String.t() | atom(), list()) ::
          {:ok, get_table_bucket_logging_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_bucket_logging_errors()}
  def get_table_bucket_logging(%Client{} = client, table_bucket_arn, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/logging"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets details about a maintenance configuration for a given table bucket.

  For more information, see [Amazon S3 table bucket maintenance](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-table-buckets-maintenance.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableBucketMaintenanceConfiguration` permission
  to use this operation.
  """
  @spec get_table_bucket_maintenance_configuration(map(), String.t() | atom(), list()) ::
          {:ok, get_table_bucket_maintenance_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_bucket_maintenance_configuration_errors()}
  def get_table_bucket_maintenance_configuration(
        %Client{} = client,
        table_bucket_arn,
        options \\ []
      ) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/maintenance"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the metrics configuration for a table bucket.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableBucketMetricsConfiguration` permission to
  use this operation.
  """
  @spec get_table_bucket_metrics_configuration(map(), String.t() | atom(), list()) ::
          {:ok, get_table_bucket_metrics_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_bucket_metrics_configuration_errors()}
  def get_table_bucket_metrics_configuration(%Client{} = client, table_bucket_arn, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/metrics"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets details about a table bucket policy.

  For more information, see [Viewing a table bucket policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-bucket-policy.html#table-bucket-policy-get)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableBucketPolicy` permission to use this
  operation.
  """
  @spec get_table_bucket_policy(map(), String.t() | atom(), list()) ::
          {:ok, get_table_bucket_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_bucket_policy_errors()}
  def get_table_bucket_policy(%Client{} = client, table_bucket_arn, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/policy"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the replication configuration for a table bucket.This operation
  returns the IAM role, `versionToken`, and replication rules that define how
  tables in this bucket are replicated to other buckets.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableBucketReplication` permission to use this
  operation.
  """
  @spec get_table_bucket_replication(map(), String.t() | atom(), list()) ::
          {:ok, get_table_bucket_replication_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_bucket_replication_errors()}
  def get_table_bucket_replication(%Client{} = client, table_bucket_arn, options \\ []) do
    url_path = "/table-bucket-replication"
    headers = []
    query_params = []

    query_params =
      if !is_nil(table_bucket_arn) do
        [{"tableBucketARN", table_bucket_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the storage class configuration for a specific table.

  This allows you to view the storage class settings that apply to an individual
  table, which may differ from the table bucket's default configuration.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableBucketStorageClass` permission to use this
  operation.
  """
  @spec get_table_bucket_storage_class(map(), String.t() | atom(), list()) ::
          {:ok, get_table_bucket_storage_class_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_bucket_storage_class_errors()}
  def get_table_bucket_storage_class(%Client{} = client, table_bucket_arn, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/storage-class"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the encryption configuration for a table.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableEncryption` permission to use this
  operation.
  """
  @spec get_table_encryption(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_table_encryption_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_encryption_errors()}
  def get_table_encryption(%Client{} = client, name, namespace, table_bucket_arn, options \\ []) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}/#{AWS.Util.encode_uri(name)}/encryption"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets details about the maintenance configuration of a table.

  For more information, see [S3 Tables maintenance](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-maintenance.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

     You must have the `s3tables:GetTableMaintenanceConfiguration`
  permission to use this operation.

     You must have the `s3tables:GetTableData` permission to use set the
  compaction strategy to `sort` or `zorder`.
  """
  @spec get_table_maintenance_configuration(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_table_maintenance_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_maintenance_configuration_errors()}
  def get_table_maintenance_configuration(
        %Client{} = client,
        name,
        namespace,
        table_bucket_arn,
        options \\ []
      ) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}/#{AWS.Util.encode_uri(name)}/maintenance"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the status of a maintenance job for a table.

  For more information, see [S3 Tables maintenance](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-maintenance.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableMaintenanceJobStatus` permission to use this
  operation.
  """
  @spec get_table_maintenance_job_status(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_table_maintenance_job_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_maintenance_job_status_errors()}
  def get_table_maintenance_job_status(
        %Client{} = client,
        name,
        namespace,
        table_bucket_arn,
        options \\ []
      ) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}/#{AWS.Util.encode_uri(name)}/maintenance-job-status"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the location of the table metadata.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableMetadataLocation` permission to use this
  operation.
  """
  @spec get_table_metadata_location(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_table_metadata_location_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_metadata_location_errors()}
  def get_table_metadata_location(
        %Client{} = client,
        name,
        namespace,
        table_bucket_arn,
        options \\ []
      ) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}/#{AWS.Util.encode_uri(name)}/metadata-location"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the details of a migration, including its state, the reason it failed, its
  statistics and the location of its reports.

  Identify the migration by its `migrationId`, or specify the `tableARN` of a
  destination table to get that table's most recent migration.

  ## Definitions

  ### Permissions

     You must have the `s3tables:GetTableMigration` permission to use
  this operation.
  """
  @spec get_table_migration(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, get_table_migration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_migration_errors()}
  def get_table_migration(
        %Client{} = client,
        migration_id \\ nil,
        table_arn \\ nil,
        options \\ []
      ) do
    url_path = "/get-table-migration"
    headers = []
    query_params = []

    query_params =
      if !is_nil(migration_id) do
        [{"migrationId", migration_id} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(table_arn) do
        [{"tableARN", table_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets details about a table policy.

  For more information, see [Viewing a table policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-table-policy.html#table-policy-get)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTablePolicy` permission to use this operation.
  """
  @spec get_table_policy(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_table_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_policy_errors()}
  def get_table_policy(%Client{} = client, name, namespace, table_bucket_arn, options \\ []) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}/#{AWS.Util.encode_uri(name)}/policy"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the expiration configuration settings for records in a table, and the
  status of the configuration.

  If the status of the configuration is `enabled`, records expire and are
  automatically removed from the table after the specified number of days.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableRecordExpirationConfiguration` permission to
  use this operation.
  """
  @spec get_table_record_expiration_configuration(map(), String.t() | atom(), list()) ::
          {:ok, get_table_record_expiration_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_record_expiration_configuration_errors()}
  def get_table_record_expiration_configuration(%Client{} = client, table_arn, options \\ []) do
    url_path = "/table-record-expiration"
    headers = []
    query_params = []

    query_params =
      if !is_nil(table_arn) do
        [{"tableArn", table_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the status, metrics, and details of the latest record expiration job
  for a table.

  This includes when the job ran, and whether it succeeded or failed. If the job
  ran successfully, this also includes statistics about the records that were
  removed.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableRecordExpirationJobStatus` permission to use
  this operation.
  """
  @spec get_table_record_expiration_job_status(map(), String.t() | atom(), list()) ::
          {:ok, get_table_record_expiration_job_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_record_expiration_job_status_errors()}
  def get_table_record_expiration_job_status(%Client{} = client, table_arn, options \\ []) do
    url_path = "/table-record-expiration-job-status"
    headers = []
    query_params = []

    query_params =
      if !is_nil(table_arn) do
        [{"tableArn", table_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the replication configuration for a specific table.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableReplication` permission to use this
  operation.
  """
  @spec get_table_replication(map(), String.t() | atom(), list()) ::
          {:ok, get_table_replication_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_replication_errors()}
  def get_table_replication(%Client{} = client, table_arn, options \\ []) do
    url_path = "/table-replication"
    headers = []
    query_params = []

    query_params =
      if !is_nil(table_arn) do
        [{"tableArn", table_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the replication status for a table, including the status of
  replication to each destination.

  This operation provides visibility into replication health and progress.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableReplicationStatus` permission to use this
  operation.
  """
  @spec get_table_replication_status(map(), String.t() | atom(), list()) ::
          {:ok, get_table_replication_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_replication_status_errors()}
  def get_table_replication_status(%Client{} = client, table_arn, options \\ []) do
    url_path = "/replication-status"
    headers = []
    query_params = []

    query_params =
      if !is_nil(table_arn) do
        [{"tableArn", table_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the storage class configuration for a specific table.

  This allows you to view the storage class settings that apply to an individual
  table, which may differ from the table bucket's default configuration.

  ## Definitions

  ### Permissions

  You must have the `s3tables:GetTableStorageClass` permission to use this
  operation.
  """
  @spec get_table_storage_class(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_table_storage_class_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_storage_class_errors()}
  def get_table_storage_class(
        %Client{} = client,
        name,
        namespace,
        table_bucket_arn,
        options \\ []
      ) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}/#{AWS.Util.encode_uri(name)}/storage-class"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the namespaces within a table bucket.

  For more information, see [Table namespaces](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-namespace.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:ListNamespaces` permission to use this operation.
  """
  @spec list_namespaces(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_namespaces_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_namespaces_errors()}
  def list_namespaces(
        %Client{} = client,
        table_bucket_arn,
        continuation_token \\ nil,
        max_namespaces \\ nil,
        prefix \\ nil,
        options \\ []
      ) do
    url_path = "/namespaces/#{AWS.Util.encode_uri(table_bucket_arn)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(continuation_token) do
        [{"continuationToken", continuation_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_namespaces) do
        [{"maxNamespaces", max_namespaces} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(prefix) do
        [{"prefix", prefix} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the Amazon S3 Storage Lens for Tables configurations in your account whose
  home Region is the Region that you send the request to.

  For more information, see [Gaining visibility into your S3 Tables storage activity and usage with Amazon S3 Storage Lens for
  Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens.html)
  in the *Amazon Simple Storage Service User Guide*.

  Results are paginated. To get the next page of results, pass the `nextToken`
  from a response in your next request. Continue until a response has no
  `nextToken`.

  ## Definitions

  ### Permissions

  You must have the `s3tables:ListStorageLensConfigurations` permission to use
  this operation. For more information, see [Setting Amazon S3 Storage Lens for Tables
  permissions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-permissions.html)
  in the *Amazon Simple Storage Service User Guide*.
  """
  @spec list_storage_lens_configurations(map(), String.t() | atom() | nil, list()) ::
          {:ok, list_storage_lens_configurations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_storage_lens_configurations_errors()}
  def list_storage_lens_configurations(%Client{} = client, next_token \\ nil, options \\ []) do
    url_path = "/storagelens"
    headers = []
    query_params = []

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
  Lists table buckets for your account.

  For more information, see [S3 Table buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-buckets.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:ListTableBuckets` permission to use this operation.
  """
  @spec list_table_buckets(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_table_buckets_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_table_buckets_errors()}
  def list_table_buckets(
        %Client{} = client,
        continuation_token \\ nil,
        max_buckets \\ nil,
        prefix \\ nil,
        type \\ nil,
        options \\ []
      ) do
    url_path = "/buckets"
    headers = []
    query_params = []

    query_params =
      if !is_nil(continuation_token) do
        [{"continuationToken", continuation_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_buckets) do
        [{"maxBuckets", max_buckets} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(prefix) do
        [{"prefix", prefix} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(type) do
        [{"type", type} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the migrations whose destination is in a table bucket, a namespace or a
  table.

  Specify a `tableBucketARN` to list the migrations into a table bucket, and add a
  `namespace`, or a `namespace` and a `name`, to narrow the list. Or specify a
  `tableARN` to list the migrations into a table.

  Migrations are listed newest first. Results are paginated: use `maxResults` to
  set the page size, and pass the `nextToken` from a response to retrieve the next
  page of results. A page can contain fewer migrations than `maxResults`, or none,
  and still return a `nextToken`. Continue until a response has no `nextToken`.

  ## Definitions

  ### Permissions

     You must have the `s3tables:ListTableMigrations` permission to use
  this operation.
  """
  @spec list_table_migrations(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_table_migrations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_table_migrations_errors()}
  def list_table_migrations(
        %Client{} = client,
        has_valid_plan \\ nil,
        max_results \\ nil,
        name \\ nil,
        namespace \\ nil,
        next_token \\ nil,
        state \\ nil,
        table_arn \\ nil,
        table_bucket_arn \\ nil,
        options \\ []
      ) do
    url_path = "/list-table-migrations"
    headers = []
    query_params = []

    query_params =
      if !is_nil(has_valid_plan) do
        [{"hasValidPlan", has_valid_plan} | query_params]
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
      if !is_nil(name) do
        [{"name", name} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(namespace) do
        [{"namespace", namespace} | query_params]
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
      if !is_nil(state) do
        [{"state", state} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(table_arn) do
        [{"tableARN", table_arn} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(table_bucket_arn) do
        [{"tableBucketARN", table_bucket_arn} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  List tables in the given table bucket.

  For more information, see [S3 Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-tables.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:ListTables` permission to use this operation.
  """
  @spec list_tables(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_tables_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tables_errors()}
  def list_tables(
        %Client{} = client,
        table_bucket_arn,
        continuation_token \\ nil,
        max_tables \\ nil,
        namespace \\ nil,
        prefix \\ nil,
        options \\ []
      ) do
    url_path = "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(continuation_token) do
        [{"continuationToken", continuation_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_tables) do
        [{"maxTables", max_tables} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(namespace) do
        [{"namespace", namespace} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(prefix) do
        [{"prefix", prefix} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists all of the tags applied to a specified Amazon S3 Tables resource.

  Each tag is a label consisting of a key and value pair. Tags can help you
  organize, track costs for, and control access to resources.

  For a list of S3 resources that support tagging, see [Managing tags for Amazon S3
  resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).

  ## Definitions

  ### Permissions

  For tables, table buckets, and S3 Storage Lens for Tables configurations, you
  must have the `s3tables:ListTagsForResource` permission to use this operation.
  """
  @spec list_tags_for_resource(map(), String.t() | atom(), list()) ::
          {:ok, list_tags_for_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_for_resource_errors()}
  def list_tags_for_resource(%Client{} = client, resource_arn, options \\ []) do
    url_path = "/tag/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  The `PutRows` operation writes rows to a channel of a table in Amazon S3 Tables,
  so that you can stream data into the table.

  The following limits apply to each request:

    * The maximum payload size is 50 MiB (52,428,800 bytes). If the
  payload is larger, the request fails with a `BadRequestException` error.

    * The maximum number of rows in a payload is 100,000. If the payload
  contains more rows, the request fails with a `BadRequestException` error.

    * Only the `default` channel is supported. If you specify any other
  `channelId`, the request fails with a `BadRequestException` error.

  You can gzip-compress the request body and set `Content-Encoding: gzip`. The 50
  MiB limit applies to the request body and, if the body is compressed, also to
  the decompressed body. The data decoded from the payload is also limited to 50
  MiB.

  To send Avro, set `payloadFormat` to `AVRO`. The payload of each request must be
  a single Apache Avro Object Container File (OCF) with at least one row. To write
  more files, send a separate request for each one. Each field of the writer
  schema must match a column of the table. The row limit counts the rows in the
  file.

  ## Definitions

  ### Permissions

  To use this operation, you must have all of the following permissions on the
  table. Amazon S3 Tables doesn't have a separate `s3tables:PutRows` permission.

     `s3tables:GetTableData`

     `s3tables:PutTableData`

     `s3tables:GetTableMetadataLocation`

     `s3tables:UpdateTableMetadataLocation`
  """
  @spec put_rows(map(), put_rows_request(), list()) ::
          {:ok, put_rows_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_rows_errors()}
  def put_rows(%Client{} = client, input, options \\ []) do
    url_path = "/tables/rows"

    {headers, input} =
      [
        {"checksumAlgorithm", "x-amz-sdk-checksum-algorithm"},
        {"payloadFormat", "x-amz-payload-format"}
      ]
      |> Request.build_params(input)

    custom_headers = []

    {query_params, input} =
      [
        {"channelId", "channelId"},
        {"tableARN", "tableArn"}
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
  Creates a new Amazon S3 Storage Lens for Tables configuration, or replaces an
  existing configuration that has the same ID.

  A configuration reports daily metrics about how the data in your table buckets
  is stored, accessed, and maintained. For more information, see [Gaining visibility into your S3 Tables storage activity and usage with Amazon S3 Storage
  Lens for
  Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens.html)
  in the *Amazon Simple Storage Service User Guide*. For a complete list of S3
  Storage Lens for Tables metrics, see [Amazon S3 Storage Lens for Tables metrics glossary](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-metrics-glossary.html)
  in the *Amazon Simple Storage Service User Guide*.

  The Amazon Web Services Region that you send the request to becomes the
  configuration's home Region, and you can't change it later. You can create a
  configuration only in a supported home Region.

  ## Definitions

  ### Permissions

  To use this operation, you must have the following permissions:

     `s3tables:PutStorageLensConfiguration`

     `s3tables:TagResource` – Required if you specify `tags`.

     `s3tables:UntagResource` – Required if the request removes tags
  from an existing configuration.

     `s3tables:CreateTableBucket` and `s3tables:PutTableBucketPolicy` –
  Required if you enable `storageLensTableDestination`. S3 Storage Lens uses them
  to create the Amazon Web Services managed table bucket `aws-s3` in your account.

     `organizations:DescribeOrganization` and
  `organizations:ListAWSServiceAccessForOrganization` – Required if you specify
  `awsOrg`.

     `organizations:ListDelegatedAdministrators` – Required if you
  specify `awsOrg` in a delegated administrator account.

     `iam:CreateServiceLinkedRole` – Required if you specify `awsOrg`
  and the service-linked role `AWSServiceRoleForS3StorageLens` doesn't exist in
  your account.

  For more information, see [Setting Amazon S3 Storage Lens for Tables permissions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-storage-lens-permissions.html)
  in the *Amazon Simple Storage Service User Guide*.
  """
  @spec put_storage_lens_configuration(
          map(),
          String.t() | atom(),
          put_storage_lens_configuration_request(),
          list()
        ) ::
          {:ok, put_storage_lens_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_storage_lens_configuration_errors()}
  def put_storage_lens_configuration(%Client{} = client, storage_lens_id, input, options \\ []) do
    url_path = "/storagelens/#{AWS.Util.encode_uri(storage_lens_id)}"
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
  Sets the encryption configuration for a table bucket.

  ## Definitions

  ### Permissions

  You must have the `s3tables:PutTableBucketEncryption` permission to use this
  operation.

  If you choose SSE-KMS encryption you must grant the S3 Tables maintenance
  principal access to your KMS key. For more information, see [Permissions requirements for S3 Tables SSE-KMS
  encryption](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html)
  in the *Amazon Simple Storage Service User Guide*.
  """
  @spec put_table_bucket_encryption(
          map(),
          String.t() | atom(),
          put_table_bucket_encryption_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_table_bucket_encryption_errors()}
  def put_table_bucket_encryption(%Client{} = client, table_bucket_arn, input, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/encryption"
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
  Sets, updates, or removes the server access logging configuration for a table
  bucket.

  When logging is enabled, Amazon S3 delivers a record of the requests made to the
  table bucket and its tables to the target general purpose bucket that you
  specify. To disable logging, call this operation with an empty
  `tableBucketLoggingStatus`. For more information, see [Server access logging for table
  buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-server-logs.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:PutTableBucketLogging` permission to use this
  operation.
  """
  @spec put_table_bucket_logging(
          map(),
          String.t() | atom(),
          put_table_bucket_logging_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_table_bucket_logging_errors()}
  def put_table_bucket_logging(%Client{} = client, table_bucket_arn, input, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/logging"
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
      204
    )
  end

  @doc """
  Creates a new maintenance configuration or replaces an existing maintenance
  configuration for a table bucket.

  For more information, see [Amazon S3 table bucket maintenance](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-table-buckets-maintenance.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:PutTableBucketMaintenanceConfiguration` permission
  to use this operation.
  """
  @spec put_table_bucket_maintenance_configuration(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          put_table_bucket_maintenance_configuration_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_table_bucket_maintenance_configuration_errors()}
  def put_table_bucket_maintenance_configuration(
        %Client{} = client,
        table_bucket_arn,
        type,
        input,
        options \\ []
      ) do
    url_path =
      "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/maintenance/#{AWS.Util.encode_uri(type)}"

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
      204
    )
  end

  @doc """
  Sets the metrics configuration for a table bucket.

  ## Definitions

  ### Permissions

  You must have the `s3tables:PutTableBucketMetricsConfiguration` permission to
  use this operation.
  """
  @spec put_table_bucket_metrics_configuration(
          map(),
          String.t() | atom(),
          put_table_bucket_metrics_configuration_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_table_bucket_metrics_configuration_errors()}
  def put_table_bucket_metrics_configuration(
        %Client{} = client,
        table_bucket_arn,
        input,
        options \\ []
      ) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/metrics"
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
      204
    )
  end

  @doc """
  Creates a new table bucket policy or replaces an existing table bucket policy
  for a table bucket.

  For more information, see [Adding a table bucket policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-bucket-policy.html#table-bucket-policy-add)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:PutTableBucketPolicy` permission to use this
  operation.
  """
  @spec put_table_bucket_policy(
          map(),
          String.t() | atom(),
          put_table_bucket_policy_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_table_bucket_policy_errors()}
  def put_table_bucket_policy(%Client{} = client, table_bucket_arn, input, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/policy"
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
  Creates or updates the replication configuration for a table bucket.

  This operation defines how tables in the source bucket are replicated to
  destination buckets. Replication helps ensure data availability and disaster
  recovery across regions or accounts.

  ## Definitions

  ### Permissions

     You must have the `s3tables:PutTableBucketReplication` permission
  to use this operation. The IAM role specified in the configuration must have
  permissions to read from the source bucket and write permissions to all
  destination buckets.

     You must also have the following permissions:

       `s3tables:GetTable` permission on the source table.

       `s3tables:ListTables` permission on the bucket
  containing the table.

       `s3tables:CreateTable` permission for the destination.

       `s3tables:CreateNamespace` permission for the
  destination.

       `s3tables:GetTableMaintenanceConfig` permission for the
  source bucket.

       `s3tables:PutTableMaintenanceConfig` permission for the
  destination bucket.

     You must have `iam:PassRole` permission with condition allowing
  roles to be passed to `replication.s3tables.amazonaws.com`.
  """
  @spec put_table_bucket_replication(map(), put_table_bucket_replication_request(), list()) ::
          {:ok, put_table_bucket_replication_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_table_bucket_replication_errors()}
  def put_table_bucket_replication(%Client{} = client, input, options \\ []) do
    url_path = "/table-bucket-replication"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"tableBucketARN", "tableBucketARN"},
        {"versionToken", "versionToken"}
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
  Sets or updates the storage class configuration for a table bucket.

  This configuration serves as the default storage class for all new tables
  created in the bucket, allowing you to optimize storage costs at the bucket
  level.

  ## Definitions

  ### Permissions

  You must have the `s3tables:PutTableBucketStorageClass` permission to use this
  operation.
  """
  @spec put_table_bucket_storage_class(
          map(),
          String.t() | atom(),
          put_table_bucket_storage_class_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_table_bucket_storage_class_errors()}
  def put_table_bucket_storage_class(%Client{} = client, table_bucket_arn, input, options \\ []) do
    url_path = "/buckets/#{AWS.Util.encode_uri(table_bucket_arn)}/storage-class"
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
  Creates a new maintenance configuration or replaces an existing maintenance
  configuration for a table.

  For more information, see [S3 Tables maintenance](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-maintenance.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:PutTableMaintenanceConfiguration` permission to use
  this operation.
  """
  @spec put_table_maintenance_configuration(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          put_table_maintenance_configuration_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_table_maintenance_configuration_errors()}
  def put_table_maintenance_configuration(
        %Client{} = client,
        name,
        namespace,
        table_bucket_arn,
        type,
        input,
        options \\ []
      ) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}/#{AWS.Util.encode_uri(name)}/maintenance/#{AWS.Util.encode_uri(type)}"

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
      204
    )
  end

  @doc """
  Creates a new table policy or replaces an existing table policy for a table.

  For more information, see [Adding a table policy](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-table-policy.html#table-policy-add)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:PutTablePolicy` permission to use this operation.
  """
  @spec put_table_policy(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          put_table_policy_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_table_policy_errors()}
  def put_table_policy(
        %Client{} = client,
        name,
        namespace,
        table_bucket_arn,
        input,
        options \\ []
      ) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}/#{AWS.Util.encode_uri(name)}/policy"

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
  Creates or updates the expiration configuration settings for records in a table,
  including the status of the configuration.

  If you enable record expiration for a table, records expire and are
  automatically removed from the table after the number of days that you specify.

  ## Definitions

  ### Permissions

  You must have the `s3tables:PutTableRecordExpirationConfiguration` permission to
  use this operation.
  """
  @spec put_table_record_expiration_configuration(
          map(),
          put_table_record_expiration_configuration_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_table_record_expiration_configuration_errors()}
  def put_table_record_expiration_configuration(%Client{} = client, input, options \\ []) do
    url_path = "/table-record-expiration"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"tableArn", "tableArn"}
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
      204
    )
  end

  @doc """
  Creates or updates the replication configuration for a specific table.

  This operation allows you to define table-level replication independently of
  bucket-level replication, providing granular control over which tables are
  replicated and where.

  ## Definitions

  ### Permissions

     You must have the `s3tables:PutTableReplication` permission to use
  this operation. The IAM role specified in the configuration must have
  permissions to read from the source table and write to all destination tables.

     You must also have the following permissions:

       `s3tables:GetTable` permission on the source table
  being replicated.

       `s3tables:CreateTable` permission for the destination.

       `s3tables:CreateNamespace` permission for the
  destination.

       `s3tables:GetTableMaintenanceConfig` permission for the
  source table.

       `s3tables:PutTableMaintenanceConfig` permission for the
  destination table.

     You must have `iam:PassRole` permission with condition allowing
  roles to be passed to `replication.s3tables.amazonaws.com`.
  """
  @spec put_table_replication(map(), put_table_replication_request(), list()) ::
          {:ok, put_table_replication_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_table_replication_errors()}
  def put_table_replication(%Client{} = client, input, options \\ []) do
    url_path = "/table-replication"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"tableArn", "tableArn"},
        {"versionToken", "versionToken"}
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
  Renames a table or a namespace.

  For more information, see [S3 Tables](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-tables.html)
  in the *Amazon Simple Storage Service User Guide*.

  ## Definitions

  ### Permissions

  You must have the `s3tables:RenameTable` permission to use this operation.
  """
  @spec rename_table(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          rename_table_request(),
          list()
        ) ::
          {:ok, nil, any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, rename_table_errors()}
  def rename_table(%Client{} = client, name, namespace, table_bucket_arn, input, options \\ []) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}/#{AWS.Util.encode_uri(name)}/rename"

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
      204
    )
  end

  @doc """
  Starts migrating an Amazon Web Services Glue Data Catalog table into a new table
  in a table bucket.

  The migration runs asynchronously: this operation returns the migration ID and
  its initial state, and you track progress with `GetTableMigration`.

  The namespace must already exist. If a table with the specified name already
  exists, the request fails with a `ConflictException`. The request has no client
  token. If a request times out, call `ListTableMigrations` to check whether the
  migration started before you retry.

  The migration creates the table during planning and commits data to it as it
  runs. Until you call `CompleteTableMigration`, you can read the table, but you
  can't write to it. If the migration fails or is cancelled, the table and the
  data already committed to it remain.

  The migration first checks the source and the destination, and writes the table
  compatibility and object compatibility reports to the bucket that you specify in
  `migrationOutput`. If you set `reviewMigrationPlan` to `true`, the migration
  waits in the `pendingReview` state so that you can review the reports, and
  continues only when you call `UpdateTableMigration` with `requestedState` set to
  `queued`. Otherwise, it continues to migrate the data, and writes the object
  migration report when the migration ends. If planning fails, the migration
  writes no object migration report.

  ## Definitions

  ### Permissions

     You must have the `s3tables:StartTableMigration` permission to use
  this operation.

     You must have the `iam:PassRole` permission on the role that you
  specify in `roleARN`, with a condition that allows passing it to
  `migration.s3tables.amazonaws.com`. Set the `iam:AssociatedResourceArn`
  condition key to the table bucket ARN.

     If `destinationTable` specifies SSE-KMS encryption, you must have
  the `kms:DescribeKey` and `kms:GenerateDataKey` permissions on the KMS key. You
  must also grant the S3 Tables maintenance principal access to the key. For more
  information, see [Permissions requirements for S3 Tables SSE-KMS encryption](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-tables-kms-permissions.html).
  """
  @spec start_table_migration(map(), start_table_migration_request(), list()) ::
          {:ok, start_table_migration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_table_migration_errors()}
  def start_table_migration(%Client{} = client, input, options \\ []) do
    url_path = "/start-table-migration"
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
  Migrates the changes in the source table since the previous start or sync, such
  as added and deleted source objects, into the destination table.

  The sync runs asynchronously: this operation returns the migration ID of the
  sync and its initial state, and you track progress with `GetTableMigration`.

  A sync uses the source, destination, and data migration settings of the table's
  migration, and plans the work and writes its reports in the same way as
  `StartTableMigration`. You can sync after a start or sync that succeeded,
  failed, or was cancelled, if an earlier start or sync of the table has a valid
  plan (`hasValidPlan`). You can't sync a table while a start or sync is in
  progress for it, and you can sync a table until you call
  `CompleteTableMigration` for it.

  If you overwrite a source object after an earlier migration migrated it, the
  sync fails. If no earlier start or sync of the table has a valid plan, you can't
  sync the table. To migrate it again, delete the destination table and start a
  new migration.

  ## Definitions

  ### Permissions

     You must have the `s3tables:SyncTableMigration` permission to use
  this operation.

     You must have the `iam:PassRole` permission on the role that you
  specify in `roleARN`, with a condition that allows passing it to
  `migration.s3tables.amazonaws.com`. Set the `iam:AssociatedResourceArn`
  condition key to the table ARN.
  """
  @spec sync_table_migration(map(), sync_table_migration_request(), list()) ::
          {:ok, sync_table_migration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, sync_table_migration_errors()}
  def sync_table_migration(%Client{} = client, input, options \\ []) do
    url_path = "/sync-table-migration"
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
  Applies one or more user-defined tags to an Amazon S3 Tables resource or updates
  existing tags.

  Each tag is a label consisting of a key and value pair. Tags can help you
  organize, track costs for, and control access to your resources. You can add up
  to 50 tags for each S3 resource.

  For a list of S3 resources that support tagging, see [Managing tags for Amazon S3
  resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).

  ## Definitions

  ### Permissions

  For tables, table buckets, and S3 Storage Lens for Tables configurations, you
  must have the `s3tables:TagResource` permission to use this operation.
  """
  @spec tag_resource(map(), String.t() | atom(), tag_resource_request(), list()) ::
          {:ok, tag_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, tag_resource_errors()}
  def tag_resource(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/tag/#{AWS.Util.encode_uri(resource_arn)}"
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
  Removes the specified user-defined tags from an Amazon S3 Tables resource.

  You can pass one or more tag keys.

  For a list of S3 resources that support tagging, see [Managing tags for Amazon S3
  resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html#manage-tags).

  ## Definitions

  ### Permissions

  For tables, table buckets, and S3 Storage Lens for Tables configurations, you
  must have the `s3tables:UntagResource` permission to use this operation.
  """
  @spec untag_resource(map(), String.t() | atom(), untag_resource_request(), list()) ::
          {:ok, untag_resource_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, untag_resource_errors()}
  def untag_resource(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/tag/#{AWS.Util.encode_uri(resource_arn)}"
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
  Updates the metadata location for a table.

  The metadata location of a table must be an S3 URI that begins with the table's
  warehouse location. The metadata location for an Apache Iceberg table must end
  with `.metadata.json`, or if the metadata file is Gzip-compressed,
  `.metadata.json.gz`.

  ## Definitions

  ### Permissions

  You must have the `s3tables:UpdateTableMetadataLocation` permission to use this
  operation.
  """
  @spec update_table_metadata_location(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          update_table_metadata_location_request(),
          list()
        ) ::
          {:ok, update_table_metadata_location_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_table_metadata_location_errors()}
  def update_table_metadata_location(
        %Client{} = client,
        name,
        namespace,
        table_bucket_arn,
        input,
        options \\ []
      ) do
    url_path =
      "/tables/#{AWS.Util.encode_uri(table_bucket_arn)}/#{AWS.Util.encode_uri(namespace)}/#{AWS.Util.encode_uri(name)}/metadata-location"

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
  Requests a state change for a migration.

  Identify the migration by its `migrationId` or by the `tableARN` of its
  destination table.

  Set `requestedState` to `queued` to continue a migration in the `pendingReview`
  state. The migration then moves to `queued` or `migrating`. Set it to
  `cancelled` to cancel a migration that's `new`, `planning`, `pendingReview`,
  `queued`, or `migrating`. A migration in the `new` state moves directly to
  `cancelled`. From the other states, the migration moves to `cancelling` and
  finishes the work in progress. It then ends in the `cancelled` state, or in the
  `failed` state if any objects failed to migrate. Data that the migration already
  committed stays in the destination table.

  If you request `queued` for a migration that's already `queued` or `migrating`,
  the request fails with a `ConflictException`. From any other state except
  `pendingReview`, it fails with a `BadRequestException`.

  ## Definitions

  ### Permissions

     You must have the `s3tables:UpdateTableMigration` permission to use
  this operation.
  """
  @spec update_table_migration(map(), update_table_migration_request(), list()) ::
          {:ok, update_table_migration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_table_migration_errors()}
  def update_table_migration(%Client{} = client, input, options \\ []) do
    url_path = "/update-table-migration"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"migrationId", "migrationId"},
        {"tableARN", "tableARN"}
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
end
