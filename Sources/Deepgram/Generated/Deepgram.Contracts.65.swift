public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Purchases: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project {
    public var purchases: Deepgram.Path.V1.Project.Purchases { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.Purchases {
    public func list(limit: Double? = nil) async throws(Deepgram.Failure) -> Deepgram.ListProjectPurchasesV1Response {
        try await self.contract.v1.projects.purchases.list(projectId: self.projectId, DeepgramContracts.API.V1.Projects.Purchases.Request.ListQuery(limit: limit))
    }
}
