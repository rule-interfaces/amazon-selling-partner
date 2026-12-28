public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public struct Cancellation: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public var cancellation: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Cancellation { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Cancellation {
    public func callAsFunction() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.CancelInboundPlanResponse {
        try await self.contract.inboundPlans.cancellation(inboundPlanId: self.inboundPlanId).body
    }

    public func reply() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Cancellation.Reply.CallAsFunctionHeaders,
            Amazon.SellingPartner.FulfillmentInbound.CancelInboundPlanResponse
        >
    {
        try await self.contract.inboundPlans.cancellation(inboundPlanId: self.inboundPlanId)
    }
}
