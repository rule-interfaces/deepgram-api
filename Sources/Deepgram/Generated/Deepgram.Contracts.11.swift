public import Deepgram_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DeepgramContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var scopes: DeepgramContracts.API.V1.Projects.Members.Scopes { get }
            func list(projectId: String) async throws(Deepgram.Failure) -> Deepgram.ListProjectMembersV1Response
            func delete(projectId: String, memberId: String) async throws(Deepgram.Failure) -> Deepgram.DeleteProjectMemberV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Members: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "members"
    }
}

extension DeepgramContracts.API.V1.Projects.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "members"
        \.memberId
    }
}
