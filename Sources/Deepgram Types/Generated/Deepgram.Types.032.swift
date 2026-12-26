public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProjectDistributionCredentialsV1Response: Hashable, Sendable, JSON.Coded {
        public var member: Deepgram.CreateProjectDistributionCredentialsV1ResponseMember
        public var distributionCredentials: Deepgram.CreateProjectDistributionCredentialsV1ResponseDistributionCredentials

        public init(member: Deepgram.CreateProjectDistributionCredentialsV1ResponseMember, distributionCredentials: Deepgram.CreateProjectDistributionCredentialsV1ResponseDistributionCredentials) {
            self.member = member
            self.distributionCredentials = distributionCredentials
        }
    }
}
