public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DeepgramContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var grant: DeepgramContracts.API.V1.Auth.Grant { get }
        }
    }
}

extension DeepgramContracts.API.V1.Auth: HTTP.Interface {}
