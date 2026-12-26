public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAgentConfigurationV1Response: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var config: JSON
        public var metadata: [String: String]?

        public init(agentId: String, config: JSON, metadata: [String: String]? = nil) {
            self.agentId = agentId
            self.config = config
            self.metadata = metadata
        }
    }
}
