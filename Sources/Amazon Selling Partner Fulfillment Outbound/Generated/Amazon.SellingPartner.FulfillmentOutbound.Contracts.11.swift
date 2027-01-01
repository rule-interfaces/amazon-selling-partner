public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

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
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageToken: String? = nil,
        shipments: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListQuery.Shipments? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> Amazon.SellingPartner.FulfillmentOutbound.ListOrdersResponse {
        try await self.contract.orders.list(
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListQuery(updatedAfter: updatedAfter, pageToken: pageToken, shipments: shipments),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId)
        ).body
    }

    public func create(
        orderId: String,
        destination: Amazon.SellingPartner.FulfillmentOutbound.OrderDestination,
        lineItems: [Amazon.SellingPartner.FulfillmentOutbound.CreateOrderLineItem],
        channel: String? = nil,
        fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.OrderFulfillmentConfiguration? = nil,
        origin: Amazon.SellingPartner.FulfillmentOutbound.OrderOrigin? = nil,
        paymentInformation: Amazon.SellingPartner.FulfillmentOutbound.PaymentInformation? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateReply {
        try await self.contract.orders.create(
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.CreateHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.Create(
                orderId: orderId,
                destination: destination,
                lineItems: lineItems,
                channel: channel,
                fulfillmentConfiguration: fulfillmentConfiguration,
                origin: origin,
                paymentInformation: paymentInformation
            )
        ).body
    }

    public func listReply(
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageToken: String? = nil,
        shipments: AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListQuery.Shipments? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.ListHeaders, Amazon.SellingPartner.FulfillmentOutbound.ListOrdersResponse>
    {
        try await self.contract.orders.list(
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListQuery(updatedAfter: updatedAfter, pageToken: pageToken, shipments: shipments),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.ListHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId)
        )
    }

    public func createReply(
        orderId: String,
        destination: Amazon.SellingPartner.FulfillmentOutbound.OrderDestination,
        lineItems: [Amazon.SellingPartner.FulfillmentOutbound.CreateOrderLineItem],
        channel: String? = nil,
        fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.OrderFulfillmentConfiguration? = nil,
        origin: Amazon.SellingPartner.FulfillmentOutbound.OrderOrigin? = nil,
        paymentInformation: Amazon.SellingPartner.FulfillmentOutbound.PaymentInformation? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateHeaders, AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Reply.CreateReply>
    {
        try await self.contract.orders.create(
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.CreateHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Orders.Request.Create(
                orderId: orderId,
                destination: destination,
                lineItems: lineItems,
                channel: channel,
                fulfillmentConfiguration: fulfillmentConfiguration,
                origin: origin,
                paymentInformation: paymentInformation
            )
        )
    }
}
