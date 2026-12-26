public import Deepgram_Types

extension Deepgram.Path.V1 {
    public struct Agent: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1 {
    public var agent: Deepgram.Path.V1.Agent { .init(contract: contract) }
}
