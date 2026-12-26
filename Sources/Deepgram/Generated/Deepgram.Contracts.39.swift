public import Deepgram_Types

extension Deepgram.Path.V1.Agent {
    public struct Settings: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1.Agent {
    public var settings: Deepgram.Path.V1.Agent.Settings { .init(contract: contract) }
}
