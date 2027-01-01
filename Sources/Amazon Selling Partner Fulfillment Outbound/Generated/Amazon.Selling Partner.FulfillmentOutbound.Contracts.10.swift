public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path {
    public struct Offers: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path {
    public var offers: Amazon.`Selling Partner`.FulfillmentOutbound.Path.Offers { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FulfillmentOutbound.Path.Offers {
    public func get(
        origin: Amazon.`Selling Partner`.FulfillmentOutbound.OrderOrigin,
        items: [Amazon.`Selling Partner`.FulfillmentOutbound.OfferItem],
        fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.OfferFulfillmentConfiguration? = nil,
        destination: Amazon.`Selling Partner`.FulfillmentOutbound.OfferDestination? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutbound.Failure) -> Amazon.`Selling Partner`.FulfillmentOutbound.GetOffersResponse {
        try await self.contract.offers.get(
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.GetHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.Get(origin: origin, items: items, fulfillmentConfiguration: fulfillmentConfiguration, destination: destination)
        ).body
    }

    public func getReply(
        origin: Amazon.`Selling Partner`.FulfillmentOutbound.OrderOrigin,
        items: [Amazon.`Selling Partner`.FulfillmentOutbound.OfferItem],
        fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.OfferFulfillmentConfiguration? = nil,
        destination: Amazon.`Selling Partner`.FulfillmentOutbound.OfferDestination? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Reply.GetHeaders, Amazon.`Selling Partner`.FulfillmentOutbound.GetOffersResponse>
    {
        try await self.contract.offers.get(
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.GetHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.Get(origin: origin, items: items, fulfillmentConfiguration: fulfillmentConfiguration, destination: destination)
        )
    }
}
