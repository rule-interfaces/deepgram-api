public import Deepgram_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DeepgramContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balances: Balances.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(Deepgram.Failure) -> Deepgram.ListProjectBalancesV1Response
            func get(projectId: String, balanceId: String) async throws(Deepgram.Failure) -> Deepgram.GetProjectBalanceV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Balances: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Balances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "balances"
    }
}

extension DeepgramContracts.API.V1.Projects.Balances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "balances"
        \.balanceId
    }
}
