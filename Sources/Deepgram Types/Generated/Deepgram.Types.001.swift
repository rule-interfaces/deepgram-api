public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentThinkModelsV1Response: Hashable, Sendable, JSON.Coded {
        public var models: [Deepgram.AgentThinkModelsV1ResponseModelsItems]

        public init(models: [Deepgram.AgentThinkModelsV1ResponseModelsItems]) {
            self.models = models
        }
    }
}
