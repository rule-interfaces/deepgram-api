public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectInvitesV1Response: Hashable, Sendable, JSON.Coded {
        public var invites: [Deepgram.ListProjectInvitesV1ResponseInvitesItems]?

        public init(invites: [Deepgram.ListProjectInvitesV1ResponseInvitesItems]? = nil) {
            self.invites = invites
        }
    }
}
