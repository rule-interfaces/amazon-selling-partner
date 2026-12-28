public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var confirmCustomizationDetails: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmCustomizationDetails { get }
            var confirmDeliveryDetails: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmDeliveryDetails { get }
            var legalDisclosure: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.LegalDisclosure { get }
            var confirmOrderDetails: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmOrderDetails { get }
            var confirmServiceDetails: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmServiceDetails { get }
            var warranty: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty { get }
            var digitalAccessKey: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey { get }
            var unexpectedProblem: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.UnexpectedProblem { get }
            var invoice: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice { get }
        }
    }
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages: HTTP.Interface {}
