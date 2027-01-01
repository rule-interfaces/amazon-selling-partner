public import Amazon_Selling_Partner_Promotions_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Promotions.Path.Promotion {
    public struct Selection: Sendable {
        package let contract: AmazonSellingPartnerPromotionsContracts.API
        package let promotionId: String
        package let selectionId: String
    }
}

extension Amazon.`Selling Partner`.Promotions.Path.Promotion {
    public func selection(_ selectionId: String) -> Amazon.`Selling Partner`.Promotions.Path.Promotion.Selection { .init(contract: contract, promotionId: promotionId, selectionId: selectionId) }
}

extension Amazon.`Selling Partner`.Promotions.Path.Promotion.Selection {
    public func get(
        revisionId: Int64,
        locale: String? = nil,
        paginationToken: String? = nil,
        limit: Int64? = nil,
        includedData: Amazon.`Selling Partner`.Promotions.Joined<String>? = nil
    ) async throws(Amazon.`Selling Partner`.Promotions.Failure) -> Amazon.`Selling Partner`.Promotions.GetSelectionResponse {
        try await self.contract.promotions.selections.get(
            promotionId: self.promotionId,
            selectionId: self.selectionId,
            AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Request.GetQuery(
                revisionId: revisionId,
                locale: locale,
                paginationToken: paginationToken,
                limit: limit,
                includedData: includedData
            )
        ).body
    }

    public func getReply(
        revisionId: Int64,
        locale: String? = nil,
        paginationToken: String? = nil,
        limit: Int64? = nil,
        includedData: Amazon.`Selling Partner`.Promotions.Joined<String>? = nil
    ) async throws(Amazon.`Selling Partner`.Promotions.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Reply.GetHeaders, Amazon.`Selling Partner`.Promotions.GetSelectionResponse>
    {
        try await self.contract.promotions.selections.get(
            promotionId: self.promotionId,
            selectionId: self.selectionId,
            AmazonSellingPartnerPromotionsContracts.API.Promotions.Selections.Request.GetQuery(
                revisionId: revisionId,
                locale: locale,
                paginationToken: paginationToken,
                limit: limit,
                includedData: includedData
            )
        )
    }
}
