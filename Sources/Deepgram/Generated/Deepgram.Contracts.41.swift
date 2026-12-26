public import Deepgram_Types

extension Deepgram.Path.V1.Agent.Settings.Think {
    public struct Models: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1.Agent.Settings.Think {
    public var models: Deepgram.Path.V1.Agent.Settings.Think.Models { .init(contract: contract) }
}

extension Deepgram.Path.V1.Agent.Settings.Think.Models {
    public func list() async throws(Deepgram.Failure) -> Deepgram.AgentThinkModelsV1Response { try await self.contract.v1.agent.settings.think.models.list() }
}
