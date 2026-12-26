public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedSentimentsSegmentsItems: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var startWord: Double?
        public var endWord: Double?
        public var sentiment: String?
        public var sentimentScore: Double?

        public init(text: String? = nil, startWord: Double? = nil, endWord: Double? = nil, sentiment: String? = nil, sentimentScore: Double? = nil) {
            self.text = text
            self.startWord = startWord
            self.endWord = endWord
            self.sentiment = sentiment
            self.sentimentScore = sentimentScore
        }
    }
}
