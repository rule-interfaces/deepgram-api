public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsChannelsItemsAlternativesItemsParagraphsParagraphsItemsSentencesItems: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var start: String?
        public var end: String?

        public init(text: String? = nil, start: String? = nil, end: String? = nil) {
            self.text = text
            self.start = start
            self.end = end
        }
    }
}
