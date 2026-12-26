public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseResultsSummary: Hashable, Sendable, JSON.Coded {
        public var result: String?
        public var short: String?

        public init(result: String? = nil, short: String? = nil) {
            self.result = result
            self.short = short
        }
    }
}
