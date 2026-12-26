public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentVariableV1: Hashable, Sendable, JSON.Coded {
        public var variableId: String
        public var key: String
        public var value: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(variableId: String, key: String, value: JSON, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.variableId = variableId
            self.key = key
            self.value = value
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
