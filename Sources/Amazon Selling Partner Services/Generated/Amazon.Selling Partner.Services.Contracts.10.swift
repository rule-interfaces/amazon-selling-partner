public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerServicesContracts.API.ServiceResources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Capacity: Capacity.Interface, Sendable {
        public protocol Interface {
            var range: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Range { get }
            var fixed: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity.Fixed { get }
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity: HTTP.Interface {}
