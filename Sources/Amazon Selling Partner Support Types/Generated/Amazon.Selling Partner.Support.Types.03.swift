public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Case: Hashable, Sendable, JSON.Coded {
        @Named("caseId")
        public var caseId: String
        public var status: Amazon.`Selling Partner`.Support.Case.Status
        public var subject: String
        @Named("primaryEmail")
        public var primaryEmail: String
        @Named("ccEmails")
        public var ccEmails: [String]
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var appointments: [Amazon.`Selling Partner`.Support.Appointment]?
        @Named("resolvedDate")
        public var resolvedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            caseId: String,
            status: Amazon.`Selling Partner`.Support.Case.Status,
            subject: String,
            primaryEmail: String,
            ccEmails: [String],
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            appointments: [Amazon.`Selling Partner`.Support.Appointment]? = nil,
            resolvedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.caseId = caseId
            self.status = status
            self.subject = subject
            self.primaryEmail = primaryEmail
            self.ccEmails = ccEmails
            self.createdDate = createdDate
            self.lastUpdatedDate = lastUpdatedDate
            self.appointments = appointments
            self.resolvedDate = resolvedDate
        }
    }
}

extension Amazon.`Selling Partner`.Support.Case.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RESOLVED": .resolved
            case "TRANSFERRED": .transferred
            case "PENDING_MERCHANT_ACTION": .pendingMerchantAction
            case "PENDING_AMAZON_ACTION": .pendingAmazonAction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .resolved: "RESOLVED"
        case .transferred: "TRANSFERRED"
        case .pendingMerchantAction: "PENDING_MERCHANT_ACTION"
        case .pendingAmazonAction: "PENDING_AMAZON_ACTION"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Support.Case {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case resolved
        case transferred
        case pendingMerchantAction
        case pendingAmazonAction
        case other(String)
    }
}
