public import Deepgram_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DeepgramContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentVariables: AgentVariables.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(Deepgram.Failure) -> Deepgram.ListAgentVariablesV1Response
            func create(projectId: String, _ request: DeepgramContracts.API.V1.Projects.AgentVariables.Request.Create) async throws(Deepgram.Failure) -> Deepgram.AgentVariableV1
            func get(projectId: String, variableId: String) async throws(Deepgram.Failure) -> Deepgram.AgentVariableV1
            func update(projectId: String, variableId: String, _ request: DeepgramContracts.API.V1.Projects.AgentVariables.Request.Update) async throws(Deepgram.Failure) -> Deepgram.AgentVariableV1
            func delete(projectId: String, variableId: String) async throws(Deepgram.Failure) -> JSON
        }
    }
}

extension DeepgramContracts.API.V1.Projects.AgentVariables: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.AgentVariables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "agent-variables"
    }
}

extension DeepgramContracts.API.V1.Projects.AgentVariables.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "agent-variables"
        HTTP.Body.json(DeepgramContracts.API.V1.Projects.AgentVariables.Request.Create.self)
    }
}

extension DeepgramContracts.API.V1.Projects.AgentVariables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "agent-variables"
        \.variableId
    }
}

extension DeepgramContracts.API.V1.Projects.AgentVariables.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "agent-variables"
        \.variableId
        HTTP.Body.json(DeepgramContracts.API.V1.Projects.AgentVariables.Request.Update.self)
    }
}

extension DeepgramContracts.API.V1.Projects.AgentVariables.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "agent-variables"
        \.variableId
    }
}

extension DeepgramContracts.API.V1.Projects.AgentVariables {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.AgentVariables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: JSON
        public var apiVersion: Int64?

        public init(key: String, value: JSON, apiVersion: Int64? = nil) {
            self.key = key
            self.value = value
            self.apiVersion = apiVersion
        }
    }
}

extension DeepgramContracts.API.V1.Projects.AgentVariables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: JSON

        public init(value: JSON) {
            self.value = value
        }
    }
}
