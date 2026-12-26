public import Coder
public import Deepgram_Types
import Form_IETF_RFC_3339
public import IETF_RFC_3339

extension Deepgram.Path.V1.Project.Billing {
    public struct Fields: Sendable {
        package let contract: DeepgramContracts.API
        package let projectId: String
    }
}

extension Deepgram.Path.V1.Project.Billing {
    public var fields: Deepgram.Path.V1.Project.Billing.Fields { .init(contract: contract, projectId: projectId) }
}

extension Deepgram.Path.V1.Project.Billing.Fields {
    public func list(
        start: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Deepgram.Failure) -> Deepgram.ListBillingFieldsV1Response {
        try await self.contract.v1.projects.billing.fields.list(projectId: self.projectId, DeepgramContracts.API.V1.Projects.Billing.Fields.Request.ListQuery(start: start, end: end))
    }
}
