public import Amazon_Selling_Partner_Product_Fees_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ProductFees.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerProductFeesContracts.API
        package let asin: String
    }
}

extension Amazon.SellingPartner.ProductFees.Path {
    public func item(_ asin: String) -> Amazon.SellingPartner.ProductFees.Path.Item { .init(contract: contract, asin: asin) }
}

extension Amazon.SellingPartner.ProductFees.Path.Item {
    public func feesEstimate(
        feesEstimateRequest: Amazon.SellingPartner.ProductFees.FeesEstimateRequest? = nil
    ) async throws(Amazon.SellingPartner.ProductFees.Failure) -> Amazon.SellingPartner.ProductFees.GetMyFeesEstimateResponse {
        try await self.contract.items.feesEstimate(asin: self.asin, AmazonSellingPartnerProductFeesContracts.API.Items.Request.FeesEstimate(feesEstimateRequest: feesEstimateRequest)).body
    }

    public func feesEstimateReply(
        feesEstimateRequest: Amazon.SellingPartner.ProductFees.FeesEstimateRequest? = nil
    ) async throws(Amazon.SellingPartner.ProductFees.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductFeesContracts.API.Items.Reply.FeesEstimateHeaders, Amazon.SellingPartner.ProductFees.GetMyFeesEstimateResponse>
    {
        try await self.contract.items.feesEstimate(asin: self.asin, AmazonSellingPartnerProductFeesContracts.API.Items.Request.FeesEstimate(feesEstimateRequest: feesEstimateRequest))
    }
}
