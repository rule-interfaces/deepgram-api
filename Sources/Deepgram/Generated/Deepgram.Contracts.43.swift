public import Byte
public import Deepgram_Types

extension Deepgram.Path.V1 {
    public struct Listen: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1 {
    public var listen: Deepgram.Path.V1.Listen { .init(contract: contract) }
}

extension Deepgram.Path.V1.Listen {
    public func transcribeURL(
        _ query: DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery,
        _ request: DeepgramContracts.API.V1.Listen.Request.TranscribeURL
    ) async throws(Deepgram.Failure) -> Deepgram.TranscriptionResponse {
        try await self.contract.v1.listen.transcribeURL(query, request)
    }

    public func transcribeFile(_ query: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery, _ request: [Byte]) async throws(Deepgram.Failure) -> Deepgram.TranscriptionResponse {
        try await self.contract.v1.listen.transcribeFile(query, request)
    }
}
