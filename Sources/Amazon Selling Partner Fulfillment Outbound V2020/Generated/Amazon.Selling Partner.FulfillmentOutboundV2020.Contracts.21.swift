public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
        package let featureName: String
        package let sellerSku: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features {
    public func item(_ featureName: String, _ sellerSku: String) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features.Item {
        .init(contract: contract, featureName: featureName, sellerSku: sellerSku)
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features.Item {
    public func get(marketplaceId: String) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFeatureSkuResponse {
        try await self.contract.features.inventory.get(
            featureName: self.featureName,
            sellerSku: self.sellerSku,
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Inventory.Request.GetFeatureNameSellerSkuQuery(marketplaceId: marketplaceId)
        ).body
    }

    public func getReply(
        marketplaceId: String
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Inventory.Reply.GetFeatureNameSellerSkuHeaders,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFeatureSkuResponse
        >
    {
        try await self.contract.features.inventory.get(
            featureName: self.featureName,
            sellerSku: self.sellerSku,
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Inventory.Request.GetFeatureNameSellerSkuQuery(marketplaceId: marketplaceId)
        )
    }
}
