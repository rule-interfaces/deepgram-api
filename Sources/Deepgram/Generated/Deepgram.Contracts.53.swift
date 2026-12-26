public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Models: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project {
    public var models: Deepgram.Path.V1.Project.Models { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.Models {
    public func list(includeOutdated: Bool? = nil) async throws(Deepgram.Failure) -> Deepgram.ListModelsV1Response {
        try await self.contract.v1.projects.models.list(projectId: self.projectId, DeepgramContracts.API.V1.Projects.Models.Request.ListQuery(includeOutdated: includeOutdated))
    }
}
