public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.PackingGroup {
    public struct Boxes: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
        package let packingGroupId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.PackingGroup {
    public var boxes: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.PackingGroup.Boxes { .init(contract: contract, inboundPlanId: inboundPlanId, packingGroupId: packingGroupId) }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.PackingGroup.Boxes {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.ListPackingGroupBoxesResponse {
        try await self.contract.inboundPlans.packingGroups.boxes.list(
            inboundPlanId: self.inboundPlanId,
            packingGroupId: self.packingGroupId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.Reply.ListHeaders,
            Amazon.SellingPartner.FulfillmentInbound.ListPackingGroupBoxesResponse
        >
    {
        try await self.contract.inboundPlans.packingGroups.boxes.list(
            inboundPlanId: self.inboundPlanId,
            packingGroupId: self.packingGroupId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        )
    }
}
