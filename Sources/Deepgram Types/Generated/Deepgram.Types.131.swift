public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsChannelsItemsSearchItemsHitsItems: Hashable, Sendable, JSON.Coded {
        public var confidence: String?
        public var start: String?
        public var end: String?
        public var snippet: String?

        public init(confidence: String? = nil, start: String? = nil, end: String? = nil, snippet: String? = nil) {
            self.confidence = confidence
            self.start = start
            self.end = end
            self.snippet = snippet
        }
    }
}
