import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegulatedOrderVerificationStatus: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Amazon.`Selling Partner`.OrdersV0.RegulatedOrderVerificationStatus.Status
        @Named("RequiresMerchantAction")
        public var requiresMerchantAction: Bool
        @Named("ValidRejectionReasons")
        public var validRejectionReasons: [Amazon.`Selling Partner`.OrdersV0.RejectionReason]
        @Named("RejectionReason")
        public var rejectionReason: Amazon.`Selling Partner`.OrdersV0.RejectionReason?
        @Named("ReviewDate")
        public var reviewDate: String?
        @Named("ExternalReviewerId")
        public var externalReviewerId: String?
        @Named("ValidVerificationDetails")
        public var validVerificationDetails: [Amazon.`Selling Partner`.OrdersV0.ValidVerificationDetail]?
        @Named("ValidInterimStatusCodes")
        public var validInterimStatusCodes: [Amazon.`Selling Partner`.OrdersV0.ValidInterimStatusCode]?

        public init(
            status: Amazon.`Selling Partner`.OrdersV0.RegulatedOrderVerificationStatus.Status,
            requiresMerchantAction: Bool,
            validRejectionReasons: [Amazon.`Selling Partner`.OrdersV0.RejectionReason],
            rejectionReason: Amazon.`Selling Partner`.OrdersV0.RejectionReason? = nil,
            reviewDate: String? = nil,
            externalReviewerId: String? = nil,
            validVerificationDetails: [Amazon.`Selling Partner`.OrdersV0.ValidVerificationDetail]? = nil,
            validInterimStatusCodes: [Amazon.`Selling Partner`.OrdersV0.ValidInterimStatusCode]? = nil
        ) {
            self.status = status
            self.requiresMerchantAction = requiresMerchantAction
            self.validRejectionReasons = validRejectionReasons
            self.rejectionReason = rejectionReason
            self.reviewDate = reviewDate
            self.externalReviewerId = externalReviewerId
            self.validVerificationDetails = validVerificationDetails
            self.validInterimStatusCodes = validInterimStatusCodes
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.RegulatedOrderVerificationStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Approved": .approved
            case "Rejected": .rejected
            case "Expired": .expired
            case "Cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .approved: "Approved"
        case .rejected: "Rejected"
        case .expired: "Expired"
        case .cancelled: "Cancelled"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.RegulatedOrderVerificationStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case expired
        case cancelled
        case other(String)
    }
}
