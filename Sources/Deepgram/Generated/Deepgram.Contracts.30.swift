public import Deepgram_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DeepgramContracts.API.V1.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grant: Grant.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DeepgramContracts.API.V1.Auth.Grant.Request.Create) async throws(Deepgram.Failure) -> Deepgram.GrantV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Auth.Grant: HTTP.Interface {}

extension DeepgramContracts.API.V1.Auth.Grant.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/auth/grant"
        HTTP.Body.json(DeepgramContracts.API.V1.Auth.Grant.Request.Create.self)
    }
}

extension DeepgramContracts.API.V1.Auth.Grant {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Auth.Grant.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ttlSeconds: Double?

        public init(ttlSeconds: Double? = nil) {
            self.ttlSeconds = ttlSeconds
        }
    }
}
