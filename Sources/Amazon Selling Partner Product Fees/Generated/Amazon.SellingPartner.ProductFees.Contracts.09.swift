public import Amazon_Selling_Partner_Product_Fees_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ProductFees.Path {
    public struct Listing: Sendable {
        package let contract: AmazonSellingPartnerProductFeesContracts.API
        package let sellerSku: String
    }
}

extension Amazon.SellingPartner.ProductFees.Path {
    public func listing(_ sellerSku: String) -> Amazon.SellingPartner.ProductFees.Path.Listing { .init(contract: contract, sellerSku: sellerSku) }
}

extension Amazon.SellingPartner.ProductFees.Path.Listing {
    public func feesEstimate(
        feesEstimateRequest: Amazon.SellingPartner.ProductFees.FeesEstimateRequest? = nil
    ) async throws(Amazon.SellingPartner.ProductFees.Failure) -> Amazon.SellingPartner.ProductFees.GetMyFeesEstimateResponse {
        try await self.contract.listings.feesEstimate(
            sellerSku: self.sellerSku,
            AmazonSellingPartnerProductFeesContracts.API.Listings.Request.FeesEstimate(feesEstimateRequest: feesEstimateRequest)
        ).body
    }

    public func feesEstimateReply(
        feesEstimateRequest: Amazon.SellingPartner.ProductFees.FeesEstimateRequest? = nil
    ) async throws(Amazon.SellingPartner.ProductFees.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductFeesContracts.API.Listings.Reply.FeesEstimateHeaders, Amazon.SellingPartner.ProductFees.GetMyFeesEstimateResponse>
    {
        try await self.contract.listings.feesEstimate(sellerSku: self.sellerSku, AmazonSellingPartnerProductFeesContracts.API.Listings.Request.FeesEstimate(feesEstimateRequest: feesEstimateRequest))
    }
}
