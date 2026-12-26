public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListModelsV1Response: Hashable, Sendable, JSON.Coded {
        public var stt: [Deepgram.ListModelsV1ResponseSttModels]?
        public var tts: [Deepgram.ListModelsV1ResponseTtsModels]?

        public init(stt: [Deepgram.ListModelsV1ResponseSttModels]? = nil, tts: [Deepgram.ListModelsV1ResponseTtsModels]? = nil) {
            self.stt = stt
            self.tts = tts
        }
    }
}
