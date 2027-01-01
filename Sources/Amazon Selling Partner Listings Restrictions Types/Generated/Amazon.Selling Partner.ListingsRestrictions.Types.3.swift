import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsRestrictions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reason: Hashable, Sendable, JSON.Coded {
        public var message: String
        @Named("reasonCode")
        public var reasonCode: Amazon.`Selling Partner`.ListingsRestrictions.Reason.ReasonCode?
        public var links: [Amazon.`Selling Partner`.ListingsRestrictions.Link]?

        public init(message: String, reasonCode: Amazon.`Selling Partner`.ListingsRestrictions.Reason.ReasonCode? = nil, links: [Amazon.`Selling Partner`.ListingsRestrictions.Link]? = nil) {
            self.message = message
            self.reasonCode = reasonCode
            self.links = links
        }
    }
}

extension Amazon.`Selling Partner`.ListingsRestrictions.Reason.ReasonCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVAL_REQUIRED": .approvalRequired
            case "ASIN_NOT_FOUND": .asinNotFound
            case "NOT_ELIGIBLE": .notEligible
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approvalRequired: "APPROVAL_REQUIRED"
        case .asinNotFound: "ASIN_NOT_FOUND"
        case .notEligible: "NOT_ELIGIBLE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ListingsRestrictions.Reason {
    public enum ReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approvalRequired
        case asinNotFound
        case notEligible
        case other(String)
    }
}
