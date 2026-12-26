public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsChannelsItemsAlternativesItemsSummariesItems: Hashable, Sendable, JSON.Coded {
        public var summary: String?
        public var startWord: String?
        public var endWord: String?

        public init(summary: String? = nil, startWord: String? = nil, endWord: String? = nil) {
            self.summary = summary
            self.startWord = startWord
            self.endWord = endWord
        }
    }
}
