public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Leave: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project {
    public var leave: Deepgram.Path.V1.Project.Leave { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.Leave {
    public func delete() async throws(Deepgram.Failure) -> Deepgram.LeaveProjectV1Response { try await self.contract.v1.projects.leave.delete(projectId: self.projectId) }
}
