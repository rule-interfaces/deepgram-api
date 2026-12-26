public import Deepgram_Types

extension Deepgram.Path.V1.Project.Member {
    public struct Scopes: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
        package let memberId: String
    }
}

extension Deepgram.Path.V1.Project.Member {
    public var scopes: Deepgram.Path.V1.Project.Member.Scopes { .init(contract: contract, projectId: projectId, memberId: memberId) }
}

extension Deepgram.Path.V1.Project.Member.Scopes {
    public func list() async throws(Deepgram.Failure) -> Deepgram.ListProjectMemberScopesV1Response {
        try await self.contract.v1.projects.members.scopes.list(projectId: self.projectId, memberId: self.memberId)
    }

    public func update(scope: String) async throws(Deepgram.Failure) -> Deepgram.UpdateProjectMemberScopesV1Response {
        try await self.contract.v1.projects.members.scopes.update(projectId: self.projectId, memberId: self.memberId, DeepgramContracts.API.V1.Projects.Members.Scopes.Request.Update(scope: scope))
    }
}
