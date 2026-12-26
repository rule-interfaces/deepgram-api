public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DeepgramContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SelfHosted: SelfHosted.Interface, Sendable {
        public protocol Interface {
            var distribution: DeepgramContracts.API.V1.Projects.SelfHosted.Distribution { get }
        }
    }
}

extension DeepgramContracts.API.V1.Projects.SelfHosted: HTTP.Interface {}
