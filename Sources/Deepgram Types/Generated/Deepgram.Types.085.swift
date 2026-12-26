public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListenV1Response: Hashable, Sendable, JSON.Coded {
        public var metadata: Deepgram.ListenV1ResponseMetadata
        public var results: Deepgram.ListenV1ResponseResults

        public init(metadata: Deepgram.ListenV1ResponseMetadata, results: Deepgram.ListenV1ResponseResults) {
            self.metadata = metadata
            self.results = results
        }
    }
}
