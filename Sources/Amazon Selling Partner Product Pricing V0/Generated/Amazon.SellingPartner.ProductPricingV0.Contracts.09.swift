public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V0: V0.Interface, Sendable {
        public protocol Interface {
            var itemOffers: AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ItemOffers { get }
            var listingOffers: AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0.ListingOffers { get }
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0: HTTP.Interface {}
