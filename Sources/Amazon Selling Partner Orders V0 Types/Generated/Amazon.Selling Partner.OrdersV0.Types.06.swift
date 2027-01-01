import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateVerificationStatusRequestBody: Hashable, Sendable, JSON.Coded {
        @Named("externalReviewerId")
        public var externalReviewerId: String
        public var status: Amazon.`Selling Partner`.OrdersV0.UpdateVerificationStatusRequestBody.Status?
        @Named("rejectionReasonId")
        public var rejectionReasonId: String?
        @Named("verificationDetails")
        public var verificationDetails: Amazon.`Selling Partner`.OrdersV0.VerificationDetails?

        public init(
            externalReviewerId: String,
            status: Amazon.`Selling Partner`.OrdersV0.UpdateVerificationStatusRequestBody.Status? = nil,
            rejectionReasonId: String? = nil,
            verificationDetails: Amazon.`Selling Partner`.OrdersV0.VerificationDetails? = nil
        ) {
            self.externalReviewerId = externalReviewerId
            self.status = status
            self.rejectionReasonId = rejectionReasonId
            self.verificationDetails = verificationDetails
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.UpdateVerificationStatusRequestBody.Status {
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

extension Amazon.`Selling Partner`.OrdersV0.UpdateVerificationStatusRequestBody {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case expired
        case cancelled
        case other(String)
    }
}
