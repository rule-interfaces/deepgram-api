public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResults: Hashable, Sendable, JSON.Coded {
        public var channels: [Deepgram.ListenV1ResponseResultsChannelsItems]
        public var utterances: [Deepgram.ListenV1ResponseResultsUtterancesItems]?
        public var summary: Deepgram.ListenV1ResponseResultsSummary?
        public var topics: Deepgram.SharedTopics?
        public var intents: Deepgram.SharedIntents?
        public var sentiments: Deepgram.SharedSentiments?

        public init(
            channels: [Deepgram.ListenV1ResponseResultsChannelsItems],
            utterances: [Deepgram.ListenV1ResponseResultsUtterancesItems]? = nil,
            summary: Deepgram.ListenV1ResponseResultsSummary? = nil,
            topics: Deepgram.SharedTopics? = nil,
            intents: Deepgram.SharedIntents? = nil,
            sentiments: Deepgram.SharedSentiments? = nil
        ) {
            self.channels = channels
            self.utterances = utterances
            self.summary = summary
            self.topics = topics
            self.intents = intents
            self.sentiments = sentiments
        }
    }
}
