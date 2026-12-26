public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProjectKeyV1ResponseItem: Hashable, Sendable, JSON.Coded {
        public var member: Deepgram.GetProjectKeyV1ResponseItemMember?

        public init(member: Deepgram.GetProjectKeyV1ResponseItemMember? = nil) {
            self.member = member
        }
    }
}
