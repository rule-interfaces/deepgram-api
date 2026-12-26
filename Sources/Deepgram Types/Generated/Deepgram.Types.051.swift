public import Form

extension Deepgram {
    public indirect enum V1SpeakPostParametersBitRateForm: Hashable, Sendable, Form.Coded {
        case choice(Deepgram.V1SpeakPostParametersBitRateForm.Choice)
        case number(Double)
        case number2(Double)
        case other(String)
    }
}

extension Deepgram.V1SpeakPostParametersBitRateForm.Choice {
    public var description: String { rawValue }
}

extension Deepgram.V1SpeakPostParametersBitRateForm {
    public static var fields: Deepgram.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Deepgram.read(Deepgram.V1SpeakPostParametersBitRateForm.Choice.fields, node) { return .choice(value) }
                if let value = Deepgram.read(Double.fields, node) { return .number(value) }
                if let value = Deepgram.read(Double.fields, node) { return .number2(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try Deepgram.V1SpeakPostParametersBitRateForm.Choice.fields.serialize(value, into: &node)
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .number2(let value): try Double.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension Deepgram.V1SpeakPostParametersBitRateForm {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _32000 = "32000"
        case _48000 = "48000"
    }
}
