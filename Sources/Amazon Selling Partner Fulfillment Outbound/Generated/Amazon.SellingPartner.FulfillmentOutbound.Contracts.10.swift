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
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.GetHeaders,
        _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.Get
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> Amazon.SellingPartner.FulfillmentOutbound.GetOffersResponse {
        try await self.contract.offers.get(headers, request).body
    }

    public func getReply(
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.GetHeaders,
        _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Request.Get
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Offers.Reply.GetHeaders, Amazon.SellingPartner.FulfillmentOutbound.GetOffersResponse>
    {
        try await self.contract.offers.get(headers, request)
    }
}
