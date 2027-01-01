import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemBenefit: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.Promotions.ItemBenefit.TypeValue
        public var price: Amazon.`Selling Partner`.Promotions.Currency?
        public var discount: Amazon.`Selling Partner`.Promotions.Discount?
        @Named("perCustomerUses")
        public var perCustomerUses: Int64?

        public init(
            type: Amazon.`Selling Partner`.Promotions.ItemBenefit.TypeValue,
            price: Amazon.`Selling Partner`.Promotions.Currency? = nil,
            discount: Amazon.`Selling Partner`.Promotions.Discount? = nil,
            perCustomerUses: Int64? = nil
        ) {
            self.type = type
            self.price = price
            self.discount = discount
            self.perCustomerUses = perCustomerUses
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.ItemBenefit.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXED_PRICE": .fixedPrice
            case "DISCOUNTED_PRICE": .discountedPrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedPrice: "FIXED_PRICE"
        case .discountedPrice: "DISCOUNTED_PRICE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.ItemBenefit {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedPrice
        case discountedPrice
        case other(String)
    }
}
