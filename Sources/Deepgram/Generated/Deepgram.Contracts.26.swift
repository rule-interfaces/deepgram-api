public import Byte
public import Coder
public import Deepgram_Types
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension DeepgramContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Listen: Listen.Interface, Sendable {
        public protocol Interface {
            func transcribeURL(
                _ query: DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery,
                _ request: DeepgramContracts.API.V1.Listen.Request.TranscribeURL
            ) async throws(Deepgram.Failure) -> Deepgram.TranscriptionResponse
            func transcribeFile(_ query: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery, _ request: [Byte]) async throws(Deepgram.Failure) -> Deepgram.TranscriptionResponse
        }
    }
}

extension DeepgramContracts.API.V1.Listen: HTTP.Interface {}

extension DeepgramContracts.API.V1.Listen.TranscribeURL: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/listen"
        HTTP.Query.form(DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.self)
        HTTP.Body.json(DeepgramContracts.API.V1.Listen.Request.TranscribeURL.self)
    }
}

extension DeepgramContracts.API.V1.Listen.TranscribeFile: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/listen"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "application/octet-stream"))
        HTTP.Query.form(DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension DeepgramContracts.API.V1.Listen {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Listen.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TranscribeURLQuery: Hashable, Sendable, Form.Coded {
        public var callback: String?
        public var callbackMethod: DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.CallbackMethod?
        public var extra: Deepgram.V1ListenPostParametersExtraForm?
        public var sentiment: Bool?
        public var summarize: Deepgram.V1ListenPostParametersSummarizeForm?
        public var tag: Deepgram.V1ListenPostParametersTagForm?
        public var topics: Bool?
        public var customTopic: Deepgram.V1ListenPostParametersCustomTopicForm?
        public var customTopicMode: DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.CustomTopicMode?
        public var intents: Bool?
        public var customIntent: Deepgram.V1ListenPostParametersCustomIntentForm?
        public var customIntentMode: DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.CustomIntentMode?
        public var detectEntities: Bool?
        public var detectLanguage: Deepgram.V1ListenPostParametersDetectLanguageForm?
        public var diarize: Bool?
        public var diarizeModel: DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.DiarizeModel?
        public var dictation: Bool?
        public var encoding: DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.Encoding?
        public var fillerWords: Bool?
        public var keyterm: [String]?
        public var keywords: Deepgram.V1ListenPostParametersKeywordsForm?
        public var language: String?
        public var languageHint: Deepgram.V1ListenPostParametersLanguageHintForm?
        public var measurements: Bool?
        public var model: String?
        public var multichannel: Bool?
        public var numerals: Bool?
        public var paragraphs: Bool?
        public var profanityFilter: Bool?
        public var punctuate: Bool?
        public var redact: Deepgram.V1ListenPostParametersRedactForm?
        public var redactUsage: Bool?
        public var replace: Deepgram.V1ListenPostParametersReplaceForm?
        public var search: Deepgram.V1ListenPostParametersSearchForm?
        public var smartFormat: Bool?
        public var utterances: Bool?
        public var uttSplit: Double?
        public var version: String?
        public var mipOptOut: Bool?

        public init(
            callback: String? = nil,
            callbackMethod: DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.CallbackMethod? = nil,
            extra: Deepgram.V1ListenPostParametersExtraForm? = nil,
            sentiment: Bool? = nil,
            summarize: Deepgram.V1ListenPostParametersSummarizeForm? = nil,
            tag: Deepgram.V1ListenPostParametersTagForm? = nil,
            topics: Bool? = nil,
            customTopic: Deepgram.V1ListenPostParametersCustomTopicForm? = nil,
            customTopicMode: DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.CustomTopicMode? = nil,
            intents: Bool? = nil,
            customIntent: Deepgram.V1ListenPostParametersCustomIntentForm? = nil,
            customIntentMode: DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.CustomIntentMode? = nil,
            detectEntities: Bool? = nil,
            detectLanguage: Deepgram.V1ListenPostParametersDetectLanguageForm? = nil,
            diarize: Bool? = nil,
            diarizeModel: DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.DiarizeModel? = nil,
            dictation: Bool? = nil,
            encoding: DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.Encoding? = nil,
            fillerWords: Bool? = nil,
            keyterm: [String]? = nil,
            keywords: Deepgram.V1ListenPostParametersKeywordsForm? = nil,
            language: String? = nil,
            languageHint: Deepgram.V1ListenPostParametersLanguageHintForm? = nil,
            measurements: Bool? = nil,
            model: String? = nil,
            multichannel: Bool? = nil,
            numerals: Bool? = nil,
            paragraphs: Bool? = nil,
            profanityFilter: Bool? = nil,
            punctuate: Bool? = nil,
            redact: Deepgram.V1ListenPostParametersRedactForm? = nil,
            redactUsage: Bool? = nil,
            replace: Deepgram.V1ListenPostParametersReplaceForm? = nil,
            search: Deepgram.V1ListenPostParametersSearchForm? = nil,
            smartFormat: Bool? = nil,
            utterances: Bool? = nil,
            uttSplit: Double? = nil,
            version: String? = nil,
            mipOptOut: Bool? = nil
        ) {
            self.callback = callback
            self.callbackMethod = callbackMethod
            self.extra = extra
            self.sentiment = sentiment
            self.summarize = summarize
            self.tag = tag
            self.topics = topics
            self.customTopic = customTopic
            self.customTopicMode = customTopicMode
            self.intents = intents
            self.customIntent = customIntent
            self.customIntentMode = customIntentMode
            self.detectEntities = detectEntities
            self.detectLanguage = detectLanguage
            self.diarize = diarize
            self.diarizeModel = diarizeModel
            self.dictation = dictation
            self.encoding = encoding
            self.fillerWords = fillerWords
            self.keyterm = keyterm
            self.keywords = keywords
            self.language = language
            self.languageHint = languageHint
            self.measurements = measurements
            self.model = model
            self.multichannel = multichannel
            self.numerals = numerals
            self.paragraphs = paragraphs
            self.profanityFilter = profanityFilter
            self.punctuate = punctuate
            self.redact = redact
            self.redactUsage = redactUsage
            self.replace = replace
            self.search = search
            self.smartFormat = smartFormat
            self.utterances = utterances
            self.uttSplit = uttSplit
            self.version = version
            self.mipOptOut = mipOptOut
        }
    }
}

extension DeepgramContracts.API.V1.Listen.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscribeURL: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.url = url
        }
    }
}

extension DeepgramContracts.API.V1.Listen.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TranscribeFileQuery: Hashable, Sendable, Form.Coded {
        public var callback: String?
        public var callbackMethod: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.CallbackMethod?
        public var extra: Deepgram.V1ListenPostParametersExtraForm?
        public var sentiment: Bool?
        public var summarize: Deepgram.V1ListenPostParametersSummarizeForm?
        public var tag: Deepgram.V1ListenPostParametersTagForm?
        public var topics: Bool?
        public var customTopic: Deepgram.V1ListenPostParametersCustomTopicForm?
        public var customTopicMode: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.CustomTopicMode?
        public var intents: Bool?
        public var customIntent: Deepgram.V1ListenPostParametersCustomIntentForm?
        public var customIntentMode: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.CustomIntentMode?
        public var detectEntities: Bool?
        public var detectLanguage: Deepgram.V1ListenPostParametersDetectLanguageForm?
        public var diarize: Bool?
        public var diarizeModel: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.DiarizeModel?
        public var dictation: Bool?
        public var encoding: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.Encoding?
        public var fillerWords: Bool?
        public var keyterm: [String]?
        public var keywords: Deepgram.V1ListenPostParametersKeywordsForm?
        public var language: String?
        public var languageHint: Deepgram.V1ListenPostParametersLanguageHintForm?
        public var measurements: Bool?
        public var model: String?
        public var multichannel: Bool?
        public var numerals: Bool?
        public var paragraphs: Bool?
        public var profanityFilter: Bool?
        public var punctuate: Bool?
        public var redact: Deepgram.V1ListenPostParametersRedactForm?
        public var redactUsage: Bool?
        public var replace: Deepgram.V1ListenPostParametersReplaceForm?
        public var search: Deepgram.V1ListenPostParametersSearchForm?
        public var smartFormat: Bool?
        public var utterances: Bool?
        public var uttSplit: Double?
        public var version: String?
        public var mipOptOut: Bool?

        public init(
            callback: String? = nil,
            callbackMethod: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.CallbackMethod? = nil,
            extra: Deepgram.V1ListenPostParametersExtraForm? = nil,
            sentiment: Bool? = nil,
            summarize: Deepgram.V1ListenPostParametersSummarizeForm? = nil,
            tag: Deepgram.V1ListenPostParametersTagForm? = nil,
            topics: Bool? = nil,
            customTopic: Deepgram.V1ListenPostParametersCustomTopicForm? = nil,
            customTopicMode: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.CustomTopicMode? = nil,
            intents: Bool? = nil,
            customIntent: Deepgram.V1ListenPostParametersCustomIntentForm? = nil,
            customIntentMode: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.CustomIntentMode? = nil,
            detectEntities: Bool? = nil,
            detectLanguage: Deepgram.V1ListenPostParametersDetectLanguageForm? = nil,
            diarize: Bool? = nil,
            diarizeModel: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.DiarizeModel? = nil,
            dictation: Bool? = nil,
            encoding: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.Encoding? = nil,
            fillerWords: Bool? = nil,
            keyterm: [String]? = nil,
            keywords: Deepgram.V1ListenPostParametersKeywordsForm? = nil,
            language: String? = nil,
            languageHint: Deepgram.V1ListenPostParametersLanguageHintForm? = nil,
            measurements: Bool? = nil,
            model: String? = nil,
            multichannel: Bool? = nil,
            numerals: Bool? = nil,
            paragraphs: Bool? = nil,
            profanityFilter: Bool? = nil,
            punctuate: Bool? = nil,
            redact: Deepgram.V1ListenPostParametersRedactForm? = nil,
            redactUsage: Bool? = nil,
            replace: Deepgram.V1ListenPostParametersReplaceForm? = nil,
            search: Deepgram.V1ListenPostParametersSearchForm? = nil,
            smartFormat: Bool? = nil,
            utterances: Bool? = nil,
            uttSplit: Double? = nil,
            version: String? = nil,
            mipOptOut: Bool? = nil
        ) {
            self.callback = callback
            self.callbackMethod = callbackMethod
            self.extra = extra
            self.sentiment = sentiment
            self.summarize = summarize
            self.tag = tag
            self.topics = topics
            self.customTopic = customTopic
            self.customTopicMode = customTopicMode
            self.intents = intents
            self.customIntent = customIntent
            self.customIntentMode = customIntentMode
            self.detectEntities = detectEntities
            self.detectLanguage = detectLanguage
            self.diarize = diarize
            self.diarizeModel = diarizeModel
            self.dictation = dictation
            self.encoding = encoding
            self.fillerWords = fillerWords
            self.keyterm = keyterm
            self.keywords = keywords
            self.language = language
            self.languageHint = languageHint
            self.measurements = measurements
            self.model = model
            self.multichannel = multichannel
            self.numerals = numerals
            self.paragraphs = paragraphs
            self.profanityFilter = profanityFilter
            self.punctuate = punctuate
            self.redact = redact
            self.redactUsage = redactUsage
            self.replace = replace
            self.search = search
            self.smartFormat = smartFormat
            self.utterances = utterances
            self.uttSplit = uttSplit
            self.version = version
            self.mipOptOut = mipOptOut
        }
    }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.CallbackMethod {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.CustomTopicMode {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.CustomIntentMode {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.DiarizeModel {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery.Encoding {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case post = "POST"
        case put = "PUT"
    }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery {
    public enum CustomTopicMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case extended
        case strict
    }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery {
    public enum CustomIntentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case extended
        case strict
    }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery {
    public enum DiarizeModel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case latest
        case v1
        case v2
    }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery {
    public enum Encoding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case linear16
        case flac
        case mulaw
        case amrNb = "amr-nb"
        case amrWb = "amr-wb"
        case opus
        case speex
        case g729
    }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.CallbackMethod {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.CustomTopicMode {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.CustomIntentMode {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.DiarizeModel {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery.Encoding {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case post = "POST"
        case put = "PUT"
    }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery {
    public enum CustomTopicMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case extended
        case strict
    }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery {
    public enum CustomIntentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case extended
        case strict
    }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery {
    public enum DiarizeModel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case latest
        case v1
        case v2
    }
}

extension DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery {
    public enum Encoding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case linear16
        case flac
        case mulaw
        case amrNb = "amr-nb"
        case amrWb = "amr-wb"
        case opus
        case speex
        case g729
    }
}
