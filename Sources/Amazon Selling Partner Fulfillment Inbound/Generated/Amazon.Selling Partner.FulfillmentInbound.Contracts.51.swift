public import Amazon_Selling_Partner_Fulfillment_Inbound_Types

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public struct PackingGroup: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let packingGroupId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public func packingGroup(_ packingGroupId: String) -> Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.PackingGroup {
        .init(contract: contract, inboundPlanId: inboundPlanId, packingGroupId: packingGroupId)
    }
}
