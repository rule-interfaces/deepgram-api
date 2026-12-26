public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedIntents: Hashable, Sendable, JSON.Coded {
        public var segments: [Deepgram.SharedIntentsSegmentsItems]?

        public init(segments: [Deepgram.SharedIntentsSegmentsItems]? = nil) {
            self.segments = segments
        }
    }
}
