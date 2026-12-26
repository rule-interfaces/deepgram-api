public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Balance: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
        package let balanceId: String
    }
}

extension Deepgram.Path.V1.Project {
    public func balance(_ balanceId: String) -> Deepgram.Path.V1.Project.Balance { .init(contract: contract, projectId: projectId, balanceId: balanceId) }
}

extension Deepgram.Path.V1.Project.Balance {
    public func get() async throws(Deepgram.Failure) -> Deepgram.GetProjectBalanceV1Response { try await self.contract.v1.projects.balances.get(projectId: self.projectId, balanceId: self.balanceId) }
}
