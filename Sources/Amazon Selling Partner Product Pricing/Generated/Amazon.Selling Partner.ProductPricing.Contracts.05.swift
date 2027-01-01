public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerProductPricingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var offer: AmazonSellingPartnerProductPricingContracts.API.Offer { get }
            var items: AmazonSellingPartnerProductPricingContracts.API.Items { get }
        }
    }
}

extension AmazonSellingPartnerProductPricingContracts.API: HTTP.Interface {}
