public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Request: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
        package let requestId: String
    }
}

extension Deepgram.Path.V1.Project {
    public func request(_ requestId: String) -> Deepgram.Path.V1.Project.Request { .init(contract: contract, projectId: projectId, requestId: requestId) }
}

extension Deepgram.Path.V1.Project.Request {
    public func get() async throws(Deepgram.Failure) -> Deepgram.GetProjectRequestV1Response { try await self.contract.v1.projects.requests.get(projectId: self.projectId, requestId: self.requestId) }
}
