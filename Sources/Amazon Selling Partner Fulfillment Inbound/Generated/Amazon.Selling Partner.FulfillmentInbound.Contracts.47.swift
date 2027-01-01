public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public struct PlacementOptions: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let inboundPlanId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan {
    public var placementOptions: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.PlacementOptions { .init(contract: contract, inboundPlanId: inboundPlanId) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlan.PlacementOptions {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ListPlacementOptionsResponse {
        try await self.contract.inboundPlans.placementOptions.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        ).body
    }

    public func generate(
        customPlacement: [Amazon.`Selling Partner`.FulfillmentInbound.CustomPlacementInput]? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.GeneratePlacementOptionsResponse {
        try await self.contract.inboundPlans.placementOptions.generate(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Request.Generate(customPlacement: customPlacement)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Reply.ListHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.ListPlacementOptionsResponse
        >
    {
        try await self.contract.inboundPlans.placementOptions.list(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Request.ListQuery(pageSize: pageSize, paginationToken: paginationToken)
        )
    }

    public func generateReply(
        customPlacement: [Amazon.`Selling Partner`.FulfillmentInbound.CustomPlacementInput]? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Reply.GenerateHeaders,
            Amazon.`Selling Partner`.FulfillmentInbound.GeneratePlacementOptionsResponse
        >
    {
        try await self.contract.inboundPlans.placementOptions.generate(
            inboundPlanId: self.inboundPlanId,
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Request.Generate(customPlacement: customPlacement)
        )
    }
}
