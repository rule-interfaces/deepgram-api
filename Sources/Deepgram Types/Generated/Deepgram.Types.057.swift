public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadV1Response: Hashable, Sendable, JSON.Coded {
        public var metadata: Deepgram.ReadV1ResponseMetadata
        public var results: Deepgram.ReadV1ResponseResults

        public init(metadata: Deepgram.ReadV1ResponseMetadata, results: Deepgram.ReadV1ResponseResults) {
            self.metadata = metadata
            self.results = results
        }
    }
}
