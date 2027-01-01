public import Amazon_Selling_Partner_Fulfillment_Inbound_Types

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public struct PackingGroups: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public var packingGroups: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.PackingGroups { .init(contract: contract, inboundPlanId: inboundPlanId) }
}
