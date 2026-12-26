public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProjectKeyV1Response: Hashable, Sendable, JSON.Coded {
        public var item: Deepgram.GetProjectKeyV1ResponseItem?

        public init(item: Deepgram.GetProjectKeyV1ResponseItem? = nil) {
            self.item = item
        }
    }
}
