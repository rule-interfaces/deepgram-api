public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBreakdownV1Response: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var resolution: Deepgram.BillingBreakdownV1ResponseResolution
        public var results: [Deepgram.BillingBreakdownV1ResponseResultsItems]

        public init(
            start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            resolution: Deepgram.BillingBreakdownV1ResponseResolution,
            results: [Deepgram.BillingBreakdownV1ResponseResultsItems]
        ) {
            self.start = start
            self.end = end
            self.resolution = resolution
            self.results = results
        }
    }
}
