public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public struct OutboundOrders: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path {
    public var outboundOrders: Amazon.`Selling Partner`.WarehousingAndDistribution.Path.OutboundOrders { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path.OutboundOrders {
    public func list(
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.ListQuery.SortOrder? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) -> Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundListing {
        try await self.contract.outboundOrders.list(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.ListQuery(
                updatedAfter: updatedAfter,
                updatedBefore: updatedBefore,
                sortOrder: sortOrder,
                maxResults: maxResults,
                nextToken: nextToken
            )
        ).body
    }

    public func create(
        orderPreferences: [Amazon.`Selling Partner`.WarehousingAndDistribution.OrderAttribute]? = nil,
        packagesToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        productsToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) -> Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrderReference {
        try await self.contract.outboundOrders.create(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Create(
                orderPreferences: orderPreferences,
                packagesToOutbound: packagesToOutbound,
                productsToOutbound: productsToOutbound
            )
        ).body
    }

    public func listReply(
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.ListQuery.SortOrder? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ListHeaders, Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundListing>
    {
        try await self.contract.outboundOrders.list(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.ListQuery(
                updatedAfter: updatedAfter,
                updatedBefore: updatedBefore,
                sortOrder: sortOrder,
                maxResults: maxResults,
                nextToken: nextToken
            )
        )
    }

    public func createReply(
        orderPreferences: [Amazon.`Selling Partner`.WarehousingAndDistribution.OrderAttribute]? = nil,
        packagesToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        productsToOutbound: [Amazon.`Selling Partner`.WarehousingAndDistribution.ProductQuantity]? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.CreateHeaders,
            Amazon.`Selling Partner`.WarehousingAndDistribution.OutboundOrderReference
        >
    {
        try await self.contract.outboundOrders.create(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.Create(
                orderPreferences: orderPreferences,
                packagesToOutbound: packagesToOutbound,
                productsToOutbound: productsToOutbound
            )
        )
    }
}
