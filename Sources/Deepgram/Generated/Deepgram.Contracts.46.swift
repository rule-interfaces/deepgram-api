public import Deepgram_Types

extension Deepgram.Path.V1 {
    public struct Models: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1 {
    public var models: Deepgram.Path.V1.Models { .init(contract: contract) }
}

extension Deepgram.Path.V1.Models {
    public func list(includeOutdated: Bool? = nil) async throws(Deepgram.Failure) -> Deepgram.ListModelsV1Response {
        try await self.contract.v1.models.list(DeepgramContracts.API.V1.Models.Request.ListQuery(includeOutdated: includeOutdated))
    }
}
