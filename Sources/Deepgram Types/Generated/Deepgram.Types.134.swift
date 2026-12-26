public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsChannelsItemsAlternativesItemsEntitiesItems: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var value: String?
        public var rawValue: String?
        public var confidence: String?
        public var startWord: String?
        public var endWord: String?

        public init(label: String? = nil, value: String? = nil, rawValue: String? = nil, confidence: String? = nil, startWord: String? = nil, endWord: String? = nil) {
            self.label = label
            self.value = value
            self.rawValue = rawValue
            self.confidence = confidence
            self.startWord = startWord
            self.endWord = endWord
        }
    }
}
