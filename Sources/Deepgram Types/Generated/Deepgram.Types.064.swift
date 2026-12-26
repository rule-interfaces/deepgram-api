public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechToTextModel: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var canonicalName: String?
        public var architecture: String?
        public var languages: [String]?
        public var version: String?
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var batch: Bool?
        public var streaming: Bool?
        public var formattedOutput: Bool?

        public init(
            name: String? = nil,
            canonicalName: String? = nil,
            architecture: String? = nil,
            languages: [String]? = nil,
            version: String? = nil,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            batch: Bool? = nil,
            streaming: Bool? = nil,
            formattedOutput: Bool? = nil
        ) {
            self.name = name
            self.canonicalName = canonicalName
            self.architecture = architecture
            self.languages = languages
            self.version = version
            self.uuid = uuid
            self.batch = batch
            self.streaming = streaming
            self.formattedOutput = formattedOutput
        }
    }
}
