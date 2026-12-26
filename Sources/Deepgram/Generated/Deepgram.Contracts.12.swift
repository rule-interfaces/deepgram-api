public import Deepgram_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DeepgramContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(Deepgram.Failure) -> Deepgram.ListProjectInvitesV1Response
            func create(projectId: String, _ request: DeepgramContracts.API.V1.Projects.Invites.Request.Create) async throws(Deepgram.Failure) -> Deepgram.CreateProjectInviteV1Response
            func delete(projectId: String, email: String) async throws(Deepgram.Failure) -> Deepgram.DeleteProjectInviteV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Invites: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Invites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "invites"
    }
}

extension DeepgramContracts.API.V1.Projects.Invites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "invites"
        HTTP.Body.json(DeepgramContracts.API.V1.Projects.Invites.Request.Create.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Invites.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "invites"
        \.email
    }
}

extension DeepgramContracts.API.V1.Projects.Invites {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.Invites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var scope: String

        public init(email: String, scope: String) {
            self.email = email
            self.scope = scope
        }
    }
}
