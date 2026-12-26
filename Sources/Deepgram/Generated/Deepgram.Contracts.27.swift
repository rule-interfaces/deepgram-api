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

extension DeepgramContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Speak: Speak.Interface, Sendable {
        public protocol Interface {
            func generate(_ query: DeepgramContracts.API.V1.Speak.Request.GenerateQuery, _ request: DeepgramContracts.API.V1.Speak.Request.Generate) async throws(Deepgram.Failure) -> [Byte]
        }
    }
}

extension DeepgramContracts.API.V1.Speak: HTTP.Interface {}

extension DeepgramContracts.API.V1.Speak.Generate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/speak"
        HTTP.Query.form(DeepgramContracts.API.V1.Speak.Request.GenerateQuery.self)
        HTTP.Body.json(DeepgramContracts.API.V1.Speak.Request.Generate.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Deepgram.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Deepgram.Failure.refusal)
    }
}

extension DeepgramContracts.API.V1.Speak {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Speak.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GenerateQuery: Hashable, Sendable, Form.Coded {
        public var callback: String?
        public var callbackMethod: DeepgramContracts.API.V1.Speak.Request.GenerateQuery.CallbackMethod?
        public var mipOptOut: Bool?
        public var tag: Deepgram.V1SpeakPostParametersTagForm?
        public var bitRate: Deepgram.V1SpeakPostParametersBitRateForm?
        public var container: String?
        public var encoding: String?
        public var model: DeepgramContracts.API.V1.Speak.Request.GenerateQuery.Model?
        public var sampleRate: String?
        public var speed: Double?

        public init(
            callback: String? = nil,
            callbackMethod: DeepgramContracts.API.V1.Speak.Request.GenerateQuery.CallbackMethod? = nil,
            mipOptOut: Bool? = nil,
            tag: Deepgram.V1SpeakPostParametersTagForm? = nil,
            bitRate: Deepgram.V1SpeakPostParametersBitRateForm? = nil,
            container: String? = nil,
            encoding: String? = nil,
            model: DeepgramContracts.API.V1.Speak.Request.GenerateQuery.Model? = nil,
            sampleRate: String? = nil,
            speed: Double? = nil
        ) {
            self.callback = callback
            self.callbackMethod = callbackMethod
            self.mipOptOut = mipOptOut
            self.tag = tag
            self.bitRate = bitRate
            self.container = container
            self.encoding = encoding
            self.model = model
            self.sampleRate = sampleRate
            self.speed = speed
        }
    }
}

extension DeepgramContracts.API.V1.Speak.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generate: Hashable, Sendable, JSON.Coded {
        public var text: String

        public init(text: String) {
            self.text = text
        }
    }
}

extension DeepgramContracts.API.V1.Speak.Request.GenerateQuery.CallbackMethod {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Speak.Request.GenerateQuery.Model {
    public var description: String { rawValue }
}

extension DeepgramContracts.API.V1.Speak.Request.GenerateQuery {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case post = "POST"
        case put = "PUT"
    }
}

extension DeepgramContracts.API.V1.Speak.Request.GenerateQuery {
    public enum Model: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auraAngusEn = "aura-angus-en"
        case auraArcasEn = "aura-arcas-en"
        case auraAsteriaEn = "aura-asteria-en"
        case auraAthenaEn = "aura-athena-en"
        case auraHeliosEn = "aura-helios-en"
        case auraHeraEn = "aura-hera-en"
        case auraLunaEn = "aura-luna-en"
        case auraOrionEn = "aura-orion-en"
        case auraOrpheusEn = "aura-orpheus-en"
        case auraPerseusEn = "aura-perseus-en"
        case auraStellaEn = "aura-stella-en"
        case auraZeusEn = "aura-zeus-en"
        case aura2AmaltheaEn = "aura-2-amalthea-en"
        case aura2AndromedaEn = "aura-2-andromeda-en"
        case aura2ApolloEn = "aura-2-apollo-en"
        case aura2ArcasEn = "aura-2-arcas-en"
        case aura2AriesEn = "aura-2-aries-en"
        case aura2AsteriaEn = "aura-2-asteria-en"
        case aura2AthenaEn = "aura-2-athena-en"
        case aura2AtlasEn = "aura-2-atlas-en"
        case aura2AuroraEn = "aura-2-aurora-en"
        case aura2CallistaEn = "aura-2-callista-en"
        case aura2CoraEn = "aura-2-cora-en"
        case aura2CordeliaEn = "aura-2-cordelia-en"
        case aura2DeliaEn = "aura-2-delia-en"
        case aura2DracoEn = "aura-2-draco-en"
        case aura2ElectraEn = "aura-2-electra-en"
        case aura2HarmoniaEn = "aura-2-harmonia-en"
        case aura2HelenaEn = "aura-2-helena-en"
        case aura2HeraEn = "aura-2-hera-en"
        case aura2HermesEn = "aura-2-hermes-en"
        case aura2HyperionEn = "aura-2-hyperion-en"
        case aura2IrisEn = "aura-2-iris-en"
        case aura2JanusEn = "aura-2-janus-en"
        case aura2JunoEn = "aura-2-juno-en"
        case aura2JupiterEn = "aura-2-jupiter-en"
        case aura2LunaEn = "aura-2-luna-en"
        case aura2MarsEn = "aura-2-mars-en"
        case aura2MinervaEn = "aura-2-minerva-en"
        case aura2NeptuneEn = "aura-2-neptune-en"
        case aura2OdysseusEn = "aura-2-odysseus-en"
        case aura2OpheliaEn = "aura-2-ophelia-en"
        case aura2OrionEn = "aura-2-orion-en"
        case aura2OrpheusEn = "aura-2-orpheus-en"
        case aura2PandoraEn = "aura-2-pandora-en"
        case aura2PhoebeEn = "aura-2-phoebe-en"
        case aura2PlutoEn = "aura-2-pluto-en"
        case aura2SaturnEn = "aura-2-saturn-en"
        case aura2SeleneEn = "aura-2-selene-en"
        case aura2ThaliaEn = "aura-2-thalia-en"
        case aura2TheiaEn = "aura-2-theia-en"
        case aura2VestaEn = "aura-2-vesta-en"
        case aura2ZeusEn = "aura-2-zeus-en"
        case aura2AgustinaEs = "aura-2-agustina-es"
        case aura2AlvaroEs = "aura-2-alvaro-es"
        case aura2AntoniaEs = "aura-2-antonia-es"
        case aura2AquilaEs = "aura-2-aquila-es"
        case aura2CarinaEs = "aura-2-carina-es"
        case aura2CelesteEs = "aura-2-celeste-es"
        case aura2DianaEs = "aura-2-diana-es"
        case aura2EstrellaEs = "aura-2-estrella-es"
        case aura2GloriaEs = "aura-2-gloria-es"
        case aura2JavierEs = "aura-2-javier-es"
        case aura2LucianoEs = "aura-2-luciano-es"
        case aura2NestorEs = "aura-2-nestor-es"
        case aura2OliviaEs = "aura-2-olivia-es"
        case aura2SelenaEs = "aura-2-selena-es"
        case aura2SilviaEs = "aura-2-silvia-es"
        case aura2SirioEs = "aura-2-sirio-es"
        case aura2ValerioEs = "aura-2-valerio-es"
        case aura2AureliaDe = "aura-2-aurelia-de"
        case aura2ElaraDe = "aura-2-elara-de"
        case aura2FabianDe = "aura-2-fabian-de"
        case aura2JuliusDe = "aura-2-julius-de"
        case aura2KaraDe = "aura-2-kara-de"
        case aura2LaraDe = "aura-2-lara-de"
        case aura2ViktoriaDe = "aura-2-viktoria-de"
        case aura2BeatrixNl = "aura-2-beatrix-nl"
        case aura2CorneliaNl = "aura-2-cornelia-nl"
        case aura2DaphneNl = "aura-2-daphne-nl"
        case aura2HestiaNl = "aura-2-hestia-nl"
        case aura2LarsNl = "aura-2-lars-nl"
        case aura2LedaNl = "aura-2-leda-nl"
        case aura2RheaNl = "aura-2-rhea-nl"
        case aura2RomanNl = "aura-2-roman-nl"
        case aura2SanderNl = "aura-2-sander-nl"
        case aura2AgatheFr = "aura-2-agathe-fr"
        case aura2HectorFr = "aura-2-hector-fr"
        case aura2CesareIt = "aura-2-cesare-it"
        case aura2CinziaIt = "aura-2-cinzia-it"
        case aura2DemetraIt = "aura-2-demetra-it"
        case aura2DionisioIt = "aura-2-dionisio-it"
        case aura2ElioIt = "aura-2-elio-it"
        case aura2FlavioIt = "aura-2-flavio-it"
        case aura2LiviaIt = "aura-2-livia-it"
        case aura2MaiaIt = "aura-2-maia-it"
        case aura2MeliaIt = "aura-2-melia-it"
        case aura2AmaJa = "aura-2-ama-ja"
        case aura2EbisuJa = "aura-2-ebisu-ja"
        case aura2FujinJa = "aura-2-fujin-ja"
        case aura2IzanamiJa = "aura-2-izanami-ja"
        case aura2UzumeJa = "aura-2-uzume-ja"
    }
}
