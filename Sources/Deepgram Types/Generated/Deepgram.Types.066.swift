public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectKeysV1ResponseApiKeysItems: Hashable, Sendable, JSON.Coded {
        public var member: Deepgram.ListProjectKeysV1ResponseApiKeysItemsMember?
        public var apiKey: Deepgram.ListProjectKeysV1ResponseApiKeysItemsApiKey?

        public init(member: Deepgram.ListProjectKeysV1ResponseApiKeysItemsMember? = nil, apiKey: Deepgram.ListProjectKeysV1ResponseApiKeysItemsApiKey? = nil) {
            self.member = member
            self.apiKey = apiKey
        }
    }
}
