public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct DeliveryChallanDocument: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment {
    public var deliveryChallanDocument: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment.DeliveryChallanDocument {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId)
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment.DeliveryChallanDocument {
    public func get() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.GetDeliveryChallanDocumentResponse {
        try await self.contract.inboundPlans.shipments.deliveryChallanDocument.get(inboundPlanId: self.inboundPlanId, shipmentId: self.shipmentId).body
    }

    public func getReply() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryChallanDocument.Reply.GetHeaders,
            Amazon.SellingPartner.FulfillmentInbound.GetDeliveryChallanDocumentResponse
        >
    {
        try await self.contract.inboundPlans.shipments.deliveryChallanDocument.get(inboundPlanId: self.inboundPlanId, shipmentId: self.shipmentId)
    }
}
