import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pallet: Hashable, Sendable, JSON.Coded {
        @Named("packageId")
        public var packageId: String
        public var dimensions: Amazon.SellingPartner.FulfillmentInbound.Dimensions?
        public var quantity: Int64?
        public var stackability: Amazon.SellingPartner.FulfillmentInbound.Pallet.Stackability?
        public var weight: Amazon.SellingPartner.FulfillmentInbound.Weight?

        public init(
            packageId: String,
            dimensions: Amazon.SellingPartner.FulfillmentInbound.Dimensions? = nil,
            quantity: Int64? = nil,
            stackability: Amazon.SellingPartner.FulfillmentInbound.Pallet.Stackability? = nil,
            weight: Amazon.SellingPartner.FulfillmentInbound.Weight? = nil
        ) {
            self.packageId = packageId
            self.dimensions = dimensions
            self.quantity = quantity
            self.stackability = stackability
            self.weight = weight
        }
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Pallet.Stackability {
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

extension Amazon.SellingPartner.FulfillmentInbound.Pallet {
    public enum Stackability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stackable
        case nonStackable
        case other(String)
    }
}
