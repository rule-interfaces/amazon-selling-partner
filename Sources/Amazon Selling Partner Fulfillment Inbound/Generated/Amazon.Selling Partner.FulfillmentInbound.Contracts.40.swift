public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public struct Boxes: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public var boxes: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Boxes { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.Boxes {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ListInboundPlanBoxesResponse {
        try await self.contract.inboundPlans.boxes.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Boxes.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Boxes.Reply.ListHeaders, Amazon.`Selling Partner`.FulfillmentInbound.ListInboundPlanBoxesResponse>
    {
        try await self.contract.inboundPlans.boxes.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Boxes.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        )
    }
}
