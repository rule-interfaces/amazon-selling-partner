import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Money: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String?
        public var amount: String?
        @Named("unitOfMeasure")
        public var unitOfMeasure: Amazon.`Selling Partner`.VendorOrders.Money.UnitOfMeasure?

        public init(currencyCode: String? = nil, amount: String? = nil, unitOfMeasure: Amazon.`Selling Partner`.VendorOrders.Money.UnitOfMeasure? = nil) {
            self.currencyCode = currencyCode
            self.amount = amount
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.Money.UnitOfMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POUNDS": .pounds
            case "OUNCES": .ounces
            case "GRAMS": .grams
            case "KILOGRAMS": .kilograms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pounds: "POUNDS"
        case .ounces: "OUNCES"
        case .grams: "GRAMS"
        case .kilograms: "KILOGRAMS"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.Money {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pounds
        case ounces
        case grams
        case kilograms
        case other(String)
    }
}
