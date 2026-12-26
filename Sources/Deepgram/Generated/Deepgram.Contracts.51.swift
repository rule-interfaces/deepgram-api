public import Deepgram_Types
public import JSON

extension Deepgram.Path.V1.Project {
    public struct AgentVariables: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project {
    public var agentVariables: Deepgram.Path.V1.Project.AgentVariables { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.AgentVariables {
    public func list() async throws(Deepgram.Failure) -> Deepgram.ListAgentVariablesV1Response { try await self.contract.v1.projects.agentVariables.list(projectId: self.projectId) }

    public func create(key: String, value: JSON, apiVersion: Int64? = nil) async throws(Deepgram.Failure) -> Deepgram.AgentVariableV1 {
        try await self.contract.v1.projects.agentVariables.create(
            projectId: self.projectId,
            DeepgramContracts.API.V1.Projects.AgentVariables.Request.Create(key: key, value: value, apiVersion: apiVersion)
        )
    }
}
