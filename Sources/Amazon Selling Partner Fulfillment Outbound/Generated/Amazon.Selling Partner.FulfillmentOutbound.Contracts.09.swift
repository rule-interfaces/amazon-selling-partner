public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path {
    public struct Previews: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path {
    public var previews: Amazon.`Selling Partner`.FulfillmentOutbound.Path.Previews { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Previews {
    public func get(
        destination: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewDestination,
        lineItems: [Amazon.`Selling Partner`.FulfillmentOutbound.PreviewLineItem],
        channel: String? = nil,
        fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewFulfillmentConfiguration? = nil,
        origin: Amazon.`Selling Partner`.FulfillmentOutbound.OrderOrigin? = nil,
        excludeEstimatedFees: Bool? = nil,
        includePaymentOnDelivery: Bool? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutbound.Failure) -> Amazon.`Selling Partner`.FulfillmentOutbound.GetOrderPreviewResponse {
        try await self.contract.previews.get(
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.GetHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.Get(
                destination: destination,
                lineItems: lineItems,
                channel: channel,
                fulfillmentConfiguration: fulfillmentConfiguration,
                origin: origin,
                excludeEstimatedFees: excludeEstimatedFees,
                includePaymentOnDelivery: includePaymentOnDelivery
            )
        ).body
    }

    public func getReply(
        destination: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewDestination,
        lineItems: [Amazon.`Selling Partner`.FulfillmentOutbound.PreviewLineItem],
        channel: String? = nil,
        fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.PreviewFulfillmentConfiguration? = nil,
        origin: Amazon.`Selling Partner`.FulfillmentOutbound.OrderOrigin? = nil,
        excludeEstimatedFees: Bool? = nil,
        includePaymentOnDelivery: Bool? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Reply.GetHeaders, Amazon.`Selling Partner`.FulfillmentOutbound.GetOrderPreviewResponse>
    {
        try await self.contract.previews.get(
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.GetHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.Get(
                destination: destination,
                lineItems: lineItems,
                channel: channel,
                fulfillmentConfiguration: fulfillmentConfiguration,
                origin: origin,
                excludeEstimatedFees: excludeEstimatedFees,
                includePaymentOnDelivery: includePaymentOnDelivery
            )
        )
    }
}
