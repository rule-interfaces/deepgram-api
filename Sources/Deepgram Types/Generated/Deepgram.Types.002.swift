public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAgentConfigurationsV1Response: Hashable, Sendable, JSON.Coded {
        public var agents: [Deepgram.AgentConfigurationV1]?

        public init(agents: [Deepgram.AgentConfigurationV1]? = nil) {
            self.agents = agents
        }
    }
}
