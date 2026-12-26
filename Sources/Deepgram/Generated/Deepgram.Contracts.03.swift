public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DeepgramContracts.API.V1.Agent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var think: DeepgramContracts.API.V1.Agent.Settings.Think { get }
        }
    }
}

extension DeepgramContracts.API.V1.Agent.Settings: HTTP.Interface {}
