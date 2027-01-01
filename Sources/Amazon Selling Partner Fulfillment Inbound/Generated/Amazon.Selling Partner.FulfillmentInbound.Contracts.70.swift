public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct SelfShipAppointmentSlot: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
        package let slotId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public func selfShipAppointmentSlot(_ slotId: String) -> Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.SelfShipAppointmentSlot {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId, slotId: slotId)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.SelfShipAppointmentSlot {
    public func schedule(
        reasonComment: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Request.Schedule.ReasonComment? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ScheduleSelfShipAppointmentResponse {
        try await self.contract.inboundPlans.shipments.selfShipAppointmentSlots.schedule(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            slotId: self.slotId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Request.Schedule(reasonComment: reasonComment)
        ).body
    }

    public func scheduleReply(
        reasonComment: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Request.Schedule.ReasonComment? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Reply.ScheduleHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.ScheduleSelfShipAppointmentResponse
        >
    {
        try await self.contract.inboundPlans.shipments.selfShipAppointmentSlots.schedule(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            slotId: self.slotId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Request.Schedule(reasonComment: reasonComment)
        )
    }
}
