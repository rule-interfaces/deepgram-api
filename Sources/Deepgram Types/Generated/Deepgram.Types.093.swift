public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectKeysV1ResponseApiKeysItemsMember: Hashable, Sendable, JSON.Coded {
        public var memberId: String?
        public var email: String?

        public init(memberId: String? = nil, email: String? = nil) {
            self.memberId = memberId
            self.email = email
        }
    }
}
