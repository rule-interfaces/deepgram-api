public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Members: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project {
    public var members: Deepgram.Path.V1.Project.Members { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.Members {
    public func list() async throws(Deepgram.Failure) -> Deepgram.ListProjectMembersV1Response { try await self.contract.v1.projects.members.list(projectId: self.projectId) }
}
