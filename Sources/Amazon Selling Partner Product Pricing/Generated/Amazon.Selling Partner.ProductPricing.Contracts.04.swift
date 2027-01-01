public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerProductPricingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var competitiveSummary: AmazonSellingPartnerProductPricingContracts.API.Items.CompetitiveSummary { get }
        }
    }
}

extension AmazonSellingPartnerProductPricingContracts.API.Items: HTTP.Interface {}
