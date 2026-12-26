public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadV1ResponseResults: Hashable, Sendable, JSON.Coded {
        public var summary: Deepgram.ReadV1ResponseResultsSummary?
        public var topics: Deepgram.SharedTopics?
        public var intents: Deepgram.SharedIntents?
        public var sentiments: Deepgram.SharedSentiments?

        public init(summary: Deepgram.ReadV1ResponseResultsSummary? = nil, topics: Deepgram.SharedTopics? = nil, intents: Deepgram.SharedIntents? = nil, sentiments: Deepgram.SharedSentiments? = nil) {
            self.summary = summary
            self.topics = topics
            self.intents = intents
            self.sentiments = sentiments
        }
    }
}
