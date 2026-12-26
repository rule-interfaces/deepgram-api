public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageBreakdownV1ResponseResultsItemsGrouping: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var accessor: String?
        public var endpoint: String?
        public var featureSet: String?
        public var models: [String]?
        public var method: String?
        public var tags: [String]?
        public var deployment: String?

        public init(
            start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            accessor: String? = nil,
            endpoint: String? = nil,
            featureSet: String? = nil,
            models: [String]? = nil,
            method: String? = nil,
            tags: [String]? = nil,
            deployment: String? = nil
        ) {
            self.start = start
            self.end = end
            self.accessor = accessor
            self.endpoint = endpoint
            self.featureSet = featureSet
            self.models = models
            self.method = method
            self.tags = tags
            self.deployment = deployment
        }
    }
}
