public import JSON

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awd
        case sipp
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DataKiosk.Economics.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWD": .awd
            case "SIPP": .sipp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awd: "AWD"
        case .sipp: "SIPP"
        case .other(let value): value
        }
    }
}
