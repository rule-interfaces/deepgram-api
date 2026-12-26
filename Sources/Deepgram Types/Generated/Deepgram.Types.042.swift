public import Form

extension Deepgram {
    public indirect enum V1ListenPostParametersCustomIntentForm: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension Deepgram.V1ListenPostParametersCustomIntentForm {
    public static var fields: Deepgram.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Deepgram.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Deepgram.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}
