public import Amazon_Selling_Partner_Solicitations_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Solicitations.Path {
    public struct Order: Sendable {
        package let contract: AmazonSellingPartnerSolicitationsContracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.SellingPartner.Solicitations.Path {
    public func order(_ amazonOrderId: String) -> Amazon.SellingPartner.Solicitations.Path.Order { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.SellingPartner.Solicitations.Path.Order {
    public func get(
        marketplaceIds: Amazon.SellingPartner.Solicitations.Joined<String>
    ) async throws(Amazon.SellingPartner.Solicitations.Failure) -> Amazon.SellingPartner.Solicitations.GetSolicitationActionsForOrderResponse {
        try await self.contract.orders.get(amazonOrderId: self.amazonOrderId, AmazonSellingPartnerSolicitationsContracts.API.Orders.Request.GetQuery(marketplaceIds: marketplaceIds)).body
    }

    public func getReply(
        marketplaceIds: Amazon.SellingPartner.Solicitations.Joined<String>
    ) async throws(Amazon.SellingPartner.Solicitations.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSolicitationsContracts.API.Orders.Reply.GetHeaders, Amazon.SellingPartner.Solicitations.GetSolicitationActionsForOrderResponse>
    {
        try await self.contract.orders.get(amazonOrderId: self.amazonOrderId, AmazonSellingPartnerSolicitationsContracts.API.Orders.Request.GetQuery(marketplaceIds: marketplaceIds))
    }
}
