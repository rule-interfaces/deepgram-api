public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProjectV1Response: Hashable, Sendable, JSON.Coded {
        public var projectId: String?
        public var mipOptOut: Bool?
        public var name: String?

        public init(projectId: String? = nil, mipOptOut: Bool? = nil, name: String? = nil) {
            self.projectId = projectId
            self.mipOptOut = mipOptOut
            self.name = name
        }
    }
}
