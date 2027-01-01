import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExcludedBenefit: Hashable, Sendable, JSON.Coded {
        @Named("Benefit")
        public var benefit: String?
        @Named("ReasonCodes")
        public var reasonCodes: [String]?

        public init(benefit: String? = nil, reasonCodes: [String]? = nil) {
            self.benefit = benefit
            self.reasonCodes = reasonCodes
        }
    }
}
