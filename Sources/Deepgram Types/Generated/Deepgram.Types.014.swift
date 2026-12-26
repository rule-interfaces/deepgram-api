public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectMemberScopesV1Response: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]?

        public init(scopes: [String]? = nil) {
            self.scopes = scopes
        }
    }
}
