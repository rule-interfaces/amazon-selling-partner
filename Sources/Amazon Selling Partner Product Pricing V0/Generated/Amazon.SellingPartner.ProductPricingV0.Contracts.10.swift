public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pricing: Pricing.Interface, Sendable {
        public protocol Interface {
            var v0: AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing.V0 { get }
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing: HTTP.Interface {}
