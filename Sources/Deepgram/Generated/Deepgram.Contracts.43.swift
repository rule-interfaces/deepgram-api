public import Byte
public import Coder
public import Deepgram_Types
public import IETF_RFC_3986

extension Deepgram.Path.V1 {
    public struct Listen: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1 {
    public var listen: Deepgram.Path.V1.Listen { .init(contract: contract) }
}

extension Deepgram.Path.V1.Listen {
    public func transcribeURL(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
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
    ) async throws(Deepgram.Failure) -> Deepgram.TranscriptionResponse {
        try await self.contract.v1.listen.transcribeURL(
            DeepgramContracts.API.V1.Listen.Request.TranscribeURLQuery(
                callback: callback,
                callbackMethod: callbackMethod,
                extra: extra,
                sentiment: sentiment,
                summarize: summarize,
                tag: tag,
                topics: topics,
                customTopic: customTopic,
                customTopicMode: customTopicMode,
                intents: intents,
                customIntent: customIntent,
                customIntentMode: customIntentMode,
                detectEntities: detectEntities,
                detectLanguage: detectLanguage,
                diarize: diarize,
                diarizeModel: diarizeModel,
                dictation: dictation,
                encoding: encoding,
                fillerWords: fillerWords,
                keyterm: keyterm,
                keywords: keywords,
                language: language,
                languageHint: languageHint,
                measurements: measurements,
                model: model,
                multichannel: multichannel,
                numerals: numerals,
                paragraphs: paragraphs,
                profanityFilter: profanityFilter,
                punctuate: punctuate,
                redact: redact,
                redactUsage: redactUsage,
                replace: replace,
                search: search,
                smartFormat: smartFormat,
                utterances: utterances,
                uttSplit: uttSplit,
                version: version,
                mipOptOut: mipOptOut
            ),
            DeepgramContracts.API.V1.Listen.Request.TranscribeURL(url: url)
        )
    }

    public func transcribeFile(_ query: DeepgramContracts.API.V1.Listen.Request.TranscribeFileQuery, _ request: [Byte]) async throws(Deepgram.Failure) -> Deepgram.TranscriptionResponse {
        try await self.contract.v1.listen.transcribeFile(query, request)
    }
}
