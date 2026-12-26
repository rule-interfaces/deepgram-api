public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageFieldsV1ResponseModelsItems: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var language: String?
        public var version: String?
        public var modelId: String?

        public init(name: String? = nil, language: String? = nil, version: String? = nil, modelId: String? = nil) {
            self.name = name
            self.language = language
            self.version = version
            self.modelId = modelId
        }
    }
}
