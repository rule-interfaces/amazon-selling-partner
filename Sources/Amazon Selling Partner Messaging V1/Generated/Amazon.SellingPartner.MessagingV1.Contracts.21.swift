public import Amazon_Selling_Partner_Messaging_V1_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.MessagingV1.Path.Order.Messages {
    public struct ConfirmOrderDetails: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.SellingPartner.MessagingV1.Path.Order.Messages {
    public var confirmOrderDetails: Amazon.SellingPartner.MessagingV1.Path.Order.Messages.ConfirmOrderDetails { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.SellingPartner.MessagingV1.Path.Order.Messages.ConfirmOrderDetails {
    public func callAsFunction(
        marketplaceIds: Amazon.SellingPartner.MessagingV1.Joined<String>,
        text: String? = nil
    ) async throws(Amazon.SellingPartner.MessagingV1.Failure) -> Amazon.SellingPartner.MessagingV1.CreateConfirmOrderDetailsResponse {
        try await self.contract.orders.messages.confirmOrderDetails(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmOrderDetails.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmOrderDetails.RequestValues.CallAsFunction(text: text)
        ).body
    }

    public func reply(
        marketplaceIds: Amazon.SellingPartner.MessagingV1.Joined<String>,
        text: String? = nil
    ) async throws(Amazon.SellingPartner.MessagingV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmOrderDetails.Reply.CallAsFunctionHeaders,
            Amazon.SellingPartner.MessagingV1.CreateConfirmOrderDetailsResponse
        >
    {
        try await self.contract.orders.messages.confirmOrderDetails(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmOrderDetails.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmOrderDetails.RequestValues.CallAsFunction(text: text)
        )
    }
}
