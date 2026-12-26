public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageV1Response: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var resolution: Deepgram.UsageV1ResponseResolution?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, resolution: Deepgram.UsageV1ResponseResolution? = nil) {
            self.start = start
            self.end = end
            self.resolution = resolution
        }
    }
}
