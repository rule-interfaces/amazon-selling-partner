public import Amazon_Selling_Partner_Fulfillment_Inbound_Types

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public struct Shipments: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public var shipments: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Shipments { .init(contract: contract, inboundPlanId: inboundPlanId) }
}
