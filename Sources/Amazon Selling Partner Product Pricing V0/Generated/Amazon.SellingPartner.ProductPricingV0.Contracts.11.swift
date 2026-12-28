public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            var pricing: AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products.Pricing { get }
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products: HTTP.Interface {}
