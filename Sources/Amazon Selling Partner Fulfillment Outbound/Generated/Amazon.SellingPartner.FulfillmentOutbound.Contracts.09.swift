public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentOutbound.Path {
    public struct Previews: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API
    }
}

extension Amazon.SellingPartner.FulfillmentOutbound.Path {
    public var previews: Amazon.SellingPartner.FulfillmentOutbound.Path.Previews { .init(contract: contract) }
}

extension Amazon.SellingPartner.FulfillmentOutbound.Path.Previews {
    public func get(
        destination: Amazon.SellingPartner.FulfillmentOutbound.PreviewDestination,
        lineItems: [Amazon.SellingPartner.FulfillmentOutbound.PreviewLineItem],
        channel: String? = nil,
        fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.PreviewFulfillmentConfiguration? = nil,
        origin: Amazon.SellingPartner.FulfillmentOutbound.OrderOrigin? = nil,
        excludeEstimatedFees: Bool? = nil,
        includePaymentOnDelivery: Bool? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> Amazon.SellingPartner.FulfillmentOutbound.GetOrderPreviewResponse {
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
        destination: Amazon.SellingPartner.FulfillmentOutbound.PreviewDestination,
        lineItems: [Amazon.SellingPartner.FulfillmentOutbound.PreviewLineItem],
        channel: String? = nil,
        fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.PreviewFulfillmentConfiguration? = nil,
        origin: Amazon.SellingPartner.FulfillmentOutbound.OrderOrigin? = nil,
        excludeEstimatedFees: Bool? = nil,
        includePaymentOnDelivery: Bool? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Reply.GetHeaders, Amazon.SellingPartner.FulfillmentOutbound.GetOrderPreviewResponse>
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
