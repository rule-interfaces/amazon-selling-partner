public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFBAInboundEligibilityContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var eligibility: AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility { get }
        }
    }
}

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API: HTTP.Interface {}
