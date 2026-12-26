public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAgentVariablesV1Response: Hashable, Sendable, JSON.Coded {
        public var variables: [Deepgram.AgentVariableV1]?

        public init(variables: [Deepgram.AgentVariableV1]? = nil) {
            self.variables = variables
        }
    }
}
