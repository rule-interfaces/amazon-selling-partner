public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct SelfShipAppointmentSlots: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public var selfShipAppointmentSlots: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.SelfShipAppointmentSlots {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment.SelfShipAppointmentSlots {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.GetSelfShipAppointmentSlotsResponse {
        try await self.contract.inboundPlans.shipments.selfShipAppointmentSlots.list(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        ).body
    }

    public func generate(
        desiredEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        desiredStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.GenerateSelfShipAppointmentSlotsResponse {
        try await self.contract.inboundPlans.shipments.selfShipAppointmentSlots.generate(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Request.Generate(desiredEndDate: desiredEndDate, desiredStartDate: desiredStartDate)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Reply.ListHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.GetSelfShipAppointmentSlotsResponse
        >
    {
        try await self.contract.inboundPlans.shipments.selfShipAppointmentSlots.list(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        )
    }

    public func generateReply(
        desiredEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        desiredStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Reply.GenerateHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.GenerateSelfShipAppointmentSlotsResponse
        >
    {
        try await self.contract.inboundPlans.shipments.selfShipAppointmentSlots.generate(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Request.Generate(desiredEndDate: desiredEndDate, desiredStartDate: desiredStartDate)
        )
    }
}
