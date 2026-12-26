public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Invites: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project {
    public var invites: Deepgram.Path.V1.Project.Invites { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.Invites {
    public func list() async throws(Deepgram.Failure) -> Deepgram.ListProjectInvitesV1Response { try await self.contract.v1.projects.invites.list(projectId: self.projectId) }

    public func create(email: String, scope: String) async throws(Deepgram.Failure) -> Deepgram.CreateProjectInviteV1Response {
        try await self.contract.v1.projects.invites.create(projectId: self.projectId, DeepgramContracts.API.V1.Projects.Invites.Request.Create(email: email, scope: scope))
    }
}
