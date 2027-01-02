# deepgram-api

An unofficial interface for the Deepgram API. Not affiliated with or endorsed by Deepgram.

The whole Deepgram API in Swift, generated from Deepgram's own description; independent of Deepgram.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/deepgram-api", branch: "main")`
- `.product(name: "Deepgram", package: "deepgram-api")`
- `.product(name: "Deepgram HTTP Client", package: "deepgram-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Deepgram Test Support", package: "deepgram-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Deepgram Generator" generate --description Tests/Fixtures/openapi.yml` writes the code again, and `coverage` in the place of `generate` lists what is missing.

## Products

- `Deepgram` (library)
- `Deepgram HTTP Client` (library)
- `Deepgram Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Deepgram

- `Deepgram.API` (typealias)
- `Deepgram.Key` (struct)
- `Deepgram.Path` (struct)
- `Deepgram.Path.V1` (struct)
- `Deepgram.Path.V1.Agent` (struct)
- `Deepgram.Path.V1.Agent.Settings` (struct)
- `Deepgram.Path.V1.Agent.Settings.Think` (struct)
- `Deepgram.Path.V1.Agent.Settings.Think.Models` (struct)
- `Deepgram.Path.V1.Auth` (struct)
- `Deepgram.Path.V1.Auth.Grant` (struct)
- `Deepgram.Path.V1.Listen` (struct)
- `Deepgram.Path.V1.Model` (struct)
- `Deepgram.Path.V1.Models` (struct)
- `Deepgram.Path.V1.Project` (struct)
- `Deepgram.Path.V1.Project.Agent` (struct)
- `Deepgram.Path.V1.Project.AgentVariables` (struct)
- `Deepgram.Path.V1.Project.Agents` (struct)
- `Deepgram.Path.V1.Project.Balance` (struct)
- `Deepgram.Path.V1.Project.Balances` (struct)
- `Deepgram.Path.V1.Project.Billing` (struct)
- `Deepgram.Path.V1.Project.Billing.Breakdown` (struct)
- `Deepgram.Path.V1.Project.Billing.Fields` (struct)
- `Deepgram.Path.V1.Project.Invite` (struct)
- `Deepgram.Path.V1.Project.Invites` (struct)
- `Deepgram.Path.V1.Project.Key` (struct)
- `Deepgram.Path.V1.Project.Keys` (struct)
- `Deepgram.Path.V1.Project.Leave` (struct)
- `Deepgram.Path.V1.Project.Member` (struct)
- `Deepgram.Path.V1.Project.Member.Scopes` (struct)
- `Deepgram.Path.V1.Project.Members` (struct)
- `Deepgram.Path.V1.Project.Model` (struct)
- `Deepgram.Path.V1.Project.Models` (struct)
- `Deepgram.Path.V1.Project.Purchases` (struct)
- `Deepgram.Path.V1.Project.Request` (struct)
- `Deepgram.Path.V1.Project.Requests` (struct)
- `Deepgram.Path.V1.Project.SelfHosted` (struct)
- `Deepgram.Path.V1.Project.SelfHosted.Distribution` (struct)
- `Deepgram.Path.V1.Project.SelfHosted.Distribution.Credential` (struct)
- `Deepgram.Path.V1.Project.SelfHosted.Distribution.Credentials` (struct)
- `Deepgram.Path.V1.Project.Usage` (struct)
- `Deepgram.Path.V1.Project.Usage.Breakdown` (struct)
- `Deepgram.Path.V1.Project.Usage.Fields` (struct)
- `Deepgram.Path.V1.Project.Variable` (struct)
- `Deepgram.Path.V1.Projects` (struct)
- `Deepgram.Path.V1.Read` (struct)
- `Deepgram.Path.V1.Speak` (struct)
- `Deepgram.Path.V2` (struct)
- `Deepgram.Path.V2.Speak` (struct)
- `Deepgram.Token` (struct)
- `DeepgramContracts` (enum)
- `DeepgramContracts.API` (struct)
- `DeepgramContracts.API.Interface` (protocol)
- `DeepgramContracts.API.V1` (struct)
- `DeepgramContracts.API.V1.Agent` (struct)
- `DeepgramContracts.API.V1.Agent.Interface` (protocol)
- `DeepgramContracts.API.V1.Agent.Settings` (struct)
- `DeepgramContracts.API.V1.Agent.Settings.Interface` (protocol)
- `DeepgramContracts.API.V1.Agent.Settings.Think` (struct)
- `DeepgramContracts.API.V1.Agent.Settings.Think.Interface` (protocol)
- `DeepgramContracts.API.V1.Agent.Settings.Think.Models` (struct)
- `DeepgramContracts.API.V1.Agent.Settings.Think.Models.Interface` (protocol)
- `DeepgramContracts.API.V1.Auth` (struct)
- `DeepgramContracts.API.V1.Auth.Grant` (struct)
- `DeepgramContracts.API.V1.Auth.Grant.Interface` (protocol)
- `DeepgramContracts.API.V1.Auth.Grant.Request` (enum)
- `DeepgramContracts.API.V1.Auth.Grant.Request.Create` (struct)
- `DeepgramContracts.API.V1.Auth.Interface` (protocol)
- `DeepgramContracts.API.V1.Interface` (protocol)
- `DeepgramContracts.API.V1.Listen` (struct)
- `DeepgramContracts.API.V1.Listen.Interface` (protocol)
- `DeepgramContracts.API.V1.Listen.Request` (enum)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery` (struct)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.CallbackMethod` (enum)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.CustomIntentMode` (enum)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.CustomTopicMode` (enum)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.DiarizeModel` (enum)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.Encoding` (enum)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeURL` (struct)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery` (struct)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.CallbackMethod` (enum)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.CustomIntentMode` (enum)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.CustomTopicMode` (enum)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.DiarizeModel` (enum)
- `DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.Encoding` (enum)
- `DeepgramContracts.API.V1.Models` (struct)
- `DeepgramContracts.API.V1.Models.Interface` (protocol)
- `DeepgramContracts.API.V1.Models.Request` (enum)
- `DeepgramContracts.API.V1.Models.Request.ListQuery` (struct)
- `DeepgramContracts.API.V1.Projects` (struct)
- `DeepgramContracts.API.V1.Projects.AgentVariables` (struct)
- `DeepgramContracts.API.V1.Projects.AgentVariables.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.AgentVariables.Request` (enum)
- `DeepgramContracts.API.V1.Projects.AgentVariables.Request.Create` (struct)
- `DeepgramContracts.API.V1.Projects.AgentVariables.Request.Update` (struct)
- `DeepgramContracts.API.V1.Projects.Agents` (struct)
- `DeepgramContracts.API.V1.Projects.Agents.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Agents.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Agents.Request.Create` (struct)
- `DeepgramContracts.API.V1.Projects.Agents.Request.Update` (struct)
- `DeepgramContracts.API.V1.Projects.Balances` (struct)
- `DeepgramContracts.API.V1.Projects.Balances.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Billing` (struct)
- `DeepgramContracts.API.V1.Projects.Billing.Breakdown` (struct)
- `DeepgramContracts.API.V1.Projects.Billing.Breakdown.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery` (struct)
- `DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery.Deployment` (enum)
- `DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery.Grouping` (enum)
- `DeepgramContracts.API.V1.Projects.Billing.Fields` (struct)
- `DeepgramContracts.API.V1.Projects.Billing.Fields.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Billing.Fields.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Billing.Fields.Request.ListQuery` (struct)
- `DeepgramContracts.API.V1.Projects.Billing.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Invites` (struct)
- `DeepgramContracts.API.V1.Projects.Invites.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Invites.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Invites.Request.Create` (struct)
- `DeepgramContracts.API.V1.Projects.Keys` (struct)
- `DeepgramContracts.API.V1.Projects.Keys.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Keys.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Keys.Request.Create` (struct)
- `DeepgramContracts.API.V1.Projects.Keys.Request.ListQuery` (struct)
- `DeepgramContracts.API.V1.Projects.Keys.Request.ListQuery.Status` (enum)
- `DeepgramContracts.API.V1.Projects.Leave` (struct)
- `DeepgramContracts.API.V1.Projects.Leave.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Members` (struct)
- `DeepgramContracts.API.V1.Projects.Members.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Members.Scopes` (struct)
- `DeepgramContracts.API.V1.Projects.Members.Scopes.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Members.Scopes.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Members.Scopes.Request.Update` (struct)
- `DeepgramContracts.API.V1.Projects.Models` (struct)
- `DeepgramContracts.API.V1.Projects.Models.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Models.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Models.Request.ListQuery` (struct)
- `DeepgramContracts.API.V1.Projects.Purchases` (struct)
- `DeepgramContracts.API.V1.Projects.Purchases.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Purchases.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Purchases.Request.ListQuery` (struct)
- `DeepgramContracts.API.V1.Projects.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Request.GetQuery` (struct)
- `DeepgramContracts.API.V1.Projects.Request.Update` (struct)
- `DeepgramContracts.API.V1.Projects.Requests` (struct)
- `DeepgramContracts.API.V1.Projects.Requests.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Requests.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery` (struct)
- `DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Deployment` (enum)
- `DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Endpoint` (enum)
- `DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Method` (enum)
- `DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Status` (enum)
- `DeepgramContracts.API.V1.Projects.SelfHosted` (struct)
- `DeepgramContracts.API.V1.Projects.SelfHosted.Distribution` (struct)
- `DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials` (struct)
- `DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request` (enum)
- `DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.Create` (struct)
- `DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery` (struct)
- `DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery.Provider` (enum)
- `DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery.Scopes` (enum)
- `DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.SelfHosted.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Usage` (struct)
- `DeepgramContracts.API.V1.Projects.Usage.Breakdown` (struct)
- `DeepgramContracts.API.V1.Projects.Usage.Breakdown.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery` (struct)
- `DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Deployment` (enum)
- `DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Endpoint` (enum)
- `DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Grouping` (enum)
- `DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Method` (enum)
- `DeepgramContracts.API.V1.Projects.Usage.Fields` (struct)
- `DeepgramContracts.API.V1.Projects.Usage.Fields.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Usage.Fields.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Usage.Fields.Request.ListQuery` (struct)
- `DeepgramContracts.API.V1.Projects.Usage.Interface` (protocol)
- `DeepgramContracts.API.V1.Projects.Usage.Request` (enum)
- `DeepgramContracts.API.V1.Projects.Usage.Request.GetQuery` (struct)
- `DeepgramContracts.API.V1.Projects.Usage.Request.GetQuery.Deployment` (enum)
- `DeepgramContracts.API.V1.Projects.Usage.Request.GetQuery.Endpoint` (enum)
- `DeepgramContracts.API.V1.Projects.Usage.Request.GetQuery.Method` (enum)
- `DeepgramContracts.API.V1.Read` (struct)
- `DeepgramContracts.API.V1.Read.Interface` (protocol)
- `DeepgramContracts.API.V1.Read.Request` (enum)
- `DeepgramContracts.API.V1.Read.Request.AnalyzeQuery` (struct)
- `DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.CallbackMethod` (enum)
- `DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.CustomIntentMode` (enum)
- `DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.CustomTopicMode` (enum)
- `DeepgramContracts.API.V1.Speak` (struct)
- `DeepgramContracts.API.V1.Speak.Interface` (protocol)
- `DeepgramContracts.API.V1.Speak.Request` (enum)
- `DeepgramContracts.API.V1.Speak.Request.Generate` (struct)
- `DeepgramContracts.API.V1.Speak.Request.GenerateQuery` (struct)
- `DeepgramContracts.API.V1.Speak.Request.GenerateQuery.CallbackMethod` (enum)
- `DeepgramContracts.API.V1.Speak.Request.GenerateQuery.Model` (enum)
- `DeepgramContracts.API.V2` (struct)
- `DeepgramContracts.API.V2.Interface` (protocol)
- `DeepgramContracts.API.V2.Speak` (struct)
- `DeepgramContracts.API.V2.Speak.Interface` (protocol)
- `DeepgramContracts.API.V2.Speak.Request` (enum)
- `DeepgramContracts.API.V2.Speak.Request.Generate` (struct)
- `DeepgramContracts.API.V2.Speak.Request.GenerateQuery` (struct)
- `DeepgramContracts.API.V2.Speak.Request.GenerateQuery.CallbackMethod` (enum)

### Deepgram_Test_Support

- `DeepgramContracts.API.Laws` (enum)

### Deepgram_Types

- `Deepgram` (enum)
- `Deepgram.AgentConfigurationV1` (struct)
- `Deepgram.AgentThinkModelsV1Response` (struct)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems` (enum)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic` (struct)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic.Id` (enum)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic.Provider` (enum)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.AwsBedrock` (struct)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.AwsBedrock.Provider` (enum)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue` (struct)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue.Id` (enum)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue.Provider` (enum)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.Google` (struct)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.Google.Id` (enum)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.Google.Provider` (enum)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq` (struct)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq.Id` (enum)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq.Provider` (enum)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.Nvidia` (struct)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.Nvidia.Provider` (enum)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi` (struct)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi.Id` (enum)
- `Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi.Provider` (enum)
- `Deepgram.AgentVariableV1` (struct)
- `Deepgram.Alternatives` (struct)
- `Deepgram.Alternatives.Buffer` (typealias)
- `Deepgram.Alternatives.Failure` (typealias)
- `Deepgram.Alternatives.Input` (typealias)
- `Deepgram.BillingBreakdownV1Response` (struct)
- `Deepgram.BillingBreakdownV1ResponseResolution` (struct)
- `Deepgram.BillingBreakdownV1ResponseResultsItems` (struct)
- `Deepgram.BillingBreakdownV1ResponseResultsItemsGrouping` (struct)
- `Deepgram.Choices` (struct)
- `Deepgram.Choices.Buffer` (typealias)
- `Deepgram.Choices.Failure` (typealias)
- `Deepgram.Choices.Input` (typealias)
- `Deepgram.CreateAgentConfigurationV1Response` (struct)
- `Deepgram.CreateKeyV1Response` (struct)
- `Deepgram.CreateProjectDistributionCredentialsV1Response` (struct)
- `Deepgram.CreateProjectDistributionCredentialsV1ResponseDistributionCredentials` (struct)
- `Deepgram.CreateProjectDistributionCredentialsV1ResponseMember` (struct)
- `Deepgram.CreateProjectInviteV1Response` (struct)
- `Deepgram.DeleteProjectInviteV1Response` (struct)
- `Deepgram.DeleteProjectKeyV1Response` (struct)
- `Deepgram.DeleteProjectMemberV1Response` (struct)
- `Deepgram.DeleteProjectV1Response` (struct)
- `Deepgram.Failure` (enum)
- `Deepgram.Failure.Explanation` (struct)
- `Deepgram.Failure.Refusal` (struct)
- `Deepgram.Failure.Refusal.Body` (typealias)
- `Deepgram.Failure.Refusal.Buffer` (typealias)
- `Deepgram.Failure.Refusal.Failure` (typealias)
- `Deepgram.Failure.Refusal.Input` (typealias)
- `Deepgram.Failure.Refusal.Output` (typealias)
- `Deepgram.GetProjectBalanceV1Response` (struct)
- `Deepgram.GetProjectDistributionCredentialsV1Response` (struct)
- `Deepgram.GetProjectDistributionCredentialsV1ResponseDistributionCredentials` (struct)
- `Deepgram.GetProjectDistributionCredentialsV1ResponseMember` (struct)
- `Deepgram.GetProjectKeyV1Response` (struct)
- `Deepgram.GetProjectKeyV1ResponseItem` (struct)
- `Deepgram.GetProjectKeyV1ResponseItemMember` (struct)
- `Deepgram.GetProjectKeyV1ResponseItemMemberApiKey` (struct)
- `Deepgram.GetProjectRequestV1Response` (struct)
- `Deepgram.GetProjectV1Response` (struct)
- `Deepgram.GrantV1Response` (struct)
- `Deepgram.LeaveProjectV1Response` (struct)
- `Deepgram.ListAgentConfigurationsV1Response` (struct)
- `Deepgram.ListAgentVariablesV1Response` (struct)
- `Deepgram.ListBillingFieldsV1Response` (struct)
- `Deepgram.ListBillingFieldsV1Response.Deployments` (enum)
- `Deepgram.ListModelsV1Response` (struct)
- `Deepgram.ListModelsV1ResponseSttModels` (struct)
- `Deepgram.ListModelsV1ResponseTtsModels` (struct)
- `Deepgram.ListModelsV1ResponseTtsModelsMetadata` (struct)
- `Deepgram.ListProjectBalancesV1Response` (struct)
- `Deepgram.ListProjectBalancesV1ResponseBalancesItems` (struct)
- `Deepgram.ListProjectDistributionCredentialsV1Response` (struct)
- `Deepgram.ListProjectDistributionCredentialsV1ResponseDistributionCredentialsItems` (struct)
- `Deepgram.ListProjectDistributionCredentialsV1ResponseDistributionCredentialsItemsDistributionCredentials` (struct)
- `Deepgram.ListProjectDistributionCredentialsV1ResponseDistributionCredentialsItemsMember` (struct)
- `Deepgram.ListProjectInvitesV1Response` (struct)
- `Deepgram.ListProjectInvitesV1ResponseInvitesItems` (struct)
- `Deepgram.ListProjectKeysV1Response` (struct)
- `Deepgram.ListProjectKeysV1ResponseApiKeysItems` (struct)
- `Deepgram.ListProjectKeysV1ResponseApiKeysItemsApiKey` (struct)
- `Deepgram.ListProjectKeysV1ResponseApiKeysItemsMember` (struct)
- `Deepgram.ListProjectMemberScopesV1Response` (struct)
- `Deepgram.ListProjectMembersV1Response` (struct)
- `Deepgram.ListProjectMembersV1ResponseMembersItems` (struct)
- `Deepgram.ListProjectPurchasesV1Response` (struct)
- `Deepgram.ListProjectPurchasesV1ResponseOrdersItems` (struct)
- `Deepgram.ListProjectRequestsV1Response` (struct)
- `Deepgram.ListProjectsV1Response` (struct)
- `Deepgram.ListProjectsV1ResponseProjectsItems` (struct)
- `Deepgram.ListenV1AcceptedResponse` (struct)
- `Deepgram.ListenV1Response` (struct)
- `Deepgram.ListenV1ResponseMetadata` (struct)
- `Deepgram.ListenV1ResponseMetadataDiarizeInfo` (struct)
- `Deepgram.ListenV1ResponseMetadataIntentsInfo` (struct)
- `Deepgram.ListenV1ResponseMetadataSentimentInfo` (struct)
- `Deepgram.ListenV1ResponseMetadataSummaryInfo` (struct)
- `Deepgram.ListenV1ResponseMetadataTopicsInfo` (struct)
- `Deepgram.ListenV1ResponseResults` (struct)
- `Deepgram.ListenV1ResponseResultsChannelsItems` (struct)
- `Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItems` (struct)
- `Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsEntitiesItems` (struct)
- `Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsParagraphs` (struct)
- `Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsParagraphsParagraphsItems` (struct)
- `Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsParagraphsParagraphsItemsSentencesItems` (struct)
- `Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsSummariesItems` (struct)
- `Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsTopicsItems` (struct)
- `Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsWordsItems` (struct)
- `Deepgram.ListenV1ResponseResultsChannelsItemsSearchItems` (struct)
- `Deepgram.ListenV1ResponseResultsChannelsItemsSearchItemsHitsItems` (struct)
- `Deepgram.ListenV1ResponseResultsSummary` (struct)
- `Deepgram.ListenV1ResponseResultsUtterancesItems` (struct)
- `Deepgram.ListenV1ResponseResultsUtterancesItemsWordsItems` (struct)
- `Deepgram.Model` (enum)
- `Deepgram.ProjectRequestResponse` (struct)
- `Deepgram.ReadV1Request` (enum)
- `Deepgram.ReadV1RequestText` (struct)
- `Deepgram.ReadV1RequestUrl` (struct)
- `Deepgram.ReadV1Response` (struct)
- `Deepgram.ReadV1ResponseMetadata` (struct)
- `Deepgram.ReadV1ResponseMetadataMetadata` (struct)
- `Deepgram.ReadV1ResponseMetadataMetadataIntentsInfo` (struct)
- `Deepgram.ReadV1ResponseMetadataMetadataSentimentInfo` (struct)
- `Deepgram.ReadV1ResponseMetadataMetadataSummaryInfo` (struct)
- `Deepgram.ReadV1ResponseMetadataMetadataTopicsInfo` (struct)
- `Deepgram.ReadV1ResponseResults` (struct)
- `Deepgram.ReadV1ResponseResultsSummary` (struct)
- `Deepgram.ReadV1ResponseResultsSummaryResults` (struct)
- `Deepgram.ReadV1ResponseResultsSummaryResultsSummary` (struct)
- `Deepgram.SharedIntents` (struct)
- `Deepgram.SharedIntentsSegmentsItems` (struct)
- `Deepgram.SharedIntentsSegmentsItemsIntentsItems` (struct)
- `Deepgram.SharedSentiments` (struct)
- `Deepgram.SharedSentimentsAverage` (struct)
- `Deepgram.SharedSentimentsSegmentsItems` (struct)
- `Deepgram.SharedTopics` (struct)
- `Deepgram.SharedTopicsSegmentsItems` (struct)
- `Deepgram.SharedTopicsSegmentsItemsTopicsItems` (struct)
- `Deepgram.SpeechToTextModel` (struct)
- `Deepgram.TextToSpeechModel` (struct)
- `Deepgram.TextToSpeechModelMetadata` (struct)
- `Deepgram.TranscriptionResponse` (enum)
- `Deepgram.UpdateProjectMemberScopesV1Response` (struct)
- `Deepgram.UpdateProjectV1Response` (struct)
- `Deepgram.UsageBreakdownV1Response` (struct)
- `Deepgram.UsageBreakdownV1ResponseResolution` (struct)
- `Deepgram.UsageBreakdownV1ResponseResultsItems` (struct)
- `Deepgram.UsageBreakdownV1ResponseResultsItemsGrouping` (struct)
- `Deepgram.UsageFieldsV1Response` (struct)
- `Deepgram.UsageFieldsV1ResponseModelsItems` (struct)
- `Deepgram.UsageV1Response` (struct)
- `Deepgram.UsageV1ResponseResolution` (struct)
- `Deepgram.V1ListenPostParametersCustomIntentForm` (enum)
- `Deepgram.V1ListenPostParametersCustomTopicForm` (enum)
- `Deepgram.V1ListenPostParametersDetectLanguageForm` (enum)
- `Deepgram.V1ListenPostParametersExtraForm` (enum)
- `Deepgram.V1ListenPostParametersKeywordsForm` (enum)
- `Deepgram.V1ListenPostParametersLanguageHintForm` (enum)
- `Deepgram.V1ListenPostParametersRedactForm` (enum)
- `Deepgram.V1ListenPostParametersRedactForm.List` (enum)
- `Deepgram.V1ListenPostParametersReplaceForm` (enum)
- `Deepgram.V1ListenPostParametersSearchForm` (enum)
- `Deepgram.V1ListenPostParametersSummarizeForm` (enum)
- `Deepgram.V1ListenPostParametersTagForm` (enum)
- `Deepgram.V1ReadPostParametersCustomIntentForm` (enum)
- `Deepgram.V1ReadPostParametersCustomTopicForm` (enum)
- `Deepgram.V1ReadPostParametersSummarizeForm` (enum)
- `Deepgram.V1ReadPostParametersTagForm` (enum)
- `Deepgram.V1SpeakPostParametersBitRateForm` (enum)
- `Deepgram.V1SpeakPostParametersBitRateForm.Choice` (enum)
- `Deepgram.V1SpeakPostParametersTagForm` (enum)
- `Deepgram.V2SpeakPostParametersBitRateForm` (enum)
- `Deepgram.V2SpeakPostParametersBitRateForm.Choice` (enum)
- `Deepgram.V2SpeakPostParametersTagForm` (enum)

## Operations

### `DeepgramContracts.API.V1.Agent.Settings.Think.Models`

- `list()`: `GET https://agent.deepgram.com/v1/agent/settings/think/models`

### `DeepgramContracts.API.V1.Auth.Grant`

- `create(_:)`: `POST /v1/auth/grant`

### `DeepgramContracts.API.V1.Listen`

- `transcribeURL(_:_:)`: `POST /v1/listen`
- `transcribeFile(_:_:)`: `POST /v1/listen`

### `DeepgramContracts.API.V1.Models`

- `list(_:)`: `GET /v1/models`
- `get(modelId:)`: `GET /v1/models/{modelId}`

### `DeepgramContracts.API.V1.Projects`

- `list()`: `GET /v1/projects`
- `get(projectId:_:)`: `GET /v1/projects/{projectId}`
- `update(projectId:_:)`: `PATCH /v1/projects/{projectId}`
- `delete(projectId:)`: `DELETE /v1/projects/{projectId}`

### `DeepgramContracts.API.V1.Projects.AgentVariables`

- `list(projectId:)`: `GET /v1/projects/{projectId}/agent-variables`
- `create(projectId:_:)`: `POST /v1/projects/{projectId}/agent-variables`
- `get(projectId:variableId:)`: `GET /v1/projects/{projectId}/agent-variables/{variableId}`
- `update(projectId:variableId:_:)`: `PATCH /v1/projects/{projectId}/agent-variables/{variableId}`
- `delete(projectId:variableId:)`: `DELETE /v1/projects/{projectId}/agent-variables/{variableId}`

### `DeepgramContracts.API.V1.Projects.Agents`

- `list(projectId:)`: `GET /v1/projects/{projectId}/agents`
- `create(projectId:_:)`: `POST /v1/projects/{projectId}/agents`
- `get(projectId:agentId:)`: `GET /v1/projects/{projectId}/agents/{agentId}`
- `update(projectId:agentId:_:)`: `PUT /v1/projects/{projectId}/agents/{agentId}`
- `delete(projectId:agentId:)`: `DELETE /v1/projects/{projectId}/agents/{agentId}`

### `DeepgramContracts.API.V1.Projects.Balances`

- `list(projectId:)`: `GET /v1/projects/{projectId}/balances`
- `get(projectId:balanceId:)`: `GET /v1/projects/{projectId}/balances/{balanceId}`

### `DeepgramContracts.API.V1.Projects.Billing.Breakdown`

- `get(projectId:_:)`: `GET /v1/projects/{projectId}/billing/breakdown`

### `DeepgramContracts.API.V1.Projects.Billing.Fields`

- `list(projectId:_:)`: `GET /v1/projects/{projectId}/billing/fields`

### `DeepgramContracts.API.V1.Projects.Invites`

- `list(projectId:)`: `GET /v1/projects/{projectId}/invites`
- `create(projectId:_:)`: `POST /v1/projects/{projectId}/invites`
- `delete(projectId:email:)`: `DELETE /v1/projects/{projectId}/invites/{email}`

### `DeepgramContracts.API.V1.Projects.Keys`

- `list(projectId:_:)`: `GET /v1/projects/{projectId}/keys`
- `create(projectId:_:)`: `POST /v1/projects/{projectId}/keys`
- `get(projectId:keyId:)`: `GET /v1/projects/{projectId}/keys/{keyId}`
- `delete(projectId:keyId:)`: `DELETE /v1/projects/{projectId}/keys/{keyId}`

### `DeepgramContracts.API.V1.Projects.Leave`

- `delete(projectId:)`: `DELETE /v1/projects/{projectId}/leave`

### `DeepgramContracts.API.V1.Projects.Members`

- `list(projectId:)`: `GET /v1/projects/{projectId}/members`
- `delete(projectId:memberId:)`: `DELETE /v1/projects/{projectId}/members/{memberId}`

### `DeepgramContracts.API.V1.Projects.Members.Scopes`

- `list(projectId:memberId:)`: `GET /v1/projects/{projectId}/members/{memberId}/scopes`
- `update(projectId:memberId:_:)`: `PUT /v1/projects/{projectId}/members/{memberId}/scopes`

### `DeepgramContracts.API.V1.Projects.Models`

- `list(projectId:_:)`: `GET /v1/projects/{projectId}/models`
- `get(projectId:modelId:)`: `GET /v1/projects/{projectId}/models/{modelId}`

### `DeepgramContracts.API.V1.Projects.Purchases`

- `list(projectId:_:)`: `GET /v1/projects/{projectId}/purchases`

### `DeepgramContracts.API.V1.Projects.Requests`

- `list(projectId:_:)`: `GET /v1/projects/{projectId}/requests`
- `get(projectId:requestId:)`: `GET /v1/projects/{projectId}/requests/{requestId}`

### `DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials`

- `list(projectId:)`: `GET /v1/projects/{projectId}/self-hosted/distribution/credentials`
- `create(projectId:_:_:)`: `POST /v1/projects/{projectId}/self-hosted/distribution/credentials`
- `get(projectId:distributionCredentialsId:)`: `GET /v1/projects/{projectId}/self-hosted/distribution/credentials/{distributionCredentialsId}`
- `delete(projectId:distributionCredentialsId:)`: `DELETE /v1/projects/{projectId}/self-hosted/distribution/credentials/{distributionCredentialsId}`

### `DeepgramContracts.API.V1.Projects.Usage`

- `get(projectId:_:)`: `GET /v1/projects/{projectId}/usage`

### `DeepgramContracts.API.V1.Projects.Usage.Breakdown`

- `get(projectId:_:)`: `GET /v1/projects/{projectId}/usage/breakdown`

### `DeepgramContracts.API.V1.Projects.Usage.Fields`

- `list(projectId:_:)`: `GET /v1/projects/{projectId}/usage/fields`

### `DeepgramContracts.API.V1.Read`

- `analyze(_:_:)`: `POST /v1/read`

### `DeepgramContracts.API.V1.Speak`

- `generate(_:_:)`: `POST /v1/speak`

### `DeepgramContracts.API.V2.Speak`

- `generate(_:_:)`: `POST /v2/speak`

## Laws

- `Deepgram.API.Laws.reads(_:)`

## Left out

- The streaming WebSocket APIs (live transcription, streaming speech and the voice agent): Deepgram describes them in `asyncapi.yml`, not in the description this package is generated from.
- A callback to `POST /v2/speak` is answered with JSON, which the call gives as bytes.

## Notice

`Tests/Fixtures/openapi.yml` is the [description of the Deepgram API by Deepgram](https://github.com/deepgram/deepgram-api-specs/blob/f7d4218e6156ba0675e36f74d708bc5c143fa9fa/openapi.yml), copied unchanged and licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The generated code under `Sources` is adapted from it and stays under that licence's conditions: name Deepgram, link the source and the licence, and say what was changed. It was changed in this way: speech calls give the audio's bytes, a file can be sent to `/v1/listen` as its bytes, and some calls, path steps and types have other names. `Tests/Fixtures/NOTICE.md` lists each change. The licences of this package cover only what we add. This package is independent of Deepgram, which neither makes nor endorses it.
