public import Deepgram_Types

extension Deepgram.Path.V1.Agent.Settings {
    public struct Think: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1.Agent.Settings {
    public var think: Deepgram.Path.V1.Agent.Settings.Think { .init(contract: contract) }
}
