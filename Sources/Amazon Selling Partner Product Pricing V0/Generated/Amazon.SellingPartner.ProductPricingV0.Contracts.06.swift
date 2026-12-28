public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerProductPricingV0Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var offers: AmazonSellingPartnerProductPricingV0Contracts.API.Items.Offers { get }
        }
    }
}

extension AmazonSellingPartnerProductPricingV0Contracts.API.Items: HTTP.Interface {}
