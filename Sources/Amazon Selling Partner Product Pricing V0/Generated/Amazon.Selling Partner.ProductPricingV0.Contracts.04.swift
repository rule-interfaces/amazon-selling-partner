public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerProductPricingV0Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Listings: Listings.Interface, Sendable {
        public protocol Interface {
            var offers: AmazonSellingPartnerProductPricingV0Contracts.API.Listings.Offers { get }
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Listings: HTTP.Interface {}
