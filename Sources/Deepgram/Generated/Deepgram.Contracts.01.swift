public import Deepgram_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DeepgramContracts.API.V1.Agent.Settings.Think {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Deepgram.Failure) -> Deepgram.AgentThinkModelsV1Response
        }
    }
}

extension DeepgramContracts.API.V1.Agent.Settings.Think.Models: HTTP.Interface {}

extension DeepgramContracts.API.V1.Agent.Settings.Think.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agent/settings/think/models"
        HTTP.Target.Origin("https://agent.deepgram.com")
    }
}
