public import Form

extension Deepgram {
    public indirect enum V1ListenPostParametersRedactForm: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([Deepgram.V1ListenPostParametersRedactForm.List])
    }
}

extension Deepgram.V1ListenPostParametersRedactForm.List {
    public var description: String { rawValue }
}

extension Deepgram.V1ListenPostParametersRedactForm {
    public static var fields: Deepgram.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Deepgram.read(String.fields, node) { return .text(value) }
                if let value = Deepgram.read(Form.Repeated(Deepgram.V1ListenPostParametersRedactForm.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(Deepgram.V1ListenPostParametersRedactForm.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension Deepgram.V1ListenPostParametersRedactForm {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pci
        case pii
        case numbers
    }
}
