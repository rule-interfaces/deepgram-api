public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct SelfHosted: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project {
    public var selfHosted: Deepgram.Path.V1.Project.SelfHosted { .init(contract: contract, projectId: projectId) }
}
