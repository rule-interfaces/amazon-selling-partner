public import Amazon_Selling_Partner_Product_Fees_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.ProductFees.Path {
    public struct FeesEstimate: Sendable {
        package let contract: AmazonSellingPartnerProductFeesContracts.API
    }
}

extension Amazon.SellingPartner.ProductFees.Path {
    public var feesEstimate: Amazon.SellingPartner.ProductFees.Path.FeesEstimate { .init(contract: contract) }
}

extension Amazon.SellingPartner.ProductFees.Path.FeesEstimate {
    public func get(
        _ request: [Amazon.SellingPartner.ProductFees.FeesEstimateByIdRequest]
    ) async throws(Amazon.SellingPartner.ProductFees.Failure) -> [Amazon.SellingPartner.ProductFees.FeesEstimateResult] {
        try await self.contract.feesEstimate.get(request).body
    }

    public func getReply(
        _ request: [Amazon.SellingPartner.ProductFees.FeesEstimateByIdRequest]
    ) async throws(Amazon.SellingPartner.ProductFees.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductFeesContracts.API.FeesEstimate.Reply.GetHeaders, [Amazon.SellingPartner.ProductFees.FeesEstimateResult]>
    {
        try await self.contract.feesEstimate.get(request)
    }
}
