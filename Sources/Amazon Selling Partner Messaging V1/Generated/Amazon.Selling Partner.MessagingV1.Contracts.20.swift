public import Amazon_Selling_Partner_Messaging_V1_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages {
    public struct LegalDisclosure: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages {
    public var legalDisclosure: Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages.LegalDisclosure { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages.LegalDisclosure {
    public func callAsFunction(
        marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>,
        attachments: [Amazon.`Selling Partner`.MessagingV1.Attachment]? = nil
    ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure) -> Amazon.`Selling Partner`.MessagingV1.CreateLegalDisclosureResponse {
        try await self.contract.orders.messages.legalDisclosure(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.LegalDisclosure.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.LegalDisclosure.RequestValues.CallAsFunction(attachments: attachments)
        ).body
    }

    public func reply(
        marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>,
        attachments: [Amazon.`Selling Partner`.MessagingV1.Attachment]? = nil
    ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.LegalDisclosure.Reply.CallAsFunctionHeaders,
            Amazon.`Selling Partner`.MessagingV1.CreateLegalDisclosureResponse
        >
    {
        try await self.contract.orders.messages.legalDisclosure(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.LegalDisclosure.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.LegalDisclosure.RequestValues.CallAsFunction(attachments: attachments)
        )
    }
}
