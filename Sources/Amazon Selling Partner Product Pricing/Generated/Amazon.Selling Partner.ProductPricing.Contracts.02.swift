public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerProductPricingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Offer: Offer.Interface, Sendable {
        public protocol Interface {
            var featuredOfferExpectedPrice: AmazonSellingPartnerProductPricingContracts.API.Offer.FeaturedOfferExpectedPrice { get }
        }
    }
}

extension AmazonSellingPartnerProductPricingContracts.API.Offer: HTTP.Interface {}
