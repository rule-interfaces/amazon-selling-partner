public import Amazon_Selling_Partner_Listings_Items_Types
public import Form
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Amazon.`Selling Partner`.ListingsItems.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerListingsItemsContracts.API
        package let sellerId: String
        package let sku: String
    }
}

extension Amazon.`Selling Partner`.ListingsItems.Path {
    public func item(_ sellerId: String, _ sku: String) -> Amazon.`Selling Partner`.ListingsItems.Path.Item { .init(contract: contract, sellerId: sellerId, sku: sku) }
}

extension Amazon.`Selling Partner`.ListingsItems.Path.Item {
    public func get(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
        issueLocale: String? = nil,
        includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure) -> Amazon.`Selling Partner`.ListingsItems.Item {
        try await self.contract.items.get(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale, includedData: includedData)
        ).body
    }

    public func replace(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
        productType: String,
        attributes: JSON,
        includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery.IncludedData>? = nil,
        mode: String? = nil,
        issueLocale: String? = nil,
        requirements: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace.Requirements? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure) -> Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse {
        try await self.contract.items.replace(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery(marketplaceIds: marketplaceIds, includedData: includedData, mode: mode, issueLocale: issueLocale),
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace(productType: productType, attributes: attributes, requirements: requirements)
        ).body
    }

    public func update(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
        productType: String,
        patches: [Amazon.`Selling Partner`.ListingsItems.PatchOperation],
        includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery.IncludedData>? = nil,
        mode: String? = nil,
        issueLocale: String? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure) -> Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse {
        try await self.contract.items.update(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery(marketplaceIds: marketplaceIds, includedData: includedData, mode: mode, issueLocale: issueLocale),
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Update(productType: productType, patches: patches)
        ).body
    }

    public func delete(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
        issueLocale: String? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure) -> Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse {
        try await self.contract.items.delete(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.DeleteQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale)
        ).body
    }

    public func getReply(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
        issueLocale: String? = nil,
        includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.GetHeaders, Amazon.`Selling Partner`.ListingsItems.Item>
    {
        try await self.contract.items.get(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale, includedData: includedData)
        )
    }

    public func replaceReply(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
        productType: String,
        attributes: JSON,
        includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery.IncludedData>? = nil,
        mode: String? = nil,
        issueLocale: String? = nil,
        requirements: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace.Requirements? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ReplaceHeaders, Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.replace(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery(marketplaceIds: marketplaceIds, includedData: includedData, mode: mode, issueLocale: issueLocale),
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace(productType: productType, attributes: attributes, requirements: requirements)
        )
    }

    public func updateReply(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
        productType: String,
        patches: [Amazon.`Selling Partner`.ListingsItems.PatchOperation],
        includedData: Amazon.`Selling Partner`.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery.IncludedData>? = nil,
        mode: String? = nil,
        issueLocale: String? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.UpdateHeaders, Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.update(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery(marketplaceIds: marketplaceIds, includedData: includedData, mode: mode, issueLocale: issueLocale),
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Update(productType: productType, patches: patches)
        )
    }

    public func deleteReply(
        marketplaceIds: Amazon.`Selling Partner`.ListingsItems.Joined<String>,
        issueLocale: String? = nil
    ) async throws(Amazon.`Selling Partner`.ListingsItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.DeleteHeaders, Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.delete(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.DeleteQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale)
        )
    }
}
