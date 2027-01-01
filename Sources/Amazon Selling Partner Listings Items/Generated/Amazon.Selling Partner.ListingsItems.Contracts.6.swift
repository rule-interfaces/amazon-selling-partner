public import Amazon_Selling_Partner_Listings_Items_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.ListingsItems.Path {
    public struct Seller: Sendable {
        package let contract: AmazonSellingPartnerListingsItemsContracts.API
        package let sellerId: String
    }
}

extension Amazon.`Selling Partner`.ListingsItems.Path {
    public func seller(_ sellerId: String) -> Amazon.`Selling Partner`.ListingsItems.Path.Seller { .init(contract: contract, sellerId: sellerId) }
}

extension Amazon.`Selling Partner`.ListingsItems.Path.Seller {
    public func list(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
        issueLocale: String? = nil,
        includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.IncludedData>? = nil,
        identifiers: Amazon.`Selling Partner`.ListingsItems.Joined<String>? = nil,
        identifiersType: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.IdentifiersType? = nil,
        variationParentSku: String? = nil,
        packageHierarchySku: String? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        withIssueSeverity: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithIssueSeverity>? = nil,
        withStatus: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithStatus>? = nil,
        withoutStatus: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithoutStatus>? = nil,
        sortBy: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.SortBy? = nil,
        sortOrder: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.SortOrder? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure) -> Amazon.`Selling Partner`.ListingsItems.ItemSearchResults {
        try await self.contract.items.list(
            sellerId: self.sellerId,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                issueLocale: issueLocale,
                includedData: includedData,
                identifiers: identifiers,
                identifiersType: identifiersType,
                variationParentSku: variationParentSku,
                packageHierarchySku: packageHierarchySku,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                lastUpdatedAfter: lastUpdatedAfter,
                lastUpdatedBefore: lastUpdatedBefore,
                withIssueSeverity: withIssueSeverity,
                withStatus: withStatus,
                withoutStatus: withoutStatus,
                sortBy: sortBy,
                sortOrder: sortOrder,
                pageSize: pageSize,
                pageToken: pageToken
            )
        ).body
    }

    public func listReply(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
        issueLocale: String? = nil,
        includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.IncludedData>? = nil,
        identifiers: Amazon.`Selling Partner`.ListingsItems.Joined<String>? = nil,
        identifiersType: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.IdentifiersType? = nil,
        variationParentSku: String? = nil,
        packageHierarchySku: String? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        withIssueSeverity: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithIssueSeverity>? = nil,
        withStatus: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithStatus>? = nil,
        withoutStatus: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.WithoutStatus>? = nil,
        sortBy: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.SortBy? = nil,
        sortOrder: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery.SortOrder? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ListHeaders, Amazon.`Selling Partner`.ListingsItems.ItemSearchResults>
    {
        try await self.contract.items.list(
            sellerId: self.sellerId,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                issueLocale: issueLocale,
                includedData: includedData,
                identifiers: identifiers,
                identifiersType: identifiersType,
                variationParentSku: variationParentSku,
                packageHierarchySku: packageHierarchySku,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                lastUpdatedAfter: lastUpdatedAfter,
                lastUpdatedBefore: lastUpdatedBefore,
                withIssueSeverity: withIssueSeverity,
                withStatus: withStatus,
                withoutStatus: withoutStatus,
                sortBy: sortBy,
                sortOrder: sortOrder,
                pageSize: pageSize,
                pageToken: pageToken
            )
        )
    }
}
