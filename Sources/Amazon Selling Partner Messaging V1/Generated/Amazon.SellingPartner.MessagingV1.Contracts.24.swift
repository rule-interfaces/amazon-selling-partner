public import Amazon_Selling_Partner_Messaging_V1_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.MessagingV1.Path.Order.Messages {
    public struct DigitalAccessKey: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.SellingPartner.MessagingV1.Path.Order.Messages {
    public var digitalAccessKey: Amazon.SellingPartner.MessagingV1.Path.Order.Messages.DigitalAccessKey { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.SellingPartner.MessagingV1.Path.Order.Messages.DigitalAccessKey {
    public func callAsFunction(
        marketplaceIds: Amazon.SellingPartner.MessagingV1.Joined<String>,
        text: String? = nil,
        attachments: [Amazon.SellingPartner.MessagingV1.Attachment]? = nil
    ) async throws(Amazon.SellingPartner.MessagingV1.Failure) -> Amazon.SellingPartner.MessagingV1.CreateDigitalAccessKeyResponse {
        try await self.contract.orders.messages.digitalAccessKey(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.RequestValues.CallAsFunction(text: text, attachments: attachments)
        ).body
    }

    public func reply(
        marketplaceIds: Amazon.SellingPartner.MessagingV1.Joined<String>,
        text: String? = nil,
        attachments: [Amazon.SellingPartner.MessagingV1.Attachment]? = nil
    ) async throws(Amazon.SellingPartner.MessagingV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.Reply.CallAsFunctionHeaders,
            Amazon.SellingPartner.MessagingV1.CreateDigitalAccessKeyResponse
        >
    {
        try await self.contract.orders.messages.digitalAccessKey(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.DigitalAccessKey.RequestValues.CallAsFunction(text: text, attachments: attachments)
        )
    }
}
