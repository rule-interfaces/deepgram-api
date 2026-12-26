public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsChannelsItemsAlternativesItems: Hashable, Sendable, JSON.Coded {
        public var transcript: String?
        public var confidence: String?
        public var languages: [String]?
        public var languagesHinted: [String]?
        public var words: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsWordsItems]?
        public var paragraphs: Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsParagraphs?
        public var entities: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsEntitiesItems]?
        public var summaries: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsSummariesItems]?
        public var topics: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsTopicsItems]?

        public init(
            transcript: String? = nil,
            confidence: String? = nil,
            languages: [String]? = nil,
            languagesHinted: [String]? = nil,
            words: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsWordsItems]? = nil,
            paragraphs: Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsParagraphs? = nil,
            entities: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsEntitiesItems]? = nil,
            summaries: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsSummariesItems]? = nil,
            topics: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsTopicsItems]? = nil
        ) {
            self.transcript = transcript
            self.confidence = confidence
            self.languages = languages
            self.languagesHinted = languagesHinted
            self.words = words
            self.paragraphs = paragraphs
            self.entities = entities
            self.summaries = summaries
            self.topics = topics
        }
    }
}
