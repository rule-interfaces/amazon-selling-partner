import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeesEstimateResult: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: String?
        @Named("FeesEstimateIdentifier")
        public var feesEstimateIdentifier: Amazon.`Selling Partner`.ProductFees.FeesEstimateIdentifier?
        @Named("FeesEstimate")
        public var feesEstimate: Amazon.`Selling Partner`.ProductFees.FeesEstimate?
        @Named("Error")
        public var error: Amazon.`Selling Partner`.ProductFees.FeesEstimateError?

        public init(
            status: String? = nil,
            feesEstimateIdentifier: Amazon.`Selling Partner`.ProductFees.FeesEstimateIdentifier? = nil,
            feesEstimate: Amazon.`Selling Partner`.ProductFees.FeesEstimate? = nil,
            error: Amazon.`Selling Partner`.ProductFees.FeesEstimateError? = nil
        ) {
            self.status = status
            self.feesEstimateIdentifier = feesEstimateIdentifier
            self.feesEstimate = feesEstimate
            self.error = error
        }
    }
}
