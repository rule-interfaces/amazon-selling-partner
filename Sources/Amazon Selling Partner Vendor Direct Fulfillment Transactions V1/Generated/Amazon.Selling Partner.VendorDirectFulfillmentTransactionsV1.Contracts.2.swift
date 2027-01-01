public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVendorDirectFulfillmentTransactionsV1Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var transactions: AmazonSellingPartnerVendorDirectFulfillmentTransactionsV1Contracts.API.Transactions { get }
        }
    }
}

extension AmazonSellingPartnerVendorDirectFulfillmentTransactionsV1Contracts.API: HTTP.Interface {}
