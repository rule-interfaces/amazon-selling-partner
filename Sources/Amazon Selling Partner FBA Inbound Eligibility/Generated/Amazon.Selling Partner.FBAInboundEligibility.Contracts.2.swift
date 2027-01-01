public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eligibility: Eligibility.Interface, Sendable {
        public protocol Interface {
            var itemPreview: AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview { get }
        }
    }
}

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility: HTTP.Interface {}
