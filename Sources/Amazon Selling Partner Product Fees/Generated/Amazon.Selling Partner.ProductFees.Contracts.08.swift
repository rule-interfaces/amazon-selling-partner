public import Amazon_Selling_Partner_Product_Fees_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.ProductFees.Path {
    public struct FeesEstimate: Sendable {
        package let contract: AmazonSellingPartnerProductFeesContracts.API
    }
}

extension Amazon.`Selling Partner`.ProductFees.Path {
    public var feesEstimate: Amazon.`Selling Partner`.ProductFees.Path.FeesEstimate { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.ProductFees.Path.FeesEstimate {
    public func get(
        _ request: [Amazon.`Selling Partner`.ProductFees.FeesEstimateByIdRequest]
    ) async throws(Amazon.`Selling Partner`.ProductFees.Failure) -> [Amazon.`Selling Partner`.ProductFees.FeesEstimateResult] {
        try await self.contract.feesEstimate.get(request).body
    }

    public func getReply(
        _ request: [Amazon.`Selling Partner`.ProductFees.FeesEstimateByIdRequest]
    ) async throws(Amazon.`Selling Partner`.ProductFees.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerProductFeesContracts.API.FeesEstimate.Reply.GetHeaders, [Amazon.`Selling Partner`.ProductFees.FeesEstimateResult]>
    {
        try await self.contract.feesEstimate.get(request)
    }
}
