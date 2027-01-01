public import Amazon_Selling_Partner_Messaging_V1_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages {
    public struct DigitalAccessKey: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages {
    public var digitalAccessKey: Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages.DigitalAccessKey { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages.DigitalAccessKey {
    public func callAsFunction(
        marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>,
        text: String? = nil,
        attachments: [Amazon.`Selling Partner`.MessagingV1.Attachment]? = nil
    ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure) -> Amazon.`Selling Partner`.MessagingV1.CreateDigitalAccessKeyResponse {
        try await self.contract.orders.messages.digitalAccessKey(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.RequestValues.CallAsFunction(text: text, attachments: attachments)
        ).body
    }

    public func reply(
        marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>,
        text: String? = nil,
        attachments: [Amazon.`Selling Partner`.MessagingV1.Attachment]? = nil
    ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.Reply.CallAsFunctionHeaders,
            Amazon.`Selling Partner`.MessagingV1.CreateDigitalAccessKeyResponse
        >
    {
        try await self.contract.orders.messages.digitalAccessKey(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.RequestValues.CallAsFunction(text: text, attachments: attachments)
        )
    }
}
