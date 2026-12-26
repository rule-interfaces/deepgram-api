public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedSentiments: Hashable, Sendable, JSON.Coded {
        public var segments: [Deepgram.SharedSentimentsSegmentsItems]?
        public var average: Deepgram.SharedSentimentsAverage?

        public init(segments: [Deepgram.SharedSentimentsSegmentsItems]? = nil, average: Deepgram.SharedSentimentsAverage? = nil) {
            self.segments = segments
            self.average = average
        }
    }
}
