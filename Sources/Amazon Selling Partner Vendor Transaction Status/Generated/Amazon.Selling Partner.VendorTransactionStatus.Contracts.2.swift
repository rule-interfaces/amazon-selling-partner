public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerVendorTransactionStatusContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var transactions: AmazonSellingPartnerVendorTransactionStatusContracts.API.Transactions { get }
        }
    }
}

extension AmazonSellingPartnerVendorTransactionStatusContracts.API: HTTP.Interface {}
