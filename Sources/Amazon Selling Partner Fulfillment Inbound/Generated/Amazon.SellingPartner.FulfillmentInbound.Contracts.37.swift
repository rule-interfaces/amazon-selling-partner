public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.Items {
    public struct PrepDetails: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.Items {
    public var prepDetails: Amazon.SellingPartner.FulfillmentInbound.Path.Items.PrepDetails { .init(contract: contract) }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.Items.PrepDetails {
    public func list(marketplaceId: String, mskus: [String]) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.ListPrepDetailsResponse {
        try await self.contract.items.prepDetails.list(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Request.ListQuery(marketplaceId: marketplaceId, mskus: mskus)).body
    }

    public func set(
        marketplaceId: String,
        mskuPrepDetails: [Amazon.SellingPartner.FulfillmentInbound.MskuPrepDetailInput]
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.SetPrepDetailsResponse {
        try await self.contract.items.prepDetails.set(
            AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Request.Set(marketplaceId: marketplaceId, mskuPrepDetails: mskuPrepDetails)
        ).body
    }

    public func listReply(
        marketplaceId: String,
        mskus: [String]
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Reply.ListHeaders, Amazon.SellingPartner.FulfillmentInbound.ListPrepDetailsResponse>
    {
        try await self.contract.items.prepDetails.list(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Request.ListQuery(marketplaceId: marketplaceId, mskus: mskus))
    }

    public func setReply(
        marketplaceId: String,
        mskuPrepDetails: [Amazon.SellingPartner.FulfillmentInbound.MskuPrepDetailInput]
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Reply.SetHeaders, Amazon.SellingPartner.FulfillmentInbound.SetPrepDetailsResponse>
    {
        try await self.contract.items.prepDetails.set(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Request.Set(marketplaceId: marketplaceId, mskuPrepDetails: mskuPrepDetails))
    }
}
