public import Deepgram_Types

extension Deepgram.Path.V1.Project {
    public struct Billing: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project {
    public var billing: Deepgram.Path.V1.Project.Billing { .init(contract: contract, projectId: projectId) }
}
