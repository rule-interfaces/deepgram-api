public import Deepgram_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DeepgramContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Purchases: Purchases.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: DeepgramContracts.API.V1.Projects.Purchases.Request.ListQuery) async throws(Deepgram.Failure) -> Deepgram.ListProjectPurchasesV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Purchases: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Purchases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "purchases"
        HTTP.Query.form(DeepgramContracts.API.V1.Projects.Purchases.Request.ListQuery.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Purchases {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.Purchases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?

        public init(limit: Double? = nil) {
            self.limit = limit
        }
    }
}
