public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public struct Inventory: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public var inventory: Amazon.`Selling Partner`.WarehousingAndDistribution.Path.Inventory { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path.Inventory {
    public func list(
        sku: String? = nil,
        sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery.SortOrder? = nil,
        details: AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery.Details? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) -> Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryListing {
        try await self.contract.inventory.list(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery(sku: sku, sortOrder: sortOrder, details: details, nextToken: nextToken, maxResults: maxResults)
        ).body
    }

    public func listReply(
        sku: String? = nil,
        sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery.SortOrder? = nil,
        details: AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery.Details? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Reply.ListHeaders, Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryListing>
    {
        try await self.contract.inventory.list(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.Inventory.Request.ListQuery(sku: sku, sortOrder: sortOrder, details: details, nextToken: nextToken, maxResults: maxResults)
        )
    }
}
