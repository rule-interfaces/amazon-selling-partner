import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemQuantity: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        @Named("unitOfMeasure")
        public var unitOfMeasure: Amazon.`Selling Partner`.VendorOrders.ItemQuantity.UnitOfMeasure?
        @Named("unitSize")
        public var unitSize: Int64?

        public init(amount: Int64? = nil, unitOfMeasure: Amazon.`Selling Partner`.VendorOrders.ItemQuantity.UnitOfMeasure? = nil, unitSize: Int64? = nil) {
            self.amount = amount
            self.unitOfMeasure = unitOfMeasure
            self.unitSize = unitSize
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.ItemQuantity.UnitOfMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Cases": .cases
            case "Eaches": .eaches
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cases: "Cases"
        case .eaches: "Eaches"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.ItemQuantity {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cases
        case eaches
        case other(String)
    }
}
