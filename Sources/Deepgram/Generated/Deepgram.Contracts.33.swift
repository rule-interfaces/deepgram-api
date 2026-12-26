public import Byte
public import Deepgram_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DeepgramContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Speak: Speak.Interface, Sendable {
        public protocol Interface {
            func generate(_ query: DeepgramContracts.API.V2.Speak.Request.GenerateQuery, _ request: DeepgramContracts.API.V2.Speak.Request.Generate) async throws(Deepgram.Failure) -> [Byte]
        }
    }
}

extension DeepgramContracts.API.V2.Speak: HTTP.Interface {}

extension DeepgramContracts.API.V2.Speak.Generate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/speak"
        HTTP.Query.form(DeepgramContracts.API.V2.Speak.Request.GenerateQuery.self)
        HTTP.Body.json(DeepgramContracts.API.V2.Speak.Request.Generate.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Deepgram.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Deepgram.Failure.refusal)
    }
}

extension DeepgramContracts.API.V2.Speak {
    public enum Request {}
}

extension DeepgramContracts.API.V2.Speak.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GenerateQuery: Hashable, Sendable, Form.Coded {
        public var model: String
        public var callback: String?
        public var callbackMethod: DeepgramContracts.API.V2.Speak.Request.GenerateQuery.CallbackMethod?
        public var mipOptOut: Bool?
        public var tag: Deepgram.V2SpeakPostParametersTagForm?
        public var bitRate: Deepgram.V2SpeakPostParametersBitRateForm?
        public var container: String?
        public var encoding: String?
        public var expressivity: String?
        public var normalizeVolume: Bool?
        public var sampleRate: String?
        public var speed: Double?
        public var priority: String?

        public init(
            model: String,
            callback: String? = nil,
            callbackMethod: DeepgramContracts.API.V2.Speak.Request.GenerateQuery.CallbackMethod? = nil,
            mipOptOut: Bool? = nil,
            tag: Deepgram.V2SpeakPostParametersTagForm? = nil,
            bitRate: Deepgram.V2SpeakPostParametersBitRateForm? = nil,
            container: String? = nil,
            encoding: String? = nil,
            expressivity: String? = nil,
            normalizeVolume: Bool? = nil,
            sampleRate: String? = nil,
            speed: Double? = nil,
            priority: String? = nil
        ) {
            self.model = model
            self.callback = callback
            self.callbackMethod = callbackMethod
            self.mipOptOut = mipOptOut
            self.tag = tag
            self.bitRate = bitRate
            self.container = container
            self.encoding = encoding
            self.expressivity = expressivity
            self.normalizeVolume = normalizeVolume
            self.sampleRate = sampleRate
            self.speed = speed
            self.priority = priority
        }
    }
}

extension DeepgramContracts.API.V2.Speak.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generate: Hashable, Sendable, JSON.Coded {
        public var text: String

        public init(text: String) {
            self.text = text
        }
    }
}

extension DeepgramContracts.API.V2.Speak.Request.GenerateQuery.CallbackMethod {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V2.Speak.Request.GenerateQuery {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case post = "POST"
        case put = "PUT"
    }
}
