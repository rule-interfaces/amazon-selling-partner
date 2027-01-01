public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path {
    public struct InboundPlans: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path {
    public var inboundPlans: Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlans { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.InboundPlans {
    public func list(
        pageSize: Int64? = nil,
        paginationToken: String? = nil,
        status: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.Status? = nil,
        sortBy: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.SortBy? = nil,
        sortOrder: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.SortOrder? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ListInboundPlansResponse {
        try await self.contract.inboundPlans.list(
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery(
                pageSize: pageSize,
                paginationToken: paginationToken,
                status: status,
                sortBy: sortBy,
                sortOrder: sortOrder
            )
        ).body
    }

    public func create(
        destinationMarketplaces: [String],
        items: [Amazon.`Selling Partner`.FulfillmentInbound.ItemInput],
        sourceAddress: Amazon.`Selling Partner`.FulfillmentInbound.AddressInput,
        name: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.CreateInboundPlanResponse {
        try await self.contract.inboundPlans.create(
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.Create(destinationMarketplaces: destinationMarketplaces, items: items, sourceAddress: sourceAddress, name: name)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        paginationToken: String? = nil,
        status: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.Status? = nil,
        sortBy: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.SortBy? = nil,
        sortOrder: AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery.SortOrder? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.ListHeaders, Amazon.`Selling Partner`.FulfillmentInbound.ListInboundPlansResponse>
    {
        try await self.contract.inboundPlans.list(
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.ListQuery(
                pageSize: pageSize,
                paginationToken: paginationToken,
                status: status,
                sortBy: sortBy,
                sortOrder: sortOrder
            )
        )
    }

    public func createReply(
        destinationMarketplaces: [String],
        items: [Amazon.`Selling Partner`.FulfillmentInbound.ItemInput],
        sourceAddress: Amazon.`Selling Partner`.FulfillmentInbound.AddressInput,
        name: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Reply.CreateHeaders, Amazon.`Selling Partner`.FulfillmentInbound.CreateInboundPlanResponse>
    {
        try await self.contract.inboundPlans.create(
            AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Request.Create(destinationMarketplaces: destinationMarketplaces, items: items, sourceAddress: sourceAddress, name: name)
        )
    }
}
