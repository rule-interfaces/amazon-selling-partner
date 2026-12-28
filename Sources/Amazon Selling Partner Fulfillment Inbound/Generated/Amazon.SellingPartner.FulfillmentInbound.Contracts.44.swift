public import Amazon_Selling_Partner_Fulfillment_Inbound_Types

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public struct PackingGroups: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public var packingGroups: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.PackingGroups { .init(contract: contract, inboundPlanId: inboundPlanId) }
}
