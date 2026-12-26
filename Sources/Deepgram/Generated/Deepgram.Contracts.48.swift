public import Deepgram_Types

extension Deepgram.Path.V1.Auth {
    public struct Grant: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1.Auth {
    public var grant: Deepgram.Path.V1.Auth.Grant { .init(contract: contract) }
}

extension Deepgram.Path.V1.Auth.Grant {
    public func create(ttlSeconds: Double? = nil) async throws(Deepgram.Failure) -> Deepgram.GrantV1Response {
        try await self.contract.v1.auth.grant.create(DeepgramContracts.API.V1.Auth.Grant.Request.Create(ttlSeconds: ttlSeconds))
    }
}
