public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerProductPricingV0Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var price: AmazonSellingPartnerProductPricingV0Contracts.API.Price { get }
            var competitivePrice: AmazonSellingPartnerProductPricingV0Contracts.API.CompetitivePrice { get }
            var listings: AmazonSellingPartnerProductPricingV0Contracts.API.Listings { get }
            var items: AmazonSellingPartnerProductPricingV0Contracts.API.Items { get }
            var batches: AmazonSellingPartnerProductPricingV0Contracts.API.Batches { get }
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API: HTTP.Interface {}
