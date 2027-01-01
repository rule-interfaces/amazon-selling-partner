public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerApplicationIntegrationsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var notifications: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications { get }
        }
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API: HTTP.Interface {}
