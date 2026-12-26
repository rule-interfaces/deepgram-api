public import Byte
public import Deepgram_Types

extension Deepgram.Path.V1 {
    public struct Speak: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1 {
    public var speak: Deepgram.Path.V1.Speak { .init(contract: contract) }
}

extension Deepgram.Path.V1.Speak {
    public func generate(_ query: DeepgramContracts.API.V1.Speak.Request.GenerateQuery, _ request: DeepgramContracts.API.V1.Speak.Request.Generate) async throws(Deepgram.Failure) -> [Byte] {
        try await self.contract.v1.speak.generate(query, request)
    }
}
