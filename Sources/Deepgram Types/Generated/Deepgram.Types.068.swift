public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectMembersV1ResponseMembersItems: Hashable, Sendable, JSON.Coded {
        public var memberId: String?
        public var scopes: [String]?
        public var email: String?
        public var firstName: String?
        public var lastName: String?

        public init(memberId: String? = nil, scopes: [String]? = nil, email: String? = nil, firstName: String? = nil, lastName: String? = nil) {
            self.memberId = memberId
            self.scopes = scopes
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}
