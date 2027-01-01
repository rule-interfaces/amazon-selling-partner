public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var purchaseOrders: AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.PurchaseOrders { get }
            var acknowledgements: AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.Acknowledgements { get }
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API: HTTP.Interface {}
