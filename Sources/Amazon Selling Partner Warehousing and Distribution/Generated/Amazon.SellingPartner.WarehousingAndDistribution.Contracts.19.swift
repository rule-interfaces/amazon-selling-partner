public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public struct InboundShipment: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path {
    public func inboundShipment(_ shipmentId: String) -> Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundShipment { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundShipment {
    public func get(
        skuQuantities: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.GetQuery.SkuQuantities? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> Amazon.SellingPartner.WarehousingAndDistribution.InboundShipment {
        try await self.contract.inboundShipments.get(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.GetQuery(skuQuantities: skuQuantities)
        ).body
    }

    public func getReply(
        skuQuantities: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.GetQuery.SkuQuantities? = nil
    ) async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Reply.GetHeaders, Amazon.SellingPartner.WarehousingAndDistribution.InboundShipment>
    {
        try await self.contract.inboundShipments.get(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Request.GetQuery(skuQuantities: skuQuantities)
        )
    }
}
