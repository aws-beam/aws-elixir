# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.DSQL do
  @moduledoc """
  This is an interface reference for Amazon Aurora DSQL.

  It contains documentation for one of the programming or command line interfaces
  you can use to manage Amazon Aurora DSQL.

  Amazon Aurora DSQL is a serverless, distributed SQL database suitable for
  workloads of any size. Aurora DSQL is available in both single-Region and
  multi-Region configurations, so your clusters and databases are always available
  even if an Availability Zone or an Amazon Web Services Region are unavailable.
  Aurora DSQL lets you focus on using your data to acquire new insights for your
  business and customers.

  To investigate cluster cost and performance, such as database load, top SQL
  statements, and wait events, use Amazon CloudWatch Database Insights. For more
  information, see [Monitoring Aurora DSQL clusters with Aurora DSQL Database Insights](https://docs.aws.amazon.com/aurora-dsql/latest/userguide/dsql-db-insights.html)
  in the *Aurora DSQL User Guide*.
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

      cluster_status_reason() :: %{
        "error" => list(any())
      }

  """
  @type cluster_status_reason() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cluster_summary() :: %{
        "arn" => String.t() | atom(),
        "identifier" => String.t() | atom()
      }

  """
  @type cluster_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => [String.t() | atom()],
        "resourceId" => [String.t() | atom()],
        "resourceType" => [String.t() | atom()]
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_cluster_input() :: %{
        optional("bypassPolicyLockoutSafetyCheck") => boolean(),
        optional("clientToken") => String.t() | atom(),
        optional("deletionProtectionEnabled") => boolean(),
        optional("earlyAccess") => list(String.t() | atom()),
        optional("ephemeral") => String.t() | atom(),
        optional("kmsEncryptionKey") => String.t() | atom(),
        optional("metricGroups") => list(metric_group_request()),
        optional("multiRegionProperties") => multi_region_properties(),
        optional("policy") => String.t() | atom(),
        optional("recoveryPeriodInDays") => integer(),
        optional("source") => list(),
        optional("tags") => map(),
        optional("versions") => list(create_cluster_version_entry())
      }

  """
  @type create_cluster_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_cluster_output() :: %{
        "arn" => String.t() | atom(),
        "creationTime" => non_neg_integer(),
        "deletionProtectionEnabled" => boolean(),
        "earlyAccess" => list(String.t() | atom()),
        "encryptionDetails" => encryption_details(),
        "endpoint" => String.t() | atom(),
        "ephemeral" => ephemeral_details(),
        "identifier" => String.t() | atom(),
        "metricGroups" => list(metric_group_response()),
        "multiRegionProperties" => multi_region_properties(),
        "recoveryDetails" => recovery_details(),
        "source" => list(),
        "status" => list(any()),
        "versions" => list(version_entry_response())
      }

  """
  @type create_cluster_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_cluster_version_entry() :: %{
        "version" => String.t() | atom()
      }

  """
  @type create_cluster_version_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_stream_input() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("tags") => map(),
        required("format") => list(any()),
        required("ordering") => list(any()),
        required("targetDefinition") => list()
      }

  """
  @type create_stream_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_stream_output() :: %{
        "arn" => String.t() | atom(),
        "clusterIdentifier" => String.t() | atom(),
        "creationTime" => non_neg_integer(),
        "format" => list(any()),
        "ordering" => list(any()),
        "status" => list(any()),
        "streamIdentifier" => String.t() | atom()
      }

  """
  @type create_stream_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_cluster_input() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_cluster_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_cluster_output() :: %{
        "arn" => String.t() | atom(),
        "creationTime" => non_neg_integer(),
        "identifier" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_cluster_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_cluster_policy_input() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("expectedPolicyVersion") => String.t() | atom()
      }

  """
  @type delete_cluster_policy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_cluster_policy_output() :: %{
        "policyVersion" => String.t() | atom()
      }

  """
  @type delete_cluster_policy_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_stream_input() :: %{
        optional("clientToken") => String.t() | atom()
      }

  """
  @type delete_stream_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_stream_output() :: %{
        "arn" => String.t() | atom(),
        "clusterIdentifier" => String.t() | atom(),
        "creationTime" => non_neg_integer(),
        "status" => list(any()),
        "streamIdentifier" => String.t() | atom()
      }

  """
  @type delete_stream_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      encryption_details() :: %{
        "encryptionStatus" => list(any()),
        "encryptionType" => list(any()),
        "kmsKeyArn" => String.t() | atom()
      }

  """
  @type encryption_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ephemeral_details() :: %{
        "clusterWillBeDeletedAt" => [non_neg_integer()]
      }

  """
  @type ephemeral_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_cluster_input() :: %{
        optional("includeDeleted") => boolean()
      }

  """
  @type get_cluster_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_cluster_output() :: %{
        "arn" => String.t() | atom(),
        "creationProgressPercent" => integer(),
        "creationTime" => non_neg_integer(),
        "deletionProtectionEnabled" => boolean(),
        "deletionTime" => non_neg_integer(),
        "earlyAccess" => list(String.t() | atom()),
        "encryptionDetails" => encryption_details(),
        "endpoint" => String.t() | atom(),
        "ephemeral" => ephemeral_details(),
        "identifier" => String.t() | atom(),
        "metricGroups" => list(metric_group_response()),
        "multiRegionProperties" => multi_region_properties(),
        "recoveryDetails" => recovery_details(),
        "source" => list(),
        "status" => list(any()),
        "statusReason" => cluster_status_reason(),
        "tags" => map(),
        "versions" => list(version_entry_response())
      }

  """
  @type get_cluster_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_cluster_policy_input() :: %{}

  """
  @type get_cluster_policy_input() :: %{}

  @typedoc """

  ## Example:

      get_cluster_policy_output() :: %{
        "policy" => String.t() | atom(),
        "policyVersion" => String.t() | atom()
      }

  """
  @type get_cluster_policy_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_stream_input() :: %{}

  """
  @type get_stream_input() :: %{}

  @typedoc """

  ## Example:

      get_stream_output() :: %{
        "arn" => String.t() | atom(),
        "clusterIdentifier" => String.t() | atom(),
        "creationTime" => non_neg_integer(),
        "format" => list(any()),
        "ordering" => list(any()),
        "status" => list(any()),
        "statusReason" => status_reason(),
        "streamIdentifier" => String.t() | atom(),
        "tags" => map(),
        "targetDefinition" => list()
      }

  """
  @type get_stream_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_vpc_endpoint_service_name_input() :: %{}

  """
  @type get_vpc_endpoint_service_name_input() :: %{}

  @typedoc """

  ## Example:

      get_vpc_endpoint_service_name_output() :: %{
        "clusterVpcEndpoint" => String.t() | atom(),
        "serviceName" => String.t() | atom()
      }

  """
  @type get_vpc_endpoint_service_name_output() :: %{(String.t() | atom()) => any()}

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

      kinesis_target_definition() :: %{
        "roleArn" => String.t() | atom(),
        "streamArn" => String.t() | atom()
      }

  """
  @type kinesis_target_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_clusters_input() :: %{
        optional("includeDeleted") => boolean(),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_clusters_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_clusters_output() :: %{
        "clusters" => list(cluster_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_clusters_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_streams_input() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_streams_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_streams_output() :: %{
        "nextToken" => String.t() | atom(),
        "streams" => list(stream_summary())
      }

  """
  @type list_streams_output() :: %{(String.t() | atom()) => any()}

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

      metric_group_request() :: %{
        "metricGroup" => list(any())
      }

  """
  @type metric_group_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metric_group_response() :: %{
        "metricGroup" => list(any())
      }

  """
  @type metric_group_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      multi_region_properties() :: %{
        "clusters" => list(String.t() | atom()),
        "multiRegionEnabled" => [boolean()],
        "witnessRegion" => String.t() | atom()
      }

  """
  @type multi_region_properties() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      point_in_time_source() :: %{
        "sourceClusterIdentifier" => String.t() | atom(),
        "target" => list()
      }

  """
  @type point_in_time_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      point_in_time_source_details() :: %{
        "sourceClusterArn" => String.t() | atom()
      }

  """
  @type point_in_time_source_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_cluster_policy_input() :: %{
        optional("bypassPolicyLockoutSafetyCheck") => boolean(),
        optional("clientToken") => String.t() | atom(),
        optional("expectedPolicyVersion") => String.t() | atom(),
        required("policy") => String.t() | atom()
      }

  """
  @type put_cluster_policy_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_cluster_policy_output() :: %{
        "policyVersion" => String.t() | atom()
      }

  """
  @type put_cluster_policy_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      recovery_details() :: %{
        "earliestRecoverableTime" => [non_neg_integer()],
        "recoverableUntil" => [non_neg_integer()],
        "recoveryPeriodInDays" => integer()
      }

  """
  @type recovery_details() :: %{(String.t() | atom()) => any()}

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

      service_quota_exceeded_exception() :: %{
        "message" => [String.t() | atom()],
        "quotaCode" => [String.t() | atom()],
        "resourceId" => [String.t() | atom()],
        "resourceType" => [String.t() | atom()],
        "serviceCode" => [String.t() | atom()]
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      status_reason() :: %{
        "error" => list(any()),
        "updatedAt" => [non_neg_integer()]
      }

  """
  @type status_reason() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stream_summary() :: %{
        "arn" => String.t() | atom(),
        "clusterIdentifier" => String.t() | atom(),
        "creationTime" => non_neg_integer(),
        "status" => list(any()),
        "streamIdentifier" => String.t() | atom()
      }

  """
  @type stream_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tag_resource_input() :: %{
        required("tags") => map()
      }

  """
  @type tag_resource_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      throttling_exception() :: %{
        "message" => [String.t() | atom()],
        "quotaCode" => [String.t() | atom()],
        "retryAfterSeconds" => [integer()],
        "serviceCode" => [String.t() | atom()]
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      timespec() :: %{
        "nanoseconds" => [integer()],
        "seconds" => [float()]
      }

  """
  @type timespec() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      untag_resource_input() :: %{
        required("tagKeys") => list(String.t() | atom())
      }

  """
  @type untag_resource_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_cluster_input() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("deletionProtectionEnabled") => boolean(),
        optional("kmsEncryptionKey") => String.t() | atom(),
        optional("metricGroups") => list(metric_group_request()),
        optional("multiRegionProperties") => multi_region_properties(),
        optional("recoveryPeriodInDays") => integer(),
        optional("versions") => list(version_entry_request())
      }

  """
  @type update_cluster_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_cluster_output() :: %{
        "arn" => String.t() | atom(),
        "creationTime" => non_neg_integer(),
        "identifier" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type update_cluster_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "fieldList" => list(validation_exception_field()),
        "message" => [String.t() | atom()],
        "reason" => list(any())
      }

  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception_field() :: %{
        "message" => [String.t() | atom()],
        "name" => [String.t() | atom()]
      }

  """
  @type validation_exception_field() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      version_entry_request() :: %{
        "action" => list(any()),
        "version" => String.t() | atom()
      }

  """
  @type version_entry_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      version_entry_response() :: %{
        "action" => list(any()),
        "status" => list(any()),
        "statusReason" => [String.t() | atom()],
        "version" => String.t() | atom()
      }

  """
  @type version_entry_response() :: %{(String.t() | atom()) => any()}

  @type create_cluster_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | conflict_exception()

  @type create_stream_errors() ::
          validation_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | conflict_exception()

  @type delete_cluster_errors() :: resource_not_found_exception() | conflict_exception()

  @type delete_cluster_policy_errors() ::
          validation_exception() | resource_not_found_exception() | conflict_exception()

  @type delete_stream_errors() :: resource_not_found_exception() | conflict_exception()

  @type get_cluster_errors() :: resource_not_found_exception()

  @type get_cluster_policy_errors() :: validation_exception() | resource_not_found_exception()

  @type get_stream_errors() :: resource_not_found_exception()

  @type get_vpc_endpoint_service_name_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()

  @type list_clusters_errors() :: resource_not_found_exception()

  @type list_streams_errors() :: resource_not_found_exception()

  @type list_tags_for_resource_errors() :: resource_not_found_exception()

  @type put_cluster_policy_errors() ::
          validation_exception() | resource_not_found_exception() | conflict_exception()

  @type tag_resource_errors() ::
          service_quota_exceeded_exception() | resource_not_found_exception()

  @type untag_resource_errors() :: resource_not_found_exception()

  @type update_cluster_errors() ::
          validation_exception() | resource_not_found_exception() | conflict_exception()

  def metadata do
    %{
      api_version: "2018-05-10",
      content_type: "application/json",
      credential_scope: nil,
      endpoint_prefix: "dsql",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "DSQL",
      signature_version: "v4",
      signing_name: "dsql",
      target_prefix: nil
    }
  end

  @doc """
  The CreateCluster API allows you to create both single-Region clusters and
  multi-Region clusters.

  Use the *multiRegionProperties* parameter to create a multi-Region cluster. A
  multi-Region cluster has either two peer Regions and a witness Region, or three
  peer Regions and no witness Region.

  Creating multi-Region clusters requires additional IAM permissions beyond those
  needed for single-Region clusters, as detailed in the ## Required permissions
  section below.

  ## Required permissions

  ## Definitions

  ### dsql:CreateCluster

  Required to create a cluster.

  Resources: `arn:aws:dsql:region:account-id:cluster/*`

  ### dsql:TagResource

  Permission to add tags to a resource.

  Resources: `arn:aws:dsql:region:account-id:cluster/*`

  ### dsql:PutMultiRegionProperties

  Permission to configure multi-Region properties for a cluster.

  Resources: `arn:aws:dsql:region:account-id:cluster/*`

  ### dsql:AddPeerCluster

  When specifying `multiRegionProperties.clusters`, permission to add peer
  clusters.

  Resources:

     Local cluster: `arn:aws:dsql:region:account-id:cluster/*`

     Each peer cluster: exact ARN of each specified peer cluster

  ### dsql:UpdateClusterRecoveryConfiguration

  With this permission, you can set the cluster's recovery period. You need this
  permission when you specify `recoveryPeriodInDays`.

  Resources: `arn:aws:dsql:region:account-id:cluster/*`

  ### dsql:CreateClusterFromSource

  With this permission, you can create a cluster from a source cluster's data. You
  need this permission when you specify `source`.

  Resources: exact ARN of the source cluster

  ### dsql:PutWitnessRegion

  When specifying `multiRegionProperties.witnessRegion`, permission to set a
  witness Region. This permission is checked both in the cluster Region and in the
  witness Region.

  Resources: `arn:aws:dsql:region:account-id:cluster/*`

  Condition Keys: `dsql:WitnessRegion` (matching the specified witness region)

     The witness Region specified in
  `multiRegionProperties.witnessRegion` cannot be the same as the cluster's
  Region.
  """
  @spec create_cluster(map(), create_cluster_input(), list()) ::
          {:ok, create_cluster_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_cluster_errors()}
  def create_cluster(%Client{} = client, input, options \\ []) do
    url_path = "/cluster"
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
  Creates a new change data capture (CDC) stream for an Aurora DSQL cluster.

  The stream captures database changes and delivers them to the specified target
  destination.

  ## Required permissions

  ## Definitions

  ### dsql:CreateStream

  Permission to create a new stream.

  Resources: `arn:aws:dsql:region:account-id:cluster/cluster-id`

  ### iam:PassRole

  Permission to pass the IAM role specified in the target definition to the Aurora
  DSQL service.

  Resources: ARN of the IAM role specified in `targetDefinition.kinesis.roleArn`

  ### kms:Decrypt

  Required when the cluster uses a customer managed KMS key (CMK). Permission to
  decrypt data using the cluster's CMK.

  Resources: ARN of the KMS key used by the cluster
  """
  @spec create_stream(map(), String.t() | atom(), create_stream_input(), list()) ::
          {:ok, create_stream_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_stream_errors()}
  def create_stream(%Client{} = client, cluster_identifier, input, options \\ []) do
    url_path = "/stream/#{AWS.Util.encode_uri(cluster_identifier)}"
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
  Deletes a cluster in Amazon Aurora DSQL.
  """
  @spec delete_cluster(map(), String.t() | atom(), delete_cluster_input(), list()) ::
          {:ok, delete_cluster_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_cluster_errors()}
  def delete_cluster(%Client{} = client, identifier, input, options \\ []) do
    url_path = "/cluster/#{AWS.Util.encode_uri(identifier)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "client-token"}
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
  Deletes the resource-based policy attached to a cluster.

  This removes all access permissions defined by the policy, reverting to default
  access controls.
  """
  @spec delete_cluster_policy(map(), String.t() | atom(), delete_cluster_policy_input(), list()) ::
          {:ok, delete_cluster_policy_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_cluster_policy_errors()}
  def delete_cluster_policy(%Client{} = client, identifier, input, options \\ []) do
    url_path = "/cluster/#{AWS.Util.encode_uri(identifier)}/policy"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "client-token"},
        {"expectedPolicyVersion", "expected-policy-version"}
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
  Deletes a stream from a cluster.
  """
  @spec delete_stream(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_stream_input(),
          list()
        ) ::
          {:ok, delete_stream_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_stream_errors()}
  def delete_stream(
        %Client{} = client,
        cluster_identifier,
        stream_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/stream/#{AWS.Util.encode_uri(cluster_identifier)}/#{AWS.Util.encode_uri(stream_identifier)}"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"clientToken", "client-token"}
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
  Retrieves information about a cluster.
  """
  @spec get_cluster(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_cluster_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_cluster_errors()}
  def get_cluster(%Client{} = client, identifier, include_deleted \\ nil, options \\ []) do
    url_path = "/cluster/#{AWS.Util.encode_uri(identifier)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(include_deleted) do
        [{"include-deleted", include_deleted} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the resource-based policy document attached to a cluster.

  This policy defines the access permissions and conditions for the cluster.
  """
  @spec get_cluster_policy(map(), String.t() | atom(), list()) ::
          {:ok, get_cluster_policy_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_cluster_policy_errors()}
  def get_cluster_policy(%Client{} = client, identifier, options \\ []) do
    url_path = "/cluster/#{AWS.Util.encode_uri(identifier)}/policy"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a stream.
  """
  @spec get_stream(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_stream_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_stream_errors()}
  def get_stream(%Client{} = client, cluster_identifier, stream_identifier, options \\ []) do
    url_path =
      "/stream/#{AWS.Util.encode_uri(cluster_identifier)}/#{AWS.Util.encode_uri(stream_identifier)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the VPC endpoint service name.
  """
  @spec get_vpc_endpoint_service_name(map(), String.t() | atom(), list()) ::
          {:ok, get_vpc_endpoint_service_name_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_vpc_endpoint_service_name_errors()}
  def get_vpc_endpoint_service_name(%Client{} = client, identifier, options \\ []) do
    url_path = "/clusters/#{AWS.Util.encode_uri(identifier)}/vpc-endpoint-service-name"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a list of clusters.
  """
  @spec list_clusters(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_clusters_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_clusters_errors()}
  def list_clusters(
        %Client{} = client,
        include_deleted \\ nil,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/cluster"
    headers = []
    query_params = []

    query_params =
      if !is_nil(include_deleted) do
        [{"include-deleted", include_deleted} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(max_results) do
        [{"max-results", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"next-token", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a list of streams for a cluster.
  """
  @spec list_streams(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_streams_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_streams_errors()}
  def list_streams(
        %Client{} = client,
        cluster_identifier,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/stream/#{AWS.Util.encode_uri(cluster_identifier)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(max_results) do
        [{"max-results", max_results} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(next_token) do
        [{"next-token", next_token} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists all of the tags for a resource.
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
  Attaches a resource-based policy to a cluster.

  This policy defines access permissions and conditions for the cluster, allowing
  you to control which principals can perform actions on the cluster.
  """
  @spec put_cluster_policy(map(), String.t() | atom(), put_cluster_policy_input(), list()) ::
          {:ok, put_cluster_policy_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_cluster_policy_errors()}
  def put_cluster_policy(%Client{} = client, identifier, input, options \\ []) do
    url_path = "/cluster/#{AWS.Util.encode_uri(identifier)}/policy"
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
  Tags a resource with a map of key and value pairs.
  """
  @spec tag_resource(map(), String.t() | atom(), tag_resource_input(), list()) ::
          {:ok, nil, any()}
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
  Removes a tag from a resource.
  """
  @spec untag_resource(map(), String.t() | atom(), untag_resource_input(), list()) ::
          {:ok, nil, any()}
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
  With the *UpdateCluster* API, you can modify both single-Region and multi-Region
  cluster configurations.

  Use the *multiRegionProperties* parameter to set the peer clusters of a
  multi-Region cluster. For a cluster that has a witness Region, you can also set
  the witness Region. Use the *versions* parameter to start and manage a major
  version upgrade.

  *UpdateCluster* accepts *multiRegionProperties* when a multi-Region cluster is
  in the `PENDING_SETUP` state. After peering completes, *UpdateCluster* rejects
  any request that includes *multiRegionProperties*. To use a different witness
  Region or peer clusters, create a new multi-Region cluster.

  Note that updating multi-Region clusters requires additional IAM permissions
  beyond those needed for standard cluster updates, as detailed in the Permissions
  section.

  ## Required permissions

  ## Definitions

  ### dsql:UpdateCluster

  Permission to update a DSQL cluster.

  Resources: `arn:aws:dsql:*region*:*account-id*:cluster/*cluster-id* `

  ## Definitions

  ### dsql:UpdateClusterRecoveryConfiguration

  With this permission, you can set the cluster's recovery period. You need this
  permission when you specify `recoveryPeriodInDays`.

  Resources: `arn:aws:dsql:*region*:*account-id*:cluster/*cluster-id* `

  ## Definitions

  ### dsql:UpdateClusterVersions

  To specify `versions` in *UpdateCluster*, you must have the
  `dsql:UpdateClusterVersions` permission. You specify `versions` to start and
  manage a major version upgrade of the cluster.

  Resources: `arn:aws:dsql:*region*:*account-id*:cluster/*cluster-id* `

  ## Definitions

  ### dsql:PutMultiRegionProperties

  Permission to configure multi-Region properties for a cluster.

  Resources: `arn:aws:dsql:*region*:*account-id*:cluster/*cluster-id* `

  ## Definitions

  ### dsql:GetCluster

  Permission to retrieve cluster information.

  Resources: `arn:aws:dsql:*region*:*account-id*:cluster/*cluster-id* `

  ### dsql:AddPeerCluster

  Permission to add peer clusters.

  Resources:

     Local cluster:
  `arn:aws:dsql:*region*:*account-id*:cluster/*cluster-id* `

     Each peer cluster: exact ARN of each specified peer cluster

  ### dsql:RemovePeerCluster

  Permission to remove peer clusters. When you list peer clusters in
  `multiRegionProperties.clusters`, you need this permission for each current peer
  cluster that your list omits.

  Resources:

     Each removed peer cluster: exact ARN of each removed peer cluster,
  in its own Region

  ## Definitions

  ### dsql:PutWitnessRegion

  Permission to set a witness Region.

  Resources: `arn:aws:dsql:*region*:*account-id*:cluster/*cluster-id* `

  Condition Keys: dsql:WitnessRegion (matching the specified witness Region)

  ## This permission is checked both in the cluster Region and in the witness
  Region.

     The witness Region specified in
  `multiRegionProperties.witnessRegion` cannot be the same as the cluster's
  Region.

     When you list peer clusters in `multiRegionProperties.clusters`,
  you need `dsql:AddPeerCluster` for every peer cluster in your request. You need
  `dsql:RemovePeerCluster` only for the peer clusters that the update removes.
  """
  @spec update_cluster(map(), String.t() | atom(), update_cluster_input(), list()) ::
          {:ok, update_cluster_output(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_cluster_errors()}
  def update_cluster(%Client{} = client, identifier, input, options \\ []) do
    url_path = "/cluster/#{AWS.Util.encode_uri(identifier)}"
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
