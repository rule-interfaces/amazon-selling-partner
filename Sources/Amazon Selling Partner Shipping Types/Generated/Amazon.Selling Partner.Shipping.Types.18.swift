import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerItem: Hashable, Sendable, JSON.Coded {
        public var quantity: Int64
        @Named("unitPrice")
        public var unitPrice: Amazon.`Selling Partner`.Shipping.Currency
        @Named("unitWeight")
        public var unitWeight: Amazon.`Selling Partner`.Shipping.Weight
        public var title: String

        public init(quantity: Int64, unitPrice: Amazon.`Selling Partner`.Shipping.Currency, unitWeight: Amazon.`Selling Partner`.Shipping.Weight, title: String) {
            self.quantity = quantity
            self.unitPrice = unitPrice
            self.unitWeight = unitWeight
            self.title = title
        }
    }
}
