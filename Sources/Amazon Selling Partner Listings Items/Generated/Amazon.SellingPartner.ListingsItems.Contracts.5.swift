public import Amazon_Selling_Partner_Listings_Items_Types
public import Form
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Amazon.SellingPartner.ListingsItems.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerListingsItemsContracts.API
        package let sellerId: String
        package let sku: String
    }
}

extension Amazon.SellingPartner.ListingsItems.Path {
    public func item(_ sellerId: String, _ sku: String) -> Amazon.SellingPartner.ListingsItems.Path.Item { .init(contract: contract, sellerId: sellerId, sku: sku) }
}

extension Amazon.SellingPartner.ListingsItems.Path.Item {
    public func get(
        marketplaceIds: Amazon.SellingPartner.ListingsItems.Joined<String>,
        issueLocale: String? = nil,
        includedData: Amazon.SellingPartner.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil
    ) async throws(Amazon.SellingPartner.ListingsItems.Failure) -> Amazon.SellingPartner.ListingsItems.Item {
        try await self.contract.items.get(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale, includedData: includedData)
        ).body
    }

    public func replace(
        marketplaceIds: Amazon.SellingPartner.ListingsItems.Joined<String>,
        productType: String,
        attributes: JSON,
        includedData: Amazon.SellingPartner.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery.IncludedData>? = nil,
        mode: String? = nil,
        issueLocale: String? = nil,
        requirements: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace.Requirements? = nil
    ) async throws(Amazon.SellingPartner.ListingsItems.Failure) -> Amazon.SellingPartner.ListingsItems.ListingsItemSubmissionResponse {
        try await self.contract.items.replace(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery(marketplaceIds: marketplaceIds, includedData: includedData, mode: mode, issueLocale: issueLocale),
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace(productType: productType, attributes: attributes, requirements: requirements)
        ).body
    }

    public func update(
        marketplaceIds: Amazon.SellingPartner.ListingsItems.Joined<String>,
        productType: String,
        patches: [Amazon.SellingPartner.ListingsItems.PatchOperation],
        includedData: Amazon.SellingPartner.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery.IncludedData>? = nil,
        mode: String? = nil,
        issueLocale: String? = nil
    ) async throws(Amazon.SellingPartner.ListingsItems.Failure) -> Amazon.SellingPartner.ListingsItems.ListingsItemSubmissionResponse {
        try await self.contract.items.update(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery(marketplaceIds: marketplaceIds, includedData: includedData, mode: mode, issueLocale: issueLocale),
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Update(productType: productType, patches: patches)
        ).body
    }

    public func delete(
        marketplaceIds: Amazon.SellingPartner.ListingsItems.Joined<String>,
        issueLocale: String? = nil
    ) async throws(Amazon.SellingPartner.ListingsItems.Failure) -> Amazon.SellingPartner.ListingsItems.ListingsItemSubmissionResponse {
        try await self.contract.items.delete(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.DeleteQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale)
        ).body
    }

    public func getReply(
        marketplaceIds: Amazon.SellingPartner.ListingsItems.Joined<String>,
        issueLocale: String? = nil,
        includedData: Amazon.SellingPartner.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery.IncludedData>? = nil
    ) async throws(Amazon.SellingPartner.ListingsItems.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.GetHeaders, Amazon.SellingPartner.ListingsItems.Item> {
        try await self.contract.items.get(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.GetQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale, includedData: includedData)
        )
    }

    public func replaceReply(
        marketplaceIds: Amazon.SellingPartner.ListingsItems.Joined<String>,
        productType: String,
        attributes: JSON,
        includedData: Amazon.SellingPartner.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery.IncludedData>? = nil,
        mode: String? = nil,
        issueLocale: String? = nil,
        requirements: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace.Requirements? = nil
    ) async throws(Amazon.SellingPartner.ListingsItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ReplaceHeaders, Amazon.SellingPartner.ListingsItems.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.replace(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery(marketplaceIds: marketplaceIds, includedData: includedData, mode: mode, issueLocale: issueLocale),
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace(productType: productType, attributes: attributes, requirements: requirements)
        )
    }

    public func updateReply(
        marketplaceIds: Amazon.SellingPartner.ListingsItems.Joined<String>,
        productType: String,
        patches: [Amazon.SellingPartner.ListingsItems.PatchOperation],
        includedData: Amazon.SellingPartner.ListingsItems.Joined<AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery.IncludedData>? = nil,
        mode: String? = nil,
        issueLocale: String? = nil
    ) async throws(Amazon.SellingPartner.ListingsItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.UpdateHeaders, Amazon.SellingPartner.ListingsItems.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.update(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery(marketplaceIds: marketplaceIds, includedData: includedData, mode: mode, issueLocale: issueLocale),
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Update(productType: productType, patches: patches)
        )
    }

    public func deleteReply(
        marketplaceIds: Amazon.SellingPartner.ListingsItems.Joined<String>,
        issueLocale: String? = nil
    ) async throws(Amazon.SellingPartner.ListingsItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.DeleteHeaders, Amazon.SellingPartner.ListingsItems.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.delete(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsContracts.API.Items.Request.DeleteQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale)
        )
    }
}
