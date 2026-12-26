public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadV1ResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var metadata: Deepgram.ReadV1ResponseMetadataMetadata?

        public init(metadata: Deepgram.ReadV1ResponseMetadataMetadata? = nil) {
            self.metadata = metadata
        }
    }
}
