public import Amazon_Selling_Partner_Messaging_V1_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages {
    public struct ConfirmServiceDetails: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages {
    public var confirmServiceDetails: Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages.ConfirmServiceDetails { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages.ConfirmServiceDetails {
    public func callAsFunction(
        marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>,
        text: String? = nil
    ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure) -> Amazon.`Selling Partner`.MessagingV1.CreateConfirmServiceDetailsResponse {
        try await self.contract.orders.messages.confirmServiceDetails(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmServiceDetails.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmServiceDetails.RequestValues.CallAsFunction(text: text)
        ).body
    }

    public func reply(
        marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>,
        text: String? = nil
    ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmServiceDetails.Reply.CallAsFunctionHeaders,
            Amazon.`Selling Partner`.MessagingV1.CreateConfirmServiceDetailsResponse
        >
    {
        try await self.contract.orders.messages.confirmServiceDetails(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmServiceDetails.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmServiceDetails.RequestValues.CallAsFunction(text: text)
        )
    }
}
