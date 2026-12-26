public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Member: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
        package let memberId: String
    }
}

extension Deepgram.Path.V1.Project {
    public func member(_ memberId: String) -> Deepgram.Path.V1.Project.Member { .init(contract: contract, projectId: projectId, memberId: memberId) }
}

extension Deepgram.Path.V1.Project.Member {
    public func delete() async throws(Deepgram.Failure) -> Deepgram.DeleteProjectMemberV1Response {
        try await self.contract.v1.projects.members.delete(projectId: self.projectId, memberId: self.memberId)
    }
}
