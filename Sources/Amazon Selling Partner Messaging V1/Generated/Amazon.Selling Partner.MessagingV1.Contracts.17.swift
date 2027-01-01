public import Amazon_Selling_Partner_Messaging_V1_Types

extension Amazon.`Selling Partner`.MessagingV1.Path.Order {
    public struct Messages: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order {
    public var messages: Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages { .init(contract: contract, amazonOrderId: amazonOrderId) }
}
