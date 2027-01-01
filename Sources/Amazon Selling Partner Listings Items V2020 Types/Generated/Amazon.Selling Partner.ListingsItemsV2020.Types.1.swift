import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingsItemSubmissionResponse: Hashable, Sendable, JSON.Coded {
        public var sku: String
        public var status: Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse.Status
        @Named("submissionId")
        public var submissionId: String
        public var issues: [Amazon.`Selling Partner`.ListingsItemsV2020.Issue]?

        public init(
            sku: String,
            status: Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse.Status,
            submissionId: String,
            issues: [Amazon.`Selling Partner`.ListingsItemsV2020.Issue]? = nil
        ) {
            self.sku = sku
            self.status = status
            self.submissionId = submissionId
            self.issues = issues
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCEPTED": .accepted
            case "INVALID": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "ACCEPTED"
        case .invalid: "INVALID"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItemsV2020.ListingsItemSubmissionResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case invalid
        case other(String)
    }
}
