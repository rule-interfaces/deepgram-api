public import Deepgram_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DeepgramContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var agents: DeepgramContracts.API.V1.Projects.Agents { get }
            var agentVariables: DeepgramContracts.API.V1.Projects.AgentVariables { get }
            var leave: DeepgramContracts.API.V1.Projects.Leave { get }
            var models: DeepgramContracts.API.V1.Projects.Models { get }
            var keys: DeepgramContracts.API.V1.Projects.Keys { get }
            var members: DeepgramContracts.API.V1.Projects.Members { get }
            var invites: DeepgramContracts.API.V1.Projects.Invites { get }
            var requests: DeepgramContracts.API.V1.Projects.Requests { get }
            var usage: DeepgramContracts.API.V1.Projects.Usage { get }
            var balances: DeepgramContracts.API.V1.Projects.Balances { get }
            var billing: DeepgramContracts.API.V1.Projects.Billing { get }
            var purchases: DeepgramContracts.API.V1.Projects.Purchases { get }
            var selfHosted: DeepgramContracts.API.V1.Projects.SelfHosted { get }
            func list() async throws(Deepgram.Failure) -> Deepgram.ListProjectsV1Response
            func get(projectId: String, _ query: DeepgramContracts.API.V1.Projects.Request.GetQuery) async throws(Deepgram.Failure) -> Deepgram.GetProjectV1Response
            func update(projectId: String, _ request: DeepgramContracts.API.V1.Projects.Request.Update) async throws(Deepgram.Failure) -> Deepgram.UpdateProjectV1Response
            func delete(projectId: String) async throws(Deepgram.Failure) -> Deepgram.DeleteProjectV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
    }
}

extension DeepgramContracts.API.V1.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        HTTP.Query.form(DeepgramContracts.API.V1.Projects.Request.GetQuery.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        HTTP.Body.json(DeepgramContracts.API.V1.Projects.Request.Update.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
    }
}

extension DeepgramContracts.API.V1.Projects {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var page: Double?

        public init(limit: Double? = nil, page: Double? = nil) {
            self.limit = limit
            self.page = page
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
