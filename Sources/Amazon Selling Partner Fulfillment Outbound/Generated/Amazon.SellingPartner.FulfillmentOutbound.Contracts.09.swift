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
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.GetHeaders,
        _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.Get
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure) -> Amazon.SellingPartner.FulfillmentOutbound.GetOrderPreviewResponse {
        try await self.contract.previews.get(headers, request).body
    }

    public func getReply(
        _ headers: AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.GetHeaders,
        _ request: AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Request.Get
    ) async throws(Amazon.SellingPartner.FulfillmentOutbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundContracts.API.Previews.Reply.GetHeaders, Amazon.SellingPartner.FulfillmentOutbound.GetOrderPreviewResponse>
    {
        try await self.contract.previews.get(headers, request)
    }
}
