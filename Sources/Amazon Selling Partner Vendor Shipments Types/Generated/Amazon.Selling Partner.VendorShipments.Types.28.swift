import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemQuantity: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        @Named("unitOfMeasure")
        public var unitOfMeasure: Amazon.`Selling Partner`.VendorShipments.ItemQuantity.UnitOfMeasure
        @Named("unitSize")
        public var unitSize: Int64?
        @Named("totalWeight")
        public var totalWeight: Amazon.`Selling Partner`.VendorShipments.TotalWeight?

        public init(
            amount: Int64,
            unitOfMeasure: Amazon.`Selling Partner`.VendorShipments.ItemQuantity.UnitOfMeasure,
            unitSize: Int64? = nil,
            totalWeight: Amazon.`Selling Partner`.VendorShipments.TotalWeight? = nil
        ) {
            self.amount = amount
            self.unitOfMeasure = unitOfMeasure
            self.unitSize = unitSize
            self.totalWeight = totalWeight
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.ItemQuantity.UnitOfMeasure {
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

extension Amazon.`Selling Partner`.VendorShipments.ItemQuantity {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cases
        case eaches
        case other(String)
    }
}
