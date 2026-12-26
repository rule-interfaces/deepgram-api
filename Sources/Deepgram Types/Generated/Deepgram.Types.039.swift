public import Form

extension Deepgram {
    public indirect enum V1ListenPostParametersSummarizeForm: Hashable, Sendable, Form.Coded {
        case v2(String)
        case flag(Bool)
        case other(String)
    }
}

extension Deepgram.V1ListenPostParametersSummarizeForm {
    public static var fields: Deepgram.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Deepgram.read(String.fields, node) { return .v2(value) }
                if let value = Deepgram.read(Bool.fields, node) { return .flag(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .v2(let value): try String.fields.serialize(value, into: &node)
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}
