public import Deepgram_Types

extension Deepgram.Path.V1 {
    public struct Project: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1 {
    public func project(_ projectId: String) -> Deepgram.Path.V1.Project { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project {
    public func get(limit: Double? = nil, page: Double? = nil) async throws(Deepgram.Failure) -> Deepgram.GetProjectV1Response {
        try await self.contract.v1.projects.get(projectId: self.projectId, DeepgramContracts.API.V1.Projects.Request.GetQuery(limit: limit, page: page))
    }

    public func update(name: String? = nil) async throws(Deepgram.Failure) -> Deepgram.UpdateProjectV1Response {
        try await self.contract.v1.projects.update(projectId: self.projectId, DeepgramContracts.API.V1.Projects.Request.Update(name: name))
    }

    public func delete() async throws(Deepgram.Failure) -> Deepgram.DeleteProjectV1Response { try await self.contract.v1.projects.delete(projectId: self.projectId) }
}
