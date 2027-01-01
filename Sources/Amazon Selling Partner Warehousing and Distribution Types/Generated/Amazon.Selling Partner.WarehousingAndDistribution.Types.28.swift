import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryQuantity: Hashable, Sendable, JSON.Coded {
        public var quantity: Int64
        @Named("unitOfMeasurement")
        public var unitOfMeasurement: Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryQuantity.UnitOfMeasurement

        public init(quantity: Int64, unitOfMeasurement: Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryQuantity.UnitOfMeasurement) {
            self.quantity = quantity
            self.unitOfMeasurement = unitOfMeasurement
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryQuantity.UnitOfMeasurement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRODUCT_UNITS": .productUnits
            case "CASES": .cases
            case "PALLETS": .pallets
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .productUnits: "PRODUCT_UNITS"
        case .cases: "CASES"
        case .pallets: "PALLETS"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.InventoryQuantity {
    public enum UnitOfMeasurement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case productUnits
        case cases
        case pallets
        case other(String)
    }
}
