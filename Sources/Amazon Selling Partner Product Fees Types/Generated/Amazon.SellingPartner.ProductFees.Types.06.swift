import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMyFeesEstimateResult: Hashable, Sendable, JSON.Coded {
        @Named("FeesEstimateResult")
        public var feesEstimateResult: Amazon.SellingPartner.ProductFees.FeesEstimateResult?

        public init(feesEstimateResult: Amazon.SellingPartner.ProductFees.FeesEstimateResult? = nil) {
            self.feesEstimateResult = feesEstimateResult
        }
    }
}
