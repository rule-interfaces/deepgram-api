public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsUtterancesItemsWordsItems: Hashable, Sendable, JSON.Coded {
        public var word: String?
        public var start: String?
        public var end: String?
        public var confidence: String?
        public var language: String?
        public var speaker: Int64?
        public var speakerConfidence: String?
        public var punctuatedWord: String?

        public init(
            word: String? = nil,
            start: String? = nil,
            end: String? = nil,
            confidence: String? = nil,
            language: String? = nil,
            speaker: Int64? = nil,
            speakerConfidence: String? = nil,
            punctuatedWord: String? = nil
        ) {
            self.word = word
            self.start = start
            self.end = end
            self.confidence = confidence
            self.language = language
            self.speaker = speaker
            self.speakerConfidence = speakerConfidence
            self.punctuatedWord = punctuatedWord
        }
    }
}
