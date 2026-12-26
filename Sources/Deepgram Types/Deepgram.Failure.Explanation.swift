import Coder_Macros
public import JSON
public import JSON_Macros

extension Deepgram.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("err_code")
        public var name: String?
        @Named("err_msg")
        public var msg: String?
        public var category: String?
        public var message: String?
        public var details: String?
        public var requestId: String?

        public init(
            name: String? = nil,
            msg: String? = nil,
            category: String? = nil,
            message: String? = nil,
            details: String? = nil,
            requestId: String? = nil
        ) {
            self.name = name
            self.msg = msg
            self.category = category
            self.message = message
            self.details = details
            self.requestId = requestId
        }
    }
}

extension Deepgram.Failure.Explanation {
    public var code: String? { name ?? category }

    public var reason: String? { msg ?? message ?? details }
}
