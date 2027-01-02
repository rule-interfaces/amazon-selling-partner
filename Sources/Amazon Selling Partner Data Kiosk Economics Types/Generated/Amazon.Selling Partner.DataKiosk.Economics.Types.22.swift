public import JSON

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum ProductIdentifierGranularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case childAsin
        case msku
        case parentAsin
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Economics.ProductIdentifierGranularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHILD_ASIN": .childAsin
            case "MSKU": .msku
            case "PARENT_ASIN": .parentAsin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .childAsin: "CHILD_ASIN"
        case .msku: "MSKU"
        case .parentAsin: "PARENT_ASIN"
        case .other(let value): value
        }
    }
}
