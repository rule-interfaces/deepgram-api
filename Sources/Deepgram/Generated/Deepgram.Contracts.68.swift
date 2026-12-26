public import Deepgram_Types

extension Deepgram.Path.V1.Project.SelfHosted.Distribution {
    public struct Credentials: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project.SelfHosted.Distribution {
    public var credentials: Deepgram.Path.V1.Project.SelfHosted.Distribution.Credentials { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.SelfHosted.Distribution.Credentials {
    public func list() async throws(Deepgram.Failure) -> Deepgram.ListProjectDistributionCredentialsV1Response {
        try await self.contract.v1.projects.selfHosted.distribution.credentials.list(projectId: self.projectId)
    }

    public func create(
        _ query: DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery,
        _ request: DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.Create
    ) async throws(Deepgram.Failure) -> Deepgram.CreateProjectDistributionCredentialsV1Response {
        try await self.contract.v1.projects.selfHosted.distribution.credentials.create(projectId: self.projectId, query, request)
    }
}
