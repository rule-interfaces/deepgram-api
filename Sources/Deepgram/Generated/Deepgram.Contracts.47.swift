public import Deepgram_Types

extension Deepgram.Path.V1 {
    public struct Auth: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1 {
    public var auth: Deepgram.Path.V1.Auth { .init(contract: contract) }
}
