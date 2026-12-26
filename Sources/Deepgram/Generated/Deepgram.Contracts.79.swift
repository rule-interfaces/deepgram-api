public import Deepgram_Types

extension Deepgram.Path.V1 {
    public struct Model: Sendable {
        package let contract: DeepgramContracts.API
        package let modelId: String
    }
}

extension Deepgram.Path.V1 {
    public func model(_ modelId: String) -> Deepgram.Path.V1.Model { .init(contract: contract, modelId: modelId) }
}

extension Deepgram.Path.V1.Model {
    public func get() async throws(Deepgram.Failure) -> Deepgram.Model { try await self.contract.v1.models.get(modelId: self.modelId) }
}
