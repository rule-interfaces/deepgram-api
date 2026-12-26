public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsChannelsItemsSearchItems: Hashable, Sendable, JSON.Coded {
        public var query: String?
        public var hits: [Deepgram.ListenV1ResponseResultsChannelsItemsSearchItemsHitsItems]?

        public init(query: String? = nil, hits: [Deepgram.ListenV1ResponseResultsChannelsItemsSearchItemsHitsItems]? = nil) {
            self.query = query
            self.hits = hits
        }
    }
}
