public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProjectKeyV1ResponseItemMember: Hashable, Sendable, JSON.Coded {
        public var memberId: String?
        public var email: String?
        public var firstName: String?
        public var lastName: String?
        public var apiKey: Deepgram.GetProjectKeyV1ResponseItemMemberApiKey?

        public init(memberId: String? = nil, email: String? = nil, firstName: String? = nil, lastName: String? = nil, apiKey: Deepgram.GetProjectKeyV1ResponseItemMemberApiKey? = nil) {
            self.memberId = memberId
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.apiKey = apiKey
        }
    }
}
