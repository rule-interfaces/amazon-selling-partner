public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductPricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferencePrice: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var price: Amazon.SellingPartner.ProductPricing.MoneyType

        public init(name: String, price: Amazon.SellingPartner.ProductPricing.MoneyType) {
            self.name = name
            self.price = price
        }
    }
}
