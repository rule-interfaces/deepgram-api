public import Deepgram_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DeepgramContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Leave: Leave.Interface, Sendable {
        public protocol Interface {
            func delete(projectId: String) async throws(Deepgram.Failure) -> Deepgram.LeaveProjectV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Leave: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Leave.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "leave"
    }
}
