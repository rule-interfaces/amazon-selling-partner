public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public struct InboundShipments: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public var inboundShipments: Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundShipments { .init(contract: contract) }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundShipments {
    public func list(
        sortBy: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.SortBy? = nil,
        sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.SortOrder? = nil,
        shipmentStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.ShipmentStatus? = nil,
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> Amazon.SellingPartner.WarehousingAndDistribution.ShipmentListing {
        try await self.contract.inboundShipments.list(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery(
                sortBy: sortBy,
                sortOrder: sortOrder,
                shipmentStatus: shipmentStatus,
                updatedAfter: updatedAfter,
                updatedBefore: updatedBefore,
                maxResults: maxResults,
                nextToken: nextToken
            )
        ).body
    }

    public func listReply(
        sortBy: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.SortBy? = nil,
        sortOrder: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.SortOrder? = nil,
        shipmentStatus: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery.ShipmentStatus? = nil,
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply.ListHeaders, Amazon.SellingPartner.WarehousingAndDistribution.ShipmentListing>
    {
        try await self.contract.inboundShipments.list(
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.ListQuery(
                sortBy: sortBy,
                sortOrder: sortOrder,
                shipmentStatus: shipmentStatus,
                updatedAfter: updatedAfter,
                updatedBefore: updatedBefore,
                maxResults: maxResults,
                nextToken: nextToken
            )
        )
    }
}
