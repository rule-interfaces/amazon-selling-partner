public import Amazon_Selling_Partner_Solicitations_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Solicitations.Path {
    public struct Order: Sendable {
        package let contract: AmazonSellingPartnerSolicitationsContracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.`Selling Partner`.Solicitations.Path {
    public func order(_ amazonOrderId: String) -> Amazon.`Selling Partner`.Solicitations.Path.Order { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.`Selling Partner`.Solicitations.Path.Order {
    public func get(
        marketplaceIds: Amazon.`Selling Partner`.Solicitations.Joined<String>
    ) async throws(Amazon.`Selling Partner`.Solicitations.Failure) -> Amazon.`Selling Partner`.Solicitations.GetSolicitationActionsForOrderResponse {
        try await self.contract.orders.get(amazonOrderId: self.amazonOrderId, AmazonSellingPartnerSolicitationsContracts.API.Orders.Request.GetQuery(marketplaceIds: marketplaceIds)).body
    }

    public func getReply(
        marketplaceIds: Amazon.`Selling Partner`.Solicitations.Joined<String>
    ) async throws(Amazon.`Selling Partner`.Solicitations.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSolicitationsContracts.API.Orders.Reply.GetHeaders, Amazon.`Selling Partner`.Solicitations.GetSolicitationActionsForOrderResponse>
    {
        try await self.contract.orders.get(amazonOrderId: self.amazonOrderId, AmazonSellingPartnerSolicitationsContracts.API.Orders.Request.GetQuery(marketplaceIds: marketplaceIds))
    }
}
