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

extension DeepgramContracts.API.V1.Projects.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: DeepgramContracts.API.V1.Projects.Usage.Fields.Request.ListQuery) async throws(Deepgram.Failure) -> Deepgram.UsageFieldsV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Usage.Fields: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Usage.Fields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "usage/fields"
        HTTP.Query.form(DeepgramContracts.API.V1.Projects.Usage.Fields.Request.ListQuery.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Usage.Fields {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.Usage.Fields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.start = start
            self.end = end
        }
    }
}
