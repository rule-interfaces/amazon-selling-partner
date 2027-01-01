public import Amazon_Selling_Partner_Product_Pricing_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ProductPricing.Path.Items {
    public struct CompetitiveSummary: Sendable {
        package let contract: AmazonSellingPartnerProductPricingContracts.API
    }
}

extension Amazon.`Selling Partner`.ProductPricing.Path.Items {
    public var competitiveSummary: Amazon.`Selling Partner`.ProductPricing.Path.Items.CompetitiveSummary { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.ProductPricing.Path.Items.CompetitiveSummary {
    public func get(
        requests: [Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryRequest]
    ) async throws(Amazon.`Selling Partner`.ProductPricing.Failure) -> Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryBatchResponse {
        try await self.contract.items.competitiveSummary.get(AmazonSellingPartnerProductPricingContracts.API.Items.CompetitiveSummary.Request.Get(requests: requests)).body
    }

    public func getReply(
        requests: [Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryRequest]
    ) async throws(Amazon.`Selling Partner`.ProductPricing.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductPricingContracts.API.Items.CompetitiveSummary.Reply.GetHeaders, Amazon.`Selling Partner`.ProductPricing.CompetitiveSummaryBatchResponse>
    {
        try await self.contract.items.competitiveSummary.get(AmazonSellingPartnerProductPricingContracts.API.Items.CompetitiveSummary.Request.Get(requests: requests))
    }
}
