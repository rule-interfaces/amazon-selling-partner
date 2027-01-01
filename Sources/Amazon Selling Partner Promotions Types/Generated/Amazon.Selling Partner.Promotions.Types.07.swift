public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionIssue: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var severity: Amazon.`Selling Partner`.Promotions.PromotionIssue.Severity

        public init(code: String, message: String, severity: Amazon.`Selling Partner`.Promotions.PromotionIssue.Severity) {
            self.code = code
            self.message = message
            self.severity = severity
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.PromotionIssue.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ERROR": .error
            case "WARNING": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "ERROR"
        case .warning: "WARNING"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.PromotionIssue {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case other(String)
    }
}
