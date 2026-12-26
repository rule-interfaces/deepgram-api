public import Byte
public import Deepgram_Types

extension Deepgram.Path.V2 {
    public struct Speak: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V2 {
    public var speak: Deepgram.Path.V2.Speak { .init(contract: contract) }
}

extension Deepgram.Path.V2.Speak {
    public func generate(_ query: DeepgramContracts.API.V2.Speak.Request.GenerateQuery, _ request: DeepgramContracts.API.V2.Speak.Request.Generate) async throws(Deepgram.Failure) -> [Byte] {
        try await self.contract.v2.speak.generate(query, request)
    }
}
