public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundShipment {
    public struct LabelPageTypes: Sendable {
        package let contract: AmazonSellingPartnerWarehousingAndDistributionContracts.API
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundShipment {
    public var labelPageTypes: Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundShipment.LabelPageTypes { .init(contract: contract, shipmentId: shipmentId) }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.Path.InboundShipment.LabelPageTypes {
    public func list() async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure) -> Amazon.SellingPartner.WarehousingAndDistribution.ShipmentLabelPageTypes {
        try await self.contract.inboundShipments.labelPageTypes.list(shipmentId: self.shipmentId).body
    }

    public func listReply() async throws(Amazon.SellingPartner.WarehousingAndDistribution.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.LabelPageTypes.Reply.ListHeaders,
            Amazon.SellingPartner.WarehousingAndDistribution.ShipmentLabelPageTypes
        >
    {
        try await self.contract.inboundShipments.labelPageTypes.list(shipmentId: self.shipmentId)
    }
}
