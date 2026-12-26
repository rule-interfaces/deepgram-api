public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1ResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sha256: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var duration: Double
        public var channels: Int64
        public var models: [String]
        public var modelInfo: JSON
        public var transactionKey: String?
        public var diarizeInfo: Deepgram.ListenV1ResponseMetadataDiarizeInfo?
        public var summaryInfo: Deepgram.ListenV1ResponseMetadataSummaryInfo?
        public var sentimentInfo: Deepgram.ListenV1ResponseMetadataSentimentInfo?
        public var topicsInfo: Deepgram.ListenV1ResponseMetadataTopicsInfo?
        public var intentsInfo: Deepgram.ListenV1ResponseMetadataIntentsInfo?
        public var tags: [String]?

        public init(
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            sha256: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            duration: Double,
            channels: Int64,
            models: [String],
            modelInfo: JSON,
            transactionKey: String? = nil,
            diarizeInfo: Deepgram.ListenV1ResponseMetadataDiarizeInfo? = nil,
            summaryInfo: Deepgram.ListenV1ResponseMetadataSummaryInfo? = nil,
            sentimentInfo: Deepgram.ListenV1ResponseMetadataSentimentInfo? = nil,
            topicsInfo: Deepgram.ListenV1ResponseMetadataTopicsInfo? = nil,
            intentsInfo: Deepgram.ListenV1ResponseMetadataIntentsInfo? = nil,
            tags: [String]? = nil
        ) {
            self.requestId = requestId
            self.sha256 = sha256
            self.created = created
            self.duration = duration
            self.channels = channels
            self.models = models
            self.modelInfo = modelInfo
            self.transactionKey = transactionKey
            self.diarizeInfo = diarizeInfo
            self.summaryInfo = summaryInfo
            self.sentimentInfo = sentimentInfo
            self.topicsInfo = topicsInfo
            self.intentsInfo = intentsInfo
            self.tags = tags
        }
    }
}
