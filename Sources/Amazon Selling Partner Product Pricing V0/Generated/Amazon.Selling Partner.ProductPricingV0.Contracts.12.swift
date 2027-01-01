public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerProductPricingV0Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batches: Batches.Interface, Sendable {
        public protocol Interface {
            var products: AmazonSellingPartnerProductPricingV0Contracts.API.Batches.Products { get }
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Batches: HTTP.Interface {}
