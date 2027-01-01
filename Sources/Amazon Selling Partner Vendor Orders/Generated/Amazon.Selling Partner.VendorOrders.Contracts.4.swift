public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVendorOrdersContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var purchaseOrders: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrders { get }
            var acknowledgements: AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements { get }
            var purchaseOrdersStatus: AmazonSellingPartnerVendorOrdersContracts.API.PurchaseOrdersStatus { get }
        }
    }
}

extension AmazonSellingPartnerVendorOrdersContracts.API: HTTP.Interface {}
