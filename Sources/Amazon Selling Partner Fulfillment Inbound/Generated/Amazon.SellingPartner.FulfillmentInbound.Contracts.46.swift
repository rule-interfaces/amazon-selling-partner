public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public struct Pallets: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public var pallets: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Pallets { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.Pallets {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.ListInboundPlanPalletsResponse {
        try await self.contract.inboundPlans.pallets.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Pallets.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Pallets.Reply.ListHeaders, Amazon.SellingPartner.FulfillmentInbound.ListInboundPlanPalletsResponse>
    {
        try await self.contract.inboundPlans.pallets.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Pallets.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        )
    }
}
