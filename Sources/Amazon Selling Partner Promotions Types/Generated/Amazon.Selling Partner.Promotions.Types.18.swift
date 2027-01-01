public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimCode: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.`Selling Partner`.Promotions.ClaimCode.TypeValue
        public var value: String?

        public init(type: Amazon.`Selling Partner`.Promotions.ClaimCode.TypeValue, value: String? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.ClaimCode.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP": .group
            case "INDIVIDUAL": .individual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .group: "GROUP"
        case .individual: "INDIVIDUAL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.ClaimCode {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case individual
        case other(String)
    }
}
