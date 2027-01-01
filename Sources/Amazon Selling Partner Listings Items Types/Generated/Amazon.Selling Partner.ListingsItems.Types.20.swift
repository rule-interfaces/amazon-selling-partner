import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuantityDiscountPlan: Hashable, Sendable, JSON.Coded {
        @Named("discountType")
        public var discountType: Amazon.`Selling Partner`.ListingsItems.QuantityDiscountPlan.DiscountType
        public var levels: [Amazon.`Selling Partner`.ListingsItems.QuantityDiscountLevel]

        public init(discountType: Amazon.`Selling Partner`.ListingsItems.QuantityDiscountPlan.DiscountType, levels: [Amazon.`Selling Partner`.ListingsItems.QuantityDiscountLevel]) {
            self.discountType = discountType
            self.levels = levels
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.QuantityDiscountPlan.DiscountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERCENT": .percent
            case "FIXED": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percent: "PERCENT"
        case .fixed: "FIXED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.QuantityDiscountPlan {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percent
        case fixed
        case other(String)
    }
}
