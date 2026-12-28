public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundShipment {
    public struct Transport: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundShipment {
    public var transport: Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundShipment.Transport { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundShipment.Transport {
    public func update(trackingDetails: [Amazon.SellingPartner.WarehousingAndDistribution.TrackingDetails]) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) {
        _ = try await self.contract.inboundShipments.transport.update(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Request.Update(trackingDetails: trackingDetails)
        )
    }

    public func updateReply(
        trackingDetails: [Amazon.SellingPartner.WarehousingAndDistribution.TrackingDetails]
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Reply.UpdateHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.inboundShipments.transport.update(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Transport.Request.Update(trackingDetails: trackingDetails)
        )
    }
}
