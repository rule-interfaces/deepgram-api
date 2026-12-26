public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseMetadataSentimentInfo: Hashable, Sendable, JSON.Coded {
        public var modelUuid: String?
        public var inputTokens: Int64?
        public var outputTokens: Int64?

        public init(modelUuid: String? = nil, inputTokens: Int64? = nil, outputTokens: Int64? = nil) {
            self.modelUuid = modelUuid
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
        }
    }
}
