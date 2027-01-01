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
        scopes: [DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery.Scopes]? = nil,
        comment: String? = nil
    ) async throws(Deepgram.Failure) -> Deepgram.CreateProjectDistributionCredentialsV1Response {
        try await self.contract.v1.projects.selfHosted.distribution.credentials.create(
            projectId: self.projectId,
            DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery(scopes: scopes),
            DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.Create(comment: comment)
        )
    }
}
