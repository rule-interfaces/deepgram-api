public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageFieldsV1Response: Hashable, Sendable, JSON.Coded {
        public var tags: [String]?
        public var models: [Deepgram.UsageFieldsV1ResponseModelsItems]?
        public var processingMethods: [String]?
        public var features: [String]?

        public init(tags: [String]? = nil, models: [Deepgram.UsageFieldsV1ResponseModelsItems]? = nil, processingMethods: [String]? = nil, features: [String]? = nil) {
            self.tags = tags
            self.models = models
            self.processingMethods = processingMethods
            self.features = features
        }
    }
}
