public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedTopics: Hashable, Sendable, JSON.Coded {
        public var segments: [Deepgram.SharedTopicsSegmentsItems]?

        public init(segments: [Deepgram.SharedTopicsSegmentsItems]? = nil) {
            self.segments = segments
        }
    }
}
