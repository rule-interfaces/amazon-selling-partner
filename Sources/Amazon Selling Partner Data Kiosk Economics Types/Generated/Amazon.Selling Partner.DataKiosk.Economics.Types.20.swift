public import JSON

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum FeeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fbaFulfillmentFee
        case fbaStorageFee
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Economics.FeeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FBA_FULFILLMENT_FEE": .fbaFulfillmentFee
            case "FBA_STORAGE_FEE": .fbaStorageFee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fbaFulfillmentFee: "FBA_FULFILLMENT_FEE"
        case .fbaStorageFee: "FBA_STORAGE_FEE"
        case .other(let value): value
        }
    }
}
