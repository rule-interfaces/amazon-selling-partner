public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public var items: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Items { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Items {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.ListInboundPlanItemsResponse {
        try await self.contract.inboundPlans.items.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Items.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Items.Reply.ListHeaders, Amazon.SellingPartner.FulfillmentInbound.ListInboundPlanItemsResponse>
    {
        try await self.contract.inboundPlans.items.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Items.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        )
    }
}
