public import Amazon_Selling_Partner_Product_Pricing_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ProductPricing.Path.Items {
    public struct CompetitiveSummary: Sendable {
        package let contract: AmazonSellingPartnerProductPricingContracts.API
    }
}

extension Amazon.SellingPartner.ProductPricing.Path.Items {
    public var competitiveSummary: Amazon.SellingPartner.ProductPricing.Path.Items.CompetitiveSummary { .init(contract: contract) }
}

extension Amazon.SellingPartner.ProductPricing.Path.Items.CompetitiveSummary {
    public func get(
        requests: [Amazon.SellingPartner.ProductPricing.CompetitiveSummaryRequest]
    ) async throws(Amazon.SellingPartner.ProductPricing.Failure) -> Amazon.SellingPartner.ProductPricing.CompetitiveSummaryBatchResponse {
        try await self.contract.items.competitiveSummary.get(AmazonSellingPartnerProductPricingContracts.API.Items.CompetitiveSummary.Request.Get(requests: requests)).body
    }

    public func getReply(
        requests: [Amazon.SellingPartner.ProductPricing.CompetitiveSummaryRequest]
    ) async throws(Amazon.SellingPartner.ProductPricing.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductPricingContracts.API.Items.CompetitiveSummary.Reply.GetHeaders, Amazon.SellingPartner.ProductPricing.CompetitiveSummaryBatchResponse>
    {
        try await self.contract.items.competitiveSummary.get(AmazonSellingPartnerProductPricingContracts.API.Items.CompetitiveSummary.Request.Get(requests: requests))
    }
}
