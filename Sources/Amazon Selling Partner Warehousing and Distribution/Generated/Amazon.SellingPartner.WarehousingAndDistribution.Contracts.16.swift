public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public struct OutboundOrders: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public var outboundOrders: Amazon.SellingPartner.WarehousingAndDistribution.Path.OutboundOrders { .init(contract: contract) }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.OutboundOrders {
    public func list(
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Request.ListQuery.SortOrder? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> Amazon.SellingPartner.WarehousingAndDistribution.OutboundListing {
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
        orderPreferences: [Amazon.SellingPartner.WarehousingAndDistribution.OrderAttribute]? = nil,
        packagesToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        productsToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> Amazon.SellingPartner.WarehousingAndDistribution.OutboundOrderReference {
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
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.ListHeaders, Amazon.SellingPartner.WarehousingAndDistribution.OutboundListing>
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
        orderPreferences: [Amazon.SellingPartner.WarehousingAndDistribution.OrderAttribute]? = nil,
        packagesToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageQuantity]? = nil,
        productsToOutbound: [Amazon.SellingPartner.WarehousingAndDistribution.ProductQuantity]? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.OutboundOrders.Reply.CreateHeaders, Amazon.SellingPartner.WarehousingAndDistribution.OutboundOrderReference>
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
