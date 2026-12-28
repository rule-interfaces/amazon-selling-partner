import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingOption: Hashable, Sendable, JSON.Coded {
        @Named("shippingOptionType")
        public var shippingOptionType: JSON
        public var price: Amazon.SellingPartner.ProductPricing.MoneyType

        public init(shippingOptionType: JSON, price: Amazon.SellingPartner.ProductPricing.MoneyType) {
            self.shippingOptionType = shippingOptionType
            self.price = price
        }
    }
}
