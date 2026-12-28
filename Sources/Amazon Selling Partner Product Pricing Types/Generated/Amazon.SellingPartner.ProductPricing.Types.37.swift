import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionDiscount: Hashable, Sendable, JSON.Coded {
        public var type: String?
        @Named("amountOff")
        public var amountOff: Amazon.SellingPartner.ProductPricing.MoneyType?
        @Named("percentOff")
        public var percentOff: Double?

        public init(type: String? = nil, amountOff: Amazon.SellingPartner.ProductPricing.MoneyType? = nil, percentOff: Double? = nil) {
            self.type = type
            self.amountOff = amountOff
            self.percentOff = percentOff
        }
    }
}
