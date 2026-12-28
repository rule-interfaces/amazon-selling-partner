public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment {
    public struct Name: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let shipmentId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment {
    public var name: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment.Name { .init(contract: contract, inboundPlanId: inboundPlanId, shipmentId: shipmentId) }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipment.Name {
    public func update(name: String) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) {
        _ = try await self.contract.inboundPlans.shipments.name.update(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Name.Request.Update(name: name)
        )
    }

    public func updateReply(
        name: String
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Name.Reply.UpdateHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.inboundPlans.shipments.name.update(
            inboundPlanId: self.inboundPlanId,
            shipmentId: self.shipmentId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Name.Request.Update(name: name)
        )
    }
}
