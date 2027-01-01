public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path {
    public struct Features: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path {
    public var features: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features {
    public func list(marketplaceId: String) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFeaturesResponse {
        try await self.contract.features.list(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Request.ListQuery(marketplaceId: marketplaceId)).body
    }

    public func listReply(
        marketplaceId: String
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Reply.ListHeaders, Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFeaturesResponse>
    {
        try await self.contract.features.list(AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Request.ListQuery(marketplaceId: marketplaceId))
    }
}
