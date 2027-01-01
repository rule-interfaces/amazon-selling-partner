import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issue: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var severity: Amazon.`Selling Partner`.ListingsItems.Issue.Severity
        public var categories: [String]
        @Named("attributeNames")
        public var attributeNames: [String]?
        public var enforcements: Amazon.`Selling Partner`.ListingsItems.IssueEnforcements?
        @Named("marketplaceIds")
        public var marketplaceIds: [String]?

        public init(
            code: String,
            message: String,
            severity: Amazon.`Selling Partner`.ListingsItems.Issue.Severity,
            categories: [String],
            attributeNames: [String]? = nil,
            enforcements: Amazon.`Selling Partner`.ListingsItems.IssueEnforcements? = nil,
            marketplaceIds: [String]? = nil
        ) {
            self.code = code
            self.message = message
            self.severity = severity
            self.categories = categories
            self.attributeNames = attributeNames
            self.enforcements = enforcements
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.Issue.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ERROR": .error
            case "WARNING": .warning
            case "INFO": .info
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "ERROR"
        case .warning: "WARNING"
        case .info: "INFO"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.Issue {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case warning
        case info
        case other(String)
    }
}
