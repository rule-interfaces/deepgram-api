public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedTopicsSegmentsItemsTopicsItems: Hashable, Sendable, JSON.Coded {
        public var topic: String?
        public var confidenceScore: String?

        public init(topic: String? = nil, confidenceScore: String? = nil) {
            self.topic = topic
            self.confidenceScore = confidenceScore
        }
    }
}
