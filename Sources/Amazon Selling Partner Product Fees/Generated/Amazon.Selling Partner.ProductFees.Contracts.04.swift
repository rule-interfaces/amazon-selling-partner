public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerProductFeesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var listings: AmazonSellingPartnerProductFeesContracts.API.Listings { get }
            var items: AmazonSellingPartnerProductFeesContracts.API.Items { get }
            var feesEstimate: AmazonSellingPartnerProductFeesContracts.API.FeesEstimate { get }
        }
    }
}

extension AmazonSellingPartnerProductFeesContracts.API: HTTP.Interface {}
