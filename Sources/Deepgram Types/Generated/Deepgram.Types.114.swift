public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsUtterancesItems: Hashable, Sendable, JSON.Coded {
        public var start: String?
        public var end: String?
        public var confidence: String?
        public var channel: Int64?
        public var transcript: String?
        public var languages: [String]?
        public var words: [Deepgram.ListenV1ResponseResultsUtterancesItemsWordsItems]?
        public var speaker: Int64?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            start: String? = nil,
            end: String? = nil,
            confidence: String? = nil,
            channel: Int64? = nil,
            transcript: String? = nil,
            languages: [String]? = nil,
            words: [Deepgram.ListenV1ResponseResultsUtterancesItemsWordsItems]? = nil,
            speaker: Int64? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.start = start
            self.end = end
            self.confidence = confidence
            self.channel = channel
            self.transcript = transcript
            self.languages = languages
            self.words = words
            self.speaker = speaker
            self.id = id
        }
    }
}
