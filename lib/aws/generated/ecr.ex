# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.ECR do
  @moduledoc """
  Amazon Elastic Container Registry

  Amazon Elastic Container Registry (Amazon ECR) is a managed container image
  registry service.

  Customers can use the
  familiar Docker CLI, or their preferred client, to push, pull, and manage
  images. Amazon ECR
  provides a secure, scalable, and reliable registry for your Docker or Open
  Container
  Initiative (OCI) images. Amazon ECR supports private repositories with
  resource-based
  permissions using IAM so that specific users or Amazon EC2 instances can access
  repositories and images.

  Amazon ECR has service endpoints in each supported Region. For more information,
  see [Amazon ECR endpoints](https://docs.aws.amazon.com/general/latest/gr/ecr.html) in the
  *Amazon Web Services General Reference*.
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:
      
      attribute() :: %{
        "key" => String.t() | atom(),
        "value" => String.t() | atom()
      }
      
  """
  @type attribute() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      authorization_data() :: %{
        "authorizationToken" => String.t() | atom(),
        "expiresAt" => non_neg_integer(),
        "proxyEndpoint" => String.t() | atom()
      }
      
  """
  @type authorization_data() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      aws_ecr_container_image_details() :: %{
        "architecture" => String.t() | atom(),
        "author" => String.t() | atom(),
        "imageHash" => String.t() | atom(),
        "imageTags" => list(String.t() | atom()),
        "inUseCount" => float(),
        "lastInUseAt" => non_neg_integer(),
        "platform" => String.t() | atom(),
        "pushedAt" => non_neg_integer(),
        "registry" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type aws_ecr_container_image_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_check_layer_availability_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("layerDigests") => list(String.t() | atom()),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type batch_check_layer_availability_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_check_layer_availability_response() :: %{
        "failures" => list(layer_failure()),
        "layers" => list(layer())
      }
      
  """
  @type batch_check_layer_availability_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_delete_image_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("imageIds") => list(image_identifier()),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type batch_delete_image_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_delete_image_response() :: %{
        "failures" => list(image_failure()),
        "imageIds" => list(image_identifier())
      }
      
  """
  @type batch_delete_image_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_get_image_request() :: %{
        optional("acceptedMediaTypes") => list(String.t() | atom()),
        optional("registryId") => String.t() | atom(),
        required("imageIds") => list(image_identifier()),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type batch_get_image_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_get_image_response() :: %{
        "failures" => list(image_failure()),
        "images" => list(image())
      }
      
  """
  @type batch_get_image_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_get_repository_scanning_configuration_request() :: %{
        required("repositoryNames") => list(String.t() | atom())
      }
      
  """
  @type batch_get_repository_scanning_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_get_repository_scanning_configuration_response() :: %{
        "failures" => list(repository_scanning_configuration_failure()),
        "scanningConfigurations" => list(repository_scanning_configuration())
      }
      
  """
  @type batch_get_repository_scanning_configuration_response() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      blocked_by_organization_policy_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type blocked_by_organization_policy_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      complete_layer_upload_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("layerDigests") => list(String.t() | atom()),
        required("repositoryName") => String.t() | atom(),
        required("uploadId") => String.t() | atom()
      }
      
  """
  @type complete_layer_upload_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      complete_layer_upload_response() :: %{
        "layerDigest" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "uploadId" => String.t() | atom()
      }
      
  """
  @type complete_layer_upload_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_pull_through_cache_rule_request() :: %{
        optional("credentialArn") => String.t() | atom(),
        optional("customRoleArn") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        optional("upstreamRegistry") => list(any()),
        optional("upstreamRepositoryPrefix") => String.t() | atom(),
        optional("upstreamRoleArn") => String.t() | atom(),
        required("ecrRepositoryPrefix") => String.t() | atom(),
        required("upstreamRegistryUrl") => String.t() | atom()
      }
      
  """
  @type create_pull_through_cache_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_pull_through_cache_rule_response() :: %{
        "createdAt" => non_neg_integer(),
        "credentialArn" => String.t() | atom(),
        "customRoleArn" => String.t() | atom(),
        "ecrRepositoryPrefix" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "upstreamRegistry" => list(any()),
        "upstreamRegistryUrl" => String.t() | atom(),
        "upstreamRepositoryPrefix" => String.t() | atom(),
        "upstreamRoleArn" => String.t() | atom()
      }
      
  """
  @type create_pull_through_cache_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_repository_creation_template_request() :: %{
        optional("customRoleArn") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("encryptionConfiguration") => encryption_configuration_for_repository_creation_template(),
        optional("imageTagMutability") => list(any()),
        optional("imageTagMutabilityExclusionFilters") => list(image_tag_mutability_exclusion_filter()),
        optional("lifecyclePolicy") => String.t() | atom(),
        optional("repositoryPolicy") => String.t() | atom(),
        optional("resourceTags") => list(tag()),
        required("appliedFor") => list(list(any())()),
        required("prefix") => String.t() | atom()
      }
      
  """
  @type create_repository_creation_template_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_repository_creation_template_response() :: %{
        "registryId" => String.t() | atom(),
        "repositoryCreationTemplate" => repository_creation_template()
      }
      
  """
  @type create_repository_creation_template_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_repository_request() :: %{
        optional("encryptionConfiguration") => encryption_configuration(),
        optional("imageScanningConfiguration") => image_scanning_configuration(),
        optional("imageTagMutability") => list(any()),
        optional("imageTagMutabilityExclusionFilters") => list(image_tag_mutability_exclusion_filter()),
        optional("registryId") => String.t() | atom(),
        optional("tags") => list(tag()),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type create_repository_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_repository_response() :: %{
        "repository" => repository()
      }
      
  """
  @type create_repository_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cvss_score() :: %{
        "baseScore" => float(),
        "scoringVector" => String.t() | atom(),
        "source" => String.t() | atom(),
        "version" => String.t() | atom()
      }
      
  """
  @type cvss_score() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cvss_score_adjustment() :: %{
        "metric" => String.t() | atom(),
        "reason" => String.t() | atom()
      }
      
  """
  @type cvss_score_adjustment() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      cvss_score_details() :: %{
        "adjustments" => list(cvss_score_adjustment()),
        "score" => float(),
        "scoreSource" => String.t() | atom(),
        "scoringVector" => String.t() | atom(),
        "version" => String.t() | atom()
      }
      
  """
  @type cvss_score_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_lifecycle_policy_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type delete_lifecycle_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_lifecycle_policy_response() :: %{
        "lastEvaluatedAt" => non_neg_integer(),
        "lifecyclePolicyText" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type delete_lifecycle_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_pull_through_cache_rule_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("ecrRepositoryPrefix") => String.t() | atom()
      }
      
  """
  @type delete_pull_through_cache_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_pull_through_cache_rule_response() :: %{
        "createdAt" => non_neg_integer(),
        "credentialArn" => String.t() | atom(),
        "customRoleArn" => String.t() | atom(),
        "ecrRepositoryPrefix" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "upstreamRegistryUrl" => String.t() | atom(),
        "upstreamRepositoryPrefix" => String.t() | atom(),
        "upstreamRoleArn" => String.t() | atom()
      }
      
  """
  @type delete_pull_through_cache_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_registry_policy_request() :: %{}
      
  """
  @type delete_registry_policy_request() :: %{}

  @typedoc """

  ## Example:
      
      delete_registry_policy_response() :: %{
        "policyText" => String.t() | atom(),
        "registryId" => String.t() | atom()
      }
      
  """
  @type delete_registry_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_replication() :: %{
        "enabled" => boolean()
      }
      
  """
  @type delete_replication() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_repository_creation_template_request() :: %{
        required("prefix") => String.t() | atom()
      }
      
  """
  @type delete_repository_creation_template_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_repository_creation_template_response() :: %{
        "registryId" => String.t() | atom(),
        "repositoryCreationTemplate" => repository_creation_template()
      }
      
  """
  @type delete_repository_creation_template_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_repository_policy_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type delete_repository_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_repository_policy_response() :: %{
        "policyText" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type delete_repository_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_repository_request() :: %{
        optional("force") => boolean(),
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type delete_repository_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_repository_response() :: %{
        "repository" => repository()
      }
      
  """
  @type delete_repository_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_signing_configuration_request() :: %{}
      
  """
  @type delete_signing_configuration_request() :: %{}

  @typedoc """

  ## Example:
      
      delete_signing_configuration_response() :: %{
        "registryId" => String.t() | atom(),
        "signingConfiguration" => signing_configuration()
      }
      
  """
  @type delete_signing_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      deregister_pull_time_update_exclusion_request() :: %{
        required("principalArn") => String.t() | atom()
      }
      
  """
  @type deregister_pull_time_update_exclusion_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      deregister_pull_time_update_exclusion_response() :: %{
        "principalArn" => String.t() | atom()
      }
      
  """
  @type deregister_pull_time_update_exclusion_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_image_replication_status_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("imageId") => image_identifier(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type describe_image_replication_status_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_image_replication_status_response() :: %{
        "imageId" => image_identifier(),
        "replicationStatuses" => list(image_replication_status()),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type describe_image_replication_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_image_scan_findings_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        required("imageId") => image_identifier(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type describe_image_scan_findings_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_image_scan_findings_response() :: %{
        "imageId" => image_identifier(),
        "imageScanFindings" => image_scan_findings(),
        "imageScanStatus" => image_scan_status(),
        "nextToken" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type describe_image_scan_findings_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_image_signing_status_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("imageId") => image_identifier(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type describe_image_signing_status_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_image_signing_status_response() :: %{
        "imageId" => image_identifier(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "signingStatuses" => list(image_signing_status())
      }
      
  """
  @type describe_image_signing_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_images_filter() :: %{
        "imageStatus" => list(any()),
        "tagStatus" => list(any())
      }
      
  """
  @type describe_images_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_images_request() :: %{
        optional("filter") => describe_images_filter(),
        optional("imageIds") => list(image_identifier()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type describe_images_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_images_response() :: %{
        "imageDetails" => list(image_detail()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type describe_images_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_pull_through_cache_rules_request() :: %{
        optional("ecrRepositoryPrefixes") => list(String.t() | atom()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom()
      }
      
  """
  @type describe_pull_through_cache_rules_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_pull_through_cache_rules_response() :: %{
        "nextToken" => String.t() | atom(),
        "pullThroughCacheRules" => list(pull_through_cache_rule())
      }
      
  """
  @type describe_pull_through_cache_rules_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_registry_request() :: %{}
      
  """
  @type describe_registry_request() :: %{}

  @typedoc """

  ## Example:
      
      describe_registry_response() :: %{
        "registryId" => String.t() | atom(),
        "replicationConfiguration" => replication_configuration()
      }
      
  """
  @type describe_registry_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_replication_backfill_results_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        optional("resultStatusFilter") => list(any()),
        required("replicationBackfillId") => String.t() | atom()
      }
      
  """
  @type describe_replication_backfill_results_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_replication_backfill_results_response() :: %{
        "destination" => replication_destination(),
        "endedAt" => non_neg_integer(),
        "failureCode" => String.t() | atom(),
        "nextToken" => String.t() | atom(),
        "progress" => replication_backfill_progress(),
        "registryId" => String.t() | atom(),
        "replicationBackfillId" => String.t() | atom(),
        "results" => list(replication_backfill_result()),
        "startedAt" => non_neg_integer(),
        "status" => list(any())
      }
      
  """
  @type describe_replication_backfill_results_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_repositories_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        optional("repositoryNames") => list(String.t() | atom())
      }
      
  """
  @type describe_repositories_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_repositories_response() :: %{
        "nextToken" => String.t() | atom(),
        "repositories" => list(repository())
      }
      
  """
  @type describe_repositories_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_repository_creation_templates_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("prefixes") => list(String.t() | atom())
      }
      
  """
  @type describe_repository_creation_templates_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_repository_creation_templates_response() :: %{
        "nextToken" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryCreationTemplates" => list(repository_creation_template())
      }
      
  """
  @type describe_repository_creation_templates_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      empty_upload_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type empty_upload_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      encryption_configuration() :: %{
        "encryptionType" => list(any()),
        "kmsKey" => String.t() | atom()
      }
      
  """
  @type encryption_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      encryption_configuration_for_repository_creation_template() :: %{
        "encryptionType" => list(any()),
        "kmsKey" => String.t() | atom()
      }
      
  """
  @type encryption_configuration_for_repository_creation_template() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:
      
      enhanced_image_scan_finding() :: %{
        "awsAccountId" => String.t() | atom(),
        "description" => String.t() | atom(),
        "exploitAvailable" => String.t() | atom(),
        "findingArn" => String.t() | atom(),
        "firstObservedAt" => non_neg_integer(),
        "fixAvailable" => String.t() | atom(),
        "lastObservedAt" => non_neg_integer(),
        "packageVulnerabilityDetails" => package_vulnerability_details(),
        "remediation" => remediation(),
        "resources" => list(resource()),
        "score" => float(),
        "scoreDetails" => score_details(),
        "severity" => String.t() | atom(),
        "status" => String.t() | atom(),
        "title" => String.t() | atom(),
        "type" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }
      
  """
  @type enhanced_image_scan_finding() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      exclusion_already_exists_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type exclusion_already_exists_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      exclusion_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type exclusion_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_account_setting_request() :: %{
        required("name") => String.t() | atom()
      }
      
  """
  @type get_account_setting_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_account_setting_response() :: %{
        "name" => String.t() | atom(),
        "value" => String.t() | atom()
      }
      
  """
  @type get_account_setting_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_authorization_token_request() :: %{
        optional("registryIds") => list(String.t() | atom())
      }
      
  """
  @type get_authorization_token_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_authorization_token_response() :: %{
        "authorizationData" => list(authorization_data())
      }
      
  """
  @type get_authorization_token_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_download_url_for_layer_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("layerDigest") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type get_download_url_for_layer_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_download_url_for_layer_response() :: %{
        "downloadUrl" => String.t() | atom(),
        "layerDigest" => String.t() | atom()
      }
      
  """
  @type get_download_url_for_layer_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_lifecycle_policy_preview_request() :: %{
        optional("filter") => lifecycle_policy_preview_filter(),
        optional("imageIds") => list(image_identifier()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type get_lifecycle_policy_preview_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_lifecycle_policy_preview_response() :: %{
        "lifecyclePolicyText" => String.t() | atom(),
        "nextToken" => String.t() | atom(),
        "previewResults" => list(lifecycle_policy_preview_result()),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "status" => list(any()),
        "summary" => lifecycle_policy_preview_summary()
      }
      
  """
  @type get_lifecycle_policy_preview_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_lifecycle_policy_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type get_lifecycle_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_lifecycle_policy_response() :: %{
        "lastEvaluatedAt" => non_neg_integer(),
        "lifecyclePolicyText" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type get_lifecycle_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_registry_policy_request() :: %{}
      
  """
  @type get_registry_policy_request() :: %{}

  @typedoc """

  ## Example:
      
      get_registry_policy_response() :: %{
        "policyText" => String.t() | atom(),
        "registryId" => String.t() | atom()
      }
      
  """
  @type get_registry_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_registry_scanning_configuration_request() :: %{}
      
  """
  @type get_registry_scanning_configuration_request() :: %{}

  @typedoc """

  ## Example:
      
      get_registry_scanning_configuration_response() :: %{
        "registryId" => String.t() | atom(),
        "scanningConfiguration" => registry_scanning_configuration()
      }
      
  """
  @type get_registry_scanning_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_repository_policy_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type get_repository_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_repository_policy_response() :: %{
        "policyText" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type get_repository_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_signing_configuration_request() :: %{}
      
  """
  @type get_signing_configuration_request() :: %{}

  @typedoc """

  ## Example:
      
      get_signing_configuration_response() :: %{
        "registryId" => String.t() | atom(),
        "signingConfiguration" => signing_configuration()
      }
      
  """
  @type get_signing_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image() :: %{
        "imageId" => image_identifier(),
        "imageManifest" => String.t() | atom(),
        "imageManifestMediaType" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type image() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_already_exists_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type image_already_exists_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_archived_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type image_archived_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_detail() :: %{
        "artifactMediaType" => String.t() | atom(),
        "imageDigest" => String.t() | atom(),
        "imageManifestMediaType" => String.t() | atom(),
        "imagePushedAt" => non_neg_integer(),
        "imageScanFindingsSummary" => image_scan_findings_summary(),
        "imageScanStatus" => image_scan_status(),
        "imageSizeInBytes" => float(),
        "imageStatus" => list(any()),
        "imageTags" => list(String.t() | atom()),
        "lastActivatedAt" => non_neg_integer(),
        "lastArchivedAt" => non_neg_integer(),
        "lastRecordedPullTime" => non_neg_integer(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "subjectManifestDigest" => String.t() | atom()
      }
      
  """
  @type image_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_digest_does_not_match_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type image_digest_does_not_match_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_failure() :: %{
        "failureCode" => list(any()),
        "failureReason" => String.t() | atom(),
        "imageId" => image_identifier()
      }
      
  """
  @type image_failure() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_identifier() :: %{
        "imageDigest" => String.t() | atom(),
        "imageTag" => String.t() | atom()
      }
      
  """
  @type image_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type image_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_referrer() :: %{
        "annotations" => map(),
        "artifactStatus" => list(any()),
        "artifactType" => String.t() | atom(),
        "digest" => String.t() | atom(),
        "mediaType" => String.t() | atom(),
        "size" => float()
      }
      
  """
  @type image_referrer() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_replication_status() :: %{
        "failureCode" => String.t() | atom(),
        "region" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "status" => list(any())
      }
      
  """
  @type image_replication_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_scan_finding() :: %{
        "attributes" => list(attribute()),
        "description" => String.t() | atom(),
        "name" => String.t() | atom(),
        "severity" => list(any()),
        "uri" => String.t() | atom()
      }
      
  """
  @type image_scan_finding() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_scan_findings() :: %{
        "enhancedFindings" => list(enhanced_image_scan_finding()),
        "findingSeverityCounts" => map(),
        "findings" => list(image_scan_finding()),
        "imageScanCompletedAt" => non_neg_integer(),
        "vulnerabilitySourceUpdatedAt" => non_neg_integer()
      }
      
  """
  @type image_scan_findings() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_scan_findings_summary() :: %{
        "findingSeverityCounts" => map(),
        "imageScanCompletedAt" => non_neg_integer(),
        "vulnerabilitySourceUpdatedAt" => non_neg_integer()
      }
      
  """
  @type image_scan_findings_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_scan_status() :: %{
        "description" => String.t() | atom(),
        "status" => list(any())
      }
      
  """
  @type image_scan_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_scanning_configuration() :: %{
        "scanOnPush" => boolean()
      }
      
  """
  @type image_scanning_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_signing_status() :: %{
        "failureCode" => String.t() | atom(),
        "failureReason" => String.t() | atom(),
        "signingProfileArn" => String.t() | atom(),
        "status" => list(any())
      }
      
  """
  @type image_signing_status() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_storage_class_update_not_supported_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type image_storage_class_update_not_supported_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_tag_already_exists_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type image_tag_already_exists_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_tag_mutability_exclusion_filter() :: %{
        "filter" => String.t() | atom(),
        "filterType" => list(any())
      }
      
  """
  @type image_tag_mutability_exclusion_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      initiate_layer_upload_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type initiate_layer_upload_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      initiate_layer_upload_response() :: %{
        "partSize" => float(),
        "uploadId" => String.t() | atom()
      }
      
  """
  @type initiate_layer_upload_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_layer_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_layer_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_layer_part_exception() :: %{
        "lastValidByteReceived" => float(),
        "message" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "uploadId" => String.t() | atom()
      }
      
  """
  @type invalid_layer_part_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_parameter_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_parameter_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      invalid_tag_parameter_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type invalid_tag_parameter_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      kms_exception() :: %{
        "kmsError" => String.t() | atom(),
        "message" => String.t() | atom()
      }
      
  """
  @type kms_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      layer() :: %{
        "layerAvailability" => list(any()),
        "layerDigest" => String.t() | atom(),
        "layerSize" => float(),
        "mediaType" => String.t() | atom()
      }
      
  """
  @type layer() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      layer_already_exists_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type layer_already_exists_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      layer_failure() :: %{
        "failureCode" => list(any()),
        "failureReason" => String.t() | atom(),
        "layerDigest" => String.t() | atom()
      }
      
  """
  @type layer_failure() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      layer_inaccessible_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type layer_inaccessible_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      layer_part_too_small_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type layer_part_too_small_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      layers_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type layers_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      lifecycle_policy_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type lifecycle_policy_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      lifecycle_policy_preview_filter() :: %{
        "tagStatus" => list(any())
      }
      
  """
  @type lifecycle_policy_preview_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      lifecycle_policy_preview_in_progress_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type lifecycle_policy_preview_in_progress_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      lifecycle_policy_preview_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type lifecycle_policy_preview_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      lifecycle_policy_preview_result() :: %{
        "action" => lifecycle_policy_rule_action(),
        "appliedRulePriority" => integer(),
        "imageDigest" => String.t() | atom(),
        "imagePushedAt" => non_neg_integer(),
        "imageTags" => list(String.t() | atom()),
        "storageClass" => list(any())
      }
      
  """
  @type lifecycle_policy_preview_result() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      lifecycle_policy_preview_summary() :: %{
        "expiringImageTotalCount" => integer(),
        "transitioningImageTotalCounts" => list(transitioning_image_total_count())
      }
      
  """
  @type lifecycle_policy_preview_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      lifecycle_policy_rule_action() :: %{
        "targetStorageClass" => list(any()),
        "type" => list(any())
      }
      
  """
  @type lifecycle_policy_rule_action() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      limit_exceeded_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type limit_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_image_referrers_filter() :: %{
        "artifactStatus" => list(any()),
        "artifactTypes" => list(String.t() | atom())
      }
      
  """
  @type list_image_referrers_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_image_referrers_request() :: %{
        optional("filter") => list_image_referrers_filter(),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom(),
        required("subjectId") => subject_identifier()
      }
      
  """
  @type list_image_referrers_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_image_referrers_response() :: %{
        "nextToken" => String.t() | atom(),
        "referrers" => list(image_referrer())
      }
      
  """
  @type list_image_referrers_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_images_filter() :: %{
        "imageStatus" => list(any()),
        "tagStatus" => list(any())
      }
      
  """
  @type list_images_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_images_request() :: %{
        optional("filter") => list_images_filter(),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type list_images_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_images_response() :: %{
        "imageIds" => list(image_identifier()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type list_images_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_pull_time_update_exclusions_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }
      
  """
  @type list_pull_time_update_exclusions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_pull_time_update_exclusions_response() :: %{
        "nextToken" => String.t() | atom(),
        "pullTimeUpdateExclusions" => list(String.t() | atom())
      }
      
  """
  @type list_pull_time_update_exclusions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_replication_backfills_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom()
      }
      
  """
  @type list_replication_backfills_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_replication_backfills_response() :: %{
        "backfills" => list(replication_backfill_summary()),
        "nextToken" => String.t() | atom(),
        "registryId" => String.t() | atom()
      }
      
  """
  @type list_replication_backfills_response() :: %{(String.t() | atom()) => any()}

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
        "tags" => list(tag())
      }
      
  """
  @type list_tags_for_resource_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      package_vulnerability_details() :: %{
        "cvss" => list(cvss_score()),
        "referenceUrls" => list(String.t() | atom()),
        "relatedVulnerabilities" => list(String.t() | atom()),
        "source" => String.t() | atom(),
        "sourceUrl" => String.t() | atom(),
        "vendorCreatedAt" => non_neg_integer(),
        "vendorSeverity" => String.t() | atom(),
        "vendorUpdatedAt" => non_neg_integer(),
        "vulnerabilityId" => String.t() | atom(),
        "vulnerablePackages" => list(vulnerable_package())
      }
      
  """
  @type package_vulnerability_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      pull_through_cache_rule() :: %{
        "createdAt" => non_neg_integer(),
        "credentialArn" => String.t() | atom(),
        "customRoleArn" => String.t() | atom(),
        "ecrRepositoryPrefix" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "upstreamRegistry" => list(any()),
        "upstreamRegistryUrl" => String.t() | atom(),
        "upstreamRepositoryPrefix" => String.t() | atom(),
        "upstreamRoleArn" => String.t() | atom()
      }
      
  """
  @type pull_through_cache_rule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      pull_through_cache_rule_already_exists_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type pull_through_cache_rule_already_exists_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      pull_through_cache_rule_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type pull_through_cache_rule_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_account_setting_request() :: %{
        required("name") => String.t() | atom(),
        required("value") => String.t() | atom()
      }
      
  """
  @type put_account_setting_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_account_setting_response() :: %{
        "name" => String.t() | atom(),
        "value" => String.t() | atom()
      }
      
  """
  @type put_account_setting_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_image_request() :: %{
        optional("imageDigest") => String.t() | atom(),
        optional("imageManifestMediaType") => String.t() | atom(),
        optional("imageTag") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        required("imageManifest") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type put_image_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_image_response() :: %{
        "image" => image()
      }
      
  """
  @type put_image_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_image_scanning_configuration_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("imageScanningConfiguration") => image_scanning_configuration(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type put_image_scanning_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_image_scanning_configuration_response() :: %{
        "imageScanningConfiguration" => image_scanning_configuration(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type put_image_scanning_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_image_tag_mutability_request() :: %{
        optional("imageTagMutabilityExclusionFilters") => list(image_tag_mutability_exclusion_filter()),
        optional("registryId") => String.t() | atom(),
        required("imageTagMutability") => list(any()),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type put_image_tag_mutability_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_image_tag_mutability_response() :: %{
        "imageTagMutability" => list(any()),
        "imageTagMutabilityExclusionFilters" => list(image_tag_mutability_exclusion_filter()),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type put_image_tag_mutability_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_lifecycle_policy_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("lifecyclePolicyText") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type put_lifecycle_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_lifecycle_policy_response() :: %{
        "lifecyclePolicyText" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type put_lifecycle_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_registry_policy_request() :: %{
        required("policyText") => String.t() | atom()
      }
      
  """
  @type put_registry_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_registry_policy_response() :: %{
        "policyText" => String.t() | atom(),
        "registryId" => String.t() | atom()
      }
      
  """
  @type put_registry_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_registry_scanning_configuration_request() :: %{
        optional("rules") => list(registry_scanning_rule()),
        optional("scanType") => list(any())
      }
      
  """
  @type put_registry_scanning_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_registry_scanning_configuration_response() :: %{
        "registryScanningConfiguration" => registry_scanning_configuration()
      }
      
  """
  @type put_registry_scanning_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_replication_configuration_request() :: %{
        required("replicationConfiguration") => replication_configuration()
      }
      
  """
  @type put_replication_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_replication_configuration_response() :: %{
        "replicationConfiguration" => replication_configuration()
      }
      
  """
  @type put_replication_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_signing_configuration_request() :: %{
        required("signingConfiguration") => signing_configuration()
      }
      
  """
  @type put_signing_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_signing_configuration_response() :: %{
        "signingConfiguration" => signing_configuration()
      }
      
  """
  @type put_signing_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      recommendation() :: %{
        "text" => String.t() | atom(),
        "url" => String.t() | atom()
      }
      
  """
  @type recommendation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      referenced_images_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type referenced_images_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      register_pull_time_update_exclusion_request() :: %{
        required("principalArn") => String.t() | atom()
      }
      
  """
  @type register_pull_time_update_exclusion_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      register_pull_time_update_exclusion_response() :: %{
        "createdAt" => non_neg_integer(),
        "principalArn" => String.t() | atom()
      }
      
  """
  @type register_pull_time_update_exclusion_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      registry_policy_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type registry_policy_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      registry_scanning_configuration() :: %{
        "rules" => list(registry_scanning_rule()),
        "scanType" => list(any())
      }
      
  """
  @type registry_scanning_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      registry_scanning_rule() :: %{
        "repositoryFilters" => list(scanning_repository_filter()),
        "scanFrequency" => list(any())
      }
      
  """
  @type registry_scanning_rule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      remediation() :: %{
        "recommendation" => recommendation()
      }
      
  """
  @type remediation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      replication_backfill_in_progress_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type replication_backfill_in_progress_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      replication_backfill_invalid_status_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type replication_backfill_invalid_status_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      replication_backfill_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type replication_backfill_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      replication_backfill_progress() :: %{
        "completedReplicationCount" => integer(),
        "failedReplicationCount" => integer(),
        "failureCodes" => list(String.t() | atom()),
        "totalReplicationCount" => integer()
      }
      
  """
  @type replication_backfill_progress() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      replication_backfill_result() :: %{
        "failureCode" => String.t() | atom(),
        "imageId" => image_identifier(),
        "repositoryName" => String.t() | atom(),
        "status" => list(any()),
        "subImageFailureCodes" => list(String.t() | atom())
      }
      
  """
  @type replication_backfill_result() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      replication_backfill_summary() :: %{
        "destination" => replication_destination(),
        "endedAt" => non_neg_integer(),
        "failureCode" => String.t() | atom(),
        "progress" => replication_backfill_progress(),
        "replicationBackfillId" => String.t() | atom(),
        "startedAt" => non_neg_integer(),
        "status" => list(any())
      }
      
  """
  @type replication_backfill_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      replication_configuration() :: %{
        "rules" => list(replication_rule())
      }
      
  """
  @type replication_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      replication_destination() :: %{
        "region" => String.t() | atom(),
        "registryId" => String.t() | atom()
      }
      
  """
  @type replication_destination() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      replication_rule() :: %{
        "deleteReplication" => delete_replication(),
        "destinations" => list(replication_destination()),
        "repositoryFilters" => list(repository_filter())
      }
      
  """
  @type replication_rule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      repository() :: %{
        "createdAt" => non_neg_integer(),
        "encryptionConfiguration" => encryption_configuration(),
        "imageScanningConfiguration" => image_scanning_configuration(),
        "imageTagMutability" => list(any()),
        "imageTagMutabilityExclusionFilters" => list(image_tag_mutability_exclusion_filter()),
        "registryId" => String.t() | atom(),
        "repositoryArn" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "repositoryUri" => String.t() | atom()
      }
      
  """
  @type repository() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      repository_already_exists_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type repository_already_exists_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      repository_creation_template() :: %{
        "appliedFor" => list(list(any())()),
        "createdAt" => non_neg_integer(),
        "customRoleArn" => String.t() | atom(),
        "description" => String.t() | atom(),
        "encryptionConfiguration" => encryption_configuration_for_repository_creation_template(),
        "imageTagMutability" => list(any()),
        "imageTagMutabilityExclusionFilters" => list(image_tag_mutability_exclusion_filter()),
        "lifecyclePolicy" => String.t() | atom(),
        "prefix" => String.t() | atom(),
        "repositoryPolicy" => String.t() | atom(),
        "resourceTags" => list(tag()),
        "updatedAt" => non_neg_integer()
      }
      
  """
  @type repository_creation_template() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      repository_filter() :: %{
        "filter" => String.t() | atom(),
        "filterType" => list(any())
      }
      
  """
  @type repository_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      repository_not_empty_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type repository_not_empty_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      repository_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type repository_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      repository_policy_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type repository_policy_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      repository_scanning_configuration() :: %{
        "appliedScanFilters" => list(scanning_repository_filter()),
        "repositoryArn" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "scanFrequency" => list(any()),
        "scanOnPush" => boolean()
      }
      
  """
  @type repository_scanning_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      repository_scanning_configuration_failure() :: %{
        "failureCode" => list(any()),
        "failureReason" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type repository_scanning_configuration_failure() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource() :: %{
        "details" => resource_details(),
        "id" => String.t() | atom(),
        "tags" => map(),
        "type" => String.t() | atom()
      }
      
  """
  @type resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_details() :: %{
        "awsEcrContainerImage" => aws_ecr_container_image_details()
      }
      
  """
  @type resource_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      scan_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type scan_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      scanning_repository_filter() :: %{
        "filter" => String.t() | atom(),
        "filterType" => list(any())
      }
      
  """
  @type scanning_repository_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      score_details() :: %{
        "cvss" => cvss_score_details()
      }
      
  """
  @type score_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      secret_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type secret_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      server_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      set_repository_policy_request() :: %{
        optional("force") => boolean(),
        optional("registryId") => String.t() | atom(),
        required("policyText") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type set_repository_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      set_repository_policy_response() :: %{
        "policyText" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type set_repository_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      signing_configuration() :: %{
        "rules" => list(signing_rule())
      }
      
  """
  @type signing_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      signing_configuration_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type signing_configuration_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      signing_repository_filter() :: %{
        "filter" => String.t() | atom(),
        "filterType" => list(any())
      }
      
  """
  @type signing_repository_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      signing_rule() :: %{
        "repositoryFilters" => list(signing_repository_filter()),
        "signingProfileArn" => String.t() | atom()
      }
      
  """
  @type signing_rule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_image_scan_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("imageId") => image_identifier(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type start_image_scan_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_image_scan_response() :: %{
        "imageId" => image_identifier(),
        "imageScanStatus" => image_scan_status(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type start_image_scan_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_lifecycle_policy_preview_request() :: %{
        optional("lifecyclePolicyText") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type start_lifecycle_policy_preview_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_lifecycle_policy_preview_response() :: %{
        "lifecyclePolicyText" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "status" => list(any())
      }
      
  """
  @type start_lifecycle_policy_preview_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_replication_backfill_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("destination") => replication_destination()
      }
      
  """
  @type start_replication_backfill_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      start_replication_backfill_response() :: %{
        "destination" => replication_destination(),
        "registryId" => String.t() | atom(),
        "replicationBackfillId" => String.t() | atom(),
        "startedAt" => non_neg_integer(),
        "status" => list(any())
      }
      
  """
  @type start_replication_backfill_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      stop_replication_backfill_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("replicationBackfillId") => String.t() | atom()
      }
      
  """
  @type stop_replication_backfill_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      stop_replication_backfill_response() :: %{
        "destination" => replication_destination(),
        "registryId" => String.t() | atom(),
        "replicationBackfillId" => String.t() | atom(),
        "startedAt" => non_neg_integer(),
        "status" => list(any())
      }
      
  """
  @type stop_replication_backfill_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      subject_identifier() :: %{
        "imageDigest" => String.t() | atom()
      }
      
  """
  @type subject_identifier() :: %{(String.t() | atom()) => any()}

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
        required("resourceArn") => String.t() | atom(),
        required("tags") => list(tag())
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
      
      template_already_exists_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type template_already_exists_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      template_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type template_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      too_many_tags_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type too_many_tags_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      transitioning_image_total_count() :: %{
        "imageTotalCount" => integer(),
        "targetStorageClass" => list(any())
      }
      
  """
  @type transitioning_image_total_count() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      unable_to_access_secret_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type unable_to_access_secret_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      unable_to_decrypt_secret_value_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type unable_to_decrypt_secret_value_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      unable_to_get_upstream_image_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type unable_to_get_upstream_image_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      unable_to_get_upstream_layer_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type unable_to_get_upstream_layer_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      unable_to_list_upstream_image_referrers_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type unable_to_list_upstream_image_referrers_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      unsupported_image_type_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type unsupported_image_type_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      unsupported_upstream_registry_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type unsupported_upstream_registry_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      untag_resource_request() :: %{
        required("resourceArn") => String.t() | atom(),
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
      
      update_image_storage_class_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("imageId") => image_identifier(),
        required("repositoryName") => String.t() | atom(),
        required("targetStorageClass") => list(any())
      }
      
  """
  @type update_image_storage_class_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_image_storage_class_response() :: %{
        "imageId" => image_identifier(),
        "imageStatus" => list(any()),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type update_image_storage_class_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_pull_through_cache_rule_request() :: %{
        optional("credentialArn") => String.t() | atom(),
        optional("customRoleArn") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        optional("upstreamRoleArn") => String.t() | atom(),
        required("ecrRepositoryPrefix") => String.t() | atom()
      }
      
  """
  @type update_pull_through_cache_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_pull_through_cache_rule_response() :: %{
        "credentialArn" => String.t() | atom(),
        "customRoleArn" => String.t() | atom(),
        "ecrRepositoryPrefix" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "upstreamRepositoryPrefix" => String.t() | atom(),
        "upstreamRoleArn" => String.t() | atom()
      }
      
  """
  @type update_pull_through_cache_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_repository_creation_template_request() :: %{
        optional("appliedFor") => list(list(any())()),
        optional("customRoleArn") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("encryptionConfiguration") => encryption_configuration_for_repository_creation_template(),
        optional("imageTagMutability") => list(any()),
        optional("imageTagMutabilityExclusionFilters") => list(image_tag_mutability_exclusion_filter()),
        optional("lifecyclePolicy") => String.t() | atom(),
        optional("repositoryPolicy") => String.t() | atom(),
        optional("resourceTags") => list(tag()),
        required("prefix") => String.t() | atom()
      }
      
  """
  @type update_repository_creation_template_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      update_repository_creation_template_response() :: %{
        "registryId" => String.t() | atom(),
        "repositoryCreationTemplate" => repository_creation_template()
      }
      
  """
  @type update_repository_creation_template_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      upload_layer_part_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("layerPartBlob") => binary(),
        required("partFirstByte") => float(),
        required("partLastByte") => float(),
        required("repositoryName") => String.t() | atom(),
        required("uploadId") => String.t() | atom()
      }
      
  """
  @type upload_layer_part_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      upload_layer_part_response() :: %{
        "lastByteReceived" => float(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "uploadId" => String.t() | atom()
      }
      
  """
  @type upload_layer_part_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      upload_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type upload_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validate_pull_through_cache_rule_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("ecrRepositoryPrefix") => String.t() | atom()
      }
      
  """
  @type validate_pull_through_cache_rule_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validate_pull_through_cache_rule_response() :: %{
        "credentialArn" => String.t() | atom(),
        "customRoleArn" => String.t() | atom(),
        "ecrRepositoryPrefix" => String.t() | atom(),
        "failure" => String.t() | atom(),
        "isValid" => boolean(),
        "registryId" => String.t() | atom(),
        "upstreamRegistryUrl" => String.t() | atom(),
        "upstreamRepositoryPrefix" => String.t() | atom(),
        "upstreamRoleArn" => String.t() | atom()
      }
      
  """
  @type validate_pull_through_cache_rule_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      validation_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type validation_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      vulnerable_package() :: %{
        "arch" => String.t() | atom(),
        "epoch" => integer(),
        "filePath" => String.t() | atom(),
        "fixedInVersion" => String.t() | atom(),
        "name" => String.t() | atom(),
        "packageManager" => String.t() | atom(),
        "release" => String.t() | atom(),
        "sourceLayerHash" => String.t() | atom(),
        "version" => String.t() | atom()
      }
      
  """
  @type vulnerable_package() :: %{(String.t() | atom()) => any()}

  @type batch_check_layer_availability_errors() ::
          server_exception() | repository_not_found_exception() | invalid_parameter_exception()

  @type batch_delete_image_errors() ::
          server_exception() | repository_not_found_exception() | invalid_parameter_exception()

  @type batch_get_image_errors() ::
          unable_to_get_upstream_image_exception()
          | server_exception()
          | repository_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type batch_get_repository_scanning_configuration_errors() ::
          validation_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type complete_layer_upload_errors() ::
          upload_not_found_exception()
          | server_exception()
          | repository_not_found_exception()
          | layer_part_too_small_exception()
          | layer_already_exists_exception()
          | kms_exception()
          | invalid_parameter_exception()
          | invalid_layer_exception()
          | empty_upload_exception()

  @type create_pull_through_cache_rule_errors() ::
          validation_exception()
          | unsupported_upstream_registry_exception()
          | unable_to_decrypt_secret_value_exception()
          | unable_to_access_secret_exception()
          | server_exception()
          | secret_not_found_exception()
          | pull_through_cache_rule_already_exists_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type create_repository_errors() ::
          too_many_tags_exception()
          | server_exception()
          | repository_already_exists_exception()
          | limit_exceeded_exception()
          | kms_exception()
          | invalid_tag_parameter_exception()
          | invalid_parameter_exception()

  @type create_repository_creation_template_errors() ::
          validation_exception()
          | template_already_exists_exception()
          | server_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type delete_lifecycle_policy_errors() ::
          validation_exception()
          | server_exception()
          | repository_not_found_exception()
          | lifecycle_policy_not_found_exception()
          | invalid_parameter_exception()

  @type delete_pull_through_cache_rule_errors() ::
          validation_exception()
          | server_exception()
          | pull_through_cache_rule_not_found_exception()
          | invalid_parameter_exception()

  @type delete_registry_policy_errors() ::
          validation_exception()
          | server_exception()
          | registry_policy_not_found_exception()
          | invalid_parameter_exception()

  @type delete_repository_errors() ::
          server_exception()
          | repository_not_found_exception()
          | repository_not_empty_exception()
          | kms_exception()
          | invalid_parameter_exception()

  @type delete_repository_creation_template_errors() ::
          validation_exception()
          | template_not_found_exception()
          | server_exception()
          | invalid_parameter_exception()

  @type delete_repository_policy_errors() ::
          server_exception()
          | repository_policy_not_found_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type delete_signing_configuration_errors() ::
          validation_exception()
          | signing_configuration_not_found_exception()
          | server_exception()

  @type deregister_pull_time_update_exclusion_errors() ::
          validation_exception()
          | server_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()
          | exclusion_not_found_exception()

  @type describe_image_replication_status_errors() ::
          validation_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()
          | image_not_found_exception()

  @type describe_image_scan_findings_errors() ::
          validation_exception()
          | server_exception()
          | scan_not_found_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()
          | image_not_found_exception()

  @type describe_image_signing_status_errors() ::
          validation_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()
          | image_not_found_exception()

  @type describe_images_errors() ::
          server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()
          | image_not_found_exception()

  @type describe_pull_through_cache_rules_errors() ::
          validation_exception()
          | server_exception()
          | pull_through_cache_rule_not_found_exception()
          | invalid_parameter_exception()

  @type describe_registry_errors() ::
          validation_exception() | server_exception() | invalid_parameter_exception()

  @type describe_replication_backfill_results_errors() ::
          validation_exception()
          | server_exception()
          | replication_backfill_not_found_exception()
          | invalid_parameter_exception()

  @type describe_repositories_errors() ::
          server_exception() | repository_not_found_exception() | invalid_parameter_exception()

  @type describe_repository_creation_templates_errors() ::
          validation_exception() | server_exception() | invalid_parameter_exception()

  @type get_account_setting_errors() ::
          validation_exception() | server_exception() | invalid_parameter_exception()

  @type get_authorization_token_errors() :: server_exception() | invalid_parameter_exception()

  @type get_download_url_for_layer_errors() ::
          unable_to_get_upstream_layer_exception()
          | server_exception()
          | repository_not_found_exception()
          | layers_not_found_exception()
          | layer_inaccessible_exception()
          | invalid_parameter_exception()

  @type get_lifecycle_policy_errors() ::
          validation_exception()
          | server_exception()
          | repository_not_found_exception()
          | lifecycle_policy_not_found_exception()
          | invalid_parameter_exception()

  @type get_lifecycle_policy_preview_errors() ::
          validation_exception()
          | server_exception()
          | repository_not_found_exception()
          | lifecycle_policy_preview_not_found_exception()
          | invalid_parameter_exception()

  @type get_registry_policy_errors() ::
          validation_exception()
          | server_exception()
          | registry_policy_not_found_exception()
          | invalid_parameter_exception()

  @type get_registry_scanning_configuration_errors() ::
          validation_exception() | server_exception() | invalid_parameter_exception()

  @type get_repository_policy_errors() ::
          server_exception()
          | repository_policy_not_found_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type get_signing_configuration_errors() ::
          validation_exception()
          | signing_configuration_not_found_exception()
          | server_exception()
          | invalid_parameter_exception()

  @type initiate_layer_upload_errors() ::
          server_exception()
          | repository_not_found_exception()
          | kms_exception()
          | invalid_parameter_exception()

  @type list_image_referrers_errors() ::
          validation_exception()
          | unable_to_list_upstream_image_referrers_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type list_images_errors() ::
          server_exception() | repository_not_found_exception() | invalid_parameter_exception()

  @type list_pull_time_update_exclusions_errors() ::
          validation_exception()
          | server_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type list_replication_backfills_errors() ::
          validation_exception() | server_exception() | invalid_parameter_exception()

  @type list_tags_for_resource_errors() ::
          server_exception() | repository_not_found_exception() | invalid_parameter_exception()

  @type put_account_setting_errors() ::
          validation_exception()
          | server_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type put_image_errors() ::
          server_exception()
          | repository_not_found_exception()
          | referenced_images_not_found_exception()
          | limit_exceeded_exception()
          | layers_not_found_exception()
          | kms_exception()
          | invalid_parameter_exception()
          | image_tag_already_exists_exception()
          | image_digest_does_not_match_exception()
          | image_already_exists_exception()

  @type put_image_scanning_configuration_errors() ::
          validation_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type put_image_tag_mutability_errors() ::
          server_exception() | repository_not_found_exception() | invalid_parameter_exception()

  @type put_lifecycle_policy_errors() ::
          validation_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type put_registry_policy_errors() ::
          validation_exception() | server_exception() | invalid_parameter_exception()

  @type put_registry_scanning_configuration_errors() ::
          validation_exception()
          | server_exception()
          | invalid_parameter_exception()
          | blocked_by_organization_policy_exception()

  @type put_replication_configuration_errors() ::
          validation_exception() | server_exception() | invalid_parameter_exception()

  @type put_signing_configuration_errors() ::
          validation_exception() | server_exception() | invalid_parameter_exception()

  @type register_pull_time_update_exclusion_errors() ::
          validation_exception()
          | server_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()
          | exclusion_already_exists_exception()

  @type set_repository_policy_errors() ::
          server_exception() | repository_not_found_exception() | invalid_parameter_exception()

  @type start_image_scan_errors() ::
          validation_exception()
          | unsupported_image_type_exception()
          | server_exception()
          | repository_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()
          | image_not_found_exception()
          | image_archived_exception()

  @type start_lifecycle_policy_preview_errors() ::
          validation_exception()
          | server_exception()
          | repository_not_found_exception()
          | lifecycle_policy_preview_in_progress_exception()
          | lifecycle_policy_not_found_exception()
          | invalid_parameter_exception()

  @type start_replication_backfill_errors() ::
          validation_exception()
          | server_exception()
          | replication_backfill_in_progress_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type stop_replication_backfill_errors() ::
          validation_exception()
          | server_exception()
          | replication_backfill_not_found_exception()
          | replication_backfill_invalid_status_exception()
          | invalid_parameter_exception()

  @type tag_resource_errors() ::
          too_many_tags_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_tag_parameter_exception()
          | invalid_parameter_exception()

  @type untag_resource_errors() ::
          too_many_tags_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_tag_parameter_exception()
          | invalid_parameter_exception()

  @type update_image_storage_class_errors() ::
          validation_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()
          | image_storage_class_update_not_supported_exception()
          | image_not_found_exception()

  @type update_pull_through_cache_rule_errors() ::
          validation_exception()
          | unable_to_decrypt_secret_value_exception()
          | unable_to_access_secret_exception()
          | server_exception()
          | secret_not_found_exception()
          | pull_through_cache_rule_not_found_exception()
          | invalid_parameter_exception()

  @type update_repository_creation_template_errors() ::
          validation_exception()
          | template_not_found_exception()
          | server_exception()
          | invalid_parameter_exception()

  @type upload_layer_part_errors() ::
          upload_not_found_exception()
          | server_exception()
          | repository_not_found_exception()
          | limit_exceeded_exception()
          | kms_exception()
          | invalid_parameter_exception()
          | invalid_layer_part_exception()

  @type validate_pull_through_cache_rule_errors() ::
          validation_exception()
          | server_exception()
          | pull_through_cache_rule_not_found_exception()
          | invalid_parameter_exception()

  def metadata do
    %{
      api_version: "2015-09-21",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "api.ecr",
      global?: false,
      hostname: nil,
      protocol: "json",
      service_id: "ECR",
      signature_version: "v4",
      signing_name: "ecr",
      target_prefix: "AmazonEC2ContainerRegistry_V20150921"
    }
  end

  @doc """
  Checks the availability of one or more image layers in a repository.

  When an image is pushed to a repository, each image layer is checked to verify
  if it
  has been uploaded before. If it has been uploaded, then the image layer is
  skipped.

  This operation is used by the Amazon ECR proxy and is not generally used by
  customers for pulling and pushing images. In most cases, you should use the
  `docker` CLI to pull, tag, and push images.
  """
  @spec batch_check_layer_availability(map(), batch_check_layer_availability_request(), list()) ::
          {:ok, batch_check_layer_availability_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_check_layer_availability_errors()}
  def batch_check_layer_availability(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "BatchCheckLayerAvailability", input, options)
  end

  @doc """
  Deletes a list of specified images within a repository.

  Images are specified with
  either an `imageTag` or `imageDigest`.

  You can remove a tag from an image by specifying the image's tag in your
  request. When
  you remove the last tag from an image, the image is deleted from your
  repository.

  You can completely delete an image (and all of its tags) by specifying the
  image's
  digest in your request.
  """
  @spec batch_delete_image(map(), batch_delete_image_request(), list()) ::
          {:ok, batch_delete_image_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_delete_image_errors()}
  def batch_delete_image(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "BatchDeleteImage", input, options)
  end

  @doc """
  Gets detailed information for an image.

  Images are specified with either an
  `imageTag` or `imageDigest`.

  When an image is pulled, the BatchGetImage API is called once to retrieve the
  image
  manifest.
  """
  @spec batch_get_image(map(), batch_get_image_request(), list()) ::
          {:ok, batch_get_image_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_get_image_errors()}
  def batch_get_image(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "BatchGetImage", input, options)
  end

  @doc """
  Gets the scanning configuration for one or more repositories.
  """
  @spec batch_get_repository_scanning_configuration(
          map(),
          batch_get_repository_scanning_configuration_request(),
          list()
        ) ::
          {:ok, batch_get_repository_scanning_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, batch_get_repository_scanning_configuration_errors()}
  def batch_get_repository_scanning_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "BatchGetRepositoryScanningConfiguration", input, options)
  end

  @doc """
  Informs Amazon ECR that the image layer upload has completed for a specified
  registry,
  repository name, and upload ID.

  You can optionally provide a `sha256` digest
  of the image layer for data validation purposes.

  When an image is pushed, the CompleteLayerUpload API is called once per each new
  image
  layer to verify that the upload has completed.

  This operation is used by the Amazon ECR proxy and is not generally used by
  customers for pulling and pushing images. In most cases, you should use the
  `docker` CLI to pull, tag, and push images.
  """
  @spec complete_layer_upload(map(), complete_layer_upload_request(), list()) ::
          {:ok, complete_layer_upload_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, complete_layer_upload_errors()}
  def complete_layer_upload(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CompleteLayerUpload", input, options)
  end

  @doc """
  Creates a pull through cache rule.

  A pull through cache rule provides a way to cache
  images from an upstream registry source in your Amazon ECR private registry. For
  more
  information, see [Using pull through cache rules](https://docs.aws.amazon.com/AmazonECR/latest/userguide/pull-through-cache.html)
  in the *Amazon Elastic Container Registry User Guide*.
  """
  @spec create_pull_through_cache_rule(map(), create_pull_through_cache_rule_request(), list()) ::
          {:ok, create_pull_through_cache_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_pull_through_cache_rule_errors()}
  def create_pull_through_cache_rule(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreatePullThroughCacheRule", input, options)
  end

  @doc """
  Creates a repository.

  For more information, see [Amazon ECR repositories](https://docs.aws.amazon.com/AmazonECR/latest/userguide/Repositories.html)
  in the
  *Amazon Elastic Container Registry User Guide*.
  """
  @spec create_repository(map(), create_repository_request(), list()) ::
          {:ok, create_repository_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_repository_errors()}
  def create_repository(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateRepository", input, options)
  end

  @doc """
  Creates a repository creation template.

  This template is used to define the settings
  for repositories created by Amazon ECR on your behalf. For example, repositories
  created
  through pull through cache actions. For more information, see [Private repository creation
  templates](https://docs.aws.amazon.com/AmazonECR/latest/userguide/repository-creation-templates.html)
  in the
  *Amazon Elastic Container Registry User Guide*.
  """
  @spec create_repository_creation_template(
          map(),
          create_repository_creation_template_request(),
          list()
        ) ::
          {:ok, create_repository_creation_template_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_repository_creation_template_errors()}
  def create_repository_creation_template(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreateRepositoryCreationTemplate", input, options)
  end

  @doc """
  Deletes the lifecycle policy associated with the specified repository.
  """
  @spec delete_lifecycle_policy(map(), delete_lifecycle_policy_request(), list()) ::
          {:ok, delete_lifecycle_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_lifecycle_policy_errors()}
  def delete_lifecycle_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteLifecyclePolicy", input, options)
  end

  @doc """
  Deletes a pull through cache rule.
  """
  @spec delete_pull_through_cache_rule(map(), delete_pull_through_cache_rule_request(), list()) ::
          {:ok, delete_pull_through_cache_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_pull_through_cache_rule_errors()}
  def delete_pull_through_cache_rule(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeletePullThroughCacheRule", input, options)
  end

  @doc """
  Deletes the registry permissions policy.
  """
  @spec delete_registry_policy(map(), delete_registry_policy_request(), list()) ::
          {:ok, delete_registry_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_registry_policy_errors()}
  def delete_registry_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteRegistryPolicy", input, options)
  end

  @doc """
  Deletes a repository.

  If the repository isn't empty, you must either delete the
  contents of the repository or use the `force` option to delete the repository
  and have Amazon ECR delete all of its contents on your behalf.
  """
  @spec delete_repository(map(), delete_repository_request(), list()) ::
          {:ok, delete_repository_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_repository_errors()}
  def delete_repository(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteRepository", input, options)
  end

  @doc """
  Deletes a repository creation template.
  """
  @spec delete_repository_creation_template(
          map(),
          delete_repository_creation_template_request(),
          list()
        ) ::
          {:ok, delete_repository_creation_template_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_repository_creation_template_errors()}
  def delete_repository_creation_template(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteRepositoryCreationTemplate", input, options)
  end

  @doc """
  Deletes the repository policy associated with the specified repository.
  """
  @spec delete_repository_policy(map(), delete_repository_policy_request(), list()) ::
          {:ok, delete_repository_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_repository_policy_errors()}
  def delete_repository_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteRepositoryPolicy", input, options)
  end

  @doc """
  Deletes the registry's signing configuration.

  Images pushed after deletion of the signing
  configuration will no longer be automatically signed.

  For more information, see [Managed signing](https://docs.aws.amazon.com/AmazonECR/latest/userguide/managed-signing.html)
  in the
  *Amazon Elastic Container Registry User Guide*.

  Deleting the signing configuration does not affect existing image signatures.
  """
  @spec delete_signing_configuration(map(), delete_signing_configuration_request(), list()) ::
          {:ok, delete_signing_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_signing_configuration_errors()}
  def delete_signing_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeleteSigningConfiguration", input, options)
  end

  @doc """
  Removes a principal from the pull time update exclusion list for a registry.

  Once removed, Amazon ECR will resume updating the pull time if the specified
  principal pulls an image.
  """
  @spec deregister_pull_time_update_exclusion(
          map(),
          deregister_pull_time_update_exclusion_request(),
          list()
        ) ::
          {:ok, deregister_pull_time_update_exclusion_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, deregister_pull_time_update_exclusion_errors()}
  def deregister_pull_time_update_exclusion(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeregisterPullTimeUpdateExclusion", input, options)
  end

  @doc """
  Returns the replication status for a specified image.
  """
  @spec describe_image_replication_status(
          map(),
          describe_image_replication_status_request(),
          list()
        ) ::
          {:ok, describe_image_replication_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_image_replication_status_errors()}
  def describe_image_replication_status(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeImageReplicationStatus", input, options)
  end

  @doc """
  Returns the scan findings for the specified image.
  """
  @spec describe_image_scan_findings(map(), describe_image_scan_findings_request(), list()) ::
          {:ok, describe_image_scan_findings_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_image_scan_findings_errors()}
  def describe_image_scan_findings(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeImageScanFindings", input, options)
  end

  @doc """
  Returns the signing status for a specified image.

  If the image matched
  signing rules that reference different signing profiles, a status is returned
  for each profile.

  For more information, see [Managed signing](https://docs.aws.amazon.com/AmazonECR/latest/userguide/managed-signing.html)
  in the
  *Amazon Elastic Container Registry User Guide*.
  """
  @spec describe_image_signing_status(map(), describe_image_signing_status_request(), list()) ::
          {:ok, describe_image_signing_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_image_signing_status_errors()}
  def describe_image_signing_status(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeImageSigningStatus", input, options)
  end

  @doc """
  Returns metadata about the images in a repository.

  Starting with Docker version 1.9, the Docker client compresses image layers
  before
  pushing them to a V2 Docker registry. The output of the `docker images`
  command shows the uncompressed image size. Therefore, Docker might return a
  larger
  image than the image shown in the Amazon Web Services Management Console.

  The new version of Amazon ECR
  *Basic Scanning* doesn't use the `ImageDetail$imageScanFindingsSummary` and
  `ImageDetail$imageScanStatus` attributes from the API response to
  return scan results. Use the `DescribeImageScanFindings` API
  instead. For more information about Amazon Web Services native basic scanning,
  see [ Scan images for software vulnerabilities in Amazon
  ECR](https://docs.aws.amazon.com/AmazonECR/latest/userguide/image-scanning.html).
  """
  @spec describe_images(map(), describe_images_request(), list()) ::
          {:ok, describe_images_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_images_errors()}
  def describe_images(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeImages", input, options)
  end

  @doc """
  Returns the pull through cache rules for a registry.
  """
  @spec describe_pull_through_cache_rules(
          map(),
          describe_pull_through_cache_rules_request(),
          list()
        ) ::
          {:ok, describe_pull_through_cache_rules_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_pull_through_cache_rules_errors()}
  def describe_pull_through_cache_rules(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribePullThroughCacheRules", input, options)
  end

  @doc """
  Describes the settings for a registry.

  The replication configuration for a repository
  can be created or updated with the `PutReplicationConfiguration` API
  action.
  """
  @spec describe_registry(map(), describe_registry_request(), list()) ::
          {:ok, describe_registry_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_registry_errors()}
  def describe_registry(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeRegistry", input, options)
  end

  @doc """
  Returns the status, progress, and per-image results for a replication backfill.

  The
  backfill to describe is identified by the `replicationBackfillId` returned by
  the `StartReplicationBackfill` operation.

  The per-image results are available only after the replication backfill reaches
  a
  terminal status.
  """
  @spec describe_replication_backfill_results(
          map(),
          describe_replication_backfill_results_request(),
          list()
        ) ::
          {:ok, describe_replication_backfill_results_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_replication_backfill_results_errors()}
  def describe_replication_backfill_results(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeReplicationBackfillResults", input, options)
  end

  @doc """
  Describes image repositories in a registry.
  """
  @spec describe_repositories(map(), describe_repositories_request(), list()) ::
          {:ok, describe_repositories_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_repositories_errors()}
  def describe_repositories(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeRepositories", input, options)
  end

  @doc """
  Returns details about the repository creation templates in a registry.

  The
  `prefixes` request parameter can be used to return the details for a
  specific repository creation template.
  """
  @spec describe_repository_creation_templates(
          map(),
          describe_repository_creation_templates_request(),
          list()
        ) ::
          {:ok, describe_repository_creation_templates_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_repository_creation_templates_errors()}
  def describe_repository_creation_templates(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeRepositoryCreationTemplates", input, options)
  end

  @doc """
  Retrieves the account setting value for the specified setting name.
  """
  @spec get_account_setting(map(), get_account_setting_request(), list()) ::
          {:ok, get_account_setting_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_account_setting_errors()}
  def get_account_setting(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetAccountSetting", input, options)
  end

  @doc """
  Retrieves an authorization token.

  An authorization token represents your IAM
  authentication credentials and can be used to access any Amazon ECR registry
  that your IAM
  principal has access to. The authorization token is valid for 12 hours.

  The `authorizationToken` returned is a base64 encoded string that can be
  decoded and used in a `docker login` command to authenticate to a registry.
  The CLI offers an `get-login-password` command that simplifies the login
  process. For more information, see [Registry authentication](https://docs.aws.amazon.com/AmazonECR/latest/userguide/Registries.html#registry_auth)
  in the *Amazon Elastic Container Registry User Guide*.
  """
  @spec get_authorization_token(map(), get_authorization_token_request(), list()) ::
          {:ok, get_authorization_token_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_authorization_token_errors()}
  def get_authorization_token(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetAuthorizationToken", input, options)
  end

  @doc """
  Retrieves the pre-signed Amazon S3 download URL corresponding to an image layer.

  You can
  only get URLs for image layers that are referenced in an image.

  When an image is pulled, the GetDownloadUrlForLayer API is called once per image
  layer
  that is not already cached.

  This operation is used by the Amazon ECR proxy and is not generally used by
  customers for pulling and pushing images. In most cases, you should use the
  `docker` CLI to pull, tag, and push images.
  """
  @spec get_download_url_for_layer(map(), get_download_url_for_layer_request(), list()) ::
          {:ok, get_download_url_for_layer_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_download_url_for_layer_errors()}
  def get_download_url_for_layer(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetDownloadUrlForLayer", input, options)
  end

  @doc """
  Retrieves the lifecycle policy for the specified repository.
  """
  @spec get_lifecycle_policy(map(), get_lifecycle_policy_request(), list()) ::
          {:ok, get_lifecycle_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_lifecycle_policy_errors()}
  def get_lifecycle_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetLifecyclePolicy", input, options)
  end

  @doc """
  Retrieves the results of the lifecycle policy preview request for the specified
  repository.
  """
  @spec get_lifecycle_policy_preview(map(), get_lifecycle_policy_preview_request(), list()) ::
          {:ok, get_lifecycle_policy_preview_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_lifecycle_policy_preview_errors()}
  def get_lifecycle_policy_preview(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetLifecyclePolicyPreview", input, options)
  end

  @doc """
  Retrieves the permissions policy for a registry.
  """
  @spec get_registry_policy(map(), get_registry_policy_request(), list()) ::
          {:ok, get_registry_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_registry_policy_errors()}
  def get_registry_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetRegistryPolicy", input, options)
  end

  @doc """
  Retrieves the scanning configuration for a registry.
  """
  @spec get_registry_scanning_configuration(
          map(),
          get_registry_scanning_configuration_request(),
          list()
        ) ::
          {:ok, get_registry_scanning_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_registry_scanning_configuration_errors()}
  def get_registry_scanning_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetRegistryScanningConfiguration", input, options)
  end

  @doc """
  Retrieves the repository policy for the specified repository.
  """
  @spec get_repository_policy(map(), get_repository_policy_request(), list()) ::
          {:ok, get_repository_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_repository_policy_errors()}
  def get_repository_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetRepositoryPolicy", input, options)
  end

  @doc """
  Retrieves the registry's signing configuration, which defines
  rules for automatically signing images using Amazon Web Services Signer.

  For more information, see [Managed signing](https://docs.aws.amazon.com/AmazonECR/latest/userguide/managed-signing.html)
  in the
  *Amazon Elastic Container Registry User Guide*.
  """
  @spec get_signing_configuration(map(), get_signing_configuration_request(), list()) ::
          {:ok, get_signing_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_signing_configuration_errors()}
  def get_signing_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetSigningConfiguration", input, options)
  end

  @doc """
  Notifies Amazon ECR that you intend to upload an image layer.

  When an image is pushed, the InitiateLayerUpload API is called once per image
  layer
  that has not already been uploaded. Whether or not an image layer has been
  uploaded is
  determined by the BatchCheckLayerAvailability API action.

  This operation is used by the Amazon ECR proxy and is not generally used by
  customers for pulling and pushing images. In most cases, you should use the
  `docker` CLI to pull, tag, and push images.
  """
  @spec initiate_layer_upload(map(), initiate_layer_upload_request(), list()) ::
          {:ok, initiate_layer_upload_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, initiate_layer_upload_errors()}
  def initiate_layer_upload(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "InitiateLayerUpload", input, options)
  end

  @doc """
  Lists the artifacts associated with a specified subject image.

  The IAM principal invoking this operation must have the `ecr:BatchGetImage`
  permission.
  """
  @spec list_image_referrers(map(), list_image_referrers_request(), list()) ::
          {:ok, list_image_referrers_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_image_referrers_errors()}
  def list_image_referrers(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListImageReferrers", input, options)
  end

  @doc """
  Lists all the image IDs for the specified repository.

  You can filter images based on whether or not they are tagged by using the
  `tagStatus` filter and specifying either `TAGGED`,
  `UNTAGGED` or `ANY`. For example, you can filter your results
  to return only `UNTAGGED` images and then pipe that result to a
  `BatchDeleteImage` operation to delete them. Or, you can filter your
  results to return only `TAGGED` images to list all of the tags in your
  repository.
  """
  @spec list_images(map(), list_images_request(), list()) ::
          {:ok, list_images_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_images_errors()}
  def list_images(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListImages", input, options)
  end

  @doc """
  Lists the IAM principals that are excluded from having their image pull times
  recorded.
  """
  @spec list_pull_time_update_exclusions(
          map(),
          list_pull_time_update_exclusions_request(),
          list()
        ) ::
          {:ok, list_pull_time_update_exclusions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_pull_time_update_exclusions_errors()}
  def list_pull_time_update_exclusions(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListPullTimeUpdateExclusions", input, options)
  end

  @doc """
  Lists the replication backfills for a registry, including their status and
  progress.

  Replication backfills that have reached a terminal status are retained for 90
  days
  after they end, after which they are no longer returned.
  """
  @spec list_replication_backfills(map(), list_replication_backfills_request(), list()) ::
          {:ok, list_replication_backfills_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_replication_backfills_errors()}
  def list_replication_backfills(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListReplicationBackfills", input, options)
  end

  @doc """
  List the tags for an Amazon ECR resource.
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
  Allows you to change the basic scan type version or registry policy scope.
  """
  @spec put_account_setting(map(), put_account_setting_request(), list()) ::
          {:ok, put_account_setting_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_account_setting_errors()}
  def put_account_setting(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutAccountSetting", input, options)
  end

  @doc """
  Creates or updates the image manifest and tags associated with an image.

  When an image is pushed and all new image layers have been uploaded, the
  PutImage API
  is called once to create or update the image manifest and the tags associated
  with the
  image.

  This operation is used by the Amazon ECR proxy and is not generally used by
  customers for pulling and pushing images. In most cases, you should use the
  `docker` CLI to pull, tag, and push images.
  """
  @spec put_image(map(), put_image_request(), list()) ::
          {:ok, put_image_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_image_errors()}
  def put_image(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutImage", input, options)
  end

  @doc """

  The `PutImageScanningConfiguration` API is being deprecated, in favor
  of specifying the image scanning configuration at the registry level.

  For more
  information, see `PutRegistryScanningConfiguration`.

  Updates the image scanning configuration for the specified repository.
  """
  @spec put_image_scanning_configuration(
          map(),
          put_image_scanning_configuration_request(),
          list()
        ) ::
          {:ok, put_image_scanning_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_image_scanning_configuration_errors()}
  def put_image_scanning_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutImageScanningConfiguration", input, options)
  end

  @doc """
  Updates the image tag mutability settings for the specified repository.

  For more
  information, see [Image tag mutability](https://docs.aws.amazon.com/AmazonECR/latest/userguide/image-tag-mutability.html)
  in the *Amazon Elastic Container Registry User Guide*.
  """
  @spec put_image_tag_mutability(map(), put_image_tag_mutability_request(), list()) ::
          {:ok, put_image_tag_mutability_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_image_tag_mutability_errors()}
  def put_image_tag_mutability(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutImageTagMutability", input, options)
  end

  @doc """
  Creates or updates the lifecycle policy for the specified repository.

  For more
  information, see [Lifecycle policy template](https://docs.aws.amazon.com/AmazonECR/latest/userguide/LifecyclePolicies.html).
  """
  @spec put_lifecycle_policy(map(), put_lifecycle_policy_request(), list()) ::
          {:ok, put_lifecycle_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_lifecycle_policy_errors()}
  def put_lifecycle_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutLifecyclePolicy", input, options)
  end

  @doc """
  Creates or updates the permissions policy for your registry.

  A registry policy is used to specify permissions for another Amazon Web Services
  account and is used
  when configuring cross-account replication. For more information, see [Registry permissions](https://docs.aws.amazon.com/AmazonECR/latest/userguide/registry-permissions.html)
  in the *Amazon Elastic Container Registry User Guide*.
  """
  @spec put_registry_policy(map(), put_registry_policy_request(), list()) ::
          {:ok, put_registry_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_registry_policy_errors()}
  def put_registry_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutRegistryPolicy", input, options)
  end

  @doc """
  Creates or updates the scanning configuration for your private registry.
  """
  @spec put_registry_scanning_configuration(
          map(),
          put_registry_scanning_configuration_request(),
          list()
        ) ::
          {:ok, put_registry_scanning_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_registry_scanning_configuration_errors()}
  def put_registry_scanning_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutRegistryScanningConfiguration", input, options)
  end

  @doc """
  Creates or updates the replication configuration for a registry.

  The existing
  replication configuration for a repository can be retrieved with the
  `DescribeRegistry` API action. The first time the
  PutReplicationConfiguration API is called, a service-linked IAM role is created
  in
  your account for the replication process. For more information, see [Using service-linked roles for Amazon
  ECR](https://docs.aws.amazon.com/AmazonECR/latest/userguide/using-service-linked-roles.html)
  in the *Amazon Elastic Container Registry User Guide*.
  For more information on the custom role for replication, see [Creating an IAM role for
  replication](https://docs.aws.amazon.com/AmazonECR/latest/userguide/replication-creation-templates.html#roles-creatingrole-user-console).

  When configuring cross-account replication, the destination account must grant
  the
  source account permission to replicate. This permission is controlled using a
  registry permissions policy. For more information, see `PutRegistryPolicy`.
  """
  @spec put_replication_configuration(map(), put_replication_configuration_request(), list()) ::
          {:ok, put_replication_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_replication_configuration_errors()}
  def put_replication_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutReplicationConfiguration", input, options)
  end

  @doc """
  Creates or updates the registry's signing configuration, which defines
  rules for automatically signing images with Amazon Web Services Signer.

  For more information, see [Managed signing](https://docs.aws.amazon.com/AmazonECR/latest/userguide/managed-signing.html)
  in the
  *Amazon Elastic Container Registry User Guide*.

  To successfully generate a signature, the IAM principal pushing images must have
  permission to sign payloads with the Amazon Web Services Signer signing profile
  referenced in the signing
  configuration.
  """
  @spec put_signing_configuration(map(), put_signing_configuration_request(), list()) ::
          {:ok, put_signing_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_signing_configuration_errors()}
  def put_signing_configuration(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutSigningConfiguration", input, options)
  end

  @doc """
  Adds an IAM principal to the pull time update exclusion list for a registry.

  Amazon ECR will not record the pull time if an excluded principal pulls an
  image.
  """
  @spec register_pull_time_update_exclusion(
          map(),
          register_pull_time_update_exclusion_request(),
          list()
        ) ::
          {:ok, register_pull_time_update_exclusion_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, register_pull_time_update_exclusion_errors()}
  def register_pull_time_update_exclusion(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "RegisterPullTimeUpdateExclusion", input, options)
  end

  @doc """
  Applies a repository policy to the specified repository to control access
  permissions.

  For more information, see [Amazon ECR Repository policies](https://docs.aws.amazon.com/AmazonECR/latest/userguide/repository-policies.html)
  in the *Amazon Elastic Container Registry User Guide*.
  """
  @spec set_repository_policy(map(), set_repository_policy_request(), list()) ::
          {:ok, set_repository_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, set_repository_policy_errors()}
  def set_repository_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "SetRepositoryPolicy", input, options)
  end

  @doc """
  Starts a basic image vulnerability scan.

  A basic image scan can only be started once per 24 hours on an individual image.
  This
  limit includes if an image was scanned on initial push. You can start up to
  100,000
  basic scans per 24 hours. This limit includes both scans on initial push and
  scans
  initiated by the StartImageScan API. For more information, see [Basic scanning](https://docs.aws.amazon.com/AmazonECR/latest/userguide/image-scanning-basic.html)
  in the *Amazon Elastic Container Registry User Guide*.
  """
  @spec start_image_scan(map(), start_image_scan_request(), list()) ::
          {:ok, start_image_scan_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_image_scan_errors()}
  def start_image_scan(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "StartImageScan", input, options)
  end

  @doc """
  Starts a preview of a lifecycle policy for the specified repository.

  This allows you
  to see the results before associating the lifecycle policy with the repository.
  """
  @spec start_lifecycle_policy_preview(map(), start_lifecycle_policy_preview_request(), list()) ::
          {:ok, start_lifecycle_policy_preview_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_lifecycle_policy_preview_errors()}
  def start_lifecycle_policy_preview(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "StartLifecyclePolicyPreview", input, options)
  end

  @doc """
  Starts a replication backfill for a registry.

  A replication backfill replicates a
  registry's existing images that match its replication configuration to the
  specified
  destination. Use the `DescribeReplicationBackfillResults` operation to
  monitor the progress of a replication backfill, and to retrieve its per-image
  results
  after it reaches a terminal status.

  The destination must already be configured in the registry's replication
  configuration.

  Only one replication backfill can be in progress for a given destination Region
  at
  a time. Starting a replication backfill for a destination Region that already
  has one
  in progress fails with a `ReplicationBackfillInProgressException`. In
  addition, a registry can have at most 10 replication backfills in progress at
  once.
  Starting a replication backfill that would exceed this limit fails with a
  `LimitExceededException`.
  """
  @spec start_replication_backfill(map(), start_replication_backfill_request(), list()) ::
          {:ok, start_replication_backfill_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_replication_backfill_errors()}
  def start_replication_backfill(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "StartReplicationBackfill", input, options)
  end

  @doc """
  Stops an in progress replication backfill for a registry.

  The backfill to stop is
  identified by the `replicationBackfillId` returned by the
  `StartReplicationBackfill` operation.

  Images that have already been replicated are not affected, and replications that
  are already in progress continue to completion.
  """
  @spec stop_replication_backfill(map(), stop_replication_backfill_request(), list()) ::
          {:ok, stop_replication_backfill_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, stop_replication_backfill_errors()}
  def stop_replication_backfill(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "StopReplicationBackfill", input, options)
  end

  @doc """
  Adds specified tags to a resource with the specified ARN.

  Existing tags on a resource
  are not changed if they are not specified in the request parameters.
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
  Deletes specified tags from a resource.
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
  Transitions an image between storage classes.

  You can transition images from Amazon ECR standard storage class to Amazon ECR
  archival storage class for long-term storage, or restore archived images back to
  Amazon ECR standard.
  """
  @spec update_image_storage_class(map(), update_image_storage_class_request(), list()) ::
          {:ok, update_image_storage_class_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_image_storage_class_errors()}
  def update_image_storage_class(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateImageStorageClass", input, options)
  end

  @doc """
  Updates an existing pull through cache rule.
  """
  @spec update_pull_through_cache_rule(map(), update_pull_through_cache_rule_request(), list()) ::
          {:ok, update_pull_through_cache_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_pull_through_cache_rule_errors()}
  def update_pull_through_cache_rule(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdatePullThroughCacheRule", input, options)
  end

  @doc """
  Updates an existing repository creation template.
  """
  @spec update_repository_creation_template(
          map(),
          update_repository_creation_template_request(),
          list()
        ) ::
          {:ok, update_repository_creation_template_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_repository_creation_template_errors()}
  def update_repository_creation_template(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UpdateRepositoryCreationTemplate", input, options)
  end

  @doc """
  Uploads an image layer part to Amazon ECR.

  When an image is pushed, each new image layer is uploaded in parts. The maximum
  size
  of each image layer part can be 20971520 bytes (or about 20MB). The
  UploadLayerPart API
  is called once per each new image layer part.

  This operation is used by the Amazon ECR proxy and is not generally used by
  customers for pulling and pushing images. In most cases, you should use the
  `docker` CLI to pull, tag, and push images.
  """
  @spec upload_layer_part(map(), upload_layer_part_request(), list()) ::
          {:ok, upload_layer_part_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, upload_layer_part_errors()}
  def upload_layer_part(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "UploadLayerPart", input, options)
  end

  @doc """
  Validates an existing pull through cache rule for an upstream registry that
  requires
  authentication.

  This will retrieve the contents of the Amazon Web Services Secrets Manager
  secret, verify the
  syntax, and then validate that authentication to the upstream registry is
  successful.
  """
  @spec validate_pull_through_cache_rule(
          map(),
          validate_pull_through_cache_rule_request(),
          list()
        ) ::
          {:ok, validate_pull_through_cache_rule_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, validate_pull_through_cache_rule_errors()}
  def validate_pull_through_cache_rule(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ValidatePullThroughCacheRule", input, options)
  end
end
