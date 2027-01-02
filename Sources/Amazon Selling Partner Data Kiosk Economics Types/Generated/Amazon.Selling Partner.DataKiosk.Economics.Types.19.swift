public import JSON

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum EconomicsPreviewProductIdentifierGranularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case msku
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsPreviewProductIdentifierGranularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MSKU": .msku
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .msku: "MSKU"
        case .other(let value): value
        }
    }
}
