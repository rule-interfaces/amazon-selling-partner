public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public struct ReplenishmentOrders: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public var replenishmentOrders: Amazon.SellingPartner.WarehousingAndDistribution.Path.ReplenishmentOrders { .init(contract: contract) }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.ReplenishmentOrders {
    public func list(
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.ListQuery.SortOrder? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> Amazon.SellingPartner.WarehousingAndDistribution.ReplenishmentOrderListing {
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
        preferences: Amazon.SellingPartner.WarehousingAndDistribution.ReplenishmentPreferences? = nil,
        products: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionProduct]? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> Amazon.SellingPartner.WarehousingAndDistribution.ReplenishmentOrderReference {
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
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.ListHeaders,
            Amazon.SellingPartner.WarehousingAndDistribution.ReplenishmentOrderListing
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
        preferences: Amazon.SellingPartner.WarehousingAndDistribution.ReplenishmentPreferences? = nil,
        products: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionProduct]? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Reply.CreateHeaders,
            Amazon.SellingPartner.WarehousingAndDistribution.ReplenishmentOrderReference
        >
    {
        try await self.contract.replenishmentOrders.create(AmazonSellingPartnerWarehousingAndDistributionContracts.API.ReplenishmentOrders.Request.Create(preferences: preferences, products: products))
    }
}
