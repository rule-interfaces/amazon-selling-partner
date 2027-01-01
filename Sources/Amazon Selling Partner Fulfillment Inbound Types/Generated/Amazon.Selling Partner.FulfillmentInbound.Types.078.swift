public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PalletInput: Hashable, Sendable, JSON.Coded {
        public var quantity: Int64
        public var dimensions: Amazon.`Selling Partner`.FulfillmentInbound.Dimensions?
        public var stackability: Amazon.`Selling Partner`.FulfillmentInbound.PalletInput.Stackability?
        public var weight: Amazon.`Selling Partner`.FulfillmentInbound.Weight?

        public init(
            quantity: Int64,
            dimensions: Amazon.`Selling Partner`.FulfillmentInbound.Dimensions? = nil,
            stackability: Amazon.`Selling Partner`.FulfillmentInbound.PalletInput.Stackability? = nil,
            weight: Amazon.`Selling Partner`.FulfillmentInbound.Weight? = nil
        ) {
            self.quantity = quantity
            self.dimensions = dimensions
            self.stackability = stackability
            self.weight = weight
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.PalletInput.Stackability {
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

extension Amazon.`Selling Partner`.FulfillmentInbound.PalletInput {
    public enum Stackability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stackable
        case nonStackable
        case other(String)
    }
}
