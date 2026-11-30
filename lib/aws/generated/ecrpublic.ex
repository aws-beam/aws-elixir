# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.ECRPUBLIC do
  @moduledoc """
  Amazon Elastic Container Registry Public

  Amazon Elastic Container Registry Public (Amazon ECR Public) is a managed
  container image registry service.

  Amazon ECR provides both
  public and private registries to host your container images. You can use the
  Docker CLI or
  your preferred client to push, pull, and manage images. Amazon ECR provides a
  secure, scalable,
  and reliable registry for your Docker or Open Container Initiative (OCI) images.
  Amazon ECR
  supports public repositories with this API. For information about the Amazon ECR
  API for private
  repositories, see [Amazon Elastic Container Registry API Reference](https://docs.aws.amazon.com/AmazonECR/latest/APIReference/Welcome.html).
  """

  alias AWS.Client
  alias AWS.Request

  @typedoc """

  ## Example:
      
      associate_repositories_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("associatedRepositoryName") => String.t() | atom(),
        required("associatedRepositoryType") => list(any()),
        required("repositoryName") => String.t() | atom(),
        required("repositoryType") => list(any())
      }
      
  """
  @type associate_repositories_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      associate_repositories_response() :: %{
        "associatedRepositoryName" => String.t() | atom(),
        "associatedRepositoryType" => list(any()),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "repositoryType" => list(any())
      }
      
  """
  @type associate_repositories_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      associated_repository() :: %{
        "repositoryName" => String.t() | atom(),
        "repositoryType" => list(any())
      }
      
  """
  @type associated_repository() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      association_already_exists_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type association_already_exists_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      association_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type association_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      authorization_data() :: %{
        "authorizationToken" => String.t() | atom(),
        "expiresAt" => non_neg_integer()
      }
      
  """
  @type authorization_data() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      batch_check_layer_availability_request() :: %{
        optional("registryId") => String.t() | atom(),
        optional("repositoryType") => list(any()),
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
        optional("repositoryType") => list(any()),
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
      
      complete_layer_upload_request() :: %{
        optional("registryId") => String.t() | atom(),
        optional("repositoryType") => list(any()),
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
        "repositoryType" => list(any()),
        "uploadId" => String.t() | atom()
      }
      
  """
  @type complete_layer_upload_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      conflict_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      container_image_details() :: %{
        "architecture" => String.t() | atom(),
        "author" => String.t() | atom(),
        "imageHash" => String.t() | atom(),
        "imageTags" => list(String.t() | atom()),
        "platform" => String.t() | atom(),
        "pushedAt" => non_neg_integer(),
        "registry" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type container_image_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_premium_repository_request() :: %{
        optional("catalogData") => repository_catalog_data_input(),
        optional("tags") => list(tag()),
        required("marketplaceProducts") => list(String.t() | atom()),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type create_premium_repository_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_premium_repository_response() :: %{
        "catalogData" => repository_catalog_data(),
        "premiumRepository" => premium_repository()
      }
      
  """
  @type create_premium_repository_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_repository_request() :: %{
        optional("catalogData") => repository_catalog_data_input(),
        optional("tags") => list(tag()),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type create_repository_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      create_repository_response() :: %{
        "catalogData" => repository_catalog_data(),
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
      
      delete_premium_repository_policy_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type delete_premium_repository_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_premium_repository_policy_response() :: %{
        "policyText" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type delete_premium_repository_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_premium_repository_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type delete_premium_repository_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      delete_premium_repository_response() :: %{
        "premiumRepository" => premium_repository()
      }
      
  """
  @type delete_premium_repository_response() :: %{(String.t() | atom()) => any()}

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
      
      deletion_not_allowed_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type deletion_not_allowed_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_entitled_image_tags_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("registryAlias") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type describe_entitled_image_tags_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_entitled_image_tags_response() :: %{
        "imageTagDetails" => list(entitled_image_tag_detail()),
        "nextToken" => String.t() | atom(),
        "registryAlias" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type describe_entitled_image_tags_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_entitled_images_request() :: %{
        optional("imageIds") => list(image_identifier()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        required("registryAlias") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type describe_entitled_images_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_entitled_images_response() :: %{
        "imageDetails" => list(entitled_image_detail()),
        "nextToken" => String.t() | atom(),
        "registryAlias" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type describe_entitled_images_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_entitled_repositories_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }
      
  """
  @type describe_entitled_repositories_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_entitled_repositories_response() :: %{
        "nextToken" => String.t() | atom(),
        "repositories" => list(entitled_repository())
      }
      
  """
  @type describe_entitled_repositories_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_image_scan_findings_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        optional("repositoryType") => list(any()),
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
      
      describe_image_tags_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        optional("repositoryType") => list(any()),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type describe_image_tags_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_image_tags_response() :: %{
        "imageTagDetails" => list(image_tag_detail()),
        "nextToken" => String.t() | atom()
      }
      
  """
  @type describe_image_tags_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_images_request() :: %{
        optional("imageIds") => list(image_identifier()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        optional("repositoryType") => list(any()),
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
      
      describe_premium_repositories_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        optional("repositoryNames") => list(String.t() | atom())
      }
      
  """
  @type describe_premium_repositories_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_premium_repositories_response() :: %{
        "nextToken" => String.t() | atom(),
        "repositories" => list(premium_repository())
      }
      
  """
  @type describe_premium_repositories_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_registries_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }
      
  """
  @type describe_registries_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      describe_registries_response() :: %{
        "nextToken" => String.t() | atom(),
        "registries" => list(registry())
      }
      
  """
  @type describe_registries_response() :: %{(String.t() | atom()) => any()}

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
      
      disassociate_repositories_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("associatedRepositoryName") => String.t() | atom(),
        required("associatedRepositoryType") => list(any()),
        required("repositoryName") => String.t() | atom(),
        required("repositoryType") => list(any())
      }
      
  """
  @type disassociate_repositories_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      disassociate_repositories_response() :: %{
        "associatedRepositoryName" => String.t() | atom(),
        "associatedRepositoryType" => list(any()),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "repositoryType" => list(any())
      }
      
  """
  @type disassociate_repositories_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      empty_upload_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type empty_upload_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      entitled_image_detail() :: %{
        "artifactMediaType" => String.t() | atom(),
        "imageDigest" => String.t() | atom(),
        "imageManifestMediaType" => String.t() | atom(),
        "imagePushedAt" => non_neg_integer(),
        "imageSizeInBytes" => float(),
        "imageStatus" => list(any()),
        "imageTags" => list(String.t() | atom()),
        "repositoryName" => String.t() | atom(),
        "scheduledDeletionAt" => non_neg_integer()
      }
      
  """
  @type entitled_image_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      entitled_image_tag_detail() :: %{
        "createdAt" => non_neg_integer(),
        "imageDetail" => referenced_image_detail(),
        "imageTag" => String.t() | atom()
      }
      
  """
  @type entitled_image_tag_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      entitled_repository() :: %{
        "entitledViaProductId" => String.t() | atom(),
        "registryAlias" => String.t() | atom(),
        "registryDisplayName" => String.t() | atom(),
        "repositoryArn" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "repositoryUri" => String.t() | atom(),
        "state" => list(any())
      }
      
  """
  @type entitled_repository() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      entitlement_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type entitlement_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_authorization_token_request() :: %{}
      
  """
  @type get_authorization_token_request() :: %{}

  @typedoc """

  ## Example:
      
      get_authorization_token_response() :: %{
        "authorizationData" => authorization_data()
      }
      
  """
  @type get_authorization_token_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_download_url_for_publisher_report_request() :: %{
        required("reportId") => String.t() | atom()
      }
      
  """
  @type get_download_url_for_publisher_report_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_download_url_for_publisher_report_response() :: %{
        "downloadUrl" => String.t() | atom(),
        "reportId" => String.t() | atom()
      }
      
  """
  @type get_download_url_for_publisher_report_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_premium_repository_catalog_data_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type get_premium_repository_catalog_data_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_premium_repository_catalog_data_response() :: %{
        "catalogData" => repository_catalog_data(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type get_premium_repository_catalog_data_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_premium_repository_policy_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type get_premium_repository_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_premium_repository_policy_response() :: %{
        "policyText" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type get_premium_repository_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_registry_catalog_data_request() :: %{}
      
  """
  @type get_registry_catalog_data_request() :: %{}

  @typedoc """

  ## Example:
      
      get_registry_catalog_data_response() :: %{
        "registryCatalogData" => registry_catalog_data()
      }
      
  """
  @type get_registry_catalog_data_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_repository_catalog_data_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type get_repository_catalog_data_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      get_repository_catalog_data_response() :: %{
        "catalogData" => repository_catalog_data()
      }
      
  """
  @type get_repository_catalog_data_response() :: %{(String.t() | atom()) => any()}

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
      
      image() :: %{
        "imageId" => image_identifier(),
        "imageManifest" => String.t() | atom(),
        "imageManifestMediaType" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "repositoryType" => list(any()),
        "subjectManifestDigest" => String.t() | atom()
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
      
      image_detail() :: %{
        "artifactMediaType" => String.t() | atom(),
        "imageDigest" => String.t() | atom(),
        "imageManifestMediaType" => String.t() | atom(),
        "imagePushedAt" => non_neg_integer(),
        "imageSizeInBytes" => float(),
        "imageStatus" => list(any()),
        "imageTags" => list(String.t() | atom()),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "repositoryType" => list(any()),
        "scheduledDeletionAt" => non_neg_integer(),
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
      
      image_scan_finding() :: %{
        "awsAccountId" => String.t() | atom(),
        "description" => String.t() | atom(),
        "exploitAvailable" => String.t() | atom(),
        "findingId" => String.t() | atom(),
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
  @type image_scan_finding() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_scan_findings() :: %{
        "findingSeverityCounts" => map(),
        "findings" => list(image_scan_finding()),
        "imageScanCompletedAt" => non_neg_integer(),
        "vulnerabilitySourceUpdatedAt" => non_neg_integer()
      }
      
  """
  @type image_scan_findings() :: %{(String.t() | atom()) => any()}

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
      
      image_tag_already_exists_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type image_tag_already_exists_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      image_tag_detail() :: %{
        "createdAt" => non_neg_integer(),
        "imageDetail" => referenced_image_detail(),
        "imageTag" => String.t() | atom()
      }
      
  """
  @type image_tag_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      initiate_layer_upload_request() :: %{
        optional("registryId") => String.t() | atom(),
        optional("repositoryType") => list(any()),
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
      
      limit_exceeded_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type limit_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_publisher_reports_request() :: %{
        optional("granularity") => list(any()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("reportType") => list(any())
      }
      
  """
  @type list_publisher_reports_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      list_publisher_reports_response() :: %{
        "nextToken" => String.t() | atom(),
        "reports" => list(publisher_report())
      }
      
  """
  @type list_publisher_reports_response() :: %{(String.t() | atom()) => any()}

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
      
      premium_repository() :: %{
        "associatedRepositories" => list(associated_repository()),
        "createdAt" => non_neg_integer(),
        "marketplaceProducts" => list(String.t() | atom()),
        "registryId" => String.t() | atom(),
        "repositoryArn" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "repositoryUri" => String.t() | atom(),
        "state" => list(any())
      }
      
  """
  @type premium_repository() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      publisher_report() :: %{
        "createdAt" => non_neg_integer(),
        "granularity" => list(any()),
        "period" => publisher_report_period(),
        "reportId" => String.t() | atom(),
        "reportType" => list(any()),
        "sizeInBytes" => float()
      }
      
  """
  @type publisher_report() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      publisher_report_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type publisher_report_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      publisher_report_period() :: %{
        "endDate" => String.t() | atom(),
        "startDate" => String.t() | atom()
      }
      
  """
  @type publisher_report_period() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_image_request() :: %{
        optional("imageDigest") => String.t() | atom(),
        optional("imageManifestMediaType") => String.t() | atom(),
        optional("imageTag") => String.t() | atom(),
        optional("registryId") => String.t() | atom(),
        optional("repositoryType") => list(any()),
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
      
      put_premium_repository_catalog_data_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("catalogData") => repository_catalog_data_input(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type put_premium_repository_catalog_data_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_premium_repository_catalog_data_response() :: %{
        "catalogData" => repository_catalog_data(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type put_premium_repository_catalog_data_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_premium_repository_products_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("marketplaceProducts") => list(String.t() | atom()),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type put_premium_repository_products_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_premium_repository_products_response() :: %{
        "marketplaceProducts" => list(String.t() | atom()),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type put_premium_repository_products_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_registry_catalog_data_request() :: %{
        optional("description") => String.t() | atom(),
        optional("displayName") => String.t() | atom(),
        optional("logoImageBlob") => binary()
      }
      
  """
  @type put_registry_catalog_data_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_registry_catalog_data_response() :: %{
        "registryCatalogData" => registry_catalog_data()
      }
      
  """
  @type put_registry_catalog_data_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_repository_catalog_data_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("catalogData") => repository_catalog_data_input(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type put_repository_catalog_data_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      put_repository_catalog_data_response() :: %{
        "catalogData" => repository_catalog_data()
      }
      
  """
  @type put_repository_catalog_data_response() :: %{(String.t() | atom()) => any()}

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
      
      referenced_image_detail() :: %{
        "artifactMediaType" => String.t() | atom(),
        "imageDigest" => String.t() | atom(),
        "imageManifestMediaType" => String.t() | atom(),
        "imagePushedAt" => non_neg_integer(),
        "imageSizeInBytes" => float(),
        "imageStatus" => list(any()),
        "scheduledDeletionAt" => non_neg_integer()
      }
      
  """
  @type referenced_image_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      referenced_images_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type referenced_images_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      registry() :: %{
        "aliases" => list(registry_alias()),
        "premiumRegistryUri" => String.t() | atom(),
        "premiumStatus" => list(any()),
        "registryArn" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "registryUri" => String.t() | atom(),
        "verified" => boolean()
      }
      
  """
  @type registry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      registry_alias() :: %{
        "defaultRegistryAlias" => boolean(),
        "name" => String.t() | atom(),
        "primaryRegistryAlias" => boolean(),
        "status" => list(any())
      }
      
  """
  @type registry_alias() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      registry_catalog_data() :: %{
        "description" => String.t() | atom(),
        "displayName" => String.t() | atom(),
        "logoUrl" => String.t() | atom()
      }
      
  """
  @type registry_catalog_data() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      registry_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type registry_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      remediation() :: %{
        "recommendation" => recommendation()
      }
      
  """
  @type remediation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      repository() :: %{
        "associatedRepositories" => list(associated_repository()),
        "createdAt" => non_neg_integer(),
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
      
      repository_catalog_data() :: %{
        "aboutText" => String.t() | atom(),
        "architectures" => list(String.t() | atom()),
        "artifactTypes" => list(list(any())()),
        "badges" => list(list(any())()),
        "categories" => list(list(any())()),
        "description" => String.t() | atom(),
        "logoUrl" => String.t() | atom(),
        "marketplaceCertified" => boolean(),
        "operatingSystems" => list(String.t() | atom()),
        "usageText" => String.t() | atom()
      }
      
  """
  @type repository_catalog_data() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      repository_catalog_data_input() :: %{
        "aboutText" => String.t() | atom(),
        "architectures" => list(String.t() | atom()),
        "categories" => list(list(any())()),
        "description" => String.t() | atom(),
        "logoImageBlob" => binary(),
        "operatingSystems" => list(String.t() | atom()),
        "usageText" => String.t() | atom()
      }
      
  """
  @type repository_catalog_data_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      repository_catalog_data_not_found_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type repository_catalog_data_not_found_exception() :: %{(String.t() | atom()) => any()}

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
      
      resource() :: %{
        "details" => resource_details(),
        "type" => String.t() | atom()
      }
      
  """
  @type resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      resource_details() :: %{
        "containerImage" => container_image_details()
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
      
      score_details() :: %{
        "cvss" => cvss_score_details()
      }
      
  """
  @type score_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      server_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      set_image_status_request() :: %{
        optional("deprecationPeriodDays") => integer(),
        optional("registryId") => String.t() | atom(),
        required("imageId") => image_identifier(),
        required("repositoryName") => String.t() | atom(),
        required("repositoryType") => list(any()),
        required("status") => list(any())
      }
      
  """
  @type set_image_status_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      set_image_status_response() :: %{
        "imageId" => image_identifier(),
        "repositoryName" => String.t() | atom(),
        "repositoryType" => list(any()),
        "scheduledDeletionAt" => non_neg_integer(),
        "status" => list(any())
      }
      
  """
  @type set_image_status_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      set_premium_repository_policy_request() :: %{
        optional("force") => boolean(),
        optional("registryId") => String.t() | atom(),
        required("policyText") => String.t() | atom(),
        required("repositoryName") => String.t() | atom()
      }
      
  """
  @type set_premium_repository_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      set_premium_repository_policy_response() :: %{
        "policyText" => String.t() | atom(),
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom()
      }
      
  """
  @type set_premium_repository_policy_response() :: %{(String.t() | atom()) => any()}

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
      
      set_repository_state_request() :: %{
        optional("registryId") => String.t() | atom(),
        required("repositoryName") => String.t() | atom(),
        required("repositoryType") => list(any()),
        required("state") => list(any())
      }
      
  """
  @type set_repository_state_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      set_repository_state_response() :: %{
        "registryId" => String.t() | atom(),
        "repositoryName" => String.t() | atom(),
        "repositoryType" => list(any()),
        "state" => list(any())
      }
      
  """
  @type set_repository_state_response() :: %{(String.t() | atom()) => any()}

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
      
      too_many_tags_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type too_many_tags_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:
      
      unsupported_command_exception() :: %{
        "message" => String.t() | atom()
      }
      
  """
  @type unsupported_command_exception() :: %{(String.t() | atom()) => any()}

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
      
      upload_layer_part_request() :: %{
        optional("registryId") => String.t() | atom(),
        optional("repositoryType") => list(any()),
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
        "repositoryType" => list(any()),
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

  @type associate_repositories_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()
          | association_already_exists_exception()

  @type batch_check_layer_availability_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | registry_not_found_exception()
          | invalid_parameter_exception()

  @type batch_delete_image_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()
          | deletion_not_allowed_exception()

  @type complete_layer_upload_errors() ::
          upload_not_found_exception()
          | unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | registry_not_found_exception()
          | layer_part_too_small_exception()
          | layer_already_exists_exception()
          | invalid_parameter_exception()
          | invalid_layer_exception()
          | empty_upload_exception()

  @type create_premium_repository_errors() ::
          validation_exception()
          | unsupported_command_exception()
          | too_many_tags_exception()
          | server_exception()
          | repository_already_exists_exception()
          | limit_exceeded_exception()
          | invalid_tag_parameter_exception()
          | invalid_parameter_exception()

  @type create_repository_errors() ::
          unsupported_command_exception()
          | too_many_tags_exception()
          | server_exception()
          | repository_already_exists_exception()
          | limit_exceeded_exception()
          | invalid_tag_parameter_exception()
          | invalid_parameter_exception()

  @type delete_premium_repository_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | repository_not_empty_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type delete_premium_repository_policy_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_policy_not_found_exception()
          | repository_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type delete_repository_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | repository_not_empty_exception()
          | invalid_parameter_exception()

  @type delete_repository_policy_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_policy_not_found_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type describe_entitled_image_tags_errors() ::
          unsupported_command_exception()
          | server_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()
          | entitlement_not_found_exception()

  @type describe_entitled_images_errors() ::
          unsupported_command_exception()
          | server_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()
          | image_not_found_exception()
          | entitlement_not_found_exception()

  @type describe_entitled_repositories_errors() ::
          unsupported_command_exception()
          | server_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type describe_image_scan_findings_errors() ::
          validation_exception()
          | server_exception()
          | scan_not_found_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()
          | image_not_found_exception()

  @type describe_image_tags_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type describe_images_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()
          | image_not_found_exception()

  @type describe_premium_repositories_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type describe_registries_errors() ::
          unsupported_command_exception() | server_exception() | invalid_parameter_exception()

  @type describe_repositories_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type disassociate_repositories_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()
          | association_not_found_exception()

  @type get_authorization_token_errors() ::
          unsupported_command_exception() | server_exception() | invalid_parameter_exception()

  @type get_download_url_for_publisher_report_errors() ::
          unsupported_command_exception()
          | server_exception()
          | publisher_report_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type get_premium_repository_catalog_data_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | repository_catalog_data_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type get_premium_repository_policy_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_policy_not_found_exception()
          | repository_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type get_registry_catalog_data_errors() :: unsupported_command_exception() | server_exception()

  @type get_repository_catalog_data_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | repository_catalog_data_not_found_exception()
          | invalid_parameter_exception()

  @type get_repository_policy_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_policy_not_found_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type initiate_layer_upload_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | registry_not_found_exception()
          | invalid_parameter_exception()

  @type list_publisher_reports_errors() ::
          unsupported_command_exception()
          | server_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type list_tags_for_resource_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type put_image_errors() ::
          validation_exception()
          | unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | registry_not_found_exception()
          | referenced_images_not_found_exception()
          | limit_exceeded_exception()
          | layers_not_found_exception()
          | invalid_parameter_exception()
          | image_tag_already_exists_exception()
          | image_digest_does_not_match_exception()
          | image_already_exists_exception()
          | conflict_exception()

  @type put_premium_repository_catalog_data_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type put_premium_repository_products_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type put_registry_catalog_data_errors() ::
          unsupported_command_exception() | server_exception() | invalid_parameter_exception()

  @type put_repository_catalog_data_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type set_image_status_errors() ::
          validation_exception()
          | unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()
          | image_not_found_exception()
          | conflict_exception()

  @type set_premium_repository_policy_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type set_repository_policy_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_parameter_exception()

  @type set_repository_state_errors() ::
          unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()

  @type tag_resource_errors() ::
          unsupported_command_exception()
          | too_many_tags_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_tag_parameter_exception()
          | invalid_parameter_exception()

  @type untag_resource_errors() ::
          unsupported_command_exception()
          | too_many_tags_exception()
          | server_exception()
          | repository_not_found_exception()
          | invalid_tag_parameter_exception()
          | invalid_parameter_exception()

  @type upload_layer_part_errors() ::
          upload_not_found_exception()
          | unsupported_command_exception()
          | server_exception()
          | repository_not_found_exception()
          | registry_not_found_exception()
          | limit_exceeded_exception()
          | invalid_parameter_exception()
          | invalid_layer_part_exception()

  def metadata do
    %{
      api_version: "2020-10-30",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "api.ecr-public",
      global?: false,
      hostname: nil,
      protocol: "json",
      service_id: "ECR PUBLIC",
      signature_version: "v4",
      signing_name: "ecr-public",
      target_prefix: "SpencerFrontendService"
    }
  end

  @doc """
  Associates a repository with another repository of a different type in the same
  public
  registry, so that the Amazon ECR Public Gallery shows them side by side.

  One repository must be
  `FREE` and the other must be `PREMIUM`. Both repositories must
  already exist, and each repository can have at most one associated repository.
  """
  @spec associate_repositories(map(), associate_repositories_request(), list()) ::
          {:ok, associate_repositories_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_repositories_errors()}
  def associate_repositories(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "AssociateRepositories", input, options)
  end

  @doc """
  Checks the availability of one or more image layers that are within a repository
  in a
  public registry.

  When an image is pushed to a repository, each image layer is checked to
  verify if it has been uploaded before. If it has been uploaded, then the image
  layer is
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
  Deletes a list of specified images that are within a repository in a public
  registry.

  Images are specified with either an `imageTag` or
  `imageDigest`.

  You can remove a tag from an image by specifying the image's tag in your
  request. When
  you remove the last tag from an image, the image is deleted from your
  repository.

  You can completely delete an image (and all of its tags) by specifying the
  digest of the
  image in your request.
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
  Informs Amazon ECR that the image layer upload is complete for a specified
  public registry,
  repository name, and upload ID.

  You can optionally provide a `sha256` digest of
  the image layer for data validation purposes.

  When an image is pushed, the CompleteLayerUpload API is called once for each new
  image
  layer to verify that the upload is complete.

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
  Creates a premium repository in a public registry for paid content that's sold
  through
  Amazon Web Services Marketplace.

  Your registry must be verified and have an approved custom registry alias;
  otherwise, the request fails with `ValidationException`. The repository starts
  in the `DRAFT` state, and you make it available with
  `SetRepositoryState`.
  """
  @spec create_premium_repository(map(), create_premium_repository_request(), list()) ::
          {:ok, create_premium_repository_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_premium_repository_errors()}
  def create_premium_repository(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "CreatePremiumRepository", input, options)
  end

  @doc """
  Creates a repository in a public registry.

  For more information, see [Public repositories](https://docs.aws.amazon.com/AmazonECR/latest/public/public-repositories.html)
  in the *Amazon Elastic Container Registry Public User Guide*.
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
  Deletes a premium repository in a public registry.

  The repository must be empty before
  you can delete it. While the repository is in the `DRAFT` state, you can remove
  images with `BatchDeleteImage`; after it leaves the `DRAFT` state,
  deprecate images with `SetImageStatus`.
  """
  @spec delete_premium_repository(map(), delete_premium_repository_request(), list()) ::
          {:ok, delete_premium_repository_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_premium_repository_errors()}
  def delete_premium_repository(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeletePremiumRepository", input, options)
  end

  @doc """
  Deletes the repository policy that's associated with the specified premium
  repository.
  """
  @spec delete_premium_repository_policy(
          map(),
          delete_premium_repository_policy_request(),
          list()
        ) ::
          {:ok, delete_premium_repository_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_premium_repository_policy_errors()}
  def delete_premium_repository_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DeletePremiumRepositoryPolicy", input, options)
  end

  @doc """
  Deletes a repository in a public registry.

  If the repository contains images, you must
  either manually delete all images in the repository or use the `force` option.
  This option deletes all images on your behalf before deleting the repository.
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
  Deletes the repository policy that's associated with the specified repository.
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
  Returns the image tag details for a premium repository that you're entitled to
  through
  an Amazon Web Services Marketplace purchase.
  """
  @spec describe_entitled_image_tags(map(), describe_entitled_image_tags_request(), list()) ::
          {:ok, describe_entitled_image_tags_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_entitled_image_tags_errors()}
  def describe_entitled_image_tags(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeEntitledImageTags", input, options)
  end

  @doc """
  Returns metadata about the images in a premium repository that you're entitled
  to
  through an Amazon Web Services Marketplace purchase.
  """
  @spec describe_entitled_images(map(), describe_entitled_images_request(), list()) ::
          {:ok, describe_entitled_images_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_entitled_images_errors()}
  def describe_entitled_images(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeEntitledImages", input, options)
  end

  @doc """
  Returns the premium repositories that you're entitled to through your active
  Amazon Web Services Marketplace
  purchases.

  Amazon ECR looks up your purchases by calling the Amazon Web Services
  Marketplace `SearchAgreements`
  operation on your behalf, so you need permission for the
  `aws-marketplace:SearchAgreements` action in addition to
  `ecr-public:DescribeEntitledRepositories`.
  """
  @spec describe_entitled_repositories(map(), describe_entitled_repositories_request(), list()) ::
          {:ok, describe_entitled_repositories_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_entitled_repositories_errors()}
  def describe_entitled_repositories(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeEntitledRepositories", input, options)
  end

  @doc """
  Returns the scan status and vulnerability findings for an image in a premium
  repository.

  Images in premium repositories are scanned automatically when they're pushed,
  and are
  rescanned as new vulnerabilities are published. Image scanning isn't currently
  supported
  for free repositories.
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
  Returns the image tag details for a repository in a public registry.
  """
  @spec describe_image_tags(map(), describe_image_tags_request(), list()) ::
          {:ok, describe_image_tags_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_image_tags_errors()}
  def describe_image_tags(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeImageTags", input, options)
  end

  @doc """
  Returns metadata that's related to the images in a repository in a public
  registry.

  Beginning with Docker version 1.9, the Docker client compresses image layers
  before
  pushing them to a V2 Docker registry. The output of the `docker images`
  command shows the uncompressed image size. Therefore, it might return a larger
  image
  size than the image sizes that are returned by `DescribeImages`.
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
  Describes the premium repositories in a public registry, including their Amazon
  Web Services Marketplace products,
  associated repositories, and state.

  Repositories in the `DRAFT`,
  `AVAILABLE`, and `HIDDEN` states are returned.
  """
  @spec describe_premium_repositories(map(), describe_premium_repositories_request(), list()) ::
          {:ok, describe_premium_repositories_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_premium_repositories_errors()}
  def describe_premium_repositories(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribePremiumRepositories", input, options)
  end

  @doc """
  Returns details for a public registry.
  """
  @spec describe_registries(map(), describe_registries_request(), list()) ::
          {:ok, describe_registries_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, describe_registries_errors()}
  def describe_registries(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DescribeRegistries", input, options)
  end

  @doc """
  Describes repositories that are in a public registry.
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
  Removes the association between two repositories in a public registry.

  One repository
  must be `FREE` and the other must be `PREMIUM`.
  """
  @spec disassociate_repositories(map(), disassociate_repositories_request(), list()) ::
          {:ok, disassociate_repositories_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_repositories_errors()}
  def disassociate_repositories(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "DisassociateRepositories", input, options)
  end

  @doc """
  Retrieves an authorization token.

  An authorization token represents your IAM
  authentication credentials. You can use it to access any Amazon ECR registry
  that your IAM
  principal has access to. The authorization token is valid for 12 hours. This API
  requires
  the `ecr-public:GetAuthorizationToken` and
  `sts:GetServiceBearerToken` permissions.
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
  Returns a URL that you can use to download a publisher report as a compressed
  CSV file.

  You can download only reports for your own account. Use `ListPublisherReports`
  to get the report IDs.
  """
  @spec get_download_url_for_publisher_report(
          map(),
          get_download_url_for_publisher_report_request(),
          list()
        ) ::
          {:ok, get_download_url_for_publisher_report_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_download_url_for_publisher_report_errors()}
  def get_download_url_for_publisher_report(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetDownloadUrlForPublisherReport", input, options)
  end

  @doc """
  Retrieves the catalog data that's associated with a premium repository.
  """
  @spec get_premium_repository_catalog_data(
          map(),
          get_premium_repository_catalog_data_request(),
          list()
        ) ::
          {:ok, get_premium_repository_catalog_data_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_premium_repository_catalog_data_errors()}
  def get_premium_repository_catalog_data(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetPremiumRepositoryCatalogData", input, options)
  end

  @doc """
  Retrieves the repository policy for the specified premium repository.
  """
  @spec get_premium_repository_policy(map(), get_premium_repository_policy_request(), list()) ::
          {:ok, get_premium_repository_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_premium_repository_policy_errors()}
  def get_premium_repository_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetPremiumRepositoryPolicy", input, options)
  end

  @doc """
  Retrieves catalog metadata for a public registry.
  """
  @spec get_registry_catalog_data(map(), get_registry_catalog_data_request(), list()) ::
          {:ok, get_registry_catalog_data_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_registry_catalog_data_errors()}
  def get_registry_catalog_data(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetRegistryCatalogData", input, options)
  end

  @doc """
  Retrieve catalog metadata for a repository in a public registry.

  This metadata is
  displayed publicly in the Amazon ECR Public Gallery.
  """
  @spec get_repository_catalog_data(map(), get_repository_catalog_data_request(), list()) ::
          {:ok, get_repository_catalog_data_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_repository_catalog_data_errors()}
  def get_repository_catalog_data(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "GetRepositoryCatalogData", input, options)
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
  Notifies Amazon ECR that you intend to upload an image layer.

  When an image is pushed, the InitiateLayerUpload API is called once for each
  image layer
  that hasn't already been uploaded. Whether an image layer uploads is determined
  by the
  BatchCheckLayerAvailability API action.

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
  Lists the publisher reports for your public registry that were created in the
  last 365
  days.

  Each report is a compressed CSV file. Reports include images in your premium
  repositories and in free repositories that are associated with a premium
  repository.
  """
  @spec list_publisher_reports(map(), list_publisher_reports_request(), list()) ::
          {:ok, list_publisher_reports_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_publisher_reports_errors()}
  def list_publisher_reports(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "ListPublisherReports", input, options)
  end

  @doc """
  List the tags for an Amazon ECR Public resource.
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
  Creates or updates the image manifest and tags that are associated with an
  image.

  When an image is pushed and all new image layers have been uploaded, the
  PutImage API is
  called once to create or update the image manifest and the tags that are
  associated with
  the image.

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
  Updates the catalog data for a premium repository.

  Fields that you include replace the
  stored values, and fields that you leave out aren't changed. A premium
  repository is listed
  in the Amazon ECR Public Gallery when it's `AVAILABLE` and at least one of its
  Amazon Web Services Marketplace
  products is public.
  """
  @spec put_premium_repository_catalog_data(
          map(),
          put_premium_repository_catalog_data_request(),
          list()
        ) ::
          {:ok, put_premium_repository_catalog_data_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_premium_repository_catalog_data_errors()}
  def put_premium_repository_catalog_data(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutPremiumRepositoryCatalogData", input, options)
  end

  @doc """
  Replaces the list of Amazon Web Services Marketplace products for a premium
  repository.

  You must specify the full
  list of products, from one to five. To add a product, include it with the
  existing
  products.

  You can remove a product only while the repository is in the `DRAFT` state.
  After the repository leaves the `DRAFT` state, you can only add products. A
  request that leaves out an existing product fails with
  `InvalidParameterException`.
  """
  @spec put_premium_repository_products(map(), put_premium_repository_products_request(), list()) ::
          {:ok, put_premium_repository_products_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_premium_repository_products_errors()}
  def put_premium_repository_products(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutPremiumRepositoryProducts", input, options)
  end

  @doc """
  Create or update the catalog data for a public registry.
  """
  @spec put_registry_catalog_data(map(), put_registry_catalog_data_request(), list()) ::
          {:ok, put_registry_catalog_data_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_registry_catalog_data_errors()}
  def put_registry_catalog_data(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutRegistryCatalogData", input, options)
  end

  @doc """
  Creates or updates the catalog data for a repository in a public registry.
  """
  @spec put_repository_catalog_data(map(), put_repository_catalog_data_request(), list()) ::
          {:ok, put_repository_catalog_data_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_repository_catalog_data_errors()}
  def put_repository_catalog_data(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "PutRepositoryCatalogData", input, options)
  end

  @doc """
  Sets the status of an image in a premium repository to `ACTIVE` or
  `DEPRECATED`.

  When you deprecate an image, Amazon ECR deletes it after the
  deprecation period ends. You can't use this operation while the repository is in
  the
  `DRAFT` state.
  """
  @spec set_image_status(map(), set_image_status_request(), list()) ::
          {:ok, set_image_status_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, set_image_status_errors()}
  def set_image_status(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "SetImageStatus", input, options)
  end

  @doc """
  Applies a repository policy to the specified premium repository to control
  access
  permissions.

  For more information, see [Amazon ECR repository policies](https://docs.aws.amazon.com/AmazonECR/latest/public/public-repository-policies.html)
  in the *Amazon Elastic Container Registry Public User Guide*.
  """
  @spec set_premium_repository_policy(map(), set_premium_repository_policy_request(), list()) ::
          {:ok, set_premium_repository_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, set_premium_repository_policy_errors()}
  def set_premium_repository_policy(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "SetPremiumRepositoryPolicy", input, options)
  end

  @doc """
  Applies a repository policy to the specified public repository to control access
  permissions.

  For more information, see [Amazon ECR repository policies](https://docs.aws.amazon.com/AmazonECR/latest/public/public-repository-policies.html)
  in the *Amazon Elastic Container Registry Public User Guide*.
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
  Sets the state of a premium repository.

  Use the state to control whether the repository
  is shown in the Amazon ECR Public Gallery. A premium repository is listed in the
  Amazon ECR Public Gallery when it's `AVAILABLE` and at least one of its Amazon
  Web Services Marketplace
  products is public.
  """
  @spec set_repository_state(map(), set_repository_state_request(), list()) ::
          {:ok, set_repository_state_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, set_repository_state_errors()}
  def set_repository_state(%Client{} = client, input, options \\ []) do
    meta =
      metadata()

    Request.request_post(client, meta, "SetRepositoryState", input, options)
  end

  @doc """
  Associates the specified tags to a resource with the specified `resourceArn`.

  If existing tags on a resource aren't specified in the request parameters, they
  aren't
  changed. When a resource is deleted, the tags associated with that resource are
  also
  deleted.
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
  Uploads an image layer part to Amazon ECR.

  When an image is pushed, each new image layer is uploaded in parts. The maximum
  size of
  each image layer part can be 20971520 bytes (about 20MB). The UploadLayerPart
  API is called
  once for each new image layer part.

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
end
