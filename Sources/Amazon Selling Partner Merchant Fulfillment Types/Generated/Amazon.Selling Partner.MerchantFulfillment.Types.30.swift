import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalInputs: Hashable, Sendable, JSON.Coded {
        @Named("AdditionalInputFieldName")
        public var additionalInputFieldName: String?
        @Named("SellerInputDefinition")
        public var sellerInputDefinition: Amazon.`Selling Partner`.MerchantFulfillment.SellerInputDefinition?

        public init(additionalInputFieldName: String? = nil, sellerInputDefinition: Amazon.`Selling Partner`.MerchantFulfillment.SellerInputDefinition? = nil) {
            self.additionalInputFieldName = additionalInputFieldName
            self.sellerInputDefinition = sellerInputDefinition
        }
    }
}
