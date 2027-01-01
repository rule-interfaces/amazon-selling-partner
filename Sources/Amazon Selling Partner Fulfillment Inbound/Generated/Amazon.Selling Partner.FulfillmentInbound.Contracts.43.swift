public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public struct Name: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public var name: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Name { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Name {
    public func update(name: String) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) {
        _ = try await self.contract.inboundPlans.name.update(inboundPlanId: self.inboundPlanId, AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Name.Request.Update(name: name))
    }

    public func updateReply(
        name: String
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Name.Reply.UpdateHeaders, HTTP.Reply.Nothing>
    {
        try await self.contract.inboundPlans.name.update(inboundPlanId: self.inboundPlanId, AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Name.Request.Update(name: name))
    }
}
