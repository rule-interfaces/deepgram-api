public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectRequestResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String?
        public var projectUuid: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var path: String?
        public var apiKeyId: String?
        public var response: JSON?
        public var code: Double?
        public var deployment: String?
        public var callback: String?

        public init(
            requestId: String? = nil,
            projectUuid: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            path: String? = nil,
            apiKeyId: String? = nil,
            response: JSON? = nil,
            code: Double? = nil,
            deployment: String? = nil,
            callback: String? = nil
        ) {
            self.requestId = requestId
            self.projectUuid = projectUuid
            self.created = created
            self.path = path
            self.apiKeyId = apiKeyId
            self.response = response
            self.code = code
            self.deployment = deployment
            self.callback = callback
        }
    }
}
