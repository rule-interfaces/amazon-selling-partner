public import Amazon_Selling_Partner_Fulfillment_Inbound_V0_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Path {
    public struct PrepInstructions: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Path {
    public var prepInstructions: Amazon.`Selling Partner`.FulfillmentInboundV0.Path.PrepInstructions { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.Path.PrepInstructions {
    public func get(
        shipToCountryCode: String,
        sellerSkuList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>? = nil,
        asinList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInboundV0.Failure) -> Amazon.`Selling Partner`.FulfillmentInboundV0.GetPrepInstructionsResponse {
        try await self.contract.prepInstructions.get(
            AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Request.GetQuery(shipToCountryCode: shipToCountryCode, sellerSkuList: sellerSkuList, asinList: asinList)
        ).body
    }

    public func getReply(
        shipToCountryCode: String,
        sellerSkuList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>? = nil,
        asinList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInboundV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Reply.GetHeaders, Amazon.`Selling Partner`.FulfillmentInboundV0.GetPrepInstructionsResponse>
    {
        try await self.contract.prepInstructions.get(
            AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Request.GetQuery(shipToCountryCode: shipToCountryCode, sellerSkuList: sellerSkuList, asinList: asinList)
        )
    }
}
