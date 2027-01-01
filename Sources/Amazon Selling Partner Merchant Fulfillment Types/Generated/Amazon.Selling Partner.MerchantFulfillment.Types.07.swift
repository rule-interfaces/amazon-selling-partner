import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalSellerInputs: Hashable, Sendable, JSON.Coded {
        @Named("AdditionalInputFieldName")
        public var additionalInputFieldName: String
        @Named("AdditionalSellerInput")
        public var additionalSellerInput: Amazon.`Selling Partner`.MerchantFulfillment.AdditionalSellerInput

        public init(additionalInputFieldName: String, additionalSellerInput: Amazon.`Selling Partner`.MerchantFulfillment.AdditionalSellerInput) {
            self.additionalInputFieldName = additionalInputFieldName
            self.additionalSellerInput = additionalSellerInput
        }
    }
}
