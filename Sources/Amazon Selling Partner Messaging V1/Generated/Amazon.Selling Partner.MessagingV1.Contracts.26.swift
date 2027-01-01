public import Amazon_Selling_Partner_Messaging_V1_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages {
    public struct Invoice: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages {
    public var invoice: Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages.Invoice { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages.Invoice {
    public func callAsFunction(
        marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>,
        attachments: [Amazon.`Selling Partner`.MessagingV1.Attachment]? = nil
    ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure) -> Amazon.`Selling Partner`.MessagingV1.InvoiceResponse {
        try await self.contract.orders.messages.invoice(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice.RequestValues.CallAsFunction(attachments: attachments)
        ).body
    }

    public func reply(
        marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>,
        attachments: [Amazon.`Selling Partner`.MessagingV1.Attachment]? = nil
    ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice.Reply.CallAsFunctionHeaders, Amazon.`Selling Partner`.MessagingV1.InvoiceResponse>
    {
        try await self.contract.orders.messages.invoice(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice.RequestValues.CallAsFunction(attachments: attachments)
        )
    }
}
