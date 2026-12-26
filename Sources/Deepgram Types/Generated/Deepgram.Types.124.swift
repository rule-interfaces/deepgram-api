public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedSentimentsAverage: Hashable, Sendable, JSON.Coded {
        public var sentiment: String?
        public var sentimentScore: Double?

        public init(sentiment: String? = nil, sentimentScore: Double? = nil) {
            self.sentiment = sentiment
            self.sentimentScore = sentimentScore
        }
    }
}
