public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerNotificationsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var subscriptions: AmazonSellingPartnerNotificationsContracts.API.Subscriptions { get }
            var destinations: AmazonSellingPartnerNotificationsContracts.API.Destinations { get }
        }
    }
}

extension AmazonSellingPartnerNotificationsContracts.API: HTTP.Interface {}
