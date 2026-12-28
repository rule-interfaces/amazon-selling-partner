public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerServicesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceResources: ServiceResources.Interface, Sendable {
        public protocol Interface {
            var capacity: AmazonSellingPartnerServicesContracts.API.ServiceResources.Capacity { get }
            var schedules: AmazonSellingPartnerServicesContracts.API.ServiceResources.Schedules { get }
        }
    }
}

extension AmazonSellingPartnerServicesContracts.API.ServiceResources: HTTP.Interface {}
