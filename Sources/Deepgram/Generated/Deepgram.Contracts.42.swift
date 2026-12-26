public import Deepgram_Types

extension Deepgram.Path.V1 {
    public struct Projects: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1 {
    public var projects: Deepgram.Path.V1.Projects { .init(contract: contract) }
}

extension Deepgram.Path.V1.Projects {
    public func list() async throws(Deepgram.Failure) -> Deepgram.ListProjectsV1Response { try await self.contract.v1.projects.list() }
}
