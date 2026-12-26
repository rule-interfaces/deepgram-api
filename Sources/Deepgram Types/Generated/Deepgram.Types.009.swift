public import JSON

extension Deepgram {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case speechToTextModel(Deepgram.SpeechToTextModel)
        indirect case textToSpeechModel(Deepgram.TextToSpeechModel)
        case other(JSON)
    }
}

extension Deepgram.Model {
    public static var coder: Deepgram.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .speechToTextModel(try Deepgram.SpeechToTextModel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .textToSpeechModel(try Deepgram.TextToSpeechModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .speechToTextModel(let value): try Deepgram.SpeechToTextModel.coder.json(value)
                case .textToSpeechModel(let value): try Deepgram.TextToSpeechModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
