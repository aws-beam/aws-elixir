# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.Athena do
  @moduledoc """
  Amazon Athena is an interactive query service that lets you use standard SQL
  to analyze data directly in Amazon S3.

  You can point Athena at your
  data in Amazon S3 and run ad-hoc queries and get results in seconds. Athena is
  serverless, so there is no infrastructure to set up or manage. You pay
  only for the queries you run. Athena scales automatically—executing queries
  in parallel—so results are fast, even with large datasets and complex queries.
  For more
  information, see [What is Amazon Athena](http://docs.aws.amazon.com/athena/latest/ug/what-is.html) in the *Amazon
  Athena User
  Guide*.

  If you connect to Athena using the JDBC driver, use version 1.1.0 of the
  driver or later with the Amazon Athena API. Earlier version drivers do not
  support the API. For more information and to download the driver, see [Accessing Amazon Athena with
  JDBC](https://docs.aws.amazon.com/athena/latest/ug/connect-with-jdbc.html).
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:

      acl_configuration() :: %{
        "S3AclOption" => list(any())
      }

  """
  @type acl_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      application_d_p_u_sizes() :: %{
        "ApplicationRuntimeId" => String.t() | atom(),
        "SupportedDPUSizes" => list(integer())
      }

  """
  @type application_d_p_u_sizes() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      athena_error() :: %{
        "ErrorCategory" => integer(),
        "ErrorMessage" => String.t() | atom(),
        "ErrorType" => integer(),
        "Retryable" => boolean()
      }

  """
  @type athena_error() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_get_named_query_input() :: %{
        required("NamedQueryIds") => list(String.t() | atom())
      }

  """
  @type batch_get_named_query_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_get_named_query_output() :: %{
        "NamedQueries" => list(named_query()),
        "UnprocessedNamedQueryIds" => list(unprocessed_named_query_id())
      }

  """
  @type batch_get_named_query_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_get_prepared_statement_input() :: %{
        required("PreparedStatementNames") => list(String.t() | atom())
      }

  """
  @type batch_get_prepared_statement_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_get_prepared_statement_output() :: %{
        "PreparedStatements" => list(prepared_statement()),
        "UnprocessedPreparedStatementNames" => list(unprocessed_prepared_statement_name())
      }

  """
  @type batch_get_prepared_statement_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_get_query_execution_input() :: %{
        required("QueryExecutionIds") => list(String.t() | atom())
      }

  """
  @type batch_get_query_execution_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      batch_get_query_execution_output() :: %{
        "QueryExecutions" => list(query_execution()),
        "UnprocessedQueryExecutionIds" => list(unprocessed_query_execution_id())
      }

  """
  @type batch_get_query_execution_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      calculation_configuration() :: %{
        "CodeBlock" => String.t() | atom()
      }

  """
  @type calculation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      calculation_result() :: %{
        "ResultS3Uri" => String.t() | atom(),
        "ResultType" => String.t() | atom(),
        "StdErrorS3Uri" => String.t() | atom(),
        "StdOutS3Uri" => String.t() | atom()
      }

  """
  @type calculation_result() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      calculation_statistics() :: %{
        "DpuExecutionInMillis" => float(),
        "Progress" => String.t() | atom()
      }

  """
  @type calculation_statistics() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      calculation_status() :: %{
        "CompletionDateTime" => non_neg_integer(),
        "State" => list(any()),
        "StateChangeReason" => String.t() | atom(),
        "SubmissionDateTime" => non_neg_integer()
      }

  """
  @type calculation_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      calculation_summary() :: %{
        "CalculationExecutionId" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "Status" => calculation_status()
      }

  """
  @type calculation_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cancel_capacity_reservation_input() :: %{}

  """
  @type cancel_capacity_reservation_input() :: %{}

  @typedoc """

  ## Example:

      cancel_capacity_reservation_output() :: %{}

  """
  @type cancel_capacity_reservation_output() :: %{}

  @typedoc """

  ## Example:

      capacity_allocation() :: %{
        "RequestCompletionTime" => non_neg_integer(),
        "RequestTime" => non_neg_integer(),
        "Status" => list(any()),
        "StatusMessage" => String.t() | atom()
      }

  """
  @type capacity_allocation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      capacity_assignment() :: %{
        "WorkGroupNames" => list(String.t() | atom())
      }

  """
  @type capacity_assignment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      capacity_assignment_configuration() :: %{
        "CapacityAssignments" => list(capacity_assignment()),
        "CapacityReservationName" => String.t() | atom()
      }

  """
  @type capacity_assignment_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      capacity_reservation() :: %{
        "AllocatedDpus" => integer(),
        "CreationTime" => non_neg_integer(),
        "LastAllocation" => capacity_allocation(),
        "LastSuccessfulAllocationTime" => non_neg_integer(),
        "Name" => String.t() | atom(),
        "Status" => list(any()),
        "TargetDpus" => integer()
      }

  """
  @type capacity_reservation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      classification() :: %{
        "Name" => String.t() | atom(),
        "Properties" => map()
      }

  """
  @type classification() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cloud_watch_logging_configuration() :: %{
        "Enabled" => boolean(),
        "LogGroup" => String.t() | atom(),
        "LogStreamNamePrefix" => String.t() | atom(),
        "LogTypes" => map()
      }

  """
  @type cloud_watch_logging_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      column() :: %{
        "Comment" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "Type" => String.t() | atom()
      }

  """
  @type column() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      column_info() :: %{
        "CaseSensitive" => boolean(),
        "CatalogName" => String.t() | atom(),
        "Label" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "Nullable" => list(any()),
        "Precision" => integer(),
        "Scale" => integer(),
        "SchemaName" => String.t() | atom(),
        "TableName" => String.t() | atom(),
        "Type" => String.t() | atom()
      }

  """
  @type column_info() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      compatibility_context() :: %{
        "Id" => String.t() | atom(),
        "SourceQueryExecutionId" => String.t() | atom(),
        "SourceWorkGroup" => String.t() | atom()
      }

  """
  @type compatibility_context() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      compatibility_result() :: %{
        "Confidence" => list(any()),
        "Id" => String.t() | atom(),
        "ResultSummary" => String.t() | atom(),
        "SourceQueryExecutionId" => String.t() | atom(),
        "Status" => list(any()),
        "TargetQuery" => String.t() | atom(),
        "TargetQueryExecutionAttempts" => list(String.t() | atom()),
        "TargetQueryExecutionId" => String.t() | atom()
      }

  """
  @type compatibility_result() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_capacity_reservation_input() :: %{
        optional("Tags") => list(tag()),
        required("Name") => String.t() | atom(),
        required("TargetDpus") => integer()
      }

  """
  @type create_capacity_reservation_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_capacity_reservation_output() :: %{}

  """
  @type create_capacity_reservation_output() :: %{}

  @typedoc """

  ## Example:

      create_data_catalog_input() :: %{
        optional("Description") => String.t() | atom(),
        optional("Parameters") => map(),
        optional("Tags") => list(tag()),
        required("Name") => String.t() | atom(),
        required("Type") => list(any())
      }

  """
  @type create_data_catalog_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_data_catalog_output() :: %{
        "DataCatalog" => data_catalog()
      }

  """
  @type create_data_catalog_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_named_query_input() :: %{
        optional("ClientRequestToken") => String.t() | atom(),
        optional("Description") => String.t() | atom(),
        optional("WorkGroup") => String.t() | atom(),
        required("Database") => String.t() | atom(),
        required("Name") => String.t() | atom(),
        required("QueryString") => String.t() | atom()
      }

  """
  @type create_named_query_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_named_query_output() :: %{
        "NamedQueryId" => String.t() | atom()
      }

  """
  @type create_named_query_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_notebook_input() :: %{
        optional("ClientRequestToken") => String.t() | atom(),
        required("Name") => String.t() | atom()
      }

  """
  @type create_notebook_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_notebook_output() :: %{
        "NotebookId" => String.t() | atom()
      }

  """
  @type create_notebook_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_prepared_statement_input() :: %{
        optional("Description") => String.t() | atom(),
        required("QueryStatement") => String.t() | atom(),
        required("StatementName") => String.t() | atom()
      }

  """
  @type create_prepared_statement_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_prepared_statement_output() :: %{}

  """
  @type create_prepared_statement_output() :: %{}

  @typedoc """

  ## Example:

      create_presigned_notebook_url_request() :: %{}

  """
  @type create_presigned_notebook_url_request() :: %{}

  @typedoc """

  ## Example:

      create_presigned_notebook_url_response() :: %{
        "AuthToken" => String.t() | atom(),
        "AuthTokenExpirationTime" => float(),
        "NotebookUrl" => String.t() | atom()
      }

  """
  @type create_presigned_notebook_url_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_system_table_configuration_input() :: %{
        optional("ClientRequestToken") => String.t() | atom(),
        optional("KmsKeyArn") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("TableName") => list(any())
      }

  """
  @type create_system_table_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_system_table_configuration_output() :: %{
        "CreatedAt" => non_neg_integer(),
        "KmsKeyArn" => String.t() | atom(),
        "LastModifiedAt" => non_neg_integer(),
        "TableName" => list(any())
      }

  """
  @type create_system_table_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_work_group_input() :: %{
        optional("Configuration") => work_group_configuration(),
        optional("Description") => String.t() | atom(),
        optional("Tags") => list(tag()),
        required("Name") => String.t() | atom()
      }

  """
  @type create_work_group_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_work_group_output() :: %{}

  """
  @type create_work_group_output() :: %{}

  @typedoc """

  ## Example:

      customer_content_encryption_configuration() :: %{
        "KmsKey" => String.t() | atom()
      }

  """
  @type customer_content_encryption_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_catalog() :: %{
        "ConnectionType" => list(any()),
        "Description" => String.t() | atom(),
        "Error" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "Parameters" => map(),
        "Status" => list(any()),
        "Type" => list(any())
      }

  """
  @type data_catalog() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_catalog_summary() :: %{
        "CatalogName" => String.t() | atom(),
        "ConnectionType" => list(any()),
        "Error" => String.t() | atom(),
        "Status" => list(any()),
        "Type" => list(any())
      }

  """
  @type data_catalog_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      database() :: %{
        "Description" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "Parameters" => map()
      }

  """
  @type database() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      datum() :: %{
        "VarCharValue" => String.t() | atom()
      }

  """
  @type datum() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_capacity_reservation_input() :: %{}

  """
  @type delete_capacity_reservation_input() :: %{}

  @typedoc """

  ## Example:

      delete_capacity_reservation_output() :: %{}

  """
  @type delete_capacity_reservation_output() :: %{}

  @typedoc """

  ## Example:

      delete_data_catalog_input() :: %{
        optional("DeleteCatalogOnly") => boolean()
      }

  """
  @type delete_data_catalog_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_data_catalog_output() :: %{
        "DataCatalog" => data_catalog()
      }

  """
  @type delete_data_catalog_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_named_query_input() :: %{}

  """
  @type delete_named_query_input() :: %{}

  @typedoc """

  ## Example:

      delete_named_query_output() :: %{}

  """
  @type delete_named_query_output() :: %{}

  @typedoc """

  ## Example:

      delete_notebook_input() :: %{}

  """
  @type delete_notebook_input() :: %{}

  @typedoc """

  ## Example:

      delete_notebook_output() :: %{}

  """
  @type delete_notebook_output() :: %{}

  @typedoc """

  ## Example:

      delete_prepared_statement_input() :: %{}

  """
  @type delete_prepared_statement_input() :: %{}

  @typedoc """

  ## Example:

      delete_prepared_statement_output() :: %{}

  """
  @type delete_prepared_statement_output() :: %{}

  @typedoc """

  ## Example:

      delete_system_table_configuration_input() :: %{}

  """
  @type delete_system_table_configuration_input() :: %{}

  @typedoc """

  ## Example:

      delete_system_table_configuration_output() :: %{}

  """
  @type delete_system_table_configuration_output() :: %{}

  @typedoc """

  ## Example:

      delete_work_group_input() :: %{
        optional("RecursiveDeleteOption") => boolean()
      }

  """
  @type delete_work_group_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_work_group_output() :: %{}

  """
  @type delete_work_group_output() :: %{}

  @typedoc """

  ## Example:

      encryption_configuration() :: %{
        "EncryptionOption" => list(any()),
        "KmsKey" => String.t() | atom()
      }

  """
  @type encryption_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      engine_configuration() :: %{
        "AdditionalConfigs" => map(),
        "Classifications" => list(classification()),
        "CoordinatorDpuSize" => integer(),
        "DefaultExecutorDpuSize" => integer(),
        "MaxConcurrentDpus" => integer(),
        "SparkProperties" => map()
      }

  """
  @type engine_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      engine_version() :: %{
        "EffectiveEngineVersion" => String.t() | atom(),
        "SelectedEngineVersion" => String.t() | atom()
      }

  """
  @type engine_version() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      executors_summary() :: %{
        "ExecutorId" => String.t() | atom(),
        "ExecutorSize" => float(),
        "ExecutorState" => list(any()),
        "ExecutorType" => list(any()),
        "StartDateTime" => float(),
        "TerminationDateTime" => float()
      }

  """
  @type executors_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      export_notebook_input() :: %{}

  """
  @type export_notebook_input() :: %{}

  @typedoc """

  ## Example:

      export_notebook_output() :: %{
        "NotebookMetadata" => notebook_metadata(),
        "Payload" => String.t() | atom()
      }

  """
  @type export_notebook_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      filter_definition() :: %{
        "Name" => String.t() | atom()
      }

  """
  @type filter_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_calculation_execution_code_request() :: %{}

  """
  @type get_calculation_execution_code_request() :: %{}

  @typedoc """

  ## Example:

      get_calculation_execution_code_response() :: %{
        "CodeBlock" => String.t() | atom()
      }

  """
  @type get_calculation_execution_code_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_calculation_execution_request() :: %{}

  """
  @type get_calculation_execution_request() :: %{}

  @typedoc """

  ## Example:

      get_calculation_execution_response() :: %{
        "CalculationExecutionId" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "Result" => calculation_result(),
        "SessionId" => String.t() | atom(),
        "Statistics" => calculation_statistics(),
        "Status" => calculation_status(),
        "WorkingDirectory" => String.t() | atom()
      }

  """
  @type get_calculation_execution_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_calculation_execution_status_request() :: %{}

  """
  @type get_calculation_execution_status_request() :: %{}

  @typedoc """

  ## Example:

      get_calculation_execution_status_response() :: %{
        "Statistics" => calculation_statistics(),
        "Status" => calculation_status()
      }

  """
  @type get_calculation_execution_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_capacity_assignment_configuration_input() :: %{}

  """
  @type get_capacity_assignment_configuration_input() :: %{}

  @typedoc """

  ## Example:

      get_capacity_assignment_configuration_output() :: %{
        "CapacityAssignmentConfiguration" => capacity_assignment_configuration()
      }

  """
  @type get_capacity_assignment_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_capacity_reservation_input() :: %{}

  """
  @type get_capacity_reservation_input() :: %{}

  @typedoc """

  ## Example:

      get_capacity_reservation_output() :: %{
        "CapacityReservation" => capacity_reservation()
      }

  """
  @type get_capacity_reservation_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_data_catalog_input() :: %{
        optional("WorkGroup") => String.t() | atom()
      }

  """
  @type get_data_catalog_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_data_catalog_output() :: %{
        "DataCatalog" => data_catalog()
      }

  """
  @type get_data_catalog_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_database_input() :: %{
        optional("WorkGroup") => String.t() | atom()
      }

  """
  @type get_database_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_database_output() :: %{
        "Database" => database()
      }

  """
  @type get_database_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_named_query_input() :: %{}

  """
  @type get_named_query_input() :: %{}

  @typedoc """

  ## Example:

      get_named_query_output() :: %{
        "NamedQuery" => named_query()
      }

  """
  @type get_named_query_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_notebook_metadata_input() :: %{}

  """
  @type get_notebook_metadata_input() :: %{}

  @typedoc """

  ## Example:

      get_notebook_metadata_output() :: %{
        "NotebookMetadata" => notebook_metadata()
      }

  """
  @type get_notebook_metadata_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_prepared_statement_input() :: %{}

  """
  @type get_prepared_statement_input() :: %{}

  @typedoc """

  ## Example:

      get_prepared_statement_output() :: %{
        "PreparedStatement" => prepared_statement()
      }

  """
  @type get_prepared_statement_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_query_execution_input() :: %{}

  """
  @type get_query_execution_input() :: %{}

  @typedoc """

  ## Example:

      get_query_execution_output() :: %{
        "QueryExecution" => query_execution()
      }

  """
  @type get_query_execution_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_query_result_stream_input() :: %{
        optional("Range") => String.t() | atom()
      }

  """
  @type get_query_result_stream_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_query_result_stream_output() :: %{
        "AcceptRanges" => String.t() | atom(),
        "Body" => binary(),
        "ContentRange" => String.t() | atom(),
        "ContentType" => String.t() | atom()
      }

  """
  @type get_query_result_stream_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_query_results_input() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("QueryResultType") => list(any())
      }

  """
  @type get_query_results_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_query_results_output() :: %{
        "NextToken" => String.t() | atom(),
        "ResultSet" => result_set(),
        "UpdateCount" => float()
      }

  """
  @type get_query_results_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_query_runtime_statistics_input() :: %{}

  """
  @type get_query_runtime_statistics_input() :: %{}

  @typedoc """

  ## Example:

      get_query_runtime_statistics_output() :: %{
        "QueryRuntimeStatistics" => query_runtime_statistics()
      }

  """
  @type get_query_runtime_statistics_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resource_dashboard_request() :: %{}

  """
  @type get_resource_dashboard_request() :: %{}

  @typedoc """

  ## Example:

      get_resource_dashboard_response() :: %{
        "Url" => String.t() | atom()
      }

  """
  @type get_resource_dashboard_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_session_endpoint_request() :: %{}

  """
  @type get_session_endpoint_request() :: %{}

  @typedoc """

  ## Example:

      get_session_endpoint_response() :: %{
        "AuthToken" => String.t() | atom(),
        "AuthTokenExpirationTime" => non_neg_integer(),
        "EndpointUrl" => String.t() | atom()
      }

  """
  @type get_session_endpoint_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_session_request() :: %{}

  """
  @type get_session_request() :: %{}

  @typedoc """

  ## Example:

      get_session_response() :: %{
        "Description" => String.t() | atom(),
        "EngineConfiguration" => engine_configuration(),
        "EngineVersion" => String.t() | atom(),
        "MonitoringConfiguration" => monitoring_configuration(),
        "NotebookVersion" => String.t() | atom(),
        "SessionConfiguration" => session_configuration(),
        "SessionId" => String.t() | atom(),
        "Statistics" => session_statistics(),
        "Status" => session_status(),
        "WorkGroup" => String.t() | atom()
      }

  """
  @type get_session_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_session_status_request() :: %{}

  """
  @type get_session_status_request() :: %{}

  @typedoc """

  ## Example:

      get_session_status_response() :: %{
        "SessionId" => String.t() | atom(),
        "Status" => session_status()
      }

  """
  @type get_session_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_system_table_configuration_input() :: %{}

  """
  @type get_system_table_configuration_input() :: %{}

  @typedoc """

  ## Example:

      get_system_table_configuration_output() :: %{
        "CreatedAt" => non_neg_integer(),
        "KmsKeyArn" => String.t() | atom(),
        "LastModifiedAt" => non_neg_integer(),
        "TableName" => list(any())
      }

  """
  @type get_system_table_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_metadata_input() :: %{
        optional("WorkGroup") => String.t() | atom()
      }

  """
  @type get_table_metadata_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_table_metadata_output() :: %{
        "TableMetadata" => table_metadata()
      }

  """
  @type get_table_metadata_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_work_group_input() :: %{}

  """
  @type get_work_group_input() :: %{}

  @typedoc """

  ## Example:

      get_work_group_output() :: %{
        "WorkGroup" => work_group()
      }

  """
  @type get_work_group_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      identity_center_configuration() :: %{
        "EnableIdentityCenter" => boolean(),
        "IdentityCenterInstanceArn" => String.t() | atom()
      }

  """
  @type identity_center_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      import_notebook_input() :: %{
        optional("ClientRequestToken") => String.t() | atom(),
        optional("NotebookS3LocationUri") => String.t() | atom(),
        optional("Payload") => String.t() | atom(),
        required("Name") => String.t() | atom(),
        required("Type") => list(any())
      }

  """
  @type import_notebook_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      import_notebook_output() :: %{
        "NotebookId" => String.t() | atom()
      }

  """
  @type import_notebook_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_exception() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      invalid_request_exception() :: %{
        "AthenaErrorCode" => String.t() | atom(),
        "Message" => String.t() | atom()
      }

  """
  @type invalid_request_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_application_d_p_u_sizes_input() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_application_d_p_u_sizes_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_application_d_p_u_sizes_output() :: %{
        "ApplicationDPUSizes" => list(application_d_p_u_sizes()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_application_d_p_u_sizes_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_calculation_executions_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("StateFilter") => list(any())
      }

  """
  @type list_calculation_executions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_calculation_executions_response() :: %{
        "Calculations" => list(calculation_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_calculation_executions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_capacity_reservations_input() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_capacity_reservations_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_capacity_reservations_output() :: %{
        "CapacityReservations" => list(capacity_reservation()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_capacity_reservations_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_data_catalogs_input() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("WorkGroup") => String.t() | atom()
      }

  """
  @type list_data_catalogs_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_data_catalogs_output() :: %{
        "DataCatalogsSummary" => list(data_catalog_summary()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_data_catalogs_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_databases_input() :: %{
        optional("AttributesToGet") => list(list(any())()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("WorkGroup") => String.t() | atom()
      }

  """
  @type list_databases_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_databases_output() :: %{
        "DatabaseList" => list(database()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_databases_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_engine_versions_input() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_engine_versions_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_engine_versions_output() :: %{
        "EngineVersions" => list(engine_version()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_engine_versions_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_executors_request() :: %{
        optional("ExecutorStateFilter") => list(any()),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_executors_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_executors_response() :: %{
        "ExecutorsSummary" => list(executors_summary()),
        "NextToken" => String.t() | atom(),
        "SessionId" => String.t() | atom()
      }

  """
  @type list_executors_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_named_queries_input() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("WorkGroup") => String.t() | atom()
      }

  """
  @type list_named_queries_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_named_queries_output() :: %{
        "NamedQueryIds" => list(String.t() | atom()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_named_queries_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_notebook_metadata_input() :: %{
        optional("Filters") => filter_definition(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_notebook_metadata_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_notebook_metadata_output() :: %{
        "NextToken" => String.t() | atom(),
        "NotebookMetadataList" => list(notebook_metadata())
      }

  """
  @type list_notebook_metadata_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_notebook_sessions_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_notebook_sessions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_notebook_sessions_response() :: %{
        "NextToken" => String.t() | atom(),
        "NotebookSessionsList" => list(notebook_session_summary())
      }

  """
  @type list_notebook_sessions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_prepared_statements_input() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_prepared_statements_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_prepared_statements_output() :: %{
        "NextToken" => String.t() | atom(),
        "PreparedStatements" => list(prepared_statement_summary())
      }

  """
  @type list_prepared_statements_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_query_executions_input() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("WorkGroup") => String.t() | atom()
      }

  """
  @type list_query_executions_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_query_executions_output() :: %{
        "NextToken" => String.t() | atom(),
        "QueryExecutionIds" => list(String.t() | atom())
      }

  """
  @type list_query_executions_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_sessions_request() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("StateFilter") => list(any())
      }

  """
  @type list_sessions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_sessions_response() :: %{
        "NextToken" => String.t() | atom(),
        "Sessions" => list(session_summary())
      }

  """
  @type list_sessions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_system_table_statuses_input() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_system_table_statuses_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_system_table_statuses_output() :: %{
        "Items" => list(system_table_status()),
        "NextToken" => String.t() | atom()
      }

  """
  @type list_system_table_statuses_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_table_metadata_input() :: %{
        optional("AttributesToGet") => list(list(any())()),
        optional("Expression") => String.t() | atom(),
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom(),
        optional("WorkGroup") => String.t() | atom()
      }

  """
  @type list_table_metadata_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_table_metadata_output() :: %{
        "NextToken" => String.t() | atom(),
        "TableMetadataList" => list(table_metadata())
      }

  """
  @type list_table_metadata_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_input() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_tags_for_resource_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_tags_for_resource_output() :: %{
        "NextToken" => String.t() | atom(),
        "Tags" => list(tag())
      }

  """
  @type list_tags_for_resource_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_work_groups_input() :: %{
        optional("MaxResults") => integer(),
        optional("NextToken") => String.t() | atom()
      }

  """
  @type list_work_groups_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_work_groups_output() :: %{
        "NextToken" => String.t() | atom(),
        "WorkGroups" => list(work_group_summary())
      }

  """
  @type list_work_groups_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      managed_logging_configuration() :: %{
        "Enabled" => boolean(),
        "KmsKey" => String.t() | atom()
      }

  """
  @type managed_logging_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      managed_query_results_configuration() :: %{
        "Enabled" => boolean(),
        "EncryptionConfiguration" => managed_query_results_encryption_configuration()
      }

  """
  @type managed_query_results_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      managed_query_results_configuration_updates() :: %{
        "Enabled" => boolean(),
        "EncryptionConfiguration" => managed_query_results_encryption_configuration(),
        "RemoveEncryptionConfiguration" => boolean()
      }

  """
  @type managed_query_results_configuration_updates() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      managed_query_results_encryption_configuration() :: %{
        "KmsKey" => String.t() | atom()
      }

  """
  @type managed_query_results_encryption_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metadata_exception() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type metadata_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      monitoring_configuration() :: %{
        "CloudWatchLoggingConfiguration" => cloud_watch_logging_configuration(),
        "ManagedLoggingConfiguration" => managed_logging_configuration(),
        "S3LoggingConfiguration" => s3_logging_configuration()
      }

  """
  @type monitoring_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      named_query() :: %{
        "CompatibilityResult" => named_query_compatibility_result(),
        "Database" => String.t() | atom(),
        "Description" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "NamedQueryId" => String.t() | atom(),
        "QueryString" => String.t() | atom(),
        "WorkGroup" => String.t() | atom()
      }

  """
  @type named_query() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      named_query_compatibility_result() :: %{
        "Confidence" => list(any()),
        "Id" => String.t() | atom(),
        "ResultSummary" => String.t() | atom(),
        "Status" => list(any()),
        "TargetQuery" => String.t() | atom()
      }

  """
  @type named_query_compatibility_result() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      notebook_metadata() :: %{
        "CreationTime" => non_neg_integer(),
        "LastModifiedTime" => non_neg_integer(),
        "Name" => String.t() | atom(),
        "NotebookId" => String.t() | atom(),
        "Type" => list(any()),
        "WorkGroup" => String.t() | atom()
      }

  """
  @type notebook_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      notebook_session_summary() :: %{
        "CreationTime" => non_neg_integer(),
        "SessionId" => String.t() | atom()
      }

  """
  @type notebook_session_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prepared_statement() :: %{
        "Description" => String.t() | atom(),
        "LastModifiedTime" => non_neg_integer(),
        "QueryStatement" => String.t() | atom(),
        "StatementName" => String.t() | atom(),
        "WorkGroupName" => String.t() | atom()
      }

  """
  @type prepared_statement() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prepared_statement_summary() :: %{
        "LastModifiedTime" => non_neg_integer(),
        "StatementName" => String.t() | atom()
      }

  """
  @type prepared_statement_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_capacity_assignment_configuration_input() :: %{
        required("CapacityAssignments") => list(capacity_assignment())
      }

  """
  @type put_capacity_assignment_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_capacity_assignment_configuration_output() :: %{}

  """
  @type put_capacity_assignment_configuration_output() :: %{}

  @typedoc """

  ## Example:

      query_execution() :: %{
        "CompatibilityContext" => compatibility_context(),
        "CompatibilityResult" => compatibility_result(),
        "EngineConfiguration" => engine_configuration(),
        "EngineVersion" => engine_version(),
        "ExecutionParameters" => list(String.t() | atom()),
        "ManagedQueryResultsConfiguration" => managed_query_results_configuration(),
        "Query" => String.t() | atom(),
        "QueryExecutionContext" => query_execution_context(),
        "QueryExecutionId" => String.t() | atom(),
        "QueryResultsS3AccessGrantsConfiguration" => query_results_s3_access_grants_configuration(),
        "ResultConfiguration" => result_configuration(),
        "ResultReuseConfiguration" => result_reuse_configuration(),
        "StatementType" => list(any()),
        "Statistics" => query_execution_statistics(),
        "Status" => query_execution_status(),
        "SubstatementType" => String.t() | atom(),
        "WorkGroup" => String.t() | atom()
      }

  """
  @type query_execution() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_execution_context() :: %{
        "Catalog" => String.t() | atom(),
        "Database" => String.t() | atom()
      }

  """
  @type query_execution_context() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_execution_statistics() :: %{
        "DataManifestLocation" => String.t() | atom(),
        "DataScannedInBytes" => float(),
        "DpuConsumedInMillis" => float(),
        "DpuCount" => float(),
        "EngineExecutionTimeInMillis" => float(),
        "QueryPlanningTimeInMillis" => float(),
        "QueryQueueTimeInMillis" => float(),
        "ResultReuseInformation" => result_reuse_information(),
        "ServicePreProcessingTimeInMillis" => float(),
        "ServiceProcessingTimeInMillis" => float(),
        "TotalExecutionTimeInMillis" => float()
      }

  """
  @type query_execution_statistics() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_execution_status() :: %{
        "AthenaError" => athena_error(),
        "CompletionDateTime" => non_neg_integer(),
        "State" => list(any()),
        "StateChangeReason" => String.t() | atom(),
        "SubmissionDateTime" => non_neg_integer()
      }

  """
  @type query_execution_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_results_s3_access_grants_configuration() :: %{
        "AuthenticationType" => list(any()),
        "CreateUserLevelPrefix" => boolean(),
        "EnableS3AccessGrants" => boolean()
      }

  """
  @type query_results_s3_access_grants_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_runtime_statistics() :: %{
        "OutputStage" => query_stage(),
        "Rows" => query_runtime_statistics_rows(),
        "Timeline" => query_runtime_statistics_timeline()
      }

  """
  @type query_runtime_statistics() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_runtime_statistics_rows() :: %{
        "InputBytes" => float(),
        "InputRows" => float(),
        "OutputBytes" => float(),
        "OutputRows" => float()
      }

  """
  @type query_runtime_statistics_rows() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_runtime_statistics_timeline() :: %{
        "EngineExecutionTimeInMillis" => float(),
        "QueryPlanningTimeInMillis" => float(),
        "QueryQueueTimeInMillis" => float(),
        "ServicePreProcessingTimeInMillis" => float(),
        "ServiceProcessingTimeInMillis" => float(),
        "TotalExecutionTimeInMillis" => float()
      }

  """
  @type query_runtime_statistics_timeline() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_stage() :: %{
        "ExecutionTime" => float(),
        "InputBytes" => float(),
        "InputRows" => float(),
        "OutputBytes" => float(),
        "OutputRows" => float(),
        "QueryStagePlan" => query_stage_plan_node(),
        "StageId" => float(),
        "State" => String.t() | atom(),
        "SubStages" => list(query_stage())
      }

  """
  @type query_stage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_stage_plan_node() :: %{
        "Children" => list(query_stage_plan_node()),
        "Identifier" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "RemoteSources" => list(String.t() | atom())
      }

  """
  @type query_stage_plan_node() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      range_not_satisfiable_exception() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type range_not_satisfiable_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "Message" => String.t() | atom(),
        "ResourceName" => String.t() | atom()
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      result_configuration() :: %{
        "AclConfiguration" => acl_configuration(),
        "EncryptionConfiguration" => encryption_configuration(),
        "ExpectedBucketOwner" => String.t() | atom(),
        "OutputLocation" => String.t() | atom()
      }

  """
  @type result_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      result_configuration_updates() :: %{
        "AclConfiguration" => acl_configuration(),
        "EncryptionConfiguration" => encryption_configuration(),
        "ExpectedBucketOwner" => String.t() | atom(),
        "OutputLocation" => String.t() | atom(),
        "RemoveAclConfiguration" => boolean(),
        "RemoveEncryptionConfiguration" => boolean(),
        "RemoveExpectedBucketOwner" => boolean(),
        "RemoveOutputLocation" => boolean()
      }

  """
  @type result_configuration_updates() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      result_reuse_by_age_configuration() :: %{
        "Enabled" => boolean(),
        "MaxAgeInMinutes" => integer()
      }

  """
  @type result_reuse_by_age_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      result_reuse_configuration() :: %{
        "ResultReuseByAgeConfiguration" => result_reuse_by_age_configuration()
      }

  """
  @type result_reuse_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      result_reuse_information() :: %{
        "ReusedPreviousResult" => boolean()
      }

  """
  @type result_reuse_information() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      result_set() :: %{
        "ResultSetMetadata" => result_set_metadata(),
        "Rows" => list(row())
      }

  """
  @type result_set() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      result_set_metadata() :: %{
        "ColumnInfo" => list(column_info())
      }

  """
  @type result_set_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      row() :: %{
        "Data" => list(datum())
      }

  """
  @type row() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_logging_configuration() :: %{
        "Enabled" => boolean(),
        "KmsKey" => String.t() | atom(),
        "LogLocation" => String.t() | atom()
      }

  """
  @type s3_logging_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      session_already_exists_exception() :: %{
        "Message" => String.t() | atom()
      }

  """
  @type session_already_exists_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      session_configuration() :: %{
        "EncryptionConfiguration" => encryption_configuration(),
        "ExecutionRole" => String.t() | atom(),
        "IdleTimeoutSeconds" => float(),
        "SessionIdleTimeoutInMinutes" => integer(),
        "WorkingDirectory" => String.t() | atom()
      }

  """
  @type session_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      session_statistics() :: %{
        "DpuExecutionInMillis" => float()
      }

  """
  @type session_statistics() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      session_status() :: %{
        "EndDateTime" => non_neg_integer(),
        "IdleSinceDateTime" => non_neg_integer(),
        "LastModifiedDateTime" => non_neg_integer(),
        "StartDateTime" => non_neg_integer(),
        "State" => list(any()),
        "StateChangeReason" => String.t() | atom()
      }

  """
  @type session_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      session_summary() :: %{
        "Description" => String.t() | atom(),
        "EngineVersion" => engine_version(),
        "NotebookVersion" => String.t() | atom(),
        "SessionId" => String.t() | atom(),
        "Status" => session_status()
      }

  """
  @type session_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_calculation_execution_request() :: %{
        optional("CalculationConfiguration") => calculation_configuration(),
        optional("ClientRequestToken") => String.t() | atom(),
        optional("CodeBlock") => String.t() | atom(),
        optional("Description") => String.t() | atom()
      }

  """
  @type start_calculation_execution_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_calculation_execution_response() :: %{
        "CalculationExecutionId" => String.t() | atom(),
        "State" => list(any())
      }

  """
  @type start_calculation_execution_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_query_execution_input() :: %{
        optional("ClientRequestToken") => String.t() | atom(),
        optional("EngineConfiguration") => engine_configuration(),
        optional("EngineVersion") => String.t() | atom(),
        optional("ExecutionParameters") => list(String.t() | atom()),
        optional("QueryExecutionContext") => query_execution_context(),
        optional("ResultConfiguration") => result_configuration(),
        optional("ResultReuseConfiguration") => result_reuse_configuration(),
        optional("WorkGroup") => String.t() | atom(),
        required("QueryString") => String.t() | atom()
      }

  """
  @type start_query_execution_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_query_execution_output() :: %{
        "QueryExecutionId" => String.t() | atom()
      }

  """
  @type start_query_execution_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_session_request() :: %{
        optional("ClientRequestToken") => String.t() | atom(),
        optional("CopyWorkGroupTags") => boolean(),
        optional("Description") => String.t() | atom(),
        optional("ExecutionRole") => String.t() | atom(),
        optional("MonitoringConfiguration") => monitoring_configuration(),
        optional("NotebookVersion") => String.t() | atom(),
        optional("SessionIdleTimeoutInMinutes") => integer(),
        optional("Tags") => list(tag()),
        required("EngineConfiguration") => engine_configuration()
      }

  """
  @type start_session_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_session_response() :: %{
        "SessionId" => String.t() | atom(),
        "State" => list(any())
      }

  """
  @type start_session_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stop_calculation_execution_request() :: %{}

  """
  @type stop_calculation_execution_request() :: %{}

  @typedoc """

  ## Example:

      stop_calculation_execution_response() :: %{
        "State" => list(any())
      }

  """
  @type stop_calculation_execution_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stop_query_execution_input() :: %{}

  """
  @type stop_query_execution_input() :: %{}

  @typedoc """

  ## Example:

      stop_query_execution_output() :: %{}

  """
  @type stop_query_execution_output() :: %{}

  @typedoc """

  ## Example:

      system_table_status() :: %{
        "Enabled" => boolean(),
        "TableName" => list(any())
      }

  """
  @type system_table_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      table_metadata() :: %{
        "Columns" => list(column()),
        "CreateTime" => non_neg_integer(),
        "LastAccessTime" => non_neg_integer(),
        "Name" => String.t() | atom(),
        "Parameters" => map(),
        "PartitionKeys" => list(column()),
        "TableType" => String.t() | atom()
      }

  """
  @type table_metadata() :: %{(String.t() | atom()) => any()}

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

      tag_resource_input() :: %{
        required("Tags") => list(tag())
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

      terminate_session_request() :: %{}

  """
  @type terminate_session_request() :: %{}

  @typedoc """

  ## Example:

      terminate_session_response() :: %{
        "State" => list(any())
      }

  """
  @type terminate_session_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      too_many_requests_exception() :: %{
        "Message" => String.t() | atom(),
        "Reason" => list(any())
      }

  """
  @type too_many_requests_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unprocessed_named_query_id() :: %{
        "ErrorCode" => String.t() | atom(),
        "ErrorMessage" => String.t() | atom(),
        "NamedQueryId" => String.t() | atom()
      }

  """
  @type unprocessed_named_query_id() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unprocessed_prepared_statement_name() :: %{
        "ErrorCode" => String.t() | atom(),
        "ErrorMessage" => String.t() | atom(),
        "StatementName" => String.t() | atom()
      }

  """
  @type unprocessed_prepared_statement_name() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unprocessed_query_execution_id() :: %{
        "ErrorCode" => String.t() | atom(),
        "ErrorMessage" => String.t() | atom(),
        "QueryExecutionId" => String.t() | atom()
      }

  """
  @type unprocessed_query_execution_id() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_input() :: %{
        required("TagKeys") => list(String.t() | atom())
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

      update_capacity_reservation_input() :: %{
        required("TargetDpus") => integer()
      }

  """
  @type update_capacity_reservation_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_capacity_reservation_output() :: %{}

  """
  @type update_capacity_reservation_output() :: %{}

  @typedoc """

  ## Example:

      update_data_catalog_input() :: %{
        optional("Description") => String.t() | atom(),
        optional("Parameters") => map(),
        required("Type") => list(any())
      }

  """
  @type update_data_catalog_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_data_catalog_output() :: %{}

  """
  @type update_data_catalog_output() :: %{}

  @typedoc """

  ## Example:

      update_named_query_input() :: %{
        optional("Description") => String.t() | atom(),
        required("Name") => String.t() | atom(),
        required("QueryString") => String.t() | atom()
      }

  """
  @type update_named_query_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_named_query_output() :: %{}

  """
  @type update_named_query_output() :: %{}

  @typedoc """

  ## Example:

      update_notebook_input() :: %{
        optional("ClientRequestToken") => String.t() | atom(),
        optional("SessionId") => String.t() | atom(),
        required("Payload") => String.t() | atom(),
        required("Type") => list(any())
      }

  """
  @type update_notebook_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_notebook_metadata_input() :: %{
        optional("ClientRequestToken") => String.t() | atom(),
        required("Name") => String.t() | atom()
      }

  """
  @type update_notebook_metadata_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_notebook_metadata_output() :: %{}

  """
  @type update_notebook_metadata_output() :: %{}

  @typedoc """

  ## Example:

      update_notebook_output() :: %{}

  """
  @type update_notebook_output() :: %{}

  @typedoc """

  ## Example:

      update_prepared_statement_input() :: %{
        optional("Description") => String.t() | atom(),
        required("QueryStatement") => String.t() | atom()
      }

  """
  @type update_prepared_statement_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_prepared_statement_output() :: %{}

  """
  @type update_prepared_statement_output() :: %{}

  @typedoc """

  ## Example:

      update_system_table_configuration_input() :: %{
        optional("KmsKeyArn") => String.t() | atom()
      }

  """
  @type update_system_table_configuration_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_system_table_configuration_output() :: %{
        "CreatedAt" => non_neg_integer(),
        "KmsKeyArn" => String.t() | atom(),
        "LastModifiedAt" => non_neg_integer(),
        "TableName" => list(any())
      }

  """
  @type update_system_table_configuration_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_work_group_input() :: %{
        optional("ConfigurationUpdates") => work_group_configuration_updates(),
        optional("Description") => String.t() | atom(),
        optional("State") => list(any())
      }

  """
  @type update_work_group_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_work_group_output() :: %{}

  """
  @type update_work_group_output() :: %{}

  @typedoc """

  ## Example:

      work_group() :: %{
        "Configuration" => work_group_configuration(),
        "CreationTime" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "IdentityCenterApplicationArn" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "State" => list(any())
      }

  """
  @type work_group() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      work_group_configuration() :: %{
        "AdditionalConfiguration" => String.t() | atom(),
        "BytesScannedCutoffPerQuery" => float(),
        "CustomerContentEncryptionConfiguration" => customer_content_encryption_configuration(),
        "EnableMinimumEncryptionConfiguration" => boolean(),
        "EnforceWorkGroupConfiguration" => boolean(),
        "EngineConfiguration" => engine_configuration(),
        "EngineVersion" => engine_version(),
        "ExecutionRole" => String.t() | atom(),
        "IdentityCenterConfiguration" => identity_center_configuration(),
        "ManagedQueryResultsConfiguration" => managed_query_results_configuration(),
        "MonitoringConfiguration" => monitoring_configuration(),
        "PublishCloudWatchMetricsEnabled" => boolean(),
        "QueryResultsS3AccessGrantsConfiguration" => query_results_s3_access_grants_configuration(),
        "RequesterPaysEnabled" => boolean(),
        "ResultConfiguration" => result_configuration(),
        "SystemTableStatuses" => list(system_table_status())
      }

  """
  @type work_group_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      work_group_configuration_updates() :: %{
        "AdditionalConfiguration" => String.t() | atom(),
        "BytesScannedCutoffPerQuery" => float(),
        "CustomerContentEncryptionConfiguration" => customer_content_encryption_configuration(),
        "EnableMinimumEncryptionConfiguration" => boolean(),
        "EnforceWorkGroupConfiguration" => boolean(),
        "EngineConfiguration" => engine_configuration(),
        "EngineVersion" => engine_version(),
        "ExecutionRole" => String.t() | atom(),
        "ManagedQueryResultsConfigurationUpdates" => managed_query_results_configuration_updates(),
        "MonitoringConfiguration" => monitoring_configuration(),
        "PublishCloudWatchMetricsEnabled" => boolean(),
        "QueryResultsS3AccessGrantsConfiguration" => query_results_s3_access_grants_configuration(),
        "RemoveBytesScannedCutoffPerQuery" => boolean(),
        "RemoveCustomerContentEncryptionConfiguration" => boolean(),
        "RequesterPaysEnabled" => boolean(),
        "ResultConfigurationUpdates" => result_configuration_updates()
      }

  """
  @type work_group_configuration_updates() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      work_group_summary() :: %{
        "CreationTime" => non_neg_integer(),
        "Description" => String.t() | atom(),
        "EngineVersion" => engine_version(),
        "IdentityCenterApplicationArn" => String.t() | atom(),
        "Name" => String.t() | atom(),
        "State" => list(any())
      }

  """
  @type work_group_summary() :: %{(String.t() | atom()) => any()}

  @type batch_get_named_query_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type batch_get_prepared_statement_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type batch_get_query_execution_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type cancel_capacity_reservation_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type create_capacity_reservation_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type create_data_catalog_errors() :: invalid_request_exception() | internal_server_exception()

  @type create_named_query_errors() :: invalid_request_exception() | internal_server_exception()

  @type create_notebook_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type create_prepared_statement_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type create_presigned_notebook_url_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type create_system_table_configuration_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type create_work_group_errors() :: invalid_request_exception() | internal_server_exception()

  @type delete_capacity_reservation_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type delete_data_catalog_errors() :: invalid_request_exception() | internal_server_exception()

  @type delete_named_query_errors() :: invalid_request_exception() | internal_server_exception()

  @type delete_notebook_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type delete_prepared_statement_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type delete_system_table_configuration_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type delete_work_group_errors() :: invalid_request_exception() | internal_server_exception()

  @type export_notebook_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_calculation_execution_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_calculation_execution_code_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_calculation_execution_status_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_capacity_assignment_configuration_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type get_capacity_reservation_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type get_data_catalog_errors() :: invalid_request_exception() | internal_server_exception()

  @type get_database_errors() ::
          metadata_exception() | invalid_request_exception() | internal_server_exception()

  @type get_named_query_errors() :: invalid_request_exception() | internal_server_exception()

  @type get_notebook_metadata_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_prepared_statement_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_query_execution_errors() :: invalid_request_exception() | internal_server_exception()

  @type get_query_result_stream_errors() ::
          too_many_requests_exception()
          | range_not_satisfiable_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_query_results_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_query_runtime_statistics_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type get_resource_dashboard_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_session_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_session_endpoint_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_session_status_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_system_table_configuration_errors() ::
          too_many_requests_exception()
          | resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type get_table_metadata_errors() ::
          metadata_exception() | invalid_request_exception() | internal_server_exception()

  @type get_work_group_errors() :: invalid_request_exception() | internal_server_exception()

  @type import_notebook_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type list_application_d_p_u_sizes_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type list_calculation_executions_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type list_capacity_reservations_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type list_data_catalogs_errors() :: invalid_request_exception() | internal_server_exception()

  @type list_databases_errors() ::
          metadata_exception() | invalid_request_exception() | internal_server_exception()

  @type list_engine_versions_errors() :: invalid_request_exception() | internal_server_exception()

  @type list_executors_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type list_named_queries_errors() :: invalid_request_exception() | internal_server_exception()

  @type list_notebook_metadata_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type list_notebook_sessions_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type list_prepared_statements_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type list_query_executions_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type list_sessions_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type list_system_table_statuses_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type list_table_metadata_errors() ::
          metadata_exception() | invalid_request_exception() | internal_server_exception()

  @type list_tags_for_resource_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type list_work_groups_errors() :: invalid_request_exception() | internal_server_exception()

  @type put_capacity_assignment_configuration_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type start_calculation_execution_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type start_query_execution_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type start_session_errors() ::
          too_many_requests_exception()
          | session_already_exists_exception()
          | resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type stop_calculation_execution_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type stop_query_execution_errors() :: invalid_request_exception() | internal_server_exception()

  @type tag_resource_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type terminate_session_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type untag_resource_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type update_capacity_reservation_errors() ::
          invalid_request_exception() | internal_server_exception()

  @type update_data_catalog_errors() :: invalid_request_exception() | internal_server_exception()

  @type update_named_query_errors() :: invalid_request_exception() | internal_server_exception()

  @type update_notebook_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type update_notebook_metadata_errors() ::
          too_many_requests_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type update_prepared_statement_errors() ::
          resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type update_system_table_configuration_errors() ::
          too_many_requests_exception()
          | resource_not_found_exception()
          | invalid_request_exception()
          | internal_server_exception()

  @type update_work_group_errors() :: invalid_request_exception() | internal_server_exception()

  def metadata do
    %{
      api_version: "2017-05-18",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "athena",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "Athena",
      signature_version: "v4",
      signing_name: "athena",
      target_prefix: nil
    }
  end

  @doc """
  Returns the details of a single named query or a list of up to 50 queries, which
  you
  provide as an array of query ID strings.

  Requires you to have access to the workgroup in
  which the queries were saved. Use `ListNamedQueriesInput` to get the
  list of named query IDs in the specified workgroup. If information could not be
  retrieved for a submitted query ID, information about the query ID submitted is
  listed
  under `UnprocessedNamedQueryId`. Named queries differ from executed
  queries. Use `BatchGetQueryExecutionInput` to get details about each
  unique query execution, and `ListQueryExecutionsInput` to get a list of
  query execution IDs.
  """
  @spec batch_get_named_query(map(), batch_get_named_query_input(), list()) ::
          {:ok, batch_get_named_query_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_get_named_query_errors()}
  def batch_get_named_query(%Client{} = client, input, options \\ []) do
    url_path = "/batch-get-named-queries"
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
  Returns the details of a single prepared statement or a list of up to 256
  prepared
  statements for the array of prepared statement names that you provide.

  Requires you to
  have access to the workgroup to which the prepared statements belong. If a
  prepared
  statement cannot be retrieved for the name specified, the statement is listed in
  `UnprocessedPreparedStatementNames`.
  """
  @spec batch_get_prepared_statement(
          map(),
          String.t() | atom(),
          batch_get_prepared_statement_input(),
          list()
        ) ::
          {:ok, batch_get_prepared_statement_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_get_prepared_statement_errors()}
  def batch_get_prepared_statement(%Client{} = client, work_group, input, options \\ []) do
    url_path = "/workgroups/#{AWS.Util.encode_uri(work_group)}/batch-get-prepared-statements"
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
  Returns the details of a single query execution or a list of up to 50 query
  executions, which you provide as an array of query execution ID strings.

  Requires you to
  have access to the workgroup in which the queries ran. To get a list of query
  execution
  IDs, use `ListQueryExecutionsInput$WorkGroup`. Query executions differ
  from named (saved) queries. Use `BatchGetNamedQueryInput` to get details
  about named queries.
  """
  @spec batch_get_query_execution(map(), batch_get_query_execution_input(), list()) ::
          {:ok, batch_get_query_execution_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_get_query_execution_errors()}
  def batch_get_query_execution(%Client{} = client, input, options \\ []) do
    url_path = "/batch-get-query-executions"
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
  Cancels the capacity reservation with the specified name.

  Cancelled reservations
  remain in your account and will be deleted 45 days after cancellation. During
  the 45
  days, you cannot re-purpose or reuse a reservation that has been cancelled, but
  you can
  refer to its tags and view it for historical reference.
  """
  @spec cancel_capacity_reservation(
          map(),
          String.t() | atom(),
          cancel_capacity_reservation_input(),
          list()
        ) ::
          {:ok, cancel_capacity_reservation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, cancel_capacity_reservation_errors()}
  def cancel_capacity_reservation(%Client{} = client, name, input, options \\ []) do
    url_path = "/capacity-reservations/#{AWS.Util.encode_uri(name)}/cancel"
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
  Creates a capacity reservation with the specified name and number of requested
  data
  processing units.
  """
  @spec create_capacity_reservation(map(), create_capacity_reservation_input(), list()) ::
          {:ok, create_capacity_reservation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_capacity_reservation_errors()}
  def create_capacity_reservation(%Client{} = client, input, options \\ []) do
    url_path = "/capacity-reservations"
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
  Creates (registers) a data catalog with the specified name and properties.

  Catalogs
  created are visible to all users of the same Amazon Web Services account.

  For a `FEDERATED` catalog, this API operation creates the following
  resources.

    *
  CFN Stack Name with a maximum length of 128 characters and prefix
  `athenafederatedcatalog-CATALOG_NAME_SANITIZED` with length 23
  characters.

    *
  Lambda Function Name with a maximum length of 64 characters and prefix
  `athenafederatedcatalog_CATALOG_NAME_SANITIZED` with length 23
  characters.

    *
  Glue Connection Name with a maximum length of 255 characters and a prefix
  `athenafederatedcatalog_CATALOG_NAME_SANITIZED` with length 23
  characters.
  """
  @spec create_data_catalog(map(), create_data_catalog_input(), list()) ::
          {:ok, create_data_catalog_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_data_catalog_errors()}
  def create_data_catalog(%Client{} = client, input, options \\ []) do
    url_path = "/data-catalogs"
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
  Creates a named query in the specified workgroup.

  Requires that you have access to the
  workgroup.
  """
  @spec create_named_query(map(), create_named_query_input(), list()) ::
          {:ok, create_named_query_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_named_query_errors()}
  def create_named_query(%Client{} = client, input, options \\ []) do
    url_path = "/named-queries"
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
  Creates an empty `ipynb` file in the specified Apache Spark enabled
  workgroup.

  Throws an error if a file in the workgroup with the same name already
  exists.
  """
  @spec create_notebook(map(), String.t() | atom(), create_notebook_input(), list()) ::
          {:ok, create_notebook_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_notebook_errors()}
  def create_notebook(%Client{} = client, work_group, input, options \\ []) do
    url_path = "/workgroups/#{AWS.Util.encode_uri(work_group)}/notebooks"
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
  Creates a prepared statement for use with SQL queries in Athena.
  """
  @spec create_prepared_statement(
          map(),
          String.t() | atom(),
          create_prepared_statement_input(),
          list()
        ) ::
          {:ok, create_prepared_statement_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_prepared_statement_errors()}
  def create_prepared_statement(%Client{} = client, work_group, input, options \\ []) do
    url_path = "/workgroups/#{AWS.Util.encode_uri(work_group)}/prepared-statements"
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
  Gets an authentication token and the URL at which the notebook can be accessed.

  During
  programmatic access, `CreatePresignedNotebookUrl` must be called every 10
  minutes to refresh the authentication token. For information about granting
  programmatic
  access, see [Grant programmatic
  access](https://docs.aws.amazon.com/athena/latest/ug/setting-up.html#setting-up-grant-programmatic-access).
  """
  @spec create_presigned_notebook_url(
          map(),
          String.t() | atom(),
          create_presigned_notebook_url_request(),
          list()
        ) ::
          {:ok, create_presigned_notebook_url_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_presigned_notebook_url_errors()}
  def create_presigned_notebook_url(%Client{} = client, session_id, input, options \\ []) do
    url_path = "/sessions/#{AWS.Util.encode_uri(session_id)}/presigned-notebook-url"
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
  Enables system tables for the current account.

  System tables are enabled or disabled for
  the entire account: creating this configuration enables them. If a configuration
  already exists, use `UpdateSystemTableConfiguration` to update it.
  """
  @spec create_system_table_configuration(
          map(),
          create_system_table_configuration_input(),
          list()
        ) ::
          {:ok, create_system_table_configuration_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_system_table_configuration_errors()}
  def create_system_table_configuration(%Client{} = client, input, options \\ []) do
    url_path = "/system-tables/configurations"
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
  Creates a workgroup with the specified name.

  A workgroup can be an Apache Spark
  enabled workgroup or an Athena SQL workgroup.
  """
  @spec create_work_group(map(), create_work_group_input(), list()) ::
          {:ok, create_work_group_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_work_group_errors()}
  def create_work_group(%Client{} = client, input, options \\ []) do
    url_path = "/workgroups"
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
  Deletes a cancelled capacity reservation.

  A reservation must be cancelled before it
  can be deleted. A deleted reservation is immediately removed from your account
  and can
  no longer be referenced, including by its ARN. A deleted reservation cannot be
  called by
  `GetCapacityReservation`, and deleted reservations do not appear in the
  output of `ListCapacityReservations`.
  """
  @spec delete_capacity_reservation(
          map(),
          String.t() | atom(),
          delete_capacity_reservation_input(),
          list()
        ) ::
          {:ok, delete_capacity_reservation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_capacity_reservation_errors()}
  def delete_capacity_reservation(%Client{} = client, name, input, options \\ []) do
    url_path = "/capacity-reservations/#{AWS.Util.encode_uri(name)}"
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
  Deletes a data catalog.
  """
  @spec delete_data_catalog(map(), String.t() | atom(), delete_data_catalog_input(), list()) ::
          {:ok, delete_data_catalog_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_data_catalog_errors()}
  def delete_data_catalog(%Client{} = client, name, input, options \\ []) do
    url_path = "/data-catalogs/#{AWS.Util.encode_uri(name)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"DeleteCatalogOnly", "DeleteCatalogOnly"}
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
  Deletes the named query if you have access to the workgroup in which the query
  was
  saved.
  """
  @spec delete_named_query(map(), String.t() | atom(), delete_named_query_input(), list()) ::
          {:ok, delete_named_query_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_named_query_errors()}
  def delete_named_query(%Client{} = client, named_query_id, input, options \\ []) do
    url_path = "/named-queries/#{AWS.Util.encode_uri(named_query_id)}"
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
  Deletes the specified notebook.
  """
  @spec delete_notebook(map(), String.t() | atom(), delete_notebook_input(), list()) ::
          {:ok, delete_notebook_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_notebook_errors()}
  def delete_notebook(%Client{} = client, notebook_id, input, options \\ []) do
    url_path = "/notebooks/#{AWS.Util.encode_uri(notebook_id)}"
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
  Deletes the prepared statement with the specified name from the specified
  workgroup.
  """
  @spec delete_prepared_statement(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_prepared_statement_input(),
          list()
        ) ::
          {:ok, delete_prepared_statement_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_prepared_statement_errors()}
  def delete_prepared_statement(
        %Client{} = client,
        statement_name,
        work_group,
        input,
        options \\ []
      ) do
    url_path =
      "/workgroups/#{AWS.Util.encode_uri(work_group)}/prepared-statements/#{AWS.Util.encode_uri(statement_name)}"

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
  Disables system tables for the current account by deleting the account-level
  configuration.

  If the configuration doesn't exist, the operation succeeds without making
  any changes. The system table and previously published data are left intact.
  """
  @spec delete_system_table_configuration(
          map(),
          String.t() | atom(),
          delete_system_table_configuration_input(),
          list()
        ) ::
          {:ok, delete_system_table_configuration_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_system_table_configuration_errors()}
  def delete_system_table_configuration(%Client{} = client, table_name, input, options \\ []) do
    url_path = "/system-tables/configurations/#{AWS.Util.encode_uri(table_name)}"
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
  Deletes the workgroup with the specified name.

  The primary workgroup cannot be
  deleted.
  """
  @spec delete_work_group(map(), String.t() | atom(), delete_work_group_input(), list()) ::
          {:ok, delete_work_group_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_work_group_errors()}
  def delete_work_group(%Client{} = client, work_group, input, options \\ []) do
    url_path = "/workgroups/#{AWS.Util.encode_uri(work_group)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"RecursiveDeleteOption", "RecursiveDeleteOption"}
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
  Exports the specified notebook and its metadata.
  """
  @spec export_notebook(map(), String.t() | atom(), list()) ::
          {:ok, export_notebook_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, export_notebook_errors()}
  def export_notebook(%Client{} = client, notebook_id, options \\ []) do
    url_path = "/notebooks/#{AWS.Util.encode_uri(notebook_id)}/export"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Describes a previously submitted calculation execution.
  """
  @spec get_calculation_execution(map(), String.t() | atom(), list()) ::
          {:ok, get_calculation_execution_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_calculation_execution_errors()}
  def get_calculation_execution(%Client{} = client, calculation_execution_id, options \\ []) do
    url_path = "/calculations/#{AWS.Util.encode_uri(calculation_execution_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the unencrypted code that was executed for the calculation.
  """
  @spec get_calculation_execution_code(map(), String.t() | atom(), list()) ::
          {:ok, get_calculation_execution_code_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_calculation_execution_code_errors()}
  def get_calculation_execution_code(%Client{} = client, calculation_execution_id, options \\ []) do
    url_path = "/calculations/#{AWS.Util.encode_uri(calculation_execution_id)}/code"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the status of a current calculation.
  """
  @spec get_calculation_execution_status(map(), String.t() | atom(), list()) ::
          {:ok, get_calculation_execution_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_calculation_execution_status_errors()}
  def get_calculation_execution_status(
        %Client{} = client,
        calculation_execution_id,
        options \\ []
      ) do
    url_path = "/calculations/#{AWS.Util.encode_uri(calculation_execution_id)}/status"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the capacity assignment configuration for a capacity reservation, if one
  exists.
  """
  @spec get_capacity_assignment_configuration(map(), String.t() | atom(), list()) ::
          {:ok, get_capacity_assignment_configuration_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_capacity_assignment_configuration_errors()}
  def get_capacity_assignment_configuration(
        %Client{} = client,
        capacity_reservation_name,
        options \\ []
      ) do
    url_path =
      "/capacity-reservations/#{AWS.Util.encode_uri(capacity_reservation_name)}/assignment-configuration"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about the capacity reservation with the specified name.
  """
  @spec get_capacity_reservation(map(), String.t() | atom(), list()) ::
          {:ok, get_capacity_reservation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_capacity_reservation_errors()}
  def get_capacity_reservation(%Client{} = client, name, options \\ []) do
    url_path = "/capacity-reservations/#{AWS.Util.encode_uri(name)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the specified data catalog.
  """
  @spec get_data_catalog(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_data_catalog_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_data_catalog_errors()}
  def get_data_catalog(%Client{} = client, name, work_group \\ nil, options \\ []) do
    url_path = "/data-catalogs/#{AWS.Util.encode_uri(name)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(work_group) do
        [{"WorkGroup", work_group} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a database object for the specified database and data catalog.
  """
  @spec get_database(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_database_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_database_errors()}
  def get_database(
        %Client{} = client,
        catalog_name,
        database_name,
        work_group \\ nil,
        options \\ []
      ) do
    url_path =
      "/data-catalogs/#{AWS.Util.encode_uri(catalog_name)}/databases/#{AWS.Util.encode_uri(database_name)}"

    headers = []
    query_params = []

    query_params =
      if !is_nil(work_group) do
        [{"WorkGroup", work_group} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about a single query.

  Requires that you have access to the
  workgroup in which the query was saved.
  """
  @spec get_named_query(map(), String.t() | atom(), list()) ::
          {:ok, get_named_query_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_named_query_errors()}
  def get_named_query(%Client{} = client, named_query_id, options \\ []) do
    url_path = "/named-queries/#{AWS.Util.encode_uri(named_query_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves notebook metadata for the specified notebook ID.
  """
  @spec get_notebook_metadata(map(), String.t() | atom(), list()) ::
          {:ok, get_notebook_metadata_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_notebook_metadata_errors()}
  def get_notebook_metadata(%Client{} = client, notebook_id, options \\ []) do
    url_path = "/notebooks/#{AWS.Util.encode_uri(notebook_id)}/metadata"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the prepared statement with the specified name from the specified
  workgroup.
  """
  @spec get_prepared_statement(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_prepared_statement_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_prepared_statement_errors()}
  def get_prepared_statement(%Client{} = client, statement_name, work_group, options \\ []) do
    url_path =
      "/workgroups/#{AWS.Util.encode_uri(work_group)}/prepared-statements/#{AWS.Util.encode_uri(statement_name)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about a single execution of a query if you have access to
  the
  workgroup in which the query ran.

  Each time a query executes, information about the
  query execution is saved with a unique ID.
  """
  @spec get_query_execution(map(), String.t() | atom(), list()) ::
          {:ok, get_query_execution_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_query_execution_errors()}
  def get_query_execution(%Client{} = client, query_execution_id, options \\ []) do
    url_path = "/query-executions/#{AWS.Util.encode_uri(query_execution_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns query results as a raw binary stream for a single query execution
  specified by
  `QueryExecutionId`.

  Streams the raw result data in Apache Arrow
  Inter-Process Communication (IPC) Stream format without transformation.
  Use `StartQueryExecution` to run a query.
  """
  @spec get_query_result_stream(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_query_result_stream_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_query_result_stream_errors()}
  def get_query_result_stream(%Client{} = client, query_execution_id, range \\ nil, options \\ []) do
    url_path = "/query-executions/#{AWS.Util.encode_uri(query_execution_id)}/result-stream"
    headers = []

    headers =
      if !is_nil(range) do
        [{"Range", range} | headers]
      else
        headers
      end

    query_params = []

    options =
      Keyword.put(
        options,
        :response_header_parameters,
        [
          {"Accept-Ranges", "AcceptRanges"},
          {"Content-Range", "ContentRange"},
          {"Content-Type", "ContentType"}
        ]
      )

    options =
      Keyword.put(
        options,
        :receive_body_as_binary?,
        true
      )

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Streams the results of a single query execution specified by
  `QueryExecutionId` from the Athena query results location in
  Amazon S3.

  For more information, see [Working with query results, recent queries, and output files](https://docs.aws.amazon.com/athena/latest/ug/querying.html) in the
  *Amazon Athena User Guide*.
  This request does not execute the query but returns results. Use
  `StartQueryExecution` to run a query.

  To stream query results successfully, the IAM principal with permission to call
  `GetQueryResults` also must have permissions to the Amazon S3
  `GetObject` action for the Athena query results location.

  IAM principals with permission to the Amazon S3
  `GetObject` action for the query results location are able to retrieve
  query results from Amazon S3 even if permission to the
  `GetQueryResults` action is denied. To restrict user or role access,
  ensure that Amazon S3 permissions to the Athena query location
  are denied.
  """
  @spec get_query_results(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_query_results_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_query_results_errors()}
  def get_query_results(
        %Client{} = client,
        query_execution_id,
        max_results \\ nil,
        next_token \\ nil,
        query_result_type \\ nil,
        options \\ []
      ) do
    url_path = "/query-executions/#{AWS.Util.encode_uri(query_execution_id)}/results"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(query_result_type) do
        [{"QueryResultType", query_result_type} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns query execution runtime statistics related to a single execution of a
  query if
  you have access to the workgroup in which the query ran.

  Statistics from the
  `Timeline` section of the response object are available as soon as
  `QueryExecutionStatus$State` is in a SUCCEEDED or FAILED state. The
  remaining non-timeline statistics in the response (like stage-level input and
  output row
  count and data size) are updated asynchronously and may not be available
  immediately
  after a query completes or, in some cases, may not be returned. The non-timeline
  statistics are also not included when a query has row-level filters defined in
  Lake Formation.
  """
  @spec get_query_runtime_statistics(map(), String.t() | atom(), list()) ::
          {:ok, get_query_runtime_statistics_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_query_runtime_statistics_errors()}
  def get_query_runtime_statistics(%Client{} = client, query_execution_id, options \\ []) do
    url_path = "/query-executions/#{AWS.Util.encode_uri(query_execution_id)}/runtime-statistics"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the Live UI/Persistence UI for a session.
  """
  @spec get_resource_dashboard(map(), String.t() | atom(), list()) ::
          {:ok, get_resource_dashboard_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_resource_dashboard_errors()}
  def get_resource_dashboard(%Client{} = client, resource_arn, options \\ []) do
    url_path = "/resource-dashboard/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the full details of a previously created session, including the session
  status
  and configuration.
  """
  @spec get_session(map(), String.t() | atom(), list()) ::
          {:ok, get_session_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_session_errors()}
  def get_session(%Client{} = client, session_id, options \\ []) do
    url_path = "/sessions/#{AWS.Util.encode_uri(session_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets a connection endpoint and authentication token for a given session Id.
  """
  @spec get_session_endpoint(map(), String.t() | atom(), list()) ::
          {:ok, get_session_endpoint_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_session_endpoint_errors()}
  def get_session_endpoint(%Client{} = client, session_id, options \\ []) do
    url_path = "/sessions/#{AWS.Util.encode_uri(session_id)}/endpoint"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets the current status of a session.
  """
  @spec get_session_status(map(), String.t() | atom(), list()) ::
          {:ok, get_session_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_session_status_errors()}
  def get_session_status(%Client{} = client, session_id, options \\ []) do
    url_path = "/sessions/#{AWS.Util.encode_uri(session_id)}/status"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the account-level system tables configuration.

  Fails with a
  `ResourceNotFoundException` if system tables are not enabled for the
  account.
  """
  @spec get_system_table_configuration(map(), String.t() | atom(), list()) ::
          {:ok, get_system_table_configuration_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_system_table_configuration_errors()}
  def get_system_table_configuration(%Client{} = client, table_name, options \\ []) do
    url_path = "/system-tables/configurations/#{AWS.Util.encode_uri(table_name)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns table metadata for the specified catalog, database, and table.
  """
  @spec get_table_metadata(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_table_metadata_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_table_metadata_errors()}
  def get_table_metadata(
        %Client{} = client,
        catalog_name,
        database_name,
        table_name,
        work_group \\ nil,
        options \\ []
      ) do
    url_path =
      "/data-catalogs/#{AWS.Util.encode_uri(catalog_name)}/databases/#{AWS.Util.encode_uri(database_name)}/tables/#{AWS.Util.encode_uri(table_name)}"

    headers = []
    query_params = []

    query_params =
      if !is_nil(work_group) do
        [{"WorkGroup", work_group} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns information about the workgroup with the specified name.
  """
  @spec get_work_group(map(), String.t() | atom(), list()) ::
          {:ok, get_work_group_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_work_group_errors()}
  def get_work_group(%Client{} = client, work_group, options \\ []) do
    url_path = "/workgroups/#{AWS.Util.encode_uri(work_group)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Imports a single `ipynb` file to a Spark enabled workgroup.

  To import the
  notebook, the request must specify a value for either `Payload` or
  `NoteBookS3LocationUri`. If neither is specified or both are specified,
  an `InvalidRequestException` occurs. The maximum file size that can be
  imported is 10 megabytes. If an `ipynb` file with the same name already
  exists in the workgroup, throws an error.
  """
  @spec import_notebook(map(), String.t() | atom(), import_notebook_input(), list()) ::
          {:ok, import_notebook_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, import_notebook_errors()}
  def import_notebook(%Client{} = client, work_group, input, options \\ []) do
    url_path = "/workgroups/#{AWS.Util.encode_uri(work_group)}/notebooks/import"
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
  Returns the supported DPU sizes for the supported application runtimes (for
  example,
  `Athena notebook version 1`).
  """
  @spec list_application_d_p_u_sizes(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_application_d_p_u_sizes_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_application_d_p_u_sizes_errors()}
  def list_application_d_p_u_sizes(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/application-dpu-sizes"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the calculations that have been submitted to a session in descending
  order.

  Newer calculations are listed first; older calculations are listed later.
  """
  @spec list_calculation_executions(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_calculation_executions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_calculation_executions_errors()}
  def list_calculation_executions(
        %Client{} = client,
        session_id,
        max_results \\ nil,
        next_token \\ nil,
        state_filter \\ nil,
        options \\ []
      ) do
    url_path = "/sessions/#{AWS.Util.encode_uri(session_id)}/calculations"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(state_filter) do
        [{"StateFilter", state_filter} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the capacity reservations for the current account.
  """
  @spec list_capacity_reservations(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_capacity_reservations_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_capacity_reservations_errors()}
  def list_capacity_reservations(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/capacity-reservations"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the data catalogs in the current Amazon Web Services account.

  In the Athena console, data catalogs are listed as "data sources" on
  the **Data sources** page under the **Data source name** column.
  """
  @spec list_data_catalogs(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_data_catalogs_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_data_catalogs_errors()}
  def list_data_catalogs(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        work_group \\ nil,
        options \\ []
      ) do
    url_path = "/data-catalogs"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(work_group) do
        [{"WorkGroup", work_group} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the databases in the specified data catalog.
  """
  @spec list_databases(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_databases_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_databases_errors()}
  def list_databases(
        %Client{} = client,
        catalog_name,
        attributes_to_get \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        work_group \\ nil,
        options \\ []
      ) do
    url_path = "/data-catalogs/#{AWS.Util.encode_uri(catalog_name)}/databases"
    headers = []
    query_params = []

    query_params =
      if !is_nil(attributes_to_get) do
        [{"AttributesToGet", attributes_to_get} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(work_group) do
        [{"WorkGroup", work_group} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns a list of engine versions that are available to choose from, including
  the
  Auto option.
  """
  @spec list_engine_versions(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_engine_versions_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_engine_versions_errors()}
  def list_engine_versions(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/engine-versions"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists, in descending order, the executors that joined a session.

  Newer executors are
  listed first; older executors are listed later. The result can be optionally
  filtered by
  state.
  """
  @spec list_executors(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_executors_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_executors_errors()}
  def list_executors(
        %Client{} = client,
        session_id,
        executor_state_filter \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/sessions/#{AWS.Util.encode_uri(session_id)}/executors"
    headers = []
    query_params = []

    query_params =
      if !is_nil(executor_state_filter) do
        [{"ExecutorStateFilter", executor_state_filter} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Provides a list of available query IDs only for queries saved in the specified
  workgroup.

  Requires that you have access to the specified workgroup. If a workgroup is
  not specified, lists the saved queries for the primary workgroup.
  """
  @spec list_named_queries(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_named_queries_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_named_queries_errors()}
  def list_named_queries(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        work_group \\ nil,
        options \\ []
      ) do
    url_path = "/named-queries"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(work_group) do
        [{"WorkGroup", work_group} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Displays the notebook files for the specified workgroup in paginated format.
  """
  @spec list_notebook_metadata(map(), String.t() | atom(), list_notebook_metadata_input(), list()) ::
          {:ok, list_notebook_metadata_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_notebook_metadata_errors()}
  def list_notebook_metadata(%Client{} = client, work_group, input, options \\ []) do
    url_path = "/workgroups/#{AWS.Util.encode_uri(work_group)}/notebooks/list"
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
  Lists, in descending order, the sessions that have been created in a notebook
  that are
  in an active state like `CREATING`, `CREATED`, `IDLE`
  or `BUSY`.

  Newer sessions are listed first; older sessions are listed
  later.
  """
  @spec list_notebook_sessions(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_notebook_sessions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_notebook_sessions_errors()}
  def list_notebook_sessions(
        %Client{} = client,
        notebook_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/notebooks/#{AWS.Util.encode_uri(notebook_id)}/sessions"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the prepared statements in the specified workgroup.
  """
  @spec list_prepared_statements(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_prepared_statements_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_prepared_statements_errors()}
  def list_prepared_statements(
        %Client{} = client,
        work_group,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/workgroups/#{AWS.Util.encode_uri(work_group)}/prepared-statements"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Provides a list of available query execution IDs for the queries in the
  specified
  workgroup.

  Athena keeps a query history for 45 days. If a workgroup is not
  specified, returns a list of query execution IDs for the primary workgroup.
  Requires you
  to have access to the workgroup in which the queries ran.
  """
  @spec list_query_executions(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_query_executions_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_query_executions_errors()}
  def list_query_executions(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        work_group \\ nil,
        options \\ []
      ) do
    url_path = "/query-executions"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(work_group) do
        [{"WorkGroup", work_group} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the sessions in a workgroup that are in an active state like
  `CREATING`, `CREATED`, `IDLE`, or
  `BUSY`.

  Newer sessions are listed first; older sessions are listed
  later.
  """
  @spec list_sessions(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_sessions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_sessions_errors()}
  def list_sessions(
        %Client{} = client,
        work_group,
        max_results \\ nil,
        next_token \\ nil,
        state_filter \\ nil,
        options \\ []
      ) do
    url_path = "/workgroups/#{AWS.Util.encode_uri(work_group)}/sessions"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(state_filter) do
        [{"StateFilter", state_filter} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the system tables that the account-level configuration activates, along
  with
  whether each is currently enabled.

  Because system tables are enabled at the account
  level, every entry reflects the same account-wide state.
  """
  @spec list_system_table_statuses(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_system_table_statuses_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_system_table_statuses_errors()}
  def list_system_table_statuses(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/system-tables/statuses"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the metadata for the tables in the specified data catalog database.
  """
  @spec list_table_metadata(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_table_metadata_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_table_metadata_errors()}
  def list_table_metadata(
        %Client{} = client,
        catalog_name,
        database_name,
        attributes_to_get \\ nil,
        expression \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        work_group \\ nil,
        options \\ []
      ) do
    url_path =
      "/data-catalogs/#{AWS.Util.encode_uri(catalog_name)}/databases/#{AWS.Util.encode_uri(database_name)}/tables"

    headers = []
    query_params = []

    query_params =
      if !is_nil(attributes_to_get) do
        [{"AttributesToGet", attributes_to_get} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(expression) do
        [{"Expression", expression} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(work_group) do
        [{"WorkGroup", work_group} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the tags associated with an Athena resource.
  """
  @spec list_tags_for_resource(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_tags_for_resource_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_tags_for_resource_errors()}
  def list_tags_for_resource(
        %Client{} = client,
        resource_arn,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/tags/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists available workgroups for the account.
  """
  @spec list_work_groups(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_work_groups_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_work_groups_errors()}
  def list_work_groups(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/workgroups"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"MaxResults", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"NextToken", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Puts a new capacity assignment configuration for a specified capacity
  reservation.

  If
  a capacity assignment configuration already exists for the capacity reservation,
  replaces the existing capacity assignment configuration.
  """
  @spec put_capacity_assignment_configuration(
          map(),
          String.t() | atom(),
          put_capacity_assignment_configuration_input(),
          list()
        ) ::
          {:ok, put_capacity_assignment_configuration_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_capacity_assignment_configuration_errors()}
  def put_capacity_assignment_configuration(
        %Client{} = client,
        capacity_reservation_name,
        input,
        options \\ []
      ) do
    url_path =
      "/capacity-reservations/#{AWS.Util.encode_uri(capacity_reservation_name)}/assignment-configuration"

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
  Submits calculations for execution within a session.

  You can supply the code to run as
  an inline code block within the request.

  The request syntax requires the `StartCalculationExecutionRequest$CodeBlock`
  parameter or the `CalculationConfiguration$CodeBlock` parameter, but not both.
  Because
  `CalculationConfiguration$CodeBlock` is deprecated, use the
  `StartCalculationExecutionRequest$CodeBlock` parameter
  instead.
  """
  @spec start_calculation_execution(
          map(),
          String.t() | atom(),
          start_calculation_execution_request(),
          list()
        ) ::
          {:ok, start_calculation_execution_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_calculation_execution_errors()}
  def start_calculation_execution(%Client{} = client, session_id, input, options \\ []) do
    url_path = "/sessions/#{AWS.Util.encode_uri(session_id)}/calculations"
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
  Runs the SQL query statements contained in the `Query`.

  Requires you to
  have access to the workgroup in which the query ran. Running queries against an
  external
  catalog requires `GetDataCatalog` permission to the catalog. For code
  samples using the Amazon Web Services SDK for Java, see [Examples and Code Samples](http://docs.aws.amazon.com/athena/latest/ug/code-samples.html) in
  the *Amazon Athena User
  Guide*.
  """
  @spec start_query_execution(map(), start_query_execution_input(), list()) ::
          {:ok, start_query_execution_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_query_execution_errors()}
  def start_query_execution(%Client{} = client, input, options \\ []) do
    url_path = "/query-executions"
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
  Creates a session for running calculations within a workgroup.

  The session is ready
  when it reaches an `IDLE` state.
  """
  @spec start_session(map(), String.t() | atom(), start_session_request(), list()) ::
          {:ok, start_session_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_session_errors()}
  def start_session(%Client{} = client, work_group, input, options \\ []) do
    url_path = "/workgroups/#{AWS.Util.encode_uri(work_group)}/sessions"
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
  Requests the cancellation of a calculation.

  A `StopCalculationExecution`
  call on a calculation that is already in a terminal state (for example,
  `STOPPED`, `FAILED`, or `COMPLETED`) succeeds but
  has no effect.

  Cancelling a calculation is done on a best effort basis. If a calculation cannot
  be cancelled, you can be charged for its completion. If you are concerned about
  being charged for a calculation that cannot be cancelled, consider terminating
  the
  session in which the calculation is running.
  """
  @spec stop_calculation_execution(
          map(),
          String.t() | atom(),
          stop_calculation_execution_request(),
          list()
        ) ::
          {:ok, stop_calculation_execution_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, stop_calculation_execution_errors()}
  def stop_calculation_execution(
        %Client{} = client,
        calculation_execution_id,
        input,
        options \\ []
      ) do
    url_path = "/calculations/#{AWS.Util.encode_uri(calculation_execution_id)}/stop"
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
  Stops a query execution.

  Requires you to have access to the workgroup in which the
  query ran.
  """
  @spec stop_query_execution(map(), String.t() | atom(), stop_query_execution_input(), list()) ::
          {:ok, stop_query_execution_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, stop_query_execution_errors()}
  def stop_query_execution(%Client{} = client, query_execution_id, input, options \\ []) do
    url_path = "/query-executions/#{AWS.Util.encode_uri(query_execution_id)}/stop"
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
  Adds one or more tags to an Athena resource.

  A tag is a label that you
  assign to a resource. Each tag consists of a key and an optional value, both of
  which
  you define. For example, you can use tags to categorize Athena workgroups,
  data catalogs, or capacity reservations by purpose, owner, or environment. Use a
  consistent set of tag keys to make it easier to search and filter the resources
  in your
  account. For best practices, see [Tagging Best
  Practices](https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/tagging-best-practices.html).
  Tag keys can be from 1 to 128 UTF-8 Unicode characters, and
  tag values can be from 0 to 256 UTF-8 Unicode characters. Tags can use letters
  and
  numbers representable in UTF-8, and the following characters: + - = . _ : / @.
  Tag keys
  and values are case-sensitive. Tag keys must be unique per resource. If you
  specify more
  than one tag, separate them by commas.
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
  Terminates an active session.

  A `TerminateSession` call on a session that
  is already inactive (for example, in a `FAILED`, `TERMINATED` or
  `TERMINATING` state) succeeds but has no effect. Calculations running in
  the session when `TerminateSession` is called are forcefully stopped, but may
  display as `FAILED` instead of `STOPPED`.
  """
  @spec terminate_session(map(), String.t() | atom(), terminate_session_request(), list()) ::
          {:ok, terminate_session_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, terminate_session_errors()}
  def terminate_session(%Client{} = client, session_id, input, options \\ []) do
    url_path = "/sessions/#{AWS.Util.encode_uri(session_id)}/terminate"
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
  Removes one or more tags from an Athena resource.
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
        {"TagKeys", "TagKeys"}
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
  Updates the number of requested data processing units for the capacity
  reservation
  with the specified name.
  """
  @spec update_capacity_reservation(
          map(),
          String.t() | atom(),
          update_capacity_reservation_input(),
          list()
        ) ::
          {:ok, update_capacity_reservation_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_capacity_reservation_errors()}
  def update_capacity_reservation(%Client{} = client, name, input, options \\ []) do
    url_path = "/capacity-reservations/#{AWS.Util.encode_uri(name)}"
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
  Updates the data catalog that has the specified name.
  """
  @spec update_data_catalog(map(), String.t() | atom(), update_data_catalog_input(), list()) ::
          {:ok, update_data_catalog_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_data_catalog_errors()}
  def update_data_catalog(%Client{} = client, name, input, options \\ []) do
    url_path = "/data-catalogs/#{AWS.Util.encode_uri(name)}"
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
  Updates a `NamedQuery` object.

  The database or workgroup cannot be
  updated.
  """
  @spec update_named_query(map(), String.t() | atom(), update_named_query_input(), list()) ::
          {:ok, update_named_query_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_named_query_errors()}
  def update_named_query(%Client{} = client, named_query_id, input, options \\ []) do
    url_path = "/named-queries/#{AWS.Util.encode_uri(named_query_id)}"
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
  Updates the contents of a Spark notebook.
  """
  @spec update_notebook(map(), String.t() | atom(), update_notebook_input(), list()) ::
          {:ok, update_notebook_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_notebook_errors()}
  def update_notebook(%Client{} = client, notebook_id, input, options \\ []) do
    url_path = "/notebooks/#{AWS.Util.encode_uri(notebook_id)}"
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
  Updates the metadata for a notebook.
  """
  @spec update_notebook_metadata(
          map(),
          String.t() | atom(),
          update_notebook_metadata_input(),
          list()
        ) ::
          {:ok, update_notebook_metadata_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_notebook_metadata_errors()}
  def update_notebook_metadata(%Client{} = client, notebook_id, input, options \\ []) do
    url_path = "/notebooks/#{AWS.Util.encode_uri(notebook_id)}/metadata"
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
  Updates a prepared statement.
  """
  @spec update_prepared_statement(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_prepared_statement_input(),
          list()
        ) ::
          {:ok, update_prepared_statement_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_prepared_statement_errors()}
  def update_prepared_statement(
        %Client{} = client,
        statement_name,
        work_group,
        input,
        options \\ []
      ) do
    url_path =
      "/workgroups/#{AWS.Util.encode_uri(work_group)}/prepared-statements/#{AWS.Util.encode_uri(statement_name)}"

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
  Updates the account-level system tables configuration.

  If no configuration exists, use
  `CreateSystemTableConfiguration` to create one. Fields that you omit
  retain their current values.
  """
  @spec update_system_table_configuration(
          map(),
          String.t() | atom(),
          update_system_table_configuration_input(),
          list()
        ) ::
          {:ok, update_system_table_configuration_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_system_table_configuration_errors()}
  def update_system_table_configuration(%Client{} = client, table_name, input, options \\ []) do
    url_path = "/system-tables/configurations/#{AWS.Util.encode_uri(table_name)}"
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
  Updates the workgroup with the specified name.

  The workgroup's name cannot be changed.
  Only `ConfigurationUpdates` can be specified.
  """
  @spec update_work_group(map(), String.t() | atom(), update_work_group_input(), list()) ::
          {:ok, update_work_group_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_work_group_errors()}
  def update_work_group(%Client{} = client, work_group, input, options \\ []) do
    url_path = "/workgroups/#{AWS.Util.encode_uri(work_group)}"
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
