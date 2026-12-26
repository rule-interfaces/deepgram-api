public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectRequestsV1Response: Hashable, Sendable, JSON.Coded {
        public var page: Double?
        public var limit: Double?
        public var requests: [Deepgram.ProjectRequestResponse]?

        public init(page: Double? = nil, limit: Double? = nil, requests: [Deepgram.ProjectRequestResponse]? = nil) {
            self.page = page
            self.limit = limit
            self.requests = requests
        }
    }
}
