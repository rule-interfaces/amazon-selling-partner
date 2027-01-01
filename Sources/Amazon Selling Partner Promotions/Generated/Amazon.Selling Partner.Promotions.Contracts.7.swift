public import Amazon_Selling_Partner_Promotions_Types

extension Amazon.`Selling Partner`.Promotions.Path.Promotion {
    public struct Selections: Sendable {
        package let contract: AmazonSellingPartnerPromotionsContracts.API
        package let promotionId: String
    }
}

extension Amazon.`Selling Partner`.Promotions.Path.Promotion {
    public var selections: Amazon.`Selling Partner`.Promotions.Path.Promotion.Selections { .init(contract: contract, promotionId: promotionId) }
}
