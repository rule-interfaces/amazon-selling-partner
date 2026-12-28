public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerActionPlansContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var plans: AmazonSellingPartnerActionPlansContracts.API.Plans { get }
        }
    }
}

extension AmazonSellingPartnerActionPlansContracts.API: HTTP.Interface {}
