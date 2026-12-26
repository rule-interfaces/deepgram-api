public import Deepgram_Types

extension Deepgram {
    public struct Path: Sendable {
        package let contract: DeepgramContracts.API

        public init(_ api: DeepgramContracts.API) { contract = api }
    }
}
