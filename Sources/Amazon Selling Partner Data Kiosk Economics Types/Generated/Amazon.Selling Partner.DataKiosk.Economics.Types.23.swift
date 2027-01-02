public import JSON

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum ProductIdentifierType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asin
        case fnsku
        case msku
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Economics.ProductIdentifierType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASIN": .asin
            case "FNSKU": .fnsku
            case "MSKU": .msku
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asin: "ASIN"
        case .fnsku: "FNSKU"
        case .msku: "MSKU"
        case .other(let value): value
        }
    }
}
