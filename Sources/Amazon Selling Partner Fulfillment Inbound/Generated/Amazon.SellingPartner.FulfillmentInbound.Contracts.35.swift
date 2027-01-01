public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path.Items {
    public struct Compliance: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.Items {
    public var compliance: Amazon.SellingPartner.FulfillmentInbound.Path.Items.Compliance { .init(contract: contract) }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.Items.Compliance {
    public func list(
        mskus: [String],
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.ListItemComplianceDetailsResponse {
        try await self.contract.items.compliance.list(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.ListQuery(mskus: mskus, marketplaceId: marketplaceId)).body
    }

    public func update(
        marketplaceId: String,
        msku: String,
        taxDetails: Amazon.SellingPartner.FulfillmentInbound.TaxDetails
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.UpdateItemComplianceDetailsResponse {
        try await self.contract.items.compliance.update(
            AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.UpdateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.Update(msku: msku, taxDetails: taxDetails)
        ).body
    }

    public func listReply(
        mskus: [String],
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply.ListHeaders, Amazon.SellingPartner.FulfillmentInbound.ListItemComplianceDetailsResponse>
    {
        try await self.contract.items.compliance.list(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.ListQuery(mskus: mskus, marketplaceId: marketplaceId))
    }

    public func updateReply(
        marketplaceId: String,
        msku: String,
        taxDetails: Amazon.SellingPartner.FulfillmentInbound.TaxDetails
    ) async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply.UpdateHeaders, Amazon.SellingPartner.FulfillmentInbound.UpdateItemComplianceDetailsResponse>
    {
        try await self.contract.items.compliance.update(
            AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.UpdateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.Update(msku: msku, taxDetails: taxDetails)
        )
    }
}
