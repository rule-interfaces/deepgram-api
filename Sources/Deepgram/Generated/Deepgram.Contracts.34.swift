public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DeepgramContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var speak: DeepgramContracts.API.V2.Speak { get }
        }
    }
}

extension DeepgramContracts.API.V2: HTTP.Interface {}
