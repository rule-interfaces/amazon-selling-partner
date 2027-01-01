public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueExemption: Hashable, Sendable, JSON.Coded {
        public var status: Amazon.`Selling Partner`.ListingsItems.IssueExemption.Status
        @Named("expiryDate")
        public var expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(status: Amazon.`Selling Partner`.ListingsItems.IssueExemption.Status, expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.status = status
            self.expiryDate = expiryDate
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.IssueExemption.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXEMPT": .exempt
            case "EXEMPT_UNTIL_EXPIRY_DATE": .exemptUntilExpiryDate
            case "NOT_EXEMPT": .notExempt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exempt: "EXEMPT"
        case .exemptUntilExpiryDate: "EXEMPT_UNTIL_EXPIRY_DATE"
        case .notExempt: "NOT_EXEMPT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ListingsItems.IssueExemption {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exempt
        case exemptUntilExpiryDate
        case notExempt
        case other(String)
    }
}
