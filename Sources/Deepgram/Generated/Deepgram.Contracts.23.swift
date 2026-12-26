public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DeepgramContracts.API.V1.Projects.SelfHosted {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Distribution: Distribution.Interface, Sendable {
        public protocol Interface {
            var credentials: DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials { get }
        }
    }
}

extension DeepgramContracts.API.V1.Projects.SelfHosted.Distribution: HTTP.Interface {}
