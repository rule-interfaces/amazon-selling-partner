public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct SourceAddress: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public var sourceAddress: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.SourceAddress { .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.SourceAddress {
    public func update(
        address: Amazon.`Selling Partner`.FulfillmentInbound.AddressInput
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.UpdateShipmentSourceAddressResponse {
        try await self.contract.inboundPlans.shipments.sourceAddress.update(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Request.Update(address: address)
        ).body
    }

    public func updateReply(
        address: Amazon.`Selling Partner`.FulfillmentInbound.AddressInput
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Reply.UpdateHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.UpdateShipmentSourceAddressResponse
        >
    {
        try await self.contract.inboundPlans.shipments.sourceAddress.update(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Request.Update(address: address)
        )
    }
}
