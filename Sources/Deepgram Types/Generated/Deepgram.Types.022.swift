public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProjectRequestV1Response: Hashable, Sendable, JSON.Coded {
        public var request: Deepgram.ProjectRequestResponse?

        public init(request: Deepgram.ProjectRequestResponse? = nil) {
            self.request = request
        }
    }
}
