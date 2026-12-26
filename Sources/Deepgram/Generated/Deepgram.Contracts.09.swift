public import Coder
public import Deepgram_Types
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension DeepgramContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: DeepgramContracts.API.V1.Projects.Keys.Request.ListQuery) async throws(Deepgram.Failure) -> Deepgram.ListProjectKeysV1Response
            func create(projectId: String, _ request: DeepgramContracts.API.V1.Projects.Keys.Request.Create) async throws(Deepgram.Failure) -> Deepgram.CreateKeyV1Response
            func get(projectId: String, keyId: String) async throws(Deepgram.Failure) -> Deepgram.GetProjectKeyV1Response
            func delete(projectId: String, keyId: String) async throws(Deepgram.Failure) -> Deepgram.DeleteProjectKeyV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Keys: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "keys"
        HTTP.Query.form(DeepgramContracts.API.V1.Projects.Keys.Request.ListQuery.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "keys"
        HTTP.Body.json(DeepgramContracts.API.V1.Projects.Keys.Request.Create.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "keys"
        \.keyId
    }
}

extension DeepgramContracts.API.V1.Projects.Keys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "keys"
        \.keyId
    }
}

extension DeepgramContracts.API.V1.Projects.Keys {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: DeepgramContracts.API.V1.Projects.Keys.Request.ListQuery.Status?

        public init(status: DeepgramContracts.API.V1.Projects.Keys.Request.ListQuery.Status? = nil) {
            self.status = status
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var scopes: [String]
        public var tags: [String]?
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeToLiveInSeconds: Double?

        public init(comment: String, scopes: [String], tags: [String]? = nil, expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, timeToLiveInSeconds: Double? = nil) {
            self.comment = comment
            self.scopes = scopes
            self.tags = tags
            self.expirationDate = expirationDate
            self.timeToLiveInSeconds = timeToLiveInSeconds
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Keys.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.Keys.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
    }
}
