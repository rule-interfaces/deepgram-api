public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Model: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
        package let modelId: String
    }
}

extension Deepgram.Path.V1.Project {
    public func model(_ modelId: String) -> Deepgram.Path.V1.Project.Model { .init(contract: contract, projectId: projectId, modelId: modelId) }
}

extension Deepgram.Path.V1.Project.Model {
    public func get() async throws(Deepgram.Failure) -> Deepgram.Model { try await self.contract.v1.projects.models.get(projectId: self.projectId, modelId: self.modelId) }
}
