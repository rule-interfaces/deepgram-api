public import Deepgram_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DeepgramContracts.API.V1.Projects.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scopes: Scopes.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, memberId: String) async throws(Deepgram.Failure) -> Deepgram.ListProjectMemberScopesV1Response
            func update(
                projectId: String,
                memberId: String,
                _ request: DeepgramContracts.API.V1.Projects.Members.Scopes.Request.Update
            ) async throws(Deepgram.Failure) -> Deepgram.UpdateProjectMemberScopesV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Members.Scopes: HTTP.Interface {}

extension DeepgramContracts.API.V1.Projects.Members.Scopes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "members"
        \.memberId
        "scopes"
    }
}

extension DeepgramContracts.API.V1.Projects.Members.Scopes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.projectId
        "members"
        \.memberId
        "scopes"
        HTTP.Body.json(DeepgramContracts.API.V1.Projects.Members.Scopes.Request.Update.self)
    }
}

extension DeepgramContracts.API.V1.Projects.Members.Scopes {
    public enum Request {}
}

extension DeepgramContracts.API.V1.Projects.Members.Scopes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var scope: String

        public init(scope: String) {
            self.scope = scope
        }
    }
}
