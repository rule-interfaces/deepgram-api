public import Coder
public import Deepgram_Types
public import IETF_RFC_3339

extension Deepgram.Path.V1.Project {
    public struct Requests: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project {
    public var requests: Deepgram.Path.V1.Project.Requests { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.Requests {
    public func list(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Double? = nil,
        page: Double? = nil,
        accessor: String? = nil,
        requestId: String? = nil,
        deployment: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Deployment? = nil,
        endpoint: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Endpoint? = nil,
        method: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Method? = nil,
        status: DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery.Status? = nil
    ) async throws(Deepgram.Failure) -> Deepgram.ListProjectRequestsV1Response {
        try await self.contract.v1.projects.requests.list(
            projectId: self.projectId,
            DeepgramContracts.API.V1.Projects.Requests.Request.ListQuery(
                start: start,
                end: end,
                limit: limit,
                page: page,
                accessor: accessor,
                requestId: requestId,
                deployment: deployment,
                endpoint: endpoint,
                method: method,
                status: status
            )
        )
    }
}
