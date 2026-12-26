public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsChannelsItemsAlternativesItemsTopicsItems: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var startWord: String?
        public var endWord: String?
        public var topics: [String]?

        public init(text: String? = nil, startWord: String? = nil, endWord: String? = nil, topics: [String]? = nil) {
            self.text = text
            self.startWord = startWord
            self.endWord = endWord
            self.topics = topics
        }
    }
}
