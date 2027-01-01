public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerListingsRestrictionsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var restrictions: AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions { get }
        }
    }
}

extension AmazonSellingPartnerListingsRestrictionsContracts.API: HTTP.Interface {}
