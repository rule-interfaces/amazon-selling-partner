public import Amazon_Selling_Partner_Listings_Items_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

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
        _ query: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery,
        _ request: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace
    ) async throws(Amazon.SellingPartner.ListingsItems.Failure) -> Amazon.SellingPartner.ListingsItems.ListingsItemSubmissionResponse {
        try await self.contract.items.replace(sellerId: self.sellerId, sku: self.sku, query, request).body
    }

    public func update(
        _ query: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery,
        _ request: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Update
    ) async throws(Amazon.SellingPartner.ListingsItems.Failure) -> Amazon.SellingPartner.ListingsItems.ListingsItemSubmissionResponse {
        try await self.contract.items.update(sellerId: self.sellerId, sku: self.sku, query, request).body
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
        _ query: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.ReplaceQuery,
        _ request: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Replace
    ) async throws(Amazon.SellingPartner.ListingsItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.ReplaceHeaders, Amazon.SellingPartner.ListingsItems.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.replace(sellerId: self.sellerId, sku: self.sku, query, request)
    }

    public func updateReply(
        _ query: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.UpdateQuery,
        _ request: AmazonSellingPartnerListingsItemsContracts.API.Items.Request.Update
    ) async throws(Amazon.SellingPartner.ListingsItems.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsContracts.API.Items.Reply.UpdateHeaders, Amazon.SellingPartner.ListingsItems.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.update(sellerId: self.sellerId, sku: self.sku, query, request)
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
