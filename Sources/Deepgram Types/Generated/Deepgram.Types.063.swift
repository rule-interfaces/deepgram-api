public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListModelsV1ResponseTtsModels: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var canonicalName: String?
        public var architecture: String?
        public var languages: [String]?
        public var version: String?
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: Deepgram.ListModelsV1ResponseTtsModelsMetadata?

        public init(
            name: String? = nil,
            canonicalName: String? = nil,
            architecture: String? = nil,
            languages: [String]? = nil,
            version: String? = nil,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: Deepgram.ListModelsV1ResponseTtsModelsMetadata? = nil
        ) {
            self.name = name
            self.canonicalName = canonicalName
            self.architecture = architecture
            self.languages = languages
            self.version = version
            self.uuid = uuid
            self.metadata = metadata
        }
    }
}
