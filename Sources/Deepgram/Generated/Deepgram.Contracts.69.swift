public import Deepgram_Types

extension Deepgram.Path.V1.Project.SelfHosted.Distribution {
    public struct Credential: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
        package let distributionCredentialsId: String
    }
}

extension Deepgram.Path.V1.Project.SelfHosted.Distribution {
    public func credential(_ distributionCredentialsId: String) -> Deepgram.Path.V1.Project.SelfHosted.Distribution.Credential {
        .init(contract: contract, projectId: projectId, distributionCredentialsId: distributionCredentialsId)
    }
}

extension Deepgram.Path.V1.Project.SelfHosted.Distribution.Credential {
    public func get() async throws(Deepgram.Failure) -> Deepgram.GetProjectDistributionCredentialsV1Response {
        try await self.contract.v1.projects.selfHosted.distribution.credentials.get(projectId: self.projectId, distributionCredentialsId: self.distributionCredentialsId)
    }

    public func delete() async throws(Deepgram.Failure) -> Deepgram.GetProjectDistributionCredentialsV1Response {
        try await self.contract.v1.projects.selfHosted.distribution.credentials.delete(projectId: self.projectId, distributionCredentialsId: self.distributionCredentialsId)
    }
}
