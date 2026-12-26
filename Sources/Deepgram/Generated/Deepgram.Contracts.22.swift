import Coder_Macros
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

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(Deepgram.Failure) -> Deepgram.ListProjectDistributionCredentialsV1Response
            func create(
                projectId: String,
                _ query: DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery,
                _ request: DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.Create
            ) async throws(Deepgram.Failure) -> Deepgram.CreateProjectDistributionCredentialsV1Response
            func get(projectId: String, distributionCredentialsId: String) async throws(Deepgram.Failure) -> Deepgram.GetProjectDistributionCredentialsV1Response
            func delete(projectId: String, distributionCredentialsId: String) async throws(Deepgram.Failure) -> Deepgram.GetProjectDistributionCredentialsV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "self-hosted/distribution/credentials"
    }
}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "self-hosted/distribution/credentials"
        HTTP.Query.form(DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery.self)
        HTTP.Body.json(DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.Create.self)
    }
}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "self-hosted/distribution/credentials"
        \.distributionCredentialsId
    }
}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "self-hosted/distribution/credentials"
        \.distributionCredentialsId
    }
}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Absent(DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery.Provider.quay)
        public let provider: DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery.Provider
        public var scopes: [DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery.Scopes]?

        public init(scopes: [DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery.Scopes]? = nil) {
            self.scopes = scopes
            self.provider = .quay
        }

        private init(
            provider: DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery.Provider,
            scopes: [DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery.Scopes]?
        ) {
            self.provider = provider
            self.scopes = scopes
        }
    }
}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }
}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery.Scopes {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery.Provider {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery {
    public enum Scopes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case selfHostedProducts = "self-hosted:products"
        case selfHostedProductApi = "self-hosted:product:api"
        case selfHostedProductEngine = "self-hosted:product:engine"
        case selfHostedProductLicenseProxy = "self-hosted:product:license-proxy"
        case selfHostedProductDgtools = "self-hosted:product:dgtools"
        case selfHostedProductBilling = "self-hosted:product:billing"
        case selfHostedProductHotpepper = "self-hosted:product:hotpepper"
        case selfHostedProductMetricsServer = "self-hosted:product:metrics-server"
    }
}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Request.CreateQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case quay
    }
}
