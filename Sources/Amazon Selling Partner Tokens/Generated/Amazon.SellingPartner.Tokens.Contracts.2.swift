public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerTokensContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var restrictedDataToken: AmazonSellingPartnerTokensContracts.API.RestrictedDataToken { get }
        }
    }
}

extension AmazonSellingPartnerTokensContracts.API: HTTP.Interface {}
