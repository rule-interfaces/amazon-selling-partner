public import Amazon_Selling_Partner_Listings_Items_V2020_Types
public import Form
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Amazon.`Selling Partner`.ListingsItemsV2020.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerListingsItemsV2020Contracts.API
        package let sellerId: String
        package let sku: String
    }
}

extension Amazon.`Selling Partner`.ListingsItemsV2020.Path {
    public func item(_ sellerId: String, _ sku: String) -> Amazon.`Selling Partner`.ListingsItemsV2020.Path.Item { .init(contract: contract, sellerId: sellerId, sku: sku) }
}

extension Amazon.`Selling Partner`.ListingsItemsV2020.Path.Item {
    public func replace(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<String>,
        productType: String,
        attributes: JSON,
        issueLocale: String? = nil,
        requirements: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace.Requirements? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItemsV2020.Failure) -> Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse {
        try await self.contract.items.replace(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.ReplaceQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale),
            AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace(productType: productType, attributes: attributes, requirements: requirements)
        ).body
    }

    public func update(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<String>,
        productType: String,
        patches: [Amazon.`Selling Partner`.ListingsItemsV2020.PatchOperation],
        issueLocale: String? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItemsV2020.Failure) -> Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse {
        try await self.contract.items.update(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.UpdateQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale),
            AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Update(productType: productType, patches: patches)
        ).body
    }

    public func delete(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<String>,
        issueLocale: String? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItemsV2020.Failure) -> Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse {
        try await self.contract.items.delete(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.DeleteQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale)
        ).body
    }

    public func replaceReply(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<String>,
        productType: String,
        attributes: JSON,
        issueLocale: String? = nil,
        requirements: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace.Requirements? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItemsV2020.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.ReplaceHeaders, Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.replace(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.ReplaceQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale),
            AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace(productType: productType, attributes: attributes, requirements: requirements)
        )
    }

    public func updateReply(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<String>,
        productType: String,
        patches: [Amazon.`Selling Partner`.ListingsItemsV2020.PatchOperation],
        issueLocale: String? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItemsV2020.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.UpdateHeaders, Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.update(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.UpdateQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale),
            AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Update(productType: productType, patches: patches)
        )
    }

    public func deleteReply(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItemsV2020.Joined<String>,
        issueLocale: String? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItemsV2020.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.DeleteHeaders, Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.delete(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.DeleteQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale)
        )
    }
}
