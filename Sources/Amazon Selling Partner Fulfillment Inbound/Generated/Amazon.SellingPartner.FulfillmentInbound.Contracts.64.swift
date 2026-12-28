public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct SelfShipAppointmentCancellation: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment {
    public var selfShipAppointmentCancellation: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment.SelfShipAppointmentCancellation {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId)
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment.SelfShipAppointmentCancellation {
    public func callAsFunction(
        reasonComment: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction.ReasonComment? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.CancelSelfShipAppointmentResponse {
        try await self.contract.inboundPlans.shipments.selfShipAppointmentCancellation(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction(reasonComment: reasonComment)
        ).body
    }

    public func reply(
        reasonComment: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction.ReasonComment? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.Reply.CallAsFunctionHeaders,
            Amazon.SellingPartner.FulfillmentInbound.CancelSelfShipAppointmentResponse
        >
    {
        try await self.contract.inboundPlans.shipments.selfShipAppointmentCancellation(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.RequestValues.CallAsFunction(reasonComment: reasonComment)
        )
    }
}
