public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var purchaseOrders: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.PurchaseOrders { get }
            var acknowledgements: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.Acknowledgements { get }
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API: HTTP.Interface {}
