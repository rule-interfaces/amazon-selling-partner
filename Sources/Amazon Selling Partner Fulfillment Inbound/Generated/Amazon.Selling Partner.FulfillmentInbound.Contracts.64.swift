public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct SelfShipAppointmentCancellation: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public var selfShipAppointmentCancellation: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.SelfShipAppointmentCancellation {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.SelfShipAppointmentCancellation {
    public func callAsFunction(
        reasonComment: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction.ReasonComment? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.CancelSelfShipAppointmentResponse {
        try await self.contract.inboundPlans.shipments.selfShipAppointmentCancellation(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction(reasonComment: reasonComment)
        ).body
    }

    public func reply(
        reasonComment: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction.ReasonComment? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.Reply.CallAsFunctionHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.CancelSelfShipAppointmentResponse
        >
    {
        try await self.contract.inboundPlans.shipments.selfShipAppointmentCancellation(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction(reasonComment: reasonComment)
        )
    }
}
