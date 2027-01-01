import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Benefits: Hashable, Sendable, JSON.Coded {
        @Named("IncludedBenefits")
        public var includedBenefits: [String]?
        @Named("ExcludedBenefits")
        public var excludedBenefits: [Amazon.`Selling Partner`.MerchantFulfillment.ExcludedBenefit]?

        public init(includedBenefits: [String]? = nil, excludedBenefits: [Amazon.`Selling Partner`.MerchantFulfillment.ExcludedBenefit]? = nil) {
            self.includedBenefits = includedBenefits
            self.excludedBenefits = excludedBenefits
        }
    }
}
