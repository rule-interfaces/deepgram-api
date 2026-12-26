public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Balances: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project {
    public var balances: Deepgram.Path.V1.Project.Balances { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.Balances {
    public func list() async throws(Deepgram.Failure) -> Deepgram.ListProjectBalancesV1Response { try await self.contract.v1.projects.balances.list(projectId: self.projectId) }
}
