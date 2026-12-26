public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadV1ResponseMetadataMetadata: Hashable, Sendable, JSON.Coded {
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var language: String?
        public var summaryInfo: Deepgram.ReadV1ResponseMetadataMetadataSummaryInfo?
        public var sentimentInfo: Deepgram.ReadV1ResponseMetadataMetadataSentimentInfo?
        public var topicsInfo: Deepgram.ReadV1ResponseMetadataMetadataTopicsInfo?
        public var intentsInfo: Deepgram.ReadV1ResponseMetadataMetadataIntentsInfo?

        public init(
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            language: String? = nil,
            summaryInfo: Deepgram.ReadV1ResponseMetadataMetadataSummaryInfo? = nil,
            sentimentInfo: Deepgram.ReadV1ResponseMetadataMetadataSentimentInfo? = nil,
            topicsInfo: Deepgram.ReadV1ResponseMetadataMetadataTopicsInfo? = nil,
            intentsInfo: Deepgram.ReadV1ResponseMetadataMetadataIntentsInfo? = nil
        ) {
            self.requestId = requestId
            self.created = created
            self.language = language
            self.summaryInfo = summaryInfo
            self.sentimentInfo = sentimentInfo
            self.topicsInfo = topicsInfo
            self.intentsInfo = intentsInfo
        }
    }
}
