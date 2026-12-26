public import JSON

extension Deepgram {
    public enum TranscriptionResponse: Hashable, Sendable, JSON.Coded {
        indirect case listenV1Response(Deepgram.ListenV1Response)
        indirect case listenV1AcceptedResponse(Deepgram.ListenV1AcceptedResponse)
        case other(JSON)
    }
}

extension Deepgram.TranscriptionResponse {
    public static var coder: Deepgram.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Deepgram.has(json, ["metadata", "results"]) { return .listenV1Response(try Deepgram.ListenV1Response.coder.parse(json: json)) }
                if json.isObject && Deepgram.has(json, ["request_id"]) { return .listenV1AcceptedResponse(try Deepgram.ListenV1AcceptedResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .listenV1Response(let value): try Deepgram.ListenV1Response.coder.json(value)
                case .listenV1AcceptedResponse(let value): try Deepgram.ListenV1AcceptedResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
