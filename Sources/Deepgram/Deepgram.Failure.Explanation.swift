import Coder_Macros
public import Deepgram_Types
public import JSON
public import JSON_Macros
import Product_Macro

extension Deepgram.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @Memberwise
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("err_code")
        public var name: String? = nil
        @Named("err_msg")
        public var msg: String? = nil
        public var category: String?
        public var message: String?
        public var details: String?
        public var requestId: String?
    }
}

extension Deepgram.Failure.Explanation {
    public var code: String? { name ?? category }

    public var reason: String? { msg ?? message ?? details }
}
