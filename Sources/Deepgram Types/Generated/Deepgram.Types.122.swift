public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedIntentsSegmentsItems: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var startWord: Double?
        public var endWord: Double?
        public var intents: [Deepgram.SharedIntentsSegmentsItemsIntentsItems]?

        public init(text: String? = nil, startWord: Double? = nil, endWord: Double? = nil, intents: [Deepgram.SharedIntentsSegmentsItemsIntentsItems]? = nil) {
            self.text = text
            self.startWord = startWord
            self.endWord = endWord
            self.intents = intents
        }
    }
}
