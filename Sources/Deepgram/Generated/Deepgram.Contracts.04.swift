public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DeepgramContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agent: Agent.Interface, Sendable {
        public protocol Interface {
            var settings: DeepgramContracts.API.V1.Agent.Settings { get }
        }
    }
}

extension DeepgramContracts.API.V1.Agent: HTTP.Interface {}
