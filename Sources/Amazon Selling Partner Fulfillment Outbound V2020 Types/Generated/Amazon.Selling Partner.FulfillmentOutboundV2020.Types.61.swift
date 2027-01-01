public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fee: Hashable, Sendable, JSON.Coded {
        public var name: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Fee.Name
        public var amount: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money

        public init(name: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Fee.Name, amount: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Money) {
            self.name = name
            self.amount = amount
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Fee.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FBAPerUnitFulfillmentFee": .fbaPerUnitFulfillmentFee
            case "FBAPerOrderFulfillmentFee": .fbaPerOrderFulfillmentFee
            case "FBATransportationFee": .fbaTransportationFee
            case "FBAFulfillmentCODFee": .fbaFulfillmentCodFee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fbaPerUnitFulfillmentFee: "FBAPerUnitFulfillmentFee"
        case .fbaPerOrderFulfillmentFee: "FBAPerOrderFulfillmentFee"
        case .fbaTransportationFee: "FBATransportationFee"
        case .fbaFulfillmentCodFee: "FBAFulfillmentCODFee"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Fee {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fbaPerUnitFulfillmentFee
        case fbaPerOrderFulfillmentFee
        case fbaTransportationFee
        case fbaFulfillmentCodFee
        case other(String)
    }
}
