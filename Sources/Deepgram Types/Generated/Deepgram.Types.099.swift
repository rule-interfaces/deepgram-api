public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectDistributionCredentialsV1ResponseDistributionCredentialsItemsDistributionCredentials: Hashable, Sendable, JSON.Coded {
        public var distributionCredentialsId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var provider: String
        public var scopes: [String]
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var comment: String?

        public init(
            distributionCredentialsId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            provider: String,
            scopes: [String],
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            comment: String? = nil
        ) {
            self.distributionCredentialsId = distributionCredentialsId
            self.provider = provider
            self.scopes = scopes
            self.created = created
            self.comment = comment
        }
    }
}
