public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct TrackingDetails: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public var trackingDetails: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.TrackingDetails {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.TrackingDetails {
    public func update(
        trackingDetails: Amazon.`Selling Partner`.FulfillmentInbound.TrackingDetailsInput
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.UpdateShipmentTrackingDetailsResponse {
        try await self.contract.inboundPlans.shipments.trackingDetails.update(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Request.Update(trackingDetails: trackingDetails)
        ).body
    }

    public func updateReply(
        trackingDetails: Amazon.`Selling Partner`.FulfillmentInbound.TrackingDetailsInput
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Reply.UpdateHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.UpdateShipmentTrackingDetailsResponse
        >
    {
        try await self.contract.inboundPlans.shipments.trackingDetails.update(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Request.Update(trackingDetails: trackingDetails)
        )
    }
}
