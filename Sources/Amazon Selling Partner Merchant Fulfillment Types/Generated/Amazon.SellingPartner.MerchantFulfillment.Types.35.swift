import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Benefits: Hashable, Sendable, JSON.Coded {
        @Named("IncludedBenefits")
        public var includedBenefits: [String]?
        @Named("ExcludedBenefits")
        public var excludedBenefits: [Amazon.SellingPartner.MerchantFulfillment.ExcludedBenefit]?

        public init(includedBenefits: [String]? = nil, excludedBenefits: [Amazon.SellingPartner.MerchantFulfillment.ExcludedBenefit]? = nil) {
            self.includedBenefits = includedBenefits
            self.excludedBenefits = excludedBenefits
        }
    }
}
