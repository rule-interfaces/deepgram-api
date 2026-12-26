public import Deepgram_Types

extension Deepgram.Path.V1.Project.SelfHosted {
    public struct Distribution: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project.SelfHosted {
    public var distribution: Deepgram.Path.V1.Project.SelfHosted.Distribution { .init(contract: contract, projectId: projectId) }
}
