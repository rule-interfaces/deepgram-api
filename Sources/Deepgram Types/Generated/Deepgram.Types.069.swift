public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectInvitesV1ResponseInvitesItems: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var scope: String?

        public init(email: String? = nil, scope: String? = nil) {
            self.email = email
            self.scope = scope
        }
    }
}
