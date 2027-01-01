import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemLevelFields: Hashable, Sendable, JSON.Coded {
        @Named("Asin")
        public var asin: String
        @Named("AdditionalInputs")
        public var additionalInputs: [Amazon.`Selling Partner`.MerchantFulfillment.AdditionalInputs]

        public init(asin: String, additionalInputs: [Amazon.`Selling Partner`.MerchantFulfillment.AdditionalInputs]) {
            self.asin = asin
            self.additionalInputs = additionalInputs
        }
    }
}
