public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Key: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
        package let keyId: String
    }
}

extension Deepgram.Path.V1.Project {
    public func key(_ keyId: String) -> Deepgram.Path.V1.Project.Key { .init(contract: contract, projectId: projectId, keyId: keyId) }
}

extension Deepgram.Path.V1.Project.Key {
    public func get() async throws(Deepgram.Failure) -> Deepgram.GetProjectKeyV1Response { try await self.contract.v1.projects.keys.get(projectId: self.projectId, keyId: self.keyId) }

    public func delete() async throws(Deepgram.Failure) -> Deepgram.DeleteProjectKeyV1Response { try await self.contract.v1.projects.keys.delete(projectId: self.projectId, keyId: self.keyId) }
}
