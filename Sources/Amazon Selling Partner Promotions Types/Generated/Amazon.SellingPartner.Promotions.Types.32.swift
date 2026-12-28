import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemBenefit: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.SellingPartner.Promotions.ItemBenefit.TypeValue
        public var price: Amazon.SellingPartner.Promotions.Currency?
        public var discount: Amazon.SellingPartner.Promotions.Discount?
        @Named("perCustomerUses")
        public var perCustomerUses: Int64?

        public init(
            type: Amazon.SellingPartner.Promotions.ItemBenefit.TypeValue,
            price: Amazon.SellingPartner.Promotions.Currency? = nil,
            discount: Amazon.SellingPartner.Promotions.Discount? = nil,
            perCustomerUses: Int64? = nil
        ) {
            self.type = type
            self.price = price
            self.discount = discount
            self.perCustomerUses = perCustomerUses
        }
    }
}

extension Amazon.SellingPartner.Promotions.ItemBenefit.TypeValue {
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

extension Amazon.SellingPartner.Promotions.ItemBenefit {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedPrice
        case discountedPrice
        case other(String)
    }
}
