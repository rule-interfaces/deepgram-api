public import Coder
public import Deepgram_Types
public import IETF_RFC_3339

extension Deepgram.Path.V1.Project.Usage {
    public struct Breakdown: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project.Usage {
    public var breakdown: Deepgram.Path.V1.Project.Usage.Breakdown { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.Usage.Breakdown {
    public func get(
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
    ) async throws(Deepgram.Failure) -> Deepgram.UsageBreakdownV1Response {
        try await self.contract.v1.projects.usage.breakdown.get(
            projectId: self.projectId,
            DeepgramContracts.API.V1.Projects.Usage.Breakdown.Request.GetQuery(
                start: start,
                end: end,
                grouping: grouping,
                accessor: accessor,
                alternatives: alternatives,
                callbackMethod: callbackMethod,
                callback: callback,
                channels: channels,
                customIntentMode: customIntentMode,
                customIntent: customIntent,
                customTopicMode: customTopicMode,
                customTopic: customTopic,
                deployment: deployment,
                detectEntities: detectEntities,
                detectLanguage: detectLanguage,
                diarize: diarize,
                dictation: dictation,
                encoding: encoding,
                endpoint: endpoint,
                extra: extra,
                fillerWords: fillerWords,
                intents: intents,
                keyterm: keyterm,
                keywords: keywords,
                language: language,
                measurements: measurements,
                method: method,
                model: model,
                multichannel: multichannel,
                numerals: numerals,
                paragraphs: paragraphs,
                profanityFilter: profanityFilter,
                punctuate: punctuate,
                redact: redact,
                replace: replace,
                sampleRate: sampleRate,
                search: search,
                sentiment: sentiment,
                smartFormat: smartFormat,
                summarize: summarize,
                tag: tag,
                topics: topics,
                uttSplit: uttSplit,
                utterances: utterances,
                version: version
            )
        )
    }
}
