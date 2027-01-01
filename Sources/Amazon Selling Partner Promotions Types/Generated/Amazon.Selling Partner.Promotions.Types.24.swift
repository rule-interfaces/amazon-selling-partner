public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemIssue: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var severity: Amazon.`Selling Partner`.Promotions.ItemIssue.Severity
        public var identifier: Amazon.`Selling Partner`.Promotions.ItemIdentifier

        public init(code: String, message: String, severity: Amazon.`Selling Partner`.Promotions.ItemIssue.Severity, identifier: Amazon.`Selling Partner`.Promotions.ItemIdentifier) {
            self.code = code
            self.message = message
            self.severity = severity
            self.identifier = identifier
        }
    }
}

extension Amazon.`Selling Partner`.Promotions.ItemIssue.Severity {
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

extension Amazon.`Selling Partner`.Promotions.ItemIssue {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case other(String)
    }
}
