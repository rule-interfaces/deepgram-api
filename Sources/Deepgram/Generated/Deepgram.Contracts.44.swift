public import Byte
public import Deepgram_Types

extension Deepgram.Path.V1 {
    public struct Speak: Sendable {
        package let contract: DeepgramContracts.API
    }
}

extension Deepgram.Path.V1 {
    public var speak: Deepgram.Path.V1.Speak { .init(contract: contract) }
}

extension Deepgram.Path.V1.Speak {
    public func generate(
        text: String,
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
    ) async throws(Deepgram.Failure) -> [Byte] {
        try await self.contract.v1.speak.generate(
            DeepgramContracts.API.V1.Speak.Request.GenerateQuery(
                callback: callback,
                callbackMethod: callbackMethod,
                mipOptOut: mipOptOut,
                tag: tag,
                bitRate: bitRate,
                container: container,
                encoding: encoding,
                model: model,
                sampleRate: sampleRate,
                speed: speed
            ),
            DeepgramContracts.API.V1.Speak.Request.Generate(text: text)
        )
    }
}
