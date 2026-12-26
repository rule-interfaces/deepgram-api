public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListModelsV1ResponseSttModels: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var canonicalName: String?
        public var architecture: String?
        public var languages: [String]?
        public var version: String?
        public var uuid: String?
        public var batch: Bool?
        public var streaming: Bool?
        public var formattedOutput: Bool?

        public init(
            name: String? = nil,
            canonicalName: String? = nil,
            architecture: String? = nil,
            languages: [String]? = nil,
            version: String? = nil,
            uuid: String? = nil,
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
