public import Amazon_Selling_Partner_Messaging_V1_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.MessagingV1.Path.Order {
    public struct Attributes: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order {
    public var attributes: Amazon.`Selling Partner`.MessagingV1.Path.Order.Attributes { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Attributes {
    public func get(
        marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>
    ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure) -> Amazon.`Selling Partner`.MessagingV1.GetAttributesResponse {
        try await self.contract.orders.attributes.get(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Attributes.Request.GetQuery(marketplaceIds: marketplaceIds)
        ).body
    }

    public func getReply(
        marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>
    ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingV1Contracts.API.Orders.Attributes.Reply.GetHeaders, Amazon.`Selling Partner`.MessagingV1.GetAttributesResponse>
    {
        try await self.contract.orders.attributes.get(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Attributes.Request.GetQuery(marketplaceIds: marketplaceIds)
        )
    }
}
