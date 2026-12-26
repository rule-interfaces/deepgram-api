public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadV1ResponseResultsSummary: Hashable, Sendable, JSON.Coded {
        public var results: Deepgram.ReadV1ResponseResultsSummaryResults?

        public init(results: Deepgram.ReadV1ResponseResultsSummaryResults? = nil) {
            self.results = results
        }
    }
}
