public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public struct PlacementOption: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let placementOptionId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public func placementOption(_ placementOptionId: String) -> Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.PlacementOption {
        .init(contract: contract, inboundPlanId: inboundPlanId, placementOptionId: placementOptionId)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.PlacementOption {
    public func confirm() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ConfirmPlacementOptionResponse {
        try await self.contract.inboundPlans.placementOptions.confirm(inboundPlanId: self.inboundPlanId, placementOptionId: self.placementOptionId).body
    }

    public func confirmReply() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Reply.ConfirmHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.ConfirmPlacementOptionResponse
        >
    {
        try await self.contract.inboundPlans.placementOptions.confirm(inboundPlanId: self.inboundPlanId, placementOptionId: self.placementOptionId)
    }
}
