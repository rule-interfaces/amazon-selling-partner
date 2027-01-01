public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public struct PackingOption: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let packingOptionId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public func packingOption(_ packingOptionId: String) -> Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.PackingOption {
        .init(contract: contract, inboundPlanId: inboundPlanId, packingOptionId: packingOptionId)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.PackingOption {
    public func confirm() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ConfirmPackingOptionResponse {
        try await self.contract.inboundPlans.packingOptions.confirm(inboundPlanId: self.inboundPlanId, packingOptionId: self.packingOptionId).body
    }

    public func confirmReply() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingOptions.Reply.ConfirmHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.ConfirmPackingOptionResponse
        >
    {
        try await self.contract.inboundPlans.packingOptions.confirm(inboundPlanId: self.inboundPlanId, packingOptionId: self.packingOptionId)
    }
}
