import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemInput: Hashable, Sendable, JSON.Coded {
        @Named("labelOwner")
        public var labelOwner: Amazon.`Selling Partner`.FulfillmentInbound.ItemInput.LabelOwner
        public var msku: String
        @Named("prepOwner")
        public var prepOwner: Amazon.`Selling Partner`.FulfillmentInbound.ItemInput.PrepOwner
        public var quantity: Int64
        public var expiration: String?
        @Named("manufacturingLotCode")
        public var manufacturingLotCode: String?

        public init(
            labelOwner: Amazon.`Selling Partner`.FulfillmentInbound.ItemInput.LabelOwner,
            msku: String,
            prepOwner: Amazon.`Selling Partner`.FulfillmentInbound.ItemInput.PrepOwner,
            quantity: Int64,
            expiration: String? = nil,
            manufacturingLotCode: String? = nil
        ) {
            self.labelOwner = labelOwner
            self.msku = msku
            self.prepOwner = prepOwner
            self.quantity = quantity
            self.expiration = expiration
            self.manufacturingLotCode = manufacturingLotCode
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.ItemInput.LabelOwner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON": .amazon
            case "SELLER": .seller
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazon: "AMAZON"
        case .seller: "SELLER"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.ItemInput.PrepOwner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON": .amazon
            case "SELLER": .seller
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazon: "AMAZON"
        case .seller: "SELLER"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.ItemInput {
    public enum LabelOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case seller
        case none
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.ItemInput {
    public enum PrepOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case seller
        case none
        case other(String)
    }
}
