public import Amazon_Selling_Partner_Fulfillment_Outbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentOutbound.Path {
    public struct Offers: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API
    }
}

extension Amazon.SellingPartner.FulfillmentOutbound.Path {
    public var offers: Amazon.SellingPartner.FulfillmentOutbound.Path.Offers { .init(contract: contract) }
}

extension Amazon.SellingPartner.FulfillmentOutbound.Path.Offers {
    public func get(
        origin: Amazon.SellingPartner.FulfillmentOutbound.OrderOrigin,
        items: [Amazon.SellingPartner.FulfillmentOutbound.OfferItem],
        fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.OfferFulfillmentConfiguration? = nil,
        destination: Amazon.SellingPartner.FulfillmentOutbound.OfferDestination? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> Amazon.SellingPartner.FulfillmentOutbound.GetOffersResponse {
        try await self.contract.offers.get(
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.GetHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.Get(origin: origin, items: items, fulfillmentConfiguration: fulfillmentConfiguration, destination: destination)
        ).body
    }

    public func getReply(
        origin: Amazon.SellingPartner.FulfillmentOutbound.OrderOrigin,
        items: [Amazon.SellingPartner.FulfillmentOutbound.OfferItem],
        fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.OfferFulfillmentConfiguration? = nil,
        destination: Amazon.SellingPartner.FulfillmentOutbound.OfferDestination? = nil,
        xAmznFulfillmentServiceId: String? = nil
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Reply.GetHeaders, Amazon.SellingPartner.FulfillmentOutbound.GetOffersResponse>
    {
        try await self.contract.offers.get(
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.GetHeaders(xAmznFulfillmentServiceId: xAmznFulfillmentServiceId),
            AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.Get(origin: origin, items: items, fulfillmentConfiguration: fulfillmentConfiguration, destination: destination)
        )
    }
}
