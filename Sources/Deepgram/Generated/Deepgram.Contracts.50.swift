public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Agents: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project {
    public var agents: Deepgram.Path.V1.Project.Agents { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.Agents {
    public func list() async throws(Deepgram.Failure) -> Deepgram.ListAgentConfigurationsV1Response { try await self.contract.v1.projects.agents.list(projectId: self.projectId) }

    public func create(config: String, metadata: [String: String]? = nil, apiVersion: Int64? = nil) async throws(Deepgram.Failure) -> Deepgram.CreateAgentConfigurationV1Response {
        try await self.contract.v1.projects.agents.create(
            projectId: self.projectId,
            DeepgramContracts.API.V1.Projects.Agents.Request.Create(config: config, metadata: metadata, apiVersion: apiVersion)
        )
    }
}
