public import Amazon_Selling_Partner_Messaging_V1_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.MessagingV1.Path.Order.Messages {
    public struct Invoice: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.SellingPartner.MessagingV1.Path.Order.Messages {
    public var invoice: Amazon.SellingPartner.MessagingV1.Path.Order.Messages.Invoice { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.SellingPartner.MessagingV1.Path.Order.Messages.Invoice {
    public func callAsFunction(
        _ query: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice.RequestValues.CallAsFunctionQuery,
        _ request: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice.RequestValues.CallAsFunction
    ) async throws(Amazon.SellingPartner.MessagingV1.Failure) -> Amazon.SellingPartner.MessagingV1.InvoiceResponse {
        try await self.contract.orders.messages.invoice(amazonOrderId: self.amazonOrderId, query, request).body
    }

    public func reply(
        _ query: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice.RequestValues.CallAsFunctionQuery,
        _ request: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice.RequestValues.CallAsFunction
    ) async throws(Amazon.SellingPartner.MessagingV1.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Invoice.Reply.CallAsFunctionHeaders, Amazon.SellingPartner.MessagingV1.InvoiceResponse>
    {
        try await self.contract.orders.messages.invoice(amazonOrderId: self.amazonOrderId, query, request)
    }
}
