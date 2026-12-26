public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantV1Response: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public var expiresIn: Double?

        public init(accessToken: String, expiresIn: Double? = nil) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
        }
    }
}
