public import Amazon_Selling_Partner_Fulfillment_Inbound_V0_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Path {
    public struct ShipmentItems: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Path {
    public var shipmentItems: Amazon.`Selling Partner`.FulfillmentInboundV0.Path.ShipmentItems { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Path.ShipmentItems {
    public func list(
        queryType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Request.ListQuery.QueryType,
        marketplaceId: String,
        lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInboundV0.Failure) -> Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentItemsResponse {
        try await self.contract.shipmentItems.list(
            AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Request.ListQuery(
                queryType: queryType,
                marketplaceId: marketplaceId,
                lastUpdatedAfter: lastUpdatedAfter,
                lastUpdatedBefore: lastUpdatedBefore,
                nextToken: nextToken
            )
        ).body
    }

    public func listReply(
        queryType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Request.ListQuery.QueryType,
        marketplaceId: String,
        lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInboundV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Reply.ListHeaders, Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentItemsResponse>
    {
        try await self.contract.shipmentItems.list(
            AmazonSellingPartnerFulfillmentInboundV0Contracts.API.ShipmentItems.Request.ListQuery(
                queryType: queryType,
                marketplaceId: marketplaceId,
                lastUpdatedAfter: lastUpdatedAfter,
                lastUpdatedBefore: lastUpdatedBefore,
                nextToken: nextToken
            )
        )
    }
}
