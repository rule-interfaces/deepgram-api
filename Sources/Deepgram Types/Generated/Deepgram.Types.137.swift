public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsChannelsItemsAlternativesItemsParagraphsParagraphsItems: Hashable, Sendable, JSON.Coded {
        public var sentences: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsParagraphsParagraphsItemsSentencesItems]?
        public var speaker: Int64?
        public var numWords: Int64?
        public var start: String?
        public var end: String?

        public init(
            sentences: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsParagraphsParagraphsItemsSentencesItems]? = nil,
            speaker: Int64? = nil,
            numWords: Int64? = nil,
            start: String? = nil,
            end: String? = nil
        ) {
            self.sentences = sentences
            self.speaker = speaker
            self.numWords = numWords
            self.start = start
            self.end = end
        }
    }
}
