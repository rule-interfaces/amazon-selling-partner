public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerApplicationManagementContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var clientSecret: AmazonSellingPartnerApplicationManagementContracts.API.ClientSecret { get }
        }
    }
}

extension AmazonSellingPartnerApplicationManagementContracts.API: HTTP.Interface {}
