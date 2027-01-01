public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path.InboundShipment {
    public struct Labels: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path.InboundShipment {
    public var labels: Amazon.`Selling Partner`.WarehousingAndDistribution.Path.InboundShipment.Labels { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.Path.InboundShipment.Labels {
    public func get(
        pageType: String? = nil,
        formatType: String? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure) -> Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabels {
        try await self.contract.inboundShipments.labels.get(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Request.GetQuery(pageType: pageType, formatType: formatType)
        ).body
    }

    public func getReply(
        pageType: String? = nil,
        formatType: String? = nil
    ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Reply.GetHeaders, Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabels>
    {
        try await self.contract.inboundShipments.labels.get(
            shipmentId: self.shipmentId,
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Request.GetQuery(pageType: pageType, formatType: formatType)
        )
    }
}
