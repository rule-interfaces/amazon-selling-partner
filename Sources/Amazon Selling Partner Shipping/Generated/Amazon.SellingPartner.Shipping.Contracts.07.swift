public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerShippingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var shipments: AmazonSellingPartnerShippingContracts.API.Shipments { get }
            var purchaseShipment: AmazonSellingPartnerShippingContracts.API.PurchaseShipment { get }
            var rates: AmazonSellingPartnerShippingContracts.API.Rates { get }
            var account: AmazonSellingPartnerShippingContracts.API.Account { get }
            var tracking: AmazonSellingPartnerShippingContracts.API.Tracking { get }
        }
    }
}

extension AmazonSellingPartnerShippingContracts.API: HTTP.Interface {}
