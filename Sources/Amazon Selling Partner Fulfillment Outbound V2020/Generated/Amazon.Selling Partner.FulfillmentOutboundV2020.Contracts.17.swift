public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path {
    public struct ReturnReasonCodes: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path {
    public var returnReasonCodes: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.ReturnReasonCodes { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.ReturnReasonCodes {
    public func list(
        sellerSku: String,
        marketplaceId: String? = nil,
        sellerFulfillmentOrderId: String? = nil,
        language: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.ListReturnReasonCodesResponse {
        try await self.contract.returnReasonCodes.list(
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.ReturnReasonCodes.Request.ListQuery(
                sellerSku: sellerSku,
                marketplaceId: marketplaceId,
                sellerFulfillmentOrderId: sellerFulfillmentOrderId,
                language: language
            )
        ).body
    }

    public func listReply(
        sellerSku: String,
        marketplaceId: String? = nil,
        sellerFulfillmentOrderId: String? = nil,
        language: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.ReturnReasonCodes.Reply.ListHeaders,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.ListReturnReasonCodesResponse
        >
    {
        try await self.contract.returnReasonCodes.list(
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.ReturnReasonCodes.Request.ListQuery(
                sellerSku: sellerSku,
                marketplaceId: marketplaceId,
                sellerFulfillmentOrderId: sellerFulfillmentOrderId,
                language: language
            )
        )
    }
}
