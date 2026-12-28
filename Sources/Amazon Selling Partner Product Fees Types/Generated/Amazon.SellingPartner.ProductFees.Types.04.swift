import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeesEstimateResult: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: String?
        @Named("FeesEstimateIdentifier")
        public var feesEstimateIdentifier: Amazon.SellingPartner.ProductFees.FeesEstimateIdentifier?
        @Named("FeesEstimate")
        public var feesEstimate: Amazon.SellingPartner.ProductFees.FeesEstimate?
        @Named("Error")
        public var error: Amazon.SellingPartner.ProductFees.FeesEstimateError?

        public init(
            status: String? = nil,
            feesEstimateIdentifier: Amazon.SellingPartner.ProductFees.FeesEstimateIdentifier? = nil,
            feesEstimate: Amazon.SellingPartner.ProductFees.FeesEstimate? = nil,
            error: Amazon.SellingPartner.ProductFees.FeesEstimateError? = nil
        ) {
            self.status = status
            self.feesEstimateIdentifier = feesEstimateIdentifier
            self.feesEstimate = feesEstimate
            self.error = error
        }
    }
}
