public import Amazon_Selling_Partner_Listings_Restrictions_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ListingsRestrictions.Path {
    public struct Restrictions: Sendable {
        package let contract: AmazonSellingPartnerListingsRestrictionsContracts.API
    }
}

extension Amazon.`Selling Partner`.ListingsRestrictions.Path {
    public var restrictions: Amazon.`Selling Partner`.ListingsRestrictions.Path.Restrictions { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.ListingsRestrictions.Path.Restrictions {
    public func list(
        asin: String,
        sellerId: String,
        marketplaceIds: Amazon.`Selling Partner`.ListingsRestrictions.Joined<String>,
        conditionType: AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request.ListQuery.ConditionType? = nil,
        reasonLocale: String? = nil,
        productType: String? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsRestrictions.Failure) -> Amazon.`Selling Partner`.ListingsRestrictions.RestrictionList {
        try await self.contract.restrictions.list(
            AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request.ListQuery(
                asin: asin,
                sellerId: sellerId,
                marketplaceIds: marketplaceIds,
                conditionType: conditionType,
                reasonLocale: reasonLocale,
                productType: productType
            )
        ).body
    }

    public func listReply(
        asin: String,
        sellerId: String,
        marketplaceIds: Amazon.`Selling Partner`.ListingsRestrictions.Joined<String>,
        conditionType: AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request.ListQuery.ConditionType? = nil,
        reasonLocale: String? = nil,
        productType: String? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsRestrictions.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Reply.ListHeaders, Amazon.`Selling Partner`.ListingsRestrictions.RestrictionList>
    {
        try await self.contract.restrictions.list(
            AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request.ListQuery(
                asin: asin,
                sellerId: sellerId,
                marketplaceIds: marketplaceIds,
                conditionType: conditionType,
                reasonLocale: reasonLocale,
                productType: productType
            )
        )
    }
}
