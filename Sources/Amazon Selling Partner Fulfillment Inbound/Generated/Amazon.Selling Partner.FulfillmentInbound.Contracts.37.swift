public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.Items {
    public struct PrepDetails: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.Items {
    public var prepDetails: Amazon.`Selling Partner`.FulfillmentInbound.Path.Items.PrepDetails { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.Items.PrepDetails {
    public func list(marketplaceId: String, mskus: [String]) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.ListPrepDetailsResponse {
        try await self.contract.items.prepDetails.list(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Request.ListQuery(marketplaceId: marketplaceId, mskus: mskus)).body
    }

    public func set(
        marketplaceId: String,
        mskuPrepDetails: [Amazon.`Selling Partner`.FulfillmentInbound.MskuPrepDetailInput]
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.SetPrepDetailsResponse {
        try await self.contract.items.prepDetails.set(
            AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Request.Set(marketplaceId: marketplaceId, mskuPrepDetails: mskuPrepDetails)
        ).body
    }

    public func listReply(
        marketplaceId: String,
        mskus: [String]
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Reply.ListHeaders, Amazon.`Selling Partner`.FulfillmentInbound.ListPrepDetailsResponse>
    {
        try await self.contract.items.prepDetails.list(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Request.ListQuery(marketplaceId: marketplaceId, mskus: mskus))
    }

    public func setReply(
        marketplaceId: String,
        mskuPrepDetails: [Amazon.`Selling Partner`.FulfillmentInbound.MskuPrepDetailInput]
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Reply.SetHeaders, Amazon.`Selling Partner`.FulfillmentInbound.SetPrepDetailsResponse>
    {
        try await self.contract.items.prepDetails.set(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Request.Set(marketplaceId: marketplaceId, mskuPrepDetails: mskuPrepDetails))
    }
}
