public import Amazon_Selling_Partner_Listings_Items_V2020_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ListingsItemsV2020.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerListingsItemsV2020Contracts.API
        package let sellerId: String
        package let sku: String
    }
}

extension Amazon.SellingPartner.ListingsItemsV2020.Path {
    public func item(_ sellerId: String, _ sku: String) -> Amazon.SellingPartner.ListingsItemsV2020.Path.Item { .init(contract: contract, sellerId: sellerId, sku: sku) }
}

extension Amazon.SellingPartner.ListingsItemsV2020.Path.Item {
    public func replace(
        _ query: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.ReplaceQuery,
        _ request: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace
    ) async throws(Amazon.SellingPartner.ListingsItemsV2020.Failure) -> Amazon.SellingPartner.ListingsItemsV2020.ListingsItemSubmissionResponse {
        try await self.contract.items.replace(sellerId: self.sellerId, sku: self.sku, query, request).body
    }

    public func update(
        _ query: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.UpdateQuery,
        _ request: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Update
    ) async throws(Amazon.SellingPartner.ListingsItemsV2020.Failure) -> Amazon.SellingPartner.ListingsItemsV2020.ListingsItemSubmissionResponse {
        try await self.contract.items.update(sellerId: self.sellerId, sku: self.sku, query, request).body
    }

    public func delete(
        marketplaceIds: Amazon.SellingPartner.ListingsItemsV2020.Joined<String>,
        issueLocale: String? = nil
    ) async throws(Amazon.SellingPartner.ListingsItemsV2020.Failure) -> Amazon.SellingPartner.ListingsItemsV2020.ListingsItemSubmissionResponse {
        try await self.contract.items.delete(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.DeleteQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale)
        ).body
    }

    public func replaceReply(
        _ query: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.ReplaceQuery,
        _ request: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Replace
    ) async throws(Amazon.SellingPartner.ListingsItemsV2020.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.ReplaceHeaders, Amazon.SellingPartner.ListingsItemsV2020.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.replace(sellerId: self.sellerId, sku: self.sku, query, request)
    }

    public func updateReply(
        _ query: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.UpdateQuery,
        _ request: AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.Update
    ) async throws(Amazon.SellingPartner.ListingsItemsV2020.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.UpdateHeaders, Amazon.SellingPartner.ListingsItemsV2020.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.update(sellerId: self.sellerId, sku: self.sku, query, request)
    }

    public func deleteReply(
        marketplaceIds: Amazon.SellingPartner.ListingsItemsV2020.Joined<String>,
        issueLocale: String? = nil
    ) async throws(Amazon.SellingPartner.ListingsItemsV2020.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Reply.DeleteHeaders, Amazon.SellingPartner.ListingsItemsV2020.ListingsItemSubmissionResponse>
    {
        try await self.contract.items.delete(
            sellerId: self.sellerId,
            sku: self.sku,
            AmazonSellingPartnerListingsItemsV2020Contracts.API.Items.Request.DeleteQuery(marketplaceIds: marketplaceIds, issueLocale: issueLocale)
        )
    }
}
