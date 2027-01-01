public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVehiclesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Automotive: Automotive.Interface, Sendable {
        public protocol Interface {
            var vehicles: AmazonSellingPartnerVehiclesContracts.API.Automotive.Vehicles { get }
        }
    }
}

extension AmazonSellingPartnerVehiclesContracts.API.Automotive: HTTP.Interface {}
