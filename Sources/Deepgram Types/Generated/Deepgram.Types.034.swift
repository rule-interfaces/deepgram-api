public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectsV1Response: Hashable, Sendable, JSON.Coded {
        public var projects: [Deepgram.ListProjectsV1ResponseProjectsItems]?

        public init(projects: [Deepgram.ListProjectsV1ResponseProjectsItems]? = nil) {
            self.projects = projects
        }
    }
}
