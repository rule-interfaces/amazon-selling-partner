public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public struct ReplenishmentOrders: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public var replenishmentOrders: Amazon.`Selling Partner`.WarehousingAndDistribution.Path.ReplenishmentOrders { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path.ReplenishmentOrders {
    public func list(
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.ListQuery.SortOrder? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) -> Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrderListing {
        try await self.contract.replenishmentOrders.list(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.ListQuery(
                updatedAfter: updatedAfter,
                updatedBefore: updatedBefore,
                sortOrder: sortOrder,
                maxResults: maxResults,
                nextToken: nextToken
            )
        ).body
    }

    public func create(
        preferences: Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentPreferences? = nil,
        products: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionProduct]? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) -> Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrderReference {
        try await self.contract.replenishmentOrders.create(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.Create(preferences: preferences, products: products)
        ).body
    }

    public func listReply(
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.ListQuery.SortOrder? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ListHeaders,
            Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrderListing
        >
    {
        try await self.contract.replenishmentOrders.list(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.ListQuery(
                updatedAfter: updatedAfter,
                updatedBefore: updatedBefore,
                sortOrder: sortOrder,
                maxResults: maxResults,
                nextToken: nextToken
            )
        )
    }

    public func createReply(
        preferences: Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentPreferences? = nil,
        products: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionProduct]? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.CreateHeaders,
            Amazon.`Selling Partner`.WarehousingAndDistribution.ReplenishmentOrderReference
        >
    {
        try await self.contract.replenishmentOrders.create(AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.Create(preferences: preferences, products: products))
    }
}
