public import Amazon_Selling_Partner_FBA_Inbound_Eligibility_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FBAInboundEligibility.Path.Eligibility {
    public struct ItemPreview: Sendable {
        package let contract: AmazonSellingPartnerFBAInboundEligibilityContracts.API
    }
}

extension Amazon.SellingPartner.FBAInboundEligibility.Path.Eligibility {
    public var itemPreview: Amazon.SellingPartner.FBAInboundEligibility.Path.Eligibility.ItemPreview { .init(contract: contract) }
}

extension Amazon.SellingPartner.FBAInboundEligibility.Path.Eligibility.ItemPreview {
    public func get(
        asin: String,
        program: AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery.Program,
        marketplaceIds: Amazon.SellingPartner.FBAInboundEligibility.Joined<String>? = nil
    ) async throws(Amazon.SellingPartner.FBAInboundEligibility.Failure) -> Amazon.SellingPartner.FBAInboundEligibility.GetItemEligibilityPreviewResponse {
        try await self.contract.eligibility.itemPreview.get(
            AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery(asin: asin, program: program, marketplaceIds: marketplaceIds)
        ).body
    }

    public func getReply(
        asin: String,
        program: AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery.Program,
        marketplaceIds: Amazon.SellingPartner.FBAInboundEligibility.Joined<String>? = nil
    ) async throws(Amazon.SellingPartner.FBAInboundEligibility.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Reply.GetHeaders,
            Amazon.SellingPartner.FBAInboundEligibility.GetItemEligibilityPreviewResponse
        >
    {
        try await self.contract.eligibility.itemPreview.get(
            AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery(asin: asin, program: program, marketplaceIds: marketplaceIds)
        )
    }
}
