public import Coder
public import Email
import Email_JSON
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectDistributionCredentialsV1ResponseDistributionCredentialsItemsMember: Hashable, Sendable, JSON.Coded {
        public var memberId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var email: Coder::Coder.Text<Email::Email.Address>

        public init(memberId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, email: Coder::Coder.Text<Email::Email.Address>) {
            self.memberId = memberId
            self.email = email
        }
    }
}
