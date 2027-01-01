public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features {
    public struct Feature: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
        package let featureName: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features {
    public func feature(_ featureName: String) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features.Feature { .init(contract: contract, featureName: featureName) }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features.Feature {
    public func get(
        marketplaceId: String,
        nextToken: String? = nil,
        queryStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFeatureInventoryResponse {
        try await self.contract.features.inventory.get(
            featureName: self.featureName,
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Inventory.Request.GetFeatureNameQuery(marketplaceId: marketplaceId, nextToken: nextToken, queryStartDate: queryStartDate)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        nextToken: String? = nil,
        queryStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Inventory.Reply.GetFeatureNameQueryHeaders,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.GetFeatureInventoryResponse
        >
    {
        try await self.contract.features.inventory.get(
            featureName: self.featureName,
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.Features.Inventory.Request.GetFeatureNameQuery(marketplaceId: marketplaceId, nextToken: nextToken, queryStartDate: queryStartDate)
        )
    }
}
