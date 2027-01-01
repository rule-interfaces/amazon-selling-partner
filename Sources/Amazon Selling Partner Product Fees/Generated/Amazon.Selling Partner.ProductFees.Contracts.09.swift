public import Amazon_Selling_Partner_Product_Fees_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ProductFees.Path {
    public struct Listing: Sendable {
        package let contract: AmazonSellingPartnerProductFeesContracts.API
        package let sellerSku: String
    }
}

extension Amazon.`Selling Partner`.ProductFees.Path {
    public func listing(_ sellerSku: String) -> Amazon.`Selling Partner`.ProductFees.Path.Listing { .init(contract: contract, sellerSku: sellerSku) }
}

extension Amazon.`Selling Partner`.ProductFees.Path.Listing {
    public func feesEstimate(
        feesEstimateRequest: Amazon.`Selling Partner`.ProductFees.FeesEstimateRequest? = nil
    ) async throws(Amazon.`Selling Partner`.ProductFees.Failure) -> Amazon.`Selling Partner`.ProductFees.GetMyFeesEstimateResponse {
        try await self.contract.listings.feesEstimate(
            sellerSku: self.sellerSku,
            AmazonSellingPartnerProductFeesContracts.API.Listings.Request.FeesEstimate(feesEstimateRequest: feesEstimateRequest)
        ).body
    }

    public func feesEstimateReply(
        feesEstimateRequest: Amazon.`Selling Partner`.ProductFees.FeesEstimateRequest? = nil
    ) async throws(Amazon.`Selling Partner`.ProductFees.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductFeesContracts.API.Listings.Reply.FeesEstimateHeaders, Amazon.`Selling Partner`.ProductFees.GetMyFeesEstimateResponse>
    {
        try await self.contract.listings.feesEstimate(sellerSku: self.sellerSku, AmazonSellingPartnerProductFeesContracts.API.Listings.Request.FeesEstimate(feesEstimateRequest: feesEstimateRequest))
    }
}
