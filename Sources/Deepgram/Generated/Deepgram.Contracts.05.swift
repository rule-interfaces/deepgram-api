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
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(Deepgram.Failure) -> Deepgram.ListAgentConfigurationsV1Response
            func create(projectId: String, _ request: DeepgramContracts.API.V1.Projects.Agents.Request.Create) async throws(Deepgram.Failure) -> Deepgram.CreateAgentConfigurationV1Response
            func get(projectId: String, agentId: String) async throws(Deepgram.Failure) -> Deepgram.AgentConfigurationV1
            func update(projectId: String, agentId: String, _ request: DeepgramContracts.API.V1.Projects.Agents.Request.Update) async throws(Deepgram.Failure) -> Deepgram.AgentConfigurationV1
            func delete(projectId: String, agentId: String) async throws(Deepgram.Failure) -> JSON
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Agents: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Agents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "agents"
    }
}

extension DeepgramContracts.API.V1.Projects.Agents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "agents"
        HTTP.Body.json(DeepgramContracts.API.V1.Projects.Agents.Request.Create.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Agents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "agents"
        \.agentId
    }
}

extension DeepgramContracts.API.V1.Projects.Agents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.projectId
        "agents"
        \.agentId
        HTTP.Body.json(DeepgramContracts.API.V1.Projects.Agents.Request.Update.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Agents.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "agents"
        \.agentId
    }
}

extension DeepgramContracts.API.V1.Projects.Agents {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: String
        public var metadata: [String: String]?
        public var apiVersion: Int64?

        public init(config: String, metadata: [String: String]? = nil, apiVersion: Int64? = nil) {
            self.config = config
            self.metadata = metadata
            self.apiVersion = apiVersion
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]

        public init(metadata: [String: String]) {
            self.metadata = metadata
        }
    }
}
