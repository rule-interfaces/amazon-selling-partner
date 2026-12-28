public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public struct PackingOptions: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan {
    public var packingOptions: Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.PackingOptions { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.InboundPlan.PackingOptions {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.ListPackingOptionsResponse {
        try await self.contract.inboundPlans.packingOptions.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingOptions.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        ).body
    }

    public func generate() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.GeneratePackingOptionsResponse {
        try await self.contract.inboundPlans.packingOptions.generate(inboundPlanId: self.inboundPlanId).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingOptions.Reply.ListHeaders, Amazon.SellingPartner.FulfillmentInbound.ListPackingOptionsResponse>
    {
        try await self.contract.inboundPlans.packingOptions.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingOptions.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        )
    }

    public func generateReply() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingOptions.Reply.GenerateHeaders,
            Amazon.SellingPartner.FulfillmentInbound.GeneratePackingOptionsResponse
        >
    {
        try await self.contract.inboundPlans.packingOptions.generate(inboundPlanId: self.inboundPlanId)
    }
}
