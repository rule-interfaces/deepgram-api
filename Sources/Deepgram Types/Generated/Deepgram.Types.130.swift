public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedIntentsSegmentsItemsIntentsItems: Hashable, Sendable, JSON.Coded {
        public var intent: String?
        public var confidenceScore: String?

        public init(intent: String? = nil, confidenceScore: String? = nil) {
            self.intent = intent
            self.confidenceScore = confidenceScore
        }
    }
}
