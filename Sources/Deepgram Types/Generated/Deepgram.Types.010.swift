public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectKeysV1Response: Hashable, Sendable, JSON.Coded {
        public var apiKeys: [Deepgram.ListProjectKeysV1ResponseApiKeysItems]?

        public init(apiKeys: [Deepgram.ListProjectKeysV1ResponseApiKeysItems]? = nil) {
            self.apiKeys = apiKeys
        }
    }
}
