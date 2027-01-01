public import Byte
public import Deepgram_Types

extension Deepgram.Path.V2 {
    public struct Speak: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V2 {
    public var speak: Deepgram.Path.V2.Speak { .init(contract: contract) }
}

extension Deepgram.Path.V2.Speak {
    public func generate(
        model: String,
        text: String,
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
    ) async throws(Deepgram.Failure) -> [Byte] {
        try await self.contract.v2.speak.generate(
            DeepgramContracts.API.V2.Speak.Request.GenerateQuery(
                model: model,
                callback: callback,
                callbackMethod: callbackMethod,
                mipOptOut: mipOptOut,
                tag: tag,
                bitRate: bitRate,
                container: container,
                encoding: encoding,
                expressivity: expressivity,
                normalizeVolume: normalizeVolume,
                sampleRate: sampleRate,
                speed: speed,
                priority: priority
            ),
            DeepgramContracts.API.V2.Speak.Request.Generate(text: text)
        )
    }
}
