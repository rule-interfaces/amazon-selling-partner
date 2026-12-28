public import Amazon_Selling_Partner_Listings_Restrictions_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ListingsRestrictions.Path {
    public struct Restrictions: Sendable {
        package let contract: AmazonSellingPartnerListingsRestrictionsContracts.API
    }
}

extension Amazon.SellingPartner.ListingsRestrictions.Path {
    public var restrictions: Amazon.SellingPartner.ListingsRestrictions.Path.Restrictions { .init(contract: contract) }
}

extension Amazon.SellingPartner.ListingsRestrictions.Path.Restrictions {
    public func list(
        asin: String,
        sellerId: String,
        marketplaceIds: Amazon.SellingPartner.ListingsRestrictions.Joined<String>,
        conditionType: AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request.ListQuery.ConditionType? = nil,
        reasonLocale: String? = nil,
        productType: String? = nil
    ) async throws(Amazon.SellingPartner.ListingsRestrictions.Failure) -> Amazon.SellingPartner.ListingsRestrictions.RestrictionList {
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
        marketplaceIds: Amazon.SellingPartner.ListingsRestrictions.Joined<String>,
        conditionType: AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Request.ListQuery.ConditionType? = nil,
        reasonLocale: String? = nil,
        productType: String? = nil
    ) async throws(Amazon.SellingPartner.ListingsRestrictions.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsRestrictionsContracts.API.Restrictions.Reply.ListHeaders, Amazon.SellingPartner.ListingsRestrictions.RestrictionList>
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
