public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadV1ResponseMetadataMetadataSentimentInfo: Hashable, Sendable, JSON.Coded {
        public var modelUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var inputTokens: Int64?
        public var outputTokens: Int64?

        public init(modelUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, inputTokens: Int64? = nil, outputTokens: Int64? = nil) {
            self.modelUuid = modelUuid
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
        }
    }
}
