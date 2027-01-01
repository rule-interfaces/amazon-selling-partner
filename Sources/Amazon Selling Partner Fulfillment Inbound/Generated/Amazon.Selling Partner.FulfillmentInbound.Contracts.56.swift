public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public struct Shipment: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public func shipment(_ shipmentId: String) -> Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
        .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Shipment {
    public func get() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.Shipment {
        try await self.contract.inboundPlans.shipments.get(inboundPlanId: self.inboundPlanId, shipmentId: self.shipmentId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Reply.GetHeaders, Amazon.`Selling Partner`.FulfillmentInbound.Shipment>
    {
        try await self.contract.inboundPlans.shipments.get(inboundPlanId: self.inboundPlanId, shipmentId: self.shipmentId)
    }
}
