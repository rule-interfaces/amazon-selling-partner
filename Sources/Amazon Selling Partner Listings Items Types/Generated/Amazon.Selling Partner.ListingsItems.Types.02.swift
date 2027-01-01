import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingsItemSubmissionResponse: Hashable, Sendable, JSON.Coded {
        public var sku: String
        public var status: Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse.Status
        @Named("submissionId")
        public var submissionId: String
        public var issues: [Amazon.`Selling Partner`.ListingsItems.Issue]?
        public var identifiers: [Amazon.`Selling Partner`.ListingsItems.ItemIdentifiersByMarketplace]?

        public init(
            sku: String,
            status: Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse.Status,
            submissionId: String,
            issues: [Amazon.`Selling Partner`.ListingsItems.Issue]? = nil,
            identifiers: [Amazon.`Selling Partner`.ListingsItems.ItemIdentifiersByMarketplace]? = nil
        ) {
            self.sku = sku
            self.status = status
            self.submissionId = submissionId
            self.issues = issues
            self.identifiers = identifiers
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCEPTED": .accepted
            case "INVALID": .invalid
            case "VALID": .valid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "ACCEPTED"
        case .invalid: "INVALID"
        case .valid: "VALID"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.ListingsItemSubmissionResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case invalid
        case valid
        case other(String)
    }
}
