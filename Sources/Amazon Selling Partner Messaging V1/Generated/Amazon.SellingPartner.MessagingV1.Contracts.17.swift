public import Amazon_Selling_Partner_Messaging_V1_Types

extension Amazon.SellingPartner.MessagingV1.Path.Order {
    public struct Messages: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.SellingPartner.MessagingV1.Path.Order {
    public var messages: Amazon.SellingPartner.MessagingV1.Path.Order.Messages { .init(contract: contract, amazonOrderId: amazonOrderId) }
}
