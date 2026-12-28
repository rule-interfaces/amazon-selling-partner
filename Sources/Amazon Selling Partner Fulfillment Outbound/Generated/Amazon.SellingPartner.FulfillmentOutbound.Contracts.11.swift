public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentOutbound.Path {
    public struct Orders: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API
    }
}

extension Amazon.SellingPartner.FulfillmentOutbound.Path {
    public var orders: Amazon.SellingPartner.FulfillmentOutbound.Path.Orders { .init(contract: contract) }
}

extension Amazon.SellingPartner.FulfillmentOutbound.Path.Orders {
    public func list(
        _ query: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListQuery,
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListHeaders
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> Amazon.SellingPartner.FulfillmentOutbound.ListOrdersResponse {
        try await self.contract.orders.list(query, headers).body
    }

    public func create(
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.CreateHeaders,
        _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.Create
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateReply {
        try await self.contract.orders.create(headers, request).body
    }

    public func listReply(
        _ query: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListQuery,
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListHeaders
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.ListHeaders, Amazon.SellingPartner.FulfillmentOutbound.ListOrdersResponse>
    {
        try await self.contract.orders.list(query, headers)
    }

    public func createReply(
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.CreateHeaders,
        _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.Create
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateHeaders, AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateReply>
    {
        try await self.contract.orders.create(headers, request)
    }
}
