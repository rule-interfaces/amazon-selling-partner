public import JSON

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic {
    public enum AsinGranularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case child
        case parent
        case sku
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DataKiosk.SalesAndTraffic.AsinGranularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHILD": .child
            case "PARENT": .parent
            case "SKU": .sku
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .child: "CHILD"
        case .parent: "PARENT"
        case .sku: "SKU"
        case .other(let value): value
        }
    }
}
