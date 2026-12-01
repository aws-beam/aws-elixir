# WARNING: DO NOT EDIT, AUTO-GENERATED CODE!
# See https://github.com/aws-beam/aws-codegen for more details.

defmodule AWS.BedrockAgent do
  @moduledoc """
  Amazon Bedrock Agents (now Amazon Bedrock Agents Classic) is no longer open to
  new customers.

  For capabilities similar to Bedrock Agents Classic, explore Amazon Bedrock
  AgentCore. Existing customers can continue to use the service as normal. For
  more information, see [Amazon Bedrock Agents Classic availability change](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-classic-maintenance-mode.html).

  Describes the API operations for creating and managing Amazon Bedrock agents.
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

      action_group_summary() :: %{
        "actionGroupId" => String.t() | atom(),
        "actionGroupName" => String.t() | atom(),
        "actionGroupState" => list(any()),
        "description" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type action_group_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent() :: %{
        "agentArn" => String.t() | atom(),
        "agentCollaboration" => list(any()),
        "agentId" => String.t() | atom(),
        "agentName" => String.t() | atom(),
        "agentResourceRoleArn" => String.t() | atom(),
        "agentStatus" => list(any()),
        "agentVersion" => String.t() | atom(),
        "clientToken" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customOrchestration" => custom_orchestration(),
        "customerEncryptionKeyArn" => String.t() | atom(),
        "description" => String.t() | atom(),
        "failureReasons" => list(String.t() | atom()),
        "foundationModel" => String.t() | atom(),
        "guardrailConfiguration" => guardrail_configuration(),
        "idleSessionTTLInSeconds" => integer(),
        "instruction" => String.t() | atom(),
        "memoryConfiguration" => memory_configuration(),
        "orchestrationType" => list(any()),
        "preparedAt" => non_neg_integer(),
        "promptOverrideConfiguration" => prompt_override_configuration(),
        "recommendedActions" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type agent() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_action_group() :: %{
        "actionGroupExecutor" => list(),
        "actionGroupId" => String.t() | atom(),
        "actionGroupName" => String.t() | atom(),
        "actionGroupState" => list(any()),
        "agentId" => String.t() | atom(),
        "agentVersion" => String.t() | atom(),
        "apiSchema" => list(),
        "clientToken" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "functionSchema" => list(),
        "parentActionGroupSignatureParams" => map(),
        "parentActionSignature" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type agent_action_group() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_alias() :: %{
        "agentAliasArn" => String.t() | atom(),
        "agentAliasHistoryEvents" => list(agent_alias_history_event()),
        "agentAliasId" => String.t() | atom(),
        "agentAliasName" => String.t() | atom(),
        "agentAliasStatus" => list(any()),
        "agentId" => String.t() | atom(),
        "aliasInvocationState" => list(any()),
        "clientToken" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "failureReasons" => list(String.t() | atom()),
        "routingConfiguration" => list(agent_alias_routing_configuration_list_item()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type agent_alias() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_alias_history_event() :: %{
        "endDate" => non_neg_integer(),
        "routingConfiguration" => list(agent_alias_routing_configuration_list_item()),
        "startDate" => non_neg_integer()
      }

  """
  @type agent_alias_history_event() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_alias_routing_configuration_list_item() :: %{
        "agentVersion" => String.t() | atom(),
        "provisionedThroughput" => String.t() | atom()
      }

  """
  @type agent_alias_routing_configuration_list_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_alias_summary() :: %{
        "agentAliasId" => String.t() | atom(),
        "agentAliasName" => String.t() | atom(),
        "agentAliasStatus" => list(any()),
        "aliasInvocationState" => list(any()),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "routingConfiguration" => list(agent_alias_routing_configuration_list_item()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type agent_alias_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_collaborator() :: %{
        "agentDescriptor" => agent_descriptor(),
        "agentId" => String.t() | atom(),
        "agentVersion" => String.t() | atom(),
        "clientToken" => String.t() | atom(),
        "collaborationInstruction" => String.t() | atom(),
        "collaboratorId" => String.t() | atom(),
        "collaboratorName" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "lastUpdatedAt" => non_neg_integer(),
        "relayConversationHistory" => list(any())
      }

  """
  @type agent_collaborator() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_collaborator_summary() :: %{
        "agentDescriptor" => agent_descriptor(),
        "agentId" => String.t() | atom(),
        "agentVersion" => String.t() | atom(),
        "collaborationInstruction" => String.t() | atom(),
        "collaboratorId" => String.t() | atom(),
        "collaboratorName" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "lastUpdatedAt" => non_neg_integer(),
        "relayConversationHistory" => list(any())
      }

  """
  @type agent_collaborator_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_descriptor() :: %{
        "aliasArn" => String.t() | atom()
      }

  """
  @type agent_descriptor() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_flow_node_configuration() :: %{
        "agentAliasArn" => String.t() | atom()
      }

  """
  @type agent_flow_node_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_knowledge_base() :: %{
        "agentId" => String.t() | atom(),
        "agentVersion" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "knowledgeBaseId" => String.t() | atom(),
        "knowledgeBaseState" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type agent_knowledge_base() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_knowledge_base_summary() :: %{
        "description" => String.t() | atom(),
        "knowledgeBaseId" => String.t() | atom(),
        "knowledgeBaseState" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type agent_knowledge_base_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_summary() :: %{
        "agentId" => String.t() | atom(),
        "agentName" => String.t() | atom(),
        "agentStatus" => list(any()),
        "description" => String.t() | atom(),
        "guardrailConfiguration" => guardrail_configuration(),
        "latestAgentVersion" => String.t() | atom(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type agent_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_version() :: %{
        "agentArn" => String.t() | atom(),
        "agentCollaboration" => list(any()),
        "agentId" => String.t() | atom(),
        "agentName" => String.t() | atom(),
        "agentResourceRoleArn" => String.t() | atom(),
        "agentStatus" => list(any()),
        "createdAt" => non_neg_integer(),
        "customerEncryptionKeyArn" => String.t() | atom(),
        "description" => String.t() | atom(),
        "failureReasons" => list(String.t() | atom()),
        "foundationModel" => String.t() | atom(),
        "guardrailConfiguration" => guardrail_configuration(),
        "idleSessionTTLInSeconds" => integer(),
        "instruction" => String.t() | atom(),
        "memoryConfiguration" => memory_configuration(),
        "promptOverrideConfiguration" => prompt_override_configuration(),
        "recommendedActions" => list(String.t() | atom()),
        "updatedAt" => non_neg_integer(),
        "version" => String.t() | atom()
      }

  """
  @type agent_version() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      agent_version_summary() :: %{
        "agentName" => String.t() | atom(),
        "agentStatus" => list(any()),
        "agentVersion" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "guardrailConfiguration" => guardrail_configuration(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type agent_version_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      any_tool_choice() :: %{}

  """
  @type any_tool_choice() :: %{}

  @typedoc """

  ## Example:

      associate_agent_collaborator_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("relayConversationHistory") => list(any()),
        required("agentDescriptor") => agent_descriptor(),
        required("collaborationInstruction") => String.t() | atom(),
        required("collaboratorName") => String.t() | atom()
      }

  """
  @type associate_agent_collaborator_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_agent_collaborator_response() :: %{
        "agentCollaborator" => agent_collaborator()
      }

  """
  @type associate_agent_collaborator_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_agent_knowledge_base_request() :: %{
        optional("knowledgeBaseState") => list(any()),
        required("description") => String.t() | atom(),
        required("knowledgeBaseId") => String.t() | atom()
      }

  """
  @type associate_agent_knowledge_base_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      associate_agent_knowledge_base_response() :: %{
        "agentKnowledgeBase" => agent_knowledge_base()
      }

  """
  @type associate_agent_knowledge_base_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      audio_configuration() :: %{
        "segmentationConfiguration" => audio_segmentation_configuration()
      }

  """
  @type audio_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      audio_extraction_configuration() :: %{
        "audioExtractionStatus" => list(any())
      }

  """
  @type audio_extraction_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      audio_segmentation_configuration() :: %{
        "fixedLengthDuration" => [integer()]
      }

  """
  @type audio_segmentation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      auto_tool_choice() :: %{}

  """
  @type auto_tool_choice() :: %{}

  @typedoc """

  ## Example:

      bedrock_data_automation_configuration() :: %{
        "parsingModality" => list(any())
      }

  """
  @type bedrock_data_automation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      bedrock_embedding_model_configuration() :: %{
        "audio" => list(audio_configuration()),
        "dimensions" => integer(),
        "embeddingDataType" => list(any()),
        "modelConfiguration" => [any()],
        "video" => list(video_configuration())
      }

  """
  @type bedrock_embedding_model_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      bedrock_foundation_model_configuration() :: %{
        "modelArn" => String.t() | atom(),
        "parsingModality" => list(any()),
        "parsingPrompt" => parsing_prompt()
      }

  """
  @type bedrock_foundation_model_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      bedrock_foundation_model_context_enrichment_configuration() :: %{
        "enrichmentStrategyConfiguration" => enrichment_strategy_configuration(),
        "modelArn" => String.t() | atom()
      }

  """
  @type bedrock_foundation_model_context_enrichment_configuration() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      bedrockagent_function() :: %{
        "description" => String.t() | atom(),
        "name" => String.t() | atom(),
        "parameters" => map(),
        "requireConfirmation" => list(any())
      }

  """
  @type bedrockagent_function() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      byte_content_doc() :: %{
        "data" => binary(),
        "mimeType" => [String.t() | atom()]
      }

  """
  @type byte_content_doc() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cache_point_block() :: %{
        "type" => list(any())
      }

  """
  @type cache_point_block() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      chat_prompt_template_configuration() :: %{
        "inputVariables" => list(prompt_input_variable()),
        "messages" => list(message()),
        "system" => list(list()),
        "toolConfiguration" => tool_configuration()
      }

  """
  @type chat_prompt_template_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      chunking_configuration() :: %{
        "chunkingStrategy" => list(any()),
        "fixedSizeChunkingConfiguration" => fixed_size_chunking_configuration(),
        "hierarchicalChunkingConfiguration" => hierarchical_chunking_configuration(),
        "semanticChunkingConfiguration" => semantic_chunking_configuration()
      }

  """
  @type chunking_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      collector_flow_node_configuration() :: %{}

  """
  @type collector_flow_node_configuration() :: %{}

  @typedoc """

  ## Example:

      condition_flow_node_configuration() :: %{
        "conditions" => list(flow_condition())
      }

  """
  @type condition_flow_node_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      conflict_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type conflict_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      confluence_crawler_configuration() :: %{
        "filterConfiguration" => crawl_filter_configuration()
      }

  """
  @type confluence_crawler_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      confluence_data_source_configuration() :: %{
        "crawlerConfiguration" => confluence_crawler_configuration(),
        "sourceConfiguration" => confluence_source_configuration()
      }

  """
  @type confluence_data_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      confluence_source_configuration() :: %{
        "authType" => list(any()),
        "credentialsSecretArn" => String.t() | atom(),
        "hostType" => list(any()),
        "hostUrl" => String.t() | atom()
      }

  """
  @type confluence_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      context_enrichment_configuration() :: %{
        "bedrockFoundationModelConfiguration" => bedrock_foundation_model_context_enrichment_configuration(),
        "type" => list(any())
      }

  """
  @type context_enrichment_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      crawl_filter_configuration() :: %{
        "patternObjectFilter" => pattern_object_filter_configuration(),
        "type" => list(any())
      }

  """
  @type crawl_filter_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_agent_action_group_request() :: %{
        optional("actionGroupExecutor") => list(),
        optional("actionGroupState") => list(any()),
        optional("apiSchema") => list(),
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("functionSchema") => list(),
        optional("parentActionGroupSignature") => list(any()),
        optional("parentActionGroupSignatureParams") => map(),
        required("actionGroupName") => String.t() | atom()
      }

  """
  @type create_agent_action_group_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_agent_action_group_response() :: %{
        "agentActionGroup" => agent_action_group()
      }

  """
  @type create_agent_action_group_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_agent_alias_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("routingConfiguration") => list(agent_alias_routing_configuration_list_item()),
        optional("tags") => map(),
        required("agentAliasName") => String.t() | atom()
      }

  """
  @type create_agent_alias_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_agent_alias_response() :: %{
        "agentAlias" => agent_alias()
      }

  """
  @type create_agent_alias_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_agent_request() :: %{
        optional("agentCollaboration") => list(any()),
        optional("agentResourceRoleArn") => String.t() | atom(),
        optional("clientToken") => String.t() | atom(),
        optional("customOrchestration") => custom_orchestration(),
        optional("customerEncryptionKeyArn") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("foundationModel") => String.t() | atom(),
        optional("guardrailConfiguration") => guardrail_configuration(),
        optional("idleSessionTTLInSeconds") => integer(),
        optional("instruction") => String.t() | atom(),
        optional("memoryConfiguration") => memory_configuration(),
        optional("orchestrationType") => list(any()),
        optional("promptOverrideConfiguration") => prompt_override_configuration(),
        optional("tags") => map(),
        required("agentName") => String.t() | atom()
      }

  """
  @type create_agent_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_agent_response() :: %{
        "agent" => agent()
      }

  """
  @type create_agent_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_data_source_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("dataDeletionPolicy") => list(any()),
        optional("description") => String.t() | atom(),
        optional("serverSideEncryptionConfiguration") => server_side_encryption_configuration(),
        optional("vectorIngestionConfiguration") => vector_ingestion_configuration(),
        required("dataSourceConfiguration") => data_source_configuration(),
        required("name") => String.t() | atom()
      }

  """
  @type create_data_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_data_source_response() :: %{
        "dataSource" => data_source()
      }

  """
  @type create_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_flow_alias_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("concurrencyConfiguration") => flow_alias_concurrency_configuration(),
        optional("description") => String.t() | atom(),
        optional("tags") => map(),
        required("name") => String.t() | atom(),
        required("routingConfiguration") => list(flow_alias_routing_configuration_list_item())
      }

  """
  @type create_flow_alias_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_flow_alias_response() :: %{
        "arn" => String.t() | atom(),
        "concurrencyConfiguration" => flow_alias_concurrency_configuration(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "flowId" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "routingConfiguration" => list(flow_alias_routing_configuration_list_item()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type create_flow_alias_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_flow_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("customerEncryptionKeyArn") => String.t() | atom(),
        optional("definition") => flow_definition(),
        optional("description") => String.t() | atom(),
        optional("tags") => map(),
        required("executionRoleArn") => String.t() | atom(),
        required("name") => String.t() | atom()
      }

  """
  @type create_flow_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_flow_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customerEncryptionKeyArn" => String.t() | atom(),
        "definition" => flow_definition(),
        "description" => String.t() | atom(),
        "executionRoleArn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer(),
        "version" => String.t() | atom()
      }

  """
  @type create_flow_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_flow_version_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom()
      }

  """
  @type create_flow_version_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_flow_version_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customerEncryptionKeyArn" => String.t() | atom(),
        "definition" => flow_definition(),
        "description" => String.t() | atom(),
        "executionRoleArn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "version" => String.t() | atom()
      }

  """
  @type create_flow_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_knowledge_base_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("storageConfiguration") => storage_configuration(),
        optional("tags") => map(),
        optional("trustedIdentitySources") => list(list()),
        optional("userContextModeForRetrieval") => list(any()),
        required("knowledgeBaseConfiguration") => knowledge_base_configuration(),
        required("name") => String.t() | atom(),
        required("roleArn") => String.t() | atom()
      }

  """
  @type create_knowledge_base_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_knowledge_base_response() :: %{
        "knowledgeBase" => knowledge_base()
      }

  """
  @type create_knowledge_base_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_prompt_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("customerEncryptionKeyArn") => String.t() | atom(),
        optional("defaultVariant") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("tags") => map(),
        optional("variants") => list(prompt_variant()),
        required("name") => String.t() | atom()
      }

  """
  @type create_prompt_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_prompt_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customerEncryptionKeyArn" => String.t() | atom(),
        "defaultVariant" => String.t() | atom(),
        "description" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "variants" => list(prompt_variant()),
        "version" => String.t() | atom()
      }

  """
  @type create_prompt_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_prompt_version_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("tags") => map()
      }

  """
  @type create_prompt_version_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_prompt_version_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customerEncryptionKeyArn" => String.t() | atom(),
        "defaultVariant" => String.t() | atom(),
        "description" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "variants" => list(prompt_variant()),
        "version" => String.t() | atom()
      }

  """
  @type create_prompt_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_retrieval_instruction_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("customerEncryptionKeyArn") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("tags") => map(),
        required("instruction") => retrieval_instruction_content(),
        required("name") => String.t() | atom()
      }

  """
  @type create_retrieval_instruction_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_retrieval_instruction_response() :: %{
        "createdAt" => non_neg_integer(),
        "lastTransitionStatus" => list(any()),
        "name" => String.t() | atom(),
        "retrievalInstructionArn" => String.t() | atom(),
        "retrievalInstructionId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type create_retrieval_instruction_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_retrieval_instruction_version_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom()
      }

  """
  @type create_retrieval_instruction_version_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_retrieval_instruction_version_response() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "retrievalInstructionArn" => String.t() | atom(),
        "retrievalInstructionId" => String.t() | atom(),
        "version" => String.t() | atom()
      }

  """
  @type create_retrieval_instruction_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_vpc_configuration_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("hostHeader") => String.t() | atom(),
        optional("name") => String.t() | atom(),
        optional("tlsServerName") => String.t() | atom(),
        required("port") => integer(),
        required("protocol") => list(any()),
        required("resolutionMode") => list(any()),
        required("resourceTarget") => String.t() | atom(),
        required("subnetIds") => list(String.t() | atom()),
        required("vpcId") => String.t() | atom()
      }

  """
  @type create_vpc_configuration_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      create_vpc_configuration_response() :: %{
        "status" => list(any()),
        "vpcConfigurationId" => String.t() | atom()
      }

  """
  @type create_vpc_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      curated_query() :: %{
        "naturalLanguage" => String.t() | atom(),
        "sql" => String.t() | atom()
      }

  """
  @type curated_query() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_content() :: %{
        "customDocumentIdentifier" => custom_document_identifier(),
        "inlineContent" => inline_content(),
        "s3Location" => custom_s3_location(),
        "sourceType" => list(any())
      }

  """
  @type custom_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_document_identifier() :: %{
        "id" => [String.t() | atom()]
      }

  """
  @type custom_document_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_orchestration() :: %{
        "executor" => list()
      }

  """
  @type custom_orchestration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_s3_location() :: %{
        "bucketOwnerAccountId" => String.t() | atom(),
        "uri" => String.t() | atom()
      }

  """
  @type custom_s3_location() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      custom_transformation_configuration() :: %{
        "intermediateStorage" => intermediate_storage(),
        "transformations" => list(transformation())
      }

  """
  @type custom_transformation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      cyclic_connection_flow_validation_details() :: %{
        "connection" => String.t() | atom()
      }

  """
  @type cyclic_connection_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      daily_schedule() :: %{}

  """
  @type daily_schedule() :: %{}

  @typedoc """

  ## Example:

      data_source() :: %{
        "createdAt" => non_neg_integer(),
        "dataDeletionPolicy" => list(any()),
        "dataSourceConfiguration" => data_source_configuration(),
        "dataSourceId" => String.t() | atom(),
        "description" => String.t() | atom(),
        "failureReasons" => list(String.t() | atom()),
        "knowledgeBaseId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "serverSideEncryptionConfiguration" => server_side_encryption_configuration(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer(),
        "vectorIngestionConfiguration" => vector_ingestion_configuration()
      }

  """
  @type data_source() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_source_configuration() :: %{
        "confluenceConfiguration" => confluence_data_source_configuration(),
        "managedKnowledgeBaseConnectorConfiguration" => managed_knowledge_base_connector_configuration(),
        "s3Configuration" => s3_data_source_configuration(),
        "salesforceConfiguration" => salesforce_data_source_configuration(),
        "sharePointConfiguration" => share_point_data_source_configuration(),
        "type" => list(any()),
        "webConfiguration" => web_data_source_configuration()
      }

  """
  @type data_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      data_source_summary() :: %{
        "dataSourceId" => String.t() | atom(),
        "description" => String.t() | atom(),
        "knowledgeBaseId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type data_source_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_agent_action_group_request() :: %{
        optional("skipResourceInUseCheck") => [boolean()]
      }

  """
  @type delete_agent_action_group_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_agent_action_group_response() :: %{}

  """
  @type delete_agent_action_group_response() :: %{}

  @typedoc """

  ## Example:

      delete_agent_alias_request() :: %{}

  """
  @type delete_agent_alias_request() :: %{}

  @typedoc """

  ## Example:

      delete_agent_alias_response() :: %{
        "agentAliasId" => String.t() | atom(),
        "agentAliasStatus" => list(any()),
        "agentId" => String.t() | atom()
      }

  """
  @type delete_agent_alias_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_agent_request() :: %{
        optional("skipResourceInUseCheck") => [boolean()]
      }

  """
  @type delete_agent_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_agent_response() :: %{
        "agentId" => String.t() | atom(),
        "agentStatus" => list(any())
      }

  """
  @type delete_agent_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_agent_version_request() :: %{
        optional("skipResourceInUseCheck") => [boolean()]
      }

  """
  @type delete_agent_version_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_agent_version_response() :: %{
        "agentId" => String.t() | atom(),
        "agentStatus" => list(any()),
        "agentVersion" => String.t() | atom()
      }

  """
  @type delete_agent_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_data_source_request() :: %{}

  """
  @type delete_data_source_request() :: %{}

  @typedoc """

  ## Example:

      delete_data_source_response() :: %{
        "dataSourceId" => String.t() | atom(),
        "knowledgeBaseId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_flow_alias_request() :: %{}

  """
  @type delete_flow_alias_request() :: %{}

  @typedoc """

  ## Example:

      delete_flow_alias_response() :: %{
        "flowId" => String.t() | atom(),
        "id" => String.t() | atom()
      }

  """
  @type delete_flow_alias_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_flow_request() :: %{
        optional("skipResourceInUseCheck") => [boolean()]
      }

  """
  @type delete_flow_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_flow_response() :: %{
        "id" => String.t() | atom()
      }

  """
  @type delete_flow_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_flow_version_request() :: %{
        optional("skipResourceInUseCheck") => [boolean()]
      }

  """
  @type delete_flow_version_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_flow_version_response() :: %{
        "id" => String.t() | atom(),
        "version" => String.t() | atom()
      }

  """
  @type delete_flow_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_knowledge_base_documents_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("documentIdentifiers") => list(document_identifier())
      }

  """
  @type delete_knowledge_base_documents_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_knowledge_base_documents_response() :: %{
        "documentDetails" => list(knowledge_base_document_detail())
      }

  """
  @type delete_knowledge_base_documents_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_knowledge_base_request() :: %{}

  """
  @type delete_knowledge_base_request() :: %{}

  @typedoc """

  ## Example:

      delete_knowledge_base_response() :: %{
        "knowledgeBaseId" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type delete_knowledge_base_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_prompt_request() :: %{
        optional("promptVersion") => String.t() | atom()
      }

  """
  @type delete_prompt_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_prompt_response() :: %{
        "id" => String.t() | atom(),
        "version" => String.t() | atom()
      }

  """
  @type delete_prompt_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_resource_policy_request() :: %{
        optional("expectedRevisionId") => String.t() | atom()
      }

  """
  @type delete_resource_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_resource_policy_response() :: %{
        "resourceArn" => String.t() | atom(),
        "revisionId" => String.t() | atom()
      }

  """
  @type delete_resource_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_retrieval_instruction_request() :: %{
        optional("retrievalInstructionVersion") => String.t() | atom()
      }

  """
  @type delete_retrieval_instruction_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_retrieval_instruction_response() :: %{
        "retrievalInstructionArn" => String.t() | atom(),
        "retrievalInstructionId" => String.t() | atom(),
        "version" => String.t() | atom()
      }

  """
  @type delete_retrieval_instruction_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      delete_vpc_configuration_request() :: %{}

  """
  @type delete_vpc_configuration_request() :: %{}

  @typedoc """

  ## Example:

      delete_vpc_configuration_response() :: %{
        "status" => list(any()),
        "vpcConfigurationId" => String.t() | atom()
      }

  """
  @type delete_vpc_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      deletion_protection_configuration() :: %{
        "deletionProtectionStatus" => list(any()),
        "deletionProtectionThreshold" => [integer()]
      }

  """
  @type deletion_protection_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      disassociate_agent_collaborator_request() :: %{}

  """
  @type disassociate_agent_collaborator_request() :: %{}

  @typedoc """

  ## Example:

      disassociate_agent_collaborator_response() :: %{}

  """
  @type disassociate_agent_collaborator_response() :: %{}

  @typedoc """

  ## Example:

      disassociate_agent_knowledge_base_request() :: %{}

  """
  @type disassociate_agent_knowledge_base_request() :: %{}

  @typedoc """

  ## Example:

      disassociate_agent_knowledge_base_response() :: %{}

  """
  @type disassociate_agent_knowledge_base_response() :: %{}

  @typedoc """

  ## Example:

      document_access_control_entry() :: %{
        "access" => list(any()),
        "name" => [String.t() | atom()],
        "type" => list(any())
      }

  """
  @type document_access_control_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      document_content() :: %{
        "custom" => custom_content(),
        "dataSourceType" => list(any()),
        "s3" => s3_content()
      }

  """
  @type document_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      document_identifier() :: %{
        "custom" => custom_document_identifier(),
        "dataSourceType" => list(any()),
        "s3" => s3_location()
      }

  """
  @type document_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      document_metadata() :: %{
        "accessControlList" => list(document_access_control_entry()),
        "inlineAttributes" => list(metadata_attribute()),
        "s3Location" => custom_s3_location(),
        "type" => list(any())
      }

  """
  @type document_metadata() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      duplicate_condition_expression_flow_validation_details() :: %{
        "expression" => String.t() | atom(),
        "node" => String.t() | atom()
      }

  """
  @type duplicate_condition_expression_flow_validation_details() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      duplicate_connections_flow_validation_details() :: %{
        "source" => String.t() | atom(),
        "target" => String.t() | atom()
      }

  """
  @type duplicate_connections_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      embedding_model_configuration() :: %{
        "bedrockEmbeddingModelConfiguration" => bedrock_embedding_model_configuration()
      }

  """
  @type embedding_model_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      enrichment_strategy_configuration() :: %{
        "method" => list(any())
      }

  """
  @type enrichment_strategy_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      field_for_reranking() :: %{
        "fieldName" => [String.t() | atom()]
      }

  """
  @type field_for_reranking() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      fixed_size_chunking_configuration() :: %{
        "maxTokens" => [integer()],
        "overlapPercentage" => [integer()]
      }

  """
  @type fixed_size_chunking_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_alias_concurrency_configuration() :: %{
        "maxConcurrency" => [integer()],
        "type" => list(any())
      }

  """
  @type flow_alias_concurrency_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_alias_routing_configuration_list_item() :: %{
        "flowVersion" => String.t() | atom()
      }

  """
  @type flow_alias_routing_configuration_list_item() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_alias_summary() :: %{
        "arn" => String.t() | atom(),
        "concurrencyConfiguration" => flow_alias_concurrency_configuration(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "flowId" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "routingConfiguration" => list(flow_alias_routing_configuration_list_item()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type flow_alias_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_condition() :: %{
        "expression" => String.t() | atom(),
        "name" => String.t() | atom()
      }

  """
  @type flow_condition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_conditional_connection_configuration() :: %{
        "condition" => String.t() | atom()
      }

  """
  @type flow_conditional_connection_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_connection() :: %{
        "configuration" => list(),
        "name" => String.t() | atom(),
        "source" => String.t() | atom(),
        "target" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type flow_connection() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_data_connection_configuration() :: %{
        "sourceOutput" => String.t() | atom(),
        "targetInput" => String.t() | atom()
      }

  """
  @type flow_data_connection_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_definition() :: %{
        "connections" => list(flow_connection()),
        "nodes" => list(flow_node())
      }

  """
  @type flow_definition() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_node() :: %{
        "configuration" => list(),
        "inputs" => list(flow_node_input()),
        "name" => String.t() | atom(),
        "outputs" => list(flow_node_output()),
        "type" => list(any())
      }

  """
  @type flow_node() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_node_input() :: %{
        "category" => list(any()),
        "expression" => String.t() | atom(),
        "name" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type flow_node_input() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_node_output() :: %{
        "name" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type flow_node_output() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer(),
        "version" => String.t() | atom()
      }

  """
  @type flow_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_validation() :: %{
        "details" => list(),
        "message" => String.t() | atom(),
        "severity" => list(any()),
        "type" => list(any())
      }

  """
  @type flow_validation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      flow_version_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "id" => String.t() | atom(),
        "status" => list(any()),
        "version" => String.t() | atom()
      }

  """
  @type flow_version_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_action_group_request() :: %{}

  """
  @type get_agent_action_group_request() :: %{}

  @typedoc """

  ## Example:

      get_agent_action_group_response() :: %{
        "agentActionGroup" => agent_action_group()
      }

  """
  @type get_agent_action_group_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_alias_request() :: %{}

  """
  @type get_agent_alias_request() :: %{}

  @typedoc """

  ## Example:

      get_agent_alias_response() :: %{
        "agentAlias" => agent_alias()
      }

  """
  @type get_agent_alias_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_collaborator_request() :: %{}

  """
  @type get_agent_collaborator_request() :: %{}

  @typedoc """

  ## Example:

      get_agent_collaborator_response() :: %{
        "agentCollaborator" => agent_collaborator()
      }

  """
  @type get_agent_collaborator_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_knowledge_base_request() :: %{}

  """
  @type get_agent_knowledge_base_request() :: %{}

  @typedoc """

  ## Example:

      get_agent_knowledge_base_response() :: %{
        "agentKnowledgeBase" => agent_knowledge_base()
      }

  """
  @type get_agent_knowledge_base_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_request() :: %{}

  """
  @type get_agent_request() :: %{}

  @typedoc """

  ## Example:

      get_agent_response() :: %{
        "agent" => agent()
      }

  """
  @type get_agent_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_agent_version_request() :: %{}

  """
  @type get_agent_version_request() :: %{}

  @typedoc """

  ## Example:

      get_agent_version_response() :: %{
        "agentVersion" => agent_version()
      }

  """
  @type get_agent_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_data_source_request() :: %{}

  """
  @type get_data_source_request() :: %{}

  @typedoc """

  ## Example:

      get_data_source_response() :: %{
        "dataSource" => data_source()
      }

  """
  @type get_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_flow_alias_request() :: %{}

  """
  @type get_flow_alias_request() :: %{}

  @typedoc """

  ## Example:

      get_flow_alias_response() :: %{
        "arn" => String.t() | atom(),
        "concurrencyConfiguration" => flow_alias_concurrency_configuration(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "flowId" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "routingConfiguration" => list(flow_alias_routing_configuration_list_item()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type get_flow_alias_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_flow_request() :: %{
        optional("includedData") => list(any())
      }

  """
  @type get_flow_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_flow_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customerEncryptionKeyArn" => String.t() | atom(),
        "definition" => flow_definition(),
        "description" => String.t() | atom(),
        "executionRoleArn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer(),
        "validations" => list(flow_validation()),
        "version" => String.t() | atom()
      }

  """
  @type get_flow_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_flow_version_request() :: %{
        optional("includedData") => list(any())
      }

  """
  @type get_flow_version_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_flow_version_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customerEncryptionKeyArn" => String.t() | atom(),
        "definition" => flow_definition(),
        "description" => String.t() | atom(),
        "executionRoleArn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "version" => String.t() | atom()
      }

  """
  @type get_flow_version_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_ingestion_job_request() :: %{}

  """
  @type get_ingestion_job_request() :: %{}

  @typedoc """

  ## Example:

      get_ingestion_job_response() :: %{
        "ingestionJob" => ingestion_job()
      }

  """
  @type get_ingestion_job_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_knowledge_base_documents_request() :: %{
        required("documentIdentifiers") => list(document_identifier())
      }

  """
  @type get_knowledge_base_documents_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_knowledge_base_documents_response() :: %{
        "documentDetails" => list(knowledge_base_document_detail())
      }

  """
  @type get_knowledge_base_documents_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_knowledge_base_request() :: %{}

  """
  @type get_knowledge_base_request() :: %{}

  @typedoc """

  ## Example:

      get_knowledge_base_response() :: %{
        "knowledgeBase" => knowledge_base()
      }

  """
  @type get_knowledge_base_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_prompt_request() :: %{
        optional("includedData") => list(any()),
        optional("promptVersion") => String.t() | atom()
      }

  """
  @type get_prompt_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_prompt_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customerEncryptionKeyArn" => String.t() | atom(),
        "defaultVariant" => String.t() | atom(),
        "description" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "variants" => list(prompt_variant()),
        "version" => String.t() | atom()
      }

  """
  @type get_prompt_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_resource_policy_request() :: %{}

  """
  @type get_resource_policy_request() :: %{}

  @typedoc """

  ## Example:

      get_resource_policy_response() :: %{
        "policy" => String.t() | atom(),
        "resourceArn" => String.t() | atom(),
        "revisionId" => String.t() | atom()
      }

  """
  @type get_resource_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_retrieval_instruction_request() :: %{
        optional("retrievalInstructionVersion") => String.t() | atom()
      }

  """
  @type get_retrieval_instruction_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_retrieval_instruction_response() :: %{
        "createdAt" => non_neg_integer(),
        "customerEncryptionKeyArn" => String.t() | atom(),
        "description" => String.t() | atom(),
        "instruction" => retrieval_instruction_content(),
        "lastTransitionStatus" => list(any()),
        "lastTransitionStatusReasons" => list(retrieval_instruction_failure_reason()),
        "latestVersion" => String.t() | atom(),
        "name" => String.t() | atom(),
        "retrievalInstructionArn" => String.t() | atom(),
        "retrievalInstructionId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer(),
        "version" => String.t() | atom()
      }

  """
  @type get_retrieval_instruction_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      get_vpc_configuration_request() :: %{}

  """
  @type get_vpc_configuration_request() :: %{}

  @typedoc """

  ## Example:

      get_vpc_configuration_response() :: %{
        "vpcConfiguration" => vpc_configuration()
      }

  """
  @type get_vpc_configuration_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      guardrail_configuration() :: %{
        "guardrailIdentifier" => String.t() | atom(),
        "guardrailVersion" => String.t() | atom()
      }

  """
  @type guardrail_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      hierarchical_chunking_configuration() :: %{
        "levelConfigurations" => list(hierarchical_chunking_level_configuration()),
        "overlapTokens" => [integer()]
      }

  """
  @type hierarchical_chunking_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      hierarchical_chunking_level_configuration() :: %{
        "maxTokens" => [integer()]
      }

  """
  @type hierarchical_chunking_level_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      image_extraction_configuration() :: %{
        "imageExtractionStatus" => list(any())
      }

  """
  @type image_extraction_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      incompatible_connection_data_type_flow_validation_details() :: %{
        "connection" => String.t() | atom()
      }

  """
  @type incompatible_connection_data_type_flow_validation_details() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      inference_configuration() :: %{
        "maximumLength" => integer(),
        "stopSequences" => list([String.t() | atom()]()),
        "temperature" => float(),
        "topK" => integer(),
        "topP" => float()
      }

  """
  @type inference_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingest_knowledge_base_documents_request() :: %{
        optional("clientToken") => String.t() | atom(),
        required("documents") => list(knowledge_base_document())
      }

  """
  @type ingest_knowledge_base_documents_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingest_knowledge_base_documents_response() :: %{
        "documentDetails" => list(knowledge_base_document_detail())
      }

  """
  @type ingest_knowledge_base_documents_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_job() :: %{
        "dataSourceId" => String.t() | atom(),
        "description" => String.t() | atom(),
        "failureReasons" => list(String.t() | atom()),
        "ingestionJobId" => String.t() | atom(),
        "knowledgeBaseId" => String.t() | atom(),
        "startedAt" => non_neg_integer(),
        "statistics" => ingestion_job_statistics(),
        "status" => list(any()),
        "textReadyAt" => non_neg_integer(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type ingestion_job() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_job_filter() :: %{
        "attribute" => list(any()),
        "operator" => list(any()),
        "values" => list(String.t() | atom())
      }

  """
  @type ingestion_job_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_job_sort_by() :: %{
        "attribute" => list(any()),
        "order" => list(any())
      }

  """
  @type ingestion_job_sort_by() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_job_statistics() :: %{
        "numberOfDocumentsDeleted" => [float()],
        "numberOfDocumentsFailed" => [float()],
        "numberOfDocumentsScanned" => [float()],
        "numberOfDocumentsSkipped" => [float()],
        "numberOfMetadataDocumentsModified" => [float()],
        "numberOfMetadataDocumentsScanned" => [float()],
        "numberOfModifiedDocumentsIndexed" => [float()],
        "numberOfNewDocumentsIndexed" => [float()]
      }

  """
  @type ingestion_job_statistics() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      ingestion_job_summary() :: %{
        "dataSourceId" => String.t() | atom(),
        "description" => String.t() | atom(),
        "ingestionJobId" => String.t() | atom(),
        "knowledgeBaseId" => String.t() | atom(),
        "startedAt" => non_neg_integer(),
        "statistics" => ingestion_job_statistics(),
        "status" => list(any()),
        "textReadyAt" => non_neg_integer(),
        "updatedAt" => non_neg_integer()
      }

  """
  @type ingestion_job_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      inline_code_flow_node_configuration() :: %{
        "code" => String.t() | atom(),
        "language" => list(any())
      }

  """
  @type inline_code_flow_node_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      inline_content() :: %{
        "byteContent" => byte_content_doc(),
        "textContent" => text_content_doc(),
        "type" => list(any())
      }

  """
  @type inline_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      input_flow_node_configuration() :: %{}

  """
  @type input_flow_node_configuration() :: %{}

  @typedoc """

  ## Example:

      intermediate_storage() :: %{
        "s3Location" => s3_location()
      }

  """
  @type intermediate_storage() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      internal_server_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type internal_server_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      invalid_loop_boundary_flow_validation_details() :: %{
        "connection" => String.t() | atom(),
        "source" => String.t() | atom(),
        "target" => String.t() | atom()
      }

  """
  @type invalid_loop_boundary_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      iterator_flow_node_configuration() :: %{}

  """
  @type iterator_flow_node_configuration() :: %{}

  @typedoc """

  ## Example:

      kendra_knowledge_base_configuration() :: %{
        "kendraIndexArn" => String.t() | atom()
      }

  """
  @type kendra_knowledge_base_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      knowledge_base() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "failureReasons" => list(String.t() | atom()),
        "knowledgeBaseArn" => String.t() | atom(),
        "knowledgeBaseConfiguration" => knowledge_base_configuration(),
        "knowledgeBaseId" => String.t() | atom(),
        "metadataConfigurations" => list(metadata_configuration()),
        "name" => String.t() | atom(),
        "roleArn" => String.t() | atom(),
        "status" => list(any()),
        "storageConfiguration" => storage_configuration(),
        "trustedIdentitySources" => list(list()),
        "updatedAt" => non_neg_integer(),
        "userContextModeForRetrieval" => list(any())
      }

  """
  @type knowledge_base() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      knowledge_base_configuration() :: %{
        "kendraKnowledgeBaseConfiguration" => kendra_knowledge_base_configuration(),
        "managedKnowledgeBaseConfiguration" => managed_knowledge_base_configuration(),
        "sqlKnowledgeBaseConfiguration" => sql_knowledge_base_configuration(),
        "type" => list(any()),
        "vectorKnowledgeBaseConfiguration" => vector_knowledge_base_configuration()
      }

  """
  @type knowledge_base_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      knowledge_base_document() :: %{
        "content" => document_content(),
        "metadata" => document_metadata()
      }

  """
  @type knowledge_base_document() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      knowledge_base_document_detail() :: %{
        "dataSourceId" => String.t() | atom(),
        "identifier" => document_identifier(),
        "knowledgeBaseId" => String.t() | atom(),
        "status" => list(any()),
        "statusReason" => [String.t() | atom()],
        "updatedAt" => non_neg_integer()
      }

  """
  @type knowledge_base_document_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      knowledge_base_flow_node_configuration() :: %{
        "guardrailConfiguration" => guardrail_configuration(),
        "inferenceConfiguration" => list(),
        "knowledgeBaseId" => String.t() | atom(),
        "modelId" => String.t() | atom(),
        "numberOfResults" => [integer()],
        "orchestrationConfiguration" => knowledge_base_orchestration_configuration(),
        "promptTemplate" => knowledge_base_prompt_template(),
        "rerankingConfiguration" => vector_search_reranking_configuration()
      }

  """
  @type knowledge_base_flow_node_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      knowledge_base_orchestration_configuration() :: %{
        "additionalModelRequestFields" => map(),
        "inferenceConfig" => list(),
        "performanceConfig" => performance_configuration(),
        "promptTemplate" => knowledge_base_prompt_template()
      }

  """
  @type knowledge_base_orchestration_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      knowledge_base_prompt_template() :: %{
        "textPromptTemplate" => String.t() | atom()
      }

  """
  @type knowledge_base_prompt_template() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      knowledge_base_summary() :: %{
        "description" => String.t() | atom(),
        "knowledgeBaseId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type knowledge_base_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      lambda_function_flow_node_configuration() :: %{
        "lambdaArn" => String.t() | atom()
      }

  """
  @type lambda_function_flow_node_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      last_day_of_month() :: %{}

  """
  @type last_day_of_month() :: %{}

  @typedoc """

  ## Example:

      lex_flow_node_configuration() :: %{
        "botAliasArn" => String.t() | atom(),
        "localeId" => String.t() | atom()
      }

  """
  @type lex_flow_node_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_action_groups_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_agent_action_groups_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_action_groups_response() :: %{
        "actionGroupSummaries" => list(action_group_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_agent_action_groups_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_aliases_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_agent_aliases_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_aliases_response() :: %{
        "agentAliasSummaries" => list(agent_alias_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_agent_aliases_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_collaborators_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_agent_collaborators_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_collaborators_response() :: %{
        "agentCollaboratorSummaries" => list(agent_collaborator_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_agent_collaborators_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_knowledge_bases_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_agent_knowledge_bases_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_knowledge_bases_response() :: %{
        "agentKnowledgeBaseSummaries" => list(agent_knowledge_base_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_agent_knowledge_bases_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_versions_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_agent_versions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agent_versions_response() :: %{
        "agentVersionSummaries" => list(agent_version_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_agent_versions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agents_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_agents_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_agents_response() :: %{
        "agentSummaries" => list(agent_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_agents_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_data_sources_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_data_sources_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_data_sources_response() :: %{
        "dataSourceSummaries" => list(data_source_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_data_sources_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_flow_aliases_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_flow_aliases_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_flow_aliases_response() :: %{
        "flowAliasSummaries" => list(flow_alias_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_flow_aliases_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_flow_versions_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_flow_versions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_flow_versions_response() :: %{
        "flowVersionSummaries" => list(flow_version_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_flow_versions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_flows_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_flows_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_flows_response() :: %{
        "flowSummaries" => list(flow_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_flows_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_ingestion_jobs_request() :: %{
        optional("filters") => list(ingestion_job_filter()),
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("sortBy") => ingestion_job_sort_by()
      }

  """
  @type list_ingestion_jobs_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_ingestion_jobs_response() :: %{
        "ingestionJobSummaries" => list(ingestion_job_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_ingestion_jobs_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_knowledge_base_documents_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_knowledge_base_documents_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_knowledge_base_documents_response() :: %{
        "documentDetails" => list(knowledge_base_document_detail()),
        "nextToken" => [String.t() | atom()]
      }

  """
  @type list_knowledge_base_documents_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_knowledge_bases_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_knowledge_bases_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_knowledge_bases_response() :: %{
        "knowledgeBaseSummaries" => list(knowledge_base_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_knowledge_bases_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_prompts_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("promptIdentifier") => String.t() | atom()
      }

  """
  @type list_prompts_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_prompts_response() :: %{
        "nextToken" => String.t() | atom(),
        "promptSummaries" => list(prompt_summary())
      }

  """
  @type list_prompts_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_retrieval_instruction_versions_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom()
      }

  """
  @type list_retrieval_instruction_versions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_retrieval_instruction_versions_response() :: %{
        "nextToken" => String.t() | atom(),
        "retrievalInstructionVersionSummaries" => list(retrieval_instruction_version_summary())
      }

  """
  @type list_retrieval_instruction_versions_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_retrieval_instructions_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("status") => list(any())
      }

  """
  @type list_retrieval_instructions_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_retrieval_instructions_response() :: %{
        "nextToken" => String.t() | atom(),
        "retrievalInstructionSummaries" => list(retrieval_instruction_summary())
      }

  """
  @type list_retrieval_instructions_response() :: %{(String.t() | atom()) => any()}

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

      list_vpc_configurations_request() :: %{
        optional("maxResults") => integer(),
        optional("nextToken") => String.t() | atom(),
        optional("statusFilter") => list(any())
      }

  """
  @type list_vpc_configurations_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      list_vpc_configurations_response() :: %{
        "items" => list(vpc_configuration_summary()),
        "nextToken" => String.t() | atom()
      }

  """
  @type list_vpc_configurations_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      loop_controller_flow_node_configuration() :: %{
        "continueCondition" => flow_condition(),
        "maxIterations" => [integer()]
      }

  """
  @type loop_controller_flow_node_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      loop_flow_node_configuration() :: %{
        "definition" => flow_definition()
      }

  """
  @type loop_flow_node_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      loop_incompatible_node_type_flow_validation_details() :: %{
        "incompatibleNodeName" => String.t() | atom(),
        "incompatibleNodeType" => list(any()),
        "node" => String.t() | atom()
      }

  """
  @type loop_incompatible_node_type_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      loop_input_flow_node_configuration() :: %{}

  """
  @type loop_input_flow_node_configuration() :: %{}

  @typedoc """

  ## Example:

      malformed_condition_expression_flow_validation_details() :: %{
        "cause" => String.t() | atom(),
        "condition" => String.t() | atom(),
        "node" => String.t() | atom()
      }

  """
  @type malformed_condition_expression_flow_validation_details() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      malformed_node_input_expression_flow_validation_details() :: %{
        "cause" => String.t() | atom(),
        "input" => String.t() | atom(),
        "node" => String.t() | atom()
      }

  """
  @type malformed_node_input_expression_flow_validation_details() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      managed_knowledge_base_configuration() :: %{
        "embeddingModelArn" => String.t() | atom(),
        "embeddingModelConfiguration" => embedding_model_configuration(),
        "embeddingModelType" => list(any()),
        "serverSideEncryptionConfiguration" => server_side_encryption_configuration(),
        "supplementalDataStorageConfiguration" => supplemental_data_storage_configuration()
      }

  """
  @type managed_knowledge_base_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      managed_knowledge_base_connector_configuration() :: %{
        "connectorParameters" => [any()],
        "deletionProtectionConfiguration" => deletion_protection_configuration(),
        "mediaExtractionConfiguration" => media_extraction_configuration(),
        "syncSchedule" => list()
      }

  """
  @type managed_knowledge_base_connector_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      media_extraction_configuration() :: %{
        "audioExtractionConfiguration" => audio_extraction_configuration(),
        "imageExtractionConfiguration" => image_extraction_configuration(),
        "videoExtractionConfiguration" => video_extraction_configuration()
      }

  """
  @type media_extraction_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      memory_configuration() :: %{
        "enabledMemoryTypes" => list(list(any())()),
        "sessionSummaryConfiguration" => session_summary_configuration(),
        "storageDays" => integer()
      }

  """
  @type memory_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      message() :: %{
        "content" => list(list()),
        "role" => list(any())
      }

  """
  @type message() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metadata_attribute() :: %{
        "key" => String.t() | atom(),
        "value" => metadata_attribute_value()
      }

  """
  @type metadata_attribute() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metadata_attribute_value() :: %{
        "booleanValue" => [boolean()],
        "numberValue" => float(),
        "stringListValue" => list(String.t() | atom()),
        "stringValue" => String.t() | atom(),
        "type" => list(any())
      }

  """
  @type metadata_attribute_value() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metadata_configuration() :: %{
        "name" => String.t() | atom(),
        "searchability" => list(any()),
        "type" => list(any())
      }

  """
  @type metadata_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      metadata_configuration_for_reranking() :: %{
        "selectionMode" => list(any()),
        "selectiveModeConfiguration" => list()
      }

  """
  @type metadata_configuration_for_reranking() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      mismatched_node_input_type_flow_validation_details() :: %{
        "expectedType" => list(any()),
        "input" => String.t() | atom(),
        "node" => String.t() | atom()
      }

  """
  @type mismatched_node_input_type_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      mismatched_node_output_type_flow_validation_details() :: %{
        "expectedType" => list(any()),
        "node" => String.t() | atom(),
        "output" => String.t() | atom()
      }

  """
  @type mismatched_node_output_type_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      missing_connection_configuration_flow_validation_details() :: %{
        "connection" => String.t() | atom()
      }

  """
  @type missing_connection_configuration_flow_validation_details() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      missing_default_condition_flow_validation_details() :: %{
        "node" => String.t() | atom()
      }

  """
  @type missing_default_condition_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      missing_ending_nodes_flow_validation_details() :: %{}

  """
  @type missing_ending_nodes_flow_validation_details() :: %{}

  @typedoc """

  ## Example:

      missing_loop_controller_node_flow_validation_details() :: %{
        "loopNode" => String.t() | atom()
      }

  """
  @type missing_loop_controller_node_flow_validation_details() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      missing_loop_input_node_flow_validation_details() :: %{
        "loopNode" => String.t() | atom()
      }

  """
  @type missing_loop_input_node_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      missing_node_configuration_flow_validation_details() :: %{
        "node" => String.t() | atom()
      }

  """
  @type missing_node_configuration_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      missing_node_input_flow_validation_details() :: %{
        "input" => String.t() | atom(),
        "node" => String.t() | atom()
      }

  """
  @type missing_node_input_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      missing_node_output_flow_validation_details() :: %{
        "node" => String.t() | atom(),
        "output" => String.t() | atom()
      }

  """
  @type missing_node_output_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      missing_starting_nodes_flow_validation_details() :: %{}

  """
  @type missing_starting_nodes_flow_validation_details() :: %{}

  @typedoc """

  ## Example:

      mongo_db_atlas_configuration() :: %{
        "collectionName" => String.t() | atom(),
        "credentialsSecretArn" => String.t() | atom(),
        "databaseName" => String.t() | atom(),
        "endpoint" => String.t() | atom(),
        "endpointServiceName" => String.t() | atom(),
        "fieldMapping" => mongo_db_atlas_field_mapping(),
        "textIndexName" => String.t() | atom(),
        "vectorIndexName" => String.t() | atom()
      }

  """
  @type mongo_db_atlas_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      mongo_db_atlas_field_mapping() :: %{
        "metadataField" => String.t() | atom(),
        "textField" => String.t() | atom(),
        "vectorField" => String.t() | atom()
      }

  """
  @type mongo_db_atlas_field_mapping() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      monthly_schedule() :: %{
        "dayOfMonth" => list()
      }

  """
  @type monthly_schedule() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      multiple_loop_controller_nodes_flow_validation_details() :: %{
        "loopNode" => String.t() | atom()
      }

  """
  @type multiple_loop_controller_nodes_flow_validation_details() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      multiple_loop_input_nodes_flow_validation_details() :: %{
        "loopNode" => String.t() | atom()
      }

  """
  @type multiple_loop_input_nodes_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      multiple_node_input_connections_flow_validation_details() :: %{
        "input" => String.t() | atom(),
        "node" => String.t() | atom()
      }

  """
  @type multiple_node_input_connections_flow_validation_details() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      neptune_analytics_configuration() :: %{
        "fieldMapping" => neptune_analytics_field_mapping(),
        "graphArn" => String.t() | atom()
      }

  """
  @type neptune_analytics_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      neptune_analytics_field_mapping() :: %{
        "metadataField" => String.t() | atom(),
        "textField" => String.t() | atom()
      }

  """
  @type neptune_analytics_field_mapping() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      open_search_managed_cluster_configuration() :: %{
        "domainArn" => String.t() | atom(),
        "domainEndpoint" => String.t() | atom(),
        "fieldMapping" => open_search_managed_cluster_field_mapping(),
        "vectorIndexName" => String.t() | atom()
      }

  """
  @type open_search_managed_cluster_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      open_search_managed_cluster_field_mapping() :: %{
        "metadataField" => String.t() | atom(),
        "textField" => String.t() | atom(),
        "vectorField" => String.t() | atom()
      }

  """
  @type open_search_managed_cluster_field_mapping() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      open_search_serverless_configuration() :: %{
        "collectionArn" => String.t() | atom(),
        "fieldMapping" => open_search_serverless_field_mapping(),
        "vectorIndexName" => String.t() | atom()
      }

  """
  @type open_search_serverless_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      open_search_serverless_field_mapping() :: %{
        "metadataField" => String.t() | atom(),
        "textField" => String.t() | atom(),
        "vectorField" => String.t() | atom()
      }

  """
  @type open_search_serverless_field_mapping() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      output_flow_node_configuration() :: %{}

  """
  @type output_flow_node_configuration() :: %{}

  @typedoc """

  ## Example:

      parameter_detail() :: %{
        "description" => String.t() | atom(),
        "required" => [boolean()],
        "type" => list(any())
      }

  """
  @type parameter_detail() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      parsing_configuration() :: %{
        "bedrockDataAutomationConfiguration" => bedrock_data_automation_configuration(),
        "bedrockFoundationModelConfiguration" => bedrock_foundation_model_configuration(),
        "parsingStrategy" => list(any())
      }

  """
  @type parsing_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      parsing_prompt() :: %{
        "parsingPromptText" => String.t() | atom()
      }

  """
  @type parsing_prompt() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      pattern_object_filter() :: %{
        "exclusionFilters" => list(String.t() | atom()),
        "inclusionFilters" => list(String.t() | atom()),
        "objectType" => String.t() | atom()
      }

  """
  @type pattern_object_filter() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      pattern_object_filter_configuration() :: %{
        "filters" => list(pattern_object_filter())
      }

  """
  @type pattern_object_filter_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      performance_configuration() :: %{
        "latency" => list(any())
      }

  """
  @type performance_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      pinecone_configuration() :: %{
        "connectionString" => String.t() | atom(),
        "credentialsSecretArn" => String.t() | atom(),
        "fieldMapping" => pinecone_field_mapping(),
        "namespace" => String.t() | atom()
      }

  """
  @type pinecone_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      pinecone_field_mapping() :: %{
        "metadataField" => String.t() | atom(),
        "textField" => String.t() | atom()
      }

  """
  @type pinecone_field_mapping() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prepare_agent_request() :: %{}

  """
  @type prepare_agent_request() :: %{}

  @typedoc """

  ## Example:

      prepare_agent_response() :: %{
        "agentId" => String.t() | atom(),
        "agentStatus" => list(any()),
        "agentVersion" => String.t() | atom(),
        "preparedAt" => non_neg_integer()
      }

  """
  @type prepare_agent_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prepare_flow_request() :: %{}

  """
  @type prepare_flow_request() :: %{}

  @typedoc """

  ## Example:

      prepare_flow_response() :: %{
        "id" => String.t() | atom(),
        "status" => list(any())
      }

  """
  @type prepare_flow_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prompt_agent_resource() :: %{
        "agentIdentifier" => String.t() | atom()
      }

  """
  @type prompt_agent_resource() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prompt_configuration() :: %{
        "additionalModelRequestFields" => [any()],
        "basePromptTemplate" => String.t() | atom(),
        "foundationModel" => String.t() | atom(),
        "inferenceConfiguration" => inference_configuration(),
        "parserMode" => list(any()),
        "promptCreationMode" => list(any()),
        "promptState" => list(any()),
        "promptType" => list(any())
      }

  """
  @type prompt_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prompt_flow_node_configuration() :: %{
        "guardrailConfiguration" => guardrail_configuration(),
        "sourceConfiguration" => list()
      }

  """
  @type prompt_flow_node_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prompt_flow_node_inline_configuration() :: %{
        "additionalModelRequestFields" => [any()],
        "inferenceConfiguration" => list(),
        "modelId" => String.t() | atom(),
        "templateConfiguration" => list(),
        "templateType" => list(any())
      }

  """
  @type prompt_flow_node_inline_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prompt_flow_node_resource_configuration() :: %{
        "promptArn" => String.t() | atom()
      }

  """
  @type prompt_flow_node_resource_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prompt_input_variable() :: %{
        "name" => String.t() | atom()
      }

  """
  @type prompt_input_variable() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prompt_metadata_entry() :: %{
        "key" => String.t() | atom(),
        "value" => String.t() | atom()
      }

  """
  @type prompt_metadata_entry() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prompt_model_inference_configuration() :: %{
        "maxTokens" => integer(),
        "stopSequences" => list([String.t() | atom()]()),
        "temperature" => float(),
        "topP" => float()
      }

  """
  @type prompt_model_inference_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prompt_override_configuration() :: %{
        "overrideLambda" => String.t() | atom(),
        "promptConfigurations" => list(prompt_configuration())
      }

  """
  @type prompt_override_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prompt_summary() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "version" => String.t() | atom()
      }

  """
  @type prompt_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      prompt_variant() :: %{
        "additionalModelRequestFields" => [any()],
        "genAiResource" => list(),
        "inferenceConfiguration" => list(),
        "metadata" => list(prompt_metadata_entry()),
        "modelId" => String.t() | atom(),
        "name" => String.t() | atom(),
        "templateConfiguration" => list(),
        "templateType" => list(any())
      }

  """
  @type prompt_variant() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_resource_policy_request() :: %{
        optional("expectedRevisionId") => String.t() | atom(),
        required("policy") => String.t() | atom()
      }

  """
  @type put_resource_policy_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      put_resource_policy_response() :: %{
        "resourceArn" => String.t() | atom(),
        "revisionId" => String.t() | atom()
      }

  """
  @type put_resource_policy_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_generation_column() :: %{
        "description" => String.t() | atom(),
        "inclusion" => list(any()),
        "name" => String.t() | atom()
      }

  """
  @type query_generation_column() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_generation_configuration() :: %{
        "executionTimeoutSeconds" => integer(),
        "generationContext" => query_generation_context()
      }

  """
  @type query_generation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_generation_context() :: %{
        "curatedQueries" => list(curated_query()),
        "tables" => list(query_generation_table())
      }

  """
  @type query_generation_context() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      query_generation_table() :: %{
        "columns" => list(query_generation_column()),
        "description" => String.t() | atom(),
        "inclusion" => list(any()),
        "name" => String.t() | atom()
      }

  """
  @type query_generation_table() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rds_configuration() :: %{
        "credentialsSecretArn" => String.t() | atom(),
        "databaseName" => String.t() | atom(),
        "fieldMapping" => rds_field_mapping(),
        "resourceArn" => String.t() | atom(),
        "tableName" => String.t() | atom()
      }

  """
  @type rds_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      rds_field_mapping() :: %{
        "customMetadataField" => String.t() | atom(),
        "metadataField" => String.t() | atom(),
        "primaryKeyField" => String.t() | atom(),
        "textField" => String.t() | atom(),
        "vectorField" => String.t() | atom()
      }

  """
  @type rds_field_mapping() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      redis_enterprise_cloud_configuration() :: %{
        "credentialsSecretArn" => String.t() | atom(),
        "endpoint" => String.t() | atom(),
        "fieldMapping" => redis_enterprise_cloud_field_mapping(),
        "vectorIndexName" => String.t() | atom()
      }

  """
  @type redis_enterprise_cloud_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      redis_enterprise_cloud_field_mapping() :: %{
        "metadataField" => String.t() | atom(),
        "textField" => String.t() | atom(),
        "vectorField" => String.t() | atom()
      }

  """
  @type redis_enterprise_cloud_field_mapping() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      redshift_configuration() :: %{
        "queryEngineConfiguration" => redshift_query_engine_configuration(),
        "queryGenerationConfiguration" => query_generation_configuration(),
        "storageConfigurations" => list(redshift_query_engine_storage_configuration())
      }

  """
  @type redshift_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      redshift_provisioned_auth_configuration() :: %{
        "databaseUser" => [String.t() | atom()],
        "type" => list(any()),
        "usernamePasswordSecretArn" => String.t() | atom()
      }

  """
  @type redshift_provisioned_auth_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      redshift_provisioned_configuration() :: %{
        "authConfiguration" => redshift_provisioned_auth_configuration(),
        "clusterIdentifier" => String.t() | atom()
      }

  """
  @type redshift_provisioned_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      redshift_query_engine_aws_data_catalog_storage_configuration() :: %{
        "tableNames" => list(String.t() | atom())
      }

  """
  @type redshift_query_engine_aws_data_catalog_storage_configuration() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      redshift_query_engine_configuration() :: %{
        "provisionedConfiguration" => redshift_provisioned_configuration(),
        "serverlessConfiguration" => redshift_serverless_configuration(),
        "type" => list(any())
      }

  """
  @type redshift_query_engine_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      redshift_query_engine_redshift_storage_configuration() :: %{
        "databaseName" => String.t() | atom()
      }

  """
  @type redshift_query_engine_redshift_storage_configuration() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      redshift_query_engine_storage_configuration() :: %{
        "awsDataCatalogConfiguration" => redshift_query_engine_aws_data_catalog_storage_configuration(),
        "redshiftConfiguration" => redshift_query_engine_redshift_storage_configuration(),
        "type" => list(any())
      }

  """
  @type redshift_query_engine_storage_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      redshift_serverless_auth_configuration() :: %{
        "type" => list(any()),
        "usernamePasswordSecretArn" => String.t() | atom()
      }

  """
  @type redshift_serverless_auth_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      redshift_serverless_configuration() :: %{
        "authConfiguration" => redshift_serverless_auth_configuration(),
        "workgroupArn" => String.t() | atom()
      }

  """
  @type redshift_serverless_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      resource_not_found_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type resource_not_found_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      retrieval_flow_node_configuration() :: %{
        "serviceConfiguration" => list()
      }

  """
  @type retrieval_flow_node_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      retrieval_flow_node_s3_configuration() :: %{
        "bucketName" => String.t() | atom()
      }

  """
  @type retrieval_flow_node_s3_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      retrieval_instruction_content() :: %{
        "answerFormat" => String.t() | atom(),
        "answerPolicy" => String.t() | atom(),
        "persona" => String.t() | atom(),
        "retrievalGuidance" => String.t() | atom()
      }

  """
  @type retrieval_instruction_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      retrieval_instruction_failure_reason() :: %{
        "code" => list(any()),
        "fieldName" => list(any()),
        "message" => [String.t() | atom()]
      }

  """
  @type retrieval_instruction_failure_reason() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      retrieval_instruction_summary() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "lastTransitionStatus" => list(any()),
        "name" => String.t() | atom(),
        "retrievalInstructionArn" => String.t() | atom(),
        "retrievalInstructionId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type retrieval_instruction_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      retrieval_instruction_version_summary() :: %{
        "createdAt" => non_neg_integer(),
        "version" => String.t() | atom()
      }

  """
  @type retrieval_instruction_version_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_content() :: %{
        "s3Location" => s3_location()
      }

  """
  @type s3_content() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_data_source_configuration() :: %{
        "bucketArn" => String.t() | atom(),
        "bucketOwnerAccountId" => String.t() | atom(),
        "inclusionPrefixes" => list(String.t() | atom())
      }

  """
  @type s3_data_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_identifier() :: %{
        "s3BucketName" => String.t() | atom(),
        "s3ObjectKey" => String.t() | atom()
      }

  """
  @type s3_identifier() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_location() :: %{
        "uri" => String.t() | atom()
      }

  """
  @type s3_location() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      s3_vectors_configuration() :: %{
        "indexArn" => String.t() | atom(),
        "indexName" => String.t() | atom(),
        "vectorBucketArn" => String.t() | atom()
      }

  """
  @type s3_vectors_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      salesforce_crawler_configuration() :: %{
        "filterConfiguration" => crawl_filter_configuration()
      }

  """
  @type salesforce_crawler_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      salesforce_data_source_configuration() :: %{
        "crawlerConfiguration" => salesforce_crawler_configuration(),
        "sourceConfiguration" => salesforce_source_configuration()
      }

  """
  @type salesforce_data_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      salesforce_source_configuration() :: %{
        "authType" => list(any()),
        "credentialsSecretArn" => String.t() | atom(),
        "hostUrl" => String.t() | atom()
      }

  """
  @type salesforce_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      seed_url() :: %{
        "url" => String.t() | atom()
      }

  """
  @type seed_url() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      semantic_chunking_configuration() :: %{
        "breakpointPercentileThreshold" => [integer()],
        "bufferSize" => [integer()],
        "maxTokens" => [integer()]
      }

  """
  @type semantic_chunking_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      server_side_encryption_configuration() :: %{
        "kmsKeyArn" => String.t() | atom()
      }

  """
  @type server_side_encryption_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      service_quota_exceeded_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type service_quota_exceeded_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      session_summary_configuration() :: %{
        "maxRecentSessions" => integer()
      }

  """
  @type session_summary_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      share_point_crawler_configuration() :: %{
        "filterConfiguration" => crawl_filter_configuration()
      }

  """
  @type share_point_crawler_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      share_point_data_source_configuration() :: %{
        "crawlerConfiguration" => share_point_crawler_configuration(),
        "sourceConfiguration" => share_point_source_configuration()
      }

  """
  @type share_point_data_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      share_point_source_configuration() :: %{
        "authType" => list(any()),
        "credentialsSecretArn" => String.t() | atom(),
        "domain" => String.t() | atom(),
        "hostType" => list(any()),
        "siteUrls" => list(String.t() | atom()),
        "tenantId" => String.t() | atom()
      }

  """
  @type share_point_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      specific_tool_choice() :: %{
        "name" => String.t() | atom()
      }

  """
  @type specific_tool_choice() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      sql_knowledge_base_configuration() :: %{
        "redshiftConfiguration" => redshift_configuration(),
        "type" => list(any())
      }

  """
  @type sql_knowledge_base_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_ingestion_job_request() :: %{
        optional("clientToken") => String.t() | atom(),
        optional("description") => String.t() | atom()
      }

  """
  @type start_ingestion_job_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      start_ingestion_job_response() :: %{
        "ingestionJob" => ingestion_job()
      }

  """
  @type start_ingestion_job_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      stop_ingestion_job_request() :: %{}

  """
  @type stop_ingestion_job_request() :: %{}

  @typedoc """

  ## Example:

      stop_ingestion_job_response() :: %{
        "ingestionJob" => ingestion_job()
      }

  """
  @type stop_ingestion_job_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_configuration() :: %{
        "mongoDbAtlasConfiguration" => mongo_db_atlas_configuration(),
        "neptuneAnalyticsConfiguration" => neptune_analytics_configuration(),
        "opensearchManagedClusterConfiguration" => open_search_managed_cluster_configuration(),
        "opensearchServerlessConfiguration" => open_search_serverless_configuration(),
        "pineconeConfiguration" => pinecone_configuration(),
        "rdsConfiguration" => rds_configuration(),
        "redisEnterpriseCloudConfiguration" => redis_enterprise_cloud_configuration(),
        "s3VectorsConfiguration" => s3_vectors_configuration(),
        "type" => list(any())
      }

  """
  @type storage_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_flow_node_configuration() :: %{
        "serviceConfiguration" => list()
      }

  """
  @type storage_flow_node_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      storage_flow_node_s3_configuration() :: %{
        "bucketName" => String.t() | atom()
      }

  """
  @type storage_flow_node_s3_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      supplemental_data_storage_configuration() :: %{
        "storageLocations" => list(supplemental_data_storage_location())
      }

  """
  @type supplemental_data_storage_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      supplemental_data_storage_location() :: %{
        "s3Location" => s3_location(),
        "type" => list(any())
      }

  """
  @type supplemental_data_storage_location() :: %{(String.t() | atom()) => any()}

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

      text_content_doc() :: %{
        "data" => String.t() | atom()
      }

  """
  @type text_content_doc() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      text_prompt_template_configuration() :: %{
        "cachePoint" => cache_point_block(),
        "inputVariables" => list(prompt_input_variable()),
        "text" => String.t() | atom()
      }

  """
  @type text_prompt_template_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      throttling_exception() :: %{
        "message" => String.t() | atom()
      }

  """
  @type throttling_exception() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tool_configuration() :: %{
        "toolChoice" => list(),
        "tools" => list(list())
      }

  """
  @type tool_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      tool_specification() :: %{
        "description" => String.t() | atom(),
        "inputSchema" => list(),
        "name" => String.t() | atom(),
        "strict" => [boolean()]
      }

  """
  @type tool_specification() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      transformation() :: %{
        "stepToApply" => list(any()),
        "transformationFunction" => transformation_function()
      }

  """
  @type transformation() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      transformation_function() :: %{
        "transformationLambdaConfiguration" => transformation_lambda_configuration()
      }

  """
  @type transformation_function() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      transformation_lambda_configuration() :: %{
        "lambdaArn" => String.t() | atom()
      }

  """
  @type transformation_lambda_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unfulfilled_node_input_flow_validation_details() :: %{
        "input" => String.t() | atom(),
        "node" => String.t() | atom()
      }

  """
  @type unfulfilled_node_input_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unknown_connection_condition_flow_validation_details() :: %{
        "connection" => String.t() | atom()
      }

  """
  @type unknown_connection_condition_flow_validation_details() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      unknown_connection_source_flow_validation_details() :: %{
        "connection" => String.t() | atom()
      }

  """
  @type unknown_connection_source_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unknown_connection_source_output_flow_validation_details() :: %{
        "connection" => String.t() | atom()
      }

  """
  @type unknown_connection_source_output_flow_validation_details() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      unknown_connection_target_flow_validation_details() :: %{
        "connection" => String.t() | atom()
      }

  """
  @type unknown_connection_target_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unknown_connection_target_input_flow_validation_details() :: %{
        "connection" => String.t() | atom()
      }

  """
  @type unknown_connection_target_input_flow_validation_details() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      unknown_node_input_flow_validation_details() :: %{
        "input" => String.t() | atom(),
        "node" => String.t() | atom()
      }

  """
  @type unknown_node_input_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unknown_node_output_flow_validation_details() :: %{
        "node" => String.t() | atom(),
        "output" => String.t() | atom()
      }

  """
  @type unknown_node_output_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unreachable_node_flow_validation_details() :: %{
        "node" => String.t() | atom()
      }

  """
  @type unreachable_node_flow_validation_details() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      unsatisfied_connection_conditions_flow_validation_details() :: %{
        "connection" => String.t() | atom()
      }

  """
  @type unsatisfied_connection_conditions_flow_validation_details() :: %{
          (String.t() | atom()) => any()
        }

  @typedoc """

  ## Example:

      unspecified_flow_validation_details() :: %{}

  """
  @type unspecified_flow_validation_details() :: %{}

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

      update_agent_action_group_request() :: %{
        optional("actionGroupExecutor") => list(),
        optional("actionGroupState") => list(any()),
        optional("apiSchema") => list(),
        optional("description") => String.t() | atom(),
        optional("functionSchema") => list(),
        optional("parentActionGroupSignature") => list(any()),
        optional("parentActionGroupSignatureParams") => map(),
        required("actionGroupName") => String.t() | atom()
      }

  """
  @type update_agent_action_group_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_action_group_response() :: %{
        "agentActionGroup" => agent_action_group()
      }

  """
  @type update_agent_action_group_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_alias_request() :: %{
        optional("aliasInvocationState") => list(any()),
        optional("description") => String.t() | atom(),
        optional("routingConfiguration") => list(agent_alias_routing_configuration_list_item()),
        required("agentAliasName") => String.t() | atom()
      }

  """
  @type update_agent_alias_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_alias_response() :: %{
        "agentAlias" => agent_alias()
      }

  """
  @type update_agent_alias_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_collaborator_request() :: %{
        optional("relayConversationHistory") => list(any()),
        required("agentDescriptor") => agent_descriptor(),
        required("collaborationInstruction") => String.t() | atom(),
        required("collaboratorName") => String.t() | atom()
      }

  """
  @type update_agent_collaborator_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_collaborator_response() :: %{
        "agentCollaborator" => agent_collaborator()
      }

  """
  @type update_agent_collaborator_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_knowledge_base_request() :: %{
        optional("description") => String.t() | atom(),
        optional("knowledgeBaseState") => list(any())
      }

  """
  @type update_agent_knowledge_base_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_knowledge_base_response() :: %{
        "agentKnowledgeBase" => agent_knowledge_base()
      }

  """
  @type update_agent_knowledge_base_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_request() :: %{
        optional("agentCollaboration") => list(any()),
        optional("customOrchestration") => custom_orchestration(),
        optional("customerEncryptionKeyArn") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("guardrailConfiguration") => guardrail_configuration(),
        optional("idleSessionTTLInSeconds") => integer(),
        optional("instruction") => String.t() | atom(),
        optional("memoryConfiguration") => memory_configuration(),
        optional("orchestrationType") => list(any()),
        optional("promptOverrideConfiguration") => prompt_override_configuration(),
        required("agentName") => String.t() | atom(),
        required("agentResourceRoleArn") => String.t() | atom(),
        required("foundationModel") => String.t() | atom()
      }

  """
  @type update_agent_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_agent_response() :: %{
        "agent" => agent()
      }

  """
  @type update_agent_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_data_source_request() :: %{
        optional("dataDeletionPolicy") => list(any()),
        optional("description") => String.t() | atom(),
        optional("serverSideEncryptionConfiguration") => server_side_encryption_configuration(),
        optional("vectorIngestionConfiguration") => vector_ingestion_configuration(),
        required("dataSourceConfiguration") => data_source_configuration(),
        required("name") => String.t() | atom()
      }

  """
  @type update_data_source_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_data_source_response() :: %{
        "dataSource" => data_source()
      }

  """
  @type update_data_source_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_flow_alias_request() :: %{
        optional("concurrencyConfiguration") => flow_alias_concurrency_configuration(),
        optional("description") => String.t() | atom(),
        required("name") => String.t() | atom(),
        required("routingConfiguration") => list(flow_alias_routing_configuration_list_item())
      }

  """
  @type update_flow_alias_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_flow_alias_response() :: %{
        "arn" => String.t() | atom(),
        "concurrencyConfiguration" => flow_alias_concurrency_configuration(),
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "flowId" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "routingConfiguration" => list(flow_alias_routing_configuration_list_item()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type update_flow_alias_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_flow_request() :: %{
        optional("customerEncryptionKeyArn") => String.t() | atom(),
        optional("definition") => flow_definition(),
        optional("description") => String.t() | atom(),
        required("executionRoleArn") => String.t() | atom(),
        required("name") => String.t() | atom()
      }

  """
  @type update_flow_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_flow_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customerEncryptionKeyArn" => String.t() | atom(),
        "definition" => flow_definition(),
        "description" => String.t() | atom(),
        "executionRoleArn" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer(),
        "version" => String.t() | atom()
      }

  """
  @type update_flow_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_knowledge_base_request() :: %{
        optional("description") => String.t() | atom(),
        optional("metadataConfigurations") => list(metadata_configuration()),
        optional("storageConfiguration") => storage_configuration(),
        optional("trustedIdentitySources") => list(list()),
        optional("userContextModeForRetrieval") => list(any()),
        required("knowledgeBaseConfiguration") => knowledge_base_configuration(),
        required("name") => String.t() | atom(),
        required("roleArn") => String.t() | atom()
      }

  """
  @type update_knowledge_base_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_knowledge_base_response() :: %{
        "knowledgeBase" => knowledge_base()
      }

  """
  @type update_knowledge_base_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_prompt_request() :: %{
        optional("customerEncryptionKeyArn") => String.t() | atom(),
        optional("defaultVariant") => String.t() | atom(),
        optional("description") => String.t() | atom(),
        optional("variants") => list(prompt_variant()),
        required("name") => String.t() | atom()
      }

  """
  @type update_prompt_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_prompt_response() :: %{
        "arn" => String.t() | atom(),
        "createdAt" => non_neg_integer(),
        "customerEncryptionKeyArn" => String.t() | atom(),
        "defaultVariant" => String.t() | atom(),
        "description" => String.t() | atom(),
        "id" => String.t() | atom(),
        "name" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "variants" => list(prompt_variant()),
        "version" => String.t() | atom()
      }

  """
  @type update_prompt_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_retrieval_instruction_request() :: %{
        optional("description") => String.t() | atom(),
        required("instruction") => retrieval_instruction_content()
      }

  """
  @type update_retrieval_instruction_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      update_retrieval_instruction_response() :: %{
        "createdAt" => non_neg_integer(),
        "lastTransitionStatus" => list(any()),
        "name" => String.t() | atom(),
        "retrievalInstructionArn" => String.t() | atom(),
        "retrievalInstructionId" => String.t() | atom(),
        "status" => list(any()),
        "updatedAt" => non_neg_integer()
      }

  """
  @type update_retrieval_instruction_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      url_configuration() :: %{
        "seedUrls" => list(seed_url())
      }

  """
  @type url_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validate_flow_definition_request() :: %{
        required("definition") => flow_definition()
      }

  """
  @type validate_flow_definition_request() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validate_flow_definition_response() :: %{
        "validations" => list(flow_validation())
      }

  """
  @type validate_flow_definition_response() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      validation_exception() :: %{
        "fieldList" => list(validation_exception_field()),
        "message" => String.t() | atom()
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

  @typedoc """

  ## Example:

      vector_ingestion_configuration() :: %{
        "chunkingConfiguration" => chunking_configuration(),
        "contextEnrichmentConfiguration" => context_enrichment_configuration(),
        "customTransformationConfiguration" => custom_transformation_configuration(),
        "parsingConfiguration" => parsing_configuration()
      }

  """
  @type vector_ingestion_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vector_knowledge_base_configuration() :: %{
        "embeddingModelArn" => String.t() | atom(),
        "embeddingModelConfiguration" => embedding_model_configuration(),
        "supplementalDataStorageConfiguration" => supplemental_data_storage_configuration()
      }

  """
  @type vector_knowledge_base_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vector_search_bedrock_reranking_configuration() :: %{
        "metadataConfiguration" => metadata_configuration_for_reranking(),
        "modelConfiguration" => vector_search_bedrock_reranking_model_configuration(),
        "numberOfRerankedResults" => [integer()]
      }

  """
  @type vector_search_bedrock_reranking_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vector_search_bedrock_reranking_model_configuration() :: %{
        "additionalModelRequestFields" => map(),
        "modelArn" => String.t() | atom()
      }

  """
  @type vector_search_bedrock_reranking_model_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vector_search_reranking_configuration() :: %{
        "bedrockRerankingConfiguration" => vector_search_bedrock_reranking_configuration(),
        "type" => list(any())
      }

  """
  @type vector_search_reranking_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      video_configuration() :: %{
        "segmentationConfiguration" => video_segmentation_configuration()
      }

  """
  @type video_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      video_extraction_configuration() :: %{
        "videoExtractionStatus" => list(any())
      }

  """
  @type video_extraction_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      video_segmentation_configuration() :: %{
        "fixedLengthDuration" => [integer()]
      }

  """
  @type video_segmentation_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vpc_configuration() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "hostHeader" => String.t() | atom(),
        "name" => String.t() | atom(),
        "port" => integer(),
        "protocol" => list(any()),
        "resolutionMode" => list(any()),
        "resourceTarget" => String.t() | atom(),
        "status" => list(any()),
        "statusMessage" => String.t() | atom(),
        "subnetIds" => list(String.t() | atom()),
        "tlsServerName" => String.t() | atom(),
        "updatedAt" => non_neg_integer(),
        "vpcConfigurationId" => String.t() | atom(),
        "vpcId" => String.t() | atom()
      }

  """
  @type vpc_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      vpc_configuration_summary() :: %{
        "createdAt" => non_neg_integer(),
        "description" => String.t() | atom(),
        "hostHeader" => String.t() | atom(),
        "name" => String.t() | atom(),
        "port" => integer(),
        "protocol" => list(any()),
        "resolutionMode" => list(any()),
        "resourceTarget" => String.t() | atom(),
        "status" => list(any()),
        "statusMessage" => String.t() | atom(),
        "tlsServerName" => String.t() | atom(),
        "vpcConfigurationId" => String.t() | atom(),
        "vpcId" => String.t() | atom()
      }

  """
  @type vpc_configuration_summary() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      web_crawler_configuration() :: %{
        "crawlerLimits" => web_crawler_limits(),
        "exclusionFilters" => list(String.t() | atom()),
        "inclusionFilters" => list(String.t() | atom()),
        "scope" => list(any()),
        "userAgent" => String.t() | atom(),
        "userAgentHeader" => String.t() | atom()
      }

  """
  @type web_crawler_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      web_crawler_limits() :: %{
        "maxPages" => [integer()],
        "rateLimit" => [integer()]
      }

  """
  @type web_crawler_limits() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      web_data_source_configuration() :: %{
        "crawlerConfiguration" => web_crawler_configuration(),
        "sourceConfiguration" => web_source_configuration()
      }

  """
  @type web_data_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      web_source_configuration() :: %{
        "urlConfiguration" => url_configuration()
      }

  """
  @type web_source_configuration() :: %{(String.t() | atom()) => any()}

  @typedoc """

  ## Example:

      weekly_schedule() :: %{
        "dayOfWeek" => list(any())
      }

  """
  @type weekly_schedule() :: %{(String.t() | atom()) => any()}

  @type associate_agent_collaborator_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type associate_agent_knowledge_base_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_agent_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_agent_action_group_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_agent_alias_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_data_source_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_flow_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_flow_alias_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_flow_version_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_knowledge_base_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_prompt_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_prompt_version_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_retrieval_instruction_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_retrieval_instruction_version_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type create_vpc_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_agent_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_agent_action_group_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_agent_alias_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_agent_version_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_data_source_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_flow_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_flow_alias_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_flow_version_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_knowledge_base_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_knowledge_base_documents_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type delete_prompt_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_retrieval_instruction_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type delete_vpc_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disassociate_agent_collaborator_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type disassociate_agent_knowledge_base_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type get_agent_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_agent_action_group_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_agent_alias_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_agent_collaborator_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_agent_knowledge_base_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_agent_version_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_data_source_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_flow_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_flow_alias_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_flow_version_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_ingestion_job_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_knowledge_base_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_knowledge_base_documents_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_prompt_errors() ::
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

  @type get_retrieval_instruction_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type get_vpc_configuration_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type ingest_knowledge_base_documents_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_agent_action_groups_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_agent_aliases_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_agent_collaborators_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_agent_knowledge_bases_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_agent_versions_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_agents_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_data_sources_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_flow_aliases_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_flow_versions_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_flows_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_ingestion_jobs_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_knowledge_base_documents_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_knowledge_bases_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_prompts_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_retrieval_instruction_versions_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type list_retrieval_instructions_errors() ::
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

  @type list_vpc_configurations_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type prepare_agent_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type prepare_flow_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type put_resource_policy_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type start_ingestion_job_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type stop_ingestion_job_errors() ::
          validation_exception()
          | throttling_exception()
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

  @type untag_resource_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | access_denied_exception()

  @type update_agent_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_agent_action_group_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_agent_alias_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_agent_collaborator_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_agent_knowledge_base_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_data_source_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_flow_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_flow_alias_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_knowledge_base_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_prompt_errors() ::
          validation_exception()
          | throttling_exception()
          | service_quota_exceeded_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type update_retrieval_instruction_errors() ::
          validation_exception()
          | throttling_exception()
          | resource_not_found_exception()
          | internal_server_exception()
          | conflict_exception()
          | access_denied_exception()

  @type validate_flow_definition_errors() ::
          validation_exception()
          | throttling_exception()
          | internal_server_exception()
          | access_denied_exception()

  def metadata do
    %{
      api_version: "2023-06-05",
      content_type: "application/x-amz-json-1.1",
      credential_scope: nil,
      endpoint_prefix: "bedrock-agent",
      global?: false,
      hostname: nil,
      protocol: "rest-json",
      service_id: "Bedrock Agent",
      signature_version: "v4",
      signing_name: "bedrock",
      target_prefix: nil
    }
  end

  @doc """
  Makes an agent a collaborator for another agent.
  """
  @spec associate_agent_collaborator(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          associate_agent_collaborator_request(),
          list()
        ) ::
          {:ok, associate_agent_collaborator_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_agent_collaborator_errors()}
  def associate_agent_collaborator(
        %Client{} = client,
        agent_id,
        agent_version,
        input,
        options \\ []
      ) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/agentcollaborators/"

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
  Associates a knowledge base with an agent.

  If a knowledge base is associated and its `indexState` is set to `Enabled`, the
  agent queries the knowledge base for information to augment its response to the
  user.
  """
  @spec associate_agent_knowledge_base(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          associate_agent_knowledge_base_request(),
          list()
        ) ::
          {:ok, associate_agent_knowledge_base_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, associate_agent_knowledge_base_errors()}
  def associate_agent_knowledge_base(
        %Client{} = client,
        agent_id,
        agent_version,
        input,
        options \\ []
      ) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/knowledgebases/"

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
  Amazon Bedrock Agents (now Amazon Bedrock Agents Classic) is no longer open to
  new customers.

  For capabilities similar to Bedrock Agents Classic, explore Amazon Bedrock
  AgentCore. Existing customers can continue to use the service as normal. For
  more information, see [Amazon Bedrock Agents Classic availability change](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-classic-maintenance-mode.html).

  Creates an agent that orchestrates interactions between foundation models, data
  sources, software applications, user conversations, and APIs to carry out tasks
  to help customers.

    * Specify the following fields for security purposes.

      * `agentResourceRoleArn` – The Amazon Resource Name
  (ARN) of the role with permissions to invoke API operations on an agent.

      * (Optional) `customerEncryptionKeyArn` – The Amazon
  Resource Name (ARN) of a KMS key to encrypt the creation of the agent.

      * (Optional) `idleSessionTTLinSeconds` – Specify the
  number of seconds for which the agent should maintain session information. After
  this time expires, the subsequent `InvokeAgent` request begins a new session.

    * To enable your agent to retain conversational context across
  multiple sessions, include a `memoryConfiguration` object. For more information,
  see [Configure memory](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-configure-memory.html).

    * To override the default prompt behavior for agent orchestration
  and to use advanced prompts, include a `promptOverrideConfiguration` object. For
  more information, see [Advanced prompts](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts.html).

    * If your agent fails to be created, the response returns a list of
  `failureReasons` alongside a list of `recommendedActions` for you to
  troubleshoot.

    * The agent instructions will not be honored if your agent has only
  one knowledge base, uses default prompts, has no action group, and user input is
  disabled.
  """
  @spec create_agent(map(), create_agent_request(), list()) ::
          {:ok, create_agent_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_agent_errors()}
  def create_agent(%Client{} = client, input, options \\ []) do
    url_path = "/agents/"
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
      202
    )
  end

  @doc """
  Creates an action group for an agent.

  An action group represents the actions that an agent can carry out for the
  customer by defining the APIs that an agent can call and the logic for calling
  them.

  To allow your agent to request the user for additional information when trying
  to complete a task, add an action group with the `parentActionGroupSignature`
  field set to `AMAZON.UserInput`.

  To allow your agent to generate, run, and troubleshoot code when trying to
  complete a task, add an action group with the `parentActionGroupSignature` field
  set to `AMAZON.CodeInterpreter`.

  You must leave the `description`, `apiSchema`, and `actionGroupExecutor` fields
  blank for this action group. During orchestration, if your agent determines that
  it needs to invoke an API in an action group, but doesn't have enough
  information to complete the API request, it will invoke this action group
  instead and return an
  [Observation](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Observation.html)
  reprompting the user for more information.
  """
  @spec create_agent_action_group(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          create_agent_action_group_request(),
          list()
        ) ::
          {:ok, create_agent_action_group_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_agent_action_group_errors()}
  def create_agent_action_group(%Client{} = client, agent_id, agent_version, input, options \\ []) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/actiongroups/"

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
  Creates an alias of an agent that can be used to deploy the agent.
  """
  @spec create_agent_alias(map(), String.t() | atom(), create_agent_alias_request(), list()) ::
          {:ok, create_agent_alias_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_agent_alias_errors()}
  def create_agent_alias(%Client{} = client, agent_id, input, options \\ []) do
    url_path = "/agents/#{AWS.Util.encode_uri(agent_id)}/agentaliases/"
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
      202
    )
  end

  @doc """
  Connects a knowledge base to a data source.

  You specify the configuration for the specific data source service in the
  `dataSourceConfiguration` field.

  You can't change the `chunkingConfiguration` after you create the data source
  connector.
  """
  @spec create_data_source(map(), String.t() | atom(), create_data_source_request(), list()) ::
          {:ok, create_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_data_source_errors()}
  def create_data_source(%Client{} = client, knowledge_base_id, input, options \\ []) do
    url_path = "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/"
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
  Creates a prompt flow that you can use to send an input through various steps to
  yield an output.

  Configure nodes, each of which corresponds to a step of the flow, and create
  connections between the nodes to create paths to different outputs. For more
  information, see [How it works](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-how-it-works.html)
  and [Create a flow in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-create.html)
  in the Amazon Bedrock User Guide.
  """
  @spec create_flow(map(), create_flow_request(), list()) ::
          {:ok, create_flow_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_flow_errors()}
  def create_flow(%Client{} = client, input, options \\ []) do
    url_path = "/flows/"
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
  Creates an alias of a flow for deployment.

  For more information, see [Deploy a flow in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-deploy.html)
  in the Amazon Bedrock User Guide.
  """
  @spec create_flow_alias(map(), String.t() | atom(), create_flow_alias_request(), list()) ::
          {:ok, create_flow_alias_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_flow_alias_errors()}
  def create_flow_alias(%Client{} = client, flow_identifier, input, options \\ []) do
    url_path = "/flows/#{AWS.Util.encode_uri(flow_identifier)}/aliases"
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
  Creates a version of the flow that you can deploy.

  For more information, see [Deploy a flow in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-deploy.html)
  in the Amazon Bedrock User Guide.
  """
  @spec create_flow_version(map(), String.t() | atom(), create_flow_version_request(), list()) ::
          {:ok, create_flow_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_flow_version_errors()}
  def create_flow_version(%Client{} = client, flow_identifier, input, options \\ []) do
    url_path = "/flows/#{AWS.Util.encode_uri(flow_identifier)}/versions"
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
  Creates a knowledge base.

  A knowledge base contains your data sources so that Large Language Models (LLMs)
  can use your data. To create a knowledge base, you must first set up your data
  sources and configure a supported vector store. For more information, see [Set up a knowledge
  base](https://docs.aws.amazon.com/bedrock/latest/userguide/knowlege-base-prereq.html).

  To create a managed knowledge base, provide a
  `managedKnowledgeBaseConfiguration` during creation. For more information, see
  [Build a managed knowledge base](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-build-managed.html).

    * Provide the `name` and an optional `description`.

    * Provide the Amazon Resource Name (ARN) with permissions to create
  a knowledge base in the `roleArn` field.

    * For managed knowledge bases, set `embeddingModelType` to `MANAGED`
  to use the service-managed embedding model, or `CUSTOM` with an
  `embeddingModelArn` to use your own. To use your own KMS key for encryption,
  provide the ARN in `serverSideEncryptionConfiguration`. No vector store
  configuration is required for managed knowledge bases.

    * For self-managed knowledge bases, provide the embedding model to
  use in the `embeddingModelArn` field in the `knowledgeBaseConfiguration` object.

    * For self-managed knowledge bases, provide the configuration for
  your vector store in the `storageConfiguration` object.

      * For an Amazon OpenSearch Service database, use the
  `opensearchServerlessConfiguration` object. For more information, see [Create a vector store in Amazon OpenSearch
  Service](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-oss.html).

      * For an Amazon Aurora database, use the
  `RdsConfiguration` object. For more information, see [Create a vector store in Amazon
  Aurora](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-rds.html).

      * For a Pinecone database, use the
  `pineconeConfiguration` object. For more information, see [Create a vector store in
  Pinecone](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-pinecone.html).

      * For a Redis Enterprise Cloud database, use the
  `redisEnterpriseCloudConfiguration` object. For more information, see [Create a vector store in Redis Enterprise
  Cloud](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-redis.html).
  """
  @spec create_knowledge_base(map(), create_knowledge_base_request(), list()) ::
          {:ok, create_knowledge_base_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_knowledge_base_errors()}
  def create_knowledge_base(%Client{} = client, input, options \\ []) do
    url_path = "/knowledgebases/"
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
      202
    )
  end

  @doc """
  Creates a prompt in your prompt library that you can add to a flow.

  For more information, see [Prompt management in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management.html),
  [Create a prompt using Prompt management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-create.html)
  and [Prompt flows in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows.html) in the
  Amazon Bedrock User Guide.
  """
  @spec create_prompt(map(), create_prompt_request(), list()) ::
          {:ok, create_prompt_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_prompt_errors()}
  def create_prompt(%Client{} = client, input, options \\ []) do
    url_path = "/prompts/"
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
  Creates a static snapshot of your prompt that can be deployed to production.

  For more information, see [Deploy prompts using Prompt management by creating versions](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-deploy.html)
  in the Amazon Bedrock User Guide.
  """
  @spec create_prompt_version(map(), String.t() | atom(), create_prompt_version_request(), list()) ::
          {:ok, create_prompt_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_prompt_version_errors()}
  def create_prompt_version(%Client{} = client, prompt_identifier, input, options \\ []) do
    url_path = "/prompts/#{AWS.Util.encode_uri(prompt_identifier)}/versions"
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
  Creates a new retrieval instruction.

  The retrieval instruction is usable once its status becomes ACTIVE. Use
  GetRetrievalInstruction to check whether it is ready.
  """
  @spec create_retrieval_instruction(map(), create_retrieval_instruction_request(), list()) ::
          {:ok, create_retrieval_instruction_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_retrieval_instruction_errors()}
  def create_retrieval_instruction(%Client{} = client, input, options \\ []) do
    url_path = "/retrievalinstructions/"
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
  Creates an immutable numbered version from the retrieval instruction's current
  reviewed content.

  The service creates the version synchronously.

  The service numbers versions from 1 and assigns them in order, never reusing a
  number.
  """
  @spec create_retrieval_instruction_version(
          map(),
          String.t() | atom(),
          create_retrieval_instruction_version_request(),
          list()
        ) ::
          {:ok, create_retrieval_instruction_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_retrieval_instruction_version_errors()}
  def create_retrieval_instruction_version(
        %Client{} = client,
        retrieval_instruction_id,
        input,
        options \\ []
      ) do
    url_path = "/retrievalinstructions/#{AWS.Util.encode_uri(retrieval_instruction_id)}/versions"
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
  Creates a VPC configuration that lets a knowledge base connect to a resource in
  your private VPC.

  This operation is asynchronous: it returns a `vpcConfigurationId` with status
  `CREATING`. Poll `GetVpcConfiguration` until the status becomes `CREATED` or
  `CREATE_FAILED`.
  """
  @spec create_vpc_configuration(
          map(),
          String.t() | atom(),
          create_vpc_configuration_request(),
          list()
        ) ::
          {:ok, create_vpc_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, create_vpc_configuration_errors()}
  def create_vpc_configuration(%Client{} = client, knowledge_base_id, input, options \\ []) do
    url_path = "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/vpcconfigurations/"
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
  Deletes an agent.
  """
  @spec delete_agent(map(), String.t() | atom(), delete_agent_request(), list()) ::
          {:ok, delete_agent_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_agent_errors()}
  def delete_agent(%Client{} = client, agent_id, input, options \\ []) do
    url_path = "/agents/#{AWS.Util.encode_uri(agent_id)}/"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"skipResourceInUseCheck", "skipResourceInUseCheck"}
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
      202
    )
  end

  @doc """
  Deletes an action group in an agent.
  """
  @spec delete_agent_action_group(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          delete_agent_action_group_request(),
          list()
        ) ::
          {:ok, delete_agent_action_group_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_agent_action_group_errors()}
  def delete_agent_action_group(
        %Client{} = client,
        action_group_id,
        agent_id,
        agent_version,
        input,
        options \\ []
      ) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/actiongroups/#{AWS.Util.encode_uri(action_group_id)}/"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"skipResourceInUseCheck", "skipResourceInUseCheck"}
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
  Deletes an alias of an agent.
  """
  @spec delete_agent_alias(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_agent_alias_request(),
          list()
        ) ::
          {:ok, delete_agent_alias_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_agent_alias_errors()}
  def delete_agent_alias(%Client{} = client, agent_alias_id, agent_id, input, options \\ []) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentaliases/#{AWS.Util.encode_uri(agent_alias_id)}/"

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
  Deletes a version of an agent.
  """
  @spec delete_agent_version(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_agent_version_request(),
          list()
        ) ::
          {:ok, delete_agent_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_agent_version_errors()}
  def delete_agent_version(%Client{} = client, agent_id, agent_version, input, options \\ []) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"skipResourceInUseCheck", "skipResourceInUseCheck"}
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
      202
    )
  end

  @doc """
  Deletes a data source from a knowledge base.
  """
  @spec delete_data_source(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_data_source_request(),
          list()
        ) ::
          {:ok, delete_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_data_source_errors()}
  def delete_data_source(
        %Client{} = client,
        data_source_id,
        knowledge_base_id,
        input,
        options \\ []
      ) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/#{AWS.Util.encode_uri(data_source_id)}"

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
  Deletes a flow.
  """
  @spec delete_flow(map(), String.t() | atom(), delete_flow_request(), list()) ::
          {:ok, delete_flow_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_flow_errors()}
  def delete_flow(%Client{} = client, flow_identifier, input, options \\ []) do
    url_path = "/flows/#{AWS.Util.encode_uri(flow_identifier)}/"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"skipResourceInUseCheck", "skipResourceInUseCheck"}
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
  Deletes an alias of a flow.
  """
  @spec delete_flow_alias(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_flow_alias_request(),
          list()
        ) ::
          {:ok, delete_flow_alias_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_flow_alias_errors()}
  def delete_flow_alias(
        %Client{} = client,
        alias_identifier,
        flow_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/flows/#{AWS.Util.encode_uri(flow_identifier)}/aliases/#{AWS.Util.encode_uri(alias_identifier)}"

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
  Deletes a version of a flow.
  """
  @spec delete_flow_version(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_flow_version_request(),
          list()
        ) ::
          {:ok, delete_flow_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_flow_version_errors()}
  def delete_flow_version(%Client{} = client, flow_identifier, flow_version, input, options \\ []) do
    url_path =
      "/flows/#{AWS.Util.encode_uri(flow_identifier)}/versions/#{AWS.Util.encode_uri(flow_version)}/"

    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"skipResourceInUseCheck", "skipResourceInUseCheck"}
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
  Deletes a knowledge base.

  Before deleting a knowledge base, you should disassociate the knowledge base
  from any agents that it is associated with by making a
  [DisassociateAgentKnowledgeBase](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_DisassociateAgentKnowledgeBase.html)
  request.
  """
  @spec delete_knowledge_base(map(), String.t() | atom(), delete_knowledge_base_request(), list()) ::
          {:ok, delete_knowledge_base_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_knowledge_base_errors()}
  def delete_knowledge_base(%Client{} = client, knowledge_base_id, input, options \\ []) do
    url_path = "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}"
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
  Deletes documents from a data source and syncs the changes to the knowledge base
  that is connected to it.

  For more information, see [Ingest changes directly into a knowledge base](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-direct-ingestion.html)
  in the Amazon Bedrock User Guide.
  """
  @spec delete_knowledge_base_documents(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_knowledge_base_documents_request(),
          list()
        ) ::
          {:ok, delete_knowledge_base_documents_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_knowledge_base_documents_errors()}
  def delete_knowledge_base_documents(
        %Client{} = client,
        data_source_id,
        knowledge_base_id,
        input,
        options \\ []
      ) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/#{AWS.Util.encode_uri(data_source_id)}/documents/deleteDocuments"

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
  Deletes a prompt or a version of it, depending on whether you include the
  `promptVersion` field or not.

  For more information, see [Delete prompts from the Prompt management tool](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-manage.html#prompt-management-delete.html)
  and [Delete a version of a prompt from the Prompt management tool](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-deploy.html#prompt-management-versions-delete.html)
  in the Amazon Bedrock User Guide.
  """
  @spec delete_prompt(map(), String.t() | atom(), delete_prompt_request(), list()) ::
          {:ok, delete_prompt_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_prompt_errors()}
  def delete_prompt(%Client{} = client, prompt_identifier, input, options \\ []) do
    url_path = "/prompts/#{AWS.Util.encode_uri(prompt_identifier)}/"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"promptVersion", "promptVersion"}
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
  Removes the resource policy associated with a knowledge base.

  After deletion, other AWS accounts can no longer access the knowledge base using
  cross-account permissions.
  """
  @spec delete_resource_policy(
          map(),
          String.t() | atom(),
          delete_resource_policy_request(),
          list()
        ) ::
          {:ok, delete_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_resource_policy_errors()}
  def delete_resource_policy(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/resourcepolicy/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"expectedRevisionId", "expectedRevisionId"}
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
  Deletes a retrieval instruction or a single version of it.

  Omit retrievalInstructionVersion to delete the retrieval instruction itself; the
  service rejects that request with ConflictException while the retrieval
  instruction has versions or while lastTransitionStatus is CREATING or UPDATING.
  Specify retrievalInstructionVersion to delete only that version; the retrieval
  instruction and its other versions are unaffected.
  """
  @spec delete_retrieval_instruction(
          map(),
          String.t() | atom(),
          delete_retrieval_instruction_request(),
          list()
        ) ::
          {:ok, delete_retrieval_instruction_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_retrieval_instruction_errors()}
  def delete_retrieval_instruction(
        %Client{} = client,
        retrieval_instruction_id,
        input,
        options \\ []
      ) do
    url_path = "/retrievalinstructions/#{AWS.Util.encode_uri(retrieval_instruction_id)}"
    headers = []
    custom_headers = []

    {query_params, input} =
      [
        {"retrievalInstructionVersion", "retrievalInstructionVersion"}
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
  Deletes a VPC configuration.

  This operation is asynchronous: it returns status `DELETING`. Poll
  `GetVpcConfiguration` until it returns a `ResourceNotFoundException`, indicating
  the configuration is deleted. Delete requests are idempotent and safe to retry.
  """
  @spec delete_vpc_configuration(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          delete_vpc_configuration_request(),
          list()
        ) ::
          {:ok, delete_vpc_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, delete_vpc_configuration_errors()}
  def delete_vpc_configuration(
        %Client{} = client,
        knowledge_base_id,
        vpc_configuration_id,
        input,
        options \\ []
      ) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/vpcconfigurations/#{AWS.Util.encode_uri(vpc_configuration_id)}"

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
  Disassociates an agent collaborator.
  """
  @spec disassociate_agent_collaborator(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          disassociate_agent_collaborator_request(),
          list()
        ) ::
          {:ok, disassociate_agent_collaborator_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_agent_collaborator_errors()}
  def disassociate_agent_collaborator(
        %Client{} = client,
        agent_id,
        agent_version,
        collaborator_id,
        input,
        options \\ []
      ) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/agentcollaborators/#{AWS.Util.encode_uri(collaborator_id)}/"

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
  Disassociates a knowledge base from an agent.
  """
  @spec disassociate_agent_knowledge_base(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          disassociate_agent_knowledge_base_request(),
          list()
        ) ::
          {:ok, disassociate_agent_knowledge_base_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, disassociate_agent_knowledge_base_errors()}
  def disassociate_agent_knowledge_base(
        %Client{} = client,
        agent_id,
        agent_version,
        knowledge_base_id,
        input,
        options \\ []
      ) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/"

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
  Gets information about an agent.
  """
  @spec get_agent(map(), String.t() | atom(), list()) ::
          {:ok, get_agent_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_agent_errors()}
  def get_agent(%Client{} = client, agent_id, options \\ []) do
    url_path = "/agents/#{AWS.Util.encode_uri(agent_id)}/"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about an action group for an agent.
  """
  @spec get_agent_action_group(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_agent_action_group_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_agent_action_group_errors()}
  def get_agent_action_group(
        %Client{} = client,
        action_group_id,
        agent_id,
        agent_version,
        options \\ []
      ) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/actiongroups/#{AWS.Util.encode_uri(action_group_id)}/"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about an alias of an agent.
  """
  @spec get_agent_alias(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_agent_alias_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_agent_alias_errors()}
  def get_agent_alias(%Client{} = client, agent_alias_id, agent_id, options \\ []) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentaliases/#{AWS.Util.encode_uri(agent_alias_id)}/"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about an agent's collaborator.
  """
  @spec get_agent_collaborator(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_agent_collaborator_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_agent_collaborator_errors()}
  def get_agent_collaborator(
        %Client{} = client,
        agent_id,
        agent_version,
        collaborator_id,
        options \\ []
      ) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/agentcollaborators/#{AWS.Util.encode_uri(collaborator_id)}/"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about a knowledge base associated with an agent.
  """
  @spec get_agent_knowledge_base(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_agent_knowledge_base_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_agent_knowledge_base_errors()}
  def get_agent_knowledge_base(
        %Client{} = client,
        agent_id,
        agent_version,
        knowledge_base_id,
        options \\ []
      ) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets details about a version of an agent.
  """
  @spec get_agent_version(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_agent_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_agent_version_errors()}
  def get_agent_version(%Client{} = client, agent_id, agent_version, options \\ []) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about a data source.
  """
  @spec get_data_source(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_data_source_errors()}
  def get_data_source(%Client{} = client, data_source_id, knowledge_base_id, options \\ []) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/#{AWS.Util.encode_uri(data_source_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a flow.

  For more information, see [Manage a flow in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-manage.html)
  in the Amazon Bedrock User Guide.
  """
  @spec get_flow(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_flow_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_flow_errors()}
  def get_flow(%Client{} = client, flow_identifier, included_data \\ nil, options \\ []) do
    url_path = "/flows/#{AWS.Util.encode_uri(flow_identifier)}/"
    headers = []
    query_params = []

    query_params =
      if !is_nil(included_data) do
        [{"includedData", included_data} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a flow.

  For more information, see [Deploy a flow in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-deploy.html)
  in the Amazon Bedrock User Guide.
  """
  @spec get_flow_alias(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_flow_alias_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_flow_alias_errors()}
  def get_flow_alias(%Client{} = client, alias_identifier, flow_identifier, options \\ []) do
    url_path =
      "/flows/#{AWS.Util.encode_uri(flow_identifier)}/aliases/#{AWS.Util.encode_uri(alias_identifier)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves information about a version of a flow.

  For more information, see [Deploy a flow in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-deploy.html)
  in the Amazon Bedrock User Guide.
  """
  @spec get_flow_version(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_flow_version_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_flow_version_errors()}
  def get_flow_version(
        %Client{} = client,
        flow_identifier,
        flow_version,
        included_data \\ nil,
        options \\ []
      ) do
    url_path =
      "/flows/#{AWS.Util.encode_uri(flow_identifier)}/versions/#{AWS.Util.encode_uri(flow_version)}/"

    headers = []
    query_params = []

    query_params =
      if !is_nil(included_data) do
        [{"includedData", included_data} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about a data ingestion job.

  Data sources are ingested into your knowledge base so that Large Language Models
  (LLMs) can use your data.
  """
  @spec get_ingestion_job(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          list()
        ) ::
          {:ok, get_ingestion_job_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_ingestion_job_errors()}
  def get_ingestion_job(
        %Client{} = client,
        data_source_id,
        ingestion_job_id,
        knowledge_base_id,
        options \\ []
      ) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/#{AWS.Util.encode_uri(data_source_id)}/ingestionjobs/#{AWS.Util.encode_uri(ingestion_job_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets information about a knowledge base.
  """
  @spec get_knowledge_base(map(), String.t() | atom(), list()) ::
          {:ok, get_knowledge_base_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_knowledge_base_errors()}
  def get_knowledge_base(%Client{} = client, knowledge_base_id, options \\ []) do
    url_path = "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves specific documents from a data source that is connected to a knowledge
  base.

  For more information, see [Ingest changes directly into a knowledge base](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-direct-ingestion.html)
  in the Amazon Bedrock User Guide.
  """
  @spec get_knowledge_base_documents(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          get_knowledge_base_documents_request(),
          list()
        ) ::
          {:ok, get_knowledge_base_documents_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_knowledge_base_documents_errors()}
  def get_knowledge_base_documents(
        %Client{} = client,
        data_source_id,
        knowledge_base_id,
        input,
        options \\ []
      ) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/#{AWS.Util.encode_uri(data_source_id)}/documents/getDocuments"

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
  Retrieves information about the working draft (`DRAFT` version) of a prompt or a
  version of it, depending on whether you include the `promptVersion` field or
  not.

  For more information, see [View information about prompts using Prompt management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-manage.html#prompt-management-view.html)
  and [View information about a version of your prompt](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-deploy.html#prompt-management-versions-view.html)
  in the Amazon Bedrock User Guide.
  """
  @spec get_prompt(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, get_prompt_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_prompt_errors()}
  def get_prompt(
        %Client{} = client,
        prompt_identifier,
        included_data \\ nil,
        prompt_version \\ nil,
        options \\ []
      ) do
    url_path = "/prompts/#{AWS.Util.encode_uri(prompt_identifier)}/"
    headers = []
    query_params = []

    query_params =
      if !is_nil(included_data) do
        [{"includedData", included_data} | query_params]
      else
        query_params
      end

    query_params =
      if !is_nil(prompt_version) do
        [{"promptVersion", prompt_version} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Retrieves the resource policy associated with a knowledge base.
  """
  @spec get_resource_policy(map(), String.t() | atom(), list()) ::
          {:ok, get_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_resource_policy_errors()}
  def get_resource_policy(%Client{} = client, resource_arn, options \\ []) do
    url_path = "/resourcepolicy/#{AWS.Util.encode_uri(resource_arn)}"
    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Gets a retrieval instruction.

  Also used to poll the terminal reporting of an asynchronous create or update.
  """
  @spec get_retrieval_instruction(map(), String.t() | atom(), String.t() | atom() | nil, list()) ::
          {:ok, get_retrieval_instruction_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_retrieval_instruction_errors()}
  def get_retrieval_instruction(
        %Client{} = client,
        retrieval_instruction_id,
        retrieval_instruction_version \\ nil,
        options \\ []
      ) do
    url_path = "/retrievalinstructions/#{AWS.Util.encode_uri(retrieval_instruction_id)}"
    headers = []
    query_params = []

    query_params =
      if !is_nil(retrieval_instruction_version) do
        [{"retrievalInstructionVersion", retrieval_instruction_version} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Returns the details and current status of a single VPC configuration.

  Use this operation to poll for the outcome of an asynchronous create or delete.
  """
  @spec get_vpc_configuration(map(), String.t() | atom(), String.t() | atom(), list()) ::
          {:ok, get_vpc_configuration_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, get_vpc_configuration_errors()}
  def get_vpc_configuration(
        %Client{} = client,
        knowledge_base_id,
        vpc_configuration_id,
        options \\ []
      ) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/vpcconfigurations/#{AWS.Util.encode_uri(vpc_configuration_id)}"

    headers = []
    query_params = []

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Ingests documents directly into the knowledge base that is connected to the data
  source.

  The `dataSourceType` specified in the content for each document must match the
  type of the data source that you specify in the header. For more information,
  see [Ingest changes directly into a knowledge base](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-direct-ingestion.html)
  in the Amazon Bedrock User Guide.
  """
  @spec ingest_knowledge_base_documents(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          ingest_knowledge_base_documents_request(),
          list()
        ) ::
          {:ok, ingest_knowledge_base_documents_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, ingest_knowledge_base_documents_errors()}
  def ingest_knowledge_base_documents(
        %Client{} = client,
        data_source_id,
        knowledge_base_id,
        input,
        options \\ []
      ) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/#{AWS.Util.encode_uri(data_source_id)}/documents"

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
      202
    )
  end

  @doc """
  Lists the action groups for an agent and information about each one.
  """
  @spec list_agent_action_groups(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          list_agent_action_groups_request(),
          list()
        ) ::
          {:ok, list_agent_action_groups_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_agent_action_groups_errors()}
  def list_agent_action_groups(%Client{} = client, agent_id, agent_version, input, options \\ []) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/actiongroups/"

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
  Lists the aliases of an agent and information about each one.
  """
  @spec list_agent_aliases(map(), String.t() | atom(), list_agent_aliases_request(), list()) ::
          {:ok, list_agent_aliases_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_agent_aliases_errors()}
  def list_agent_aliases(%Client{} = client, agent_id, input, options \\ []) do
    url_path = "/agents/#{AWS.Util.encode_uri(agent_id)}/agentaliases/"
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
  Retrieve a list of an agent's collaborators.
  """
  @spec list_agent_collaborators(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          list_agent_collaborators_request(),
          list()
        ) ::
          {:ok, list_agent_collaborators_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_agent_collaborators_errors()}
  def list_agent_collaborators(%Client{} = client, agent_id, agent_version, input, options \\ []) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/agentcollaborators/"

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
  Lists knowledge bases associated with an agent and information about each one.
  """
  @spec list_agent_knowledge_bases(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          list_agent_knowledge_bases_request(),
          list()
        ) ::
          {:ok, list_agent_knowledge_bases_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_agent_knowledge_bases_errors()}
  def list_agent_knowledge_bases(
        %Client{} = client,
        agent_id,
        agent_version,
        input,
        options \\ []
      ) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/knowledgebases/"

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
  Lists the versions of an agent and information about each version.
  """
  @spec list_agent_versions(map(), String.t() | atom(), list_agent_versions_request(), list()) ::
          {:ok, list_agent_versions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_agent_versions_errors()}
  def list_agent_versions(%Client{} = client, agent_id, input, options \\ []) do
    url_path = "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/"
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
  Lists the agents belonging to an account and information about each agent.
  """
  @spec list_agents(map(), list_agents_request(), list()) ::
          {:ok, list_agents_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_agents_errors()}
  def list_agents(%Client{} = client, input, options \\ []) do
    url_path = "/agents/"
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
  Lists the data sources in a knowledge base and information about each one.
  """
  @spec list_data_sources(map(), String.t() | atom(), list_data_sources_request(), list()) ::
          {:ok, list_data_sources_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_data_sources_errors()}
  def list_data_sources(%Client{} = client, knowledge_base_id, input, options \\ []) do
    url_path = "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/"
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
  Returns a list of aliases for a flow.
  """
  @spec list_flow_aliases(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_flow_aliases_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_flow_aliases_errors()}
  def list_flow_aliases(
        %Client{} = client,
        flow_identifier,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/flows/#{AWS.Util.encode_uri(flow_identifier)}/aliases"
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
  Returns a list of information about each flow.

  For more information, see [Deploy a flow in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-deploy.html)
  in the Amazon Bedrock User Guide.
  """
  @spec list_flow_versions(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_flow_versions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_flow_versions_errors()}
  def list_flow_versions(
        %Client{} = client,
        flow_identifier,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/flows/#{AWS.Util.encode_uri(flow_identifier)}/versions"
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
  Returns a list of flows and information about each flow.

  For more information, see [Manage a flow in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-manage.html)
  in the Amazon Bedrock User Guide.
  """
  @spec list_flows(map(), String.t() | atom() | nil, String.t() | atom() | nil, list()) ::
          {:ok, list_flows_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_flows_errors()}
  def list_flows(%Client{} = client, max_results \\ nil, next_token \\ nil, options \\ []) do
    url_path = "/flows/"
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
  Lists the data ingestion jobs for a data source.

  The list also includes information about each job.
  """
  @spec list_ingestion_jobs(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          list_ingestion_jobs_request(),
          list()
        ) ::
          {:ok, list_ingestion_jobs_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_ingestion_jobs_errors()}
  def list_ingestion_jobs(
        %Client{} = client,
        data_source_id,
        knowledge_base_id,
        input,
        options \\ []
      ) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/#{AWS.Util.encode_uri(data_source_id)}/ingestionjobs/"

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
  Retrieves all the documents contained in a data source that is connected to a
  knowledge base.

  For more information, see [Ingest changes directly into a knowledge base](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-direct-ingestion.html)
  in the Amazon Bedrock User Guide.
  """
  @spec list_knowledge_base_documents(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          list_knowledge_base_documents_request(),
          list()
        ) ::
          {:ok, list_knowledge_base_documents_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_knowledge_base_documents_errors()}
  def list_knowledge_base_documents(
        %Client{} = client,
        data_source_id,
        knowledge_base_id,
        input,
        options \\ []
      ) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/#{AWS.Util.encode_uri(data_source_id)}/documents"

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
  Lists the knowledge bases in an account.

  The list also includesinformation about each knowledge base.
  """
  @spec list_knowledge_bases(map(), list_knowledge_bases_request(), list()) ::
          {:ok, list_knowledge_bases_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_knowledge_bases_errors()}
  def list_knowledge_bases(%Client{} = client, input, options \\ []) do
    url_path = "/knowledgebases/"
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
  Returns either information about the working draft (`DRAFT` version) of each
  prompt in an account, or information about of all versions of a prompt,
  depending on whether you include the `promptIdentifier` field or not.

  For more information, see [View information about prompts using Prompt management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-manage.html#prompt-management-view.html)
  in the Amazon Bedrock User Guide.
  """
  @spec list_prompts(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_prompts_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_prompts_errors()}
  def list_prompts(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        prompt_identifier \\ nil,
        options \\ []
      ) do
    url_path = "/prompts/"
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
      if !is_nil(prompt_identifier) do
        [{"promptIdentifier", prompt_identifier} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Lists the numbered versions of a retrieval instruction, newest first.

  DRAFT is not listed; read it with GetRetrievalInstruction without
  retrievalInstructionVersion. Results are paginated. Use the nextToken parameter
  to retrieve additional results.
  """
  @spec list_retrieval_instruction_versions(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_retrieval_instruction_versions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_retrieval_instruction_versions_errors()}
  def list_retrieval_instruction_versions(
        %Client{} = client,
        retrieval_instruction_id,
        max_results \\ nil,
        next_token \\ nil,
        options \\ []
      ) do
    url_path = "/retrievalinstructions/#{AWS.Util.encode_uri(retrieval_instruction_id)}/versions"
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
  Lists the retrieval instructions in the caller's account.

  Results are paginated. Use the nextToken parameter to retrieve additional
  results.
  """
  @spec list_retrieval_instructions(
          map(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_retrieval_instructions_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_retrieval_instructions_errors()}
  def list_retrieval_instructions(
        %Client{} = client,
        max_results \\ nil,
        next_token \\ nil,
        status \\ nil,
        options \\ []
      ) do
    url_path = "/retrievalinstructions/"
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
      if !is_nil(status) do
        [{"status", status} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  List all the tags for the resource you specify.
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
  Returns a paginated list of the VPC configurations for a knowledge base.

  You can optionally filter by status. Use the `nextToken` parameter to retrieve
  additional results.
  """
  @spec list_vpc_configurations(
          map(),
          String.t() | atom(),
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          String.t() | atom() | nil,
          list()
        ) ::
          {:ok, list_vpc_configurations_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, list_vpc_configurations_errors()}
  def list_vpc_configurations(
        %Client{} = client,
        knowledge_base_id,
        max_results \\ nil,
        next_token \\ nil,
        status_filter \\ nil,
        options \\ []
      ) do
    url_path = "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/vpcconfigurations/"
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
      if !is_nil(status_filter) do
        [{"status", status_filter} | query_params]
      else
        query_params
      end

    meta = metadata()

    Request.request_rest(client, meta, :get, url_path, query_params, headers, nil, options, 200)
  end

  @doc """
  Creates a `DRAFT` version of the agent that can be used for internal testing.
  """
  @spec prepare_agent(map(), String.t() | atom(), prepare_agent_request(), list()) ::
          {:ok, prepare_agent_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, prepare_agent_errors()}
  def prepare_agent(%Client{} = client, agent_id, input, options \\ []) do
    url_path = "/agents/#{AWS.Util.encode_uri(agent_id)}/"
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
  Prepares the `DRAFT` version of a flow so that it can be invoked.

  For more information, see [Test a flow in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-test.html)
  in the Amazon Bedrock User Guide.
  """
  @spec prepare_flow(map(), String.t() | atom(), prepare_flow_request(), list()) ::
          {:ok, prepare_flow_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, prepare_flow_errors()}
  def prepare_flow(%Client{} = client, flow_identifier, input, options \\ []) do
    url_path = "/flows/#{AWS.Util.encode_uri(flow_identifier)}/"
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
  Associates a resource policy with a knowledge base.

  A resource policy allows other AWS accounts to access the knowledge base. For
  more information, see [Cross-account access for knowledge bases](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-managed-cross-account.html).
  """
  @spec put_resource_policy(map(), String.t() | atom(), put_resource_policy_request(), list()) ::
          {:ok, put_resource_policy_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, put_resource_policy_errors()}
  def put_resource_policy(%Client{} = client, resource_arn, input, options \\ []) do
    url_path = "/resourcepolicy/#{AWS.Util.encode_uri(resource_arn)}"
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
  Begins a data ingestion job.

  Data sources are ingested into your knowledge base so that Large Language Models
  (LLMs) can use your data.
  """
  @spec start_ingestion_job(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          start_ingestion_job_request(),
          list()
        ) ::
          {:ok, start_ingestion_job_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, start_ingestion_job_errors()}
  def start_ingestion_job(
        %Client{} = client,
        data_source_id,
        knowledge_base_id,
        input,
        options \\ []
      ) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/#{AWS.Util.encode_uri(data_source_id)}/ingestionjobs/"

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
      202
    )
  end

  @doc """
  Stops a currently running data ingestion job.

  You can send a `StartIngestionJob` request again to ingest the rest of your data
  when you are ready.
  """
  @spec stop_ingestion_job(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          stop_ingestion_job_request(),
          list()
        ) ::
          {:ok, stop_ingestion_job_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, stop_ingestion_job_errors()}
  def stop_ingestion_job(
        %Client{} = client,
        data_source_id,
        ingestion_job_id,
        knowledge_base_id,
        input,
        options \\ []
      ) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/#{AWS.Util.encode_uri(data_source_id)}/ingestionjobs/#{AWS.Util.encode_uri(ingestion_job_id)}/stop"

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
  Associate tags with a resource.

  For more information, see [Tagging resources](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html)
  in the Amazon Bedrock User Guide.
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
      200
    )
  end

  @doc """
  Remove tags from a resource.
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
      200
    )
  end

  @doc """
  Updates the configuration of an agent.
  """
  @spec update_agent(map(), String.t() | atom(), update_agent_request(), list()) ::
          {:ok, update_agent_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_agent_errors()}
  def update_agent(%Client{} = client, agent_id, input, options \\ []) do
    url_path = "/agents/#{AWS.Util.encode_uri(agent_id)}/"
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
      202
    )
  end

  @doc """
  Updates the configuration for an action group for an agent.
  """
  @spec update_agent_action_group(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          update_agent_action_group_request(),
          list()
        ) ::
          {:ok, update_agent_action_group_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_agent_action_group_errors()}
  def update_agent_action_group(
        %Client{} = client,
        action_group_id,
        agent_id,
        agent_version,
        input,
        options \\ []
      ) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/actiongroups/#{AWS.Util.encode_uri(action_group_id)}/"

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
  Updates configurations for an alias of an agent.
  """
  @spec update_agent_alias(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_agent_alias_request(),
          list()
        ) ::
          {:ok, update_agent_alias_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_agent_alias_errors()}
  def update_agent_alias(%Client{} = client, agent_alias_id, agent_id, input, options \\ []) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentaliases/#{AWS.Util.encode_uri(agent_alias_id)}/"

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
      202
    )
  end

  @doc """
  Updates an agent's collaborator.
  """
  @spec update_agent_collaborator(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          update_agent_collaborator_request(),
          list()
        ) ::
          {:ok, update_agent_collaborator_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_agent_collaborator_errors()}
  def update_agent_collaborator(
        %Client{} = client,
        agent_id,
        agent_version,
        collaborator_id,
        input,
        options \\ []
      ) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/agentcollaborators/#{AWS.Util.encode_uri(collaborator_id)}/"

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
  Updates the configuration for a knowledge base that has been associated with an
  agent.
  """
  @spec update_agent_knowledge_base(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          String.t() | atom(),
          update_agent_knowledge_base_request(),
          list()
        ) ::
          {:ok, update_agent_knowledge_base_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_agent_knowledge_base_errors()}
  def update_agent_knowledge_base(
        %Client{} = client,
        agent_id,
        agent_version,
        knowledge_base_id,
        input,
        options \\ []
      ) do
    url_path =
      "/agents/#{AWS.Util.encode_uri(agent_id)}/agentversions/#{AWS.Util.encode_uri(agent_version)}/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/"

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
  Updates the configurations for a data source connector.

  You can't change the `chunkingConfiguration` after you create the data source
  connector. Specify the existing `chunkingConfiguration`.
  """
  @spec update_data_source(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_data_source_request(),
          list()
        ) ::
          {:ok, update_data_source_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_data_source_errors()}
  def update_data_source(
        %Client{} = client,
        data_source_id,
        knowledge_base_id,
        input,
        options \\ []
      ) do
    url_path =
      "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}/datasources/#{AWS.Util.encode_uri(data_source_id)}"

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
  Modifies a flow.

  Include both fields that you want to keep and fields that you want to change.
  For more information, see [How it works](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-how-it-works.html)
  and [Create a flow in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-create.html)
  in the Amazon Bedrock User Guide.
  """
  @spec update_flow(map(), String.t() | atom(), update_flow_request(), list()) ::
          {:ok, update_flow_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_flow_errors()}
  def update_flow(%Client{} = client, flow_identifier, input, options \\ []) do
    url_path = "/flows/#{AWS.Util.encode_uri(flow_identifier)}/"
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
  Modifies the alias of a flow.

  Include both fields that you want to keep and ones that you want to change. For
  more information, see [Deploy a flow in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-deploy.html)
  in the Amazon Bedrock User Guide.
  """
  @spec update_flow_alias(
          map(),
          String.t() | atom(),
          String.t() | atom(),
          update_flow_alias_request(),
          list()
        ) ::
          {:ok, update_flow_alias_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_flow_alias_errors()}
  def update_flow_alias(
        %Client{} = client,
        alias_identifier,
        flow_identifier,
        input,
        options \\ []
      ) do
    url_path =
      "/flows/#{AWS.Util.encode_uri(flow_identifier)}/aliases/#{AWS.Util.encode_uri(alias_identifier)}"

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
  Updates the configuration of a knowledge base with the fields that you specify.

  Because all fields will be overwritten, you must include the same values for
  fields that you want to keep the same.

  You can change the following fields:

    * `name`

    * `description`

    * `roleArn`

  You can't change the `knowledgeBaseConfiguration` or `storageConfiguration`
  fields, so you must specify the same configurations as when you created the
  knowledge base. You can send a
  [GetKnowledgeBase](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_GetKnowledgeBase.html)
  request and copy the same configurations.
  """
  @spec update_knowledge_base(map(), String.t() | atom(), update_knowledge_base_request(), list()) ::
          {:ok, update_knowledge_base_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_knowledge_base_errors()}
  def update_knowledge_base(%Client{} = client, knowledge_base_id, input, options \\ []) do
    url_path = "/knowledgebases/#{AWS.Util.encode_uri(knowledge_base_id)}"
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
      202
    )
  end

  @doc """
  Modifies a prompt in your prompt library.

  Include both fields that you want to keep and fields that you want to replace.
  For more information, see [Prompt management in Amazon Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management.html)
  and [Edit prompts in your prompt library](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-manage.html#prompt-management-edit)
  in the Amazon Bedrock User Guide.
  """
  @spec update_prompt(map(), String.t() | atom(), update_prompt_request(), list()) ::
          {:ok, update_prompt_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_prompt_errors()}
  def update_prompt(%Client{} = client, prompt_identifier, input, options \\ []) do
    url_path = "/prompts/#{AWS.Util.encode_uri(prompt_identifier)}/"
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
  Updates the content of a retrieval instruction.

  The update is processed asynchronously; the stored content is a candidate until
  content review passes, and the served content does not change while the update
  is in flight. The service rejects the request with ConflictException while
  lastTransitionStatus is CREATING or UPDATING.
  """
  @spec update_retrieval_instruction(
          map(),
          String.t() | atom(),
          update_retrieval_instruction_request(),
          list()
        ) ::
          {:ok, update_retrieval_instruction_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, update_retrieval_instruction_errors()}
  def update_retrieval_instruction(
        %Client{} = client,
        retrieval_instruction_id,
        input,
        options \\ []
      ) do
    url_path = "/retrievalinstructions/#{AWS.Util.encode_uri(retrieval_instruction_id)}"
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
      202
    )
  end

  @doc """
  Validates the definition of a flow.
  """
  @spec validate_flow_definition(map(), validate_flow_definition_request(), list()) ::
          {:ok, validate_flow_definition_response(), any()}
          | {:error, {:unexpected_response, any()}}
          | {:error, term()}
          | {:error, validate_flow_definition_errors()}
  def validate_flow_definition(%Client{} = client, input, options \\ []) do
    url_path = "/flows/validate-definition"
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
