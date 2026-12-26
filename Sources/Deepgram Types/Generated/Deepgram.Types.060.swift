public import Form

extension Deepgram {
    public indirect enum V2SpeakPostParametersBitRateForm: Hashable, Sendable, Form.Coded {
        case choice(Deepgram.V2SpeakPostParametersBitRateForm.Choice)
        case integer(Int64)
        case integer2(Int64)
        case other(String)
    }
}

extension Deepgram.V2SpeakPostParametersBitRateForm.Choice {
    public var description: String { rawValue }
}

extension Deepgram.V2SpeakPostParametersBitRateForm {
    public static var fields: Deepgram.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Deepgram.read(Deepgram.V2SpeakPostParametersBitRateForm.Choice.fields, node) { return .choice(value) }
                if let value = Deepgram.read(Int64.fields, node) { return .integer(value) }
                if let value = Deepgram.read(Int64.fields, node) { return .integer2(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try Deepgram.V2SpeakPostParametersBitRateForm.Choice.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .integer2(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension Deepgram.V2SpeakPostParametersBitRateForm {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _8000 = "8000"
        case _16000 = "16000"
        case _24000 = "24000"
        case _32000 = "32000"
        case _40000 = "40000"
        case _48000 = "48000"
    }
}
