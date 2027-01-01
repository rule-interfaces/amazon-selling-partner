import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMyFeesEstimateResult: Hashable, Sendable, JSON.Coded {
        @Named("FeesEstimateResult")
        public var feesEstimateResult: Amazon.`Selling Partner`.ProductFees.FeesEstimateResult?

        public init(feesEstimateResult: Amazon.`Selling Partner`.ProductFees.FeesEstimateResult? = nil) {
            self.feesEstimateResult = feesEstimateResult
        }
    }
}
