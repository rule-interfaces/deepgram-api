public import Coder
public import Deepgram_Types
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension DeepgramContracts.API.V1.Projects.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Breakdown: Breakdown.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String, _ query: DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery) async throws(Deepgram.Failure) -> Deepgram.UsageBreakdownV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Usage.Breakdown: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Usage.Breakdown.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "usage/breakdown"
        HTTP.Query.form(DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Usage.Breakdown {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var grouping: DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Grouping?
        public var accessor: String?
        public var alternatives: Bool?
        public var callbackMethod: Bool?
        public var callback: Bool?
        public var channels: Bool?
        public var customIntentMode: Bool?
        public var customIntent: Bool?
        public var customTopicMode: Bool?
        public var customTopic: Bool?
        public var deployment: DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Deployment?
        public var detectEntities: Bool?
        public var detectLanguage: Bool?
        public var diarize: Bool?
        public var dictation: Bool?
        public var encoding: Bool?
        public var endpoint: DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Endpoint?
        public var extra: Bool?
        public var fillerWords: Bool?
        public var intents: Bool?
        public var keyterm: Bool?
        public var keywords: Bool?
        public var language: Bool?
        public var measurements: Bool?
        public var method: DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Method?
        public var model: String?
        public var multichannel: Bool?
        public var numerals: Bool?
        public var paragraphs: Bool?
        public var profanityFilter: Bool?
        public var punctuate: Bool?
        public var redact: Bool?
        public var replace: Bool?
        public var sampleRate: Bool?
        public var search: Bool?
        public var sentiment: Bool?
        public var smartFormat: Bool?
        public var summarize: Bool?
        public var tag: String?
        public var topics: Bool?
        public var uttSplit: Bool?
        public var utterances: Bool?
        public var version: Bool?

        public init(
            start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            grouping: DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Grouping? = nil,
            accessor: String? = nil,
            alternatives: Bool? = nil,
            callbackMethod: Bool? = nil,
            callback: Bool? = nil,
            channels: Bool? = nil,
            customIntentMode: Bool? = nil,
            customIntent: Bool? = nil,
            customTopicMode: Bool? = nil,
            customTopic: Bool? = nil,
            deployment: DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Deployment? = nil,
            detectEntities: Bool? = nil,
            detectLanguage: Bool? = nil,
            diarize: Bool? = nil,
            dictation: Bool? = nil,
            encoding: Bool? = nil,
            endpoint: DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Endpoint? = nil,
            extra: Bool? = nil,
            fillerWords: Bool? = nil,
            intents: Bool? = nil,
            keyterm: Bool? = nil,
            keywords: Bool? = nil,
            language: Bool? = nil,
            measurements: Bool? = nil,
            method: DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Method? = nil,
            model: String? = nil,
            multichannel: Bool? = nil,
            numerals: Bool? = nil,
            paragraphs: Bool? = nil,
            profanityFilter: Bool? = nil,
            punctuate: Bool? = nil,
            redact: Bool? = nil,
            replace: Bool? = nil,
            sampleRate: Bool? = nil,
            search: Bool? = nil,
            sentiment: Bool? = nil,
            smartFormat: Bool? = nil,
            summarize: Bool? = nil,
            tag: String? = nil,
            topics: Bool? = nil,
            uttSplit: Bool? = nil,
            utterances: Bool? = nil,
            version: Bool? = nil
        ) {
            self.start = start
            self.end = end
            self.grouping = grouping
            self.accessor = accessor
            self.alternatives = alternatives
            self.callbackMethod = callbackMethod
            self.callback = callback
            self.channels = channels
            self.customIntentMode = customIntentMode
            self.customIntent = customIntent
            self.customTopicMode = customTopicMode
            self.customTopic = customTopic
            self.deployment = deployment
            self.detectEntities = detectEntities
            self.detectLanguage = detectLanguage
            self.diarize = diarize
            self.dictation = dictation
            self.encoding = encoding
            self.endpoint = endpoint
            self.extra = extra
            self.fillerWords = fillerWords
            self.intents = intents
            self.keyterm = keyterm
            self.keywords = keywords
            self.language = language
            self.measurements = measurements
            self.method = method
            self.model = model
            self.multichannel = multichannel
            self.numerals = numerals
            self.paragraphs = paragraphs
            self.profanityFilter = profanityFilter
            self.punctuate = punctuate
            self.redact = redact
            self.replace = replace
            self.sampleRate = sampleRate
            self.search = search
            self.sentiment = sentiment
            self.smartFormat = smartFormat
            self.summarize = summarize
            self.tag = tag
            self.topics = topics
            self.uttSplit = uttSplit
            self.utterances = utterances
            self.version = version
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Grouping {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Deployment {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Endpoint {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery.Method {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery {
    public enum Grouping: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessor
        case endpoint
        case featureSet = "feature_set"
        case models
        case method
        case tags
        case deployment
    }
}

extension DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery {
    public enum Deployment: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hosted
        case beta
        case selfHosted = "self-hosted"
    }
}

extension DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery {
    public enum Endpoint: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case listen
        case read
        case speak
        case agent
    }
}

extension DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery {
    public enum Method: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sync
        case async
        case streaming
    }
}
