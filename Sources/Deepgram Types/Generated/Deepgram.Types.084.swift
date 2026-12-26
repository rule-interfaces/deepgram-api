public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectsV1ResponseProjectsItems: Hashable, Sendable, JSON.Coded {
        public var projectId: String?
        public var name: String?

        public init(projectId: String? = nil, name: String? = nil) {
            self.projectId = projectId
            self.name = name
        }
    }
}
