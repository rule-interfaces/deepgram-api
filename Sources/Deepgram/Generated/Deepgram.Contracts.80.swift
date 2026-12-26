public import Deepgram_Types

extension Deepgram.Path {
    public struct V2: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path {
    public var v2: Deepgram.Path.V2 { .init(contract: contract) }
}
