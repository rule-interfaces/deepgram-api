public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadV1ResponseResultsSummaryResults: Hashable, Sendable, JSON.Coded {
        public var summary: Deepgram.ReadV1ResponseResultsSummaryResultsSummary?

        public init(summary: Deepgram.ReadV1ResponseResultsSummaryResultsSummary? = nil) {
            self.summary = summary
        }
    }
}
