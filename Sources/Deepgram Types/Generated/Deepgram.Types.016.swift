public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectMembersV1Response: Hashable, Sendable, JSON.Coded {
        public var members: [Deepgram.ListProjectMembersV1ResponseMembersItems]?

        public init(members: [Deepgram.ListProjectMembersV1ResponseMembersItems]? = nil) {
            self.members = members
        }
    }
}
