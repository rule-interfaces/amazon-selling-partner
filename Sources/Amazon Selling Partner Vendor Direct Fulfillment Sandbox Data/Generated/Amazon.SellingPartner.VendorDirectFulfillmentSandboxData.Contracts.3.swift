public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var orders: AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders { get }
            var transactions: AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Transactions { get }
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API: HTTP.Interface {}
