public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBillingFieldsV1Response: Hashable, Sendable, JSON.Coded {
        public var accessors: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var deployments: [Deepgram.ListBillingFieldsV1Response.Deployments]?
        public var tags: [String]?
        public var lineItems: [String: String]?

        public init(
            accessors: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            deployments: [Deepgram.ListBillingFieldsV1Response.Deployments]? = nil,
            tags: [String]? = nil,
            lineItems: [String: String]? = nil
        ) {
            self.accessors = accessors
            self.deployments = deployments
            self.tags = tags
            self.lineItems = lineItems
        }
    }
}

extension Deepgram.ListBillingFieldsV1Response.Deployments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hosted": .hosted
            case "beta": .beta
            case "self-hosted": .selfHosted
            case "dedicated": .dedicated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hosted: "hosted"
        case .beta: "beta"
        case .selfHosted: "self-hosted"
        case .dedicated: "dedicated"
        case .other(let value): value
        }
    }
}

extension Deepgram.ListBillingFieldsV1Response {
    public enum Deployments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hosted
        case beta
        case selfHosted
        case dedicated
        case other(String)
    }
}
