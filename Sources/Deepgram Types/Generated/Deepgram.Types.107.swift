public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProjectKeyV1ResponseItemMemberApiKey: Hashable, Sendable, JSON.Coded {
        public var apiKeyId: String?
        public var comment: String?
        public var scopes: [String]?
        public var tags: [String]?
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            apiKeyId: String? = nil,
            comment: String? = nil,
            scopes: [String]? = nil,
            tags: [String]? = nil,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.apiKeyId = apiKeyId
            self.comment = comment
            self.scopes = scopes
            self.tags = tags
            self.expirationDate = expirationDate
            self.created = created
        }
    }
}
