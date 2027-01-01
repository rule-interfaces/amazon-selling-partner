public import Amazon_Selling_Partner_FBA_Inbound_Eligibility_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FBAInboundEligibility.Path.Eligibility {
    public struct ItemPreview: Sendable {
        package let contract: AmazonSellingPartnerFBAInboundEligibilityContracts.API
    }
}

extension Amazon.`Selling Partner`.FBAInboundEligibility.Path.Eligibility {
    public var itemPreview: Amazon.`Selling Partner`.FBAInboundEligibility.Path.Eligibility.ItemPreview { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FBAInboundEligibility.Path.Eligibility.ItemPreview {
    public func get(
        asin: String,
        program: AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery.Program,
        marketplaceIds: Amazon.`Selling Partner`.FBAInboundEligibility.Joined<String>? = nil
    ) async throws(Amazon.`Selling Partner`.FBAInboundEligibility.Failure) -> Amazon.`Selling Partner`.FBAInboundEligibility.GetItemEligibilityPreviewResponse {
        try await self.contract.eligibility.itemPreview.get(
            AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery(asin: asin, program: program, marketplaceIds: marketplaceIds)
        ).body
    }

    public func getReply(
        asin: String,
        program: AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery.Program,
        marketplaceIds: Amazon.`Selling Partner`.FBAInboundEligibility.Joined<String>? = nil
    ) async throws(Amazon.`Selling Partner`.FBAInboundEligibility.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Reply.GetHeaders,
            Amazon.`Selling Partner`.FBAInboundEligibility.GetItemEligibilityPreviewResponse
        >
    {
        try await self.contract.eligibility.itemPreview.get(
            AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery(asin: asin, program: program, marketplaceIds: marketplaceIds)
        )
    }
}
