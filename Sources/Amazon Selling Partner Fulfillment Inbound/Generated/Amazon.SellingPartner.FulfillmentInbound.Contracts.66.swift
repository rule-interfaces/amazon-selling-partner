public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct SourceAddress: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment {
    public var sourceAddress: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment.SourceAddress { .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId) }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment.SourceAddress {
    public func update(
        address: Amazon.SellingPartner.FulfillmentInbound.AddressInput
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.UpdateShipmentSourceAddressResponse {
        try await self.contract.inboundPlans.shipments.sourceAddress.update(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Request.Update(address: address)
        ).body
    }

    public func updateReply(
        address: Amazon.SellingPartner.FulfillmentInbound.AddressInput
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Reply.UpdateHeaders,
            Amazon.SellingPartner.FulfillmentInbound.UpdateShipmentSourceAddressResponse
        >
    {
        try await self.contract.inboundPlans.shipments.sourceAddress.update(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Request.Update(address: address)
        )
    }
}
