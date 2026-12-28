public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerMessagingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var automationConfigurations: AmazonSellingPartnerMessagingContracts.API.AutomationConfigurations { get }
        }
    }
}

extension AmazonSellingPartnerMessagingContracts.API: HTTP.Interface {}
