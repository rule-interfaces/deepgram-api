public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedTopicsSegmentsItems: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var startWord: Double?
        public var endWord: Double?
        public var topics: [Deepgram.SharedTopicsSegmentsItemsTopicsItems]?

        public init(text: String? = nil, startWord: Double? = nil, endWord: Double? = nil, topics: [Deepgram.SharedTopicsSegmentsItemsTopicsItems]? = nil) {
            self.text = text
            self.startWord = startWord
            self.endWord = endWord
            self.topics = topics
        }
    }
}
