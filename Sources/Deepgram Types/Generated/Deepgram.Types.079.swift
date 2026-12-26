public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectDistributionCredentialsV1ResponseDistributionCredentialsItems: Hashable, Sendable, JSON.Coded {
        public var member: Deepgram.ListProjectDistributionCredentialsV1ResponseDistributionCredentialsItemsMember
        public var distributionCredentials: Deepgram.ListProjectDistributionCredentialsV1ResponseDistributionCredentialsItemsDistributionCredentials

        public init(
            member: Deepgram.ListProjectDistributionCredentialsV1ResponseDistributionCredentialsItemsMember,
            distributionCredentials: Deepgram.ListProjectDistributionCredentialsV1ResponseDistributionCredentialsItemsDistributionCredentials
        ) {
            self.member = member
            self.distributionCredentials = distributionCredentials
        }
    }
}
