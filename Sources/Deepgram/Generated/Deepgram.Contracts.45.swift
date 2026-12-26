public import Deepgram_Types

extension Deepgram.Path.V1 {
    public struct Read: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1 {
    public var read: Deepgram.Path.V1.Read { .init(contract: contract) }
}

extension Deepgram.Path.V1.Read {
    public func analyze(_ query: DeepgramContracts.API.V1.Read.Request.AnalyzeQuery, _ request: Deepgram.ReadV1Request) async throws(Deepgram.Failure) -> Deepgram.ReadV1Response {
        try await self.contract.v1.read.analyze(query, request)
    }
}
