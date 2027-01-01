import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidItemReason: Hashable, Sendable, JSON.Coded {
        @Named("invalidItemReasonCode")
        public var invalidItemReasonCode: Amazon.`Selling Partner`.FulfillmentOutboundV2020.InvalidItemReason.InvalidItemReasonCode
        public var description: String

        public init(invalidItemReasonCode: Amazon.`Selling Partner`.FulfillmentOutboundV2020.InvalidItemReason.InvalidItemReasonCode, description: String) {
            self.invalidItemReasonCode = invalidItemReasonCode
            self.description = description
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.InvalidItemReason.InvalidItemReasonCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InvalidValues": .invalidValues
            case "DuplicateRequest": .duplicateRequest
            case "NoCompletedShipItems": .noCompletedShipItems
            case "NoReturnableQuantity": .noReturnableQuantity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidValues: "InvalidValues"
        case .duplicateRequest: "DuplicateRequest"
        case .noCompletedShipItems: "NoCompletedShipItems"
        case .noReturnableQuantity: "NoReturnableQuantity"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.InvalidItemReason {
    public enum InvalidItemReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidValues
        case duplicateRequest
        case noCompletedShipItems
        case noReturnableQuantity
        case other(String)
    }
}
