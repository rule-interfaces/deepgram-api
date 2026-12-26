public import Deepgram_Types

extension Deepgram.Path {
    public struct V1: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path {
    public var v1: Deepgram.Path.V1 { .init(contract: contract) }
}
