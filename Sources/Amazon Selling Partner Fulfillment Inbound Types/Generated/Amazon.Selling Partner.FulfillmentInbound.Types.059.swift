import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pallet: Hashable, Sendable, JSON.Coded {
        @Named("packageId")
        public var packageId: String
        public var dimensions: Amazon.`Selling Partner`.FulfillmentInbound.Dimensions?
        public var quantity: Int64?
        public var stackability: Amazon.`Selling Partner`.FulfillmentInbound.Pallet.Stackability?
        public var weight: Amazon.`Selling Partner`.FulfillmentInbound.Weight?

        public init(
            packageId: String,
            dimensions: Amazon.`Selling Partner`.FulfillmentInbound.Dimensions? = nil,
            quantity: Int64? = nil,
            stackability: Amazon.`Selling Partner`.FulfillmentInbound.Pallet.Stackability? = nil,
            weight: Amazon.`Selling Partner`.FulfillmentInbound.Weight? = nil
        ) {
            self.packageId = packageId
            self.dimensions = dimensions
            self.quantity = quantity
            self.stackability = stackability
            self.weight = weight
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Pallet.Stackability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STACKABLE": .stackable
            case "NON_STACKABLE": .nonStackable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stackable: "STACKABLE"
        case .nonStackable: "NON_STACKABLE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Pallet {
    public enum Stackability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stackable
        case nonStackable
        case other(String)
    }
}
