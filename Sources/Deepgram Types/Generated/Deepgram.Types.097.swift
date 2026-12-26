public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBreakdownV1ResponseResultsItemsGrouping: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var accessor: String?
        public var deployment: String?
        public var lineItem: String?
        public var tags: [String]?

        public init(
            start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            accessor: String? = nil,
            deployment: String? = nil,
            lineItem: String? = nil,
            tags: [String]? = nil
        ) {
            self.start = start
            self.end = end
            self.accessor = accessor
            self.deployment = deployment
            self.lineItem = lineItem
            self.tags = tags
        }
    }
}
