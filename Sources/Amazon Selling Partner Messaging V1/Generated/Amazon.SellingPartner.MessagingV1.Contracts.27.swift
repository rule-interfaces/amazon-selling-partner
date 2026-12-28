public import Amazon_Selling_Partner_Messaging_V1_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.MessagingV1.Path.Order {
    public struct Attributes: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.SellingPartner.MessagingV1.Path.Order {
    public var attributes: Amazon.SellingPartner.MessagingV1.Path.Order.Attributes { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.SellingPartner.MessagingV1.Path.Order.Attributes {
    public func get(
        marketplaceIds: Amazon.SellingPartner.MessagingV1.Joined<String>
    ) async throws(Amazon.SellingPartner.MessagingV1.Failure) -> Amazon.SellingPartner.MessagingV1.GetAttributesResponse {
        try await self.contract.orders.attributes.get(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Attributes.Request.GetQuery(marketplaceIds: marketplaceIds)
        ).body
    }

    public func getReply(
        marketplaceIds: Amazon.SellingPartner.MessagingV1.Joined<String>
    ) async throws(Amazon.SellingPartner.MessagingV1.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingV1Contracts.API.Orders.Attributes.Reply.GetHeaders, Amazon.SellingPartner.MessagingV1.GetAttributesResponse>
    {
        try await self.contract.orders.attributes.get(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Attributes.Request.GetQuery(marketplaceIds: marketplaceIds)
        )
    }
}
