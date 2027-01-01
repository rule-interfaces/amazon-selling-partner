public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public struct Cancellation: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public var cancellation: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Cancellation { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Cancellation {
    public func callAsFunction() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.CancelInboundPlanResponse {
        try await self.contract.inboundPlans.cancellation(inboundPlanId: self.inboundPlanId).body
    }

    public func reply() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Cancellation.Reply.CallAsFunctionHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.CancelInboundPlanResponse
        >
    {
        try await self.contract.inboundPlans.cancellation(inboundPlanId: self.inboundPlanId)
    }
}
