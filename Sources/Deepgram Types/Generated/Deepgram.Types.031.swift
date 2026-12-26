public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectDistributionCredentialsV1Response: Hashable, Sendable, JSON.Coded {
        public var distributionCredentials: [Deepgram.ListProjectDistributionCredentialsV1ResponseDistributionCredentialsItems]?

        public init(distributionCredentials: [Deepgram.ListProjectDistributionCredentialsV1ResponseDistributionCredentialsItems]? = nil) {
            self.distributionCredentials = distributionCredentials
        }
    }
}
