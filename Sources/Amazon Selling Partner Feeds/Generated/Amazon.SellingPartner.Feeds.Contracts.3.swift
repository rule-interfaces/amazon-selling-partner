public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerFeedsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var feeds: AmazonSellingPartnerFeedsContracts.API.Feeds { get }
            var documents: AmazonSellingPartnerFeedsContracts.API.Documents { get }
        }
    }
}

extension AmazonSellingPartnerFeedsContracts.API: HTTP.Interface {}
