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
import JSON
import JSON_IETF_RFC_3339

extension DeepgramContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Requests: Requests.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery) async throws(Deepgram.Failure) -> Deepgram.ListProjectRequestsV1Response
            func get(projectId: String, requestId: String) async throws(Deepgram.Failure) -> Deepgram.GetProjectRequestV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Requests: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Requests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "requests"
        HTTP.Query.form(DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Requests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "requests"
        \.requestId
    }
}

extension DeepgramContracts.API.V1.Projects.Requests {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.Requests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Double?
        public var page: Double?
        public var accessor: String?
        public var requestId: String?
        public var deployment: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Deployment?
        public var endpoint: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Endpoint?
        public var method: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Method?
        public var status: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Status?

        public init(
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Double? = nil,
            page: Double? = nil,
            accessor: String? = nil,
            requestId: String? = nil,
            deployment: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Deployment? = nil,
            endpoint: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Endpoint? = nil,
            method: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Method? = nil,
            status: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Status? = nil
        ) {
            self.start = start
            self.end = end
            self.limit = limit
            self.page = page
            self.accessor = accessor
            self.requestId = requestId
            self.deployment = deployment
            self.endpoint = endpoint
            self.method = method
            self.status = status
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Deployment {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Endpoint {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Method {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery {
    public enum Deployment: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hosted
        case beta
        case selfHosted = "self-hosted"
    }
}

extension DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery {
    public enum Endpoint: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case listen
        case read
        case speak
        case agent
    }
}

extension DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery {
    public enum Method: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sync
        case async
        case streaming
    }
}

extension DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case succeeded
        case failed
    }
}
