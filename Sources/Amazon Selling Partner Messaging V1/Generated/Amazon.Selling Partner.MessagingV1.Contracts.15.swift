public import Amazon_Selling_Partner_Messaging_V1_Types

extension Amazon.`Selling Partner`.MessagingV1.Path {
    public struct Orders: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
    }
}

extension Amazon.`Selling Partner`.MessagingV1.Path {
    public var orders: Amazon.`Selling Partner`.MessagingV1.Path.Orders { .init(contract: contract) }
}
