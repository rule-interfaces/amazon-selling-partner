public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public struct Boxes: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public var boxes: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Boxes { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Boxes {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.ListInboundPlanBoxesResponse {
        try await self.contract.inboundPlans.boxes.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Boxes.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Boxes.Reply.ListHeaders, Amazon.SellingPartner.FulfillmentInbound.ListInboundPlanBoxesResponse>
    {
        try await self.contract.inboundPlans.boxes.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Boxes.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        )
    }
}
