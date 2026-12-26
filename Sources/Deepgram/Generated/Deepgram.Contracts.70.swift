public import Deepgram_Types
public import JSON

extension Deepgram.Path.V1.Project {
    public struct Agent: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
        package let agentId: String
    }
}

extension Deepgram.Path.V1.Project {
    public func agent(_ agentId: String) -> Deepgram.Path.V1.Project.Agent { .init(contract: contract, projectId: projectId, agentId: agentId) }
}

extension Deepgram.Path.V1.Project.Agent {
    public func get() async throws(Deepgram.Failure) -> Deepgram.AgentConfigurationV1 { try await self.contract.v1.projects.agents.get(projectId: self.projectId, agentId: self.agentId) }

    public func update(metadata: [String: String]) async throws(Deepgram.Failure) -> Deepgram.AgentConfigurationV1 {
        try await self.contract.v1.projects.agents.update(projectId: self.projectId, agentId: self.agentId, DeepgramContracts.API.V1.Projects.Agents.Request.Update(metadata: metadata))
    }

    public func delete() async throws(Deepgram.Failure) -> JSON { try await self.contract.v1.projects.agents.delete(projectId: self.projectId, agentId: self.agentId) }
}
