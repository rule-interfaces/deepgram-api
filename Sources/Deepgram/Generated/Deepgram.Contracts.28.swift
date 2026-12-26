public import Deepgram_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DeepgramContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Read: Read.Interface, Sendable {
        public protocol Interface {
            func analyze(_ query: DeepgramContracts.API.V1.Read.Request.AnalyzeQuery, _ request: Deepgram.ReadV1Request) async throws(Deepgram.Failure) -> Deepgram.ReadV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Read: HTTP.Interface {}

extension DeepgramContracts.API.V1.Read.Analyze: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/read"
        HTTP.Query.form(DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.self)
        HTTP.Body.json(Deepgram.ReadV1Request.self)
    }
}

extension DeepgramContracts.API.V1.Read {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Read.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AnalyzeQuery: Hashable, Sendable, Form.Coded {
        public var callback: String?
        public var callbackMethod: DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.CallbackMethod?
        public var sentiment: Bool?
        public var summarize: Deepgram.V1ReadPostParametersSummarizeForm?
        public var tag: Deepgram.V1ReadPostParametersTagForm?
        public var topics: Bool?
        public var customTopic: Deepgram.V1ReadPostParametersCustomTopicForm?
        public var customTopicMode: DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.CustomTopicMode?
        public var intents: Bool?
        public var customIntent: Deepgram.V1ReadPostParametersCustomIntentForm?
        public var customIntentMode: DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.CustomIntentMode?
        public var language: String?

        public init(
            callback: String? = nil,
            callbackMethod: DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.CallbackMethod? = nil,
            sentiment: Bool? = nil,
            summarize: Deepgram.V1ReadPostParametersSummarizeForm? = nil,
            tag: Deepgram.V1ReadPostParametersTagForm? = nil,
            topics: Bool? = nil,
            customTopic: Deepgram.V1ReadPostParametersCustomTopicForm? = nil,
            customTopicMode: DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.CustomTopicMode? = nil,
            intents: Bool? = nil,
            customIntent: Deepgram.V1ReadPostParametersCustomIntentForm? = nil,
            customIntentMode: DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.CustomIntentMode? = nil,
            language: String? = nil
        ) {
            self.callback = callback
            self.callbackMethod = callbackMethod
            self.sentiment = sentiment
            self.summarize = summarize
            self.tag = tag
            self.topics = topics
            self.customTopic = customTopic
            self.customTopicMode = customTopicMode
            self.intents = intents
            self.customIntent = customIntent
            self.customIntentMode = customIntentMode
            self.language = language
        }
    }
}

extension DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.CallbackMethod {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.CustomTopicMode {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Read.Request.AnalyzeQuery.CustomIntentMode {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Read.Request.AnalyzeQuery {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case post = "POST"
        case put = "PUT"
    }
}

extension DeepgramContracts.API.V1.Read.Request.AnalyzeQuery {
    public enum CustomTopicMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case extended
        case strict
    }
}

extension DeepgramContracts.API.V1.Read.Request.AnalyzeQuery {
    public enum CustomIntentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case extended
        case strict
    }
}
