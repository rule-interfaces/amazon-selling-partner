public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVehiclesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var automotive: AmazonSellingPartnerVehiclesContracts.API.Automotive { get }
        }
    }
}

extension AmazonSellingPartnerVehiclesContracts.API: HTTP.Interface {}
