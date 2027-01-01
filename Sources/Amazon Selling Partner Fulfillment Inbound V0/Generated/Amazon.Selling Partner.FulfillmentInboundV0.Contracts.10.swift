public import Amazon_Selling_Partner_Fulfillment_Inbound_V0_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Path {
    public struct Shipments: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Path {
    public var shipments: Amazon.`Selling Partner`.FulfillmentInboundV0.Path.Shipments { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Path.Shipments {
    public func list(
        queryType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery.QueryType,
        marketplaceId: String,
        shipmentStatusList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery.ShipmentStatusList>? = nil,
        shipmentIdList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>? = nil,
        lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInboundV0.Failure) -> Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentsResponse {
        try await self.contract.shipments.list(
            AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery(
                queryType: queryType,
                marketplaceId: marketplaceId,
                shipmentStatusList: shipmentStatusList,
                shipmentIdList: shipmentIdList,
                lastUpdatedAfter: lastUpdatedAfter,
                lastUpdatedBefore: lastUpdatedBefore,
                nextToken: nextToken
            )
        ).body
    }

    public func listReply(
        queryType: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery.QueryType,
        marketplaceId: String,
        shipmentStatusList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery.ShipmentStatusList>? = nil,
        shipmentIdList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>? = nil,
        lastUpdatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInboundV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Reply.ListHeaders, Amazon.`Selling Partner`.FulfillmentInboundV0.GetShipmentsResponse>
    {
        try await self.contract.shipments.list(
            AmazonSellingPartnerFulfillmentInboundV0Contracts.API.Shipments.Request.ListQuery(
                queryType: queryType,
                marketplaceId: marketplaceId,
                shipmentStatusList: shipmentStatusList,
                shipmentIdList: shipmentIdList,
                lastUpdatedAfter: lastUpdatedAfter,
                lastUpdatedBefore: lastUpdatedBefore,
                nextToken: nextToken
            )
        )
    }
}
