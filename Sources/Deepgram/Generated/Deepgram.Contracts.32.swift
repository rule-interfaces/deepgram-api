public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DeepgramContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var agent: DeepgramContracts.API.V1.Agent { get }
            var projects: DeepgramContracts.API.V1.Projects { get }
            var listen: DeepgramContracts.API.V1.Listen { get }
            var speak: DeepgramContracts.API.V1.Speak { get }
            var read: DeepgramContracts.API.V1.Read { get }
            var models: DeepgramContracts.API.V1.Models { get }
            var auth: DeepgramContracts.API.V1.Auth { get }
        }
    }
}

extension DeepgramContracts.API.V1: HTTP.Interface {}
