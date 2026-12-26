public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Invite: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
        package let email: String
    }
}

extension Deepgram.Path.V1.Project {
    public func invite(_ email: String) -> Deepgram.Path.V1.Project.Invite { .init(contract: contract, projectId: projectId, email: email) }
}

extension Deepgram.Path.V1.Project.Invite {
    public func delete() async throws(Deepgram.Failure) -> Deepgram.DeleteProjectInviteV1Response { try await self.contract.v1.projects.invites.delete(projectId: self.projectId, email: self.email) }
}
