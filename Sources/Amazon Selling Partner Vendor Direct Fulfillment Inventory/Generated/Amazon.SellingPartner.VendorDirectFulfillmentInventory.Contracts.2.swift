public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var warehouses: AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API.Warehouses { get }
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentInventoryContracts.API: HTTP.Interface {}
