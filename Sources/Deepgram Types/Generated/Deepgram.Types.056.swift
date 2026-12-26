public import JSON

extension Deepgram {
    public enum ReadV1Request: Hashable, Sendable, JSON.Coded {
        indirect case readV1RequestUrl(Deepgram.ReadV1RequestUrl)
        indirect case readV1RequestText(Deepgram.ReadV1RequestText)
        case other(JSON)
    }
}

extension Deepgram.ReadV1Request {
    public static var coder: Deepgram.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Deepgram.has(json, ["url"]) { return .readV1RequestUrl(try Deepgram.ReadV1RequestUrl.coder.parse(json: json)) }
                if json.isObject && Deepgram.has(json, ["text"]) { return .readV1RequestText(try Deepgram.ReadV1RequestText.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .readV1RequestUrl(let value): try Deepgram.ReadV1RequestUrl.coder.json(value)
                case .readV1RequestText(let value): try Deepgram.ReadV1RequestText.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
