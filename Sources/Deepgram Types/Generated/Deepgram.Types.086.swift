public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1AcceptedResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.requestId = requestId
        }
    }
}
