public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsChannelsItemsAlternativesItemsParagraphs: Hashable, Sendable, JSON.Coded {
        public var transcript: String?
        public var paragraphs: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsParagraphsParagraphsItems]?

        public init(transcript: String? = nil, paragraphs: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItemsParagraphsParagraphsItems]? = nil) {
            self.transcript = transcript
            self.paragraphs = paragraphs
        }
    }
}
