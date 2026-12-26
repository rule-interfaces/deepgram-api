public import Deepgram_Types
public import JSON

extension Deepgram.Path.V1.Project {
    public struct Variable: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
        package let variableId: String
    }
}

extension Deepgram.Path.V1.Project {
    public func variable(_ variableId: String) -> Deepgram.Path.V1.Project.Variable { .init(contract: contract, projectId: projectId, variableId: variableId) }
}

extension Deepgram.Path.V1.Project.Variable {
    public func get() async throws(Deepgram.Failure) -> Deepgram.AgentVariableV1 { try await self.contract.v1.projects.agentVariables.get(projectId: self.projectId, variableId: self.variableId) }

    public func update(value: JSON) async throws(Deepgram.Failure) -> Deepgram.AgentVariableV1 {
        try await self.contract.v1.projects.agentVariables.update(projectId: self.projectId, variableId: self.variableId, DeepgramContracts.API.V1.Projects.AgentVariables.Request.Update(value: value))
    }

    public func delete() async throws(Deepgram.Failure) -> JSON { try await self.contract.v1.projects.agentVariables.delete(projectId: self.projectId, variableId: self.variableId) }
}
