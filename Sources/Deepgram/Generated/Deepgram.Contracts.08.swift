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
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: DeepgramContracts.API.V1.Projects.Models.Request.ListQuery) async throws(Deepgram.Failure) -> Deepgram.ListModelsV1Response
            func get(projectId: String, modelId: String) async throws(Deepgram.Failure) -> Deepgram.Model
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Models: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "models"
        HTTP.Query.form(DeepgramContracts.API.V1.Projects.Models.Request.ListQuery.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "models"
        \.modelId
    }
}

extension DeepgramContracts.API.V1.Projects.Models {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeOutdated: Bool?

        public init(includeOutdated: Bool? = nil) {
            self.includeOutdated = includeOutdated
        }
    }
}
