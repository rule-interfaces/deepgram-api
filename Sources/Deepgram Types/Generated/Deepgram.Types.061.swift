public import JSON
public import JSON_Macros

extension Deepgram {
    public enum AgentThinkModelsV1ResponseModelsItems: Hashable, Sendable, JSON.Coded {
        indirect case openAi(Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi)
        indirect case anthropic(Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic)
        indirect case google(Deepgram.AgentThinkModelsV1ResponseModelsItems.Google)
        indirect case groq(Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq)
        indirect case awsBedrock(Deepgram.AgentThinkModelsV1ResponseModelsItems.AwsBedrock)
        indirect case nvidia(Deepgram.AgentThinkModelsV1ResponseModelsItems.Nvidia)
        indirect case deepgram(Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue)
        case other(JSON)
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi.Provider {
    public var description: String { rawValue }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gpt-5": .gpt5
            case "gpt-5-mini": .gpt5Mini
            case "gpt-5-nano": .gpt5Nano
            case "gpt-4.1": .gpt41
            case "gpt-4.1-mini": .gpt41Mini
            case "gpt-4.1-nano": .gpt41Nano
            case "gpt-4o": .gpt4O
            case "gpt-4o-mini": .gpt4OMini
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gpt5: "gpt-5"
        case .gpt5Mini: "gpt-5-mini"
        case .gpt5Nano: "gpt-5-nano"
        case .gpt41: "gpt-4.1"
        case .gpt41Mini: "gpt-4.1-mini"
        case .gpt41Nano: "gpt-4.1-nano"
        case .gpt4O: "gpt-4o"
        case .gpt4OMini: "gpt-4o-mini"
        case .other(let value): value
        }
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openAi = "open_ai"
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gpt5
        case gpt5Mini
        case gpt5Nano
        case gpt41
        case gpt41Mini
        case gpt41Nano
        case gpt4O
        case gpt4OMini
        case other(String)
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic.Provider {
    public var description: String { rawValue }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "claude-3-5-haiku-latest": .claude35HaikuLatest
            case "claude-sonnet-4-20250514": .claudeSonnet420250514
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .claude35HaikuLatest: "claude-3-5-haiku-latest"
        case .claudeSonnet420250514: "claude-sonnet-4-20250514"
        case .other(let value): value
        }
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anthropic
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case claude35HaikuLatest
        case claudeSonnet420250514
        case other(String)
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Google.Provider {
    public var description: String { rawValue }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Google.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gemini-2.5-flash": .gemini25Flash
            case "gemini-2.0-flash": .gemini20Flash
            case "gemini-2.0-flash-lite": .gemini20FlashLite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gemini25Flash: "gemini-2.5-flash"
        case .gemini20Flash: "gemini-2.0-flash"
        case .gemini20FlashLite: "gemini-2.0-flash-lite"
        case .other(let value): value
        }
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Google {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case google
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Google {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gemini25Flash
        case gemini20Flash
        case gemini20FlashLite
        case other(String)
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq.Provider {
    public var description: String { rawValue }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq.Id {
    public var description: String { rawValue }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groq
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openaiGptOss20B = "openai/gpt-oss-20b"
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.AwsBedrock.Provider {
    public var description: String { rawValue }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.AwsBedrock {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsBedrock = "aws_bedrock"
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Nvidia.Provider {
    public var description: String { rawValue }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.Nvidia {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nvidia
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue.Provider {
    public var description: String { rawValue }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "think-fast": .thinkFast
            case "phonellm-mini-alpha-2-fp8": .phonellmMiniAlpha2Fp8
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .thinkFast: "think-fast"
        case .phonellmMiniAlpha2Fp8: "phonellm-mini-alpha-2-fp8"
        case .other(let value): value
        }
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deepgram
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thinkFast
        case phonellmMiniAlpha2Fp8
        case other(String)
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems {
    public static var coder: Deepgram.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("groq") && json["id"] == .string("openai/gpt-oss-20b") {
                    return .groq(try Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("open_ai") { return .openAi(try Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi.coder.parse(json: json)) }
                if json.isObject && json["provider"] == .string("anthropic") { return .anthropic(try Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic.coder.parse(json: json)) }
                if json.isObject && json["provider"] == .string("google") { return .google(try Deepgram.AgentThinkModelsV1ResponseModelsItems.Google.coder.parse(json: json)) }
                if json.isObject && json["provider"] == .string("aws_bedrock") { return .awsBedrock(try Deepgram.AgentThinkModelsV1ResponseModelsItems.AwsBedrock.coder.parse(json: json)) }
                if json.isObject && json["provider"] == .string("nvidia") { return .nvidia(try Deepgram.AgentThinkModelsV1ResponseModelsItems.Nvidia.coder.parse(json: json)) }
                if json.isObject && json["provider"] == .string("deepgram") { return .deepgram(try Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .openAi(let value): try Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi.coder.json(value)
                case .anthropic(let value): try Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic.coder.json(value)
                case .google(let value): try Deepgram.AgentThinkModelsV1ResponseModelsItems.Google.coder.json(value)
                case .groq(let value): try Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq.coder.json(value)
                case .awsBedrock(let value): try Deepgram.AgentThinkModelsV1ResponseModelsItems.AwsBedrock.coder.json(value)
                case .nvidia(let value): try Deepgram.AgentThinkModelsV1ResponseModelsItems.Nvidia.coder.json(value)
                case .deepgram(let value): try Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAi: Hashable, Sendable, JSON.Coded {
        public let provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi.Provider
        public var id: Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi.Id
        public var name: String

        public init(id: Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi.Id, name: String) {
            self.id = id
            self.name = name
            self.provider = .openAi
        }

        private init(provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi.Provider, id: Deepgram.AgentThinkModelsV1ResponseModelsItems.OpenAi.Id, name: String) {
            self.provider = provider
            self.id = id
            self.name = name
        }
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Anthropic: Hashable, Sendable, JSON.Coded {
        public let provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic.Provider
        public var id: Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic.Id
        public var name: String

        public init(id: Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic.Id, name: String) {
            self.id = id
            self.name = name
            self.provider = .anthropic
        }

        private init(provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic.Provider, id: Deepgram.AgentThinkModelsV1ResponseModelsItems.Anthropic.Id, name: String) {
            self.provider = provider
            self.id = id
            self.name = name
        }
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Google: Hashable, Sendable, JSON.Coded {
        public let provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.Google.Provider
        public var id: Deepgram.AgentThinkModelsV1ResponseModelsItems.Google.Id
        public var name: String

        public init(id: Deepgram.AgentThinkModelsV1ResponseModelsItems.Google.Id, name: String) {
            self.id = id
            self.name = name
            self.provider = .google
        }

        private init(provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.Google.Provider, id: Deepgram.AgentThinkModelsV1ResponseModelsItems.Google.Id, name: String) {
            self.provider = provider
            self.id = id
            self.name = name
        }
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groq: Hashable, Sendable, JSON.Coded {
        public let provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq.Provider
        public let id: Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq.Id
        public var name: String

        public init(name: String) {
            self.name = name
            self.provider = .groq
            self.id = .openaiGptOss20B
        }

        private init(provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq.Provider, id: Deepgram.AgentThinkModelsV1ResponseModelsItems.Groq.Id, name: String) {
            self.provider = provider
            self.id = id
            self.name = name
        }
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsBedrock: Hashable, Sendable, JSON.Coded {
        public let provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.AwsBedrock.Provider
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
            self.provider = .awsBedrock
        }

        private init(provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.AwsBedrock.Provider, id: String, name: String) {
            self.provider = provider
            self.id = id
            self.name = name
        }
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Nvidia: Hashable, Sendable, JSON.Coded {
        public let provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.Nvidia.Provider
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
            self.provider = .nvidia
        }

        private init(provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.Nvidia.Provider, id: String, name: String) {
            self.provider = provider
            self.id = id
            self.name = name
        }
    }
}

extension Deepgram.AgentThinkModelsV1ResponseModelsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeepgramValue: Hashable, Sendable, JSON.Coded {
        public let provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue.Provider
        public var id: Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue.Id
        public var name: String

        public init(id: Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue.Id, name: String) {
            self.id = id
            self.name = name
            self.provider = .deepgram
        }

        private init(provider: Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue.Provider, id: Deepgram.AgentThinkModelsV1ResponseModelsItems.DeepgramValue.Id, name: String) {
            self.provider = provider
            self.id = id
            self.name = name
        }
    }
}
