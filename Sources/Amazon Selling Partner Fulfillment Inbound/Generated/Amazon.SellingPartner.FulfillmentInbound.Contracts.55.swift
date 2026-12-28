public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public struct PlacementOption: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let placementOptionId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public func placementOption(_ placementOptionId: String) -> Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.PlacementOption {
        .init(contract: contract, inboundPlanId: inboundPlanId, placementOptionId: placementOptionId)
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.PlacementOption {
    public func confirm() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.ConfirmPlacementOptionResponse {
        try await self.contract.inboundPlans.placementOptions.confirm(inboundPlanId: self.inboundPlanId, placementOptionId: self.placementOptionId).body
    }

    public func confirmReply() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Reply.ConfirmHeaders,
            Amazon.SellingPartner.FulfillmentInbound.ConfirmPlacementOptionResponse
        >
    {
        try await self.contract.inboundPlans.placementOptions.confirm(inboundPlanId: self.inboundPlanId, placementOptionId: self.placementOptionId)
    }
}
