public import Coder
public import Deepgram_Types
public import IETF_RFC_3339

extension Deepgram.Path.V1.Project {
    public struct Keys: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project {
    public var keys: Deepgram.Path.V1.Project.Keys { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.Keys {
    public func list(status: DeepgramContracts.API.V1.Projects.Keys.Request.ListQuery.Status? = nil) async throws(Deepgram.Failure) -> Deepgram.ListProjectKeysV1Response {
        try await self.contract.v1.projects.keys.list(projectId: self.projectId, DeepgramContracts.API.V1.Projects.Keys.Request.ListQuery(status: status))
    }

    public func create(
        comment: String,
        scopes: [String],
        tags: [String]? = nil,
        expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeToLiveInSeconds: Double? = nil
    ) async throws(Deepgram.Failure) -> Deepgram.CreateKeyV1Response {
        try await self.contract.v1.projects.keys.create(
            projectId: self.projectId,
            DeepgramContracts.API.V1.Projects.Keys.Request.Create(comment: comment, scopes: scopes, tags: tags, expirationDate: expirationDate, timeToLiveInSeconds: timeToLiveInSeconds)
        )
    }
}
