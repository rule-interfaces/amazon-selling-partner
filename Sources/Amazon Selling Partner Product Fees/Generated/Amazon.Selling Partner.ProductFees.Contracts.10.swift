public import Amazon_Selling_Partner_Product_Fees_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ProductFees.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerProductFeesContracts.API
        package let asin: String
    }
}

extension Amazon.`Selling Partner`.ProductFees.Path {
    public func item(_ asin: String) -> Amazon.`Selling Partner`.ProductFees.Path.Item { .init(contract: contract, asin: asin) }
}

extension Amazon.`Selling Partner`.ProductFees.Path.Item {
    public func feesEstimate(
        feesEstimateRequest: Amazon.`Selling Partner`.ProductFees.FeesEstimateRequest? = nil
    ) async throws(Amazon.`Selling Partner`.ProductFees.Failure) -> Amazon.`Selling Partner`.ProductFees.GetMyFeesEstimateResponse {
        try await self.contract.items.feesEstimate(asin: self.asin, AmazonSellingPartnerProductFeesContracts.API.Items.Request.FeesEstimate(feesEstimateRequest: feesEstimateRequest)).body
    }

    public func feesEstimateReply(
        feesEstimateRequest: Amazon.`Selling Partner`.ProductFees.FeesEstimateRequest? = nil
    ) async throws(Amazon.`Selling Partner`.ProductFees.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductFeesContracts.API.Items.Reply.FeesEstimateHeaders, Amazon.`Selling Partner`.ProductFees.GetMyFeesEstimateResponse>
    {
        try await self.contract.items.feesEstimate(asin: self.asin, AmazonSellingPartnerProductFeesContracts.API.Items.Request.FeesEstimate(feesEstimateRequest: feesEstimateRequest))
    }
}
