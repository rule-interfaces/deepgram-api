public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DeepgramContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var breakdown: DeepgramContracts.API.V1.Projects.Billing.Breakdown { get }
            var fields: DeepgramContracts.API.V1.Projects.Billing.Fields { get }
        }
    }
}

extension DeepgramContracts.API.V1.Projects.Billing: HTTP.Interface {}
