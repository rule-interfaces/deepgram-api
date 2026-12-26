public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsChannelsItems: Hashable, Sendable, JSON.Coded {
        public var search: [Deepgram.ListenV1ResponseResultsChannelsItemsSearchItems]?
        public var alternatives: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItems]?
        public var detectedLanguage: String?

        public init(
            search: [Deepgram.ListenV1ResponseResultsChannelsItemsSearchItems]? = nil,
            alternatives: [Deepgram.ListenV1ResponseResultsChannelsItemsAlternativesItems]? = nil,
            detectedLanguage: String? = nil
        ) {
            self.search = search
            self.alternatives = alternatives
            self.detectedLanguage = detectedLanguage
        }
    }
}
