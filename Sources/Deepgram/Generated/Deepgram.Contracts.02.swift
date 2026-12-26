public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DeepgramContracts.API.V1.Agent.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Think: Think.Interface, Sendable {
        public protocol Interface {
            var models: DeepgramContracts.API.V1.Agent.Settings.Think.Models { get }
        }
    }
}

extension DeepgramContracts.API.V1.Agent.Settings.Think: HTTP.Interface {}
