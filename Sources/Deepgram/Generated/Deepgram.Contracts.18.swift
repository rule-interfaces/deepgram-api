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

extension DeepgramContracts.API.V1.Projects.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Breakdown: Breakdown.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String, _ query: DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery) async throws(Deepgram.Failure) -> Deepgram.BillingBreakdownV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Billing.Breakdown: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Billing.Breakdown.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "billing/breakdown"
        HTTP.Query.form(DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Billing.Breakdown {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var accessor: String?
        public var deployment: DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery.Deployment?
        public var tag: String?
        public var lineItem: String?
        public var grouping: [DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery.Grouping]?

        public init(
            start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            accessor: String? = nil,
            deployment: DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery.Deployment? = nil,
            tag: String? = nil,
            lineItem: String? = nil,
            grouping: [DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery.Grouping]? = nil
        ) {
            self.start = start
            self.end = end
            self.accessor = accessor
            self.deployment = deployment
            self.tag = tag
            self.lineItem = lineItem
            self.grouping = grouping
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery.Deployment {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery.Grouping {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery {
    public enum Deployment: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hosted
        case beta
        case selfHosted = "self-hosted"
    }
}

extension DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery {
    public enum Grouping: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessor
        case deployment
        case lineItem = "line_item"
        case tags
    }
}
