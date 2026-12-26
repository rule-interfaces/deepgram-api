public import Coder
public import Deepgram_Types
public import IETF_RFC_3339

extension Deepgram.Path.V1.Project.Billing {
    public struct Breakdown: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project.Billing {
    public var breakdown: Deepgram.Path.V1.Project.Billing.Breakdown { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.Billing.Breakdown {
    public func get(
        start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        accessor: String? = nil,
        deployment: DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery.Deployment? = nil,
        tag: String? = nil,
        lineItem: String? = nil,
        grouping: [DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery.Grouping]? = nil
    ) async throws(Deepgram.Failure) -> Deepgram.BillingBreakdownV1Response {
        try await self.contract.v1.projects.billing.breakdown.get(
            projectId: self.projectId,
            DeepgramContracts.API.V1.Projects.Billing.Breakdown.Request.GetQuery(start: start, end: end, accessor: accessor, deployment: deployment, tag: tag, lineItem: lineItem, grouping: grouping)
        )
    }
}
