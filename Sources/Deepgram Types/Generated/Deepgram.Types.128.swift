public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadV1ResponseResultsSummaryResultsSummary: Hashable, Sendable, JSON.Coded {
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
        }
    }
}
