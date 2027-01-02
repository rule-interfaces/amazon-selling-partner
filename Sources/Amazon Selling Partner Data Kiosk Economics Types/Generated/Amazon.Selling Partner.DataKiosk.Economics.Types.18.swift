public import JSON

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum EconomicsPreviewDateGranularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case range
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsPreviewDateGranularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RANGE": .range
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .range: "RANGE"
        case .other(let value): value
        }
    }
}
