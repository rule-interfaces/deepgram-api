public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProjectDistributionCredentialsV1Response: Hashable, Sendable, JSON.Coded {
        public var member: Deepgram.GetProjectDistributionCredentialsV1ResponseMember
        public var distributionCredentials: Deepgram.GetProjectDistributionCredentialsV1ResponseDistributionCredentials

        public init(member: Deepgram.GetProjectDistributionCredentialsV1ResponseMember, distributionCredentials: Deepgram.GetProjectDistributionCredentialsV1ResponseDistributionCredentials) {
            self.member = member
            self.distributionCredentials = distributionCredentials
        }
    }
}
