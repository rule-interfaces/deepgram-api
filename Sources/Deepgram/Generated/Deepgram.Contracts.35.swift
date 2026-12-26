public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DeepgramContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: DeepgramContracts.API.V1 { get }
            var v2: DeepgramContracts.API.V2 { get }
        }
    }
}

extension DeepgramContracts.API: HTTP.Interface {}
